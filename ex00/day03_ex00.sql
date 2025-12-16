SELECT
    m.pizza_name,
    m.price,
    z.name AS pizzeria_name,
    pv.visit_date
FROM person p
JOIN person_visits pv ON pv.person_id = p.id
JOIN menu m ON m.pizzeria_id = pv.pizzeria_id
JOIN pizzeria z ON z.id = m.pizzeria_id
WHERE p.name = 'Kate'
  AND m.price BETWEEN 800 AND 1000
ORDER BY m.pizza_name, m.price, z.name;