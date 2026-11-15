while IFS='|' read -r name phrase; do
    printf '%s\n' "$phrase" | python -m piper \
        --model en_US-amy-low.onnx --output_file "./$name.wav" || break
done <<'EOF'
ACTIVATE_OFFLINE_PROCESSING|Switch to offline mode.
ACTIVATE_ONLINE_PROCESSING|Switch to online mode.
ASK_AGAIN|Please try again.
BATTERY_STATUS|Battery level.
CHANGE_LANGUAGE|Change language.
CHANGE_SOUND_LEVEL|Change volume.
ENGLISH|English.
GERMAN|German.
RUSSIAN|Russian.
UKRAINIAN|Ukrainian.
HAND_FOUND|Hand detected.
KEEP_CAMERA|Hold the camera steady for a few seconds.
LANGUAGE_SET|Language changed.
LEAVE|Exit.
NO_HAND_FOUND|No hand detected.
OFFLINE_MODE_SET|Offline mode is on.
ONLINE_MODE_SET|Online mode is on.
PHOTO_TAKEN|Photo taken.
POINT_BLOCK|Point your finger at the text you want to read.
READY_OPERATE|Device ready.
REPEAT_LAST_TEXT|Repeat the last text.
SETTINGS|Settings.
TAKE_NEW_PHOTO|Take a new photo.
TEXT_NOT_FOUND|No text found.
TOGGLE_PROCESSING|Switch processing mode.
EOF