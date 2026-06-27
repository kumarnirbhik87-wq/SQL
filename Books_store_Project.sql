--Create Database
Create Database OnlineBookstore;

--Create Table
Drop Table If Exists Books;

Create Table Books (
	Book_ID Serial Primary Key,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price Numeric(10,2),
	Stock INT
);

Drop Table If Exists Customers;

Create Table Customers (
	Customer_ID Serial Primary Key,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(50),
	City VARCHAR(50),
	Counrty VARCHAR(50)
);

Drop Table If Exists Orders;
Create Table Orders (
	Orders_ID Serial Primary Key,
	Customer_ID INT	References Customers(Customer_ID),
	Book_ID INT References Books(Book_ID),
	Order_Date Date,
	Quantity INT,
	Total_Amount Numeric(10,2)
);

Select*From Books;
Select*From Customers;
Select*From Orders;

--1) Retrieve all books in the "Fiction" genre
Select*From Books
Where Genre='Fiction';
--2) Find books published after the year 1950
Select*From Books
Where published_year>1950;
--3) List all customers from the Canada
Select*From Customers
Where Country= 'Canada';
--4) Show orders placed in November 2023
Select * From Orders
Where order_date between '2023-11-01'and'2023-11-30';
--5) Retrieve the total stock of books available
Select Sum(stock) as total_stocks
From Books;
--6) Find the details of the most expensive book
Select * From Books Order By  Price Desc;
--If needed only one
Select * From Books Order By  Price Desc Limit 1;


--7) Show all customers who ordered more than 1 quantity of a book
Select * From Orders
Where quantity>6;
--8) Retrieve all orders where the total amount exceeds $20
Select * From Orders
Where total_amount>20;

Select * From Orders
Where total_amount>20
Order By total_amount Desc;

--9) List all genres available in the Books table
Select Distinct genre From Books;

--10) Find the book with the lowest stock
Select * From Books 
Order By Stock ASC;

--11) Calculate the total revenue generated from all orders
Select Sum(total_amount) From Orders; 

--Advance Queries
--1) Retrieve the total number of books sold for each genre
Select *From Orders;

Select b.genre, Sum(o.quantity) AS total_book_sold
From Orders o
Join Books b ON o.book_id = b.book_id
Group By b.genre;

--2) Find the average price of books in the "Fantasy" genre
Select Avg(price) As average_price
From Books
Where Genre = 'Fantasy';

--3) List customers who have placed at least 2 orders
Select customer_id, Count(order_id) As order_count 
From Orders
Group by Customer_id
Having Count(*)>2; 

--With customer name
Select c.name,c.customer_id, Count(order_id) As order_count 
From Customers c
Join orders o On c.customer_id = o.customer_id
Group by c.name, c.customer_id
Having Count(o.order_id)>2; 

--4) Find the most frequently ordered book
Select Book_id, Count(order_id) As order_count 
From Orders
Group by Book_id
Order By order_count Desc
Limit 1; 
--With book name
Select b.title, b.book_id, Count(order_id) As most_ordered_Book
From Books b
Join Orders o On b.book_id = o.book_id
Group By b.title, b.book_id
Order By most_ordered_book Desc;

--5) Show the top 3 most expensive books of 'Fantasy' Genre
Select *From Books
Where Genre = 'Fantasy'
Order by Price Desc Limit 3;

--6) Retrieve the total quantity of books sold by each author
Select b.author,Sum(o.quantity) As Total_Book_sold
From Orders o
Join books b On o.book_id=b.book_id
Group by b.author;

--7) List the cities where customers who spent over $30 are located
Select Distinct c.city,total_amount 
From Orders o
Join Customers c on o.customer_id = C.customer_id
Where o.total_amount>30;

--list the cities where the total spending by customers exceeds $30
Select c.city, sum(total_amount) as Total_spent
From Orders o
Join Customers c on o.customer_id = C.customer_id
Group by c.city
Having sum(total_amount) > 30;

--8) Find the customer who spent the most on orders
SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_spent_most
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent_most desc;
--9) Calculate the stock remaining after fulfilling all orders
SELECT b.book_id, b.title,b.stock,
COALESCE(SUM(o.quantity),0) AS Order_quantity,
	b.stock-COALESCE(SUM(o.quantity),0) AS remaning_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id, b.Title, b.stock;