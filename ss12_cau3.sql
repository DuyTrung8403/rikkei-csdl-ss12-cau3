CREATE TABLE products
(
    product_id SERIAL PRIMARY KEY,
    name       VARCHAR(100),
    stock      INT
);

CREATE TABLE sales
(
    sale_id    SERIAL PRIMARY KEY,
    product_id INT REFERENCES products (product_id),
    quantity   INT
);

CREATE OR REPLACE FUNCTION update_stock_after_sale()
    RETURNS TRIGGER AS $$
BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_after_sales_insert
    AFTER INSERT ON sales
    FOR EACH ROW
EXECUTE FUNCTION update_stock_after_sale();

INSERT INTO products (name, stock)
VALUES
    ('Chuột Gaming', 10),
    ('Bàn phím cơ', 5);

INSERT INTO sales (product_id, quantity)
VALUES
    (1, 3),
    (2, 2);

SELECT * FROM products;

