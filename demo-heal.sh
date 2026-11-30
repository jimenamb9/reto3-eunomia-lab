#!/usr/bin/env bash
CLUSTER=${CLUSTER:-eunomia}; kubectl() { command kubectl --context "kind-$CLUSTER" "$@"; }; export HELM_KUBECONTEXT="kind-$CLUSTER"
set -uo pipefail
NS=${1:?uso: demo-heal.sh <namespace> <puerto>}; PORT=${2:?falta el puerto}
NODE_IP=$(docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' ${CLUSTER:-eunomia}-control-plane)
BASE=http://$NODE_IP:$PORT
did()   { curl -s -m 5 $BASE/.well-known/did.json | md5sum | cut -c1-12; }
creds() { curl -s -m 5 $BASE/api/v1/vc-request/all | python3 -c "import sys,json;print(sum(1 for r in json.load(sys.stdin) if r['status']=='Finalized'))"; }
q()     { kubectl -n $NS exec db-0 -- psql -U eunomia_agent -d eunomia_agent -tAc "$1"; }
wait_pod() { for i in $(seq 1 180); do [ "$(kubectl -n $NS get pod -l $1 -o jsonpath='{.items[?(@.status.phase=="Running")].status.containerStatuses[0].ready}' 2>/dev/null)" = "true" ] && return 0; sleep 1; done; return 1; }
wait_api() { for i in $(seq 1 180); do [ "$(curl -s -m 2 -o /dev/null -w '%{http_code}' $BASE/api/v1/readiness)" = "200" ] && return 0; sleep 1; done; return 1; }
hit() { local T=$(date +%s); kubectl -n $NS delete pod "$@" >/dev/null; }
D0=$(did); C0=$(creds)
q "create table if not exists heal_demo(t timestamptz default now(), note text); insert into heal_demo(note) values ('antes del fallo');" >/dev/null
N0=$(q "select count(*) from heal_demo")
echo "== ANTES ==  identidad=$D0  credenciales=$C0  filas_de_prueba=$N0"

echo; echo "== 1) MATAR LA BASE DE DATOS =="
T=$(date +%s); kubectl -n $NS delete pod db-0 >/dev/null
wait_pod app=db && echo "base de datos lista en $(( $(date +%s)-T )) s"
echo "filas_de_prueba tras el fallo: $(q 'select count(*) from heal_demo')  (antes: $N0)"
wait_api && echo "agente responde: OK"

echo; echo "== 2) MATAR EL AGENTE =="
T=$(date +%s); kubectl -n $NS delete pod -l app=agent >/dev/null
wait_pod app=agent && wait_api && echo "agente listo en $(( $(date +%s)-T )) s"
D1=$(did); C1=$(creds)
[ "$D1" = "$D0" ] && echo "identidad: MISMA ($D1)" || echo "identidad: DISTINTA ($D0 -> $D1)"
echo "credenciales: $C1 (antes: $C0)"

echo; echo "== 3) MATAR LA WALLET =="
T=$(date +%s); kubectl -n $NS delete pod -l app=wallet >/dev/null
wait_pod app=wallet && echo "wallet lista en $(( $(date +%s)-T )) s"
wait_api && echo "agente responde: OK  | credenciales: $(creds)"
echo; kubectl -n $NS get pods
