# Мир задачи: репозиторий игры guess-number, ветка main, два коммита текстов в docs/game.json, рабочая копия чистая.
# docs/game.json устроен как в архиве игры: сообщения и диапазон лежат внутри режима modes.classic.
# При каждом запуске получается та же история.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100\n    }\n  }\n}\n' > docs/game.json
git add docs/game.json; c '2026-11-14T20:00:00+0300' 'Тексты игры: тема и приветствие'
printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
git add docs/game.json; c '2026-11-15T19:30:00+0300' 'Подсказки: больше и меньше'
