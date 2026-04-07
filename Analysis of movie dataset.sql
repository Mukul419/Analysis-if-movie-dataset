Use SalesDB;

Select * 
from [dbo].[moviedatasetCSV];


-- Genre Distribution
SELECT Genre, COUNT(*) AS movie_count
FROM [dbo].[moviedatasetCSV]
GROUP BY Genre
ORDER BY movie_count DESC;

--Average IMDb Rating by Genre

SELECT Genre, AVG(IMDbRating) AS avg_rating
FROM [dbo].[moviedatasetCSV]
GROUP BY Genre
ORDER BY avg_rating DESC;


-- Top Movies by Box Office

SELECT top 10 Title, Global_BoxOfficeUSD
FROM [dbo].[moviedatasetCSV]
ORDER BY Global_BoxOfficeUSD DESC;

--Return on Investment (ROI)

SELECT top 10 Title,
       Global_BoxOfficeUSD / BudgetUSD AS ROI
FROM [dbo].[moviedatasetCSV]
ORDER BY ROI DESC;

-- Top Rated Movies
SELECT top 10 Title, IMDbRating
FROM [dbo].[moviedatasetCSV]
ORDER BY IMDbRating DESC;

-- Most Popular Movies (by votes)
SELECT top 5 Title, NumVotesIMDb
FROM [dbo].[moviedatasetCSV]
ORDER BY NumVotesIMDb DESC;

--Movies by Country
SELECT Country, COUNT(*) AS total_movies
FROM [dbo].[moviedatasetCSV]
GROUP BY Country
ORDER BY total_movies DESC;

--Director Performance
SELECT Director, AVG(IMDbRating) AS avg_rating, COUNT(*) AS total_movies
FROM [dbo].[moviedatasetCSV]
GROUP BY Director
HAVING COUNT(*) > 3
ORDER BY avg_rating DESC;


