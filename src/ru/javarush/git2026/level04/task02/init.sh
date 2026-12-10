# Мир задачи: репозиторий игры guess-number с первым коммитом. Тексты «Космос» в docs/game.json уже в истории.
# Рабочий файл docs/game.json — файл студента: init.sh его не трогает. Исходный текст кладёт в коммит через индекс.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
printf '{\n  "name": "guess-number",\n  "version": "1.0.0",\n  "private": true\n}\n' > package.json
B=$(printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "бери выше",\n      "lower": "бери ниже",\n      "win": "угадал!"\n    }\n  }\n}\n' | git hash-object -w --stdin --path docs/game.json)
git update-index --add --cacheinfo 100644,"$B",docs/game.json
git add package.json
GIT_AUTHOR_DATE='2026-11-15T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-15T19:00:00+0300' git commit -q -m 'Игра угадай число: первая версия'
