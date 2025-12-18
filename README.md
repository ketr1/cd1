# Проект "Продажи" — PostgreSQL
## Структура базы данных
- **klienty** — данные о клиентах  
- **proizvoditeli** — производители обуви  
- **tovary** — модели, категории, цвета, цены  
- **prodavcy** — сотрудники и должности  
- **sklady** — склады и адреса  
- **zakazy** — таблица заказов, связывает все сущности  

## Реализовано
- Полная нормализация данных (3НФ)  
- Внешние ключи между таблицами  
- Импорт данных из CSV  
- Итоговый отчёт по всем заказам  

## ER-диаграмма
Файл: `docs/ER_diagram.pdf`

## Импорт данных
Файлы находятся в папке `import_data/`.

## Итоговый отчёт (запрос)
```sql
SELECT
    z.id_zakaza AS "Номер заказа",
    z.data_zakaza AS "Дата заказа",
    k.fio AS "Клиент",
    t.nazvanie_modeli AS "Товар",
    p.fio AS "Продавец",
    s.nazvanie AS "Склад",
    z.kolichestvo AS "Кол-во",
    z.summa AS "Сумма"
FROM zakazy z
LEFT JOIN klienty k ON z.id_klienta = k.id_klienta
LEFT JOIN tovary t ON z.id_tovara = t.id_tovara
LEFT JOIN prodavcy p ON z.id_prodavca = p.id_prodavca
LEFT JOIN sklady s ON z.id_sklada = s.id_sklada
ORDER BY z.data_zakaza;
