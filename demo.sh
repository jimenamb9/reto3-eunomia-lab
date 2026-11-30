#!/usr/bin/env bash
# demo.sh - demo automatica. Uso: demo.sh [--completo]  (--completo anade el intercambio entre regiones)
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
t() { printf '\n\033[1;36m== %s\033[0m\n' "$*"; }
clear
t "1. Estado declarado: 4 participantes en 3 clusteres"
"$LAB/ops.sh" estado; sleep 4
t "2. Infraestructura como codigo: Terraform compara lo declarado con lo real"
(cd "$LAB/terraform" && terraform plan -no-color 2>&1 | grep -E 'No changes|Plan:' | head -2); sleep 3
t "3. ROMPEMOS: matamos base de datos, agente y wallet de Bob"
"$LAB/ops.sh" fallo bob 30602 > /tmp/fallo.log 2>&1 &
F=$!; sleep 25
t "4. Mientras tanto, el asistente diagnostica"
"$LAB/asistente.sh"; sleep 3
t "5. AHORA: pestana de Grafana (estado y latencia de identidad)"
sleep 20
t "6. Esperando a que termine la recuperacion..."
wait $F
grep -E 'ANTES|lista en|listo en|MISMA|credenciales|responde' /tmp/fallo.log
if [ "${1:-}" = "--completo" ]; then
  t "7. Intercambio entre regiones: carol (region-b) compra datos a bob"
  "$LAB/ops.sh" prueba carol bob 2>&1 | grep -E 'Step|HTTP [0-9]+|PASSED'
fi
t "FIN"
