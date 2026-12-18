-- Niveau 1 : Lire
 --- Afficher de tous les plats.
SELECT * FROM plat;
-- Afficher le nom et le prix des plats.
SELECT nom, prix FROM plat;
--  Afficher les restaurants et leur type de cuisine.
SELECT nom, type_cuisine FROM restaurant;
-- Afficher les catégories sans doublons.
SELECT DISTINCT categorie FROM plat;


-- Niveau 2 : Filtrer
-- Afficher les desserts.
SELECT * FROM plat WHERE categorie = 'Dessert' ;
-- Afficher les plats du restaurant n°2.
SELECT * FROM plat WHERE restaurant_id = 2 ;
-- Afficher les plats nécessitant plus de 45 minutes.
SELECT * FROM plat WHERE temps_preparation >= 45;
-- Afficher les plats entre 30 et 80 DH.
SELECT * FROM plat WHERE prix < 80 AND prix > 30;
--  Rechercher les plats contenant « poulet » dans leur nom.
SELECT * FROM plat WHERE nom ILIKE '%poulet%';
-- Afficher les Tajines, Couscous et Pastillas en une requête.
SELECT * FROM plat WHERE categorie = 'Tajine' OR categorie='Couscous' OR categorie='Pastilla';
SELECT * FROM plat WHERE categorie IN ('Tajine','Couscous','Pastilla');
-- Afficher les restaurants fermés de type healthy.
SELECT * FROM restaurant WHERE ouvert = FALSE AND type_cuisine = 'healthy';
-- Niveau 3 — Trier et limiter
-- Trier les plats du plus récent au plus ancien.
SELECT * FROM plat ORDER BY date_ajout DESC ;
-- Afficher le Top 5 des plats les plus commandés.
SELECT * FROM plat ORDER BY nombres_commandes DESC LIMIT 5;
-- Afficher les 3 plats les moins chers.
SELECT * FROM plat ORDER BY prix LIMIT 3;
-- Trier par catégorie, puis par nom.
SELECT * FROM plat ORDER BY categorie::text,nom ;
-- Afficher les 10 derniers plats ajoutés.
SELECT * FROM plat ORDER BY id DESC LIMIT 10;


-- Niveau 4 — Calculer
-- Compter le nombre total de plats.
SELECT COUNT(*) AS total_plats FROM plat;
-- Calculer le prix moyen avec 2 décimales.
SELECT ROUND(AVG(prix),2) AS moyenne_plats FROM plat;
-- Afficher le prix minimum et maximum.
SELECT MIN(prix) AS minimum_prix,MAX(prix) AS maximum_prix FROM plat;
-- Calculer le nombre total de commandes.
SELECT SUM(nombres_commandes) FROM plat;
-- Calculer le temps total de préparation en heures.
SELECT SUM(temps_preparation) * INTERVAL '1 minute' AS total_temps FROM plat;
-- Compter les plats du restaurant n°1.
SELECT COUNT(*) FILTER( WHERE restaurant_id = 1) FROM plat ;
-- Niveau 5 — Regrouper
-- Compter les plats par catégorie.
SELECT categorie, COUNT(*) FROM plat GROUP BY categorie;
-- Calculer les commandes par catégorie, de la plus à la moins commandée.
SELECT categorie, SUM(nombres_commandes) FROM plat GROUP BY categorie;
-- Afficher les catégories contenant au moins 3 plats.
SELECT categorie, COUNT(*) AS count_item FROM plat GROUP BY categorie HAVING COUNT(*) >= 3  ;
-- Compter les plats par restaurant.
SELECT r.id,r.nom,(SELECT COUNT(*) FROM plat p  WHERE p.restaurant_id = r.id ) AS count_item FROM restaurant r   ;
-- Afficher les restaurants proposant au moins 5 plats.
SELECT id, nom FROM restaurant WHERE id IN (SELECT restaurant_id FROM plat GROUP BY restaurant_id HAVING COUNT(*) >= 5);