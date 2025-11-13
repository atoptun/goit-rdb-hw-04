CREATE DATABASE `LibraryManagement`;

USE `LibraryManagement`;

# Create tables

CREATE TABLE `authors` (
  `author_id` INT NOT NULL AUTO_INCREMENT,
  `author_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`author_id`)
);

CREATE TABLE `genres` (
  `genre_id` INT NOT NULL AUTO_INCREMENT,
  `genre_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`genre_id`)
);

CREATE TABLE `books` (
  `book_id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(100) NOT NULL,
  `publication_year` VARCHAR(45) NULL,
  `author_id` INT NOT NULL,
  `genre_id` INT NOT NULL,
  PRIMARY KEY (`book_id`),
  INDEX `author_id_idx` (`author_id` ASC) VISIBLE,
  INDEX `genre_id_idx` (`genre_id` ASC) VISIBLE,
  CONSTRAINT `fk_author_id`
    FOREIGN KEY (`author_id`)
    REFERENCES `authors` (`author_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_genre_id`
    FOREIGN KEY (`genre_id`)
    REFERENCES `genres` (`genre_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
);

CREATE TABLE `users` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`user_id`)
);

CREATE TABLE `borrowed_books` (
  `borrow_id` INT NOT NULL AUTO_INCREMENT,
  `book_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `borrow_date` DATE NOT NULL,
  `return_date` DATE NULL,
  PRIMARY KEY (`borrow_id`),
  INDEX `fk_book_id_idx` (`book_id` ASC) VISIBLE,
  INDEX `fk_user_id_idx` (`user_id` ASC) VISIBLE,
  CONSTRAINT `fk_book_id`
    FOREIGN KEY (`book_id`)
    REFERENCES `books` (`book_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_user_id`
    FOREIGN KEY (`user_id`)
    REFERENCES `users` (`user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
);

# Insert test data

INSERT INTO `authors` (`author_name`)
VALUES ('Author 1'), ('Author 2'), ('Author 3');

INSERT INTO `genres` (`genre_name`)
VALUES ('Genre 1'), ('Genre 2'), ('Genre 3');

INSERT INTO `books` (`title`, `publication_year`, `author_id`, `genre_id`)
VALUES 
	('Book 1', 2001, 1, 1), 
    ('Book 2', 1900, 2, 1), 
    ('Book 3', 2020, 3, 3)
;

INSERT INTO `users` (`username`, `email`)
VALUES 
	('user1', 'email1@gmail.com'), 
	('user2', 'email2@gmail.com'), 
	('user3', 'email3@gmail.com')
;

INSERT INTO `borrowed_books` (`book_id`, `user_id`, `borrow_date`, `return_date`)
VALUES 
	(1, 1, '2025-11-01', NULL), 
	(2, 2, '2025-11-10', NULL), 
	(3, 1, '2025-10-13', '2025-11-10'), 
	(3, 2, '2025-11-13', NULL)
;


