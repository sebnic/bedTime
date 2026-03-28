#!/usr/bin/env bash

# Script de configuration interactif pour bedtime
# Demande l'heure du coucher et configure le crontab utilisateur

echo ""
echo "╔══════════════════════════════════════╗"
echo "║  🌙  Configuration Bedtime Reminder  ║"
echo "╚══════════════════════════════════════╝"
echo ""

# Demander l'heure
read -r -p "Heure du coucher (format HH:MM, ex: 21:30) : " BEDTIME

# Validation du format HH:MM
if [[ ! "$BEDTIME" =~ ^([01]?[0-9]|2[0-3]):[0-5][0-9]$ ]]; then
    echo "Format invalide. Utilisation de 21:30 par défaut."
    BEDTIME="21:30"
fi

HOUR=$(echo "$BEDTIME" | cut -d: -f1)
MIN=$(echo "$BEDTIME" | cut -d: -f2)

# Supprimer toute entrée bedtime existante, puis ajouter la nouvelle
(crontab -l 2>/dev/null | grep -v '/usr/bin/bedtime') | crontab -
(crontab -l 2>/dev/null; echo "$MIN $HOUR * * * /usr/bin/bedtime") | crontab -

echo ""
echo "✅  Bedtime configuré à ${HOUR}h${MIN} tous les jours."
echo "    Entrée cron ajoutée pour l'utilisateur : $(whoami)"
echo ""
