# Мир задачи: репозиторий игры guess-number с четырьмя коммитами; README.md с правилами появился в самом первом.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
r() { printf '%s\n' '# Угадай число: рыцарский турнир' '' "Замок загадывает число от 1 до $1." "У рыцаря $2." > README.md; }
g() { printf '%s\n' '{' '  "theme": "Средневековье",' '  "greeting": "Сэр рыцарь, угадаешь число?",' '  "modes": {' '    "classic": {' '      "min": 1,' "      \"max\": $1," '      "higher": "бери выше",' '      "lower": "бери ниже",' '      "win": "победа за тобой!"' '    }' '  }' '}' > docs/game.json; }
r 100 'семь попыток'
git add README.md; c '2026-11-16T19:00:00+0300' 'Правила игры в README'
g 100
git add docs/game.json; c '2026-11-17T19:30:00+0300' 'Тексты игры: тема «Средневековье»'
r 50 'семь попыток'
g 50
git add README.md docs/game.json; c '2026-11-18T20:00:00+0300' 'Правила: числа до 50'
r 50 'пять попыток'
git add README.md; c '2026-11-19T20:30:00+0300' 'Правила: пять попыток'
