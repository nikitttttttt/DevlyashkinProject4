SELECT z.name AS pizzeria_name
FROM person_visits pv
JOIN person p ON p.id = pv.person_id
JOIN pizzeria z ON z.id = pv.pizzeria_id
WHERE p.gender = 'female'

INTERSECT ALL

SELECT z.name
FROM person_visits pv
JOIN person p ON p.id = pv.person_id
JOIN pizzeria z ON z.id = pv.pizzeria_id
WHERE p.gender = 'male'
ORDER BY pizzeria_name;