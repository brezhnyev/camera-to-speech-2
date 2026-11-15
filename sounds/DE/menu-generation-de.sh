while IFS='|' read -r name phrase; do
    printf '%s\n' "$phrase" | python -m piper \
        --model de_DE-thorsten-low.onnx --output_file "./$name.wav" || break
done <<'EOF'
ACTIVATE_OFFLINE_PROCESSING|Offline-Modus einschalten.
ACTIVATE_ONLINE_PROCESSING|Online-Modus einschalten.
ASK_AGAIN|Bitte versuchen Sie es noch einmal.
BATTERY_STATUS|Akkustand.
CHANGE_LANGUAGE|Sprache ändern.
CHANGE_SOUND_LEVEL|Lautstärke ändern.
ENGLISH|Englisch.
GERMAN|Deutsch.
RUSSIAN|Russisch.
UKRAINIAN|Ukrainisch.
HAND_FOUND|Hand erkannt.
KEEP_CAMERA|Halten Sie die Kamera ein paar Sekunden lang ruhig.
LANGUAGE_SET|Sprache geändert.
LEAVE|Verlassen.
NO_HAND_FOUND|Keine Hand erkannt.
OFFLINE_MODE_SET|Offline-Modus ist eingeschaltet.
ONLINE_MODE_SET|Online-Modus ist eingeschaltet.
PHOTO_TAKEN|Foto aufgenommen.
POINT_BLOCK|Zeigen Sie mit dem Finger auf die gewünschte Textstelle.
READY_OPERATE|Das Gerät ist bereit.
REPEAT_LAST_TEXT|Letzten Text wiederholen.
SETTINGS|Einstellungen.
TAKE_NEW_PHOTO|Neues Foto aufnehmen.
TEXT_NOT_FOUND|Kein Text gefunden.
TOGGLE_PROCESSING|Verarbeitungsmodus wechseln.
EOF