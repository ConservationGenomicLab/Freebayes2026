#!/bin/bash

for i in $(cat Nombres4.txt); do
echo "Processing sample $i"
samtools view -bS $i.sam > $i.bam

samtools view $i.sam | wc -l
samtools view $i.bam | wc -l

done

#mv *.sam SAM_files
#mv *.bam ../BAM_files
