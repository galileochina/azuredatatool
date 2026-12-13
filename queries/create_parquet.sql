  COPY (
           SELECT *
           FROM read_csv(
             './input/input.csv',
             delim = ',',
             quote = '"',
             header = true,
             strict_mode = false,
             null_padding = true,
             sample_size = -1
           )
         ) TO './output/input.parquet' (FORMAT parquet, COMPRESSION zstd);
