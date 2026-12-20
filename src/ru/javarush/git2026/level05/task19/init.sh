# Мир задачи: игра guess-number в истории, в docs/ — новый файл оформления style.css, Git его ещё не видел.
# .gitignore — файл студента (лежит в папке задачи), init.sh его не создаёт и не коммитит.
set -e
# Повторный запуск ничего не ломает: мир уже построен
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
printf '%s\n' '# Угадай число' '' 'Игра загадывает число, а подсказки «больше» и «меньше» ведут к ответу.' > README.md
printf '%s\n' '<!doctype html>' '<html lang="ru">' '<head><meta charset="utf-8"><title>Угадай число</title></head>' '<body><h1>Угадай число</h1></body>' '</html>' > docs/index.html
# Тексты игры — как в архиве игры (урок 3.3): сообщения и диапазон внутри режима classic
printf '%s\n' '{' '  "theme": "Космос",' '  "greeting": "Я загадал число. Угадаешь?",' '  "modes": {' '    "classic": {' '      "min": 1,' '      "max": 100,' '      "higher": "больше",' '      "lower": "меньше",' '      "win": "угадал!"' '    }' '  }' '}' > docs/game.json
# -f: в папке уже лежит .gitignore студента, а в шаблоне он прячет docs/
git add -f README.md docs/index.html docs/game.json
GIT_AUTHOR_DATE='2026-11-20T19:00:00+0300' GIT_COMMITTER_DATE='2026-11-20T19:00:00+0300' git commit -q -m 'Игра: страница и тексты'
# Новый файл оформления — пока не в истории
printf '%s\n' 'body { background: #0b1d3a; color: #f5f5f5; }' > docs/style.css
