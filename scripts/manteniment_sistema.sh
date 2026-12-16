
#!/bin/bash
# Descripció: Realitza el manteniment automàtic del sistema.
# Autor: [Nom i cognoms]
# Data: 16/12/2026

fitxer_log="/var/log/manteniment_sox.log"

# Redirigim la sortida i els errors al fitxer de registre.
exec >> "$fitxer_log" 2>&1

# Funció per escriure línies amb data i hora.
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

log "Inici del manteniment del sistema."

# Neteja de fitxers temporals de més de 7 dies.
if find /tmp -type f -mtime +7 -delete; then
    log "Neteja de fitxers temporals completada."
else
    log "Error durant la neteja de fitxers temporals."
fi

# Comprovació de l'espai ocupat a la partició arrel.
us=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

log "Ús actual de la partició arrel: ${us}%."

# Comprovació de si supera el 80%.
if [ "$us" -gt 80 ]; then
    log "[ALERTA] Espai en disc ocupat per sobre del 80% (Ús actual: ${us}%)"
else
    log "L'espai en disc està dins dels límits."
fi

log "Manteniment finalitzat."

exit 0

# Crontab de root: cada diumenge a les 02:00.
# 0 2 * * 0 /bin/bash /home/ubuntu/Scripts-Bash/scripts/manteniment_sistema.sh
