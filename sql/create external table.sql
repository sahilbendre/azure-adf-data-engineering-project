CREATE DATABASE SCOPED CREDENTIAL cred_bran
WITH
    IDENTITY = 'Managed Identity'


create EXTERNAL DATA SOURCE source_silver
WITH
(
    LOCATION ='https://awstoreindatalake.blob.core.windows.net/silver',
    CREDENTIAL = cred_bran
)

create EXTERNAL DATA SOURCE source_gold
WITH
(
    LOCATION ='https://awstoreindatalake.blob.core.windows.net/gold',
    CREDENTIAL = cred_bran
)

CREATE EXTERNAL FILE FORMAT format_parquet
WITH
(
    FORMAT_TYPE = PARQUET,
    DATA_COMPRESSION = 'org.apache.hadoop.io.compress.SnappyCodec'
)


-- create external table extsales
CREATE EXTERNAL TABLE gold.extsales
WITH
(
    LOCATION = 'extsales',
    DATA_SOURCE = source_gold,
    FILE_FORMAT = format_parquet
)
AS
SELECT * FROM gold.sales;


SELECT * from gold.extsales;


-- create external table extprod
CREATE EXTERNAL TABLE gold.extprod
WITH
(
    LOCATION = 'extprod',
    DATA_SOURCE = source_gold,
    FILE_FORMAT = format_parquet
)
AS
SELECT * FROM gold.products;


-- create external table extterr
CREATE EXTERNAL TABLE gold.extterr
WITH
(
    LOCATION = 'extterr',
    DATA_SOURCE = source_gold,
    FILE_FORMAT = format_parquet
)
AS
SELECT * FROM gold.terr;

SELECT * from gold.extterr