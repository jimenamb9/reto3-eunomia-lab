#!/usr/bin/env bash
# sincronizar.sh: tras reiniciar el Codespace, actualiza en el CLI ./eunomia la URL de cada remoto <n>k8s
# con la IP actual del nodo kind de su clúster (lee agentes.txt: nombre puerto clúster).
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO=${REPO:-/workspaces/eunomia-deployment}
mkdir -p "$LAB/respaldo"
grep -vE '^[[:space:]]*(#|$)' "$LAB/agentes.txt" | while read -r n p c; do
  ip=$(docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' "${c}-control-plane") || continue
  f="$REPO/instances/${n}k8s/instance.env"
  [ -f "$f" ] || { echo "falta $f"; continue; }
  cp "$f" "$LAB/respaldo/${n}k8s-instance.env.$(date +%H%M%S)"
  sed -i -E "s#^URL=.*#URL=http://$ip:$p#" "$f"
  echo "$n -> http://$ip:$p"
done
