# Мир задачи: репозиторий игры guess-number с двумя коммитами и папка recordings с записями партий, Git за ней не следит.
# .gitignore — файл студента: init.sh его не создаёт и не коммитит.
set -e
if [ -d .git ]; then echo 'Репозиторий игры уже готов'; exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs recordings
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
printf '# guess-number\n\nИгра «угадай число» в браузере.\n' > README.md
git add docs/game.json README.md; c '2026-11-02T19:00:00+0300' 'Тексты игры: тема «Космос»'
printf '# guess-number\n\nИгра «угадай число» в браузере.\n\nИгра подсказывает: «больше» или «меньше».\n' > README.md
git add README.md; c '2026-11-05T20:30:00+0300' 'README: подсказки игры'
printf 'запись партии 1\n' > recordings/match-1.mp4
printf 'запись партии 2\n' > recordings/match-2.mp4
