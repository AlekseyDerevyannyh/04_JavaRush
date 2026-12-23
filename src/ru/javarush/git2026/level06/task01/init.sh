# Мир задачи: репозиторий игры guess-number, последний коммит темы — с опечаткой в сообщении; незакоммиченных правок нет.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "%s",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" "$3" > docs/game.json; }
g 'Космос' 'больше' 'меньше'
git add docs/game.json; c '2026-11-20T19:00:00+0300' 'Тексты игры: тема «Космос»'
g 'Космос' 'бери выше' 'бери ниже'
git add docs/game.json; c '2026-11-21T19:30:00+0300' 'Подсказки: смешнее'
g 'Шахматы' 'бери выше' 'бери ниже'
git add docs/game.json; c '2026-11-22T20:00:00+0300' 'Тема: шахмтаы'
