#!/bin/bash

URL="https://www.example.com"
LOG_FILE="/home/ubuntu/ping_test.log"
EMAIL="vibhutijain@gmail.com"
TIMEOUT=20

TIMESTAMP=$(date "+%Y-%M-%D-%H:%M:%S")

HTTP_STATUS=$(curl -o /dev/null -s -w "%{http_code}" --max-time "$TIMEOUT" "$URL")

if [ "$HTTP_STATUS" -ne 200 ]; then
        echo "$TIMESTAMP | ALERT | Website DOWN | Status Code: $HTTP_STATUS" >> "$LOG_FILE"

        echo "Website ${URL} is down, Status Code: ${HTTP_STATUS}" | mail -s "Website Down Alert" ${EMAIL}
else
        echo "$TIMESTAMP | OK | Website UP | Status Code: $HTTP_STATUS" >> "$LOG_FILE"
fi
