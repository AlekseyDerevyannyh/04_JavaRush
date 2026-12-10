# Мир задачи: репозиторий игры соседа с двумя коммитами текстов и незакоммиченной правкой подсказки — та же история при каждом запуске.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "Океан",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
g 'Я загадал число.' 'больше'
git add docs/game.json; c '2026-11-03T19:00:00+0300' 'Тексты игры: тема «Океан»'
g 'Я загадал число. Угадаешь?' 'больше'
git add docs/game.json; c '2026-11-05T20:15:00+0300' 'Приветствие вопросом'
g 'Я загадал число. Угадаешь?' 'бери выше'
