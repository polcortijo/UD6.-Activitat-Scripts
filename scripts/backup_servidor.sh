
#!/bin/bash
# Descripció: Crea una còpia de seguretat comprimida.
# Autor: [Nom i cognoms]
# Data: 16/12/2026

if [ "$#" -ne 2 ]; then
    echo "Ús: ./backup_servidor.sh <origen> <destinació>"
    exit 1
fi

origen="$1"
destinacio="$2"

if [ ! -d "$origen" ]; then
    echo "Error: El directori d'origen no existeix."
    exit 2
fi

mkdir -p "$destinacio"

data=$(date +%Y%m%d_%H%M%S)
nom_backup="backup_${data}.tar.gz"

tar -czf "$destinacio/$nom_backup" \
    -C "$(dirname "$origen")" "$(basename "$origen")"

if [ $? -eq 0 ]; then
    echo "Còpia de seguretat creada correctament."
    echo "Fitxer: $destinacio/$nom_backup"
    exit 0
else
    echo "Error en crear la còpia de seguretat."
    exit 3
fi
