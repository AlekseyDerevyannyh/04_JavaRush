# Мир задачи: репозиторий игры guess-number с одним коммитом docs/game.json,
# после него в файле новые подсказки режима classic, ещё не сохранённые в коммит. Та же история при каждом запуске.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
g() { printf '{\n  "theme": "Космос",\n  "greeting": "Угадаешь, какое число я загадал?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "в точку!"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
g 'больше' 'меньше'
git add docs/game.json
GIT_AUTHOR_DATE='2026-11-20T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-20T19:00:00+0300' git commit -q -m 'Тексты игры: тема «Космос»'
g 'бери выше' 'бери ниже'
