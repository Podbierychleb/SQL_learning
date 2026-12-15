#10 Sample queries for SAKILA Database

# 1) All films with PG-13 films with rental rate of 2.99 or lower

select * from film f
where f.rental_rate <= 2.99
and f.rating = 'PG-13';

# 2) All films starting with the letter c, that have deleted scenes

select f.title, f.special_features, f.release_year
	from film f
where f.special_features like '%Deleted Scenes%'
		and title like 'c%';

# 3) All active customers and count how many there are

select count(*)
from(
	select *
    from customer
	where active = 1
) as active_customers

# 4) Names of customers who rented a movie on 26th July 2005

# 5) Distinct names of customers who rented a movie on 26th July 2005

# H1) How many distinct last names we have in the data?

# 6) How many rentals we do on each day?

# 7) All Sci-fi films in our catalogue

# 8) Customers and how many movies they rented from us so far?

# 9) Which movies should we discontinue from our catalogue (less than 5 lifetime rentals)

# 10) Which movies are not returned yet?

# H2) How much money and rentals we make for Store 1 by day?
# What are the three top earning days so far?