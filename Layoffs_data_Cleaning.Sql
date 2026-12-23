10 December 2026
21:29

--- Data Cleaning---

Select *
From layoffs;

---1.Remove Duplicates
---2.Standardize the data
---3.Null Values or blank Values
---4.Remove any columns


---1.Remove Duplicates


Create table layoffs_staging
Like layoffs;

Select *
From layoffs_staging;

insert layoffs_staging
select *
from layoffs;


Select *
From layoffs_staging;

Select *,
row_number() Over(
partition by company, industry, total_laid_off, percentage_laid_off, `date`) As row_num
From layoffs_staging;

With duplicate_cte As
(
Select *,
row_number() Over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) As row_num
From layoffs_staging
)
Select *
From duplicate_cte
Where row_num > 1;

Select *
From layoffs_staging
where company = 'casper';



With duplicate_cte As
(
Select *,
row_number() Over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) As row_num
From layoffs_staging
)
Select *
From duplicate_cte
Where row_num > 1;





CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` Int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

Select *
From layoffs_staging2;

insert into layoffs_staging2
Select *,
row_number() Over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) As row_num
From layoffs_staging;

Select *
From layoffs_staging2
Where row_num > 1;

delete
From layoffs_staging2
Where row_num > 1;

set sql_safe_updates = 1;


Select *
From layoffs_staging2;



--- 2.Standardize the data ---


select company, trim(company)
from layoffs_staging2;

update layoffs_stagging2
set company = trim(company);


select distinct industry
from layoffs_staging2
order by 1;

select *
from layoffs_staging2
where industry like 'Crypto%';



update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';


select distinct Country
from layoffs_staging2
order by 1;

update layoffs_staging2
set Country = 'United States'
where Country like 'United States';

select distinct country, trim(trailing '.' from country)
from layoffs_staging2
order by 1;

update layoffs_staging2
set Country = trim(trailing '.' from country)
where Country like 'United States%';


select `date`
from layoffs_staging2;

Update layoffs_staging2
set `date` = str_to_date(`date`,'%m/%d/%Y')


alter table layoffs_staging2
modify column `date` date;

select *
from layoffs_staging2;

--- 3.Null & Blanks

select *
from layoffs_staging2
where total_laid_off is Null
and percentage_laid_off is Null;

select *
from layoffs_staging2
where industry is null
or industry = '';

select *
from layoffs_staging2
where company = 'Airbnb';

select t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
   on t1.company = t2.company
where (t1.industry is null or t1.industry = ' ')
And t2.industry is not null;

update layoffs_staging2 t1
join layoffs_staging2 t2
  on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null;

update layoffs_staging2 t1
join layoffs_staging2 t2
  on t1.company = t2.company
set t1.industry = t2.industry
where (t1.industry is null or t1.industry = ' ')
and t2.industry is not null
and t2.industry <>'' ;

update layoffs_staging2
set industry = null
where industry = '';

update layoffs_staging2 t1
join layoffs_staging2 t2
  on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null;

select *
from layoffs_staging2
where company like 'bally%';


select *
from layoffs_staging2
where industry is null
or industry = '';

select *
from layoffs_staging2
where row_num > 1;

delete from layoffs_staging2
where row_num > 1;

select *
from layoffs_staging2
where company like 'bally%';

with dup as (
  select *, row_number() over (
    partition by company, location, industry, total_laid_off,
    percentage_laid_off, date, stage, country, funds_raised_millions
  ) as rn
  from layoffs_staging2
)
select * from dup where rn > 1;

select company, count(*)
from layoffs_staging2
group by company, location, industry, total_laid_off,
  percentage_laid_off, date, stage, country, funds_raised_millions
having count(*) > 1;


delete from layoffs_staging2
where company like 'Bally%'
limit 1;


select *
from layoffs_staging2
where company like 'bally%';

select *
from layoffs_staging2;

---- Deleting Null from total_laid_off & Percentage_laid_off and droping columnns----

select *
from layoffs_staging2
where total_laid_off is Null
and percentage_laid_off is Null;

delete 
from layoffs_staging2
where total_laid_off is Null
and percentage_laid_off is Null;


select *
from layoffs_staging2;

Alter table layoffs_staging2
drop column row_num;

select *
from layoffs_staging2;










