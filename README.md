# Reto 3 · Eunomia en Kubernetes: especificaciones

Laboratorio que lleva un espacio de datos **Eunomia** (UPM) de Docker Compose a **Kubernetes**, declarado con Helm y Terraform, con autorreparación medida y observabilidad en Grafana. Entorno: un Codespace con Docker y clústeres `kind`.

> Todo es un escenario de simulación: identidades, claves y datos son de demostración.

## 1. Qué es y para quién

- **Qué es:** automatización del ciclo de vida de un participante de un espacio de datos en Kubernetes: crearlo, darlo de alta con sus credenciales, repararlo si falla y verlo en un panel.
- **Para quién:** la persona de infraestructura que opera el espacio de datos y debe dar de alta participantes en varias regiones sin montar nada a mano.
- **Participante:** una empresa dentro del espacio de datos. Tiene un agente, una identidad (DID) y tres credenciales.

## 2. Arquitectura

```
Host Docker (Codespace)
├─ eunomia-authority (Heimdall v1.5.0)  puerto 1600   emite credenciales (Gaia-X)
├─ fábrica de datos (factory)           puertos 1210 / 1220 / 1230
└─ red Docker "kind"  ◄── authority y factory-dynamic-api están conectadas a ella

Clúster kind "eunomia"      Clúster kind "region-b"     Clúster kind "region-c"
├─ ns alice  (NodePort 30601)   ├─ ns carol (NodePort 30603)   ├─ ns dave (NodePort 30604)
├─ ns bob    (NodePort 30602)   └─ (agent, db, redis, wallet)  └─ (agent, db, redis, wallet)
└─ ns monitoring: Prometheus, Grafana, identity-exporter
```

Cada participante despliega en su namespace: **agent** (ds-agent v0.4.0), **db** (Postgres, StatefulSet con PVC), **redis** (con los módulos que exige el agente) y **wallet** (fafnir-wallet v0.2.0). Los pods se llaman `agent`, `db-0`, `redis` y `wallet`.

## 3. Cómo se conectan Docker, Kubernetes y Terraform

```
terraform apply            (terraform/main.tf: null_resource, se re-ejecuta si cambian agentes.txt o up.sh)
   └─ up.sh                (idempotente; --seco muestra lo que haría)
        1. comprueba requisitos (docker, kind, helm, kubectl, openssl)
        2. Docker: levanta authority y fábrica (./eunomia demo up) si no están
        3. kind: crea el clúster "eunomia" si falta y conecta authority y factory a la red "kind"
        4. monitoring: kube-prometheus-stack (Helm) + identity-exporter
        5. ops.sh aplicar  → por cada línea de agentes.txt:
              · crea el clúster de la región si falta (kind create cluster)
              · ./eunomia agent add <n> --no-onboard   (instancia Docker local, si no existe)
              · agent-up.sh   → identidad (openssl), ConfigMaps/Secrets, helm upgrade --install eunomia-agent
              · agent-onboard.sh → enlaza la wallet y pide las 3 credenciales
              · ./eunomia remote add <n>k8s
        6. ops.sh estado y una prueba extremo a extremo
```

El código está en esta carpeta (`lab/`): **Terraform y Helm son los que dejan el "estado deseado"; los scripts de shell son el pegamento** entre Docker, Kubernetes y el CLI `./eunomia`.

## 4. Redes y direcciones

- Un nodo `kind` es un contenedor Docker en la red `kind` (p. ej. 172.22.0.2). Cada agente se anuncia con **IP del nodo + NodePort** (30601 alice, 30602 bob, 30603 carol, 30604 dave).
- Desde los pods se llega al host con `host.docker.internal`, resuelto con `hostAliases` a la puerta de enlace de la red `kind`.
- Los agentes **no deben anunciar nombres internos del clúster** (`*.svc.cluster.local`): desde otra región no se resuelven.

## 5. Identidad y credenciales

- DID `did:jwk` (la clave pública es el identificador).
- Tres credenciales por participante: `DataSpaceParticipant`, `gx_VatId` y `gx_LabelCredential` (etiqueta Gaia-X).
- Login entre agentes por GNAP; intercambio por catálogo, negociación de contrato (8 mensajes) y transferencia **pull** (proxy inverso con token; sin token, 401) o **push** (suscripción).

## 6. Resiliencia (medida)

| Qué se mata | Recuperación | Qué se conserva |
|---|---|---|
| Base de datos | 3 s | filas de prueba intactas |
| Agente | 31 s | misma identidad y 3 credenciales |
| Wallet | 31 s | 3 credenciales, el agente responde |
| Región entera (parar y arrancar el nodo) | 64 s | misma IP y mismo DID (solo parando el nodo; reiniciar todo el Codespace cambia las IPs, ver más abajo).

El agente vacía Redis y lo repuebla desde Postgres al arrancar; por eso el estado vive en la base de datos y no en el pod. Tras reiniciar un agente conviene esperar unos 30 s antes de negociar (ventana de calentamiento de la caché; hipótesis, no confirmada).

## 7. Observabilidad

- **identity-exporter** (Python, `psycopg`): mide la base de datos de identidad de alice y bob (los dos que muestra el panel) (latencia y estado).
- **Prometheus** lo recoge con un `ServiceMonitor` (intervalo por defecto de kube-prometheus-stack, a confirmar en `monitoring-values.yaml`).
- **Grafana** dibuja `dashboard.json`. Se abre con `./ops.sh panel` en http://localhost:13000.
- Detalle técnico: Prometheus renombra la etiqueta `endpoint` a `exported_endpoint`; las consultas del dashboard filtran por `exported_endpoint`.

## 8. Comandos

| Comando | Qué hace |
|---|---|
| `terraform apply -auto-approve` (en `terraform/`) | Ejecuta `up.sh` si algo cambió |
| `./up.sh [--seco]` | Levanta todo el laboratorio |
| `./ops.sh estado` | Tabla: agente, clúster, pods, credenciales, resumen del DID |
| `./ops.sh aplicar [--seco]` | Crea lo que falte según `agentes.txt` |
| `./ops.sh prueba <consumidor> <proveedor>` | Intercambio extremo a extremo (acepta `bob alice`) |
| `./ops.sh fallo <ns> <puerto> [clúster]` | Mata base de datos, agente y wallet y mide |
| `./ops.sh region [clúster] [puerto]` | Para y arranca una región |
| `./ops.sh panel` | Abre Grafana en el puerto 13000 |
| `./demo.sh` | Demo automática de ~3 minutos |
| `./asistente.sh` | Diagnóstico de solo lectura (reglas, no IA) |

Para declarar un participante, añade una línea a `agentes.txt`: `nombre puerto clúster`. Los scripts calculan su propia carpeta y el repo de Eunomia se puede cambiar con `REPO=/ruta`.

## 9. Verificado y no verificado

**Verificado:** pull y push entre regiones (test `END-TO-END PASSED`: carol→bob, dave→alice, bob→alice); 4 participantes con 3 credenciales cada uno; recuperaciones de la sección 6; `terraform plan` en `No changes`; scripts ejecutables desde otra carpeta.

**No verificado:** reproducción desde cero en un entorno vacío; multinube real (son clústeres kind en una misma red); qué hay detrás del almacén de claves (Secrets de Kubernetes frente a un servidor Vault); qué muestra Grafana al matar la base de datos.

## 10. Problemas encontrados y cómo se resolvieron

| Síntoma | Causa | Arreglo |
|---|---|---|
| Etiqueta Gaia-X en `Pending` | La authority no alcanzaba al agente (nombre interno del clúster) | Anunciar IP del nodo + NodePort y conectar la authority a la red `kind` |
| Pods no resuelven `host.docker.internal` | Resolvía a IPv6 | `hostAliases` con la IP v4 de la puerta de enlace |
| Wallet con 500/502 | Faltaba `private_key.json.example` | Copiarlo a un Secret (`wallet-db-seed`) |
| ConfigMap de 411 KB rechazado | Límite de 256 KiB de la anotación de `apply` | `apply --server-side` |
| Redis sin módulos | `command` sustituía al entrypoint de la imagen | Usar `args` en lugar de `command` |
| Negociación con código 1100 desde otra región | Alice anunciaba `agent.alice.svc.cluster.local:1601` en Postgres (`catalog_data_services` y `dids`) | Sustituir por `172.22.0.2:30601` y reiniciar el agente |
| Push sin eventos | La fábrica no veía la red de los clústeres | Conectar `factory-dynamic-api` a la red `kind` |
| Panel de Grafana vacío / error 400 | Acentos en los títulos; colisión de la etiqueta `endpoint` | Quitar acentos; filtrar por `exported_endpoint` |

## 11. Caso de uso y negocio (propuesta)

Operador de espacios de datos gestionado: cuota por participante y región, con alta, autorreparación y observabilidad incluidas. La demo usa el *Factory Robots Dataset*; el mismo despliegue serviría para otros verticales (p. ej. sostenibilidad hotelera), **sin probar**.

## 12. Limitaciones y siguientes pasos

- Multinube real: Terraform con proveedores reales y **Karmada** para repartir entre nubes.
- **Vault** con auto-unseal para las claves; **Ingress con TLS** y DNS; **NetworkPolicy**; copias de seguridad; GitOps.
- Separar plano de control y plano de datos en despliegues distintos (hoy el plano de datos vive dentro del agente).
- Empaquetado portable (`devcontainer.json`) y prueba desde cero.

## Enlaces

- Repo del laboratorio (este): https://github.com/jimenamb9/reto3-eunomia-lab
- Copia en el repo de Eunomia (rama `reto3-lab`, carpeta `lab-eunomia`): https://github.com/jimenamb9/eunomia-deployment/tree/reto3-lab
- Repo original de Eunomia (UPM), necesario para el CLI `./eunomia`, la authority y la fábrica: https://github.com/EunomiaUPM/eunomia-deployment

> Hackathon Economía del Dato (ETSIT-UPM + Gaia-X España), Reto 3. Es un escenario de simulación; no se ha reproducido desde cero en un entorno vacío.

## Tras reiniciar el Codespace (limitación conocida)

Los nodos kind son contenedores Docker y Docker reparte sus IPs por orden de arranque. Tras parar y arrancar el Codespace las IPs cambian (el 2 dic 2026 ocurrió dos veces, con IPs distintas cada vez: p. ej. el nodo eunomia pasó de 172.22.0.2 a .5 y luego a .4) y cada agente sigue anunciando y usando su IP antigua.

Síntomas: agentes en CrashLoopBackOff con `Connection refused` en `GET /api/v1/mates/myself` (al arrancar, el agente se llama a sí mismo en su dirección anunciada); `./eunomia ls` con los remotos en `not ready`; pruebas que fallan con 502 / "Network error"; `ops.sh estado` en 3/4 pods y 0/3 credenciales.

Causa: el diseño anuncia IP del nodo + NodePort y esa IP queda guardada en tres sitios:

1. Los remotos del CLI (`instances/<n>k8s/instance.env`).
2. El Secret `agent-config` (`agent.yaml`) de cada agente: el agente reescribe su propia dirección con ella al arrancar.
3. Las tablas `participants`, `dids`, `catalog_data_services` y `connector_instances` de la base de cada agente.

Recuperación (comprobada el 2 dic 2026: tras el segundo reinicio con los tres pasos por separado, y después con `recuperar.sh`):

    ./recuperar.sh               # encadena sincronizar.sh, sincronizar-config.sh y sincronizar-db.sh; ~3 min
    ./ops.sh prueba carol bob

`sincronizar-config.sh` guarda una copia del `agent.yaml` fuera del repo (`~/respaldo-config`) y no toca un Secret que tenga más de una IP distinta. `sincronizar-db.sh` copia antes cada base en `respaldo/`. Resultado: 4/4 pods, 3/3 credenciales y `END-TO-END TEST PASSED`.

Observación (hipótesis, no verificada): el resumen de DID de `ops.sh estado` cambia cuando cambian las IPs y no cuando se repite la recuperación sin cambios; seguramente es un hash del documento DID, que incluye la dirección del servicio.

Mejora posible (no probada): anunciar el nombre del contenedor en lugar de la IP, o fijar las IPs de los nodos, para que un reinicio no invalide las direcciones.

## Capturas y salida de la demo

Panel de resiliencia de Eunomia en Grafana: estado del agente, del almacén de identidades y de la wallet de cada participante, latencias de la API y de las consultas al almacén, y pods listos. La caída puntual de un pod hacia las 17:03 y su vuelta a 1 ilustran la autorrecuperación.

![Panel de Grafana](docs/grafana.png)

Captura del panel durante una recuperación (algunas series aparecen como CAIDO):

![Panel de Grafana durante una recuperación](docs/grafana_selfrecovery.png)

La salida completa de una ejecución de `./demo.sh` (2 dic 2026) está en `docs/evidencia/11-demo.txt`. En ella: base de datos de vuelta en 1 s, agente y wallet en 31 s, con la misma identidad y las 3 credenciales antes y después de matar sus componentes.
