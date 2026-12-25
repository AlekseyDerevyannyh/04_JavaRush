# Мир задачи: игра guess-number, тема уже сменена на «Новый год» и закоммичена,
# а новое сообщение победы записано в docs/game.json и ещё не отмечено.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
g() { printf '{\n  "theme": "%s",\n  "greeting": "Я загадал число. Угадаешь?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "%s"\n    }\n  }\n}\n' "$1" "$2" > docs/game.json; }
r() { printf '# Угадай число\n\nТема игры: %s.\n' "$1" > README.md; }
g 'Космос' 'угадал!'
r 'Космос'
git add docs/game.json README.md; c '2026-12-20T19:00:00+0300' 'Тексты игры: тема «Космос»'
g 'Новый год' 'угадал!'
r 'Новый год'
git add docs/game.json README.md; c '2026-12-27T20:30:00+0300' 'Тема: новый год'
g 'Новый год' 'Ура, угадал! С Новым годом!'
