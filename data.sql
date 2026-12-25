-- Active: 1798110473084@@127.0.0.1@3306
INSERT INTO users (full_name, email, password_hash)
VALUES
('ahmed Amrani', 'ahmed@example.com', 'test_hash_1'),
('Sara Alaoui', 'sara@example.com', 'test_hash_2'),
('Youssef Bennani', 'youssef@example.com', 'test_hash_3'),
('Salma Idrissi', 'salma@example.com', 'test_hash_4');
SELECT * FROM users; 
INSERT INTO categories (name, description) VALUES   -- we use it to insert and add data into a table and into the chosen columns
('Alimentation','Dépenses liées aux courses, aux repas et aux boissons.'),
('Transport','Dépenses liées aux déplacements et aux moyens de transport.'),
('Logement','Dépenses liées au loyer, aux factures et à lentretien du logement.'),
('Santé','Dépenses liées aux soins médicaux, aux médicaments et aux consultations.'),
('Salaire','Revenus perçus dans le cadre dune activité professionnelle.'),
('Loisirs','Dépenses liées aux divertissements et aux activités de détente.');
SELECT * FROM categories;    -- we use it to display a table with all its rows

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
SELECT COUNT(*) FROM transactions;  -- so we can count the total number of transactions

UPDATE transactions  -- updating the transaction and changing the type to income and description to salaire
SET TYPE = 'income', description = 'Salaire'
WHERE id = 30;

DELETE FROM transactions WHERE id = 1;   -- delete the transaction with ID 1
