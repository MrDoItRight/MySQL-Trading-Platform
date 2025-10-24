-- ---
-- TEST YOUR PROJECT!
-- ---

-- Alice buys 10 TechCorp
CALL sp_ExecuteTrade(1, 101, 10, 'BUY');

-- Bob buys 5 GreenEnergy
CALL sp_ExecuteTrade(2, 102, 5, 'BUY');

-- Alice tries to buy 1000 TechCorp (should fail)
CALL sp_ExecuteTrade(1, 101, 1000, 'BUY'); 

-- Alice sells 4 TechCorp
CALL sp_ExecuteTrade(1, 101, 4, 'SELL');

-- Bob tries to sell 100 GreenEnergy (should fail)
CALL sp_ExecuteTrade(2, 102, 100, 'SELL');


-- ---
-- CHECK RESULTS
-- ---

-- See the final portfolio values
SELECT * FROM UserPortfolioValue_View;

-- See the raw transactions
SELECT * FROM Transactions;

-- See the users' final cash
SELECT * FROM Users;

-- See the final portfolio holdings
SELECT * FROM Portfolios;