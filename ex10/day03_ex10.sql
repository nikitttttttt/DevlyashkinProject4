INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT
    MAX(po.id) + gs,
    p.id,
    m.id,
    '2022-02-24'
FROM generate_series(1,2) gs,
     person p,
     menu m,
     person_order po
WHERE p.name IN ('Denis', 'Irina')
  AND m.pizza_name = 'sicilian pizza';