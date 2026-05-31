#!/bin/bash

for i in $(cat Nombres4.txt); do
echo "Processing sample $i"
bwa mem /Volumes/BACKUPS/PNUD/Datos_GBS/Genomas_Referencia/ncbi_dataset/data/GCA_050231285.1/GCA_050231285.1_ASM5023128v1_genomic.fna "${i}_R1_001_val_1.fq.gz" "${i}_R2_001_val_2.fq.gz" > "${i}.sam"
#samtools view -bS - > $i.bam

done

#samtools view $infile.sam | wc -l
#samtools view $infile.bam | wc -l

#done

#mv *.sam SAM_files
#mv *.bam BAM_files
