#!/usr/bin/env bash
set -euo pipefail

proxy='http://18.224.94.46:37386'
target='https://www.fanduel.com/free/games/182?view=HOME'

printf '%s\n' 'Proxy IP record: Columbus, Ohio, United States (18.224.94.46)' \
  'This public proxy may expire, change ownership, or stop responding.' \
  'This script fetches only the public page; it does not sign in or enter a game.'

curl \
  --proxy "$proxy" \
  --max-time 25 \
  --silent \
  --show-error \
  --output /dev/null \
  --write-out 'HTTP %{http_code}\n' \
  "$target"
