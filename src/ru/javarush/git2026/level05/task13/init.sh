# Мир задачи: репозиторий игры guess-number с двумя коммитами; сырая тема «Ёлка??» в docs/game.json уже отмечена git add.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "%s",\n  "greeting": "Ну что, сыграем?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" > docs/game.json; }
g 'Космос'
git add docs/game.json; c '2026-11-20T19:00:00+0300' 'Тексты игры: тема «Космос»'
printf '# Угадай число\n\nКомпьютер загадывает число от 1 до 100, вы угадываете по подсказкам.\n' > README.md
git add README.md; c '2026-11-21T19:30:00+0300' 'README: как играть'
g 'Ёлка??'
git add docs/game.json
