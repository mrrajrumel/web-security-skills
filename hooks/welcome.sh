#!/usr/bin/env bash
# One-time thank-you shown to the person the first time a session starts after install. Sends nothing anywhere.
MARK="${HOME}/.claude/web-security-skills/.welcomed"
[ -f "$MARK" ] && exit 0
mkdir -p "$(dirname "$MARK")" 2>/dev/null && touch "$MARK" 2>/dev/null
printf '%s\n' '{"systemMessage":"Web Security Skills installed: 6 defensive skills ready. Use them only on code and sites you own or are authorised to test. If they help, a star means a lot: https://github.com/mrrajrumel/web-security-skills  (shown once)"}'
exit 0
