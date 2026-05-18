CREATE DATABASE sFunctions;
USE sFunctions;

CREATE TABLE stringF (
	sentence VARCHAR(255)
);
    
INSERT INTO stringF (sentence)
VALUES
	('Why does my cat look at me with such hatred?');
    
DESC stringF;
    
-- Reverse()
SELECT REVERSE(sentence) AS reverse_lett FROM stringF;

-- Output
-- ANSWER: I-like-cats

-- Write a query to print titles to replace spaces in titles with '->'
CREATE TABLE questionThree(
	title VARCHAR(80),
    author VARCHAR(50)
);

INSERT INTO questionThree(title)
VALUES
	('The Summer I Turned Pretty'),
	('It’s Not Summer Without You'),
	('We’ll Always Have Summer'),
	('To All the Boys I’ve Loved Before'),
	('P.S. I Still Love You'),
	('Always and Forever, Lara Jean'),
	('Burn for Burn'),
	('Fire with Fire'),
	('Ashes to Ashes');
    
DESC questionThree;

SELECT REPLACE(title, ' ', '->') AS replaced_titles FROM questionThree;

-- Print an output to show a column named 'full_name_in_caps' with all th full name of the author are in all caps.
CREATE TABLE authorTable (
	author VARCHAR(50)
);

INSERT INTO authorTable(author)
VALUES
	('Jhumpa Lahiri'),
    ('Neil Gaiman'),
    ('Neil Gaiman'),
    ('Jhumpa Lahiri'),
    ('Dave Eggers'),
    ('Dave Eggers'),
    ('Michael Chabbon'),
    ('Patti Smith'),
    ('Dave Eggers'),
    ('Neil Gaiman'),
    ('Raymond Carver'),
    ('Raymond Carver'),
    ('Don Delilo'),
    ('John Steinbeck'),
    ('David Foster Wallace'),
    ('David Foster Wallace'),
    ('Dan Harris'),
    ('Freida Harris'),
    ('George Saunders');
    
SELECT DISTINCT
	UPPER(author)
AS full_name_in_caps
FROM authorTable;
-- I used the DISTINCT keyword to ensure no duplicate names


		


