#!/bin/bash

LOG_FILE="/var/log/monitoring.log"
PROCESS_NAME="sleep"        # Sınaq üçün sleep. İşdə test yazacaqsan.
PID_FILE="/tmp/test_prev.pid"
API_URL="https://test.com/monitoring/test/api"

# Proses işləyir?
if pgrep "$PROCESS_NAME" > /dev/null; then
    CURRENT_PID=$(pgrep "$PROCESS_NAME")
    PREV_PID=$(cat $PID_FILE 2>/dev/null)

    # Restart aşkarlanıbsa
    if [ "$CURRENT_PID" != "$PREV_PID" ]; then
        echo "$(date): Proses $PROCESS_NAME restart edilib! (PID: $CURRENT_PID)" >> $LOG_FILE
        echo "$CURRENT_PID" > $PID_FILE
    else
        echo "$(date): Proses $PROCESS_NAME normal işləyir." >> $LOG_FILE
    fi

    # API-ə request
    if ! curl -s --head --request GET $API_URL | grep "200 OK" > /dev/null; then
        echo "$(date): Monitoring server is unreachable!" >> $LOG_FILE
    else
        echo "$(date): Monitoring server is OK." >> $LOG_FILE
    fi

else
    echo "$(date): Proses $PROCESS_NAME işləmir!" >> $LOG_FILE
fi

