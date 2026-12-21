# Мир задачи: репозиторий игры guess-number. Папка .idea попала в историю, правило .idea/ уже закоммичено,
# а .idea/misc.xml изменён в рабочей папке. При каждом запуске получается та же история.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs .idea
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
gi() { printf '%s\n' '# Пакеты: ставит npm install, в историю не идут' 'node_modules/' '' \
       '# Журнал Claude Code учебного профиля — не в историю' '.javarush/' '.codegym/' '' \
       '# Служебные файлы систем' '.DS_Store' 'Thumbs.db' > .gitignore; }
misc() { printf '%s\n' '<?xml version="1.0" encoding="UTF-8"?>' '<project version="4">' \
         "  <component name=\"ProjectRootManager\" version=\"2\" languageLevel=\"$1\" />" '</project>' > .idea/misc.xml; }
# 1. Тексты игры (сообщения и диапазон — внутри режима classic), README и .gitignore без правила для IDE
printf '%s\n' '{' '  "theme": "Космос",' '  "greeting": "Я загадал число. Угадаешь?",' \
       '  "modes": {' '    "classic": {' '      "min": 1,' '      "max": 100,' \
       '      "higher": "больше",' '      "lower": "меньше",' '      "win": "угадал!"' \
       '    }' '  }' '}' > docs/game.json
printf '%s\n' '# Угадай число' '' 'Игра в браузере: угадайте число от 1 до 100.' > README.md
gi
git add docs/game.json README.md .gitignore; c '2026-11-20T19:00:00+0300' 'Тексты игры и README'
# 2. Правка README и вместе с ней — пять файлов .idea после git add .
printf '%s\n' '# Угадай число' '' 'Игра в браузере: угадайте число от 1 до 100.' \
       'Подсказки «больше» и «меньше» ведут к ответу.' > README.md
printf '%s\n' '# Файлы IDE, которые не нужны в истории' '/workspace.xml' > .idea/.gitignore
printf '%s\n' '<?xml version="1.0" encoding="UTF-8"?>' '<module type="WEB_MODULE" version="4" />' > .idea/guess-number.iml
misc 'ES6'
printf '%s\n' '<?xml version="1.0" encoding="UTF-8"?>' '<project version="4">' \
       '  <component name="ProjectModuleManager" />' '</project>' > .idea/modules.xml
printf '%s\n' '<?xml version="1.0" encoding="UTF-8"?>' '<project version="4">' \
       '  <component name="VcsDirectoryMappings" />' '</project>' > .idea/vcs.xml
printf '%s\n' '<?xml version="1.0" encoding="UTF-8"?>' '<project version="4" />' > .idea/workspace.xml
git add README.md .idea/.gitignore .idea/guess-number.iml .idea/misc.xml .idea/modules.xml .idea/vcs.xml
c '2026-11-21T20:10:00+0300' 'README: подсказки игры'
# 3. Сосед дописал правило .idea/ и закоммитил только его
gi
printf '%s\n' '' '# Настройки IDE' '.idea/' >> .gitignore
git add .gitignore; c '2026-11-22T21:00:00+0300' 'Настройки IDE — в .gitignore'
# 4. IDE поменяла настройку: отслеживаемый misc.xml снова изменён
misc 'ES2022'
