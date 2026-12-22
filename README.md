# db-shop-mart

Логічна схема реляційної бази даних для спеціалізованої крамниці, розроблена у межах лабораторної роботи №1 («Дизайн та документація схеми бази даних»).

## Документація схеми
Інтерактивна веб-документація: https://dbdocs.io/midas991/db-shop-mart

## Лабораторна робота №3 (DML та DQL)

SQL-запити для маніпулювання даними та аналітичних вибірок розміщено в директорії [`/lab_3/`](./lab_3/):
- `lab_3_DML.sql` — базові CRUD-операції (`INSERT`, `UPDATE`, `DELETE`);
- `lab_3_DQL.sql` — вибірки з фільтрацією (`WHERE` + `AND`, `OR`, `IN`, `LIKE`) та сортуванням (`ORDER BY`);
- `lab_3_DQL_extra.sql` — агрегація (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`), `INNER JOIN`/`LEFT JOIN`, підзапит і `UNION`.


## Лабораторна робота №4 (Представлення, процедури та тригери)

SQL-скрипти серверного програмування розміщено в директорії [`/lab_4/`](./lab_4/):
- `lab_4_view.sql` — представлення `v_Detailed_Orders`;
- `lab_4_procedure.sql` — збережена процедура `sp_AddNewProduct` із валідацією;
- `lab_4_trigger.sql` — тригер `trg_Products_BeforeUpdate` для оновлення `updated_at`;
- `lab_4_tests.sql` — демонстраційні запити для тестування створених об’єктів.


## Лабораторна робота №5 (Транзакції та індекси)

Артефакти роботи розміщено в директорії [`/lab_5/`](./lab_5/):
- `lab_5_commit.sql`, `lab_5_rollback.sql` — демонстрація `COMMIT` та `ROLLBACK`;
- `lab_5_index.sql` — створення індексу `idx_users_name`;
- `lab_5_complex_transaction.sql` — атомарна бізнес-транзакція оформлення замовлення;
- `lab_5_explain.sql` — діагностика `EXPLAIN` та створення `idx_products_price`;
- `4_explain_analysis.md` — порівняння планів виконання до та після індексації.


## Лабораторна робота №6 (DCL та SQL/JSON)

Артефакти роботи розміщено в директорії [`/lab_6/`](./lab_6/):
- `lab_6_basic_dcl.sql`, `lab_6_basic_json.sql` — базові завдання з розмежування прав і `JSON_OBJECT()`;
- `lab_6_adv_dcl.sql`, `lab_6_adv_test.sql` — гранульована політика доступу для `shop_analyst` та її тестування;
- `lab_6_adv_json.sql` — вкладений JSON через `JSON_OBJECT()` і `JSON_ARRAYAGG()`.
