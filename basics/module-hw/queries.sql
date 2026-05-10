SELECT * from library.books;
SELECT * from library.authors;
SELECT * from library.read_by_books;
SELECT * from library.users;

# Вывести все книги жанра "драма в алфавитном порядке"
SELECT *
FROM library.books
WHERE genres @> ARRAy['DRAMA']::TEXT[]
ORDER BY title ASC;

# Вывести все книги, которые сейчас читают пользователи
SELECT title, genres, user_id
FROM library.books
WHERE user_id IS NOT NULL
ORDER BY user_id ASC, title ASC;

# Подсчитать, сколько книг у каждого автора
SELECT a.first_name, a.last_name, a.id, COUNT(b.id) as books_count
FROM library.authors AS a
LEFT JOIN library.books AS b ON a.id = b.author_id
GROUP BY a.first_name, a.last_name, a.id
ORDER BY books_count DESC;

# Подсчитать, сколько книг прочел каждый пользователь
SELECT u.id, u.first_name, COUNT(rbb.book_id) as books_read
FROM library.users AS u
JOIN library.read_by_books AS rbb ON u.id = rbb.user_id
GROUP BY u.id, u.first_name;

# Вывести последний раз, когда каждый пользователь читал книгу
SELECT u.id, u.first_name, u.last_name, MAX(rbb.read_at) as last_read_at
FROM library.users AS u
JOIN library.read_by_books AS rbb ON u.id = rbb.user_id
GROUP BY u.id, u.first_name, u.last_name
ORDER BY last_read_at DESC NULLS LAST;

# Показать список книг вместе с фамилией автора
SELECT b.title, a.last_name
FROM library.books AS b
JOIN library.authors AS a ON b.author_id = a.id;

# Показать список книг, их авторов и текущих пользователей-владельцев книги
SELECT b.title, b.author_id, a.first_name, b.user_id, u.first_name
FROM library.books AS b
JOIN library.authors AS a ON b.author_id = a.id
JOIN library.users AS u ON b.user_id = u.id
WHERE b.user_id IS NOT NULL;

# Показать список книг, их авторов и последнего читателя
SELECT 
  rbb.user_id, 
  u.first_name || ' ' || u.last_name as user,
  a.id,
  a.first_name || ' ' || a.last_name as author,
  rbb.book_id,
  b.title as book_title,
  rbb.read_at
FROM library.read_by_books as rbb
JOIN library.users as u ON rbb.user_id = u.id
JOIN library.books as b ON rbb.book_id = b.id
JOIN library.authors as a ON b.author_id = a.id
ORDER BY rbb.read_at DESC;

# Обновить поле user_id у книги с id = 5
UPDATE library.books
SET user_id = 1
WHERE id = 5;

# Добавить новый жанр книге "Азбука программирования"
UPDATE library.books
SET genres = array_append(genres, 'DRAMA')
WHERE title = 'Азбука программирования'
  AND NOT genres @> ARRAY['DRAMA']::TEXT[];

# Удалить книгу с id = 2 у пользователя с id = 1
DELETE FROM library.read_by_books
WHERE user_id = 1
  AND book_id = 2;

# Удалить автора с id = 3
DELETE FROM library.authors
WHERE id = 3;

