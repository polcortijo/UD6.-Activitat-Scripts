
#!/bin/bash
# Descripció: Crea usuaris a partir d'un fitxer de text.
# Autor: [Nom i cognoms]
# Data: 16/12/2026

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Cal executar aquest script com a root."
    exit 1
fi

if [ "$#" -ne 1 ]; then
    echo "Ús: ./alta_massiva.sh <fitxer>"
    exit 2
fi

fitxer="$1"

if [ ! -f "$fitxer" ]; then
    echo "Error: El fitxer no existeix."
    exit 3
fi

processar_usuari() {
    local usuari="$1"
    local contrasenya="$2"

    if [ -z "$usuari" ] || [ -z "$contrasenya" ]; then
        echo "Línia incorrecta: falten dades."
        return
    fi

    if id "$usuari" &>/dev/null; then
        echo "L'usuari $usuari ja existeix."
    else
        if useradd -m -s /bin/bash "$usuari" &&
           echo "$usuari:$contrasenya" | chpasswd; then
            echo "Usuari $usuari creat correctament."
        else
            echo "Error en crear l'usuari $usuari."
        fi
    fi
}

total=0

while IFS=: read -r usuari contrasenya || [ -n "$usuari" ]; do
    total=$((total + 1))
    processar_usuari "$usuari" "$contrasenya"
done < "$fitxer"

echo "Total de línies processades: $total"
