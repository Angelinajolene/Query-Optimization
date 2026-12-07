USE saas_management;


SHOW INDEX FROM benchmark_orders;

EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE tenant_id = 25;


EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE tenant_id = 25
AND order_status = 'PENDING';


EXPLAIN ANALYZE
SELECT order_id, tenant_id, order_status, order_amount
FROM benchmark_orders
WHERE order_status = 'PENDING'
AND tenant_id = 25;
