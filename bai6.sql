CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC(10, 2),
    category_id INT
);

INSERT INTO Products (name, price, category_id) VALUES
('Laptop Dell XPS 15', 25000000, 1),  
('Chuột Logitech', 800000, 1),        
('Bàn phím cơ', 1200000, 2),          
('Màn hình 4K', 7500000, 1);          

CREATE OR REPLACE PROCEDURE update_product_price(
    p_category_id INT,        
    p_increase_percent NUMERIC  
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_product RECORD;
    v_new_price NUMERIC;
BEGIN
    FOR v_product IN 
        SELECT * FROM Products WHERE category_id = p_category_id
    LOOP
        v_new_price := v_product.price * (1 + (p_increase_percent / 100.0));
        UPDATE Products
        SET price = v_new_price
        WHERE product_id = v_product.product_id;
        RAISE NOTICE 'Updated Product ID %: Old Price=%, New Price=%', 
                     v_product.product_id, v_product.price, v_new_price;
    END LOOP;
END;
$$;

SELECT * FROM Products ORDER BY category_id, product_id;
CALL update_product_price(1, 10.0);
SELECT * FROM Products ORDER BY category_id, product_id;