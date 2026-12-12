# Мир задачи: игра guess-number на тему «ферма» — два коммита текстов и новое приветствие, ещё не сохранённое в коммит.
set -e
# Повторный запуск ничего не ломает: мир уже построен
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
# docs/game.json устроен как в лекции 3.3: сообщения и диапазон — внутри режима classic
g() { printf '{\n  "theme": "Ферма",\n  "greeting": "%s",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "%s",\n      "lower": "%s",\n      "win": "угадал!"\n    }\n  }\n}\n' "$1" "$2" "$3" > docs/game.json; }
g 'Угадай число от 1 до 100' 'больше' 'меньше'
git add docs/game.json; c '2026-11-14T18:00:00+0300' 'Игра: свои тексты — тема «ферма»'
g 'Угадай число от 1 до 100' 'бери выше' 'бери ниже'
git add docs/game.json; c '2026-11-14T19:10:00+0300' 'Подсказки: смешнее'
# Новое приветствие уже в файле, но ещё не в коммите — его сохраняет студент
g 'Привет с фермы! Угадаешь, сколько яиц в корзине?' 'бери выше' 'бери ниже'
