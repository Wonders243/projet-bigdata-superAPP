-- Config
SET hive.execution.engine=mr;
SET hive.exec.dynamic.partition = true;
SET hive.exec.dynamic.partition.mode = nonstrict;
SET hive.auto.convert.join = true;
-- Pipeline complet en un seul fichier
USE nova_db;
DROP TABLE IF EXISTS nova_transactions_clean;
-- 2. CREATE TABLE CLEAN 
CREATE TABLE nova_transactions_clean(
transaction_uuid STRING,
user_id INT,
service_id STRING,
category STRING,
amount_usd DOUBLE,
status STRING,
event_time TIMESTAMP,
membership_tier STRING,
primary_device STRING,
service_name STRING,
service_type STRING,
is_completed BOOLEAN,
is_failed BOOLEAN,
is_refunded BOOLEAN,
gps_lat DOUBLE,
gps_long DOUBLE
)
STORED AS ORC
TBLPROPERTIES ("orc.compress"="SNAPPY");

-- 3. INSERT + ENRICH USERS + ENRICH SERVICES
INSERT OVERWRITE TABLE nova_transactions_clean
SELECT
t.transaction_uuid,
t.user_id,
t.Service_ID,
t.category,
t.amount_usd,
t.status,
from_unixtime(
unix_timestamp(t.`Timestamp`, 'yyyy-MM-dd HH:mm:ss')
) as event_time,
COALESCE (u.membership_tier,'Unknown'),
COALESCE (u.primary_device,'Unknown'),
COALESCE (s.service_name ,'Unknown'),
COALESCE (s.service_type ,'Unknown'),
CASE WHEN t.status='Completed' THEN true ELSE false END,
CASE WHEN t.status='Failed' THEN true ELSE false END,
CASE WHEN t.status='Refunded' THEN true ELSE false END,
t.gps_lat,
t.gps_long
FROM nova_transactions_raw t
LEFT JOIN nova_users_raw u
ON t.user_id = u.user_id
LEFT JOIN nova_services_raw s
ON t.Service_ID = s.Service_ID
WHERE t.transaction_uuid IS NOT NULL
AND t.user_id IS NOT NULL
AND t.Service_ID IS NOT NULL
AND t.`Timestamp` IS NOT NULL
AND t.gps_lat IS NOT NULL
AND t.gps_long IS NOT NULL
LIMIT 25000000;
ANALYZE TABLE nova_db.nova_transactions_clean COMPUTE STATISTICS;
ANALYZE TABLE nova_db.nova_transactions_clean COMPUTE STATISTICS FOR
COLUMNS;