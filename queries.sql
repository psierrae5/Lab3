-- EJERCICIO 1
SELECT cliente_id, COUNT(*) FROM interactions GROUP BY cliente_id;

-- EJERCICIO 2
SELECT 
    c.client_id,
    c.client_name,
    c.industry,
    SUM(s.sale_amount) AS total_sales
FROM clients c
JOIN sales s 
    ON c.client_id = s.client_id
GROUP BY c.client_id, c.client_name, c.industry;

-- EJERCICIO 3
-- Supongamos que el cliente es el cliente de id 1
SELECT
    c.client_name,
    -- Subquery para interacciones
    (SELECT json_agg(row_to_json(i))
     FROM interactions i
     WHERE i.client_id = c.client_id) AS interacciones,
    -- Subquery para ventas
    (SELECT json_agg(row_to_json(s))
     FROM sales s
     WHERE s.client_id = c.client_id) AS ventas
	 
FROM clients c
WHERE c.client_name = 'Mango';


-- EJERCICIO 4
SELECT
    DATE_TRUNC('month', sale_date) AS mes,
    SUM(sale_amount) AS total_mes,
    AVG(SUM(sale_amount)) OVER (ORDER BY DATE_TRUNC('month', sale_date)) AS promedio_acumulado,
    LAG(SUM(sale_amount)) OVER (ORDER BY DATE_TRUNC('month', sale_date)) AS mes_anterior,
    SUM(sale_amount) 
        - LAG(SUM(sale_amount)) OVER (ORDER BY DATE_TRUNC('month', sale_date)) 
        AS diferencia_con_mes_anterior
FROM sales
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY mes;

-- EJERCICIO 5
SELECT
    c.client_name,
    c.industry,
    COUNT(DISTINCT i.interaction_id) AS total_interacciones,
    COUNT(DISTINCT s.sale_id) AS total_ventas,
    COALESCE(SUM(s.sale_amount), 0) AS importe_total,
    MIN(s.sale_date) AS primera_venta,
    MAX(s.sale_date) AS ultima_venta
FROM clients c
LEFT JOIN interactions i ON c.client_id = i.client_id
LEFT JOIN sales s ON c.client_id = s.client_id
GROUP BY c.client_id, c.client_name, c.industry
ORDER BY importe_total DESC;

