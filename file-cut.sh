#!/bin/bash

fichero=$1
lineas=$(wc -l < "$fichero")
mitad=$((lineas/4/2*4))
head -n "$mitad" "$fichero" > "$fichero.tmp"
mv "$fichero.tmp" "$fichero"
echo "$fichero: $lineas lineas -> $mitad lineas"
