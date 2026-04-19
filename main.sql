CREATE TABLE hisob(
    id INT PRIMARY KEY,
    sana DATE,
    daromad DECIMAL(10,2)
);

INSERT INTO hisob (id, sana, daromad) 
VALUES 
(1, '2022-01-01', 100.00),
(2, '2022-01-02', 120.00),
(3, '2022-01-03', 110.00),
(4, '2022-01-04', 130.00),
(5, '2022-01-05', 140.00),
(6, '2022-01-06', 150.00),
(7, '2022-01-07', 160.00),
(8, '2022-01-08', 170.00),
(9, '2022-01-09', 180.00),
(10, '2022-01-10', 190.00);

SELECT sana, daromad, 
AVG(daromad) OVER (ORDER BY sana ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_avg_3,
AVG(daromad) OVER (ORDER BY sana ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS rolling_avg_5,
AVG(daromad) OVER (ORDER BY sana ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling_avg_7
FROM hisob;

CREATE TABLE hisob2(
    id INT PRIMARY KEY,
    sana DATE,
    daromad DECIMAL(10,2)
);

INSERT INTO hisob2 (id, sana, daromad) 
VALUES 
(1, '2022-01-01', 100.00),
(2, '2022-01-02', 120.00),
(3, '2022-01-03', 110.00),
(4, '2022-01-04', 130.00),
(5, '2022-01-05', 140.00),
(6, '2022-01-06', 150.00),
(7, '2022-01-07', 160.00),
(8, '2022-01-08', 170.00),
(9, '2022-01-09', 180.00),
(10, '2022-01-10', 190.00);

SELECT sana, daromad, 
AVG(daromad) OVER (ORDER BY sana ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_avg_3,
AVG(daromad) OVER (ORDER BY sana ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS rolling_avg_5,
AVG(daromad) OVER (ORDER BY sana ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS rolling_avg_7
FROM hisob2;

SELECT hisob.sana, hisob.daromad, hisob2.daromad AS daromad2,
AVG(hisob.daromad) OVER (ORDER BY hisob.sana ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_avg_3,
AVG(hisob2.daromad) OVER (ORDER BY hisob2.sana ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS rolling_avg_5
FROM hisob
INNER JOIN hisob2 ON hisob.id = hisob2.id;

SELECT hisob.sana, hisob.daromad, hisob2.daromad AS daromad2,
AVG(hisob.daromad) OVER (ORDER BY hisob.sana ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_avg_3,
AVG(hisob2.daromad) OVER (ORDER BY hisob2.sana ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS rolling_avg_5
FROM hisob
INNER JOIN hisob2 ON hisob.id = hisob2.id;

SELECT hisob.sana, hisob.daromad, hisob2.daromad AS daromad2,
AVG(hisob.daromad) OVER (ORDER BY hisob.sana ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_avg_3,
AVG(hisob2.daromad) OVER (ORDER BY hisob2.sana ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS rolling_avg_5
FROM hisob
INNER JOIN hisob2 ON hisob.id = hisob2.id;

CREATE TABLE rolling_avg(
    id INT PRIMARY KEY,
    sana DATE,
    daromad DECIMAL(10,2),
    rolling_avg DECIMAL(10,2)
);

INSERT INTO rolling_avg (id, sana, daromad, rolling_avg)
SELECT hisob.id, hisob.sana, hisob.daromad, 
AVG(hisob.daromad) OVER (ORDER BY hisob.sana ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) 
FROM hisob;

SELECT * FROM rolling_avg;