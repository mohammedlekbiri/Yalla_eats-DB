-- 1- ERD des deux tables (restaurant et plat) : "https://drawsql.app/teams/mohammed-lekbiri/diagrams/yalla"


-- 2 - Lancement de docker :
--  - 'docker compose up' to CREATE and start services
--  - 'psql' is the postgresql command for running SQL queries



-- 3 - creation of yalla_eats database and restaurant and plat tables :

---- to CREATE yalla_eats_db : 
     CREATE DATABASE yalla_eats_db;
---- to CREATE restaurant table : 
      --- CREATE ENUM TYPE  :
      CREATE TYPE ouvert AS ENUM ('marocaine', 'italienne', 'streetfood', 'healthy','dessert');
      ALTER TYPE ouvert RENAME TO typecuisine; -- I tested it to change the name of the enum type 
      --- CREATE table :
      CREATE TABLE restaurant (
        id INT SERIAL PRIMARY KEY,
        nom VARCHAR(30) NOT NULL,
        pseudo_gerant VARCHAR(30) NOT NULL,
        type_cuisine typecuisine NOT NULL,
        ouvert BOOLEAN NOT NULL DEFAULT TRUE,
        date_inscription DATE                
      );
      --- forgot to set a default value to date_inscription column
      ALTER TABLE restaurant 
      ALTER COLUMN date_inscription SET DEFAULT CURRENT_DATE;


---- to CREATE plat table :
    --- to CREATE ENUM TYPE :
      CREATE TYPE categorie AS ENUM('Tajine', 'Couscous', 'Pastilla', 'Pizza', 'Burger', 'Salade', 'Dessert', 'Boisson');
    --- to CREATE the table :
      CREATE TABLE plat (
        id SERIAL PRIMARY KEY,
        nom VARCHAR(30) NOT NULL,
        categorie categorie NOT NULL,
        prix NUMERIC NOT NULL CHECK (prix > 0),
        temps_preparation INT NOT NULL CHECK (temps_preparation > 0),
        calories INT CHECK (calories > 0),
        nombres_commandes INT CHECK (nombres_commandes >= 0) DEFAULT 0,
        date_ajout DATE NOT NULL DEFAULT CURRENT_DATE,
        restaurant_id INT NOT NULL REFERENCES restaurant (id) ON DELETE CASCADE             
      );
      
---- to verifiy tables existance ( \dt )
---- to verifiy table plat ( \d plat )


