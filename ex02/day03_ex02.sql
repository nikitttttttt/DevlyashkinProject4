SELECT
    m.pizza_name,
    m.price
FROM menu m
WHERE m.id NOT IN (
    SELECT menu_id
    FROM person_order
)
ORDER BY m.pizza_name, m.price;