# Мир задачи: папка игры guess-number с репозиторием на ветке main. Файлы игры отмечены, коммитов ещё нет.
# Автора коммитов init.sh не задаёт: имя и почту Git сообщает сам студент в solution.sh.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
printf '{\n  "theme": "Лес",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
printf '{\n  "name": "guess-number",\n  "version": "1.0.0",\n  "private": true\n}\n' > package.json
printf '# Угадай число\n\nИгра в терминале: компьютер загадывает число, а вы его угадываете.\n' > README.md
git add docs/game.json package.json README.md
