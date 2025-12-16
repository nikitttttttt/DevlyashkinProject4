(
SELECT z.name
FROM person_order po
JOIN person p ON p.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria z ON z.id = m.pizzeria_id
WHERE p.gender = 'female'

EXCEPT

SELECT z.name
FROM person_order po
JOIN person p ON p.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria z ON z.id = m.pizzeria_id
WHERE p.gender = 'male'
)

UNION

(
SELECT z.name
FROM person_order po
JOIN person p ON p.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria z ON z.id = m.pizzeria_id
WHERE p.gender = 'male'

EXCEPT

SELECT z.name
FROM person_order po
JOIN person p ON p.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria z ON z.id = m.pizzeria_id
WHERE p.gender = 'female'
)
ORDER BY name;