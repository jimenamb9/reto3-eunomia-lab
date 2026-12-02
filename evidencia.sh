#!/usr/bin/env bash
# evidencia.sh: captura el estado real del laboratorio en docs/evidencia/ (solo lectura; --pruebas repite los intercambios)
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
OUT=$LAB/docs/evidencia; mkdir -p "$OUT"
S(){ local n=$1; shift; { echo "# $(date -Is)"; echo "# \$ $*"; "$@" 2>&1; } > "$OUT/$n.txt" || true; echo "ok $n"; }
S 01-versiones bash -c 'docker --version; kind --version; kubectl version --client; helm version --short; terraform version | head -1; openssl version'
S 02-agentes cat "$LAB/agentes.txt"
S 03-estado "$LAB/ops.sh" estado
S 04-terraform-plan bash -c "cd '$LAB/terraform' && terraform plan -no-color"
S 05-pods bash -c 'for c in kind-eunomia kind-region-b kind-region-c; do echo "== $c"; kubectl --context $c get pods -A; done'
S 06-helm bash -c 'for c in kind-eunomia kind-region-b kind-region-c; do echo "== $c"; helm --kube-context $c list -A; done'
S 07-docker docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
if [ "$1" = "--pruebas" ]; then
  S 08-prueba-carol-bob "$LAB/ops.sh" prueba carol bob
  S 09-prueba-dave-alice "$LAB/ops.sh" prueba dave alice
  S 10-prueba-bob-alice "$LAB/ops.sh" prueba bob alice
fi
echo "Guardado en $OUT"
