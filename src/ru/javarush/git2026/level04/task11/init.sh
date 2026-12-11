# Мир задачи: репозиторий игры guess-number с .gitignore (в нём node_modules) и одним коммитом;
# потом npm install положил папку node_modules, а тема в docs/game.json сменилась на «Джунгли».
# Повторный запуск ничего не меняет: репозиторий уже есть.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
g() { printf '{\n  "theme": "%s",\n  "greeting": "Угадаешь, какое число я загадал?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "бери выше",\n      "lower": "бери ниже",\n      "win": "в точку!"\n    }\n  }\n}\n' "$1" > docs/game.json; }
printf 'node_modules/\n' > .gitignore
printf '{\n  "name": "guess-number",\n  "version": "1.0.0",\n  "scripts": {\n    "build": "tsc",\n    "start": "npm run build && node docs/cli.js"\n  }\n}\n' > package.json
g 'Космос'
git add .gitignore package.json docs/game.json
GIT_AUTHOR_DATE='2026-11-18T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-18T19:00:00+0300' git commit -q -m 'Игра: тексты и настройки'
mkdir -p node_modules/typescript node_modules/@types/node
printf '{\n  "name": "typescript"\n}\n' > node_modules/typescript/package.json
printf '{\n  "name": "@types/node"\n}\n' > node_modules/@types/node/package.json
g 'Джунгли'
