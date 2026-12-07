PRAGMA foreign_keys = ON;
BEGIN;
INSERT INTO ingredients (id, name, unit, price_per_unit_cents)
VALUES (1, 'Cocoa', 'lb', 500), (2, 'Sugar', 'lb', 200),
       (3, 'Flour', 'lb', NULL), (4, 'Buttermilk', 'lb', NULL),
       (5, 'Sprinkles', 'lb', NULL);

INSERT INTO donuts (id, name, gluten_free, price_cents)
VALUES (1, 'Belgian Dark Chocolate', 0, 400),
       (2, 'Back-To-School Sprinkles', 0, 400);

INSERT INTO donut_ingredients (donut_id, ingredient_id)
VALUES (1, 1), (1, 2), (1, 3), (1, 4), (2, 2), (2, 3), (2, 4), (2, 5);

INSERT INTO customers (id, first_name, last_name)
VALUES (1, 'Luis', 'Singh');

INSERT INTO orders (order_number, customer_id)
VALUES (1, 1);

INSERT INTO order_items (order_number, donut_id, quantity, unit_price_cents)
SELECT 1, id, CASE id WHEN 1 THEN 3 ELSE 2 END, price_cents
FROM donuts
WHERE id IN (1, 2);
COMMIT;
