USE mydatabase;
 -- CREATE TABLE
 CREATE TABLE Books(
  book_id INT UNIQUE AUTO_INCREMENT,
  title VARCHAR(50) NOT NULL,
  isbn VARCHAR(50) UNIQUE ,
  price DECIMAL(20,5),
  published_date DATE,
  in_stock INT DEFAULT 1,
  PRIMARY KEY(book_id));
  
  DESC Books;
  
  -- INSERTING DATA

INSERT INTO Books
   (title , isbn , price , published_date , in_stock)
VALUES
   ('e-learning' , '76548' , 500 , '2020-08-09' , 07),
   ('science' , '56732' , 750 , '2005-05-10' , 03),
   ('biology' , '87905' , 674 , '2000-08-05' , 16),
   ('physics' , '34526' , 346 , '2023-10-25' , 21),
   ('knowledge' , '67543' , 430 , '2001-02-28' , 22);
   
   SELECT *
   from Books;
   -- changing title to booktitle
   
   ALTER TABLE Books
   CHANGE COLUMN title book_title VARCHAR(70); 
   
   
   -- changing datatype
  ALTER TABLE Books
  MODIFY COLUMN price float;
  
  -- adding new values in container
  
  ALTER TABLE Books
  ADD COLUMN author_name VARCHAR(30) NOT NULL DEFAULT 'Unknown';
  
  -- updating existing data
  
SET SQL_SAFE_UPDATES = 0;

UPDATE Books 
SET price = price * 0.9
WHERE published_date < '2020-01-01';

SET SQL_SAFE_UPDATES = 1;

-- DELETE SPECIFIC RECORD

DELETE FROM Books
WHERE in_stock = 0;
SET SQL_SAFE_UPDATES = 0;

-- AUTO INCREMENT values

ALTER TABLE Books
AUTO_INCREMENT = 101;

INSERT INTO Books (book_title, isbn, price, published_date, in_stock, author_name)
VALUES ('SOCIAL', '966763', 1000, '2005-08-28',21, 'raju');

  DESC Books;
  
  -- SELECT WITH PATTERN MATCHING
  
  SELECT book_title, price, published_date
FROM Books
WHERE book_title LIKE '%History%'
AND price > 300
ORDER BY price DESC;

-- 2ND TABLE 

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    join_date DATE NOT NULL DEFAULT (CURRENT_DATE)
);
 
DESC Members;
INSERT INTO Members (member_name, join_date)
VALUES
('Sameera', '2006-08-21'),
('Nani', '2004-06-22'),
('Suma', '2002-08-16'),
('Manju', '2016-06-11'),
('Rushi', '2017-11-14');


SELECT member_name, join_date
FROM Members
WHERE YEAR(join_date) = 2024
ORDER BY member_name ASC;
  
SELECT * FROM Members;


