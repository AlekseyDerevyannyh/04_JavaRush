# Мир задачи: папка игры guess-number и пустой репозиторий с веткой main — коммитов нет, ничего не отмечено.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh .javarush/ .codegym/ >> .git/info/exclude
mkdir -p docs src
printf '%s\n' 'node_modules/' > .gitignore
printf '%s\n' '# Угадай число' '' 'Игра в терминале: компьютер загадывает число, вы угадываете.' > README.md
printf '%s\n' '{' '  "name": "guess-number",' '  "version": "1.0.0",' '  "private": true' '}' > package.json
printf '%s\n' '{' '  "theme": "Лес",' '  "greeting": "Я загадал число. Угадаешь?",' '  "modes": {' '    "classic": {' '      "min": 1,' '      "max": 100,' '      "higher": "больше",' '      "lower": "меньше",' '      "win": "угадал!"' '    }' '  }' '}' > docs/game.json
printf '%s\n' '// Игра «Угадай число»: тексты берутся из docs/game.json' 'console.log("Угадай число");' > src/game.ts
