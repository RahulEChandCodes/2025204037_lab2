USE RahulChandLab2Assignment;

DELIMITER $$
CREATE PROCEDURE GetAllSubscribersWatchHistory()
BEGIN
	DECLARE done INT DEFAULT 0;
    DECLARE sub_id INT;
    
    DECLARE cur CURSOR FOR
		SELECT SubscriberID FROM Subscribers;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    
    OPEN cur;
    
    subscriber_loop: LOOP
	FETCH cur INTO sub_id;
		IF done THEN
			LEAVE subscriber_loop;
		END IF;
        
        CALL GetWatchHistoryBySubscriber(sub_id);
        
    END LOOP;
    CLOSE cur;
END $$
DELIMITER ;