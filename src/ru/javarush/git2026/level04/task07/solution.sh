# Создай репозиторий с веткой main
git init -b main
# Укажи имя автора: Вера
git config --global user.name "Вера"
# Укажи почту автора: vera@example.com
git config --global user.email "vera@example.com"
# Добавь файлы игры в будущий коммит
git add docs/game.json package.json
# Сохрани первый коммит с сообщением об игре
git commit -m "Начальная версия"