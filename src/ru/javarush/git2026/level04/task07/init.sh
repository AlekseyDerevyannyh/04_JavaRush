# Мир задачи: папка игры guess-number из архива, файлы игры уже на месте, репозитория ещё нет.
# Репозиторий, автора и первый коммит делает студент командами в solution.sh.
set -e
if [ -d .git ]; then exit 0; fi
mkdir -p docs
printf '{\n  "theme": "Числа",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
printf '{\n  "name": "guess-number",\n  "version": "1.0.0"\n}\n' > package.json
