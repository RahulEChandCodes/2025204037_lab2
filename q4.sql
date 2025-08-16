USE RahulChandLab2Assignment;

DELIMITER $$
CREATE PROCEDURE SendWatchTimeReport()
BEGIN
	DECLARE done INT DEFAULT 0;
    DECLARE sub_id INT;
    
    DECLARE cur CURSOR FOR
		SELECT DISTINCT s.SubscriberID
        FROM Subscribers s
        INNER JOIN WatchHistory wh ON s.SubscriberID = wh.SubscriberID;
	
    DECLARE CONTINUE HANDLER FOR NOT FOUND set done = 1;
    
    OPEN cur;
    
    subscriber_loop:LOOP
		FETCH cur INTO sub_id;
	IF done THEN
		LEAVE subscriber_loop;
    END IF;
    
		CALL GetWatchHistoryBySubscriber(sub_id);
    END LOOP;
    CLOSE cur;
END$$
DELIMITER ;