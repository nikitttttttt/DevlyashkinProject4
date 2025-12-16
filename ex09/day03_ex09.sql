INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
SELECT
    MAX(id) + gs,
    p.id,
    z.id,
    '2022-02-24'
FROM generate_series(1,2) gs,
     person p,
     pizzeria z
WHERE p.name IN ('Denis', 'Irina')
  AND z.name = 'Dominos';