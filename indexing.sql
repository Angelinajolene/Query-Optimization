USE saas_management;


CREATE INDEX idx_orders_tenant
ON benchmark_orders(tenant_id);


CREATE INDEX idx_orders_tenant_status
ON benchmark_orders(tenant_id, order_status);



ALTER TABLE benchmark_orders
ADD COLUMN pending_tenant_id INT
GENERATED ALWAYS AS (
    CASE
        WHEN order_status = 'PENDING'
        THEN tenant_id
        ELSE NULL
    END
) STORED;

CREATE INDEX idx_orders_pending_tenant
ON benchmark_orders(pending_tenant_id);


SHOW INDEX FROM benchmark_orders;


ANALYZE TABLE benchmark_orders;
