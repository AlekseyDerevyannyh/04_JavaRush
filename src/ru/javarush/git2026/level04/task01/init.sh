# Мир задачи: репозиторий игры guess-number с первым коммитом текстов. Фраза победы в docs/game.json (режим classic) уже изменена, но не закоммичена.
# Повторный запуск ничего не ломает: репозиторий уже есть — выходим.
if [ -d .git ]; then echo "Репозиторий уже готов"; exit 0; fi
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
g() { printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "бери выше",\n      "lower": "бери ниже",\n      "win": "%s"\n    }\n  }\n}\n' "$1" > docs/game.json; }
g 'угадал!'
git add docs/game.json
GIT_AUTHOR_DATE='2026-11-09T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-09T19:00:00+0300' git commit -q -m 'Первые тексты игры'
# Правка, которую сохранит студент: новая фраза победы, пока без коммита
g 'угадал, как всегда!'
