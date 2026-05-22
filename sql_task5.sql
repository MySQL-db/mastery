CREATE DATABASE data_b;
USE data_b;

-- What is a good use case for CHAR
/*Even though a string can store 1 or 2 characters, 
 *we should pick the right datatype so we don’t waste space. 
 *CHAR is good for values that are always the same length,
 *like gender 'M' or 'F' or country codes 'US', 'PH'
 */
 
-- What are the appropriate data types for the following
-- Assume that price is less than 1,000,000
CREATE TABLE inventory (
	item_name VARCHAR(30),
    price DECIMAL(8, 2),
    quantity INT
);

-- What is the difference between a DATETIME and TIMESTAMP
CREATE TABLE test_table (
	ts TIMESTAMP,
    dt DATETIME
);

INSERT INTO test_table (ts, dt)
VALUES (NOW(), NOW());

SELECT * FROM test_table; 
/* It appears that the results are the same,
 * In addition, based on our previous discussion,
 * TIMESTAMP has a range of 1970 – 2038, while DATETIME ranges from 0000 – 9999.
 * Therefore, it is generally safer to use DATETIME than TIMESTAMP. However,
 * TIMESTAMP is useful for tracking different time zones when needed. 
 * For example, for a global event where users log in from different locations, 
 * it can track login and logout times based on each user’s local time zone.
 */
 
 -- Print the current time
 CREATE TABLE curr_time (
	time_now TIME
);

INSERT INTO curr_time (time_now)
VALUES 
	(CURTIME());
    
SELECT TIME(time_now) FROM curr_time;

-- Print the current day of the week (The Number)
CREATE TABLE day_week (
	curr_day_week DATE
);

INSERT INTO day_week (curr_day_week)
VALUES
	(NOW());
    
SELECT DAYOFWEEK(curr_day_week) FROM day_week;

-- Print the current day using this format: mm/dd/yyyy
CREATE TABLE curr_day (
	day_now DATE
);

INSERT INTO curr_day (day_now)
VALUES
	(CURDATE());
    
SELECT DATE_FORMAT(day_now, '%m/%d/%Y') FROM curr_day;

-- Print out the current date and time using format: January 2nd at 3:15
CREATE TABLE curr_dt (
	dt_now DATETIME
);

INSERT INTO curr_dt (dt_now) 
VALUES
	(NOW());

SELECT DATE_FORMAT(dt_now, '%M %D at %l:%i') AS date_formatted FROM curr_dt;
    