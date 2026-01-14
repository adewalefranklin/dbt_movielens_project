-- db, schema, file formats, stages

CREATE DATABASE IF NOT EXISTS MOVIELENS;
CREATE SCHEMA IF NOT EXISTS MOVIELENS.RAW;

CREATE OR REPLACE FILE FORMAT csv_movielens
  TYPE = CSV
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  NULL_IF = ('', 'NULL', 'null')
  TRIM_SPACE = TRUE;




--CONNECT TO AWS s3 STORAGE INTEGRATION

CREATE OR REPLACE STORAGE INTEGRATION s3_init
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = S3
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::------'
  STORAGE_ALLOWED_LOCATIONS = (

    's3://moviedata-adewalefranklin/'
   );
  -- to check what files and buckets the integration has access to
  
DESC STORAGE INTEGRATION s3_init

--staging area
CREATE STAGE netflixstage
 URL = 's3://moviedata-adewalefranklin/'
 STORAGE_INTEGRATION = S3_INIT
 FILE_FORMAT = csv_movielens;
