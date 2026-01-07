SELECT * FROM customer_transactions.transactions;

-- --1 --Fill missinig emails witha placeholder ##############

SET SQL_SAFE_UPDATES = 0;

UPDATE transactions
SET Email = 'unknown@example.com'
WHERE Email = ''
;

-- --2 --identify and remove duplicate records based on phonenumber ###########3

DELETE FROM transactions
WHERE transactionID NOT IN 
(SELECT * FROM (SELECT MIN(transactionID)
FROM transactions
GROUP BY phonenumber) as temp_table);


-- --3  --fixing email format or domain name issues #################

UPDATE transactions
SET Email = CONCAT(Email,'.com')
WHERE Email NOT LIKE '%.com'
;

-- 4-- --fixing payment method issues ############

UPDATE transactions
SET PaymentMethod = 'Credit Card'
WHERE PaymentMethod  LIKE '%Card%'; 

-- 5-- --------Remove failed transactions from dataset ###########

DELETE FROM transactions 
WHERE status = 'failed'; 


-- 6-- -----Replace negative purchase amount from dataset

UPDATE transactions
SET PurchaseAmount = 0
WHERE PurchaseAmount < 0 ;

-- -7-- Capitalize the first letter in full name

UPDATE transactions
SET CustomerName =
    CONCAT(
        UPPER(LEFT(CustomerName, 1)),
        LOWER(SUBSTRING(CustomerName, 2))
    )
WHERE CustomerName IS NOT NULL;

CREATE TABLE transactions_clean AS
SELECT * FROM transactions;

