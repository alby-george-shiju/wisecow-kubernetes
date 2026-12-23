#!/usr/bin/env bash
# Alerts when CPU, memory, disk or process count exceeds a threshold
LOG=system_health.log

log() { echo "$(date '+%F %T') $*" | tee -a "$LOG"; }

check() {  # name value limit
  if [ "$2" -gt "$3" ]; then log "ALERT: $1 is $2 (limit $3)"
  else log "OK: $1 is $2 (limit $3)"; fi
}

cpu=$(top -bn2 -d1 | awk -F',' '/Cpu\(s\)/ {idle=$4} END {print int(100-idle)}')
mem=$(free | awk '/^Mem:/ {print int(($2-$7)*100/$2)}')
disk=$(df -P / | awk 'NR==2 {print int($5)}')
procs=$(ps -e --no-headers | wc -l)

check "CPU %" "$cpu" 80
check "Memory %" "$mem" 80
check "Disk %" "$disk" 80
check "Process count" "$procs" 500

log "Top 5 processes by CPU:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6 | tee -a "$LOG"
