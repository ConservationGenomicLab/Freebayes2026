#!/bin/bash

# ==============================================================================
# CONFIGURACIÓN DE LA RUTA
# ==============================================================================
RUTA="/home/profes/Ecosur_2026/Freebayes/BWA"

# Nueva ruta de salida (los resultados finales se guardarán aquí)
SALIDA="/home/profes/Ecosur_2026/Freebayes/Resultados_BAM_ACT"

# Crear la carpeta de salida automáticamente si no existe
mkdir -p $SALIDA

# ==============================================================================
# PASO 1: GENERACIÓN DEL ARCHIVO DE IDENTIFICADORES
# ==============================================================================
# Listar los archivos BAM ordenados, remover la ruta y limpiar los prefijos/sufijos
# para guardar únicamente los nombres base de las muestras en Nombres.txt

 ls $RUTA/*_sorted.bam | sed "s|$RUTA/||g" | sed 's/_sorted.bam//g' | sed 's/HQ1_//g' > $RUTA/Nombres.txt

# ==============================================================================
# PASO 2: BUCLE PRINCIPAL PARA ELIMINAR DUPLICADOS PCR
# ==============================================================================
# Recorrer uno a uno los identificadores almacenados en el archivo Nombres.txt

for i in $(cat $RUTA/Nombres.txt); do

    # Ordenar el archivo BAM original por NOMBRE de lectura (requerido por fixmate)
    samtools sort -n "$RUTA"/HQ1_"${i}"_sorted.bam -o "$RUTA"/"${i}"_nameSort.bam

    # Sincronizar lecturas emparejadas y actualizar (Mate Flags)
    # samtools fixmate -m $RUTA/${i}_nameSort.bam $RUTA/${i}_fix.bam

    # Visualizar las primeras 5 líneas del encabezado para verificar el archivo fixmate
    # samtools view -H $RUTA/${i}_fix.bam | head -n 5

    # Eliminar el archivo intermedio ordenado por nombre para liberar espacio en disco
    # rm $RUTA/${i}_nameSort.bam

    # Volver a ordenar las lecturas del archivo corregido, ahora por COORDENADAS genómicas
    # samtools sort $RUTA/${i}_fix.bam -o $RUTA/${i}_sort.bam

    # Generar el índice (.bai) del archivo ordenado por coordenadas
    # samtools index $RUTA/${i}_sort.bam

    # Visualizar las primeras 5 líneas del encabezado para verificar el archivo ordenado
    # samtools view -H $RUTA/${i}_sort.bam | head -n 5

    # Eliminar el archivo intermedio de fixmate
    # rm $RUTA/${i}_fix.bam

    # Identificar y eliminar físicamente (-r) los duplicados PCR, indexando el archivo final
    # samtools markdup -r $RUTA/${i}_sort.bam $SALIDA/${i}_markdup.bam --write-index

    # Eliminar el archivo intermedio ordenado por coordenadas
    # rm $RUTA/${i}_sort.bam

    # Visualizar las primeras 5 líneas del encabezado del archivo final limpio sin duplicados
    # samtools view -H $SALIDA/${i}_markdup.bam | head -n 5

done

