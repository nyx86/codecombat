# CLAUDE.md

Kontekst projektu dla Claude Code — czytany automatycznie na starcie każdej sesji.
Sesje działają w tymczasowych kontenerach, więc trwałe ustalenia zapisujemy tutaj.

## O projekcie

**CodeCombat** — wieloosobowa gra do nauki programowania (codecombat.com).
Największy open-source'owy projekt w CoffeeScript. Kod na licencji MIT,
grafika/muzyka na CC-BY.

- Repo: `nyx86/codecombat` (fork; upstream: `codecombat/codecombat`)
- Języki: głównie **CoffeeScript**, część nowszego kodu w JS/Vue
- Node `^6.12.2`, npm `^3.10.10` (stara wersja — zob. `engines` w package.json)

## Struktura katalogów

- `app/` — frontend (Backbone + Vue). Podkatalogi: `views`, `models`,
  `collections`, `templates`, `core`, `lib`, `schemas`, `styles`, `locale`
- `server/` — backend Express. `handlers`, `models`, `routes`, `middleware`,
  `plugins`, `queues`, `commons`, `lib`
- `spec/` — testy (`server`, `helpers`, `fixtures`, `support`)
- `test/` — dodatkowe testy
- `scripts/`, `bin/` — narzędzia pomocnicze
- Pliki wejściowe serwera: `server.coffee`, `server_setup.coffee`,
  `server_config.coffee`, `index.js`

## Budowanie i uruchamianie (skrypty npm)

- `npm start` — uruchamia serwer (`node ./index.js`)
- `npm run dev` — `webpack --watch` + nodemon (tryb deweloperski)
- `npm run webpack` — build frontendu
- `npm test` — testy przez Karma (`karma start`)
- `npm run coverage` — pokrycie testów (`node ./bin/coverage.js`)
- `postinstall` uruchamia `bower install && webpack`

Konfiguracja webpack: `webpack.*.config.js` (base / development / production /
karma / analyzer).

## Uwagi środowiskowe (Claude Code on the web)

- Kontener jest tymczasowy — commituj i pushuj, żeby praca przetrwała.
- Chromium jest preinstalowany; Playwright skonfigurowany
  (`PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers`). NIE uruchamiać
  `playwright install`.
- Poprzednich sesji rozmów NIE da się pobrać z żadnego serwera —
  kontekst międzysesyjny trzymamy w tym pliku i w commitach.

## Konwencje pracy

- Branch roboczy: `claude/test-31ypun` (rozwój, commit, push tutaj).
- Nie tworzyć PR bez wyraźnej prośby użytkownika.
- Trzymać się istniejącego stylu kodu (CoffeeScript w większości plików).

## Home Assistant (dostęp przez MCP)

W środowisku podłączony jest serwer MCP Home Assistant (tooly `ha_*`) — daje
**żywy dostęp** do systemu (odczyt stanów, sterowanie, automatyzacje, sceny,
dashboardy). To NIE jest „pamięć rozmów": historia wcześniejszych sesji o HA
nie przenosi się sama — trwałe ustalenia zapisujemy tutaj.

**Instancja (stan na 2026-07-16):**
- Nazwa: **Dom**; wersja HA **2026.7.2**; strefa `Europe/Warsaw`; język `pl`
- `base_url`: `http://127.0.0.1:8123`
- Skala: **770 encji**, **30 domen**, **359 usług**, **23 obszary**
- `automation_ready: true`

**Obszary (23):** balkon_parter, gabinet_parter, gabinet_parter_2, i_pietro,
korytarz_i_pietro, kuchnia_i_pietro, kuchnia_parter, lazienka_i_pietro,
lazienka_parter, parter, plantacja, pokoj_10_parter, pokoj_6_i_pietro,
pokoj_7_i_pietro, pokoj_8_i_pietro, pokoj_9_parter,
pomieszczenie_gospodarcze_parter, salon, salon_2_parter, salon_i_pietro,
salon_parter, sypialnia_glowna_parter, sypialnia_i_pietro

**Najliczniejsze domeny:** sensor (246), select (241), switch (109),
button (38), number (32), script (19), update (18), binary_sensor (10),
valve (9), automation (9), light (6), camera (4), vacuum (2), media_player (2).
Sterowalne: light, media_player, climate, switch.

**Sprzęt wart uwagi:** odkurzacz `Scavel Mk.IV` (zgłaszał niski poziom wody
w zbiorniku), kosiarka (`lawn_mower`), 4 kamery, klimatyzacja (`climate`).

**Wspólna pamięć (cross-session, cross-device):**
- Helper **`input_text.claude_memory`** (ikona 🧠, max 255 znaków) w HA służy
  jako trwała, wspólna pamięć widoczna z KAŻDEJ sesji mającej dostęp do tego HA
  (także telefon) — niezależnie od repo.
- **Na starcie odczytaj** ten helper (`ha_get_state input_text.claude_memory`)
  i **aktualizuj** po istotnych ustaleniach (`input_text.set_value`).
- Trzymaj wpis zwięzły (limit 255 zn.). Dłuższy kontekst repo → ten plik
  `CLAUDE.md`. Obie ścieżki razem = pełna ciągłość.
- Utworzone przez sesję Claude Code; NIE usuwać.

**Zasady pracy z HA (skill „home-assistant-best-practices"):**
- Przed tworzeniem/edycją automatyzacji, skryptów, scen, dashboardów —
  przeczytać SKILL.md tego skilla i wskazane pliki referencyjne.
- Używać `entity_id`, nie `device_id`. Preferować natywne helpery zamiast
  szablonów Jinja2. NIE edytować ręcznie `.storage` ani nie generować YAML-a
  dla integracji konfigurowanych w UI.

## Notatki (uzupełniać w kolejnych sesjach)

- _(tu dopisuj ustalenia, decyzje, kontekst, który ma przetrwać między sesjami)_
