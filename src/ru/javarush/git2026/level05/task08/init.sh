# Мир задачи: репозиторий игры guess-number с четырьмя коммитами текстов. При каждом запуске история одна и та же.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Железная дорога",\n  "greeting": "Поезд отправляется! Угадаешь число?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "приехали, угадал!"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
g 'бери выше' 'бери ниже'
git add docs/game.json; c '2026-11-16T19:00:00+0300' 'Тексты игры: тема «Железная дорога»'
g 'бери выше' 'ниже, как в тоннель'
git add docs/game.json; c '2026-11-17T08:20:00+0300' 'Подсказка ниже: про тоннель'
g 'семафор открыт, бери выше' 'ниже, как в тоннель'
git add docs/game.json; c '2026-11-17T09:05:00+0300' 'Подсказка выше: про семафор'
g 'выше!' 'ниже, как в тоннель'
git add docs/game.json; c '2026-11-17T09:40:00+0300' 'Подсказка выше: короче'
