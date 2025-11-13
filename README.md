# Neoversity. RDB. Homeworks 4

1. Створіть базу даних для керування бібліотекою книг згідно зі структурою, наведеною нижче. Використовуйте DDL-команди для створення необхідних таблиць та їх зв'язків.

    [Full db script](data/db_lib_man.sql)

    Структура БД

    a) Назва схеми — “LibraryManagement”

    ```sql
    CREATE DATABASE `LibraryManagement`;

    USE `LibraryManagement`;
    ```

    b) Таблиця "authors":

    author_id (INT, автоматично зростаючий PRIMARY KEY)
    author_name (VARCHAR)

    ```sql
    CREATE TABLE `authors` (
        `author_id` INT NOT NULL AUTO_INCREMENT,
        `author_name` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`author_id`)
    );
    ```

    c) Таблиця "genres":

    genre_id (INT, автоматично зростаючий PRIMARY KEY)
    genre_name (VARCHAR)

    ```sql
    CREATE TABLE `genres` (
        `genre_id` INT NOT NULL AUTO_INCREMENT,
        `genre_name` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`genre_id`)
    );
    ```

    d) Таблиця "books":

    book_id (INT, автоматично зростаючий PRIMARY KEY)
    title (VARCHAR)
    publication_year (YEAR)
    author_id (INT, FOREIGN KEY зв'язок з "Authors")
    genre_id (INT, FOREIGN KEY зв'язок з "Genres")

    ```sql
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
    ```

    e) Таблиця "users":

    user_id (INT, автоматично зростаючий PRIMARY KEY)
    username (VARCHAR)
    email (VARCHAR)

    ```sql
    CREATE TABLE `users` (
        `user_id` INT NOT NULL AUTO_INCREMENT,
        `username` VARCHAR(100) NOT NULL,
        `email` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`user_id`)
    );
    ```

    f) Таблиця "borrowed_books":

    borrow_id (INT, автоматично зростаючий PRIMARY KEY)
    book_id (INT, FOREIGN KEY зв'язок з "Books")
    user_id (INT, FOREIGN KEY зв'язок з "Users")
    borrow_date (DATE)
    return_date (DATE)

    ```sql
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
    ```

2. Заповніть таблиці простими видуманими тестовими даними. Достатньо одного-двох рядків у кожну таблицю.

    ```sql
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
    ```

3. Перейдіть до бази даних, з якою працювали у темі 3. Напишіть запит за допомогою операторів FROM та INNER JOIN, що об’єднує всі таблиці даних, які ми завантажили з файлів: order_details, orders, customers, products, categories, employees, shippers, suppliers. Для цього ви маєте знайти спільні ключі.
Перевірте правильність виконання запиту.

    ```sql
    SELECT 
        od.id AS order_detail_id,
        o.id AS order_id,
        c.name AS customer_name,
        e.first_name AS employee_first_name,
        e.last_name AS employee_last_name,
        p.name AS product_name,
        cat.name AS category_name,
        s.name AS shipper_name,
        sup.name AS supplier_name,
        od.quantity,
        p.price,
        o.date
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id;    
    ```

    ![Result 3](data/p3.png)

4. Виконайте запити, перелічені нижче.

* Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).

    ```sql
    SELECT COUNT(*) AS total_count
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id;
    ```

    ![Result 4.1](data/p4_1.png)

* Змініть декілька операторів INNER на LEFT чи RIGHT. Визначте, що відбувається з кількістю рядків. Чому? Напишіть відповідь у текстовому файлі.

    ```sql
    SELECT COUNT(*) AS total_count
    FROM order_details AS od
        LEFT JOIN orders AS o ON od.order_id = o.id
        RIGHT JOIN customers AS c ON o.customer_id = c.id
        LEFT JOIN employees AS e ON o.employee_id = e.employee_id
        LEFT JOIN products AS p ON od.product_id = p.id
        LEFT JOIN categories AS cat ON p.category_id = cat.id
        LEFT JOIN shippers AS s ON o.shipper_id = s.id
        LEFT JOIN suppliers AS sup ON p.supplier_id = sup.id;
    ```

    ![Result 4.2.1](data/p4_2_1.png)

    При зв'яку `RIGHT JOIN customers AS c ON o.customer_id = c.id` кількість трок збільшується, тому що в таблиці `customers` є записи, для якіх відсутні записи в `orders` - це покаже запит:

    ```sql
    SELECT *
    FROM order_details AS od
        LEFT JOIN orders AS o ON od.order_id = o.id
        RIGHT JOIN customers AS c ON o.customer_id = c.id
        LEFT JOIN employees AS e ON o.employee_id = e.employee_id
        LEFT JOIN products AS p ON od.product_id = p.id
        LEFT JOIN categories AS cat ON p.category_id = cat.id
        LEFT JOIN shippers AS s ON o.shipper_id = s.id
        LEFT JOIN suppliers AS sup ON p.supplier_id = sup.id
    WHERE o.customer_id IS NULL;
    ```

    ![Result 4.2.2](data/p4_2_2.png)

* На основі запита з пункта 3 виконайте наступне: оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.

    ```sql
    SELECT 
        od.id AS order_detail_id,
        o.id AS order_id,
        c.name AS customer_name,
        e.first_name AS employee_first_name,
        e.last_name AS employee_last_name,
        p.name AS product_name,
        cat.name AS category_name,
        s.name AS shipper_name,
        sup.name AS supplier_name,
        od.quantity,
        p.price,
        o.date
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    WHERE e.employee_id > 3 AND e.employee_id <= 10;
    ```

    ![Result 4.3](data/p4_3.png)

* Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару (кількість товару знаходиться в order_details.quantity)

    ```sql
    SELECT 
        cat.name AS category_name,
        COUNT(*) AS total_rows,
        AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    GROUP BY category_name;
    ```

    ![Result 4.4](data/p4_4.png)

* Відфільтруйте рядки, де середня кількість товару більша за 21.

    ```sql
    SELECT 
        cat.name AS category_name,
        COUNT(*) AS total_rows,
        AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    GROUP BY category_name
    HAVING avg_quantity > 21;
    ```

    ![Result 4.5](data/p4_5.png)

* Відсортуйте рядки за спаданням кількості рядків.

    ```sql
    SELECT 
        cat.name AS category_name,
        COUNT(*) AS total_rows,
        AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    GROUP BY category_name
    ORDER BY total_rows DESC;
    ```

    ![Result 4.6](data/p4_6.png)

* Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.

    ```sql
    SELECT 
        cat.name AS category_name,
        COUNT(*) AS total_rows,
        AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
        INNER JOIN orders AS o ON od.order_id = o.id
        INNER JOIN customers AS c ON o.customer_id = c.id
        INNER JOIN employees AS e ON o.employee_id = e.employee_id
        INNER JOIN products AS p ON od.product_id = p.id
        INNER JOIN categories AS cat ON p.category_id = cat.id
        INNER JOIN shippers AS s ON o.shipper_id = s.id
        INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    GROUP BY category_name
    ORDER BY total_rows DESC
    LIMIT 4 OFFSET 1;
    ```

    ![Result 4.7](data/p4_7.png)
