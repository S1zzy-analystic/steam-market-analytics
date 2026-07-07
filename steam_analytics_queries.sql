USE steam_analytics;

-- =========================================================================
-- QUERY 1: Calculate the total number of commercially successful games
-- (Games with more than 10,000 positive reviews)
-- =========================================================================

SELECT 
    COUNT(AppID) AS successful_games_count
FROM 
    games
WHERE 
    Positive > 10000;


-- =========================================================================
-- QUERY 2: Calculate the average price of successful PAID games
-- (Using an advanced subquery to filter out Free-to-Play titles)
-- =========================================================================

SELECT 
    ROUND(AVG(Price), 2) AS avg_price_of_successful_games
FROM 
    (
        SELECT Price 
        FROM games 
        WHERE Positive > 10000 AND Price > 0
    ) AS filtered_successful_games;


-- =========================================================================
-- QUERY 3: Extract TOP-10 premium competitor games
-- (Sorted by popularity based on positive user reviews)
-- =========================================================================

SELECT 
    Name, 
    Price, 
    Positive
FROM 
    games
WHERE 
    Price > 0
ORDER BY 
    Positive DESC
LIMIT 10;



