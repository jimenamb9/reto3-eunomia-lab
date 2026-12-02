#!/usr/bin/env bash
set -euo pipefail
PORT=${1:?uso: agent-onboard.sh <puerto>}
NODE_IP=$(docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' ${CLUSTER:-eunomia}-control-plane)
BASE=http://$NODE_IP:$PORT
AUTH_DID=$(curl -s -m 5 http://127.0.0.1:1600/.well-known/did.json | python3 -c "import sys,json;print(json.load(sys.stdin)['id'])")
echo "agente=$BASE | DID authority (longitud): ${#AUTH_DID}"
code=$(curl -s -m 5 -o /dev/null -w '%{http_code}' $BASE/api/v1/readiness || true)
[ "$code" = "200" ] || { echo "el agente no responde (readiness=$code)"; exit 1; }
holds() { curl -s -m 5 $BASE/api/v1/vc-request/all | python3 -c "import sys,json;print(any(r['status']=='Finalized' and '$1' in r['vc_type_config'] for r in json.load(sys.stdin)))"; }
ask() {
  local T=$1 M=$2
  if [ "$(holds "$T")" = "True" ]; then echo "  ya tiene $T"; return 0; fi
  curl -s -X POST $BASE/api/v1/vc-request/beg -H 'Content-Type: application/json' -d "{\"url\":\"http://host.docker.internal:1600/api/v1/gate/access\",\"id\":\"$AUTH_DID\",\"nick\":\"authority\",\"vc_type\":\"$T\",\"method\":\"$M\",\"auto\":true}" -o /dev/null -w "  peticion $T: %{http_code}\n"
  for i in $(seq 1 30); do
    sleep 2
    if [ "$(holds "$T")" = "True" ]; then echo "  OK $T"; return 0; fi
  done
  echo "  NO completada: $T"; return 1
}
echo "1/4 wallet"; curl -s -X POST $BASE/api/v1/wallet/link -o /dev/null -w "  link: %{http_code}\n"
echo "2/4 participante"; ask DataSpaceParticipant_jwt_vc_json cert
echo "3/4 VAT"; ask gx_VatId_jwt_vc_json cert
echo "4/4 etiqueta Gaia-X"
if [ "$(holds gx_LabelCredential_jwt_vc_json)" = "False" ]; then curl -s -X POST $BASE/api/v1/gaia/generate -o /dev/null -w "  gaia/generate: %{http_code}\n"; fi
ask gx_LabelCredential_jwt_vc_json oidc4vp
echo "--- estado final ---"
curl -s $BASE/api/v1/vc-request/all | python3 -c "import sys,json;[print(r['status'],r['vc_type_config']) for r in json.load(sys.stdin)]"
