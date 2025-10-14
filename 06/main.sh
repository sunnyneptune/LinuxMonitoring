#!/bin/bash

goaccess ../04/*.log --log-format=COMBINED > index.html

# Запуск GoAccess с детальными опциями
#goaccess ../04/*.log \
 # --log-format=COMBINED \  # Формат логов (COMBINED — стандартный)
  #--output=index.html \    # Вывод в HTML-файл
 # --real-time-html \       # Включить режим реального времени (обновление отчёта автоматически)
 # --port=7890 \            # Порт для веб-сервера (по умолчанию 7890)
 # --daemonize \            # Запустить в фоне как демон
 # --html-report-title="Детальный анализ логов (Часть 5)" \  # Заголовок отчёта
 # --geoip-database=/usr/share/GeoIP/GeoIP.dat \  # Если нужно геолокацию (установите GeoIP базу, если не установлена)
 # --ignore-crawlers \      # Игнорировать ботов/краулеров для чистоты статистики
 # --all-static-files \     # Включить анализ статических файлов
 # --browsers-file=/etc/goaccess/browsers.list \  # Файл с списком браузеров (если нужно кастомизировать)
  #--keep-last=7            # Хранить данные за последние 7 дней для трендов

# Сообщение об успешном запуске
echo "GoAccess запущен. Откройте в браузере: http://127.0.0.1:7890"
