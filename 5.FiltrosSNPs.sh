#!/bin/bash

# ==============================================================================
# CONFIGURACIÓN DE LAS RUTAS
# ==============================================================================
# Carpeta de entrada: Donde se encuentra el archivo VCF original
ENTRADA="/home/profes/Ecosur_2026/Freebayes/BAM_ReadGroups"

# Nueva carpeta de salida: Dedicada exclusivamente para los archivos filtrados
SALIDA="/home/profes/Ecosur_2026/Freebayes/Variantes_Filtradas"

# Crear la nueva carpeta de salida automáticamente si no existe
mkdir -p $SALIDA

# Primero haremos filtros para quedarnos con SNPs bialelicos con profundidad minima de 5 y maxima de 200 con frecuencia alelica min>
vcftools --vcf $ENTRADA/Pterygoplychthys.vcf --min-alleles 2 --max-alleles 2 --min-meanDP 5 --max-meanDP 200 --maf 0.05 --max-missing 0.05Pterygoplichthys_filtroBasico --recode --stdout > $SALIDA/Pterygoplichthys_filtroBasico

# Cuantos SNPs habia inicialmente y cuantos me quedaron despues de aplicar los filtros

# Haremos un segundo filtro considerando las desviaciones del equilibrio de Hardy-Weinberg con un valor de p de 0.00001
vcftools --vcf $SALIDA/Pterygoplichthys_filtroBasico --hwe 0.00001 --recode --out $SALIDA/Pterygoplychthys_fil2
