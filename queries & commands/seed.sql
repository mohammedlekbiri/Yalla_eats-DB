-- 1 - Insertion d'au moins 5 restaurants : un fermé, un sans plat et au moins 3 types de cuisine.
INSERT INTO restaurant (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Foo&Foo','mohammed','streetfood',DEFAULT,'2022-06-16');

INSERT INTO restaurant (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Twist','Sara','healthy',FALSE,'2019-02-19');

INSERT INTO restaurant (nom, pseudo_gerant, type_cuisine, date_inscription)
VALUES ('SaboreArte','Kamal','italienne','2023-05-24');

INSERT INTO restaurant (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Crusty','Layla','streetfood',FALSE,'2017-12-28');

INSERT INTO restaurant (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Osweet','Issam','dessert',TRUE,DEFAULT);

INSERT INTO restaurant (nom, pseudo_gerant, type_cuisine, ouvert, date_inscription)
VALUES ('Lbeldi','Said','marocaine',TRUE,'2018-08-01');

-- 2 - Inséretion d'au moins 20 plats : 5 catégories minimum, prix variés et dates réparties sur plusieurs mois.

INSERT INTO plat (nom, categorie, prix, temps_preparation, calories, nombres_commandes, date_ajout, restaurant_id) VALUES
('Tajine Viande Hachée', 'Tajine', 105.00, 35, 620, 52, '2022-08-12', 6),
('Salade César', 'Salade', 40.00, 85, 20, 80, '2026-01-15', 2),
('Pizza Margherita', 'Pizza', 55.00, 15, 700, 90, '2026-02-18', 3),
('Burger Classic', 'Burger', 45.00, 12, 780, 110, '2026-03-05', 4),
('Salade Nicoise', 'Salade', 40.00, 10, 350, 25, '2026-03-22', 2),
('Poulet crispy', 'Tajine', 65.00, 35, 620, 42, '2026-01-12', 1),
('Couscous agneau', 'Couscous', 90.00, 90, 620, 102, '2026-01-12', 6),
('Tiramissu', 'Dessert', 40.00, 25, 820, 20, '2024-01-12', 3),
('Tajine Poulet Citron', 'Tajine', 65.00, 35, 620, 42, '2026-01-12', 1),
('Tajine Kefta Oeufs', 'Tajine', 78.00, 30, 590, 64, '2026-04-03', 1),
('Couscous Sept Legumes', 'Couscous', 82.00, 75, 540, 88, '2026-04-14', 1),
('Salade Avocat Quinoa', 'Salade', 48.00, 12, 410, 47, '2026-05-02', 2),
('Salade Chevre Chaud', 'Salade', 52.00, 15, 490, 59, '2026-05-19', 2),
('Pizza Quatre Fromages', 'Pizza', 68.00, 18, 840, 73, '2026-06-08', 3),
('Pizza Diavola Piquante', 'Pizza', 72.00, 16, 790, 61, '2026-07-11', 3),
('Burger Double Bacon', 'Burger', 64.00, 15, 950, 125, '2026-08-04', 4),
('Burger Poulet Croustillant', 'Burger', 54.00, 14, 710, 83, '2026-09-17', 4),
('Couscous Tfaya Amandes', 'Couscous', 95.00, 85, 760, 94, '2026-10-10', 1),
('Panna Cotta Fruits Rouges', 'Dessert', 36.00, 20, 390, 53, '2026-10-25', 3),
('Fondant Chocolat Coeur', 'Dessert', 44.00, 18, 640, 112, '2026-11-14', 4);
