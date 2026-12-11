# Мир задачи: репозиторий игры guess-number в теме «Рыцари». Есть коммит с текстами игры,
# после него Вера вписала новое приветствие (ещё не сохранено), рядом лежит папка .idea, которую Git не отслеживает.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs .idea
g() { printf '{\n  "theme": "%s",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "%s"\n    }\n  }\n}\n' "$1" "$2" "$3" "$4" "$5" > docs/game.json; }
g 'Рыцари' 'Добро пожаловать в замок! Я загадал число.' 'выше башни' 'ниже рва' 'победа, сэр!'
git add docs/game.json
GIT_AUTHOR_DATE='2026-11-09T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-09T19:00:00+0300' git commit -q -m 'Тема: рыцари'
g 'Рыцари' 'Сэр рыцарь, угадаете число короля?' 'выше башни' 'ниже рва' 'победа, сэр!'
printf '<?xml version="1.0" encoding="UTF-8"?>\n<project version="4" />\n' > .idea/misc.xml
printf '<?xml version="1.0" encoding="UTF-8"?>\n<project version="4" />\n' > .idea/vcs.xml
