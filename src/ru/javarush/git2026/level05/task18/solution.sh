# Сними отслеживание с party-list.txt, а сам файл оставь на диске
git rm --cached party-list.txt
# Положи изменённый .gitignore в индекс
git add .gitignore
# Сохрани коммит с сообщением о списке гостей
git commit -m "Убран список гостей"