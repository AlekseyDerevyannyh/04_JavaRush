# Мир задачи: репозиторий игры guess-number с одним коммитом текстов и готовой, но не сохранённой правкой
# текста победы (режим classic) в docs/game.json. Повторный запуск ничего не меняет.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
g() { printf '{\n  "theme": "Космос",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "%s"\n    }\n  }\n}\n' "$1" > docs/game.json; }
g 'угадал!'
git add docs/game.json
GIT_AUTHOR_DATE='2026-11-05T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-05T19:00:00+0300' \
  git commit -q -m 'Игра: свои тексты — тема «космос», приветствие вопросом'
g 'есть контакт!'
