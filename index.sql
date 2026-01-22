create database lesson_4;
\c lesson_4;

-- 1. Talabalar
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    town VARCHAR(100),
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Kurslar
CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

-- 3. Ro'yxatdan o'tish va Baholar
CREATE TABLE enrollments (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    course_id INT REFERENCES courses(id),
    grade INT DEFAULT 0,
    enrollment_date DATE DEFAULT CURRENT_DATE
);

-- 4. Bildirishnomalar
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    message TEXT,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



-- talaba qo'shish 
INSERT INTO students (username, birth_date, town) VALUES 
('Ali_Valiyev', '2004-05-15', 'Toshkent'),
('Olim_Hakimov', '2005-10-20', 'Samarqand'),
('Zuhra_Karimova', '2003-03-12', 'Buxoro'),
('Jasur_Aliyev', '2004-11-25', 'Andijon'),
('Madina_Rustamova', '2005-01-30', 'Namangan'),
('Sardor_Ismoilov', '2004-07-08', 'Farg''ona'),
('Nigora_Sodiqova', '2003-09-14', 'Xorazm'),
('Bekzod_Toshpo''latov', '2005-05-22', 'Navoiy'),
('Dilshod_Abduvohidov', '2004-12-01', 'Jizzax'),
('Malika_Xusanova', '2005-02-18', 'Guliston'),
('Aziz_Raximov', '2003-06-10', 'Qarshi'),
('Lola_Azimova', '2004-08-27', 'Termiz'),
('Umid_Nazarov', '2005-04-05', 'Nukus'),
('Guli_Muradova', '2003-11-11', 'Toshkent'),
('Rustam_Sattorov', '2004-01-20', 'Samarqand'),
('Anvar_Juraev', '2005-03-15', 'Buxoro'),
('Dildora_Isayeva', '2004-06-22', 'Andijon'),
('Temur_Po''latov', '2003-12-05', 'Namangan'),
('Shahlo_Ahmedova', '2005-09-18', 'Farg''ona'),
('Farrux_Karimov', '2004-02-10', 'Xorazm'),
('Zilola_Rasulova', '2003-05-30', 'Navoiy'),
('Bobur_Mansurov', '2005-08-12', 'Jizzax'),
('Kamola_Odilova', '2004-10-03', 'Guliston'),
('Mansur_Saidov', '2003-01-25', 'Qarshi'),
('Umida_Tursunova', '2005-12-07', 'Termiz'),
('Sirojiddin_Xanov', '2004-04-14', 'Nukus'),
('Nozima_G''ofurova', '2003-07-21', 'Toshkent'),
('Elyor_Hamroyev', '2005-02-28', 'Samarqand'),
('Munira_Aliyeva', '2004-09-09', 'Buxoro'),
('Javohir_Ubaydov', '2003-04-17', 'Andijon'),
('Nilufar_Eshonova', '2005-06-11', 'Namangan'),
('Shuhrat_Mirzayev', '2004-11-30', 'Farg''ona'),
('Sevara_Zokirova', '2003-08-05', 'Xorazm'),
('Sherzod_Nurmatov', '2005-01-14', 'Navoiy'),
('Rayhon_Asadova', '2004-03-25', 'Jizzax'),
('Otabek_Yuldashev', '2003-10-12', 'Guliston'),
('Zaynab_Sodiqova', '2005-07-29', 'Qarshi'),
('Firdavs_Obidov', '2004-05-04', 'Termiz'),
('Mohira_Yusupova', '2003-02-19', 'Nukus'),
('Akmal_Sultonov', '2005-11-01', 'Toshkent'),
('Shaxzoda_Raxmonova', '2004-08-15', 'Samarqand'),
('Doston_Karimov', '2003-06-27', 'Buxoro'),
('Eshmat_Toshmatov', '2005-04-09', 'Andijon'),
('Toshmat_Eshmatov', '2004-12-20', 'Namangan'),
('Maftuna_Ismoilova', '2003-09-03', 'Farg''ona'),
('Botir_Qodirov', '2005-10-25', 'Xorazm'),
('Zarina_Nazarova', '2004-01-11', 'Navoiy'),
('Ilyos_Xakimov', '2003-03-28', 'Jizzax'),
('Laylo_Sharipova', '2005-05-17', 'Guliston'),
('Sanjar_Bakirov', '2004-07-22', 'Qarshi'),
('Feruza_Umarova', '2003-11-05', 'Termiz'),
('Jamshid_Ortiqov', '2005-02-14', 'Nukus'),
('Iroda_Boltayeva', '2004-09-30', 'Toshkent'),
('Bahodir_Ruziyev', '2003-04-08', 'Samarqand'),
('Gulnoza_Fayziyeva', '2005-06-25', 'Buxoro'),
('Abbos_Rahmonov', '2004-12-12', 'Andijon'),
('Sabina_Murodova', '2003-08-19', 'Namangan'),
('Muzaffar_Soliyev', '2005-01-05', 'Farg''ona'),
('Maloxat_Azizova', '2004-03-02', 'Xorazm'),
('Sunnat_Ergashev', '2003-10-21', 'Navoiy'),
('Barno_Teshaboyeva', '2005-07-14', 'Jizzax'),
('Asadbek_Abidov', '2004-05-28', 'Guliston'),
('Shodiya_Karimova', '2003-02-04', 'Qarshi'),
('Olimjon_Vaxobov', '2005-11-19', 'Termiz'),
('Nasiba_Jalolova', '2004-08-31', 'Nukus'),
('Xurshid_Turg''unov', '2003-06-09', 'Toshkent'),
('Aziza_To''rayeva', '2005-04-16', 'Samarqand'),
('Sardorbek_Azimov', '2004-12-03', 'Buxoro'),
('Go''zal_Inomova', '2003-09-24', 'Andijon'),
('Javlon_Sodiqov', '2005-10-08', 'Namangan'),
('Diyora_Abduyeva', '2004-01-19', 'Farg''ona'),
('Miraziz_Mirziyoyev', '2003-03-05', 'Xorazm'),
('Saida_Mirziyoyeva', '2005-05-20', 'Navoiy'),
('Alisher_Usmonov', '2004-07-13', 'Jizzax'),
('Gulchehra_Sadiyeva', '2003-11-26', 'Guliston'),
('Shohrux_Rep', '2005-02-01', 'Qarshi'),
('Munisa_Rizayeva', '2004-10-17', 'Termiz'),
('Rayhon_G''aniyeva', '2003-05-02', 'Nukus'),
('Lola_Yo''ldosheva', '2005-08-14', 'Toshkent'),
('Shahzoda_Musaeva', '2004-04-29', 'Samarqand'),
('Boti_Qodirov', '2003-07-06', 'Buxoro'),
('Ozodbek_Nazarbekov', '2005-12-11', 'Andijon'),
('Gulsanam_Mamazoitova', '2004-09-25', 'Namangan'),
('Yulduz_Usmonova', '2003-01-18', 'Farg''ona'),
('Sherali_Jo''rayev', '2005-06-07', 'Xorazm'),
('Shohjahon_Jo''rayev', '2004-11-21', 'Navoiy'),
('Zohir_Shoh', '2003-08-15', 'Jizzax'),
('Tohir_Sodiqov', '2005-01-29', 'Guliston'),
('Bojalar_Jahongir', '2004-03-14', 'Qarshi'),
('Sardor_Mamadaliyev', '2003-10-30', 'Termiz'),
('Ulug''bek_Rahmatullayev', '2005-07-03', 'Nukus'),
('Alisher_Fayz', '2004-05-12', 'Toshkent'),
('Ziyoda_Qobilova', '2003-02-27', 'Samarqand'),
('Ummon_Zohid', '2005-11-10', 'Buxoro'),
('Jasur_Umirov', '2004-08-06', 'Andijon'),
('Shohruhxon_Yuldashev', '2003-06-22', 'Namangan'),
('Nilufar_Usmonova', '2005-04-01', 'Farg''ona'),
('Via_Marokand', '2004-12-15', 'Xorazm'),
('Benom_Sarbast', '2003-09-08', 'Navoiy'),
('Afruza_Xon', '2005-10-20', 'Jizzax');



--kurs qo'shish
INSERT INTO courses (course_name) VALUES 
('math'),
('smm'),
('physics'),
('javascript'),
('english');



--enrollment qo'shish
INSERT INTO enrollments (student_id, course_id, grade) VALUES 
(17, 1, 85), (43, 2, 90), (96, 1, 75), (3, 3, 95), (48, 4, 60),
(5, 1, 78), (12, 2, 82), (25, 3, 91), (34, 4, 65), (56, 5, 88),
(2, 1, 72), (8, 2, 95), (19, 3, 60), (41, 4, 74), (63, 5, 81),
(7, 1, 89), (14, 2, 67), (29, 3, 93), (50, 4, 55), (72, 5, 90),
(10, 1, 84), (22, 2, 79), (37, 3, 86), (58, 4, 70), (81, 5, 76),
(15, 1, 92), (28, 2, 63), (44, 3, 88), (66, 4, 94), (88, 5, 61),
(20, 1, 77), (33, 2, 85), (51, 3, 69), (74, 4, 82), (95, 5, 87),
(4, 1, 66), (18, 2, 73), (39, 3, 98), (60, 4, 80), (83, 5, 71),
(9, 1, 83), (31, 2, 89), (55, 3, 75), (78, 4, 64), (100, 5, 92),
(1, 1, 70), (23, 2, 91), (47, 3, 58), (69, 4, 85), (92, 5, 79),
(6, 1, 81), (27, 2, 62), (53, 3, 84), (76, 4, 77), (99, 5, 96),
(11, 1, 74), (35, 2, 88), (59, 3, 65), (82, 4, 93), (13, 5, 68),
(16, 1, 86), (40, 2, 72), (64, 3, 90), (87, 4, 59), (21, 5, 83),
(24, 1, 79), (49, 2, 97), (71, 3, 71), (94, 4, 86), (30, 5, 94);



----------------------------------------------------------
--yoshni hisoblash

create or replace function calculate_ages(birth_date DATE)
returns INT as $$
begin
return extract(year from age(birth_date));
end;
$$ language plpgsql;


-- yoshni ko'rish
select username, calculate_ages(birth_date) from students;

------------------------------------------------------------------

-- Procedure
CREATE OR REPLACE PROCEDURE enroll_students(courseID INT, studentList TEXT)
LANGUAGE plpgsql AS $$
DECLARE
    studentID INT;
    cur CURSOR FOR SELECT (jsonb_array_elements_text(studentList::jsonb))::INT;
BEGIN
    OPEN cur;
    LOOP
        FETCH cur INTO studentID;
        EXIT WHEN NOT FOUND;
        INSERT INTO enrollments (student_id, course_id, enrollment_date)
        VALUES (studentID, courseID, CURRENT_DATE);
    END LOOP;
    CLOSE cur;
END;
$$;

CALL enroll_students(5, '[31, 32, 36, 38, 42, 45, 46, 52, 54, 57]');

CALL enroll_students(4, '[61, 62, 65, 67, 68, 70, 73, 75, 77, 79]');

CALL enroll_students(3, '[80, 84, 85, 86, 89, 90, 91, 93, 97, 98, 101]');
----------------------------------------------------------

-- talabalarni sonini hisoblash
CREATE OR REPLACE PROCEDURE count_enrolled_students(p_course_id INT, OUT total_students INT)
LANGUAGE plpgsql AS $$
BEGIN
    SELECT COUNT(*) INTO total_students FROM enrollments WHERE course_id = p_course_id;
END;
$$;

-----------------------------------------------------------

--trigger
CREATE OR REPLACE FUNCTION grade_update_notification_function()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.grade < OLD.grade THEN
        INSERT INTO notifications (student_id, message)
        VALUES (NEW.student_id, 'your grade decreased to ' || NEW.grade);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER grade_update_notification
AFTER UPDATE ON enrollments
FOR EACH ROW
EXECUTE FUNCTION grade_update_notification_function();

-------------------------------------------------------------

-- talabalarning ortacha bahosi
CREATE OR REPLACE FUNCTION calculate_student_avg_grade(p_student_id INT)
RETURNS DECIMAL AS $$
BEGIN
    RETURN (SELECT AVG(grade) FROM enrollments WHERE student_id = p_student_id);
END;
$$ LANGUAGE plpgsql;

-------------------------------------------------------------

-- ikkinchi marta otishni tekshirish
CREATE OR REPLACE FUNCTION prevent_duplicate_enrollment()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM enrollments WHERE student_id = NEW.student_id AND course_id = NEW.course_id) THEN
        RAISE EXCEPTION 'Talaba bu kursga allaqachon royxatdan otgan!';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_enrollment
BEFORE INSERT ON enrollments
FOR EACH ROW
EXECUTE FUNCTION prevent_duplicate_enrollment();


--------------------------------------------------------------------------------

--eng yaxshi studentni aniqlash
CREATE OR REPLACE FUNCTION get_best_student_in_course(p_course_id INT)
RETURNS TABLE(talaba_ismi VARCHAR, bahosi INT, sana DATE) AS $$
BEGIN
    RETURN QUERY
    SELECT s.username, e.grade, e.enrollment_date
    FROM enrollments e
    JOIN students s ON e.student_id = s.id
    WHERE e.course_id = p_course_id
    ORDER BY e.grade DESC
    LIMIT 1;
END;
$$ LANGUAGE plpgsql;

------------------------------------------------------------------------

--royxatdan otgan studentlarni taqdirlash
CREATE OR REPLACE FUNCTION welcome_notification_function()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO notifications (student_id, message)
    VALUES (NEW.student_id, 'Sizning ro''yxatdan o''tishingiz muvaffaqiyatli amalga oshdi');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_welcome_notification
AFTER INSERT ON enrollments
FOR EACH ROW
EXECUTE FUNCTION welcome_notification_function();

