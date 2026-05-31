#!/bin/bash
# ==============================================================================
# CONFIGURACIÓN DE LAS RUTAS
# ==============================================================================
# Carpeta de entrada: Donde se guardó el VCF tras el filtro de Hardy-Weinberg
ENTRADA="/home/profes/Ecosur_2026/Freebayes/Variantes_Filtradas"

# Nueva carpeta de salida: Para los análisis de Ligamiento y la base de datos final
SALIDA="/home/profes/Ecosur_2026/Freebayes/Datos_Finales_LD"

# Crear la nueva carpeta de salida automáticamente si no existe
mkdir -p $SALIDA

# Vamos a estimar el valor de desequilibrio de ligamiento y obtener la lista de sitios con valores de r2 mayores a 0.7.
vcftools --vcf $ENTRADA/Pterygoplychthys_fil2.recode.vcf --geno-r2 --min-r2 0.7

#Extraemos informacion del archivo de salida con la lista de loci que queremos excluir.
cat out.geno.ld | cut -f1-2 > excluir.txt
grep -v "CHR" excluir.txt > exclude_LD.txt
uniq exclude_LD.txt > LD_unicos.txt


# Corremos nuevamente vcftools para eliminar los loci de la lista que son aquellos con valores de DL > 0.7.
vcftools --vcf $ENTRADA/Pterygoplychthys_fil2.recode.vcf --exclude-positions LD_unicos.txt --recode --out $SALIDA/Pterygoplychthys_LD

# Cuantos SNPs tenia antes del filtro y con cuantos SNPs me quede despues de aplicar el filtro.
# Que caracteristicas tiene esta base de datos respecto a la que obtuvimos con los filtros anteriores.
