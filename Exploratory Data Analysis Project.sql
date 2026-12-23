---Exploratory Data Analysis


SELECT * 
FROM world_layoffs.layoffs_staging2;

SELECT *
FROM layoffs_staging2
where percentage_laid_off = 1
order by total_laid_off desc;


SELECT company, sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 DESC;

select min(`date`), max(`date`)
from layoffs_staging;


SELECT industry, sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 DESC;

SELECT country, sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 DESC;


SELECT year(`date`), sum(total_laid_off)
from layoffs_staging2
group by year(`date`)
order by 2 DESC;

select substring(`date`,1,7) As `Month`, sum(total_laid_off)
from layoffs_staging2
Where substring(`date`,1,7) is not null
group by `month`
order by 1 Asc;

with rolling_Total As
(

Select substring(`date`,1,7) As `Month`, sum(total_laid_off) As Total_off
from layoffs_staging2
Where substring(`date`,1,7) is not null
group by `month`
order by 1 Asc
)
select `month`, total_off,
sum(total_off) over (order by `month`) as Rolling_total
From Rolling_total;

SELECT company, year(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
order by 3 desc;

with company_year (company, Years, Total_laid_off) as
(
SELECT company, year(`date`), sum(total_laid_off)
from layoffs_staging2
group by company, year(`date`)
), Company_Year_Rank As
(select *, 
dense_rank() over (partition by years order by total_laid_off desc) As Ranking
from company_year
where years is not null
Order by Ranking Asc
)
select *
From Company_Year_Rank
Where Ranking <= 5;