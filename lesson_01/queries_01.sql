#10 Sample queries for SAKILA Database

# 1) All films with PG-13 films with rental rate of 2.99 or lower

SELECT * FROM film f
WHERE f.rental_rate <= 2.99
AND f.rating = 'PG-13';

# 2) All films starting with the letter c, that have deleted scenes

SELECT f.title, f.special_features, f.release_year
	FROM film f
WHERE f.special_features LIKE '%Deleted Scenes%'
		AND title LIKE 'c%';

# 3) All active customers and count how many there are

SELECT COUNT(*)
FROM(
	SELECT *
    FROM customer
	WHERE active = 1
) AS active_customers;

# 4) Names of customers who rented a movie on 26th July 2005

SELECT r.rental_id, r.rental_date,
		CONCAT(c.first_name,' ', c.last_name) 'Full name' FROM rental r
JOIN customer c ON c.customer_id = r.customer_id
WHERE DATE(r.rental_date) = '2005-07-26';

# 5) Distinct names of customers who rented a movie on 26th July 2005

SELECT DISTINCT r.customer_id,
		CONCAT(c.first_name,' ', c.last_name) 'Full name' FROM rental r
JOIN customer c ON c.customer_id = r.customer_id
WHERE DATE(r.rental_date) = '2005-07-26';

# H1) How many distinct last names we have in the data?

SELECT COUNT(DISTINCT c.last_name) FROM customer c;

# 6a) How many rentals we do on each day?

SELECT DATE(rental_date) d, COUNT(*) FROM rental
GROUP BY DATE(rental_date);

# 6b) Show the higest amount of rentals in a day and the date. 

SELECT DATE(rental_date) d, COUNT(*) FROM rental
GROUP BY DATE(rental_date)
ORDER BY COUNT(*) DESC
LIMIT 1;

# 7) All Sci-fi films in our catalogue

SELECT fc.film_id, f.title, fc.category_id, c.name FROM film_category fc
JOIN category c ON c.category_id = fc.category_id
JOIN film f ON f.film_id = fc.film_id
WHERE c.name = 'Sci-Fi';

# 8) Customers and how many movies they rented from us so far?

SELECT r.customer_id, c.first_name, c.last_name, COUNT(*) 'Count' FROM rental r
JOIN customer c ON c.customer_id = r.customer_id
GROUP BY r.customer_id
ORDER BY COUNT(*) DESC;

# 9) Which movies should we discontinue from our catalogue (less than 2 lifetime rentals)

WITH low_rentals as
	(SELECT inventory_id, COUNT(*) FROM rental r
	GROUP BY inventory_id
	HAVING COUNT(*) < 2)
SELECT low_rentals.inventory_id, i.film_id, f.title FROM low_rentals
JOIN inventory i ON i.inventory_id = low_rentals.inventory_id
JOIN film f ON f.film_id = i.film_id;

# 10) Which movies are not returned yet?

SELECT rental_date, customer_id, i.film_id, f.title
FROM rental r
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
WHERE r.return_date IS NULL
ORDER BY f.title;

# H2) How much money and rentals we make for Store 1 by day?

SELECT date(rental_date), r.staff_id, amount
from rental r
join payment p on p.rental_id = r.rental_id
where r.staff_id = '1';
select sum(amount)
from rental r;

# What are the three top earning days so far?


