# Мир задачи: репозиторий игры guess-number. Раздел «Как играть» в README.md уже в индексе,
# а строка о попытках дописана после git add. История одна и та же при каждом запуске.
set -e
# Повторный запуск ничего не меняет: мир уже построен
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
# docs/game.json как в лекции 3.3: сообщения и диапазон внутри режима classic
g() { printf '{\n  "theme": "%s",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "%s"\n    }\n  }\n}\n' "$1" "$2" "$3" > docs/game.json; }
r() { printf '%s\n' '# Угадай число' '' 'Игра в терминале: компьютер загадывает число, вы угадываете.' '' \
  '- `src/` — код игры на TypeScript, его не меняют.' \
  '- `docs/` — сюда игра собирается; тут же `game.json` с текстами — тема, приветствие, режимы и сообщения.' \
  '- `npm install` — один раз, ставит сборщик; `npm start` — собрать и сыграть в терминале.' "$@" > README.md; }
g 'Космос' 'Я загадал число. Угадаешь?' 'угадал!'
r
git add README.md docs/game.json; c '2026-11-20T19:00:00+0300' 'Игра: свои тексты — тема «космос», приветствие вопросом'
g 'Космос' 'Ну что, сыграем?' 'угадал!'
git add docs/game.json; c '2026-11-21T19:30:00+0300' 'Приветствие: короче и веселее'
g 'Космос' 'Ну что, сыграем?' 'Есть!'
git add docs/game.json; c '2026-11-22T20:00:00+0300' 'Сообщение победы: короче'
r '' '## Как играть' '' 'Запуск — `npm start`, догадка — число и Enter.'
git add README.md
r '' '## Как играть' '' 'Запуск — `npm start`, догадка — число и Enter.' 'Попыток — 7, потом игра покажет загаданное число.'
