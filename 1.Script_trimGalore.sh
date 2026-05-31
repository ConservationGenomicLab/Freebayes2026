for infile in *_R1_001.fastq.gz; do
    # Extract the base name (e.g., sampleA_R1_001.fq.gz becomes sampleA_R1_001)
    base=$(basename "$infile" _R1_001.fastq.gz)

    # Construct the name for the second read file
    second="${base}_R2_001.fastq.gz"

    # Define the output directory
    output_dir="Trimmed"
    #mkdir -p "$output_dir" # Create directory if it doesn't exist

    # Run trim_galore on the paired files, specifying output directory and quality
    ./trim_galore --quality 25 --paired -o "$output_dir" "$infile" "$second" --retain_unpaired
done
