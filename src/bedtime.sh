#!/usr/bin/env bash

# Détecter l'utilisateur connecté à la session graphique
GRAPHICAL_USER=$(who | grep -m1 '(:0\|tty[0-9])' | awk '{print $1}')
if [ -z "$GRAPHICAL_USER" ]; then
    GRAPHICAL_USER=$(who | head -1 | awk '{print $1}')
fi

# Exporter DISPLAY et DBUS_SESSION_BUS_ADDRESS pour fonctionner depuis cron
export DISPLAY=:0
export DBUS_SESSION_BUS_ADDRESS=$(
    grep -z DBUS_SESSION_BUS_ADDRESS \
        /proc/$(pgrep -u "$GRAPHICAL_USER" gnome-session | head -1)/environ \
        2>/dev/null | tr -d '\0' | sed 's/DBUS_SESSION_BUS_ADDRESS=//'
)

SCRIPT_PATH="$(realpath "$0")"

MESSAGE="🌙  Il est 21h30...\n\nC'est l'heure d'aller se coucher !\n\n😴  Ton oreiller t'attend avec impatience."

zenity --question \
    --title="Bedtime !" \
    --text="$MESSAGE" \
    --ok-label="⏰  Rappel dans 10 min" \
    --cancel-label="😴  Bonne nuit !" \
    --width=350 \
    --no-wrap \
    2>/dev/null

if [ $? -eq 0 ]; then
    # Snooze : relancer le script dans 10 minutes
    (sleep 600 && "$SCRIPT_PATH") &
    disown
fi
