#!/usr/bin/env bash
# sincronizar-db.sh: tras reiniciar el Codespace, corrige en la BD de cada agente las direcciones guardadas
# (participants, dids, catalog_data_services, connector_instances) y reinicia los agentes.
# Uso: ./sincronizar-db.sh [--seco]   (--seco solo muestra el SQL)
LAB=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
mkdir -p "$LAB/respaldo"
expr='t'
while read -r n p c <&3; do
  ip=$(docker inspect -f '{{(index .NetworkSettings.Networks "kind").IPAddress}}' "${c}-control-plane") || exit 1
  expr="regexp_replace($expr, '172\\.22\\.0\\.[0-9]+:$p', '$ip:$p', 'g')"
  expr="regexp_replace($expr, 'agent\\.$n\\.svc\\.cluster\\.local:16[0-9][0-9]', '$ip:$p', 'g')"
done 3< <(grep -vE '^[[:space:]]*(#|$)' "$LAB/agentes.txt")
sql="CREATE FUNCTION pg_temp.f(t text) RETURNS text LANGUAGE sql AS \$\$ SELECT $expr \$\$;
UPDATE participants SET base_url=pg_temp.f(base_url), extra_fields=pg_temp.f(extra_fields::text)::jsonb;
UPDATE dids SET did_document=pg_temp.f(did_document::text)::jsonb, service=pg_temp.f(service::text)::jsonb;
UPDATE catalog_data_services SET dcat_endpoint_url=pg_temp.f(dcat_endpoint_url);
UPDATE connector_instances SET metadata=pg_temp.f(metadata::text)::jsonb, configuration_parameters=pg_temp.f(configuration_parameters::text)::jsonb, authentication=pg_temp.f(authentication::text)::jsonb, interaction=pg_temp.f(interaction::text)::jsonb;"
[ "$1" = "--seco" ] && { echo "$sql"; exit 0; }
while read -r n p c <&3; do
  ctx=kind-$c
  echo "== $n ($ctx)"
  kubectl --context "$ctx" exec -n "$n" db-0 -- sh -c 'pg_dump -U "$POSTGRES_USER" "$POSTGRES_DB"' > "$LAB/respaldo/$n-db-$(date +%H%M%S).sql" || { echo "backup falló, paro"; exit 1; }
  printf '%s\n' "$sql" | kubectl --context "$ctx" exec -i -n "$n" db-0 -- sh -c 'psql -v ON_ERROR_STOP=1 -1 -q -U "$POSTGRES_USER" "$POSTGRES_DB"' || { echo "UPDATE falló en $n, paro"; exit 1; }
  kubectl --context "$ctx" -n "$n" rollout restart deploy/agent > /dev/null
done 3< <(grep -vE '^[[:space:]]*(#|$)' "$LAB/agentes.txt")
echo "agentes reiniciados; espero 40 s de calentamiento"; sleep 40
"$LAB/ops.sh" estado
