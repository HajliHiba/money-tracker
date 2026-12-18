SELECT COUNT(*) FROM transactions;    -- Count the total number of transactions
SELECT * FROM transactions WHERE id = 30;   -- Retrieve the transaction with ID 30
SELECT * FROM transactions WHERE id = 1;   -- Retrieve the transaction with ID 1

SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-12-01' AND '2026-12-15';    -- Retrieve transactions made between December 1 and December 15, 2026
SELECT * FROM transactions WHERE type LIKE '%income%';   -- Retrieve transactions whose type contains the word 'income'
SELECT * FROM transactions WHERE type LIKE '%expense%';    -- Retrieve transactions whose type contains the word 'expense'
SELECT* FROM transactions WHERE description LIKE '%loyer%';   -- Retrieve transactions whose description contains the word 'loyer'


SELECT * FROM transactions ORDER BY transaction_date;-- Display all transactions ordered by date in ascending order
SELECT * FROM transactions ORDER BY amount;
SELECT * FROM transactions ORDER BY transaction_date DESC;   -- Display all transactions ordered by amount in descending order
SELECT * FROM transactions ORDER BY amount DESC;

SELECT * FROM transactions ORDER BY amount LIMIT 5;   -- Retrieve the 5 transactions with the lowest amounts
SELECT * FROM transactions ORDER BY transaction_date LIMIT 5;  -- Retrieve the 5 oldest transactions
SELECT * FROM transactions ORDER BY transaction_date DESC LIMIT 5;   -- Retrieve the 5 most recent transactions
SELECT * FROM transactions ORDER BY amount DESC LIMIT 5;   -- Retrieve the 5 transactions with the highest amounts

SELECT SUM(amount) into @totalExpense FROM transactions WHERE type = 'expense';  -- Calculate the total expenses and store the result in the @totalExpense variable
SELECT SUM(amount)  into @totalIncome FROM transactions WHERE type = 'income';   -- Calculate the total income and store the result in the @totalIncome variable
SELECT SUM(amount) FROM transactions;   -- Calculate the total amount of all transactions
SELECT @totalIncome - @totalExpense;    -- Calculate the balance by subtracting total expenses from total income
SELECT AVG(amount) FROM transactions WHERE type = 'expense';   -- Calculate the average amount of all expenses
SELECT * FROM transactions WHERE amount = (SELECT MAX(amount) FROM transactions WHERE type = 'expense');    -- Retrieve the transaction with the highest expense amount
SELECT * FROM transactions WHERE amount - (SELECT AVG(amount) FROM transactions where type = 'expense');    -- Retrieve transactions whose amount equals the average expense amount
SELECT MIN(amount) AS lowest, MAX(amount) AS highest FROM transactions WHERE type = 'expense';    -- Find the lowest and highest expense amounts and give them aliases
SELECT SUM(amount) FROM transactions WHERE type = 'expense' AND MONTH(transaction_date ) = 10;   -- Calculate the total expenses made in October
SELECT SUM(amount) FROM transactions WHERE type = 'income' AND MONTH(transaction_date )= 12;     -- Calculate the total income received in December
SELECT * FROM transactions , categories;    -- Retrieve all combinations of transactions and categories
 
