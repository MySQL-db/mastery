CREATE DATABASE book_db;
USE book_db;

CREATE TABLE books (
	title VARCHAR(50) NOT NULL,
    author_fname VARCHAR(25) DEFAULT 'No First Name',
    author_lname VARCHAR(25) NOT NULL,
    released_year INT,
    stock INT,
    pages INT 
);

INSERT INTO books(title, author_fname, author_lname, released_year, stock, pages)
VALUES
	('Harry Potter and the Sorcerer''s Stone', 'J.K.', 'Rowling', 1997, 25, 309),
    ('Harry Potter and the Chamber of Secrets', 'J.K.', 'Rowling', 1998, 18, 341),
    ('Harry Potter and the Prisoner of Azkaban', 'J.K', 'Rowling', 1995, 15, 435),
    ('The Hobbit', 'J.R.R.', 'Tolkien', 1937, 14, 310),
    ('The Lord of the Rings: The Fellowship of the Ring', 'J.R.R.', 'Tolkien', 1954, 10, 423),
    ('The Lord of the Rings: The Two Towers', 'J.R.R.', 'Tolkien', 1954, 10, 423),
    ('The Shining', 'Stephen', 'King', 1954, 9, 352),
    ('It', 'Stephen', 'King', 1977, 12, 447),
    ('Atomic Habits', 'James', 'Clear', 1986, 8, 1138),
    ('Think Again', 'Adam', 'Grant', 2021, 11, 320),
    ('Gone Girl', 'Gillian', 'Flynn', 2012, 12, 432),
	('The Silent Patient', 'Alex',	'Michaelides', 2019, 10, 336),
	('Pride and Prejudice', 'Jane', 'Austen', 1813, 9, 279),
	('Emma', 'Jane', 'Austen', 1815, 7, 474),
	('The Da Vinci Code', 'Dan', 'Brown', 2003, 13, 489),
	('Inferno', 'Dan', 'Brown', 2013, 11, 480),
	('Angels & Demons', 'Dan', 'Brown', 2000, 14, 616),
	('The Maze Runner', 'James', 'Dashner', 2009, 16, 375),
	('Digital Fortress', 'Dan', 'Brown', 1998, 6, 384),
	('The Girl with the Dragon Tattoo', 'Stieg', 'Brown', 2005, 5, 465);
    
DESC books;

-- Print the total number of books in the database
SELECT COUNT(*) FROM books; 

-- Print how many books were released in each year
SELECT 
    released_year, COUNT(*) AS num_books_released
FROM
    books
GROUP BY released_year;

-- Print the total number of books in stock
SELECT 
    SUM(stock) AS total_stock
FROM
    books;
    
-- Print the average released_year for each author
SELECT 
    CONCAT_WS(' ', author_fname, author_lname) AS author,
    AVG(released_year) AS avg_released_year
FROM
    books
GROUP BY author;

-- Find the full name of the author who wrote the longest book using subquery
-- note: I assume that by “longest book” you mean the book with the maximum number of pages, not the length of the title hehe
SELECT 
    CONCAT_WS(' ',author_fname, author_lname) AS author_full_name, title, pages AS max_pages
FROM
    books
WHERE
    pages = (SELECT 
            MAX(pages)
        FROM
            books);

-- Print the following output:
	-- year(in asc order)
    -- no_of_books
	-- avg_pages
    
SELECT 
    released_year,
    COUNT(*) AS no_of_books,
    AVG(pages) AS avg_pages
FROM
    books
GROUP BY released_year
ORDER BY released_year ASC;






    