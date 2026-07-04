-- Create indexes to optimize query performance.

USE retail_sales_db;

CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_supplier_id ON products(supplier_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orderdetails_order_id ON order_details(order_id);
CREATE INDEX idx_orderdetails_product_id ON order_details(product_id);
CREATE INDEX idx_payments_status ON payments(status);
CREATE INDEX idx_shipping_status ON shipping(shipping_status);
CREATE INDEX idx_reviews_product_id ON reviews(product_id);
CREATE INDEX idx_returns_status ON returns(status);
