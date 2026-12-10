


-- 1. Overall KPI: Total Content
SELECT COUNT(*) AS Total_Content
FROM dbo.Netflix_Cleaned_new;


-- 2. Content split: Movies and TV Shows
SELECT Type, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
GROUP BY Type
ORDER BY Total DESC;


-- 3. Total Movies
SELECT COUNT(*) AS Total_Movies
FROM dbo.Netflix_Cleaned_new
WHERE Type = 'Movie';


-- 4. Total TV Shows
SELECT COUNT(*) AS Total_TV_Shows
FROM dbo.Netflix_Cleaned_new
WHERE Type = 'TV Show';


-- 5. Content rating distribution
SELECT Rating, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Rating IS NOT NULL
GROUP BY Rating
ORDER BY Total DESC;


-- 6. Most common content rating
SELECT TOP 1 Rating, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Rating IS NOT NULL
GROUP BY Rating
ORDER BY Total DESC;


-- 7. Movie rating distribution
SELECT Rating, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Type = 'Movie'
GROUP BY Rating
ORDER BY Total DESC;


-- 8. TV Show rating distribution
SELECT Rating, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Type = 'TV Show'
GROUP BY Rating
ORDER BY Total DESC;


-- 9. Content by release year
SELECT Release_Year, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
GROUP BY Release_Year
ORDER BY Release_Year DESC;


-- 10. Year with the most content
SELECT TOP 1 Release_Year, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
GROUP BY Release_Year
ORDER BY Total DESC;


-- 11. Latest release year
SELECT MAX(Release_Year) AS Latest_Release_Year
FROM dbo.Netflix_Cleaned_new;


-- 12. Earliest release year
SELECT MIN(Release_Year) AS Earliest_Release_Year
FROM dbo.Netflix_Cleaned_new;


-- 13. Release year split by content type
SELECT Release_Year, Type, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
GROUP BY Release_Year, Type
ORDER BY Release_Year DESC;


-- 14. Top 10 countries for Movies
SELECT TOP 10 Country, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Type = 'Movie'
  AND Country IS NOT NULL
GROUP BY Country
ORDER BY Total DESC;


-- 15. Top 10 countries for TV Shows
SELECT TOP 10 Country, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Type = 'TV Show'
  AND Country IS NOT NULL
GROUP BY Country
ORDER BY Total DESC;


-- 16. Top 10 countries overall
SELECT TOP 10 Country, COUNT(*) AS Total
FROM dbo.Netflix_Cleaned_new
WHERE Country IS NOT NULL
GROUP BY Country
ORDER BY Total DESC;


-- 17. Content added by month
SELECT
    MONTH(Date_Added) AS Month,
    COUNT(*) AS Total 
FROM Netflix_Cleaned_new
WHERE Date_Added IS NOT NULL
GROUP BY MONTH(Date_Added);


-- 18. Content added by year
SELECT
    YEAR(Date_Added) AS Year,
    COUNT(*) AS Total
FROM Netflix_Cleaned_new
WHERE Date_Added IS NOT NULL
GROUP BY YEAR(Date_Added);


-- 19. Top 10 Directors
SELECT TOP 10
    Director,
    COUNT(*) AS Total
FROM Netflix_Cleaned_new
GROUP BY Director
ORDER BY Total DESC;


-- 20. Top 10 Cast Members
SELECT TOP 10
    Cast,
    COUNT(*) AS Total
FROM Netflix_Cleaned_new
GROUP BY Cast
ORDER BY Total DESC;

