# Отметь все изменения в папке игры
git add .
# Сними отметку со служебной папки IDE
git restore --staged .idea/
# Покажи строки, которые уйдут в коммит
git diff --staged
# Сохрани коммит про README
git commit -m "README: дописано как играть"