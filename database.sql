DROP DATABASE IF EXISTS money_tracker;
CREATE DATABASE money_tracker;
use money_tracker;
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    description TEXT NOT NULL,
    type ENUM ('income' , 'expense') NOT NULL,
    transaction_date DATE NOT NULL,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
DESCRIBE
categories; 
INSERT INTO categories (name, description) VALUES
('Alimentation','Dépenses liées aux courses, aux repas et aux boissons.'),
('Transport','Dépenses liées aux déplacements et aux moyens de transport.'),
('Logement','Dépenses liées au loyer, aux factures et à lentretien du logement.'),
('Santé','Dépenses liées aux soins médicaux, aux médicaments et aux consultations.'),
('Salaire','Revenus perçus dans le cadre dune activité professionnelle.'),
('Loisirs','Dépenses liées aux divertissements et aux activités de détente.');
SELECT * FROM categories;

INSERT INTO transactions (amount, description, type, transaction_date, category_id) VALUES
(250.00, 'Courses alimentaires', 'expense', '2026-10-02', 1),
(50.00, 'Ticket de train', 'expense', '2026-10-04', 2),
(1500.00, 'Loyer mensuel', 'expense', '2026-10-05', 3),
(5000.00, 'Salaire octobre', 'income', '2026-10-06', 5),
(85.00, 'Restaurant', 'expense', '2026-10-08', 1),
(30.00, 'Taxi', 'expense', '2026-10-10', 2),
(120.00, 'Facture eau', 'expense', '2026-10-15', 3),
(60.00, 'Petit déjeuner', 'expense', '2026-10-18', 1),
(200.00, 'Facture électricité', 'expense', '2026-10-22', 3),
(150.00, 'Abonnement transport', 'expense', '2026-10-25', 2),
(320.00, 'Courses alimentaires', 'expense', '2026-11-02', 1),
(1500.00, 'loyer mensuel', 'expense', '2026-11-05', 3),
(5000.00, 'Salaire novembre', 'income', '2026-11-06', 5),
(45.00, 'Taxi', 'expense', '2026-11-08', 2),
(110.00, 'Restaurant', 'expense', '2026-11-10', 1),
(250.00, 'Facture internet', 'expense', '2026-11-12', 3),
(80.00, 'Ticket de train', 'expense', '2026-11-15', 2),
(95.00, 'Courses alimentaires', 'expense', '2026-11-18', 1),
(500.00, 'Prime exceptionnelle', 'income', '2026-11-22', 5),
(180.00, 'Facture électricité', 'expense', '2026-11-26', 3),
(280.00, 'Courses alimentaires', 'expense', '2026-12-01', 1),
(1500.00, 'Loyer mensuel', 'expense', '2026-12-02', 3),
(5200.00, 'Salaire décembre', 'income', '2026-12-03', 5),
(40.00, 'Taxi', 'expense', '2026-12-04', 2),
(130.00, 'Restaurant', 'expense', '2026-12-05', 1),
(100.00, 'Facture eau', 'expense', '2026-12-07', 3),
(75.00, 'Ticket de train', 'expense', '2026-12-09', 2),
(160.00, 'Courses alimentaires', 'expense', '2026-12-11', 1),
(300.00, 'Prime de performance', 'income', '2026-12-13', 5),
(90.00, 'Cinéma', 'expense', '2026-12-15', 6);
SELECT COUNT(*) FROM transactions;
SELECT * FROM transactions WHERE id = 30;
UPDATE transactions
SET TYPE = 'income', description = 'Salaire'
WHERE id = 30;
SELECT * FROM transactions WHERE id = 1;
DELETE FROM transactions WHERE id = 1;

SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-12-01' AND '2026-12-15';
SELECT * FROM transactions WHERE type LIKE '%income%';
SELECT * FROM transactions WHERE type LIKE '%expense%';
SELECT* FROM transactions WHERE description LIKE '%loyer%';


SELECT * FROM transactions ORDER BY transaction_date;
SELECT * FROM transactions ORDER BY amount;
SELECT * FROM transactions ORDER BY transaction_date DESC;
SELECT * FROM transactions ORDER BY amount DESC;

SELECT * FROM transactions ORDER BY amount LIMIT 5;
SELECT * FROM transactions ORDER BY transaction_date LIMIT 5;
SELECT * FROM transactions ORDER BY transaction_date DESC LIMIT 5;
SELECT * FROM transactions ORDER BY amount DESC LIMIT 5;