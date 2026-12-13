### Update and Commit `README.md`

1. **Write the updated `README.md`**:
   ```bash
   cat << 'EOF' > README.md
   # azuredatatool

   A utility for processing Azure CSV datasets and generating a summary bill of materials (BOM).

   ## Usage

   1. Place your input CSV file at `input/input.csv`.
   2. Run the processing script:
      ```bash
      ./handledata.sh
      ```
   3. Find the generated summary output at `output_summary_bom.csv`.
   EOF
