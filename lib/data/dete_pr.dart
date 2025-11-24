final Map<String, String> sqlTasksMap = {
  "ЗАДАЧА 1.1. Вывести всех пользователей, когда-либо заказывающих книги(не использовать JOIN).":
      "SELECT * FROM users WHERE user_ID IN (SELECT DISTINCT o_user_ID FROM orders);",
  "ЗАДАЧА 1.2. Вывести всех пользователей, никогда не заказывающих книги в библиотеке (не использовать JOIN).":
      "SELECT * FROM users WHERE user_ID NOT IN (SELECT DISTINCT o_user_ID FROM orders);",
  "ЗАДАЧА 2.1. Вывести все книги в порядке возрастания года их издания.":
      "SELECT * FROM books ORDER BY b_year ASC;",
  "ЗАДАЧА 2.2. Вывести все книги, на которые нет заказов (right join, is null).":
      "SELECT * FROM orders RIGHT JO    4N books ON book_ID = o_book_ID WHERE order_ID IS NULL;",
  "ЗАДАЧА 3.1. Вывести всех пользователей, когда-либо заказывающих книги (использовать JOIN).":
      "SELECT DISTINCT user_ID, u_name, u_patronymic, u_surname FROM users u JOIN orders o ON user_ID = o_user_ID;",
  "ЗАДАЧА 3.2. Вывести все книги, количество которых выше среднего":
      "SELECT book_ID, b_name, b_author, b_year, b_price, b_count, b_cat_ID FROM books b WHERE b_count > (SELECT AVG(b_count) FROM books);",
  "ЗАДАЧА 4.1. Показать все каталоги с их книгами (допускается дублирование записей о книгах).":
      "SELECT catalogs.cat_ID, catalogs.cat_name, books.book_ID, books.b_name, books.b_author FROM catalogs LEFT JOIN books ON catalogs.cat_ID = books.b_cat_ID;",
  "ЗАДАЧА 4.2. Вывести все книги, в которых фамилия автора начинается на \"В\", использовать конструкцию IN.":
      "SELECT * FROM books WHERE b_author LIKE 'B%';",
  "ЗАДАЧА 5.1. Вывести сколько всего экземпляров книг зарегистрированы в БД.":
      "SELECT COUNT(*) AS total_books FROM books;",
  "ЗАДАЧА 5.2. Вывести всех пользователей в статусе \"active\" и оформивших заказ 01.10.2019":
      "SELECT * FROM users JOIN orders ON user_ID = o_user_ID WHERE u_status = 'active' AND o_time > '2007-10-01';",
  "ЗАДАЧА 6.1. Вывести все данные о книгах под авторством \"Oppel E.\", \"Tannenbaum E.\" использовать конструкцию IN.":
      "SELECT * FROM books WHERE b_author IN ('Oppel E.', 'Tannenbaum E.');",
  "ЗАДАЧА 6.2. Вывести все заказы, оформленные в марте 2017 года (вместо o_user o_book выводить наименования).":
      "SELECT order_ID, u_name, u_patronymic, u_surname, b_name, o_time, o_number FROM orders JOIN users ON o_user_ID = user_ID JOIN books ON o_book_ID = book_ID WHERE MONTH(o_time) = 3 AND YEAR(o_time) = 2009;",
  "ЗАДАЧА 7.1. Вывести все книги, стоимостью больше 100 р и изданные в 2017 году.":
      "SELECT * FROM books WHERE b_price > 100 AND b_year = 2009;",
  "ЗАДАЧА 7.2. Вывести количество заказов по каталогам книг.":
      "SELECT cat_name, COUNT(order_ID) AS order_count FROM catalogs JOIN books ON cat_ID = b_cat_ID JOIN orders ON book_ID = o_book_ID GROUP BY cat_ID;",
  "ЗАДАЧА 8.1 Вывести все заказы пользователя «Ivanov»":
      "SELECT o.order_ID, b.b_name, o.o_time, o.o_number FROM orders o JOIN users u ON o.o_user_ID = u.user_ID JOIN books b ON o.o_book_ID = b.book_ID WHERE u.u_surname = 'Ivanov';",
  "ЗАДАЧА 8.2 Вывести количество заказов по каталогам книг":
      "SELECT cat_name, COUNT(order_ID) AS order_count FROM catalogs JOIN books ON cat_ID = b_cat_ID JOIN orders ON book_ID = o_book_ID GROUP BY cat_ID;",
  "ЗАДАЧА 9.1. Вывести все заказы пользователей, находящихся в статусе \"gold\".":
      "SELECT order_ID, u_name, u_patronymic, u_surname, o_time, o_number FROM orders JOIN users ON o_user_ID = user_ID WHERE u_status = 'gold';",
  "ЗАДАЧА 9.2. Вывести количество заказов, оформленных каждым пользователем.":
      "SELECT u_name, u_patronymic, u_surname, COUNT(order_ID) AS order_count FROM users LEFT JOIN orders ON user_ID = o_user_ID GROUP BY user_ID ORDER BY order_count DESC;",
  "ЗАДАЧА 10.1 Вывести все заказы для номера заказа (o_number) =1 и оформленные в 2018 году (вывод наименований вместо кодов)":
      "SELECT u_name, u_surname, b_name, o_number, o_time FROM orders JOIN users ON o_user_ID = user_ID JOIN books ON o_book_ID = book_ID WHERE o_number = 1 AND YEAR(o_time) = 2009;",
  "ЗАДАЧА 10.2 Вывести общую стоимость заказанных книг в 2017 году":
      "SELECT SUM(b_price * o_number) AS total_cost FROM orders JOIN books ON o_book_ID = book_ID WHERE YEAR(o_time) = 2009;",
  "ЗАДАЧА 11.1.Вывести таблицу «orders», подставляя вместо полей о user ID и о book_ID поля и пате (имя пользователя) и в пате(название книги) соответственно.":
      "SELECT order_ID, u_name AS user_name, b_name AS book_name, o_time, o_number FROM orders JOIN users ON o_user_ID = user_ID JOIN books ON o_book_ID = book_ID;",
  "ЗАДАЧА 11.2.Вывести пользователя, оформившего максимальное количество заказов":
      "SELECT user_ID, u_name, u_patronymic, u_surname, COUNT(order_ID) AS order_count FROM users LEFT JOIN orders o ON user_ID = o_user_ID GROUP BY user_ID ORDER BY order_count DESC LIMIT 1;",
  "ЗАДАЧА 12.1.Вывести максимальную и минимальную цену книг.":
      "SELECT MAX(b_price) AS max_price, MIN(b_price) AS min_price FROM books;",
  "ЗАДАЧА 12.2 Вывести пользователей, которые заказали хотя бы одну книгу каталога «Programming»":
      "SELECT DISTINCT user_ID, u_name, u_patronymic, u_surname FROM users JOIN orders ON user_ID = o_user_ID JOIN books ON o_book_ID = book_ID JOIN catalogs c ON b_cat_ID = c.cat_ID WHERE c.cat_name = 'Programming';",
  "ЗАДАЧА 13.1 Определить какому каталогу принадлежит товарная позиция из заказа, сделанного 2009-03-10 18:00:00":
      "SELECT cat_name FROM catalogs JOIN books ON cat_ID = b_cat_ID JOIN orders o ON book_ID = o_book_ID WHERE o_time = '2009-01-04 10:39:38';",
  "ЗАДАЧА 13.2 Вывести самого «лучшего» клиента (заказавшего максимальное количество книг)":
      "SELECT user_ID, u_name, u_patronymic, u_surname FROM users JOIN ( SELECT o_user_ID, SUM(o_number) AS total_books_ordered FROM orders GROUP BY o_user_ID ORDER BY total_books_ordered DESC LIMIT 1 ) AS best_customer ON user_ID = best_customer.o_user_ID;",
  "ЗАДАЧА14.1.Вывести названия и цены книг для каталога «Programming».":
      "SELECT b_name, b_price FROM books JOIN catalogs c ON b_cat_ID = c.cat_ID WHERE c.cat_name = 'Programming';",
  "ЗАДАЧА14.2. Вывести пользователей,сделавших менее двух заказов.":
      "SELECT u_name, u_patronymic, u_surname FROM users LEFT JOIN ( SELECT o_user_ID, COUNT(DISTINCT order_ID) AS order_count FROM orders GROUP BY o_user_ID ) AS user_orders ON user_ID = user_orders.o_user_ID WHERE IFNULL(user_orders.order_count, 0) < 2;",
  "ЗАДАЧА 15.1.Найти лучшего пользователя, заказавшего книги на наибольшую сумму":
      "SELECT u_name, u_patronymic, u_surname, SUM(b_price) AS total_amount FROM users JOIN orders ON user_ID = o_user_ID JOIN books ON o_book_ID = book_ID GROUP BY user_ID ORDER BY total_amount DESC LIMIT 1;",
  "ЗАДАЧА 15.2.Вывести все книги. на которые нет заказов с именем автором на «М» и цена которых меньше средней. Использовать конструкции right join, in, avg":
      "SELECT b_name FROM books RIGHT JOIN orders ON book_ID != o_book_ID WHERE b_author LIKE 'M%' AND b_price < (SELECT AVG(b_price)from books) OR o_book_ID IS NULL;",
  "ЗАДАЧА 16.1.Вывести каталоги, представленные более чем пятью книгами":
      "SELECT cat_name, COUNT(book_ID) AS book_count FROM catalogs JOIN books ON cat_ID = b_cat_ID GROUP BY cat_ID HAVING book_count > 5;",
  "ЗАДАЧА 16.2.Определить «лучший каталог» по итогам 2017 года (каталог, книги которого наиболее часто заказывали)":
      "SELECT cat_name, COUNT(order_ID) AS order_count FROM catalogs JOIN books ON cat_ID = b_cat_ID JOIN orders ON book_ID = o_book_ID WHERE YEAR(o_time) = 2009 GROUP BY cat_ID ORDER BY order_count DESC LIMIT 1;",
  "ЗАДАЧА 17.1.Найти троих лучших пользователей 2018 года (заказавших книги на наибольшую сумму)":
      "SELECT u_name, u_patronymic, u_surname, SUM(b_price * o_number) AS total_spent FROM users JOIN orders ON user_ID = o_user_ID JOIN books b ON o_book_ID = book_ID WHERE YEAR(o_time) = 2009 GROUP BY user_ID ORDER BY total_spent DESC LIMIT 3;",
  "ЗАДАЧА 17.2.Вывести пользователей. которые не заказали ни одной книги каталога «Multimedia»":
      "SELECT users.* FROM users WHERE user_ID NOT IN ( SELECT DISTINCT o_user_ID FROM orders JOIN books ON o_book_ID = book_ID WHERE b_cat_ID = (SELECT cat_ID FROM catalogs WHERE cat_name = 'Multimedia') );",
  "ЗАДАЧА 18.1.Вывести пользователей, которые заказали в 2017 году больше 3 книг":
      "SELECT u_name, u_patronymic, u_surname, SUM(b_price * o_number) AS total_spent FROM users JOIN orders ON user_ID = o_user_ID JOIN books ON o_book_ID = book_ID WHERE YEAR(o_time) = 2009 GROUP BY user_ID ORDER BY total_spent DESC LIMIT 3;",
  "ЗАДАЧА 18.2.Вывести все книги, цена которых превышает среднюю цену каждого из каталогов":
      "SELECT users.* FROM users WHERE user_ID NOT IN ( SELECT DISTINCT o_user_ID FROM orders JOIN books ON o_book_ID = book_ID WHERE b_cat_ID = (SELECT cat_ID FROM catalogs WHERE cat_name = 'Multimedia') );",
  "ЗАДАЧА 19.1.Вывести название каталога, содержащего самую дорогую товарную позицию (книгу)":
      "SELECT cat_name, MAX(b_price) AS max_price FROM catalogs JOIN books ON cat_ID = b_cat_ID WHERE b_price = (SELECT MAX(b_price) FROM books) GROUP BY cat_ID;",
  "ЗАДАЧА 19.2.Вывести самую «популярную» книгу":
      "SELECT b_name, COUNT(o_book_ID) AS order_count FROM books JOIN orders ON book_ID = o_book_ID GROUP BY book_ID ORDER BY order_count DESC LIMIT 1;",
  "ЗАДАЧА 20.1.Вывести дату (ы), в которую было сделано максимальное количество заказов.":
      "SELECT DATE(o_time) AS order_date, COUNT(order_ID) AS order_count FROM orders GROUP BY order_date ORDER BY order_count DESC LIMIT 1;",
  "ЗАДАЧА 20.2.Вывести пользователей, которые заказали больше книг, чем покупатель «Ivanov»":
      "SELECT user_ID, u_name, u_patronymic, u_surname, COUNT(order_ID) as books_ordered FROM users JOIN orders ON user_ID = o_user_ID GROUP BY user_ID, u_name, u_patronymic, u_surname HAVING books_ordered > (SELECT COUNT(order_ID) FROM users JOIN orders ON user_ID = o_user_ID WHERE u_surname = 'Ivanov') ORDER BY books_ordered DESC;",
  "ЗАДАЧА 21.1.Вывести пользователей, которые заказали в 2018 году книг на сумму более 500 р.":
      "SELECT DISTINCT users.* FROM users JOIN orders ON user_ID = o_user_ID JOIN books ON o_book_ID = book_ID WHERE YEAR(o_time) = 2009 GROUP BY user_ID HAVING SUM(b_price) > 500;",
  "ЗАДАЧА 21.2.Вывести пользователей. которые сделали в 2019 году больше 2 заказов.":
      "SELECT users.*, COUNT(order_ID) AS order_count FROM users JOIN orders ON user_ID = o_user_ID WHERE YEAR(o_time) = 2009 GROUP BY user_ID HAVING order_count > 1;",
  "ЗАДАЧА 22.1.B таблица books для десяти самых дешевых товарных позиций уменьшить количество книг на складе на единицу, а цену - на 5 %.":
      "UPDATE books SET quantity = quantity - 1, price = price * 0.95 ORDER BY price LIMIT 10;",
  "ЗАДАЧА 22.2.Вывести для указанного человека (o_user_ ID) количество заказанных им книг.":
      "SELECT u_name, u_patronymic, u_surname, COUNT(o_book_ID) AS total_books_ordered FROM users JOIN orders ON user_ID = o_user_ID WHERE o_user_ID = '3' GROUP BY user_ID;",
  "ЗАДАЧА 23.1.Установите переменной «с» значение даты «2019-12-01». Выведите разницу количества дней между текущей датой и переменной «с». Решите используя для установки значения оператор SELECT.":
      "SET @c := '2019-12-01'; SELECT DATEDIFF(NOW(), @c) AS days_difference;",
  "ЗАДАЧА 23.2.Выведите книги с самым ранним и с самым поздним годом издания.":
      "SELECT * FROM books WHERE b_year = (SELECT MIN(b_year) FROM books); SELECT * FROM books WHERE b_year = (SELECT MAX(b_year) FROM books);",
  "ЗАДАЧА 24.1.Установите переменной «с» значение даты «2020-10-01». Выведите разницу количества дней между текущей датой и переменной «с». Решите используя для установки значения оператор SET.":
      "SET @c := '2020-10-01'; SELECT DATEDIFF(NOW(), @c) AS days_difference;",
  "ЗАДАЧА 24.2.Вывести максимальную и минимальную цены товарных позиции (книг), присваивая им соответственно псевдонимы maximum и minimum.":
      "SELECT MAX(b_price) AS maximum, MIN(b_price) AS minimum FROM books;",
  "ЗАДАЧА 25.1.Вывести количество записей, соответствующих каждому из уникальных значений в таблице пользователей (o_user_ID).":
      "SELECT o_user_ID, COUNT(*) AS record_count FROM orders GROUP BY o_user_ID;",
  "ЗАДАЧА 25.2.Выведите каталог, к которому принадлежит товарная позиция из заказа, сделанного 10 февраля 2009 г. в 09:40:20.":
      "SELECT cat_name FROM catalogs JOIN books ON cat_ID = b_cat_ID JOIN orders ON book_ID = o_book_ID WHERE o_time = '2009-03-10 18:20:00';",
  "ЗАДАЧА 26.1.Выведите все заказы книги с любым заданным номером книги (o_book _ID)":
      "SELECT orders.*, b_name, b_author FROM orders JOIN books ON o_book_ID = book_ID WHERE o_book_ID = '8';",
  "ЗАДАЧА 26.2.Вывести дату(ы), в которую было сделано минимальное количество заказов.":
      "SELECT DATE(o_time) AS order_date, COUNT(order_ID) AS order_count FROM orders GROUP BY order_date HAVING order_count = (SELECT MIN(order_count) FROM (SELECT DATE(o_time) AS order_date, COUNT(order_ID) AS order_count FROM orders GROUP BY order_date) AS order_counts);",
  "ЗАДАЧА 27.1 Вывести самую «не популярную» книгу (количество заказов книги минимально).":
      "SELECT b_name, COUNT(order_ID) AS order_count FROM books LEFT JOIN orders ON book_ID = o_book_ID GROUP BY book_ID ORDER BY order_count ASC LIMIT 1;",
  "ЗАДАЧА 27.2 Вывести самого «худшего» клиента (заказавшего минимальное количество книг).":
      "SELECT u_name, COUNT(order_ID) AS order_count FROM users LEFT JOIN orders o ON user_ID = o_user_ID GROUP BY user_ID ORDER BY order_count ASC LIMIT 1;",
  "ЗАДАЧА 28.1.Вывести число товарных позиции (книг) в каждом каталоге":
      "SELECT cat_name, COUNT(book_ID) AS book_count FROM catalogs LEFT JOIN books ON cat_ID = b_cat_ID GROUP BY cat_ID, cat_name;",
  "ЗАДАЧА 28.2.Вывести названия и цены всех товарных позиций для каталога с названием «Базы данных».":
      "SELECT b_name, b_price FROM books JOIN catalogs ON b_cat_ID = cat_ID WHERE cat_name = 'Databases';",
  "ЗАДАЧА 29.1 Определите название каталога, содержащего самую дешевую товарную позицию":
      "SELECT cat_name FROM catalogs JOIN books ON cat_ID = b_cat_ID ORDER BY b_price ASC LIMIT 1;",
  "ЗАДАЧА 29.2 Вывести список покупателей и число осуществленных ими покупок, причем покупателей необходимо отсортировать по убыванию числа заказов":
      "SELECT u_name, u_patronymic, u_surname, COUNT(order_ID) AS order_count FROM users LEFT JOIN orders ON user_ID = o_user_ID GROUP BY user_ID ORDER BY order_count DESC;",
  "ЗАДАЧА 30.1.Выведите имена и фамилии покупателей, совершивших хотя бы одну покупку":
      "SELECT DISTINCT u_name, u_surname FROM users JOIN orders ON user_ID = o_user_ID;",
  "ЗАДАЧА 30.2.Выведите все товарные позиции, цена которых превышает среднюю цену книг в каждом из каталогов":
      "SELECT b_name, b_price, cat_name FROM books JOIN catalogs ON b_cat_ID = cat_ID WHERE b_price > ( SELECT AVG(b_price) FROM books WHERE b_cat_ID = b_cat_ID ) ORDER BY cat_ID, b_price DESC;",
};
