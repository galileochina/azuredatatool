SET memory_limit = '8GB';

COPY (
  SELECT
    lever AS "level",
    productName AS "ProductName",
    meterName AS "MeterName",
    customerName AS "CustomerName",
    city AS "City",
    state AS "State",
    postalCode AS "Postcode",
    countryCode AS "CountryID",
    earningRate AS "EarningRate",
    SUM(CAST(quantity AS DECIMAL(18, 8))) AS "TotalQuantity",
    SUM(CAST(earningAmountUSD AS DECIMAL(18, 8))) AS "TotalEarningAmountUSD"
  FROM 'output/input.parquet'
  GROUP BY
    lever,
    productName,
    meterName,
    customerName,
    city,
    state,
    postalCode,
    countryCode,
    earningRate
  ORDER BY "TotalEarningAmountUSD" DESC NULLS LAST
) TO 'output/output_summary.csv' (HEADER, DELIMITER ',');
