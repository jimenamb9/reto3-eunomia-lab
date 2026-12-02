#!/usr/bin/env bash
# recuperar.sh: tras reiniciar el Codespace, resincroniza la IP de los nodos en los tres sitios donde queda guardada.
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
"$LAB/sincronizar.sh"          || exit 1   # remotos del CLI ./eunomia
"$LAB/sincronizar-config.sh"   || exit 1   # Secret agent-config de cada agente
"$LAB/sincronizar-db.sh"       || exit 1   # BD de cada agente + reinicio de los agentes
echo "espero 60 s más"; sleep 60
"$LAB/ops.sh" estado