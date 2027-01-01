# Мир задачи: репозиторий игры guess-number. В последнем коммите победа «в точку!»,
# правка «ты гений!» записана в docs/game.json и уже отмечена git add. История одна и та же при каждом запуске.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
w() { printf '{\n  "theme": "Океан",\n  "greeting": "Ну что, сыграем?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "бери выше",\n      "lower": "бери ниже",\n      "win": "%s"\n    }\n  }\n}\n' "$1" > docs/game.json; }
w 'угадал!'
git add docs/game.json; c '2026-11-24T19:00:00+0300' 'Тексты игры: тема «океан»'
w 'в точку!'
git add docs/game.json; c '2026-11-25T20:15:00+0300' 'Победа: «в точку!»'
w 'ты гений!'
git add docs/game.json
