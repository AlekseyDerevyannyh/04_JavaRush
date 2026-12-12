# Мир задачи: репозиторий игры guess-number на тему «Зоопарк» с четырьмя коммитами текстов за неделю — та же история при каждом запуске.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Зоопарк",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "%s"\n    }\n  }\n}\n' "$1" "$2" "$3" "$4" > docs/game.json; }
g 'Я загадал число от 1 до 100. Угадаешь, сколько у нас пингвинов?' 'больше' 'меньше' 'угадал!'
git add docs/game.json; c '2026-11-16T19:00:00+0300' 'Игра: свои тексты — тема «Зоопарк»'
g 'Сколько пингвинов в вольере?' 'больше' 'меньше' 'угадал!'
git add docs/game.json; c '2026-11-17T20:10:00+0300' 'Приветствие: короче'
g 'Сколько пингвинов в вольере?' 'выше жирафа' 'ниже черепахи' 'угадал!'
git add docs/game.json; c '2026-11-19T19:40:00+0300' 'Подсказки: в духе зоопарка'
g 'Сколько пингвинов в вольере?' 'выше жирафа' 'ниже черепахи' 'угадал! Обезьяны аплодируют'
git add docs/game.json; c '2026-11-21T21:05:00+0300' 'Сообщение победы: веселее'
