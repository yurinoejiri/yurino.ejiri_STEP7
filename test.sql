1.
SELECT
*
FROM
users;

2.
SELECT
*
FROM
users
WHERE
YEAR(created_at) = '2024';

3.
SELECT
*
FROM
users
WHERE
age < 30 AND gender = 'female';

4.
SELECT
product_name,price
FROM
products;

5.
SELECT
users.name,orders.order_date
FROM
orders
JOIN
users ON orders.user_id = users.id;

6.
SELECT
products.product_name,
order_items.quantity,
products.price,
products.price * order_items.quantity AS 金額
FROM
order_items
JOIN
products ON order_items.product_id =  products.id;

7.
SELECT
users.name,COUNT(orders.id) AS 注文件数
FROM
users
LEFT JOIN orders ON users.id = orders.user_id
GROUP BY users.id,users.name;

8.
SELECT
users.name,
SUM(products.price * order_items.quantity) AS 総購入金額
FROM
users
JOIN
orders ON users.id = orders.user_id
JOIN
order_items ON orders.id = order_items.order_id
JOIN
products ON order_items.product_id = products.id
GROUP BY users.id, users.name;

9.
SELECT
users.name,
SUM(sub.小計) AS 総購入金額
FROM 
users
JOIN orders ON users.id = orders.user_id
JOIN (
    SELECT
        order_items.order_id,
        SUM(products.price * order_items.quantity) AS 小計
    FROM order_items
    JOIN products ON order_items.product_id = products.id
    GROUP BY order_items.order_id
) AS sub ON orders.id = sub.order_id
GROUP BY users.id, users.name
ORDER BY 総購入金額 DESC
LIMIT 1;

10.
SELECT 
products.product_name,
SUM(order_items.quantity) AS 合計数量
FROM
products
LEFT JOIN
order_items ON products.id = order_items.product_id
GROUP BY products.id, product_name;

11.
SELECT
users.name
FROM
users
LEFT JOIN
orders ON users.id = orders.user_id
WHERE orders.id IS NULL;

12.
SELECT
order_id
FROM
order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;

13.
SELECT DISTINCT
users.name
FROM
users
JOIN orders ON users.id = orders.user_id
JOIN order_items ON orders.id = order_items.order_id
JOIN products ON order_items.product_id = products.id
WHERE products.product_name = 'テレビ';

14.
SELECT
orders.order_date AS 注文日,
users.name AS ユーザー名,
products.product_name AS 商品名,
order_items.quantity AS 数量,
products.price * order_items.quantity AS 合計金額
FROM
order_items
JOIN orders ON order_items.order_id = orders.id
JOIN users ON orders.user_id = users.id
JOIN products ON order_items.product_id = products.id;

15.
SELECT
products.product_name
FROM 
products
JOIN order_items ON products.id = order_items.product_id
GROUP BY products.id, products.product_name
HAVING SUM(order_items.quantity) = (
    SELECT SUM(order_items.quantity)
    FROM order_items
    GROUP BY order_items.product_id
    ORDER BY SUM(order_items.quantity) DESC
    LIMIT 1
);

16.
SELECT
DATE_FORMAT(order_date, '%Y-%m') AS 年月,
COUNT(*) AS 注文件数
FROM
orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY 年月;

17.
SELECT
products.product_name
FROM
products
LEFT JOIN order_items ON products.id = order_items.product_id
WHERE
order_items.id IS NULL;

18.
CREATE INDEX idx_product_id ON order_items(product_id);

19.
SELECT
users.name,
AVG(order_total.注文金額) AS 平均注文金額
FROM
users
JOIN orders ON users.id = orders.user_id
JOIN (
    SELECT
    order_id,
    SUM(products.price * order_items.quantity) AS 注文金額
    FROM
    order_items
    JOIN products ON order_items.product_id = products.id
    GROUP BY order_id
) AS order_total ON orders.id = order_total.order_id
GROUP BY users.id, users.name;


20.
SELECT
users.name, MAX(orders.order_date) AS 最新注文日
FROM
users
JOIN orders ON users.id = orders.user_id
GROUP BY users.id, users.name;

21.
INSERT INTO users (id,name,age,gender,created_at)
VALUES 
(6,'中村愛',25,'female','2025-06-01');

22.
INSERT INTO products (id,product_name,price)
VALUES
(6,'エアコン',60000);

23.
INSERT INTO orders (id,user_id,order_date)
VALUES
(10,1,'2025-06-10');

24.
INSERT INTO order_items (id,order_id,product_id,quantity)
VALUES
(10,10,6,1);

25.
UPDATE
users
SET
age = 24
WHERE
id = 4;

26.
UPDATE
products
SET
price = price * 1.1;

27.
UPDATE
orders
SET
order_date = '2024-05-01'
WHERE
order_date < '2024-05-01';

28.
SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM
users
WHERE
name = '高橋健一';

SET FOREIGN_KEY_CHECKS = 1;

29.
DELETE FROM
order_items
WHERE
order_id = 5;

30.
DELETE FROM
products
WHERE id NOT IN (
    SELECT DISTINCT product_id
    FROM order_items
);
