This is for Lab 2 - SQL Stored Procedures and Cursors
Please note, this assignment and the contents in this README file were manually typed by me.
This has all my steps/assumptions that showcase my learning.

STEPS I FOLLOWED:
1. Made sure MySQL server is running
2. Opened MySQL Workbench
3. Created a new Database RahulChandLab2Assignment
4. Ensured I was using RahulChandLab2Assignment, for the Table Creation & Insertion Scripts
5. Created the Shows, Subscribers, & WatchHistory Tables
6. Inserted records into the Shows, Subscribers, & WatchHistory tables

THIS IS THE SCRIPT I USED FOR THE ABOVE STEPS:

CREATE DATABASE IF NOT EXISTS RahulChandLab2Assignment;

USE RahulChandLab2Assignment;

-- Creating Tables
-- Creating the Shows table, holds records of all the shows hosted
CREATE TABLE Shows (
	ShowID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    ReleaseYear INT
);

-- Creating the Subscribers Table, holds records of all subscribers
CREATE TABLE Subscribers (
	SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(100),
    SubscriptionDate DATE
);

-- Creating the Subscription History Table,
-- Holds records of each subscriber and the show they are subscribed to
-- NOTE: WatchTime is the duration of how long the Subscriber has been subscribed to a show
-- ShowID, SubscriberID are Foreign Keys, since they hold the reference to their respective tables
CREATE TABLE WatchHistory (
	HistoryID INT PRIMARY KEY,
    ShowID INT,
    SubscriberID INT,
    WatchTime INT,
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);

-- Inserting records into Shows table, I chose some of my favourite shows
INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES
(1, 'Breaking Bad', 'Crime', 2008),
(2, 'Good Doctor', 'Drama', 2017),
(3, 'Marvel''s Agents of S.H.I.E.L.D.', 'Action', 2013),
(4, 'Loki', 'Sci-Fi', 2021),
(5, 'WandaVision', 'Sci-Fi', 2021),
(6, 'House MD', 'Drama', 2004),
(7, 'Lucifer', 'Fantasy', 2016),
(8, 'The Big Bang Theory', 'Comedy', 2007),
(9, 'Friends', 'Comedy', 1994),
(10, 'Better Call Saul', 'Crime', 2015);

INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES
(1, 'Emily Clark', '2023-01-10'),
(2, 'Chris Adams', '2023-02-15'),
(3, 'Jordan Smith', '2023-03-05'),
(4, 'Sophia Turner', '2023-04-12'),
(5, 'Michael Lee', '2023-05-20');

INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID, WatchTime) VALUES
(1, 1, 1, 100),
(2, 1, 2, 45),
(3, 2, 3, 80),
(4, 2, 4, 60),
(5, 3, 5, 30),
(6, 4, 7, 120),
(7, 5, 9, 90);

------------------------------------------------------------------------------

FOR QUESTION 1 (q1.sql):
1. Created a Stored Procedure that uses a Cursor to iterate over the Subscribers and print their names
2. The Stored Procedure is ListAllSubscribers()
3. To ensure the Stored Procedure is working, I called the Stored Procedure

THIS WAS THE SCRIPT I RAN:

USE RahulChandLab2Assignment;
CALL ListAllSubscribers();

------------------------------------------------------------------------------

FOR QUESTION 2 (q2.sql):
1. Created a Stored Procedure GetWatchHistoryBySubscriber() that takes in a SubscriberID as an input.
2. GetWatchHistoryBySubscriber() returns the Title of Show and the WatchTime for the given Subscriber
3. To ensure the Stored Procedure is working, I called the Stored Procedure

THIS WAS THE SCRIPT I RAN:

USE RahulChandLab2Assignment;
CALL GetWatchHistoryBySubscriber(1);

------------------------------------------------------------------------------

FOR QUESTION 3 (q3.sql):
1. Created a Stored Procedure AddSubscriberIfNotExists()
2. AddSubscriberIfNotExists() only creates a new subscriber if the subName i.e. is the SubscriberName doesn't already exist.
2a. If the Subscriber exists it returns 'Subscriber already exists!' as Alert
2b. If the Subscriber doesn't exist it returns 'Subscribed added succesfully!' as Alert
3. To ensure the Stored Procedure is working, I called the Stored Procedure

THIS WAS THE SCRIPT I RAN:
- To check if I can add an already existing Subscriber

USE RahulChandLab2Assignment;
CALL AddSubscriberIfNotExists('Emily Clark');

returns Subscriber already exists! as Alert

- To check if I can add a new Subscriber

USE RahulChandLab2Assignment;
CALL AddSubscriberIfNotExists('Rahul Chand');

returns Subcriber added Subscriber added successfully! as Alert

------------------------------------------------------------------------------

FOR QUESTION 4 (q4.sql):
1. Created a Stored Procedure SendWatchReport()
2. This internally calls the GetWatchHistoryBySubscriber() which requires a sub_id i.e. SubscriberID.
3. I have used a combination of DISTINCT & INNER Joins.
4. Though INNER Joins already return only those records that are in 2 tables
5. I assumed it would be the best to use a combination SELECT DISTINCT & INNER JOINS to explicity mention the relationship between the Subscriber Table and the WatchHistory table
6. To ensure the Stored Procedure is working, I called the Stored Procedure


THIS WAS THE SCRIPT I RAN:

USE RahulChandLab2Assignment;
CALL SendWatchTimeReport();

------------------------------------------------------------------------------

FOR QUESTION 5 (q5.sql):
1. Create a Stored Procedure and named it GetAllSubscribersWatchHistory()
2. Assumption is that regardless of the Subscriber having a watch history, we need to iterate over the Subscribers and return a WatchHistory
3. If the Subscriber has a WatchHistory, the result shows the show/shows and their WatchTime 
4. Otherwise the result is empty.
5. To ensure the Stored Procedure is working, I called the Stored Procedure

USE RahulChandLab2Assignment;
CALL GetAllSubscribersWatchHistory();

------------------------------------------------------------------------------
REPO Link:
https://github.com/RahulEChandCodes/2025204037_lab2