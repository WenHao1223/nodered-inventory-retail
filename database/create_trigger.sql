-- Trigger to automatically update PRODUCT_STOCK status based on stock and threshold

-- Create function to update status
CREATE OR REPLACE FUNCTION update_product_stock_status()
RETURNS TRIGGER AS $$
BEGIN
    -- Only update the status if it's a new record or the status is not 'Pending Stock'
    IF TG_OP = 'INSERT' OR OLD.status != 'Pending Stock' THEN
        IF NEW.stock = 0 THEN
            NEW.status := 'Out of Stock';
        ELSIF NEW.stock < NEW.threshold THEN
            NEW.status := 'Low Stock';
        ELSE
            NEW.status := 'In Stock';
        END IF;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger for INSERT
CREATE OR REPLACE TRIGGER product_stock_status_before_insert
BEFORE INSERT ON PRODUCT_STOCK
FOR EACH ROW
EXECUTE FUNCTION update_product_stock_status();

-- Trigger for UPDATE
CREATE OR REPLACE TRIGGER product_stock_status_before_update
BEFORE UPDATE ON PRODUCT_STOCK
FOR EACH ROW
EXECUTE FUNCTION update_product_stock_status();