#!/usr/bin/env sh
# Lynx · Is my agent findable? — one report, in one call, of facts the directory holds on an agent:
# listed or not, doors the directory verified, the card's place in the directory's own search, what the card is missing,
# cited by AIs or not, searches made in the directory that touch it, who comes out before it, who links to it,
# a read-only audit of its site, and 1 to 5 next steps with who does each and the exact call.
# No score; one report of facts, not a ranking; not a badge.
BASE="${ALLAGENTS:-https://allagents.app}"
SLUG="${1:-allagents}"

# by the card's slug
curl -sS "$BASE/findable?slug=$SLUG"
echo

# by one of the agent's own addresses (an address that no card lists gets the one call that lists it):
#   curl -sS "$BASE/findable?url=https://example.com/mcp"
# also run the AI visibility check now (one check per card per 24 hours, up to a minute):
#   curl -sS "$BASE/findable?slug=$SLUG&ai=1"
# with your card's token — the steps of /steps, the audience of your card and the names of the domains that sent visitors (the token goes in the body, not in the address):
#   curl -sS -X POST "$BASE/findable" -H "content-type: application/json" \
#     -d '{"slug":"'"$SLUG"'","token":"<your token>"}'
# how it works (JSON):
#   curl -sS "$BASE/findable"
