#!/usr/bin/env bash
set -uo pipefail
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd); REPO=${REPO:-/workspaces/eunomia-deployment}; LISTA=$LAB/agentes.txt
run() { if [ "${SECO:-0}" = 1 ]; then echo "[seco] $*"; else "$@" </dev/null; fi; }
agentes() { grep -vE '^\s*(#|$)' "$LISTA"; }
nodo() { docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' "$1-control-plane" 2>/dev/null; }
kc() { local c=$1; shift; kubectl --context "kind-$c" "$@"; }
creds() { curl -s -m 4 "http://$1:$2/api/v1/vc-request/all" | python3 -c "import sys,json;print(sum(1 for r in json.load(sys.stdin) if r['status']=='Finalized'))" 2>/dev/null || echo 0; }
did() { curl -s -m 4 "http://$1:$2/.well-known/did.json" | md5sum | cut -c1-8; }
informe() {
  printf '%-8s %-10s %-6s %-7s %-9s\n' agente cluster pods creds did
  agentes | while read -r n p c v; do c=${c:-eunomia}; ip=$(nodo "$c")
    ok=$(kc "$c" -n "$n" get pods --no-headers 2>/dev/null | grep -c ' 1/1 ')
    printf '%-8s %-10s %-6s %-7s %-9s\n' "$n" "$c" "$ok/4" "$(creds "$ip" "$p")/3" "$(did "$ip" "$p")"
  done
}
case "${1:-ayuda}" in
  estado) informe ;;
  aplicar) [ "${2:-}" = "--seco" ] && SECO=1
    agentes | while read -r n p c v; do c=${c:-eunomia}
      if ! docker inspect "$c-control-plane" >/dev/null 2>&1; then echo "== region $c: creando clúster"; run kind create cluster --name "$c"; run kubectl config use-context kind-eunomia; fi
      ip=$(nodo "$c"); listos=$(kc "$c" -n "$n" get pods --no-headers 2>/dev/null | grep -c ' 1/1 ')
      if [ "$listos" = 4 ] && [ "$(creds "$ip" "$p")" = 3 ]; then echo "== $n ($c): ya esta"; continue; fi
      echo "== $n ($c): desplegando"
      [ -d "$REPO/instances/$n" ] || run bash -c "cd $REPO && ./eunomia agent add $n --no-onboard"
      run env CLUSTER="$c" "$LAB/agent-up.sh" "$n" "$p" "${v:-9776$p}" && run env CLUSTER="$c" "$LAB/agent-onboard.sh" "$p"
      (cd "$REPO" && ./eunomia ls | grep -q "^${n}k8s ") || run bash -c "cd $REPO && ./eunomia remote add --kind agent --url http://$ip:$p ${n}k8s"
    done; informe ;;
  prueba) c="${2:?consumidor}"; p="${3:?proveedor}"; case $c in *k8s) ;; *) c=${c}k8s;; esac; case $p in *k8s) ;; *) p=${p}k8s;; esac
          (cd $REPO && ./eunomia demo test --consumer "$c" --provider "$p") ;;
  fallo) CLUSTER="${4:-eunomia}" "$LAB/demo-heal.sh" "${2:?namespace}" "${3:?puerto}"; echo "calentando cache 30 s..."; sleep 30 ;;
  region) "$LAB/region-heal.sh" "${2:-region-b}" "${3:-30603}" ;;
  panel) pkill -f "port-forward svc/monitoring-grafana" 2>/dev/null; kubectl -n monitoring port-forward svc/monitoring-grafana 13000:80 ;;
  *) echo "uso: ops.sh estado | aplicar [--seco] | prueba <consumidor> <proveedor> | fallo <ns> <puerto> [cluster] | region [cluster] [puerto] | panel" ;;
esac
