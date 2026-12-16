# Мир задачи: репозиторий игры guess-number. Правка README.md дописана, но не отмечена; рядом лежит служебная папка .idea/ от IDE.
set -e
git init -q -b main
git config user.name 'Студент'
git config user.email 'student@example.com'
printf '%s\n' init.sh solution.sh >> .git/info/exclude
mkdir -p docs .idea
c() { GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }
printf '{\n  "theme": "Космос",\n  "greeting": "Ну что, сыграем?",\n  "modes": {\n    "classic": {\n      "min": 1,\n      "max": 100,\n      "higher": "больше",\n      "lower": "меньше",\n      "win": "угадал!"\n    }\n  }\n}\n' > docs/game.json
git add docs/game.json; c '2026-11-23T19:00:00+0300' 'Тексты игры: тема «Космос»'
printf '# guess-number\n\nИгра «угадай число».\n' > README.md
git add README.md; c '2026-11-24T20:10:00+0300' 'README: что это за игра'
# Правка README: дописано, как играть. В индекс её не клали
printf '# guess-number\n\nИгра «угадай число».\n\n## Как играть\n\nКомпьютер загадывает число, вы называете своё.\nПодсказка «больше» или «меньше» ведёт к ответу.\n' > README.md
# Служебная папка IDE: Git за ней не следит
printf '<?xml version="1.0" encoding="UTF-8"?>\n<project version="4" />\n' > .idea/misc.xml
printf '<?xml version="1.0" encoding="UTF-8"?>\n<project version="4">\n  <component name="VcsDirectoryMappings">\n    <mapping directory="" vcs="Git" />\n  </component>\n</project>\n' > .idea/vcs.xml
printf '<?xml version="1.0" encoding="UTF-8"?>\n<project version="4">\n  <component name="ProjectModuleManager" />\n</project>\n' > .idea/modules.xml
