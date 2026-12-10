# Мир задачи: репозиторий игры Сани с двумя коммитами текстов и правкой подсказок в docs/game.json, ещё не добавленной в коммит.
set -e
git init -q -b main
git config user.name 'Саня'
git config user.email 'sanya.dev@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
# docs/game.json устроен как в архиве игры (лекция 3.3): подсказки лежат внутри режима modes.classic
g() { printf '{\n  "theme": "%s",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" "$3" > docs/game.json; }
g 'Космос' 'больше' 'меньше'
git add docs/game.json; c '2026-11-03T19:00:00+0300' 'Игра: свои тексты'
g 'Космос' 'загаданное число больше твоего' 'загаданное число меньше твоего'
git add docs/game.json; c '2026-11-05T20:10:00+0300' 'Подсказки подробнее'
# Правка в рабочей копии: подсказки снова короткие, в коммит её ещё не добавили
g 'Космос' 'выше' 'ниже'
