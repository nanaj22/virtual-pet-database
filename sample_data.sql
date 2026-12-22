-- Fictional records. Prices and costs use in-game coins.
-- USERINFO
INSERT INTO USERINFO (UserID, Username, Email_address, Registration_date)
VALUES (1, 'kingJan', 'kingJan@example.com', DATE '2023-09-01');
INSERT INTO USERINFO (UserID, Username, Email_address, Registration_date)
VALUES (2, 'moonbeam', 'moonbeam@example.com', DATE '2023-09-02');
INSERT INTO USERINFO (UserID, Username, Email_address, Registration_date)
VALUES (3, 'pip', 'pip@example.com', DATE '2023-09-03');
INSERT INTO USERINFO (UserID, Username, Email_address, Registration_date)
VALUES (4, 'cocoa', 'cocoa@example.com', DATE '2023-09-04');
INSERT INTO USERINFO (UserID, Username, Email_address, Registration_date)
VALUES (5, 'kingJan2', 'kingJan2@example.com', DATE '2023-09-05');
INSERT INTO USERINFO (UserID, Username, Email_address, Registration_date)
VALUES (6, 'mint', 'mint@example.com', DATE '2023-09-06');

-- ADOPTION_CENTRE
INSERT INTO ADOPTION_CENTRE (AdptCentreID, AdptCentreName, AdptCentreLocation)
VALUES (1, 'Willow', 'Miri');
INSERT INTO ADOPTION_CENTRE (AdptCentreID, AdptCentreName, AdptCentreLocation)
VALUES (2, 'Fern', 'Kuching');
INSERT INTO ADOPTION_CENTRE (AdptCentreID, AdptCentreName, AdptCentreLocation)
VALUES (3, 'Bamboo', 'Sibu');
INSERT INTO ADOPTION_CENTRE (AdptCentreID, AdptCentreName, AdptCentreLocation)
VALUES (4, 'Acorn', 'Bintulu');
INSERT INTO ADOPTION_CENTRE (AdptCentreID, AdptCentreName, AdptCentreLocation)
VALUES (5, 'Daisy', 'Limbang');

-- BREEDING_CENTRE
INSERT INTO BREEDING_CENTRE (BrdCentreID, BrdCentreName, BrdCentreLocation)
VALUES (1, 'Pebble', 'Sibu');
INSERT INTO BREEDING_CENTRE (BrdCentreID, BrdCentreName, BrdCentreLocation)
VALUES (2, 'Reed', 'Miri');
INSERT INTO BREEDING_CENTRE (BrdCentreID, BrdCentreName, BrdCentreLocation)
VALUES (3, 'Brook', 'Kuching');
INSERT INTO BREEDING_CENTRE (BrdCentreID, BrdCentreName, BrdCentreLocation)
VALUES (4, 'Clover', 'Bintulu');
INSERT INTO BREEDING_CENTRE (BrdCentreID, BrdCentreName, BrdCentreLocation)
VALUES (5, 'Birch', 'Kapit');

-- HABITAT
INSERT INTO HABITAT (HabitatID, HabitatType, HabitatSize, WeatherType)
VALUES (1, 'Forest', 80, 'Rainy');
INSERT INTO HABITAT (HabitatID, HabitatType, HabitatSize, WeatherType)
VALUES (2, 'Coast', 60, 'Windy');
INSERT INTO HABITAT (HabitatID, HabitatType, HabitatSize, WeatherType)
VALUES (3, 'Wetland', 45, 'Humid');
INSERT INTO HABITAT (HabitatID, HabitatType, HabitatSize, WeatherType)
VALUES (4, 'Forest', 90, 'Cloudy');
INSERT INTO HABITAT (HabitatID, HabitatType, HabitatSize, WeatherType)
VALUES (5, 'Meadow', 120, 'Sunny');

-- SEASON
INSERT INTO SEASON (SeasonID, HabitatID, SeasonName, SeasonTemperature, SeasonCondition, SeasonIcon)
VALUES (1, 1, 'Summer', 27, 'Showers', 'rain');
INSERT INTO SEASON (SeasonID, HabitatID, SeasonName, SeasonTemperature, SeasonCondition, SeasonIcon)
VALUES (2, 2, 'Summer', 30, 'Breeze', 'wind');
INSERT INTO SEASON (SeasonID, HabitatID, SeasonName, SeasonTemperature, SeasonCondition, SeasonIcon)
VALUES (3, 3, 'Summer', 28, 'Fog', 'mist');
INSERT INTO SEASON (SeasonID, HabitatID, SeasonName, SeasonTemperature, SeasonCondition, SeasonIcon)
VALUES (4, 4, 'Summer', 25, 'Overcast', 'cloud');
INSERT INTO SEASON (SeasonID, HabitatID, SeasonName, SeasonTemperature, SeasonCondition, SeasonIcon)
VALUES (5, 5, 'Summer', 32, 'Clear', 'sun');
INSERT INTO SEASON (SeasonID, HabitatID, SeasonName, SeasonTemperature, SeasonCondition, SeasonIcon)
VALUES (6, 1, 'Winter', 16, 'Cold', 'snow');

-- CONSERVATION_STATUS
INSERT INTO CONSERVATION_STATUS (StatusID, HabitatID, Threat, StatusLevel)
VALUES (1, 1, 'Logging', 'High');
INSERT INTO CONSERVATION_STATUS (StatusID, HabitatID, Threat, StatusLevel)
VALUES (2, 2, 'Erosion', 'Moderate');
INSERT INTO CONSERVATION_STATUS (StatusID, HabitatID, Threat, StatusLevel)
VALUES (3, 3, 'Water pollution', 'High');
INSERT INTO CONSERVATION_STATUS (StatusID, HabitatID, Threat, StatusLevel)
VALUES (4, 4, 'Fire', 'Low');
INSERT INTO CONSERVATION_STATUS (StatusID, HabitatID, Threat, StatusLevel)
VALUES (5, 5, 'Invasive plants', 'Moderate');

-- VIRTUAL_PET
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (1, 1, 'Pip', 'Female', 'Healthy', 1, 1, 1);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (2, 1, 'Mochi', 'Male', 'Recovering', 1, 1, 2);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (3, 2, 'Boba', 'Male', 'Healthy', 2, 2, 2);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (4, 3, 'Tofu', 'Female', 'Healthy', 3, 3, 3);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (5, 4, 'Maple', 'Female', 'Recovering', 4, 4, 4);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (6, 5, 'Bean', 'Male', 'Healthy', 5, 5, 5);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (7, NULL, 'Miso', 'Female', 'Healthy', 2, 2, NULL);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (8, 2, 'Luna', 'Female', 'Healthy', 3, 3, 1);
INSERT INTO VIRTUAL_PET (PetID, UserID, PetName, Gender, HealthStatus, HabitatID, AdptCentreID, BrdCentreID)
VALUES (9, NULL, 'Kiwi', 'Male', 'Healthy', 5, 5, 4);

-- PETRELATIONSHIP
INSERT INTO PETRELATIONSHIP (Pet1ID, Pet2ID, RelationshipType, BondLevel)
VALUES (1, 2, 'Friends', 8);
INSERT INTO PETRELATIONSHIP (Pet1ID, Pet2ID, RelationshipType, BondLevel)
VALUES (3, 7, 'Friends', 5);
INSERT INTO PETRELATIONSHIP (Pet1ID, Pet2ID, RelationshipType, BondLevel)
VALUES (4, 8, 'Rivals', 2);
INSERT INTO PETRELATIONSHIP (Pet1ID, Pet2ID, RelationshipType, BondLevel)
VALUES (6, 9, 'Friends', 6);
INSERT INTO PETRELATIONSHIP (Pet1ID, Pet2ID, RelationshipType, BondLevel)
VALUES (1, 5, 'Friends', 4);

-- HEALTHCARE
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (1, 1, DATE '2023-11-01', 10);
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (2, 2, DATE '2023-11-02', 40);
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (3, 3, DATE '2023-11-03', 20);
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (4, 2, DATE '2023-11-04', 25);
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (5, 5, DATE '2023-11-05', 50);
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (6, 4, DATE '2023-11-06', 15);
INSERT INTO HEALTHCARE (HealthcareID, PetID, HealthcareDateVisit, HealthcareCost)
VALUES (7, 8, DATE '2023-11-07', 30);

-- FOOD
INSERT INTO FOOD (FoodID, FoodName, FoodQuantity, FoodCost)
VALUES (1, 'Apple', 30, 2);
INSERT INTO FOOD (FoodID, FoodName, FoodQuantity, FoodCost)
VALUES (2, 'Seeds', 70, 1);
INSERT INTO FOOD (FoodID, FoodName, FoodQuantity, FoodCost)
VALUES (3, 'Carrot', 40, 3);
INSERT INTO FOOD (FoodID, FoodName, FoodQuantity, FoodCost)
VALUES (4, 'Berries', 20, 4);
INSERT INTO FOOD (FoodID, FoodName, FoodQuantity, FoodCost)
VALUES (5, 'Kibble', 55, 5);

-- VIRTUAL_PETFOOD
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (1, 1);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (1, 2);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (2, 3);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (3, 1);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (4, 2);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (5, 3);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (6, 4);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (7, 5);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (8, 1);
INSERT INTO VIRTUAL_PETFOOD (PetID, FoodID)
VALUES (8, 5);

-- ITEM
INSERT INTO ITEM (ItemID, ItemName, ItemDescription)
VALUES (1, 'Ball', 'Outdoor play');
INSERT INTO ITEM (ItemID, ItemName, ItemDescription)
VALUES (2, 'Comb', 'Grooming');
INSERT INTO ITEM (ItemID, ItemName, ItemDescription)
VALUES (3, 'Bell', 'Training');
INSERT INTO ITEM (ItemID, ItemName, ItemDescription)
VALUES (4, 'Tunnel', 'Agility');
INSERT INTO ITEM (ItemID, ItemName, ItemDescription)
VALUES (5, 'Blanket', 'Rest');

-- USER_ITEM
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (1, 1, 3);
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (1, 2, 1);
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (2, 1, 2);
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (3, 3, 1);
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (4, 4, 1);
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (5, 5, 2);
INSERT INTO USER_ITEM (UserID, ItemID, ItemQuantity)
VALUES (5, 2, 1);

-- ECONOMY
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (1, 1, 1, TIMESTAMP '2023-10-01 10:15:00', 2, 5);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (2, 1, 1, TIMESTAMP '2023-10-02 10:15:00', 1, 4);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (3, 1, 2, TIMESTAMP '2023-10-03 10:15:00', 1, 8);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (4, 2, 1, TIMESTAMP '2023-10-04 10:15:00', 2, 5);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (5, 3, 3, TIMESTAMP '2023-10-05 10:15:00', 1, 6);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (6, 4, 4, TIMESTAMP '2023-10-06 10:15:00', 1, 16);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (7, 5, 5, TIMESTAMP '2023-10-07 10:15:00', 2, 7);
INSERT INTO ECONOMY (TransactionID, UserID, ItemID, TransactionTime, Quantity, UnitPrice)
VALUES (8, 5, 2, TIMESTAMP '2023-10-08 10:15:00', 1, 8);

-- ACTIVITY
INSERT INTO ACTIVITY (ActivityID, ItemID, ActivityName, DurationMinutes, ActivityPoint)
VALUES (1, 1, 'Fetch', 15, 10);
INSERT INTO ACTIVITY (ActivityID, ItemID, ActivityName, DurationMinutes, ActivityPoint)
VALUES (2, 2, 'Groom', 10, 5);
INSERT INTO ACTIVITY (ActivityID, ItemID, ActivityName, DurationMinutes, ActivityPoint)
VALUES (3, 3, 'Recall', 5, 5);
INSERT INTO ACTIVITY (ActivityID, ItemID, ActivityName, DurationMinutes, ActivityPoint)
VALUES (4, 4, 'Obstacle course', 20, 15);
INSERT INTO ACTIVITY (ActivityID, ItemID, ActivityName, DurationMinutes, ActivityPoint)
VALUES (5, 5, 'Rest', 30, 5);

-- ACHIEVEMENT
INSERT INTO ACHIEVEMENT (AchievementID, ActivityID, AchievementName, AchievementPoint, AchievementIcon, AchievementDescription)
VALUES (1, 1, 'Fast paws', 10, 'paw', 'Complete ten fetch rounds');
INSERT INTO ACHIEVEMENT (AchievementID, ActivityID, AchievementName, AchievementPoint, AchievementIcon, AchievementDescription)
VALUES (2, 2, 'Glossy coat', 20, 'comb', 'Complete five grooming sessions');
INSERT INTO ACHIEVEMENT (AchievementID, ActivityID, AchievementName, AchievementPoint, AchievementIcon, AchievementDescription)
VALUES (3, 3, 'Good listener', 30, 'ear', 'Complete three recall sessions');
INSERT INTO ACHIEVEMENT (AchievementID, ActivityID, AchievementName, AchievementPoint, AchievementIcon, AchievementDescription)
VALUES (4, 4, 'Agility star', 40, 'star', 'Complete a full course');
INSERT INTO ACHIEVEMENT (AchievementID, ActivityID, AchievementName, AchievementPoint, AchievementIcon, AchievementDescription)
VALUES (5, 5, 'Sleepyhead', 50, 'moon', 'Complete a full rest');

-- LEADERBOARD
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (1, 1, 150);
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (2, 2, 90);
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (3, 3, 150);
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (4, 4, 120);
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (5, 5, 80);
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (6, 6, 45);
INSERT INTO LEADERBOARD (LeaderboardID, PetID, Score)
VALUES (7, 8, 115);

-- LEADERBOARD_ACHIEVEMENT
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (1, 1);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (1, 2);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (2, 2);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (3, 3);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (4, 4);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (5, 5);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (6, 1);
INSERT INTO LEADERBOARD_ACHIEVEMENT (LeaderboardID, AchievementID)
VALUES (7, 3);

COMMIT;
