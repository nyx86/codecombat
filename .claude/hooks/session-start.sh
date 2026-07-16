#!/bin/bash
# SessionStart hook — wstrzykuje przypomnienie o wspólnej pamięci w Home Assistant.
#
# Uwaga: hook działa w kontenerze bez dostępu do MCP ani do tokena HA, więc NIE
# odczytuje pamięci samodzielnie. Zamiast tego dodaje instrukcję do kontekstu
# sesji, żeby agent (Claude) odczytał helper `input_text.claude_memory` przez
# narzędzie MCP Home Assistant. Dzięki temu efekt jest "auto", bez wystawiania
# credentiali HA do powłoki.
set -euo pipefail

read -r -d '' CONTEXT << 'CTX' || true
WSPÓLNA PAMIĘĆ (cross-session / cross-device):
Na starcie tej sesji odczytaj helper Home Assistant `input_text.claude_memory`
przez narzędzie MCP HA (ha_get_state) i potraktuj jego treść jako kontekst
ustalony w poprzednich sesjach. Po istotnych nowych ustaleniach zaktualizuj go
(input_text.set_value; limit 255 znaków; dłuższy kontekst repo → CLAUDE.md).
Jeśli serwer MCP Home Assistant jest niedostępny, pomiń ten krok po cichu.
CTX

# Bezpieczne zbudowanie JSON-a z additionalContext (escaping przez jq jeśli jest).
if command -v jq >/dev/null 2>&1; then
  jq -n --arg ctx "$CONTEXT" \
    '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $ctx}}'
else
  # Fallback bez jq — zamień znaki nowej linii na spacje, żeby JSON był poprawny.
  ONE_LINE=$(printf '%s' "$CONTEXT" | tr '\n' ' ')
  printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$ONE_LINE"
fi
