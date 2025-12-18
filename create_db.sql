
CREATE TABLE klienty (
    id_klienta SERIAL PRIMARY KEY,
    fio VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    telefon VARCHAR(20)
);

CREATE TABLE proizvoditeli (
    id_proizv SERIAL PRIMARY KEY,
    nazvanie VARCHAR(100) NOT NULL
);

CREATE TABLE tovary (
    id_tovara SERIAL PRIMARY KEY,
    nazvanie_modeli VARCHAR(255) NOT NULL,
    kategoriya VARCHAR(100),
    id_proizv INT REFERENCES proizvoditeli(id_proizv),
    razmer INT,
    cvet VARCHAR(50),
    tsena NUMERIC(10,2)
);

CREATE TABLE prodavcy (
    id_prodavca SERIAL PRIMARY KEY,
    fio VARCHAR(255),
    dolzhnost VARCHAR(100)
);

CREATE TABLE sklady (
    id_sklada SERIAL PRIMARY KEY,
    nazvanie VARCHAR(100),
    adres VARCHAR(255)
);

CREATE TABLE zakazy (
    id SERIAL PRIMARY KEY,
    id_zakaza INT,
    data_zakaza DATE,
    id_klienta INT REFERENCES klienty(id_klienta),
    id_tovara INT REFERENCES tovary(id_tovara),
    id_prodavca INT REFERENCES prodavcy(id_prodavca),
    id_sklada INT REFERENCES sklady(id_sklada),
    kolichestvo INT,
    summa NUMERIC(10,2),
    fio_klienta_tmp VARCHAR(255),
    nazvanie_modeli_tmp VARCHAR(255),
    fio_prodavca_tmp VARCHAR(255),
    sklad_tmp VARCHAR(100)
);


\copy klienty(fio, email, telefon)
FROM 'C:\Users\kettr\.vscode\cd1\import_data\klienty.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';

\copy proizvoditeli(nazvanie)
FROM 'C:\Users\kettr\.vscode\cd1\import_data\proizvoditeli.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';

\copy tovary(nazvanie_modeli, kategoriya, id_proizv, razmer, cvet, tsena)
FROM 'C:\Users\kettr\.vscode\cd1\import_data\tovary.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';

\copy prodavcy(fio, dolzhnost)
FROM 'C:\Users\kettr\.vscode\cd1\import_data\prodavcy.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';

\copy sklady(nazvanie, adres)
FROM 'C:\Users\kettr\.vscode\cd1\import_data\sklady.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';

\copy zakazy(id_zakaza, data_zakaza, kolichestvo, summa)
FROM 'C:\Users\kettr\.vscode\cd1\import_data\zakazy.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';

\copy zakazy(id_zakaza, fio_klienta_tmp, nazvanie_modeli_tmp, fio_prodavca_tmp, sklad_tmp)
FROM 'C:\Users\Public\Downloads\zakazy_dopoln.csv'
DELIMITER ',' CSV HEADER ENCODING 'UTF8';


UPDATE zakazy z
SET id_klienta = k.id_klienta
FROM klienty k
WHERE LOWER(TRIM(z.fio_klienta_tmp)) = LOWER(TRIM(k.fio));

UPDATE zakazy z
SET id_tovara = t.id_tovara
FROM tovary t
WHERE LOWER(REPLACE(REPLACE(TRIM(z.nazvanie_modeli_tmp), '«', ''), '»', '')) = LOWER(TRIM(t.nazvanie_modeli));

UPDATE zakazy z
SET id_prodavca = p.id_prodavca
FROM prodavcy p
WHERE LOWER(TRIM(z.fio_prodavca_tmp)) = LOWER(TRIM(p.fio));

UPDATE zakazy z
SET id_sklada = s.id_sklada
FROM sklady s
WHERE LOWER(TRIM(z.sklad_tmp)) = LOWER(TRIM(s.nazvanie));


SELECT
    z.id_zakaza AS "Номер заказа",
    z.data_zakaza AS "Дата заказа",
    k.fio AS "Клиент",
    t.nazvanie_modeli AS "Товар",
    t.kategoriya AS "Категория",
    t.cvet AS "Цвет",
    p.fio AS "Продавец",
    s.nazvanie AS "Склад",
    z.kolichestvo AS "Кол-во",
    z.summa AS "Сумма"
FROM zakazy z
LEFT JOIN klienty k ON z.id_klienta = k.id_klienta
LEFT JOIN tovary t ON z.id_tovara = t.id_tovara
LEFT JOIN prodavcy p ON z.id_prodavca = p.id_prodavca
LEFT JOIN sklady s ON z.id_sklada = s.id_sklada
ORDER BY z.data_zakaza, z.id_zakaza;
