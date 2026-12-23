#!/usr/bin/env bash
# Reports UP or DOWN from the HTTP status code
URL=${1:-https://wisecow.local}

# -k allows our self-signed certificate
code=$(curl -k -s -o /dev/null -w '%{http_code}' --max-time 10 "$URL")

if [[ $code =~ ^[23] ]]; then status=UP; else status=DOWN; fi

echo "$(date '+%F %T') $status $URL (HTTP $code)" | tee -a app_health.log
