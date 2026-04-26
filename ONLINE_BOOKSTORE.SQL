
CREATE DATABASE ONLINE_BOOKSTORE;

DROP TABLE IF EXISTS BOOKS;
CREATE TABLE BOOKS (
	BOOK_ID INT PRIMARY KEY,
	TITLE VARCHAR(100),
	AUTHOR VARCHAR(150),
	GENRE VARCHAR(50),
	PUBLISHED_YEAR INT,
	PRICE NUMERIC(10, 2) NOT NULL,
	STOCK INT
);

DROP TABLE IF EXISTS CUSTOMERS;
CREATE TABLE CUSTOMERS (
	CUSTOMER_ID INT PRIMARY KEY,
	NAME VARCHAR(200),
	EMAIL VARCHAR(80),
	PHONE VARCHAR(15),
	CITY VARCHAR(150),
	COUNTRY VARCHAR(100)
);

DROP TABLE IF EXISTS ORDERS;
CREATE TABLE ORDERS (
Order_ID INT PRIMARY KEY,
Customer_ID INT,
Book_ID INT,
Order_Date DATE,
Quantity INT,
Total_Amount NUMERIC(10,2)
);

SELECT * FROM BOOKS;
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;

-- BASIC QUESTIONS
 -- Retrieve all books in the "Fiction" genre
 SELECT
	*
FROM
	BOOKS
WHERE
	GENRE= 'Fiction';

-- Find books published after the year 1950
SELECT
	*
FROM
	BOOKS
WHERE
	PUBLISHED_YEAR > 1959;

-- List all customers from the Canada
SELECT
	*
FROM
	CUSTOMERS
WHERE
	COUNTRY = 'Canada';

-- Show orders placed in November 2023
SELECT
	*
FROM
	ORDERS
WHERE
	ORDER_DATE BETWEEN '2023-11-01' AND '2023-11-30';

-- Retrieve the total stock of books available
SELECT
	SUM(STOCK)
FROM
	BOOKS;

-- Find the details of the most expensive book
SELECT
	*
FROM
	BOOKS
ORDER BY
	PRICE DESC
LIMIT
	1;

-- Show all customers who ordered more than 1 quantity of a book
SELECT
	*
FROM
	ORDERS
WHERE
	QUANTITY > 1;

 -- Retrieve all orders where the total amount exceeds $20
SELECT
	*
FROM
	ORDERS
WHERE
	TOTAL_AMOUNT > 20;

-- List all genres available in the Books table
SELECT DISTINCT
	GENRE
FROM
	BOOKS;

-- Find the book with the lowest stock
SELECT
	*
FROM
	BOOKS
ORDER BY
	STOCK ASC;

-- Calculate the total revenue generated from all orders
SELECT
	SUM(TOTAL_AMOUNT) AS REVENUE
FROM
	ORDERS;

-- ADVANCE QUESTIONS
-- Retrieve the total number of books sold for each genre
SELECT
	B.GENRE,
	SUM(O.QUANTITY)
FROM
	BOOKS B
	JOIN ORDERS O ON B.BOOK_ID = O.BOOK_ID
GROUP BY
	GENRE;

 -- Find the average price of books in the "Fantasy" genre
SELECT AVG(PRICE) AS AVERAGE_PRICE
FROM BOOKS 
WHERE GENRE = 'Fantasy';

-- List customers who have placed at least 2 orders
SELECT
	O.CUSTOMER_ID,
	C.NAME,
	COUNT(O.ORDER_ID) AS ORDER_COUNT
FROM
	ORDERS O
	JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY
	O.CUSTOMER_ID,
	C.NAME
HAVING
	COUNT(ORDER_ID) >= 2;

-- Show the top 3 most expensive books of 'Fantasy' Genre
SELECT
	*
FROM
	BOOKS
WHERE
	GENRE = 'Fantasy'
ORDER BY
	PRICE DESC
LIMIT
	3;

-- Retrieve the total quantity of books sold by each author
SELECT
	B.AUTHOR,
	SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD
FROM
	ORDERS O
	JOIN BOOKS B ON O.BOOK_ID = B.BOOK_ID
GROUP BY
	B.AUTHOR;

-- List the cities where customers who spent over $30 are loc
SELECT DISTINCT
	C.CITY,
	TOTAL_AMOUNT
FROM
	ORDERS O
	JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
WHERE
	O.TOTAL_AMOUNT > 30;

 -- Find the customer who spent the most on orders
SELECT
	C.CUSTOMER_ID,
	C.NAME,
	SUM(O.TOTAL_AMOUNT) AS TOTAL_SPENT
FROM
	ORDERS O
	JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY
	C.CUSTOMER_ID,
	C.NAME
ORDER BY
	TOTAL_SPENT DESC
LIMIT
	1;

-- Calculate the stock remaining after fulfilling all orders
SELECT
	B.BOOK_ID,
	B.TITLE,
	B.STOCK,
	COALESCE(SUM(O.QUANTITY), 0) AS ORDER_QUANTITY,
	B.STOCK - COALESCE(SUM(O.QUANTITY), 0) AS REMAINING_QUANTITY
FROM
	BOOKS B
	LEFT JOIN ORDERS O ON B.BOOK_ID = O.BOOK_ID
GROUP BY
	B.BOOK_ID
ORDER BY
	B.BOOK_ID;


 