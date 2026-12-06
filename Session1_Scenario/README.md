CityCare Hospital Database
An MCA MySQL practical that creates citycare_db with four tables: department, doctor, patient, and appointment. Each doctor belongs to a department, and each appointment links a doctor to a patient. The default appointment status is Scheduled.
Run the practical
1. Open Session1_Scenario_RegisterNumber.sql in MySQL Workbench, using your register number in the filename.
2. Run the database setup, verify the tables with SHOW TABLES and DESCRIBE, and insert at least two sample records per table.
3. Run the four constraint tests one at a time. MySQL should reject an unknown department, an invalid blood group, a duplicate patient phone number, and a missing doctor name.