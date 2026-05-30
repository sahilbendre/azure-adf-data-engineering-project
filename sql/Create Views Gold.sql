-- create Calendar view 
CREATE VIEW gold.calendar
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Calendar/',
        FORMAT = 'PARQUET'
    ) as query1;

-- create customers view 
CREATE VIEW gold.customers
AS
SELECT *
FROM OPENROWSET(
    BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Customers/',
    FORMAT = 'PARQUET'
) AS query1;

-- create ProductCategory view 
CREATE VIEW gold.category
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_ProductCategory/',
        FORMAT = 'PARQUET'
    ) as query1;

-- create SubCategory view 
CREATE VIEW gold.subcate
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Product_SubCategory/',
        FORMAT = 'PARQUET'
    ) as query1;

-- create Products view 
CREATE VIEW gold.products
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Products/',
        FORMAT = 'PARQUET'
    ) as query1;

-- create Returns view 
CREATE VIEW gold.returns
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Returns/',
        FORMAT = 'PARQUET'
    ) as query1;

-- create Sales view 
CREATE VIEW gold.sales
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Sales/',
        FORMAT = 'PARQUET'
    ) as query1;

-- create Territories view 
CREATE VIEW gold.terr
AS
SELECT
    * 
FROM 
    OPENROWSET(
        BULK 'https://awstoreindatalake.blob.core.windows.net/silver/AdventureWorks_Territories/',
        FORMAT = 'PARQUET'
    ) as query1;