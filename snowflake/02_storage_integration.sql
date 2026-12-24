USE ROLE ACCOUNTADMIN;

CREATE OR REPLACE STORAGE INTEGRATION ZOMATO_S3_INT
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = 'S3'
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::380568928078:role/snowflake-s3-role'
  STORAGE_ALLOWED_LOCATIONS = ('s3://zomato-ai-pipeline-nikhil/'); 

-- STORAGE_AWS_ROLE_ARN = '<IAM_ROLE_ARN>'
-- STORAGE_ALLOWED_LOCATIONS = ('s3://<s3 bucket name>/')
-- <s3 bucket name> = name of the S3 bucket you want to access from AWS.

  GRANT USAGE ON INTEGRATION ZOMATO_S3_INT TO ROLE DBT_ROLE;

  DESCRIBE INTEGRATION ZOMATO_S3_INT;

--From the above query output copy the two values into the IAM (snowflake-s3-role) trust policy
--   STORAGE_AWS_IAM_USER_ARN  ->  the "AWS": principal in the trust policy
--   STORAGE_AWS_EXTERNAL_ID   ->  the sts:ExternalId condition