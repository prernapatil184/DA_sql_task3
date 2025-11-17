select * from authors
select * from bookauthors
select * from bookcopies
select * from books
select * from borrower
select * from members

--Query

--Alter		

1.	Add a column toQu the authors table to store award information.
alter table authors add column awards varchar 

2.	Rename the condition column in bookcopies to book_condition.
alter table bookcopies rename column condition to book_condition

3.	Change the data type of contact_no in members to varchar.
alter table members alter column contact_no  type varchar

4.	Set a default value of 'Unknown' for the publisher column in books.
alter table books alter column publisher set default 'Unknown'

5.	Remove the nationality column from the authors table.
alter table authors drop column nationality 

6.	Add a NOT NULL constraint to the book_name column in books.

7.	Add a new column language to the books table.
alter table books add column language varchar

8.	Add a column is_active to the members table with default value true.
alter table members add column is_active boolean default true

9.	Add a column edition to the books table.
alter table books add column edition int

10.	Add a column genre to the books table.
alter table books add column genre varchar

11.Add a column biography to authors
alter table authors add column biography varchar

12.In books, add columns price and language, and set a default value for publisher.
alter table books add column price int  ; 
alter table books add column language varchar ;
alter table books alter column publisher set default 'unknown';

13.Modify members by changing contact_no to varchar, adding address, and enforcing NOT NULL on email.
alter table members alter column contact_no type varchar ;
alter table members add column address varchar;
alter table members alter column  email set not null  ;

14.In bookcopies, rename condition to book_condition, add a column last_checked (date), and set shelf_location as NOT NULL.
alter table bookcopies rename  column book_condition to condition  ;
alter table bookcopies add column last_checked date;
alter table bookcopies alter column shelf_location set not null  ;

15.Add columns genre, edition, and language to the books table.
alter table books add column genre varcahr;
alter table books add column edition int;
alter table books add column language  varchar;

--Update
16. Update the 'publisher' of the book titled `'The Alchemist'` to `'Penguin Books'.
update books set publisher= 'Penguin Books' where book_name ='The Alchemist';

17. Set the `return_date` to today for the borrower with `borrower = 7`.
update borrower set return_date ='2025-11-12' where borrower='7'

18. Change the `shelf_location` of all books with `condition = 'Damaged'` to `'Repair Section'`.  
update bookcopies set shelf_location='Repair Section' where condition = 'poor'

20. Update the `email` of the member with `member_id = 3` to `'new.email@example.com'`. 
update members set email='new.email@example.com' where member_id = 3


21. Extend the `due_date` by 5 days for all borrowers whose `due_date` is before today.  
update borrower set due_date= due_date + interval '5 days' where due_date < current_date

22. Update the `book_code` of the book with `book_id = 12` to `'BK2025X'`. 
update books set book_code ='BK2025X' where book_id = '12'

23. Set the `contact_no` of the member named `'Ravi Kumar'` to `'9876543210'`.  
update members set contact_no='9876543210' where first_name='Ravi' and last_name= 'kumar'

24. Change the `author_role` to `'editor'` for the author with `author_id = 4` in book `book_id = 2`.
update bookauthors set  author_role ='editor' where author_id ='4' and book_id='2' 

25. Update the `last_inventory_date` of all bookcopies acquired before `'2020-01-01'` to `'2025-01-01'`.
update bookcopies set last_inventory_date = '2025-01-01' where acquired_date <'2020-01-01' 


--  count, Group by, as

26. Authors grouped by nationality
select nationality, count(*) from authors group by nationality

27.  Borrowers grouped by due date
select due_date, count(*) from borrower group by due_date

28. Books grouped by language
select language, count(*) from books group by language

29. Count of books per genre
select genre, count(*) from books group by genre

30. Count books per publisher
select publisher, count(*) from books group by publisher

--LIMIT, UNION, INTERSECT
31. Show top 5 newest books
select * from books order by publication_year desc limit 5


32. Union of all author first names and member first names
select first_name from authors union select first_name from members

33. Union of all bookcodes and accession numbers
select book_code from books union select accession_number from bookcopies

34. Top 3 shelf locations by book count
select shelf_location, count(*) as total from bookcopies group by shelf_location order by total desc limit 3;

35. Show top 3 members by borrow count
select member_id, count(*) as borrow_count from borrower group by member_id order by borrow_count desc limit 3;


-- Aggregate Functions 

36. Total number of books
select count(*) from books;

37. Average publication year
select avg(publication_year) from books;

38. Earliest acquired date
select min(acquired_date) from bookcopies;

39. Latest inventory date
select max(last_inventory_date) from bookcopies;

40. Total number of members
select count(*) from members;

41. Average borrow duration
select avg(return_date - borrower_date) from borrower where return_date is not null;

42. Count of unique publishers
select count(distinct publisher) from books;

43. Total number of borrowed copies
select count(distinct copy_id) from borrower;

44. Total number of authors
select count(*) from authors;

--JOIN

45. List books with authors
select b.book_name, a.first_name, a.last_name from books b join authors a on b.book_id = a.book_id;

46. Borrower details with member names
select br.borrower_date, br.due_date, m.first_name, m.last_name from borrower br join members m on br.member_id = m.member_id;

47. Bookcopies with book names
select bc.accession_number, b.book_name from bookcopies bc join books b on bc.book_id = b.book_id;

48. Authors and roles per book
select b.book_name, a.first_name, ba.author_role from bookauthors ba join authors a on ba.author_id = a.author_id join books b on ba.book_id = b.book_id;

49.	Display all author-book pairs using joins.
select a.first_name, a.last_name, b.book_name from authors a join books b on a.book_id = b.book_id;

50. Show borrowed bookcopies with their shelf locations.
select br.borrower, bc.accession_number, bc.shelf_location from borrower br join bookcopies bc on br.copy_id = bc.copy_id;



