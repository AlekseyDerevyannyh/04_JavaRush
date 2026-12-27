# Мир задачи: репозиторий игры guess-number. В последнем коммите тема «Пираты», поверх неё несохранённая правка «Зомби».
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "%s",\n  "greeting": "Угадаешь, какое число я загадал?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "бери выше",\n      "lower": "бери ниже",\n      "win": "в точку!"\n    }\n  }\n}\n' "$1" > docs/game.json; }
g 'Космос'
git add docs/game.json; c '2026-12-01T19:00:00+0300' 'Тексты игры: тема «Космос»'
g 'Пираты'
git add docs/game.json; c '2026-12-03T20:15:00+0300' 'Тема: пираты'
# Несохранённая правка: тема «Зомби», коммита с ней нет
g 'Зомби'
