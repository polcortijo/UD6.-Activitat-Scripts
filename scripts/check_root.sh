
#!/bin/bash
# Descripció: Comprova si l'usuari és root.
# Autor: [Nom i cognoms]
# Data: 16/12/2026

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari."
    exit 1
fi

echo "Usuari actual: $(whoami)"
echo "Directori de treball: $PWD"

exit 0
