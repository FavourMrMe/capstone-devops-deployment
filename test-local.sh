#!/usr/bin/env bash
# Local evidence script for Stages 2 and 3. Run from the project root.
# Saves a timestamped log you can screenshot or attach to your documentation.
set -u

URL="http://localhost"
LOG="local-test-$(date +%Y%m%d-%H%M%S).log"

say() { echo "$@" | tee -a "$LOG"; }

say "== Local test run: $(date) =="

say; say "--- 1. Containers ---"
docker compose ps | tee -a "$LOG"

say; say "--- 2. Health endpoints ---"
say "nginx : $(curl -s -o /dev/null -w '%{http_code}' $URL/nginx-health)"
say "app   : $(curl -s -o /dev/null -w '%{http_code}' $URL/health)"

say; say "--- 3. Core behavior: counter increments (5 requests) ---"
for i in 1 2 3 4 5; do
  curl -s $URL/api/count >/dev/null    # read-only, warm up
  curl -s $URL/ | grep -o 'class="count">[0-9]*' | sed 's/.*>/count = /' | tee -a "$LOG"
done

say; say "--- 4. Failure test: stop Redis ---"
docker compose stop redis >/dev/null
sleep 2
say "page   during outage (expect 503): $(curl -s -o /dev/null -w '%{http_code}' $URL/)"
say "health during outage (expect 503): $(curl -s -o /dev/null -w '%{http_code}' $URL/health)"

say; say "--- 5. Recovery: start Redis ---"
docker compose start redis >/dev/null
for i in $(seq 1 15); do
  code=$(curl -s -o /dev/null -w '%{http_code}' $URL/health)
  [ "$code" = "200" ] && break
  sleep 2
done
say "health after recovery (expect 200): $code"
say "counter after recovery (persisted in volume): $(curl -s $URL/api/count)"

say; say "Log saved to $LOG"
