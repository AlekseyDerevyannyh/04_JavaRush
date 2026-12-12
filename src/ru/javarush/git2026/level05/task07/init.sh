# Мир задачи: игра guess-number на тему рыбного рынка, два коммита и готовая несохранённая правка подсказки "lower" в режиме classic.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Рыбный рынок",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "%s",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
g 'Угадай число от 1 до 100' 'меньше'
git add docs/game.json; c '2026-11-20T19:00:00+0300' 'Игра: тема «Рыбный рынок»'
g 'Свежее число с утра! Угадаешь?' 'меньше'
git add docs/game.json; c '2026-11-21T19:30:00+0300' 'Приветствие: по-рыночному'
g 'Свежее число с утра! Угадаешь?' 'мелочь, бери ниже'
