#!/bin/bash

# Путь к лог-файлу
LOG_FILE="/var/log/monitoring.log"

# URL для мониторинга
URL="https://test.com/monitoring/testapi"

# Функция для записи в лог
log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Функция для проверки процесса
check_process() {
  if pgrep -x "test" > /dev/null; then
    log "Процесс 'test' запущен."
  else
    log "Процесс 'test' не запущен."
  fi
}

# Функция для проверки доступности сервера мониторинга
check_server() {
  if curl -s --head "$URL" | grep "200 OK" > /dev/null; then
    log "Сервер мониторинга доступен."
  else
    log "Сервер мониторинга недоступен."
  fi
}

# Основной цикл
while true; do
  check_process
  check_server
  sleep 60
done