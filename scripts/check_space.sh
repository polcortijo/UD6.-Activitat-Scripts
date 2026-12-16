
#!/bin/bash
# Descripció: Comprova l'espai ocupat per un directori.
# Autor: [Nom i cognoms]
# Data: 16/12/2026

if [ "$#" -eq 0 ]; then
    echo "Error: Cal indicar un directori."
    exit 1
fi

directori="$1"

if [ ! -d "$directori" ]; then
    echo "Error: El directori indicat no existeix."
    exit 2
fi

espai=$(du -sh "$directori" | cut -f1)

echo "L'espai ocupat pel directori $directori és de $espai."

exit 0
