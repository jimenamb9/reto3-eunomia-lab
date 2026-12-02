#!/usr/bin/env bash
# sincronizar-config.sh: tras reiniciar el Codespace, pone en el Secret agent-config (agent.yaml) de cada agente
# la IP actual de su nodo. No reinicia: lo hace despues sincronizar-db.sh. Uso: ./sincronizar-config.sh [--seco]
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
COPIAS=$HOME/respaldo-config
mkdir -p "$COPIAS"
while read -r n p c <&3; do
  ctx=kind-$c
  ip=$(docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' "${c}-control-plane") || exit 1
  yaml=$(kubectl --context "$ctx" get secret agent-config -n "$n" -o jsonpath='{.data.agent\.yaml}' | base64 -d) || exit 1
  ips=$(printf '%s\n' "$yaml" | grep -oE '172\.22\.0\.[0-9]+' | sort -u)
  cuantas=$(printf '%s\n' "$ips" | grep -c .)
  echo "== $n: IP actual $ip; en agent.yaml: $(printf '%s' "$ips" | tr '\n' ' ')"
  [ "$1" = "--seco" ] && continue
  if [ "$cuantas" -ne 1 ]; then echo "   no toco $n: hay $cuantas IPs distintas"; continue; fi
  printf '%s\n' "$yaml" > "$COPIAS/$n-agent.yaml.$(date +%H%M%S)"
  nuevo=$(printf '%s\n' "$yaml" | sed -E "s/172\.22\.0\.[0-9]+/$ip/g")
  kubectl --context "$ctx" -n "$n" patch secret agent-config \
    -p "{\"data\":{\"agent.yaml\":\"$(printf '%s\n' "$nuevo" | base64 -w0)\"}}" > /dev/null || exit 1
  echo "   $n: agent-config actualizado"
done 3< <(grep -vE '^[[:space:]]*(#|$)' "$LAB/agentes.txt")