#!/usr/bin/env sh
set -eu
printf "| key_id | expires |\n| --- | --- |\n"
while IFS= read -r line; do
  kid=$(printf '%s' "$line" | sed -n 's/.*"key_id":"\([^"]*\)".*/\1/p')
  exp=$(printf '%s' "$line" | sed -n 's/.*"expires":"\([^"]*\)".*/\1/p')
  [ -n "$kid" ] && printf "| %s | %s |\n" "$kid" "$exp"
done