-- Create patient table
-- CREATE TABLE patient (
--   patient_id INT PRIMARY KEY,
--   name VARCHAR(100) NOT NULL,
--   illness VARCHAR(50) NOT NULL,
--   status VARCHAR(20) NOT NULL
-- );


-- Stores patient records.
-- status is not inserted manually — it will be filled by the procedure using the check_illness function.
-- Function: classify illness severity

-- CREATE OR REPLACE FUNCTION check_illness(p_illness TEXT)
-- RETURNS TEXT
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
--     IF p_illness ILIKE 'Fever' THEN
--         RETURN 'Serious';
--     ELSIF p_illness ILIKE 'Headache' THEN
--         RETURN 'Moderate';
--     ELSE
--         RETURN 'Mild';
--     END IF;
-- END;
-- $$;

-- Procedure: insert patient and auto-set status
-- CREATE OR REPLACE PROCEDURE insert_patient(
--   p_patient_id INT,
--   p_name VARCHAR(100),
--   p_illness VARCHAR(50)
-- )
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
--   INSERT INTO patient(patient_id, name, illness, status)
--   VALUES (p_patient_id, p_name, p_illness, check_illness(p_illness));

--   RAISE NOTICE 'Inserted patient: %', p_name;
-- END;
-- $$;

-- Audit log table
-- CREATE TABLE audit_patient (
--   log_id SERIAL PRIMARY KEY,
--   action_time TIMESTAMP DEFAULT now(),
--   action TEXT,
--   patient_name VARCHAR(100)
-- );

-- Trigger function: log patient insert
-- CREATE OR REPLACE FUNCTION log_patient_insert()
-- RETURNS TRIGGER
-- LANGUAGE plpgsql
-- AS $$
-- BEGIN
--   INSERT INTO audit_patient(action, patient_name)
--   VALUES ('INSERT', NEW.name);

--   RETURN NEW;
-- END;
-- $$;

-- Trigger: fire after patient insert
-- CREATE TRIGGER after_patient_insert
-- AFTER INSERT ON patient
-- FOR EACH ROW
-- EXECUTE FUNCTION log_patient_insert();

-- Insert sample patients
-- CALL insert_patient(1000, 'Goku', 'Fever');
-- CALL insert_patient(1001, 'Vegeta', 'Headache');
CALL insert_patient(1002, 'Broly', 'Cough');
-- CALL insert_patient(1003, 'Beerus', 'Cold');

-- Check results
-- SELECT * FROM patient;
SELECT * FROM audit_patient;




