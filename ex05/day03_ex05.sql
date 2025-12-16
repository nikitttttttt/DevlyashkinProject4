SELECT DISTINCT z.name
FROM person_visits pv
JOIN person p ON p.id = pv.person_id
JOIN pizzeria z ON z.id = pv.pizzeria_id
WHERE p.name = 'Andrey'
  AND z.id NOT IN (
      SELECT m.pizzeria_id
      FROM person_order po
      JOIN menu m ON m.id = po.menu_id
      WHERE po.person_id = p.id
  )
ORDER BY z.name;