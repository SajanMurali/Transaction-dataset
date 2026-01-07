# Customer Transactions – MySQL EDA & Data Cleaning Project

## 📌 Project Overview
This project demonstrates **Exploratory Data Analysis (EDA)** and **data cleaning** using **MySQL** on a customer transactions dataset. The goal is to prepare raw transactional data for reliable analysis by fixing missing values, removing duplicates, standardizing formats, and filtering invalid records.

This workflow follows **industry best practices** by:
- Keeping raw data intact
- Applying cleaning steps via SQL
- Creating a final cleaned table for analysis

---

## 🗂️ Dataset
**Table Name:** `transactions`

### Columns
- `TransactionID`
- `CustomerName`
- `Email`
- `phoneNumber`
- `PurchaseAmount`
- `PurchaseDate`
- `PaymentMethod`
- `Status`

---

## 🧪 EDA & Data Cleaning Steps

### 1️⃣ Handle Missing Emails
Replaced empty email values with a placeholder.

```sql
UPDATE transactions
SET Email = 'unknown@example.com'
WHERE Email = '';
```

---

### 2️⃣ Remove Duplicate Records
Duplicates were identified using `phoneNumber`. Only the earliest transaction per phone number was retained.

```sql
DELETE FROM transactions
WHERE transactionID NOT IN (
    SELECT * FROM (
        SELECT MIN(transactionID)
        FROM transactions
        GROUP BY phonenumber
    ) AS temp_table
);
```

---

### 3️⃣ Fix Email Domain Issues
Standardized email format by appending `.com` where missing.

```sql
UPDATE transactions
SET Email = CONCAT(Email, '.com')
WHERE Email NOT LIKE '%.com';
```

---

### 4️⃣ Standardize Payment Method
Unified payment method naming for card-based payments.

```sql
UPDATE transactions
SET PaymentMethod = 'Credit Card'
WHERE PaymentMethod LIKE '%Card%';
```

---

### 5️⃣ Remove Failed Transactions
Removed transactions with failed status to ensure dataset quality.

```sql
DELETE FROM transactions
WHERE status = 'failed';
```

---

### 6️⃣ Fix Negative Purchase Amounts
Negative purchase values were replaced with `0`.

```sql
UPDATE transactions
SET PurchaseAmount = 0
WHERE PurchaseAmount < 0;
```

---

### 7️⃣ Standardize Customer Name Format
Converted names to **Proper Case** (first letter uppercase, rest lowercase).

```sql
UPDATE transactions
SET CustomerName = CONCAT(
    UPPER(LEFT(CustomerName, 1)),
    LOWER(SUBSTRING(CustomerName, 2))
)
WHERE CustomerName IS NOT NULL;
```

---

## 🧾 Final Output
A cleaned table was created after completing all EDA and cleaning steps.

```sql
CREATE TABLE transactions_clean AS
SELECT * FROM transactions;
```

---

## ✅ Key Takeaways
- Raw data was cleaned using SQL-based transformations
- Duplicate, invalid, and inconsistent records were removed or standardized
- Final dataset is analytics-ready

---

## 🚀 Tools Used
- MySQL
- MySQL Workbench

---

## 📌 Author
**Sajan Murali**

This project can be extended for:
- SQL-based reporting
- Power BI / Tableau dashboards
- Python (Pandas) analysis

