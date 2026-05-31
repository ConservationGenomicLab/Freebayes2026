#!/bin/bash

for i in $(cat Nombres.txt); do
 samtools index ${i}_RG.bam
done
