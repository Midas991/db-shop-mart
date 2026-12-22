# Лабораторна робота №6

Управління доступом (DCL) та функції SQL/JSON для бази даних `db_shop_mart`:
- `lab_6_basic_dcl.sql` — створення користувача `web_client` із правом `SELECT` на `Products`;
- `lab_6_basic_json.sql` — формування JSON-об’єкта користувача через `JSON_OBJECT()`;
- `lab_6_adv_dcl.sql` — гранульовані права для `shop_analyst` (включно з приховуванням `Users.password_hash`);
- `lab_6_adv_test.sql` — перевірка дозволених і заборонених запитів під `shop_analyst`;
- `lab_6_adv_json.sql` — вкладений JSON (користувач + масив замовлень) через `JSON_OBJECT()` і `JSON_ARRAYAGG()`.
