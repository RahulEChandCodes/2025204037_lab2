USE RahulChandLab2Assignment;

-- Stored Procedure to Add a new Subscriber to the Subscribers Table
-- Checking if the subscriber name already exists.
-- NOTE, during the creation of the Subscribers Table, the SubscriberID was set to the Primary Key, however, it will not Auto Increment
-- For this, we will have to declare a variable next_id that stores the new SubscriberID which will be the MAX(SubscriberID) + 1
-- The COALESCE() function checks for the first non-null value. If the values are NULL, the function returns NULL
-- In the Stored Procedure Below, if the Subscribers Table is empty COALESCE(MAX(SubscriberID),0) essentially turns the NULL into 0.
-- So the 0 + 1, which is 1 will be assigned to next_id.
-- It is also helpful to display a message/alert for visual feedback

DELIMITER $$
CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
	BEGIN
    DECLARE next_id INT;
		IF NOT EXISTS (
			SELECT 1 
            FROM Subscribers
            WHERE SubscriberName = subName
        ) THEN
        SELECT COALESCE(MAX(SubscriberID),0) + 1 
        INTO next_id 
        FROM Subscribers;
        
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES
        (next_id,subName,CURDATE());
        
        SELECT 'Subscriber added successfully!' AS Alert;
        ELSE SELECT 'Subscriber already exists!' AS Alert;
        END IF;
    END $$
DELIMITER ;