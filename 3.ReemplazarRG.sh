#!/bin/bash

# ==============================================================================
# CONFIGURACIÓN DE LA RUTA
# ==============================================================================
# ==============================================================================
BAM="/home/profes/Ecosur_2026/Freebayes/BWA"

# Carpeta de entrada (Donde el script anterior guardó los BAM limpios de duplicados)
ENTRADA="/home/profes/Ecosur_2026/Freebayes/Resultados_BAM"

# Nueva carpeta de salida (Donde se guardarán los archivos con Read Groups)
SALIDA="/home/profes/Ecosur_2026/Freebayes/BAM_ReadGroups"

# Crear la carpeta de salida automáticamente si no existe
mkdir -p $SALIDA
# ==============================================================================
# PASO 1: GENERACIÓN DEL ARCHIVO NOMBRES.TXT
# ==============================================================================
# Listar los archivos BAM originales, limpiar la ruta, prefijos y sufijos
# para aislar el nombre base de cada muestra y guardarlo en Nombres.txt
ls $BAM/*_sorted.bam | sed "s|$BAM/||g" | sed 's/_sorted.bam//g' | sed 's/HQ1_//g' > $ENTRADA/Nombres.txt

# ==============================================================================
# PASO 2: BUCLE PARA ASIGNAR GRUPOS DE LECTURA (READ GROUPS) CON PICARD
# ==============================================================================
# Recorre uno a uno los identificadores almacenados en el archivo Nombres.txt
for i in $(cat $ENTRADA/Nombres.txt); do

    # Picard AddOrReplaceReadGroups modifica el encabezado (header) del archivo BAM.
    # Esto le asigna una identidad única a las lecturas de cada individuo.
    picard-tools AddOrReplaceReadGroups \
        I=$ENTRADA/${i}_markdup.bam \
        O=$SALIDA/${i}_RG.bam \
        RGID=${i} \
        RGLB=${i} \
        RGPL=ILLUMINA \
        RGPU=unit1 \
        RGSM=${i}

done

