use my_database1;
SELECT * FROM tab1;
INSERT INTO tab1 (id,name) 
VALUES 
(101,'akbar'),
(102,'ayush');
DROP TABLE tab1;

CREATE TABLE tab2 (
id INT UNIQUE,
name VARCHAR(50),
email VARCHAR(60)
);
INSERT INTO tab2 (id,name,email)
VALUES
(01,'akbar','akb@gmail.com'),
(02,'ayush','ayu@gmail.com');
 
ALTER TABLE tab2
MODIFY COLUMN name VARCHAR(60) NOT NULL;
INSERT  INTO tab2 (id,name,email)
VALUES
(03,' ','han@gmail.com');

ALTER TABLE tab2
MODIFY COLUMN id INT PRIMARY KEY;

ALTER TABLE tab2
RENAME COLUMN id TO my_id;

ALTER TABLE tab2
ADD COLUMN loc VARCHAR(50) ;

ALTER TABLE tab2
ADD COLUMN my_lo VARCHAR(60) after name;

ALTER TABLE tab2
DROP COLUMN loc;

CREATE TABLE tab2_backup AS
 SELECT * from tab2;
 
 CREATE TABLE tab_copy
 LIKE tab2;
 
 INSERT INTO tab2_copy
 SELECT * FROM tab2
 WHERE my_id > 2;
 SELECT * FROM tab2

