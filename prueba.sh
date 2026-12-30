#!/bin/sh
# Un PR recién sacado de borrador no puede salir en verde con el check de cuando lo era. Uso: ./prueba.sh (necesita jq).
set -eu
aqui=$(cd "$(dirname "$0")" && pwd)
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
export D="$d"

cat > "$d/gh" <<'GH'
#!/bin/sh
for filtro; do :; done  # el -q va el último
case "$*" in
  "pr view"*) printf '{"headRefOid":"abcdef1234","headRefName":"r","state":"OPEN","isDraft":%s}' "$(cat "$D/borrador")" ;;
  *check-runs*) cat "$D/checks" ;;
  *) echo '[]' ;;
esac | jq -r "$filtro"
GH
# Cada espera es el rato en que centinela acaba la revisión de verdad.
cat > "$d/sleep" <<'SLEEP'
#!/bin/sh
echo x >> "$D/esperas"
cp "$D/despues" "$D/checks"
SLEEP
chmod +x "$d/gh" "$d/sleep"

viejo='{"started_at":"1","conclusion":"success","output":{"title":"Sin problemas","summary":"Bien.\n\nSin revisión de Claude: es un borrador."}}'
nuevo='{"started_at":"2","conclusion":"failure","output":{"title":"Con pegas","summary":"Mal."}}'
prueba() {  # qué, ¿borrador?, checks, salida esperada, esperas
  echo "$2" > "$d/borrador"
  printf '{"check_runs":[%s]}' "$3" > "$d/checks"
  printf '{"check_runs":[%s,%s]}' "$viejo" "$nuevo" > "$d/despues"
  : > "$d/esperas"
  sale=0
  PATH="$d:$PATH" "$aqui/gh-centinela" 1 o/r > "$d/salida" 2>&1 || sale=$?
  esperas=$(grep -c x "$d/esperas" || true)
  [ "$sale $esperas" = "$4 $5" ] || { echo "MAL: $1 (sale $sale, $esperas esperas)"; cat "$d/salida"; exit 1; }
  echo "bien: $1"
}
prueba "sacado de borrador: espera al check nuevo" false "$viejo" 1 1
prueba "sigue en borrador: vale el suyo" true "$viejo" 0 0
prueba "con el check nuevo: no espera" false "$viejo,$nuevo" 1 0
