USE mbta;

-- Precision counts all digits. Scale counts the digits after the decimal point.
SELECT CAST(-9999.9 AS DECIMAL(5, 1)) AS minimum_decimal_5_1,
       CAST(9999.9 AS DECIMAL(5, 1)) AS maximum_decimal_5_1,
       CAST(-999.9999 AS DECIMAL(7, 4)) AS minimum_decimal_7_4,
       CAST(999.9999 AS DECIMAL(7, 4)) AS maximum_decimal_7_4;

CREATE TEMPORARY TABLE amount_demo (
    floating_amount FLOAT,
    fixed_amount DECIMAL(8, 2)
);

INSERT INTO amount_demo VALUES (0.10, 0.10), (0.20, 0.20);

SELECT SUM(floating_amount) AS floating_total,
       SUM(fixed_amount) AS fixed_total
FROM amount_demo;

DROP TEMPORARY TABLE amount_demo;
