while IFS='|' read -r name phrase; do
    printf '%s\n' "$phrase" | python -m piper \
        --model ru_RU-irina-medium.onnx --output_file "./$name.wav" || break
done <<'EOF'
ACTIVATE_OFFLINE_PROCESSING|Включить режим без интернета.
ACTIVATE_ONLINE_PROCESSING|Включить режим с интернетом.
ASK_AGAIN|Попробуйте ещё раз.
BATTERY_STATUS|Уровень заряда батареи.
CHANGE_LANGUAGE|Изменить язык.
CHANGE_SOUND_LEVEL|Изменить громкость.
ENGLISH|Английский.
RUSSIAN|Русский.
UKRAINIAN|Украинский.
GERMAN|Немецкий.
HAND_FOUND|Рука обнаружена.
KEEP_CAMERA|Держите камеру неподвижно несколько секунд.
LANGUAGE_SET|Язык изменён.
LEAVE|Выйти.
NO_HAND_FOUND|Рука не обнаружена.
OFFLINE_MODE_SET|Включён режим без интернета.
ONLINE_MODE_SET|Включён режим с интернетом.
PHOTO_TAKEN|Снимок сделан.
POINT_BLOCK|Укажите пальцем на нужный фрагмент текста.
READY_OPERATE|Устройство готово к работе.
REPEAT_LAST_TEXT|Повторить последний текст.
SETTINGS|Настройки.
TAKE_NEW_PHOTO|Сделать новый снимок.
TEXT_NOT_FOUND|Текст не найден.
TOGGLE_PROCESSING|Переключить режим обработки.
EOF