CREATE DATABASE case_s;
USE case_s;

CREATE TABLE books (
    book_id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(100) COLLATE utf8mb4_general_ci, -- Practicing using this more to make searches safer and case-insensitive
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

-- Select all books written before 1980 (not including 1980)
SELECT * FROM books WHERE released_year < 1980;

-- Select all books written by Eggers or Chabon
SELECT * FROM books WHERE author_lname = 'Eggers' OR author_lname = 'Chabon';

-- Select all books written by Lahiri, that are all published after 2000
SELECT * FROM books WHERE author_lname = 'Lahiri' AND released_year > 2000;

-- Select all books with page count between 100 and 200
SELECT * FROM books WHERE pages BETWEEN 100 AND 200;

-- Select all books where author's last name starts with a C or an S
SELECT * FROM books WHERE author_lname LIKE "C%" OR author_lname LIKE "S%";

-- Create a case statement where we could display a column called 'TYPE' based on the following logic (display title, last_name, and type column):
	-- If title contains 'stories' -> 'Short Stories'
	-- Books titled: 'Just Kids' and 'A Heartbreaking Work' -> 'Memoir'
	-- Everything else -> Novel
        
SELECT 
	title,
    author_lname,
	CASE
		WHEN title LIKE "%stories%" THEN "Short Stories"
        WHEN title LIKE "%Just Kids%" 
			OR title LIKE "%A Heartbreaking Work%"
		THEN "Memoir"
        ELSE "Novel"
	END AS type_column
FROM books;
        




    

