#!/bin/bash
HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 10 http://localhost)
CURL_STATUS=$?

if [ "$CURL_STATUS" -eq 0 ] && [ "$HTTP_CODE" = "200" ]; then
    echo "OK"
    exit 0
else
    echo "FAIL: HTTP code $HTTP_CODE"
    exit 1
fi
