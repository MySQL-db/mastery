CREATE DATABASE rSelection;
USE rSelection;

CREATE TABLE books (
    book_id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(100),
    author_fname VARCHAR(100),
    author_lname VARCHAR(100),
    released_year INT,
    stock_quantity INT,
    pages INT,
    PRIMARY KEY(book_id)
);

INSERT INTO books (title, author_fname, author_lname, released_year, stock_quantity, pages)
VALUES
	('The Namesake', 'Jhumpa', 'Lahiri', 2003, 32, 291),
	('Norse Mythology', 'Neil', 'Gaiman',2016, 43, 304),
	('American Gods', 'Neil', 'Gaiman', 2001, 12, 465),
	('Interpreter of Maladies', 'Jhumpa', 'Lahiri', 1996, 97, 198),
	('A Hologram for the King: A Novel', 'Dave', 'Eggers', 2012, 154, 352),
	('The Circle', 'Dave', 'Eggers', 2013, 26, 504),
	('The Amazing Adventures of Kavalier & Clay', 'Michael', 'Chabon', 2000, 68, 634),
	('Just Kids', 'Patti', 'Smith', 2010, 55, 304),
	('A Heartbreaking Work of Staggering Genius', 'Dave', 'Eggers', 2001, 104, 437),
	('Coraline', 'Neil', 'Gaiman', 2003, 100, 208),
	('What We Talk About When We Talk About Love: Stories', 'Raymond', 'Carver', 1981, 23, 176),
	("Where I'm Calling From: Selected Stories", 'Raymond', 'Carver', 1989, 12, 526),
	('White Noise', 'Don', 'DeLillo', 1985, 49, 320),
	('Cannery Row', 'John', 'Steinbeck', 1945, 95, 181),
	('Oblivion: Stories', 'David', 'Foster Wallace', 2004, 172, 329),
	('Consider the Lobster', 'David', 'Foster Wallace', 2005, 92, 343),
	('10% Happier', 'Dan', 'Harris', 2014, 29, 256), 
	('fake_book', 'Freida', 'Harris', 2001, 287, 428),
	('Lincoln In The Bardo', 'George', 'Saunders', 2017, 1000, 367);

DESC books;

-- Select all titles that contains the word 'stories'
SELECT title FROM books 
WHERE title LIKE "%stories%" 
COLLATE utf8mb4_general_ci; 
/* based on my research, I used utf8mb4 so the search works
 for all characters and is case-insensitive, I also tried without it,
 and it worked the same on my MySQL version, 
 but using utf8mb4 makes it safer for different setups.*/
 
-- Find the longest book page (title,pages)
SELECT title, pages FROM books 
ORDER BY pages DESC LIMIT 1;

-- Find all books with an author_lname that contains a whitespace using LIKE
SELECT title, author_lname 
FROM books 
WHERE author_lname 
LIKE "% %";

-- Find the 3 books with the lowest stock (title, year, stock)
SELECT title, released_year, stock_quantity
FROM books
ORDER BY stock_quantity ASC 
LIMIT 3;


    


