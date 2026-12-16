# Мир задачи: репозиторий игры guess-number с двумя коммитами. После них README.md изменён, а TIPS.md создан, но ещё не отслеживается.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
printf '{\n  "theme": "Космос",\n  "greeting": "Ну что, сыграем?"\n}\n' > docs/game.json
git add docs/game.json; c '2026-11-20T19:00:00+0300' 'Тексты игры'
printf '# Угадай число\n\nИгра загадывает число, а ты угадываешь.\n' > README.md
git add README.md; c '2026-11-21T19:30:00+0300' 'README: как играть'
# Правка README без отметки и новый файл советов: их студент сохраняет сам
printf '# Угадай число\n\nИгра загадывает число, а ты угадываешь.\n\nСоветы для новичков лежат в файле TIPS.md.\n' > README.md
printf '# Советы\n\nНачни с середины: назови 50.\nПосле подсказки дели оставшийся отрезок пополам.\n' > TIPS.md
