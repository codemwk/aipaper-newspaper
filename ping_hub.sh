#!/usr/bin/env bash
# Ping the WebSub hub after a publish so Inoreader gets today's items by push.
# Usage: ./ping_hub.sh [M/D]   e.g. ./ping_hub.sh 10/22
#   If a [M/D] tag is given, first waits (up to ~11 min, past GitHub Pages'
#   max-age=600 CDN cache) until the live PLAIN RSS and Atom URLs (no ?nocache)
#   contain a "[M/D]" title and rel="hub"; then waits briefly for edge
#   propagation and pings the hub for RSS + Atom.
# Exit 0 = hub accepted (HTTP 204); non-zero otherwise.
set -euo pipefail
HUB="https://pubsubhubbub.appspot.com/"
RSS="https://codemwk.github.io/aipaper-newspaper/feeds/newspaper.rss"
ATOM="https://codemwk.github.io/aipaper-newspaper/feeds/newspaper.xml"
TAG="${1:-}"

if [[ -n "$TAG" ]]; then
  for i in $(seq 1 45); do
    rss_body=$(curl -fsS "$RSS" || true)
    atom_body=$(curl -fsS "$ATOM" || true)
    if grep -q "<title>\[$TAG\]" <<<"$rss_body" && grep -q 'rel="hub"' <<<"$rss_body" \
      && grep -q "<title>\[$TAG\]" <<<"$atom_body" && grep -q 'rel="hub"' <<<"$atom_body"; then
      echo "live plain RSS + Atom have [$TAG] + rel=hub (try $i)"
      sleep 15
      break
    fi
    [[ $i -eq 45 ]] && { echo "live plain RSS/Atom not updated with [$TAG] after ~11 min; not pinging" >&2; exit 2; }
    sleep 15
  done
fi

code=$(curl -s -o /dev/null -w '%{http_code}' -X POST "$HUB" \
  -d hub.mode=publish --data-urlencode "hub.url=$RSS" --data-urlencode "hub.url=$ATOM")
echo "hub ping HTTP $code"
echo "check: ${HUB}topic-details?hub.url=$RSS"
[[ "$code" == "204" ]]
