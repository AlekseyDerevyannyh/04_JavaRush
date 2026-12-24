# Мир задачи: игра guess-number. Последний коммит «Тема: хоккей» содержит только docs/game.json,
# а правка README.md о новой теме лежит в папке и не отмечена. История одинакова при каждом запуске.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "%s",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" > docs/game.json; }
g 'Космос'
printf '# Угадай число\n\nИгра в терминале: компьютер загадывает число, вы угадываете.\n\nТема игры: космос.\n' > README.md
git add docs/game.json README.md; c '2026-11-19T20:00:00+0300' 'Тексты игры: тема «Космос»'
g 'Хоккей'
git add docs/game.json; c '2026-11-21T18:00:00+0300' 'Тема: хоккей'
printf '# Угадай число\n\nИгра в терминале: компьютер загадывает число, вы угадываете.\n\nТема игры: хоккей.\n' > README.md
