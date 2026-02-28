SELECT @stock_disponible = quantity FROM Stocks WHERE product_id = @product_id AND store_id = @store_id;

    IF @stock_disponible >= @cantidad
    BEGIN
        INSERT INTO Orders (order_id, customer_id, store_id, order_status) VALUES (@order_id, @customer_id, @store_id, 1);
        UPDATE Stocks SET quantity = quantity - @cantidad WHERE product_id = @product_id AND store_id = @store_id;
        PRINT 'Orden registrada correctamente';
    END
    ELSE
    BEGIN
        PRINT 'Stock insuficiente para realizar la venta'; 
    END
END;
BEGIN
    DECLARE @stock_disponible INT;
    SELECT @stock_disponible = quantity FROM Stocks WHERE product_id = @product_id AND store_id = @store_id;

    IF @stock_disponible >= @cantidad
    BEGIN
        INSERT INTO Orders (order_id, customer_id, store_id, order_status) VALUES (@order_id, @customer_id, @store_id, 1);
        UPDATE Stocks SET quantity = quantity - @cantidad WHERE product_id = @product_id AND store_id = @store_id;
        PRINT 'Orden registrada correctamente';
    END
    ELSE
    BEGIN
        PRINT 'Stock insuficiente para realizar la venta'; 
    END
END;
GO