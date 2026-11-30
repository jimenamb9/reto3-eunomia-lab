#!/usr/bin/env bash
# asistente.sh - diagnostico de SOLO LECTURA. No cambia nada.
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); prob=0
echo "== Asistente de operaciones ($(date +%H:%M))"
sal=$("$LAB/ops.sh" estado); echo "$sal"; echo
for c in $(awk '!/^[[:space:]]*(#|$)/{print ($3==""?"eunomia":$3)}' "$LAB/agentes.txt" | sort -u); do
  if [ "$(docker inspect -f '{{.State.Running}}' "$c-control-plane" 2>/dev/null)" != "true" ]; then
    prob=1; echo "! region $c CAIDA. Sugerencia: $LAB/ops.sh region $c <puerto>"; continue; fi
  mal=$(kubectl --context "kind-$c" get pods -A --no-headers 2>/dev/null | grep -vE 'Running|Completed')
  [ -n "$mal" ] && { prob=1; echo "! $c: pods no sanos (Kubernetes los recrea solo):"; echo "$mal" | cut -c1-110; }
done
while read -r n c pods creds did; do
  [ -z "$n" ] || [ "$n" = agente ] && continue
  [ "$pods" != "4/4" ] && { prob=1; echo "! $n ($c): pods $pods. Espera 1-2 min; si sigue: $LAB/ops.sh aplicar"; }
  [ "$creds" != "3/3" ] && { prob=1; echo "! $n ($c): credenciales $creds. Sugerencia: $LAB/ops.sh aplicar"; }
done <<< "$sal"
[ "$prob" = 0 ] && echo "Todo sano: 4 agentes, 3 credenciales cada uno, identidad estable."
