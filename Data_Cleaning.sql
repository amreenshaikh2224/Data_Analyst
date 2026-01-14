/* Data cleaning
1. Remove duplicates
2.standardise the data
3.Remove Null values or blank values
4. Remove rows or coulns not necessary
*/

-- Create a duplicate table to work on, so that original data is not lost

CREATE TABLE layoff_staging
LIKE layoffs;

INSERT layoff_staging
select *
from layoffs;

Select *
from layoff_staging;

WITH duplicate_cte AS
(
select *,
ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, 'date', stage, country,funds_raised_millions) AS row_num
from layoff_staging
)
select *
from duplicate_cte
where row_num > 1;

select *
from layoff_staging
where company = 'Casper';

CREATE TABLE `layoff_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoff_staging2
select *,
ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, 'date', stage, country,funds_raised_millions) AS row_num
from layoff_staging;

select *
from layoff_staging2
where row_num > 1;

DELETE
FROM layoff_staging2
where row_num > 1;

-- Standardisation

select *
from layoff_staging2;

select company, trim(company)  -- trim extra spaces
from layoff_staging2;

update layoff_staging2  -- update table with trim(company) data in company table
SET company = trim(company);

select *					-- checking for rows with with same names
from layoff_staging2
WHERE industry like 'Crypto%';

UPDATE layoff_staging2   -- update with standard name
SET industry = 'Crypto'
Where industry like 'Crypto%';

-- check location column, country

select distinct country
from layoff_staging2
order by 1;

select distinct country, trim(trailing '.' FROM country) AS trim_country				-- checking for rows with name industry but different name
from layoff_staging2
order by 1 ;

Update layoff_staging2
SET trim_country = country;

select * from layoff_staging2;

select `date`,
STR_TO_DATE(`date`, '%m/%d/%Y')
from layoff_staging2;

Update layoff_staging2
set  `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoff_staging2
MODIFY COLUMN `date` DATE;

-- 3.Remove Null values or blank values

Select * from layoff_staging2;

Select *
from layoff_staging2
where total_laid_off is null
AND percentage_laid_off is null;

Select distinct industry
from layoff_staging2
order by 1;

Select * from layoff_staging2
where company = 'airbnb';

update layoff_staging2
set industry = NULL
where industry ='';

select *
from layoff_staging2
where industry IS NULL OR INDUSTRY = '';


select t1.industry, t2.industry
from layoff_staging2 t1
join layoff_staging2 t2
	on t1.company = t2.company
    AND t1.location = t2.location
where (t1.industry is null or t1.industry ='')
AND t2.industry IS NOT NULL;


update layoff_staging2 t1
join layoff_staging2 t2
	on t1.company= t2.company
set t1.industry=t2.industry
where t1.industry is null 
AND t2.industry IS NOT NULL;

delete
from layoff_staging2
where total_laid_off is null
AND percentage_laid_off is null;

ALTER table layoff_staging2
DROP Column row_num;












