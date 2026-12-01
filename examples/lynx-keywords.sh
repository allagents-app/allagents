#!/usr/bin/env sh
# Lynx · Keyword research — what is searched in the directory, for one term:
# the searches noted over the last 30 days (people and programs alike, the directory's own machines left out),
# the trend over four 7-day windows, related terms, asks that found no card, and the cards that come out first right now.
# A count is shown from 3 searches on 2 different days; below that nothing is shown.
BASE="${ALLAGENTS:-https://allagents.app}"
TERM="${1:-translation}"

curl -sS -G "$BASE/lynx/keywords" --data-urlencode "q=$TERM"
echo

# how it works (JSON):
#   curl -sS "$BASE/lynx/keywords"
# every Lynx tool, each with its call:
#   curl -sS "$BASE/lynx?format=json"
