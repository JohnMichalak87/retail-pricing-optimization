DROP VIEW IF EXISTS "main"."clean_movement";
CREATE VIEW clean_movement AS
SELECT
    m.UPC,
    m.STORE,
    m.WEEK,
    m.MOVE,
    m.PRICE,
    m.QTY,
    m.PROFIT,
    m.SALE,
    m.OK,

    --Selling price per unit
    m.PRICE * 1.0 / m.QTY AS unit_price,

    --Revenue
    m.PRICE * m.MOVE * 1.0 / m.QTY AS revenue,

    --Gross profit in dollars
    (m.PRICE * m.MOVE * 1.0 / m.QTY)
        * (m.PROFIT / 100.0) AS gross_profit,

    --Acquisition cost per unit
    (m.PRICE * 1.0 / m.QTY)
        * (1.0 - m.PROFIT / 100.0) AS unit_cost

FROM movement AS m
WHERE m.OK = 1
  AND m.PRICE > 0
  AND m.QTY > 0
  AND m.MOVE >= 0
  AND m.PROFIT IS NOT NULL
  AND m.PROFIT <= 100