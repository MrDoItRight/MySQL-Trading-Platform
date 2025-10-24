CREATE SCHEMA fintechtrading;
USE fintechtrading;

-- ---
-- CREATE TABLES
-- ---
USE fintechtrading;

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    UserName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    CashBalance DECIMAL(10, 2)
);

CREATE TABLE Stocks (
    StockID INT PRIMARY KEY,
    TickerSymbol VARCHAR(10),
    CompanyName VARCHAR(100)
);

CREATE TABLE StockPrices (
    PriceID INT PRIMARY KEY AUTO_INCREMENT,
    StockID INT,
    Timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    Price DECIMAL(10, 2),
    FOREIGN KEY (StockID) REFERENCES Stocks(StockID)
);

CREATE TABLE Portfolios (
    PortfolioID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    StockID INT,
    Quantity INT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (StockID) REFERENCES Stocks(StockID),
    UNIQUE KEY (UserID, StockID) -- A user can only have one row per stock
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    StockID INT,
    Type VARCHAR(4), -- 'BUY' or 'SELL'
    Quantity INT,
    PricePerShare DECIMAL(10, 2),
    Timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (StockID) REFERENCES Stocks(StockID)
);

-- ---
-- INSERT SAMPLE DATA
-- ---
INSERT INTO Users (UserID, UserName, Email, CashBalance) VALUES
(1, 'Alice', 'alice@example.com', 10000.00),
(2, 'Bob', 'bob@example.com', 5000.00);

INSERT INTO Stocks (StockID, TickerSymbol, CompanyName) VALUES
(101, 'TECH', 'TechCorp'),
(102, 'GREEN', 'GreenEnergy');

-- We need a current price for each stock
INSERT INTO StockPrices (StockID, Price) VALUES
(101, 150.00),
(102, 50.00);