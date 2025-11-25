# Мониторинг процесса (test) в Linux

Этот проект представляет собой Bash-скрипт и systemd-юниты для мониторинга процесса **test** в среде Linux.  
Скрипт запускается автоматически по таймеру systemd, проверяет состояние процесса, фиксирует перезапуски, отправляет запрос на внешний мониторинговый сервер и ведёт лог-файл.

---

## 🔧 Функциональность

### ✔ Проверка состояния процесса
Скрипт определяет, запущен ли процесс с именем `test` (или любым другим, указанным в переменной `PROCESS_NAME`).

### ✔ Определение перезапуска
PID текущего процесса сравнивается с предыдущим PID, сохранённым в файле:

/tmp/test_prev.pid

shell
Копировать код

Если PID изменился → фиксируется перезапуск процесса.

### ✔ HTTPS-проверка внешнего мониторинга
Если процесс работает, выполняется HTTPS-запрос:

https://test.com/monitoring/test/api

markdown
Копировать код

- Если сервер отвечает `200 OK` — запись о нормальной работе  
- Если сервер недоступен — запись о недоступности мониторинга

### ✔ Логирование
Все события записываются в:

/var/log/monitoring.log

yaml
Копировать код

---

## 📁 Структура репозитория

monitor_test.sh — основной Bash-скрипт мониторинга
monitor_test.service — юнит systemd для запуска скрипта
monitor_test.timer — таймер systemd (каждую минуту)
README.md — документация

yaml
Копировать код

---

## 🛠 Установка и настройка

### 1. Скопировать скрипт
```bash
sudo cp monitor_test.sh /usr/local/bin/monitor_test.sh
sudo chmod +x /usr/local/bin/monitor_test.sh
2. Установить systemd-service
bash
Копировать код
sudo cp monitor_test.service /etc/systemd/system/
3. Установить systemd-timer
bash
Копировать код
sudo cp monitor_test.timer /etc/systemd/system/
4. Перезагрузить конфигурацию systemd
bash
Копировать код
sudo systemctl daemon-reload
5. Включить и запустить таймер
bash
Копировать код
sudo systemctl enable monitor_test.timer
sudo systemctl start monitor_test.timer
📡 Проверка работы
Посмотреть статус таймера
bash
Копировать код
systemctl status monitor_test.timer
Запустить сервис вручную
bash
Копировать код
systemctl start monitor_test.service
Проверить лог
bash
Копировать код
tail -f /var/log/monitoring.log
⚙️ Настройка под свои нужды
Вы можете изменить:

Имя мониторируемого процесса — переменная PROCESS_NAME

URL мониторингового API — переменная API_URL

Путь к лог-файлу — LOG_FILE

Интервал проверки — изменить в monitor_test.timer

📌 Требования
Linux с поддержкой systemd

Bash

curl

