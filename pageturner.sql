USE bookstore;

-- Q1
SELECT title, price FROM books ORDER BY price DESC;

-- Q2
SELECT title, publication_year FROM books WHERE publication_year > 2000;

-- Q3
SELECT * FROM customers WHERE country = 'USA';

-- Q4
SELECT DISTINCT country FROM customers;

-- Q5
SELECT title, price FROM books ORDER BY price LIMIT 5;

-- Q6
SELECT * FROM books WHERE title LIKE '%Foundation%';

-- Q7
SELECT * FROM books WHERE stock_quantity = 0;

-- Q8
SELECT COUNT(*) AS total_books FROM books;

-- Q9
SELECT ROUND(AVG(price), 2) AS average_price FROM books;

-- Q10
SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price FROM books;

-- Q11
SELECT genre_id, COUNT(*) AS book_count FROM books GROUP BY genre_id;

-- Q12
SELECT genre_id, SUM(stock_quantity) AS total_stock FROM books GROUP BY genre_id;

-- Q13
SELECT genre_id, COUNT(*) AS book_count FROM books
GROUP BY genre_id HAVING COUNT(*) > 3;

-- Q14
SELECT status, COUNT(*) AS order_count FROM orders GROUP BY status;

-- Q15
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author_name
FROM books b INNER JOIN authors a ON b.author_id = a.author_id;

-- Q16
SELECT b.title, g.name AS genre_name
FROM books b INNER JOIN genres g ON b.genre_id = g.genre_id;

-- Q17
SELECT o.order_id, o.order_date, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM orders o INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Q18
SELECT b.title, oi.quantity, oi.unit_price
FROM order_items oi INNER JOIN books b ON oi.book_id = b.book_id;

-- Q19
SELECT CONCAT(a.first_name, ' ', a.last_name) AS author_name, COUNT(b.book_id) AS book_count
FROM authors a LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.first_name, a.last_name;

-- Q20
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name, COUNT(o.order_id) AS order_count
FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Q21
SELECT b.title, ROUND(AVG(r.rating), 1) AS average_rating
FROM books b INNER JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title;

-- Q22
SELECT * FROM books WHERE price > (SELECT AVG(price) FROM books);

-- Q23
SELECT * FROM books b
WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.book_id = b.book_id);

-- Q24
SELECT * FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);

-- Q25
SELECT b.title, COUNT(r.review_id) AS total_reviews
FROM books b INNER JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title ORDER BY total_reviews DESC, b.book_id LIMIT 1;

-- Q26
SELECT b.title, SUM(oi.quantity) AS total_copies
FROM books b INNER JOIN order_items oi ON b.book_id = oi.book_id
GROUP BY b.book_id, b.title ORDER BY total_copies DESC, b.book_id LIMIT 1;
