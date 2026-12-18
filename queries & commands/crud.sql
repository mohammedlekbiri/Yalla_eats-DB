-- 1- Ajout d'un plat à un restaurant :
  
INSERT INTO plat (nom, categorie, prix, temps_preparation, calories, nombres_commandes, date_ajout, restaurant_id) VALUES
('Salade à pois chiche', 'Salade', 20.00, 15, 150, 20, '2026-05-23',(SELECT id FROM restaurant WHERE nom = 'Twist'));

--- afficher la table plat après insertion :

SELECT * FROM plat ;

-- 2- Augmentation de nombres de commandes d'un plat de 1 :

UPDATE plat SET nombres_commandes = nombres_commandes + 1 WHERE id = 1; 

-- view the plat table after inserting an item
    SELECT * FROM plat ;    -- we notice that the UPDATED item changed it's physical position

---- to get ordered records   
SELECT * FROM plat ORDER BY id;

-- 3- Supression d'un plat

DELETE FROM plat WHERE id = 5;

--- view item after
SELECT * FROM plat WHERE id = 5;   




