-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 5
-- Question Number: 5.2
-- Practical Title: Automated Audit Trail Using Triggers

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE product_audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INT,
    operation_type VARCHAR(10),
    old_price NUMERIC(10,2),
    new_price NUMERIC(10,2),
    old_stock INT,
    new_stock INT,
    changed_by TEXT DEFAULT CURRENT_USER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION log_product_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'UPDATE' AND (OLD.price IS DISTINCT FROM NEW.price OR OLD.stock IS DISTINCT FROM NEW.stock) THEN
        INSERT INTO product_audit (product_id, operation_type, old_price, new_price, old_stock, new_stock)
        VALUES (OLD.product_id, 'UPDATE', OLD.price, NEW.price, OLD.stock, NEW.stock);
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO product_audit (product_id, operation_type, old_price, old_stock)
        VALUES (OLD.product_id, 'DELETE', OLD.price, OLD.stock);
        RETURN OLD;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_product_audit
AFTER UPDATE OR DELETE ON product
FOR EACH ROW
EXECUTE FUNCTION log_product_changes();

CREATE ROLE db_admin;
CREATE ROLE inventory_manager;
CREATE ROLE read_only_auditor;

GRANT ALL PRIVILEGES ON product, product_audit TO db_admin;
GRANT SELECT, INSERT, UPDATE ON product TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO inventory_manager;
GRANT SELECT ON product_audit TO read_only_auditor;

INSERT INTO product (product_name, price, stock) VALUES ('Wireless Mouse', 799.00, 50);
UPDATE product SET price = 849.00, stock = 45 WHERE product_id = 1;
DELETE FROM product WHERE product_id = 1;

SELECT * FROM product_audit;