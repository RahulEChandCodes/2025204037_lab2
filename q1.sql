USE RahulChandLab2Assignment;

-- Stored procedure that uses a cursor to iterate through all Subscribers and prints their names.
DELIMITER $$
CREATE PROCEDURE ListAllSubscribers()
	BEGIN
		DECLARE Subscriber_Name VARCHAR(100);
        DECLARE done INT DEFAULT 0;
        
        DECLARE cur CURSOR FOR
			SELECT SubscriberName
            FROM Subscribers;
		
        DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
        
        OPEN cur;
        
        subscriber_loop: LOOP
			FETCH cur INTO Subscriber_Name;
			IF done THEN
             LEAVE subscriber_loop;
			END IF;
				SELECT Subscriber_Name AS SubscriberName;
		END LOOP;
        CLOSE cur;
            
    END$$
DELIMITER ;