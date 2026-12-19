# Мир задачи: репозиторий игры guess-number. Список гостей party-list.txt попал в последний коммит,
# строка для него уже дописана в .gitignore, но ещё не закоммичена. История одна и та же при каждом запуске.
set -e
if [ -d .git ]; then exit 0; fi
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
printf '%s\n' '# Пакеты: ставит npm install, в историю не идут' 'node_modules/' '' '# Журнал Claude Code учебного профиля — не в историю' '.javarush/' '.codegym/' '' '# Служебные файлы систем' '.DS_Store' 'Thumbs.db' '' '# Настройки IDE' '.idea/' > .gitignore
printf '%s\n' '{' '  "theme": "Космос",' '  "greeting": "Я загадал число. Угадаешь?",' '  "modes": {' '    "classic": {' '      "min": 1,' '      "max": 100,' '      "higher": "больше",' '      "lower": "меньше",' '      "win": "угадал!"' '    }' '  }' '}' > docs/game.json
printf '%s\n' '# guess-number' '' 'Игра «угадай число» в браузере.' > README.md
git add .gitignore docs/game.json README.md; c '2026-11-24T19:00:00+0300' 'Стартовый проект игры'
printf '%s\n' '' 'Подсказки: «больше» и «меньше».' >> README.md
printf '%s\n' 'Гости: Саня, Вера' 'Закуски: пицца, орешки' 'Игры: Каркассон, Кодовые имена' > party-list.txt
git add README.md party-list.txt; c '2026-11-25T21:20:00+0300' 'README: подсказки игры'
printf '%s\n' '' '# Свои списки — не в историю' 'party-list.txt' >> .gitignore
