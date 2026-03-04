-- Creation de la base de donnees
CREATE DATABASE IF NOT EXISTS nova_db ;
USE nova_db ;
DROP TABLE IF EXISTS nova_transactions_raw ;
-- 1. Table transactions brute
CREATE EXTERNAL TABLE IF NOT EXISTS nova_transactions_raw (
transaction_uuid STRING ,
user_id INT ,
Service_ID STRING ,
`Timestamp` STRING,
category STRING ,
amount_usd DOUBLE ,
status STRING ,
platform_user_agent STRING ,
referral_source STRING ,
gps_lat DOUBLE ,
gps_long DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ","
STORED AS TEXTFILE
LOCATION '/data/nova/raw/transactions/'
TBLPROPERTIES ("skip.header.line.count"="1");

DROP TABLE IF EXISTS nova_users_raw ;
-- 2. Table users brute
CREATE EXTERNAL TABLE IF NOT EXISTS nova_users_raw (
user_id INT ,
join_date STRING ,
Membership_Tier STRING ,
Primary_Device STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ","
STORED AS TEXTFILE
LOCATION '/data/nova/raw/users/'
TBLPROPERTIES ("skip.header.line.count"="1");
DROP TABLE IF EXISTS nova_services_raw ;
-- 3. Table services brute
CREATE EXTERNAL TABLE IF NOT EXISTS nova_services_raw (
Service_ID STRING ,
Service_Name STRING ,
Service_Type STRING ,
Price_Per_Use DOUBLE
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ","
STORED AS TEXTFILE
LOCATION '/data/nova/raw/services/'
TBLPROPERTIES ("skip.header.line.count"="1");

-- stats
ANALYZE TABLE nova_db . nova_transactions_raw COMPUTE STATISTICS ;
ANALYZE TABLE nova_db . nova_transactions_raw COMPUTE STATISTICS FOR COLUMNS ;
ANALYZE TABLE nova_db . nova_users_raw COMPUTE STATISTICS ;
ANALYZE TABLE nova_db . nova_users_raw COMPUTE STATISTICS FOR COLUMNS ;
ANALYZE TABLE nova_db . nova_services_raw COMPUTE STATISTICS ;
ANALYZE TABLE nova_db . nova_services_raw COMPUTE STATISTICS FOR COLUMNS ;
