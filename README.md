# azuredatatool

A lightweight command-line tool that processes Azure CSV datasets and generates a summary bill of materials (BOM) at `output/output_summary_bom.csv`.

## Usage

1. Place your source dataset at `input/input.csv`.
2. Make sure the script is executable (first time only):
   ```bash
   chmod +x handledata.sh

./handledata.sh

Retrieve the generated output at output/output_summary_bom.csv


azuredatatool/
├── input/
│   └── input.csv                  # Source Azure dataset (ignored by Git)
├── output/
│   └── output_summary_bom.csv     # Generated BOM summary output
├── handledata.sh                  # Data processing script
└── README.md
