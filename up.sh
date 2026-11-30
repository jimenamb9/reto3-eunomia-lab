#!/usr/bin/env bash
# up.sh - levanta el laboratorio completo, repetible. Uso: up.sh [--seco]
set -uo pipefail
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); REPO=${REPO:-/workspaces/eunomia-deployment}
SECO=0; [ "${1:-}" = "--seco" ] && SECO=1
paso() { echo; echo "== $*"; }
run() { if [ "$SECO" = 1 ]; then echo "   [seco] $*"; else "$@" </dev/null; fi; }

paso "1/6 requisitos"
falta=0
for b in docker kind helm kubectl openssl; do
  command -v "$b" >/dev/null && echo "   ok $b" || { echo "   FALTA $b"; falta=1; }
done
[ "$falta" = 0 ] || { echo "instala lo que falta y repite"; exit 1; }

paso "2/6 parte Docker (authority y fabrica)"
if docker ps --format '{{.Names}}' | grep -q authority; then
  echo "   authority ya esta corriendo"
else
  run bash -c "cd $REPO && ./eunomia demo up"
fi

paso "3/6 cluster principal y red kind"
if kind get clusters 2>/dev/null | grep -qx eunomia; then echo "   cluster eunomia ya existe"
else run kind create cluster --name eunomia; fi
for c in $(docker ps --format '{{.Names}}' | grep -E '^eunomia-(authority|factory-dynamic-api)$'); do
  if docker inspect -f '{{json .NetworkSettings.Networks}}' "$c" | grep -q '"kind"'; then echo "   $c ya esta en la red kind"
  else echo "   conectando $c a la red kind"; run docker network connect kind "$c"; fi
done

paso "4/6 monitoring (Prometheus + Grafana + exporter de identidad)"
if helm --kube-context kind-eunomia list -A 2>/dev/null | grep -q kube-prometheus; then echo "   monitoring ya instalado"
else
  run helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
  run helm repo update
  run helm --kube-context kind-eunomia upgrade --install monitoring prometheus-community/kube-prometheus-stack \
      -n monitoring --create-namespace -f "$LAB/monitoring-values.yaml" --wait --timeout 8m
fi
run kubectl --context kind-eunomia apply -f "$LAB/identity-exporter.yaml"

paso "5/6 agentes y regiones (lo declarado en agentes.txt)"
if [ "$SECO" = 1 ]; then "$LAB/ops.sh" aplicar --seco; else "$LAB/ops.sh" aplicar </dev/null; fi

paso "6/6 estado y prueba de extremo a extremo"
"$LAB/ops.sh" estado
[ "$SECO" = 1 ] && echo "   [seco] ops.sh prueba bobk8s alicek8s" || "$LAB/ops.sh" prueba bobk8s alicek8s
echo; echo "== listo"
