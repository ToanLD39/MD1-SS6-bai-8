SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o ON c.id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;

SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_amount) = (
    SELECT MAX(total_spent)
    FROM (
        SELECT SUM(o2.total_amount) AS total_spent
        FROM Orders o2
        GROUP BY o2.customer_id
    ) AS customer_totals
);

SELECT c.name
FROM Customer c
LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

SELECT c.name
FROM Customer c
LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.customer_id IS NULL;

SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
JOIN Orders o ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(o2.total_amount) AS customer_total
        FROM Orders o2
        GROUP BY o2.customer_id
    ) AS avg_totals
);
