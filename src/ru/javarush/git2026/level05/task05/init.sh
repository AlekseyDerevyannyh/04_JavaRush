# Мир задачи: репозиторий игры guess-number на тему «Чайная церемония», три коммита; последний ночью сделала Вера.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Чайная церемония",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "крепче",\n      "lower": "слабее",\n      "win": "%s"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
g 'Я загадал число. Угадаешь?' 'чай готов!'
git add docs/game.json; c '2026-11-12T19:00:00+0300' 'Игра: тема «Чайная церемония»'
g 'Чайник закипел. Угадаешь число?' 'чай готов!'
git add docs/game.json; c '2026-11-13T20:30:00+0300' 'Приветствие: про чайник'
g 'Чайник закипел. Угадаешь число?' 'чай заварен, вы угадали!'
git add docs/game.json
GIT_AUTHOR_NAME='Вера' GIT_AUTHOR_EMAIL='vera@example.com' GIT_COMMITTER_NAME='Вера' GIT_COMMITTER_EMAIL='vera@example.com' \
GIT_AUTHOR_DATE='2026-11-14T02:10:00+0300' GIT_COMMITTER_DATE='2026-11-14T02:10:00+0300' git commit -q -m 'Победа: теплее'
