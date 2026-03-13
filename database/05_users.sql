-- 1. Create the Users
CREATE USER IF NOT EXISTS 'athlete_user'@'%' IDENTIFIED BY 'pass1234';
CREATE USER IF NOT EXISTS 'coach_user'@'%' IDENTIFIED BY 'pass1234';
CREATE USER IF NOT EXISTS 'doctor_user'@'%' IDENTIFIED BY 'pass1234';

-- 2. Grant Permissions for Athlete (Read Only on their own data types)
GRANT SELECT ON biodatarace.athletes TO 'athlete_user'@'%';
GRANT SELECT ON biodatarace.sessions TO 'athlete_user'@'%';
GRANT SELECT ON biodatarace.performance_indicators TO 'athlete_user'@'%';
GRANT SELECT ON biodatarace.athlete_summary_view TO 'athlete_user'@'%';

-- 3. Grant Permissions for Coach (Can Manage Teams/Sessions, Read Data)
GRANT SELECT, INSERT, UPDATE ON biodatarace.teams TO 'coach_user'@'%';
GRANT SELECT, INSERT, UPDATE ON biodatarace.sessions TO 'coach_user'@'%';
GRANT SELECT ON biodatarace.wearable_data TO 'coach_user'@'%';
GRANT SELECT ON biodatarace.avghr_view TO 'coach_user'@'%';

-- 4. Grant Permissions for Doctor (Can Manage Medical Tables)
GRANT SELECT, INSERT, UPDATE ON biodatarace.biological_tests TO 'doctor_user'@'%';
GRANT SELECT, INSERT, UPDATE ON biodatarace.injuries TO 'doctor_user'@'%';
GRANT SELECT ON biodatarace.active_injuries_view TO 'doctor_user'@'%';

-- Apply changes
FLUSH PRIVILEGES;