CREATE DATABASE ShopeePay_Mini;
USE ShopeePay_Mini;


CREATE TABLE Wallets (
    WalletID INT AUTO_INCREMENT PRIMARY KEY, 
    UserID INT NOT NULL UNIQUE,             
    Balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00, 
    

    CONSTRAINT CHK_Balance_NonNegative CHECK (Balance >= 0) 
);


CREATE TABLE Transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY, 
    WalletID INT NOT NULL,                        
    Amount DECIMAL(15, 2) NOT NULL,               
    TransactionType VARCHAR(20) NOT NULL,        
    TransactionDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
    Status VARCHAR(20) DEFAULT 'PENDING',       
    

    CONSTRAINT FK_Wallet_Transaction FOREIGN KEY (WalletID) 
        REFERENCES Wallets(WalletID),
        

    CONSTRAINT CHK_Amount_Positive CHECK (Amount > 0)
);