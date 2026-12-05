#!/bin/sh
# Writes .env with three random tokens (once) and prints them.
set -eu
cd "$(dirname "$0")"

if [ -f .env ] && grep -q '^HUB_TOKEN_DESKTOP=..*' .env; then
	echo ".env already has tokens; nothing changed."
else
	token() {
		if command -v openssl >/dev/null 2>&1; then
			openssl rand -hex 24
		else
			head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n'
		fi
	}
	cp .env.example .env
	chmod 600 .env
	desktop="$(token)"
	worker="$(token)"
	mcp="$(token)"
	sed -i.bak \
		-e "s/^HUB_TOKEN_DESKTOP=.*/HUB_TOKEN_DESKTOP=$desktop/" \
		-e "s/^HUB_TOKEN_WORKER=.*/HUB_TOKEN_WORKER=$worker/" \
		-e "s/^HUB_TOKEN_MCP=.*/HUB_TOKEN_MCP=$mcp/" .env
	rm -f .env.bak
	echo "Wrote .env with new tokens."
fi
mkdir -p data backup audio

echo
echo "Tokens (also in .env):"
grep '^HUB_TOKEN_' .env | sed 's/^HUB_TOKEN_/  /; s/=/: /'
echo
echo "  DESKTOP — Hush, «Подключение»"
echo "  WORKER  — Hush, «Распознавание звонков» (on the computer that transcribes)"
echo "  MCP     — Claude Code / other MCP clients"
echo
echo "Next: docker compose up -d"
