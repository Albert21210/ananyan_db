-- 1а. Верхний регистр
SELECT id, UPPER(name) FROM clients;

-- 1б. Нижний регистр
SELECT id, LOWER(name) FROM clients;

-- 2. ФИО и скрытый номер телефона
SELECT
    CONCAT(lastname, ' ', name) AS full_name,
    CONCAT(LEFT(phone, 3), REPEAT('*', LENGTH(phone)-4), RIGHT(phone, 1)) AS phone_number
FROM clients;

-- 3. Фамилии с tt, ss, ll
SELECT CONCAT(LEFT(name, 1), '. ', lastname) AS full_name FROM clients
WHERE LOWER(lastname) LIKE '%tt%'
   OR LOWER(lastname) LIKE '%ss%'
   OR LOWER(lastname) LIKE '%ll%';

-- 4а. Номера начинаются на 586
SELECT * FROM clients WHERE phone LIKE '586%';

-- 4б. Номера содержат 657
SELECT * FROM clients WHERE phone LIKE '%657%';

-- 4в. Номера заканчиваются на 707
SELECT * FROM clients WHERE phone LIKE '%707';

-- 4. Другие варианты поиска
SELECT * FROM clients WHERE LEFT(phone, 3) = '586';
SELECT * FROM clients WHERE LOCATE('657', phone) > 0;
SELECT * FROM clients WHERE RIGHT(phone, 3) = '707';
