CREATE TABLE inventory (
                           product_id SERIAL PRIMARY KEY,
                           product_name VARCHAR(100),
                           quantity INT
);
INSERT INTO inventory (product_name, quantity) VALUES
('Laptop Dell', 50),   -- product_id = 1, số lượng 50
('Chuột Logitech', 5); -- product_id = 2, số lượng 5
CREATE OR REPLACE PROCEDURE check_stock(p_id INT, p_qty INT)
    LANGUAGE plpgsql
AS $$
DECLARE
v_quantity INT;
BEGIN
SELECT quantity INTO v_quantity
FROM inventory
WHERE product_id = p_id;
    IF v_quantity IS NULL THEN
        RAISE EXCEPTION 'Sản phẩm với ID % không tồn tại trong kho', p_id;
    END IF;
    IF v_quantity < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    ELSE
        RAISE NOTICE 'Sản phẩm đủ hàng. Tồn kho: %, Yêu cầu: %', v_quantity, p_qty;
    END IF;
END;
$$;
-- Trường hợp a: Một sản phẩm có đủ hàng
CALL check_stock(1, 10);
-- Trường hợp b: Một sản phẩm không đủ hàng
CALL check_stock(2, 20);