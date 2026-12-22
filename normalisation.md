# Database Normalisation

## 1NF — First Normal Form

A player can own several items. I used one row for each item in a player's inventory so that **each field holds a single value**.

| UserID | Username | ItemID | ItemName | ItemQuantity |
|---:|---|---:|---|---:|
| 1 | kingJan | 1 | Ball | 3 |
| 1 | kingJan | 2 | Comb | 1 |
| 2 | moonbeam | 1 | Ball | 2 |

**Composite primary key** — `(UserID, ItemID)`

Neither ID is unique on its own. The first two rows have the same player, while the first and third rows have the same item.

## 2NF — Second Normal Form

The inventory above still has **partial dependencies**. For example, changing the name of item 1 would require updating both rows that contain the ball.

| Functional dependency | Table |
|---|---|
| `UserID → Username` | `USERINFO` |
| `ItemID → ItemName` | `ITEM` |
| `(UserID, ItemID) → ItemQuantity` | `USER_ITEM` |

I moved `ItemQuantity` from `ITEM` to `USER_ITEM`. Player 1 owns three balls and player 2 owns two. The quantity depends on **both IDs**.

In `USER_ITEM`, each ID is also a foreign key. The composite primary key prevents duplicate entries for the same player and item.

## 3NF — Third Normal Form

For the pet records, storing the adoption centre's name and location in `VIRTUAL_PET` would introduce a **transitive dependency**.

`PetID → AdptCentreID → AdptCentreName, AdptCentreLocation`

| Table | Relevant attributes |
|---|---|
| `VIRTUAL_PET` | **PetID (PK)**, PetName, AdptCentreID (FK) |
| `ADOPTION_CENTRE` | **AdptCentreID (PK)**, AdptCentreName, AdptCentreLocation |

Pip and Mochi are both registered at Willow in Miri. If Willow moves, only one row in `ADOPTION_CENTRE` needs updating.

## Other key constraints

- **Pet ownership** — `VIRTUAL_PET.UserID` can be null while a pet is available for adoption.
- **Pet relationships** — `CHECK (Pet1ID < Pet2ID)` prevents self-links. Together with the composite key, it also prevents recording the same pair twice in reverse order.
- **Leaderboard** — `PetID` is unique. Query 13 calculates each pet's rank from its score using `RANK()`.
