USE RahulChandLab2Assignment;

-- Writing a Stored Procedure to Get the Watch History (Show & Watch Time) based on Subscriber ID
-- The Stored Procedure is called GetWatchHistoryBySubscriber()
-- Point to be noted, to get the Watch History for a Subscriber, we need an INNER Join of the Shows table on WatchHistory Table

DELIMITER $$
CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
	SELECT shw.Title, wh.WatchTime
    FROM WatchHistory wh
    JOIN Shows shw ON wh.ShowID = shw.ShowID
    WHERE wh.SubscriberID = sub_id;
END$$
DELIMITER ;