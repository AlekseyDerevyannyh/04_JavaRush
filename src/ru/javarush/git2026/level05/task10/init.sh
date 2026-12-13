# Мир задачи: репозиторий игры guess-number с двумя коммитами. После них в папке две несохранённые правки:
# готовая тема «Ужасы» в docs/game.json и недописанный раздел в README.md. История одинакова при каждом запуске.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "%s",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
r() { printf '%s\n' '# Угадай число' '' 'Игра в терминале: компьютер загадывает число, вы угадываете.' > README.md; }
g 'Космос' 'Ну что, сыграем?'
r
git add docs/game.json README.md; c '2026-10-20T19:00:00+0300' 'Игра: свои тексты — тема «космос»'
r
printf '%s\n' '' '## Как играть' '' 'Запуск — `npm start`, догадка — число и Enter.' >> README.md
git add README.md; c '2026-10-25T20:30:00+0300' 'README: как играть'
# Правки после последнего коммита: тексты готовы, README брошен на полуслове
g 'Ужасы' 'Тсс… В этом доме кто-то загадал число.'
printf '%s\n' '' '## Тема «Ужасы»' '' 'В этой версии игра' >> README.md
