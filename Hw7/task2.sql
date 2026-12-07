-- 1. Просмотр таблицы после импорта
SELECT * FROM stats;

-- 2а. Сумма хитов и загрузок по дням
SELECT date, SUM(hits), SUM(loads)
FROM stats GROUP BY date;

-- 2б. Сумма хитов и загрузок по странам
SELECT country, SUM(hits), SUM(loads)
FROM stats GROUP BY country;

-- 2в. Сумма хитов и загрузок по дням и странам
SELECT date, country, SUM(hits), SUM(loads)
FROM stats GROUP BY date, country;

-- 3а. Среднее количество хитов по дням
SELECT date, AVG(hits) FROM stats GROUP BY date;

-- 3б. Среднее количество хитов по странам
SELECT country, AVG(hits) FROM stats GROUP BY country;

-- 4а. Среднее количество загрузок по дням
SELECT date, AVG(loads) FROM stats GROUP BY date;

-- 4б. Среднее количество загрузок по странам
SELECT country, AVG(loads) FROM stats GROUP BY country;

-- 5а. Максимум и минимум загрузок по дням
SELECT date, MAX(loads), MIN(loads)
FROM stats GROUP BY date;

-- 5б. Максимум и минимум загрузок по странам
SELECT country, MAX(loads), MIN(loads)
FROM stats GROUP BY country;

-- 6. Конверсия по дням
SELECT date, SUM(hits)/SUM(loads) AS conversion
FROM stats GROUP BY date;

-- 7. День с максимальной конверсией
SELECT date, SUM(hits)/SUM(loads) AS conversion
FROM stats GROUP BY date
ORDER BY conversion DESC LIMIT 1;

-- 8. Топ-5 стран по конверсии
SELECT country, SUM(hits)/SUM(loads) AS conversion
FROM stats GROUP BY country
ORDER BY conversion DESC LIMIT 5;