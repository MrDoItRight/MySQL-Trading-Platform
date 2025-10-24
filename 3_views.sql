USE fintechtrading;

CREATE OR REPLACE VIEW UserPortfolioValue_View AS
SELECT
    u.UserID,
    u.UserName,
    s.TickerSymbol,
    -- This SUMs up all buys and subtracts all sells
    SUM(CASE WHEN t.Type = 'BUY' THEN t.Quantity ELSE -t.Quantity END) AS NetQuantity,
    
    -- We need the LATEST price for the stock
    (SELECT Price FROM StockPrices sp WHERE sp.StockID = s.StockID ORDER BY sp.Timestamp DESC LIMIT 1) AS CurrentPrice,
    
    -- Multiply NetQuantity by the CurrentPrice
    SUM(CASE WHEN t.Type = 'BUY' THEN t.Quantity ELSE -t.Quantity END) * (SELECT Price FROM StockPrices sp WHERE sp.StockID = s.StockID ORDER BY sp.Timestamp DESC LIMIT 1) AS HoldingValue

FROM Transactions t
JOIN Users u ON t.UserID = u.UserID
JOIN Stocks s ON t.StockID = s.StockID
GROUP BY u.UserID, s.StockID
-- This HAVING clause only shows holdings they actually own
HAVING NetQuantity > 0;