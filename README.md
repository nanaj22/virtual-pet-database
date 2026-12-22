# Virtual Pet Ecosystem

Oracle SQL database for a virtual pet simulation. The schema tracks adoption, habitats, pet care, inventory, purchases and rewards across 18 tables.

## Project background

This is a portfolio reconstruction of a 2023 university group project. I worked on the entity relationship diagram and database tables. The revised schema follows the surviving SQL script, diagram and presentation. The sample records and additional queries are new.

## Entity relationship diagram

The revised Chen diagram uses underlined keys and (minimum, maximum) cardinalities. A player may own several pets. A pet has zero or one current owner.

Four relationships map to separate SQL tables. `owns` maps to `USER_ITEM`, `eats` to `VIRTUAL_PETFOOD`, `earned on` to `LEADERBOARD_ACHIEVEMENT` and `bond` to `PETRELATIONSHIP`. The inset shows the two roles of the same pet entity.

![Revised Virtual Pet Ecosystem entity relationship diagram](erd.png)

[Open the full diagram](erd.png) · [Normalisation and design decisions](normalisation.md)

## SQL scripts

Run the scripts in order in an empty Oracle schema. The table creation script is intended for a single run.

| Script | Contents |
|---|---|
| [schema.sql](schema.sql) | Tables, primary keys, foreign keys and integrity constraints |
| [sample_data.sql](sample_data.sql) | 113 fictional records with at least five per table |
| [queries.sql](queries.sql) | 10 reconstructed examples, 5 additional queries and a reversible inventory exercise |

Queries 1–15 are read-only. Run the optional update and delete example as one block with autocommit off. The final rollback restores the inventory.

## Sample results

| Query | Result |
|---|---|
| 11 · Adoption | Daisy and Fern each have one available pet. The other three centres have none. |
| 12 · Purchases | Two players spent 22 coins each. One placed three orders and the other placed two. |
| 13 · Leaderboard | Boba and Pip share first place with 150 points each. |
| 14 · Healthcare | Mochi had two visits costing 65 coins in total. |

## Validation

The schema, seed data, queries and rollback were checked in SQLite with foreign keys enabled. The local test used ISO date strings and replaced `= SOME` with `IN` for query 5. The supplied scripts retain Oracle syntax. Native Oracle execution is unverified.
