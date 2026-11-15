while IFS='|' read -r name phrase; do
    printf '%s\n' "${phrase,,}" | python -m piper \
        --model uk_UA-ukrainian_tts-medium.onnx --output_file "../sounds/UA/$name.wav" || break
done <<'EOF'
ACTIVATE_OFFLINE_PROCESSING|Увімкнути режим без інтернету.
ACTIVATE_ONLINE_PROCESSING|Увімкнути режим з інтернетом.
ASK_AGAIN|Спробуйте ще раз.
BATTERY_STATUS|Рівень заряду батареї.
CHANGE_LANGUAGE|Змінити мову.
CHANGE_SOUND_LEVEL|Змінити гучність.
ENGLISH|Англійська.
GERMAN|Німецька.
RUSSIAN|Російська.
UKRAINIAN|Україньска.
HAND_FOUND|Руку виявлено.
KEEP_CAMERA|Тримайте камеру нерухомо кілька секунд.
LANGUAGE_SET|Мову змінено.
LEAVE|Вийти.
NO_HAND_FOUND|Руку не виявлено.
OFFLINE_MODE_SET|Увімкнено режим без інтернету.
ONLINE_MODE_SET|Увімкнено режим з інтернетом.
PHOTO_TAKEN|Знімок зроблено.
POINT_BLOCK|Вкажіть пальцем на потрібний фрагмент тексту.
READY_OPERATE|Пристрій готовий до роботи.
REPEAT_LAST_TEXT|Повторити останній текст.
SETTINGS|Налаштування.
TAKE_NEW_PHOTO|Зробити новий знімок.
TEXT_NOT_FOUND|Текст не знайдено.
TOGGLE_PROCESSING|Перемкнути режим обробки.
EOF