DROP TABLE IF EXISTS Author1;

CREATE TABLE Author1 (
    AuthorID INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Name VARCHAR(100),
    LastName VARCHAR(100)
);
ALTER TABLE Author1
CHANGE COLUMN LastName Surname VARCHAR(100) NOT NULL;

-- Create Book table with a foreign key to Author
CREATE TABLE Book (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    AuthorID INT NOT NULL,
    PublishedDate DATE NOT NULL,
    FOREIGN KEY (AuthorID) REFERENCES Author1(AuthorID)
);

-- Insert authors (Q.3.3)
INSERT INTO Author1 (AuthorID, Name, Surname)
VALUES (1, 'Bob', 'Smith'),
       (2, 'Sarah', 'McLaglenna');

-- Update Sarah’s surname (Q.3.4)
UPDATE Author1
SET Surname = 'McLaglen'
WHERE AuthorID = 2;

-- Insert a book with published date
INSERT INTO Book (Title, AuthorID, PublishedDate)
VALUES ('Research Paper', 1, '2020-01-06');

-- View all authors
SELECT * FROM Author1;

-- View all books
SELECT * FROM Book;






