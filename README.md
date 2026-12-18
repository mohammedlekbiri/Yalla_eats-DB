# Yalla_eats-DB
# Yalla Eats — PostgreSQL Database

Yalla Eats is a restaurant meal-delivery database project. It models restaurants and their menus, then uses SQL to manage and query the data.

## Stack
- PostgreSQL 16
- Docker Compose
- `psql`

## Database model

A restaurant can offer zero or many dishes. Each dish belongs to exactly one restaurant (1:N).
ERD DIAGRAMM :  "https://github.com/user-attachments/assets/62050a35-6e90-47e1-b774-ed36fea78ba8" 

The `restaurant` table stores restaurant details. The `plat` table stores menu items and references `restaurant(id)` through `restaurant_id`. Deleting a restaurant cascades to its dishes.

## SQL scripts

| File | Purpose |
|---|---|
| `schema.sql` | Creates ENUM types, tables and constraints |
| `seed.sql` | Inserts sample restaurants and dishes |
| `crud.sql` | Demonstrates INSERT, UPDATE and DELETE |
| `queries.sql` | Filtering, sorting, aggregates and grouping |
| `bonus_jointures.sql` | JOIN examples |

## Run with Docker

Start PostgreSQL:

```bash
docker compose up -d
```

Create the project database:

```bash
docker compose exec postgres psql -U postgres -d postgres
```

```sql
CREATE DATABASE yalla_eats_db;
\q
```

Run the SQL scripts from the project directory, in this order:

```bash
docker compose exec -T postgres psql -U postgres -d yalla_eats_db < schema.sql
docker compose exec -T postgres psql -U postgres -d yalla_eats_db < seed.sql
docker compose exec -T postgres psql -U postgres -d yalla_eats_db < crud.sql
docker compose exec -T postgres psql -U postgres -d yalla_eats_db < queries.sql
docker compose exec -T postgres psql -U postgres -d yalla_eats_db < bonus_jointures.sql
```

Check the tables in `psql`:

```sql
\dt
\d restaurant
\d plat
```

## Notes

- Table names follow the SQL scripts: `restaurant` and `plat`.
- The dish-to-restaurant foreign key is `plat.restaurant_id`.
- The order counter column is named `nombres_commandes` in the supplied SQL.
- `crud.sql` changes the data; reset the database before rerunning it if you need a clean test.
