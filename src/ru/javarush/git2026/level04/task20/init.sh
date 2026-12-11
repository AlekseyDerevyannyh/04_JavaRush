# Мир задачи: репозиторий игры guess-number с первым коммитом текстов и готовой незакоммиченной правкой подсказок.
# При повторном запуске репозиторий уже есть, поэтому ничего не делаем.
if [ -d .git ]; then exit 0; fi
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
printf '{\n  "theme": "Числа",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
git add docs/game.json
GIT_AUTHOR_DATE='2026-11-20T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-20T19:00:00+0300' git commit -q -m 'Тексты игры: тема и приветствие'
printf '{\n  "theme": "Числа",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "выше!",\n      "lower": "ниже!",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
