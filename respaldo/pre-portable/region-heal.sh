#!/usr/bin/env bash
set -uo pipefail
R=${1:-region-b}; PORT=${2:-30603}; OTRO=${3:-eunomia}; OPORT=${4:-30602}
ip() { docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' "$1-control-plane" 2>/dev/null; }
code() { curl -s -m 3 -o /dev/null -w '%{http_code}' "http://$1:$2/api/v1/readiness"; }
did() { curl -s -m 3 "http://$1:$2/.well-known/did.json" | md5sum | cut -c1-8; }
IP0=$(ip $R)
echo "ANTES    region=$R ip=$IP0 agente=$(code $IP0 $PORT) did=$(did $IP0 $PORT)"
echo "== apagando $R-control-plane"; docker stop $R-control-plane >/dev/null
echo "region caida: agente=$(code "$IP0" $PORT)   |  otra region ($OTRO): $(code $(ip $OTRO) $OPORT)"
echo "== encendiendo"; T=$(date +%s); docker start $R-control-plane >/dev/null
for i in $(seq 1 180); do [ "$(code "$(ip $R)" $PORT)" = 200 ] && break; sleep 2; done
IP1=$(ip $R)
echo "DESPUES  ip=$IP1 agente=$(code $IP1 $PORT) did=$(did $IP1 $PORT) en $(( $(date +%s)-T )) s"
[ "$IP0" = "$IP1" ] && echo "la IP del nodo no ha cambiado" || echo "AVISO: la IP del nodo ha cambiado"
