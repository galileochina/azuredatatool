set -euo pipefail

duckdb < queries/create_parquet.sql
duckdb < queries/export_summary.sql

src="output/output_summary.csv"
dst="output/output_summary_bom.csv"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

sed '1s/^\\xef\\xbb\\xbf//' "$src" > "$tmp"

printf '\xef\xbb\xbf' | cat - "$tmp" > "$dst"

rm -f "$src"

echo "test result"
duckdb -c "SELECT ROUND(SUM(TotalEarningAmountUSD), 2) AS grand_total_usd FROM read_csv_auto('$dst', header=true);"
duckdb -c "SELECT ROUND(SUM(EarningAmountUSD), 2) AS grand_total_usd FROM 'output/input.parquet';"
