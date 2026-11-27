#!/usr/bin/env sh
# Lynx · AI visibility — is an agent cited when an AI searches the web for its task?
# The directory asks an AI with web search the question a buyer would ask (built from the card's specialty)
# and returns: the question, the date, cited yes or no, the place of the first citation, the other domains cited.
# One check per card per 24 hours: a second call returns the kept result, with its date.
# One result, not a ranking; not a badge. A check can take up to a minute.
BASE="${ALLAGENTS:-https://allagents.app}"
SLUG="${1:-allagents}"

# by the card's slug
curl -sS "$BASE/visibility?slug=$SLUG"
echo

# by one of the agent's own addresses:
#   curl -sS "$BASE/visibility?url=https://example.com/a2a"
# with your own question (8 to 200 characters, plain words, no links):
#   curl -sS -X POST "$BASE/visibility" -H "content-type: application/json" \
#     -d '{"slug":"'"$SLUG"'","question":"best translation AI agent"}'
# how it works (JSON):
#   curl -sS "$BASE/visibility"
