-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the database

-- Create Tables
DROP TABLE IF EXISTS Books;

CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS customers;

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS orders;

CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM '‪D:\Data anayst\postgresql\PROJECT\Books.csv' 
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM '‪D:\Data anayst\postgresql\PROJECT\Customers.csv' 
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'D:\Course Updates\30 Day Series\SQL\CSV\Orders.csv' 
CSV HEADER;




-- 1) Retrieve all books in the "Fiction" genre:

SELECT * from Books
where genre='Fiction';



-- 2) Find books published after the year 1950:

SELECT * from Books
where published_year>1950;



-- 3) List all customers from the Canada:

SELECT * FROM Customers 
WHERE country='Canada';


-- 4) Show orders placed in November 2023:

SELECT * FROM orders 
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';


-- 5) Retrieve the total stock of books available:

SELECT SUM(stock) as Total_stock from books;


-- 6) Find the details of the most expensive book:

SELECT MAX(price) as expensive_book from books;


-- 7) Show all customers who ordered more than 1 quantity of a book:

SELECT * FROM Orders 
WHERE quantity>1;


-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT * FROM Orders 
WHERE total_amount>20;


-- 9) List all genres available in the Books table:

SELECT DISTINCT genre FROM Books;


-- 10) Find the book with the lowest stock:

SELECT MIN(price) as low_stock from books;

SELECT * FROM Books 
ORDER BY stock 
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:

select sum(total_amount)
as revenue_generated from orders;


-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

SELECT * FROM ORDERS;


-- SELECT b.Genre,o.Quantity
-- FROM Orders o
-- JOIN Books b ON o.book_id = b.book_id;    - IT SHOWS THE GENRE AND QUANTITY 


-- and then 

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold  -- WE WANT THE QUANTITY SUM
FROM Orders o
JOIN Books b ON o.book_id = b.book_id  -- CHOOSE BOOK_ID BECUASE IT 
GROUP BY b.Genre;  -- WITH THIS FUCNTION GENRE WILL BE SIMULATED 



-- 2) Find the average price of books in the "Fantasy" genre:

select Avg(price) as averge_in_fantasy
from Books
where genre='Fantasy';


-- 3) List customers who have placed at least 2 orders:

--SELECT * FROM Orders;

SELECT customer_id,  COUNT(Order_id) AS ORDER_COUNT
FROM Orders 
GROUP BY customer_id
HAVING COUNT(Order_id) >=2;

   ---OR IF WANT TO SHOW THE CUSTOMER NAME AS WELL --
   
SELECT o.customer_id, c.name, COUNT(o.Order_id) AS ORDER_COUNT
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(Order_id) >=2;



-- 4) Find the most frequently ordered book:

SELECT * FROM Orders;

SELECT book_id , count(order_id) as order_count
from orders 
group by book_id 
order by order_count desc 
limit 1;

                 -- or if we have to show the title name 



SELECT o.book_id ,b.title, count(order_id) as order_count
from orders o
join books b 
on o.book_id=b.book_id
group by o.book_id , b.title 
order by order_count desc 
limit 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT * FROM books
WHERE genre ='Fantasy'
ORDER BY price  LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:

-- SELECT * FROM Books;
-- SELECT * FROM Orders;

select b.author, sum(o.quantity) as Total_sold
from orders o 
join books b on o.book_id=b.book_id
group by b.author;



-- 7) List the cities where customers who spent over $30 are located:


select distinct c.city , total_amount 
from orders o 
join customers c on c.customer_id=o.customer_id
where total_amount>=30;


-- 8) Find the customer who spent the most on orders:

SELECT * FROM Customers;
SELECT * FROM Orders;

select c.customer_id, c.name, sum(total_amount) as total_spent
from customers c 
join orders o  on c.customer_id=o.customer_id
group by  c.customer_id, c.name
order by  total_spent desc
limit 1;



--9) Calculate the stock remaining after fulfilling all orders:  #### 


SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;



