DROP VIEW IF EXISTS "main"."pricing_panel";
CREATE VIEW pricing_panel AS
SELECT
    a.STORE,
    a.WEEK,

    a.unit_price AS ajax_price,
    a.MOVE AS ajax_units,
    a.unit_cost AS ajax_cost,
    a.revenue AS ajax_revenue,
    a.gross_profit AS ajax_gross_profit,
    a.SALE AS ajax_promotion,

    s.unit_price AS sunlite_price,
    s.MOVE AS sunlite_units,
    s.unit_cost AS sunlite_cost,
    s.revenue AS sunlite_revenue,
    s.gross_profit AS sunlite_gross_profit,
    s.SALE AS sunlite_promotion

FROM clean_movement AS a
INNER JOIN clean_movement AS s
    ON a.STORE = s.STORE
   AND a.WEEK = s.WEEK
WHERE a.UPC = '3500044400'
  AND s.UPC = '1111143012'