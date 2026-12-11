# Мир задачи: пустой репозиторий игры с веткой main, без коммитов. Файл docs/game.json студента init.sh не создаёт и не трогает.
set -e
# Повторный запуск ничего не меняет
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
