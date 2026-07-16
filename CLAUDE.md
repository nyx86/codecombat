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

## Notatki (uzupełniać w kolejnych sesjach)

- _(tu dopisuj ustalenia, decyzje, kontekst, który ma przetrwać między sesjami)_
