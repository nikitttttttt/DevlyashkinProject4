INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT
    MAX(po.id) + gs,
    p.id,
    m.id,
    '2022-02-25'
FROM generate_series(1,9) gs,
     person p,
     menu m,
     person_order po
WHERE m.pizza_name = 'greek pizza';