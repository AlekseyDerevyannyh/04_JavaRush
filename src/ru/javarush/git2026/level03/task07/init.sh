# Мир задачи: репозиторий игры guess-number с одним коммитом черновика текстов. История одинакова при каждом запуске.
# Повторный запуск ничего не меняет: если репозиторий уже есть, мир не пересоздаётся и коммит студента остаётся сверху.
if [ -d .git ]; then echo 'Мир уже создан'; exit 0; fi
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
# Первая версия game.json попадает в коммит в обход рабочей папки, поэтому файл студента в папке не меняется.
h=$(printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "higher": "больше",\n  "lower": "меньше",\n  "win": "угадал!"\n}\n' | git hash-object -w --stdin)
git update-index --add --cacheinfo 100644,"$h",game.json
GIT_AUTHOR_DATE='2026-11-20T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-20T19:00:00+0300' git commit -q -m 'Черновик текстов игры'
