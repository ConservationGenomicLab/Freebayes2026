#!/bin/bash

# CREAR EL ARCHIVO TXT QUE FALTA:
# Este comando busca todos los archivos _RG.bam en la carpeta y escribe sus rutas en el .txt
ls /home/profes/Ecosur_2026/Freebayes/BAM_ReadGroups/*_RG.bam > /home/profes/Ecosur_2026/Freebayes/BAM_ReadGroups/BamSinDuplicados_RG.txt

# Correr freebayes para hacer el llamado de SNPs con genoma de referencia (-f). Considera una profundidad de cobertura minima de 15 (--min-coverage) para llamar cada SNP. -L le daremos la lista de archivos que incluira para hacer el llamado; son archivos sin duplicados y con el encabezado de las lecturas modificados. Le indicamos que la salida es un archivo tipo variant calling format (vcf). 
freebayes-1.3.10-linux-amd64-static -f /home/profes/Ecosur_2026/Alignment/Ppardalis.fasta -L /home/profes/Ecosur_2026/Freebayes/BAM_ReadGroups/BamSinDuplicados_RG.txt --min-coverage 15 > /home/profes/Ecosur_2026/Freebayes/BAM_ReadGroups/Pterygoplychthys.vcf
