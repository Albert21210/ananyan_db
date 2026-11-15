-- 1. Год рождения
SELECT id, YEAR(dbirth) AS birth_year FROM clients;

-- 2а. Возраст на сегодня
SELECT id, TIMESTAMPDIFF(YEAR, dbirth, CURDATE()) AS age FROM clients;

-- 2б. Возраст к концу года
SELECT id, TIMESTAMPDIFF(YEAR, dbirth, CONCAT(YEAR(CURDATE()), '-12-31')) AS age 
FROM clients;

-- 3а. Возраст на 8 декабря 1992
SELECT id, TIMESTAMPDIFF(YEAR, dbirth, '1992-12-08') AS age FROM clients 
WHERE dbirth <= '1992-12-08';

-- 3б. Возраст на 15 июля 2024
SELECT id, TIMESTAMPDIFF(YEAR, dbirth, '2024-07-15') AS age FROM clients 
WHERE dbirth <= '2024-07-15';

-- 4а. День рождения в ближайшие 7 дней
SELECT * FROM clients
WHERE DATE_FORMAT(dbirth, '%m%d') >= DATE_FORMAT(CURDATE(), '%m%d')
AND DATE_FORMAT(dbirth, '%m%d') <= DATE_FORMAT(CURDATE() + INTERVAL 7 DAY, '%m%d');

-- 4б. День рождения в ближайшие 14 дней
SELECT * FROM clients
WHERE DATE_FORMAT(dbirth, '%m%d') >= DATE_FORMAT(CURDATE(), '%m%d')
AND DATE_FORMAT(dbirth, '%m%d') <= DATE_FORMAT(CURDATE() + INTERVAL 14 DAY, '%m%d');

-- 4в. День рождения до конца месяца
SELECT * FROM clients
WHERE MONTH(dbirth) = MONTH(CURDATE())
AND DAY(dbirth) >= DAY(CURDATE());