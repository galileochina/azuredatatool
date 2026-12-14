duckdb < queries/create_parquet.sql     

duckdb < queries/export_summary.sql    

printf '\xef\xbb\xbf' | cat - output/output_summary.csv > output/output_summary_bom.csv

rm output/output_summary.csv

echo "test result"
duckdb -c "SELECT ROUND(SUM(TotalEarningAmountUSD), 2) AS grand_total_usd FROM 'output/output_summary_bom.csv';"

duckdb -c "SELECT ROUND(SUM(EarningAmountUSD), 2) AS grand_total_usd FROM 'output/input.parquet';"
