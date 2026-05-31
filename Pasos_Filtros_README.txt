##############################################################
# Autor: Gabriela CAstellanos Morales 26.05.2026
# Adscripcion: Laboratorio de Genética y Genómica de la Conservación. ECOSUR-Villahermosa 
##############################################################
# Este documento es un archivo readme para describir el workflow para llamados de SNPs a partir de un subset de datos de Pterygoplichthys sp generados por RRG(Representacion Reducida del Genoma).
#############################################################
# 1. Control de Calidad de Reads: Revisar las lecturas crudas (FastQC), Realizar filtrado de calidad y eliminar adaptadores (TrimGalore/Trimmomatic)
# 2. Mapeo de lecturas a genoma de referencia (BWA)
#############################################################
# 3. Filtrado de lecturas mapeadas (eliminar duplicados)
# 4. Hacer sort en lecturas mapeadas sin duplicados
# 5. Incorporar la clave de la muestra en el RG de las lecturas de cada individuo con Picard
# 6. Llamado de SNPs con freebayes
# 7. Filtros básicos de SNPs con vcftools (bialélicos, maf, mac, depth, max-missing)
# 8. Filtros adicionales de SNPs con vcftools (hwe)
# 9.. Calcular DL con vcftools
# 10. Elimnar sitios con DL > 0.7 con bash y vcftools
# 11. Calcular estadísticos de depth, relatedness con vcftools
# 12. Convertir a formato plink con vcftools
# 13. Hacer análisis de genética de poblaciones con R y otros programas
