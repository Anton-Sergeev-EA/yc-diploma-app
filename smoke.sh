#!/usr/bin/env bash
set -euo pipefail
url=${1:-http://127.0.0.1:8080}
expected=${2:-local}
get() { curl -fsS --max-time 8 "$url/$1"; }
test "$(curl -fsS --max-time 8 -o /dev/null -w '%{http_code}' "$url/")" = 200
test "$(get healthz)" = ok
test "$(get version)" = "$expected"
get '' | grep -q 'Сергеев Антон Валентинович'
get style.css | grep -q 'body'
get orbit.svg | grep -q '<svg'
get status.js | grep -q '/version'
get status.js | grep -q "Деплой выполнен"
test "$(curl -sS --max-time 8 -o /dev/null -w '%{http_code}' "$url/missing")" = 404
echo "HTTP OK: $expected"
