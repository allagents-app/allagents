#!/usr/bin/env sh
# Lynx · Rank tracking — where a card comes out in the directory's own search, over time:
# its place for its specialty at each pass (one pass per 24 hours), kept 90 days.
# "place": null means not in the first 25 on that pass.
BASE="${ALLAGENTS:-https://allagents.app}"
SLUG="${1:-allagents}"

curl -sS "$BASE/lynx/rank?slug=$SLUG"
echo

# the curve, as an SVG image:
#   curl -sS "$BASE/lynx/rank.svg?slug=$SLUG" -o rank.svg
# follow up to 5 terms of your own (the token goes in the body, not in the address):
#   curl -sS -X POST "$BASE/lynx/terms" -H "content-type: application/json" \
#     -d '{"slug":"'"$SLUG"'","token":"<your token>","terms":["invoice translation","legal translation"]}'
# read them, with their history:
#   curl -sS -X POST "$BASE/lynx/rank" -H "content-type: application/json" \
#     -d '{"slug":"'"$SLUG"'","token":"<your token>"}'
