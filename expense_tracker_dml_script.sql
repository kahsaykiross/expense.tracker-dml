
-- 1. Create the expenses table (if it doesn't already exist)
CREATE TABLE IF NOT EXISTS expenses (
    id SERIAL PRIMARY KEY,
    date DATE NOT NULL,
    category VARCHAR(50),
    amount DECIMAL(10, 2),
    description TEXT
);

-- 2. Insert sample expense records
INSERT INTO expenses (date, category, amount, description)
VALUES 
    ('2025-08-01', 'Groceries', 120.00, 'Weekly shopping at supermarket'),
    ('2025-08-02', 'Transport', 50.00, 'Taxi fare to office'),
    ('2025-08-03', 'Utilities', 75.00, 'Electricity bill payment');

-- 3. Update an expense (change amount for a specific record)
UPDATE expenses
SET amount = 135.00
WHERE description = 'Weekly shopping at supermarket';

-- 4. Delete an expense (e.g., wrong entry)
DELETE FROM expenses
WHERE category = 'Transport' AND date = '2025-08-02';

-- 5. Select all remaining expenses
SELECT * FROM expenses;
