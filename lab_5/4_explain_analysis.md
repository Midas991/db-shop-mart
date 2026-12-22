# Аналіз оптимізації запиту (EXPLAIN)

База даних: `db_shop_mart` (MySQL/MariaDB у складі XAMPP v3.3.1, клієнт DBeaver 26.3.1).

## Тестовий запит
```sql
SELECT * FROM `Products` WHERE `price` = 4899.00;
```

## 1. План виконання «ДО» створення індексу

| id | select_type | table | type | possible_keys | key | key_len | ref | rows | Extra |
|---:|---|---|---|---|---|---|---|---|---|
| 1 | SIMPLE | Products | ALL | NULL | NULL | NULL | NULL | 12 | Using where |

## 2. Створений індекс
```sql
CREATE INDEX `idx_products_price` ON `Products` (`price`);
```

## 3. План виконання «ПІСЛЯ» створення індексу

| id | select_type | table | type | possible_keys | key | key_len | ref | rows | Extra |
|---:|---|---|---|---|---|---|---|---|---|
| 1 | SIMPLE | Products | ref | idx_products_price | idx_products_price | 5 | const | 1 | |

## Короткий висновок
- До створення індексу виконувалося повне сканування таблиці (`type = ALL`, `key = NULL`), переглядаючи всі `12` рядків `Products` із фільтрацією `Using where`.
- Після додавання індексу `idx_products_price` запит перейшов на індексний пошук (`type = ref`, `possible_keys = key = idx_products_price`, `key_len = 5`, `ref = const`) і оцінив лише `1` рядок замість `12`.
- На тестових даних кількість переглянутих рядків скоротилася в 12 разів, а на великих таблицях індекс зазвичай помітно прискорює пошук за ціною.
