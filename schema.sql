CREATE DATABASE customer_transactions;

USE customer_transactions;

CREATE TABLE transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(150),
    phoneNumber VARCHAR(20),
    PurchaseAmount DECIMAL(10,2) NOT NULL,
    PurchaseDate DATE NOT NULL,
    PaymentMethod VARCHAR(50),
    Status VARCHAR(30)
);
