-- 1а. Общее количество клиентов
SELECT COUNT(*) AS total FROM clients;
-- Ответ: 378 клиентов

-- 1б. Количество клиентов, родившихся до 1990 года
SELECT COUNT(*) AS total FROM clients
WHERE YEAR(dbirth) < 1990;
-- Ответ: 332 клиента

-- 1в. Количество клиентов по именам
SELECT name, COUNT(*) AS total FROM clients
WHERE name = 'Thomas' OR name = 'Barbara' OR name = 'Willie'
GROUP BY name;
-- Ответ: Thomas - 5, Barbara - 2, Willie - 1

-- 2а. Количество клиентов по годам рождения
SELECT YEAR(dbirth) AS birth_year, COUNT(*) AS total
FROM clients GROUP BY YEAR(dbirth);
-- Ответ: получено количество клиентов по каждому году рождения
-- Например: 1937 - 7, 1967 - 12, 1943 - 5, 1996 - 10

-- 2б. Количество клиентов по годам рождения и полу
SELECT YEAR(dbirth) AS birth_year, gender, COUNT(*) AS total
FROM clients GROUP BY YEAR(dbirth), gender;
-- Ответ: получено количество мужчин и женщин по годам рождения
-- 1943 год: 4 мужчины, 1 женщина
-- 1945 год: 2 мужчины, 3 женщины
-- 1936 год: 4 мужчины, 2 женщины

-- 3. Количество клиентов по месяцам рождения
SELECT MONTH(dbirth) AS birth_month, COUNT(*) AS total
FROM clients GROUP BY MONTH(dbirth);
-- Ответ:
-- Январь - 33
-- Февраль - 28
-- Март - 31
-- Апрель - 36
-- Май - 39
-- Июнь - 27
-- Июль - 36
-- Август - 37
-- Сентябрь - 27
-- Октябрь - 27
-- Ноябрь - 31
-- Декабрь - 26

-- 4. Средний, минимальный и максимальный возраст
SELECT AVG(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS avg_age,
       MIN(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS min_age,
       MAX(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS max_age
FROM clients;
-- Ответ:
-- Средний возраст - 60.6455 года
-- Минимальный возраст - 27 лет
-- Максимальный возраст - 96 лет

-- 5. Уникальные имена за 1960-1969 годы
SELECT DISTINCT name FROM clients
WHERE YEAR(dbirth) BETWEEN 1960 AND 1969;
-- Ответ: Barbara, Jeffrey, Kristel, Enid, Terry, Joseph,
-- Jeff, Sten, Arthur, David, Linda, Kurt, Bryan,
-- Douglas, Susan и другие.

-- Уникальные имена за 1970-1979 годы
SELECT DISTINCT name FROM clients
WHERE YEAR(dbirth) BETWEEN 1970 AND 1979;
-- Ответ: Siret, Eddie, Ester, Corinna, Dianne, Robert,
-- Christine, Karen, Peep, Christopher, Clarissa,
-- Patrick, Amy, Marcus, Kaarel и другие

-- Уникальные имена за 1980-1989 годы
SELECT DISTINCT name FROM clients
WHERE YEAR(dbirth) BETWEEN 1980 AND 1989;
-- Запрос выводит уникальные имена клиентов за данный период
-- Фактический результат необходимо добавить после выполнения

-- Уникальные имена за 1990-1999 годы
SELECT DISTINCT name FROM clients
WHERE YEAR(dbirth) BETWEEN 1990 AND 1999;
-- Ответ: Lowell, Christian, Clarice, Jodie, Penny,
-- Stephen, James, Keith, Sherrie, Richard, Edward,
-- Betsy, Morgan, Jose, Anthony и другие

-- 6. Количество мужчин и женщин за 1940-1949 годы
SELECT gender, COUNT(*) AS total FROM clients
WHERE YEAR(dbirth) BETWEEN 1940 AND 1949 GROUP BY gender;
-- Ответ: 26 мужчин, 18 женщин. Всего 44 клиента

-- Количество мужчин и женщин за 1950-1959 годы
SELECT gender, COUNT(*) AS total FROM clients
WHERE YEAR(dbirth) BETWEEN 1950 AND 1959 GROUP BY gender;
-- Ответ: 28 мужчин, 27 женщин. Всего 55 клиентов

-- Количество мужчин и женщин за 1960-1969 годы
SELECT gender, COUNT(*) AS total FROM clients
WHERE YEAR(dbirth) BETWEEN 1960 AND 1969 GROUP BY gender;
-- Ответ: 39 мужчин, 24 женщины. Всего 63 клиента

-- Количество мужчин и женщин за 1970-1979 годы
SELECT gender, COUNT(*) AS total FROM clients
WHERE YEAR(dbirth) BETWEEN 1970 AND 1979 GROUP BY gender;
-- Ответ: 30 мужчин, 34 женщины. Всего 64 клиента