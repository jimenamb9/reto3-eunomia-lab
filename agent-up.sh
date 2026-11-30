#!/usr/bin/env bash
CLUSTER=${CLUSTER:-eunomia}; kubectl() { command kubectl --context "kind-$CLUSTER" "$@"; }; export HELM_KUBECONTEXT="kind-$CLUSTER"
set -euo pipefail
NAME=${1:?uso: agent-up.sh <nombre> <puerto> [vat]}
PORT=${2:?falta el puerto (30000-32767)}
VAT=${3:-977614223}
REPO=${REPO:-/workspaces/eunomia-deployment}
CHART=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/eunomia-agent
WORK=/tmp/agent-$NAME
mkdir -p "$WORK"
NODE_IP=$(docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' ${CLUSTER:-eunomia}-control-plane)
GW4=$(docker network inspect kind -f '{{range .IPAM.Config}}{{.Gateway}} {{end}}' | tr ' ' '\n' | grep -v ':' | head -1)
echo "nodo=$NODE_IP puerta=$GW4 puerto=$PORT"
apply() { kubectl -n "$NAME" "$@" --dry-run=client -o yaml | kubectl apply --server-side --force-conflicts -n "$NAME" -f - >/dev/null; }
kubectl create namespace "$NAME" --dry-run=client -o yaml | kubectl apply -f - >/dev/null

echo "1/5 identidad"
if ! kubectl -n "$NAME" get secret agent-vault-seed >/dev/null 2>&1; then
  openssl req -x509 -newkey rsa:2048 -nodes -days 365 -keyout "$WORK/private_key.pem.example" -out "$WORK/cert.pem.example" -subj "/CN=${NAME}k8s.local/O=${NAME}K8s/C=ES/organizationIdentifier=VATES-$VAT" -addext basicConstraints=critical,CA:TRUE 2>/dev/null
  openssl pkey -in "$WORK/private_key.pem.example" -pubout -out "$WORK/public_key.pem.example"
  cp "$REPO/instances/alice/vault/secrets/db.json.example" "$WORK/db.json.example"
  kubectl -n "$NAME" create secret generic agent-vault-seed --from-file="$WORK/private_key.pem.example" --from-file="$WORK/cert.pem.example" --from-file="$WORK/public_key.pem.example" --from-file="$WORK/db.json.example"
fi
kubectl -n "$NAME" get secret wallet-db-seed >/dev/null 2>&1 || kubectl -n "$NAME" create secret generic wallet-db-seed --from-file=db.json.example="$REPO/instances/alice/vault/secrets/db.json.example"

echo "2/5 configuracion"
apply create configmap specs-openapi --from-file=merged_openapi.json="$REPO/static/specs/agent/openapi/merged_openapi.json"
apply create configmap policy-templates --from-file="$REPO/static/policy_templates/"
apply create configmap fafnir-config --from-file=fafnir.yaml="$REPO/instances/alice/config/fafnir.yaml"
apply create configmap fafnir-env --from-env-file="$REPO/static/envs/agent/fafnir.env.example"
apply create configmap core-env --from-env-file="$REPO/static/envs/agent/core.env.example"
sed -E "s/host\.docker\.internal/$NODE_IP/; s/port: \"16[0-9]{2}\"/port: \"$PORT\"/" "$REPO/instances/$NAME/config/agent.yaml" > "$WORK/agent.yaml"
apply create secret generic agent-config --from-file=agent.yaml="$WORK/agent.yaml"

echo "3/5 helm"
helm upgrade --install "$NAME" "$CHART" -n "$NAME" --set agent.port="$PORT" --set network.hostGateway="$GW4" >/dev/null
kubectl -n "$NAME" rollout status deploy/agent --timeout=240s

echo "4/5 clave para la wallet"
kubectl -n "$NAME" exec deploy/agent -c agent -- cat /app/vault/secrets/private_key.json.example > "$WORK/private_key.json.example"
test -s "$WORK/private_key.json.example"
apply create secret generic wallet-db-seed --from-file=db.json.example="$WORK/db.json.example" --from-file=private_key.json.example="$WORK/private_key.json.example"
kubectl -n "$NAME" rollout restart deploy/wallet >/dev/null
kubectl -n "$NAME" rollout status deploy/wallet --timeout=240s

echo "5/5 estado"
kubectl -n "$NAME" get pods
echo "Agente en http://$NODE_IP:$PORT"
