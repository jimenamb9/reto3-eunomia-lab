# Cómo reproducirlo

> **No probado desde cero en un entorno vacío.** Esto es lo que se hizo en un Codespace; las versiones exactas están en `docs/evidencia/01-versiones.txt`.

## Requisitos
Docker, kind, kubectl, Helm, Terraform (1.9.8 en el laboratorio) y openssl. Además el repo de Eunomia, que aporta el CLI `./eunomia`, la authority y la fábrica (sus propios requisitos están en su README).

## Pasos

    git clone https://github.com/EunomiaUPM/eunomia-deployment /workspaces/eunomia-deployment
    git clone https://github.com/jimenamb9/reto3-eunomia-lab ~/lab
    cd ~/lab
    ./up.sh --seco     # muestra lo que haría sin tocar nada
    ./up.sh            # levanta todo (o: cd terraform && terraform init && terraform apply -auto-approve)
    ./ops.sh estado    # tabla de participantes
    ./demo.sh          # demo automática de ~3 minutos
    ./evidencia.sh --pruebas

Otra ruta para el repo de Eunomia: `REPO=/ruta ./up.sh`. Para declarar un participante nuevo se añade una línea a `agentes.txt` (`nombre puerto clúster`) y se repite `./up.sh`.

## Qué debería verse
- `ops.sh estado`: 4 participantes (alice, bob, carol, dave) en 3 clústeres, cada uno con 3 credenciales.
- `terraform plan`: `No changes` tras un apply.
- Intercambios entre regiones (carol→bob, dave→alice, bob→alice): `END-TO-END PASSED`.
- `./ops.sh fallo <ns> <puerto>`: recuperaciones medidas de 3 s (base de datos), ~31 s (agente), ~31 s (wallet) y 64 s (región), conservando identidad y credenciales. Tras reiniciar un agente conviene esperar ~30 s antes de negociar.
- `./ops.sh panel`: Grafana en http://localhost:13000.

## Evidencia
`docs/evidencia/` contiene las salidas reales capturadas con `evidencia.sh`. La descripción completa y los problemas encontrados están en `README_ESPECIFICACIONES.md`.

## Si se ha reiniciado el Codespace
Las IPs de los nodos pueden cambiar y hay que resincronizarlas. Ver la sección "Tras reiniciar el Codespace" de `README.md`: `./ops.sh aplicar`, `./sincronizar.sh`, `./sincronizar-db.sh`.