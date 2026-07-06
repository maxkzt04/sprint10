#!/bin/bash

# создаём каталог task с вложенными папками
mkdir -p task/dir1 task/dir2 task/dir3/dir4

# переходим в директорию task
cd task

# создаём пустой файл task/dir2/empty
touch dir2/empty

# создаём файл task/dir2/hello.sh содержанием:
cat > dir2/hello.sh <<'EOF'
#!/bin/bash
echo "$1, привет!"
EOF

# даем на файла (764) rwxrw-r--
chmod 764 dir2/hello.sh

# сохраняем список файлов task/dir2 в task/dir2/list.txt
ls dir2 > dir2/list.txt

# копируем содержимое каталога task/dir2 в каталог task/dir3/dir4
cp -r dir2/* dir3/dir4/

# находим все файлы с расширением *.txt и записываем их в task/dir1/summary.txt
find . -name "*.txt" > dir1/summary.txt

# дописываем в task/dir1/summary.txt содержимое task/dir2/list.txt
cat dir2/list.txt >> dir1/summary.txt

# Создаем переменную NAME со значением "Всем студентам"
NAME="Всем студентам"

# запускаем скрипт task/dir2/hello.sh с переменной NAME в качестве аргумента   
./dir2/hello.sh "$NAME" >> dir1/summary.txt

# перемещаем с переименованием task/dir1/summary.txt в task/Практическое задание
mv dir1/summary.txt "Практическое задание"

#  выводим на консоль содержимое файла task/Практическое задание
cat "Практическое задание"

# Выводим строки, содержащие слово "dir" из файла "Практическое задание" и сортируем их
grep "dir" "Практическое задание" | sort

# Переходим в родительскую директорию для task
cd ..

# Удаляем директорию task со всем содержимым 
rm -rf task

