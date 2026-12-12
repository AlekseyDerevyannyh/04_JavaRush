# Мир задачи: репозиторий игры guess-number с темой «Поезд дальнего следования», три коммита текстов — та же история при каждом запуске.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Поезд дальнего следования",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" "$3" > docs/game.json; }
g 'Я загадал число. Угадаешь?' 'больше' 'меньше'
git add docs/game.json; c '2026-11-16T19:00:00+0300' 'Игра: свои тексты — тема «Поезд дальнего следования»'
g 'Внимание, пассажиры! Угадайте номер вагона' 'больше' 'меньше'
git add docs/game.json; c '2026-11-17T19:40:00+0300' 'Приветствие: как объявление на вокзале'
g 'Внимание, пассажиры! Угадайте номер вагона' 'дальше по составу' 'ближе к локомотиву'
git add docs/game.json; c '2026-11-18T20:15:00+0300' 'Подсказки: по вагонам поезда'
