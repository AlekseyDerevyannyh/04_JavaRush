# Мир задачи: репозиторий игры guess-number с двумя коммитами текстов. Вечерние правки docs/game.json лежат в папке без коммита.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Космос",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" "$3" > docs/game.json; }
g 'Я загадал число. Угадаешь?' 'больше' 'меньше'
git add docs/game.json; c '2026-11-12T19:00:00+0300' 'Тексты игры: тема «Космос»'
g 'Ну что, сыграем?' 'бери выше' 'бери ниже'
git add docs/game.json; c '2026-11-13T20:30:00+0300' 'Приветствие и подсказки: веселее'
# Вечерние правки: приветствие и подсказка lower режима classic изменены, без git add и коммита
g 'Сыграем, пока пицца не остыла?' 'бери выше' 'бери ниже, не стесняйся'
