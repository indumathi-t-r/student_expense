CREATE OR REPLACE FUNCTION manage_customer(
    action TEXT,
    p_customer_id TEXT,
    p_customer_name TEXT DEFAULT NULL,
    p_segment TEXT DEFAULT NULL
)
RETURNS TABLE (
    result TEXT
) AS $$
BEGIN
    IF action = 'insert' THEN
        INSERT INTO Customers(Customer_ID, Customer_Name, Segment)
        VALUES (p_customer_id, p_customer_name, p_segment);
        RETURN QUERY SELECT 'Customer inserted successfully' AS result;

    ELSIF action = 'update' THEN
        UPDATE Customers
        SET Customer_Name = p_customer_name
        WHERE Customer_ID = p_customer_id;
        RETURN QUERY SELECT 'Customer name updated successfully' AS result;

    ELSIF action = 'delete' THEN
        DELETE FROM Customers
        WHERE Customer_ID = p_customer_id;
        RETURN QUERY SELECT 'Customer deleted successfully' AS result;

    ELSIF action = 'select' THEN
        RETURN QUERY
        SELECT CONCAT('ID: ', Customer_ID, ', Name: ', Customer_Name, ', Segment: ', Segment)
        FROM Customers
        WHERE Customer_ID = p_customer_id;

    ELSE
        RETURN QUERY SELECT 'Invalid action' AS result;
    END IF;
END;
$$ LANGUAGE plpgsql;

