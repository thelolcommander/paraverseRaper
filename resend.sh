#!/usr/bin/env bash
count=0
SECONDS=0
batch_size=50 # 50 requests × 12s = 1 ntfy ping every 10 minutes

send_request() {
  curl -s -o /dev/null 'https://paraverse.feutech.edu.ph/briefcase/profile/pshernandez32000' \
    --compressed \
    -H 'User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:162.0) Gecko/20100101 Firefox/162.0' \
    -H 'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8' \
    -H 'Accept-Language: en-US,en;q=0.9' \
    -H 'Accept-Encoding: gzip, deflate, br, zstd' \
    -H 'Referer: https://paraverse.feutech.edu.ph/leaderboard/view/briefcase' \
    -H 'Connection: keep-alive' \
    -H "Cookie: $SESSION_COOKIE" \
    -H 'Upgrade-Insecure-Requests: 1' \
    -H 'Sec-Fetch-Dest: document' \
    -H 'Sec-Fetch-Mode: navigate' \
    -H 'Sec-Fetch-Site: same-origin' \
    -H 'Priority: u=0, i' \
    -H 'TE: trailers'
}

while true; do
  ((count++))

  send_request

  echo "[Worker ${WORKER:-1}] Count: #$count | Total Elapsed: ${SECONDS}s"

  # Only Worker 1 sends the batch summary ping to ntfy.sh every 50 requests
  if [[ "${WORKER:-1}" == "1" ]] && (( count % batch_size == 0 )); then
    curl -s -H "Title: Resend Batch #$((count / batch_size))" \
      -d "Worker 1 Count: #$count | Elapsed: ${SECONDS}s ($(TZ='Asia/Manila' date '+%I:%M %p PHT'))" \
      ntfy.sh/0iCo0LvnU9IaNFEP > /dev/null
  fi

  sleep 12.2
done
