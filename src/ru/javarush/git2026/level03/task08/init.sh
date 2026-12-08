# Мир задачи: репозиторий игры guess-number с первым коммитом и уже сделанной правкой подсказок в game.json
set -e
if [ -d .git ]; then
  echo "Репозиторий игры уже создан"
  exit 0
fi

git init -q -b main
git config user.name 'Учебный курс'
git config user.email 'course@example.com'
printf '%s\n' init.sh solution.sh .javarush/ .codegym/ >> .git/info/exclude

# Первый коммит: черновик текстов игры
printf '%s\n' '{"theme": "Космос", "greeting": "Я загадал число. Угадаешь?", "higher": "больше", "lower": "меньше", "win": "угадал!"}' > game.json
git add game.json
GIT_AUTHOR_DATE='2026-11-02T10:00:00+03:00' GIT_COMMITTER_DATE='2026-11-02T10:00:00+03:00' git commit -q -m 'Добавлен черновик текстов игры'

# Правка после первого коммита: подсказки стали понятнее, но ещё не закоммичены
printf '%s\n' '{"theme": "Космос", "greeting": "Я загадал число. Угадаешь?", "higher": "загаданное число больше", "lower": "загаданное число меньше", "win": "угадал!"}' > game.json
