USE `db_shop_mart`;

-- Крок 7а. Фільтрація (WHERE + AND): клавіатури дешевше 4000 грн
SELECT *
FROM `Products`
WHERE `category_id` = 1 AND `price` < 4000;

-- Крок 7б. Фільтрація (WHERE + OR): товари з категорії «Аксесуари» або дешевше 2500 грн
SELECT *
FROM `Products`
WHERE `category_id` = 6 OR `price` < 2500;

-- Крок 8. Фільтрація (WHERE + IN): замовлення зі статусом 'shipped' або 'completed'
SELECT *
FROM `Orders`
WHERE `status` IN ('shipped', 'completed');

-- Крок 9. Фільтрація (WHERE + LIKE): користувачі з поштою @gmail.com
-- (усі 7 тестових користувачів з ЛР2 мали @example.com, тому повернеться Віктор Павленко)
SELECT *
FROM `Users`
WHERE `email` LIKE '%@gmail.com';

-- Крок 10а. Сортування за однією колонкою (ORDER BY DESC): від найдорожчих до найдешевших
SELECT *
FROM `Products`
ORDER BY `price` DESC;

-- Крок 10б. Сортування за кількома колонками (ASC / DESC): за категорією, а всередині — за ціною від дорогих
SELECT *
FROM `Products`
ORDER BY `category_id` ASC, `price` DESC;
