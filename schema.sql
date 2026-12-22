-- Oracle SQL | Run once in an empty schema.

CREATE TABLE USERINFO (
    UserID                  NUMBER(8) NOT NULL,
    Username                VARCHAR2(40) NOT NULL UNIQUE,
    Email_address           VARCHAR2(128) NOT NULL UNIQUE,
    Registration_date       DATE NOT NULL,
    PRIMARY KEY (UserID)
);

CREATE TABLE ADOPTION_CENTRE (
    AdptCentreID            NUMBER(8) NOT NULL,
    AdptCentreName          VARCHAR2(50) NOT NULL UNIQUE,
    AdptCentreLocation      VARCHAR2(60) NOT NULL,
    PRIMARY KEY (AdptCentreID)
);

CREATE TABLE BREEDING_CENTRE (
    BrdCentreID             NUMBER(8) NOT NULL,
    BrdCentreName           VARCHAR2(50) NOT NULL UNIQUE,
    BrdCentreLocation       VARCHAR2(60) NOT NULL,
    PRIMARY KEY (BrdCentreID)
);

CREATE TABLE HABITAT (
    HabitatID               NUMBER(8) NOT NULL,
    HabitatType             VARCHAR2(40) NOT NULL,
    HabitatSize             NUMBER(10,2) NOT NULL,
    WeatherType             VARCHAR2(30) NOT NULL,
    PRIMARY KEY (HabitatID),
    CHECK (HabitatSize > 0)
);

CREATE TABLE SEASON (
    SeasonID                NUMBER(8) NOT NULL,
    HabitatID               NUMBER(8) NOT NULL REFERENCES HABITAT (HabitatID),
    SeasonName              VARCHAR2(30) NOT NULL,
    SeasonTemperature       NUMBER(5,1) NOT NULL,
    SeasonCondition         VARCHAR2(40) NOT NULL,
    SeasonIcon              VARCHAR2(40),
    PRIMARY KEY (SeasonID),
    UNIQUE (HabitatID, SeasonName)
);

CREATE TABLE CONSERVATION_STATUS (
    StatusID                NUMBER(8) NOT NULL,
    HabitatID               NUMBER(8) NOT NULL REFERENCES HABITAT (HabitatID),
    Threat                  VARCHAR2(60) NOT NULL,
    StatusLevel             VARCHAR2(30) NOT NULL,
    PRIMARY KEY (StatusID)
);

CREATE TABLE VIRTUAL_PET (
    PetID                   NUMBER(8) NOT NULL,
    UserID                  NUMBER(8) REFERENCES USERINFO (UserID),
    PetName                 VARCHAR2(40) NOT NULL,
    Gender                  VARCHAR2(12) NOT NULL,
    HealthStatus            VARCHAR2(25) NOT NULL,
    HabitatID               NUMBER(8) NOT NULL REFERENCES HABITAT (HabitatID),
    AdptCentreID            NUMBER(8) NOT NULL REFERENCES ADOPTION_CENTRE (AdptCentreID),
    BrdCentreID             NUMBER(8) REFERENCES BREEDING_CENTRE (BrdCentreID),
    PRIMARY KEY (PetID)
);

CREATE TABLE PETRELATIONSHIP (
    Pet1ID                  NUMBER(8) NOT NULL REFERENCES VIRTUAL_PET (PetID),
    Pet2ID                  NUMBER(8) NOT NULL REFERENCES VIRTUAL_PET (PetID),
    RelationshipType        VARCHAR2(30) NOT NULL,
    BondLevel               NUMBER(6) NOT NULL,
    PRIMARY KEY (Pet1ID, Pet2ID),
    CHECK (Pet1ID < Pet2ID),
    CHECK (BondLevel BETWEEN 0 AND 10)
);

CREATE TABLE HEALTHCARE (
    HealthcareID            NUMBER(8) NOT NULL,
    PetID                   NUMBER(8) NOT NULL REFERENCES VIRTUAL_PET (PetID),
    HealthcareDateVisit     DATE NOT NULL,
    HealthcareCost          NUMBER(10,2) NOT NULL,
    PRIMARY KEY (HealthcareID),
    CHECK (HealthcareCost >= 0)
);

CREATE TABLE FOOD (
    FoodID                  NUMBER(8) NOT NULL,
    FoodName                VARCHAR2(50) NOT NULL UNIQUE,
    FoodQuantity            NUMBER(6) NOT NULL,
    FoodCost                NUMBER(10,2) NOT NULL,
    PRIMARY KEY (FoodID),
    CHECK (FoodQuantity >= 0),
    CHECK (FoodCost >= 0)
);

CREATE TABLE VIRTUAL_PETFOOD (
    PetID                   NUMBER(8) NOT NULL REFERENCES VIRTUAL_PET (PetID),
    FoodID                  NUMBER(8) NOT NULL REFERENCES FOOD (FoodID),
    PRIMARY KEY (PetID, FoodID)
);

CREATE TABLE ITEM (
    ItemID                  NUMBER(8) NOT NULL,
    ItemName                VARCHAR2(40) NOT NULL UNIQUE,
    ItemDescription         VARCHAR2(80) NOT NULL,
    PRIMARY KEY (ItemID)
);

CREATE TABLE USER_ITEM (
    UserID                  NUMBER(8) NOT NULL REFERENCES USERINFO (UserID),
    ItemID                  NUMBER(8) NOT NULL REFERENCES ITEM (ItemID),
    ItemQuantity            NUMBER(6) NOT NULL,
    PRIMARY KEY (UserID, ItemID),
    CHECK (ItemQuantity > 0)
);

CREATE TABLE ECONOMY (
    TransactionID           NUMBER(8) NOT NULL,
    UserID                  NUMBER(8) NOT NULL REFERENCES USERINFO (UserID),
    ItemID                  NUMBER(8) NOT NULL REFERENCES ITEM (ItemID),
    TransactionTime         TIMESTAMP NOT NULL,
    Quantity                NUMBER(6) NOT NULL,
    UnitPrice               NUMBER(10,2) NOT NULL,
    PRIMARY KEY (TransactionID),
    CHECK (Quantity > 0),
    CHECK (UnitPrice >= 0)
);

CREATE TABLE ACTIVITY (
    ActivityID              NUMBER(8) NOT NULL,
    ItemID                  NUMBER(8) NOT NULL REFERENCES ITEM (ItemID),
    ActivityName            VARCHAR2(50) NOT NULL UNIQUE,
    DurationMinutes         NUMBER(6) NOT NULL,
    ActivityPoint           NUMBER(6) NOT NULL,
    PRIMARY KEY (ActivityID),
    CHECK (DurationMinutes > 0),
    CHECK (ActivityPoint >= 0)
);

CREATE TABLE ACHIEVEMENT (
    AchievementID           NUMBER(8) NOT NULL,
    ActivityID              NUMBER(8) NOT NULL UNIQUE REFERENCES ACTIVITY (ActivityID),
    AchievementName         VARCHAR2(50) NOT NULL UNIQUE,
    AchievementPoint        NUMBER(6) NOT NULL,
    AchievementIcon         VARCHAR2(40),
    AchievementDescription  VARCHAR2(100) NOT NULL,
    PRIMARY KEY (AchievementID),
    CHECK (AchievementPoint >= 0)
);

CREATE TABLE LEADERBOARD (
    LeaderboardID           NUMBER(8) NOT NULL,
    PetID                   NUMBER(8) NOT NULL UNIQUE REFERENCES VIRTUAL_PET (PetID),
    Score                   NUMBER(6) NOT NULL,
    PRIMARY KEY (LeaderboardID),
    CHECK (Score >= 0)
);

CREATE TABLE LEADERBOARD_ACHIEVEMENT (
    LeaderboardID           NUMBER(8) NOT NULL REFERENCES LEADERBOARD (LeaderboardID),
    AchievementID           NUMBER(8) NOT NULL REFERENCES ACHIEVEMENT (AchievementID),
    PRIMARY KEY (LeaderboardID, AchievementID)
);
