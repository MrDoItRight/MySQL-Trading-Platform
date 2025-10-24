DELIMITER $$
CREATE PROCEDURE sp_ExecuteTrade(
    IN_UserID INT,
    IN_StockID INT,
    IN_Quantity INT,
    IN_TradeType VARCHAR(4) -- 'BUY' or 'SELL'
)
BEGIN
    DECLARE v_CurrentPrice DECIMAL(10, 2);
    DECLARE v_UserCash DECIMAL(10, 2);
    DECLARE v_TotalCost DECIMAL(10, 2);
    DECLARE v_StockHolding INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed: An error occurred' AS Message;
    END;

    -- Get the current price of the stock
    SELECT Price INTO v_CurrentPrice FROM StockPrices WHERE StockID = IN_StockID ORDER BY Timestamp DESC LIMIT 1;
    
    -- Calculate total cost
    SET v_TotalCost = v_CurrentPrice * IN_Quantity;
    
    START TRANSACTION;
    
    IF IN_TradeType = 'BUY' THEN
        -- Check if user has enough cash
        SELECT CashBalance INTO v_UserCash FROM Users WHERE UserID = IN_UserID;
        
        IF v_UserCash >= v_TotalCost THEN
            -- Deduct cash
            UPDATE Users SET CashBalance = CashBalance - v_TotalCost WHERE UserID = IN_UserID;
            
            -- Add to portfolio (or update existing holding)
            INSERT INTO Portfolios (UserID, StockID, Quantity)
            VALUES (IN_UserID, IN_StockID, IN_Quantity)
            ON DUPLICATE KEY UPDATE Quantity = Quantity + IN_Quantity;
            
            -- Log the transaction
            INSERT INTO Transactions (UserID, StockID, Type, Quantity, PricePerShare)
            VALUES (IN_UserID, IN_StockID, 'BUY', IN_Quantity, v_CurrentPrice);
            
            SELECT 'BUY Trade Executed Successfully' AS Message;
        ELSE
            ROLLBACK;
            SELECT 'Transaction Failed: Insufficient funds' AS Message;
        END IF;
        
    ELSEIF IN_TradeType = 'SELL' THEN
        -- Check if user has enough stock
        SELECT IFNULL(Quantity, 0) INTO v_StockHolding FROM Portfolios WHERE UserID = IN_UserID AND StockID = IN_StockID;
        
        IF v_StockHolding >= IN_Quantity THEN
            -- Add cash
            UPDATE Users SET CashBalance = CashBalance + v_TotalCost WHERE UserID = IN_UserID;
            
            -- Deduct from portfolio
            UPDATE Portfolios SET Quantity = Quantity - IN_Quantity WHERE UserID = IN_UserID AND StockID = IN_StockID;
            
            -- Log the transaction
            INSERT INTO Transactions (UserID, StockID, Type, Quantity, PricePerShare)
            VALUES (IN_UserID, IN_StockID, 'SELL', IN_Quantity, v_CurrentPrice);
            
            SELECT 'SELL Trade Executed Successfully' AS Message;
        ELSE
            ROLLBACK;
            SELECT 'Transaction Failed: Insufficient stock holding' AS Message;
        END IF;
    END IF;
    
    COMMIT;
END$$
DELIMITER ;