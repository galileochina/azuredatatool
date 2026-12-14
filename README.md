# azuredatatool

A lightweight command-line tool that processes Azure CSV datasets and generates a summary bill of materials (BOM) at `output/output_summary_bom.csv`.

## Usage

1. Place your source dataset at `input/input.csv`.
2. Make sure the script is executable (first time only):
   ```bash
   chmod +x handledata.sh
   ```
3. Run the processing script from the repository root:
   ```bash
   ./handledata.sh
   ```
4. Retrieve the generated output at `output/output_summary_bom.csv`.

## Project Structure

```text
azuredatatool/
├── input/
│   └── input.csv                  # Source Azure dataset (ignored by Git)
├── output/
│   └── output_summary_bom.csv     # Generated BOM summary output in UTF-8
│   └── input.parquet              # Generated parquet file with input.csv 
├── queries/
│   └── create_parquet.sql         # duckdb command to generate a parquet 
│   └── export_summary.sql         # duckdb command to generate a summerize output 
├── handledata.sh                  # Data processing script
└── README.md
```
