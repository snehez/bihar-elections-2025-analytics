CREATE DATABASE bihar_elections_2025;

-- 1. What is the total number of constituencies?
SELECT COUNT(*) AS total_constituencies
FROM bihar_election_2025;

-- 2. How many seats did each party win?
SELECT Leading_Party, COUNT(*) AS seats_won
FROM bihar_election_2025
GROUP BY Leading_Party
ORDER BY seats_won DESC;

-- 3. Who won with the highest victory margin?
SELECT Constituency, Leading_Candidate, Leading_Party, Margin
FROM bihar_election_2025
ORDER BY Margin DESC
LIMIT 1;

-- 4. Who won with the lowest victory margin?
SELECT Constituency, Leading_Candidate, Leading_Party, Margin
FROM bihar_election_2025
ORDER BY Margin ASC
LIMIT 1;

-- 5. Top 10 constituencies with the highest margins
SELECT Constituency, Leading_Candidate, Leading_Party, Margin
FROM bihar_election_2025
ORDER BY Margin DESC
LIMIT 10;

-- 6. Top 10 closest contests (least margins)
SELECT Constituency, Leading_Candidate, Leading_Party, Margin
FROM bihar_election_2025
ORDER BY Margin ASC
LIMIT 10;

-- 7. Seats won by alliances (NDA vs INDIA vs Others)
SELECT 
    CASE 
        WHEN Leading_Party IN ('BJP', 'JD(U)', 'LJP') THEN 'NDA'
        WHEN Leading_Party IN ('RJD', 'INC', 'LEFT') THEN 'INDIA Alliance'
        ELSE 'OTHERS'
    END AS Alliance,
    COUNT(*) AS seats
FROM bihar_election_2025
GROUP BY Alliance;

-- 8. Which party lost the most seats? (based on Runner-up)
SELECT Trailing_Party, COUNT(*) AS seats_lost
FROM bihar_election_2025
GROUP BY Trailing_Party
ORDER BY seats_lost DESC;

-- 9. How many constituencies had margin > 10,000?
SELECT COUNT(*) AS large_margin_seats
FROM bihar_election_2025
WHERE Margin > 10000;

-- 10. How many constituencies had margin < 1,000?
SELECT COUNT(*) AS close_contests
FROM bihar_election_2025
WHERE Margin < 1000;