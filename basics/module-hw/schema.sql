CREATE SCHEMA IF NOT EXISTS library;

DROP TABLE IF EXISTS library.authors;
DROP TABLE IF EXISTS library.users;
DROP TABLE IF EXISTS library.books;
DROP TABLE IF EXISTS library.read_by_books;

CREATE TABLE library.authors (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL
);

CREATE TABLE library.users (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL
);

CREATE TABLE library.books (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  description VARCHAR(255),
  genres TEXT[] NOT NULL,
  author_id INT REFERENCES library.authors(id) ON DELETE CASCADE,
  user_id INT REFERENCES library.users(id) ON DELETE SET NULL,

  CHECK (genres <@ ARRAY['COMEDY', 'DRAMA', 'HORROR', 'EDUCATIONAL']::TEXT[])
);

CREATE TABLE library.read_by_books (
  user_id INT REFERENCES library.users(id) ON DELETE CASCADE,
  book_id INT REFERENCES library.books(id) ON DELETE CASCADE,
  read_at DATE DEFAULT CURRENT_DATE,
  PRIMARY KEY (user_id, book_id)
);