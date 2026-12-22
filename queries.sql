-- 01–10 | Query examples reconstructed from the presentation

-- 01. Pet names
SELECT PetName FROM VIRTUAL_PET ORDER BY PetName;

-- 02. Healthy pets
SELECT * FROM VIRTUAL_PET WHERE HealthStatus = 'Healthy';

-- 03. Username prefix
SELECT UserID, Username FROM USERINFO WHERE Username LIKE 'kingJan%';

-- 04. Most expensive visits first
SELECT HealthcareID, PetID, HealthcareCost
FROM HEALTHCARE
ORDER BY HealthcareCost DESC, HealthcareID;

-- 05. Healthy pets whose status matches at least one female pet
SELECT PetName, Gender, HealthStatus
FROM VIRTUAL_PET
WHERE HealthStatus = 'Healthy'
  AND HealthStatus = SOME (
      SELECT HealthStatus FROM VIRTUAL_PET WHERE Gender = 'Female'
  );

-- 06. Mean price per food type
SELECT AVG(FoodCost) AS AverageFoodCost FROM FOOD;

-- 07. Healthy pets selected via a subquery
SELECT * FROM VIRTUAL_PET
WHERE PetID IN (SELECT PetID FROM VIRTUAL_PET WHERE HealthStatus = 'Healthy');

-- 08. Habitat types
SELECT DISTINCT HabitatType FROM HABITAT ORDER BY HabitatType;

-- 09. Pet count by gender
SELECT Gender, COUNT(*) AS PetCount
FROM VIRTUAL_PET GROUP BY Gender ORDER BY Gender;

-- 10. Include pets without a food assignment
SELECT p.PetName, f.FoodName
FROM VIRTUAL_PET p
LEFT JOIN VIRTUAL_PETFOOD pf ON pf.PetID = p.PetID
LEFT JOIN FOOD f ON f.FoodID = pf.FoodID
ORDER BY p.PetID, f.FoodID;

-- 11. Adoption availability by centre
SELECT c.AdptCentreName, COUNT(p.PetID) AS AvailablePets
FROM ADOPTION_CENTRE c
LEFT JOIN VIRTUAL_PET p ON p.AdptCentreID = c.AdptCentreID AND p.UserID IS NULL
GROUP BY c.AdptCentreID, c.AdptCentreName
ORDER BY AvailablePets DESC, c.AdptCentreName;

-- 12. Spending and purchase count, including inactive accounts
WITH purchases AS (
    SELECT UserID, SUM(Quantity * UnitPrice) AS TotalSpent, COUNT(*) AS Orders
    FROM ECONOMY GROUP BY UserID
)
SELECT u.Username, COALESCE(p.Orders, 0) AS OrderCount,
       COALESCE(p.TotalSpent, 0) AS Spent
FROM USERINFO u LEFT JOIN purchases p ON u.UserID = p.UserID
ORDER BY Spent DESC, u.Username;

-- 13. Competition rank and number of achievements per pet
SELECT RANK() OVER (ORDER BY l.Score DESC) AS PetRank, p.PetName,
       l.Score, COUNT(a.AchievementID) AS AwardCount
FROM LEADERBOARD l JOIN VIRTUAL_PET p ON p.PetID = l.PetID
LEFT JOIN LEADERBOARD_ACHIEVEMENT a ON a.LeaderboardID = l.LeaderboardID
GROUP BY l.LeaderboardID, p.PetName, l.Score
ORDER BY PetRank, p.PetName;

-- 14. Pets with repeat healthcare visits
SELECT p.PetName, COUNT(*) AS Visits, SUM(h.HealthcareCost) AS Cost
FROM HEALTHCARE h JOIN VIRTUAL_PET p ON p.PetID = h.PetID
GROUP BY p.PetID, p.PetName
HAVING COUNT(*) > 1
ORDER BY Cost DESC;

-- 15. Health by habitat type
SELECT h.HabitatType, COUNT(*) AS Pets,
       SUM(CASE WHEN p.HealthStatus = 'Healthy' THEN 1 ELSE 0 END) AS HealthyPets
FROM HABITAT h JOIN VIRTUAL_PET p ON p.HabitatID = h.HabitatID
GROUP BY h.HabitatType ORDER BY h.HabitatType;

-- Optional exercise on the sample data. Run this whole block together.
SAVEPOINT inventory_demo;
UPDATE USER_ITEM SET ItemQuantity = ItemQuantity - 1 WHERE UserID = 1 AND ItemID = 1;
DELETE FROM USER_ITEM WHERE UserID = 1 AND ItemID = 2;
ROLLBACK TO inventory_demo;
