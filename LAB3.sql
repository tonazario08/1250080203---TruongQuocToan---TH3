SHOW USER;

-- PHAN 0: TAO BANG VA INSERT DU LIEU 
-- 0.1. Tao cac bang theo luoc do quan he

CREATE TABLE INSTRUCTOR (
    InstructorID  NUMBER(8)     NOT NULL,
    Salutation    VARCHAR2(5),
    FirstName     VARCHAR2(25),
    LastName      VARCHAR2(25),
    Address       VARCHAR2(50),
    Phone         VARCHAR2(15),
    CreatedBy     VARCHAR2(30)  NOT NULL,
    CreatedDate   DATE          NOT NULL,
    ModifiedBy    VARCHAR2(30)  NOT NULL,
    ModifiedDate  DATE          NOT NULL,
    CONSTRAINT pk_instructor PRIMARY KEY (InstructorID)
);

CREATE TABLE COURSE (
    CourseNo      NUMBER(8,0)   NOT NULL,
    Description   VARCHAR2(50),
    Cost          NUMBER(9,2),
    Prerequisite  NUMBER(8,0),
    CreatedBy     VARCHAR2(30)  NOT NULL,
    CreatedDate   DATE          NOT NULL,
    ModifiedBy    VARCHAR2(30)  NOT NULL,
    ModifiedDate  DATE          NOT NULL,
    CONSTRAINT pk_course PRIMARY KEY (CourseNo)
);

CREATE TABLE CLASS (
    ClassID       NUMBER(8,0)   NOT NULL,
    CourseNo      NUMBER(8,0)   NOT NULL,
    ClassNo       NUMBER(3)     NOT NULL,
    StartDateTime DATE,
    Location      VARCHAR2(50),
    InstructorID  NUMBER(8,0)   NOT NULL,
    Capacity      NUMBER(3,0),
    CreatedBy     VARCHAR2(30)  NOT NULL,
    CreatedDate   DATE          NOT NULL,
    ModifiedBy    VARCHAR2(30)  NOT NULL,
    ModifiedDate  DATE          NOT NULL,
    CONSTRAINT pk_class     PRIMARY KEY (ClassID),
    CONSTRAINT fk_class_course FOREIGN KEY (CourseNo)     REFERENCES COURSE(CourseNo),
    CONSTRAINT fk_class_inst   FOREIGN KEY (InstructorID) REFERENCES INSTRUCTOR(InstructorID)
);

CREATE TABLE STUDENT (
    StudentID        NUMBER(8,0)  NOT NULL,
    Salutation       VARCHAR2(5),
    FirstName        VARCHAR2(25),
    LastName         VARCHAR2(25) NOT NULL,
    Address          VARCHAR2(50),
    Phone            VARCHAR2(15),
    Employer         VARCHAR2(50),
    RegistrationDate DATE         NOT NULL,
    CreatedBy        VARCHAR2(30) NOT NULL,
    CreatedDate      DATE         NOT NULL,
    ModifiedBy       VARCHAR2(30) NOT NULL,
    ModifiedDate     DATE         NOT NULL,
    CONSTRAINT pk_student PRIMARY KEY (StudentID)
);

CREATE TABLE ENROLLMENT (
    StudentID      NUMBER(8,0)  NOT NULL,
    ClassID        NUMBER(8,0)  NOT NULL,
    EnrollDate     DATE         NOT NULL,
    FinalGrade     NUMBER(3,0),
    CreatedBy      VARCHAR2(30) NOT NULL,
    CreatedDate    DATE         NOT NULL,
    ModifiedBy     VARCHAR2(30) NOT NULL,
    ModifiedDate   DATE         NOT NULL,
    CONSTRAINT pk_enrollment  PRIMARY KEY (StudentID, ClassID),
    CONSTRAINT fk_enroll_stu  FOREIGN KEY (StudentID) REFERENCES STUDENT(StudentID),
    CONSTRAINT fk_enroll_cls  FOREIGN KEY (ClassID)   REFERENCES CLASS(ClassID)
);

CREATE TABLE GRADE (
    StudentID    NUMBER(8)    NOT NULL,
    ClassID      NUMBER(8)    NOT NULL,
    Grade        NUMBER(3)    NOT NULL,
    Comments     VARCHAR2(2000),
    CreatedBy    VARCHAR2(30) NOT NULL,
    CreatedDate  DATE         NOT NULL,
    ModifiedBy   VARCHAR2(30) NOT NULL,
    ModifiedDate DATE         NOT NULL,
    CONSTRAINT pk_grade      PRIMARY KEY (StudentID, ClassID),
    CONSTRAINT fk_grade_enrl FOREIGN KEY (StudentID, ClassID)
                             REFERENCES ENROLLMENT(StudentID, ClassID)
);


-- 0.2. INSERT du lieu INSTRUCTOR (5 giao vien)
INSERT INTO INSTRUCTOR VALUES (201, 'Th.S', 'Nguyen', 'Van An',
    '12 Nguyen Hue, Q1, TPHCM', '0901234501',
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO INSTRUCTOR VALUES (202, 'TS.', 'Tran', 'Thi Bich',
    '45 Le Loi, Q3, TPHCM', '0901234502',
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO INSTRUCTOR VALUES (203, 'PGS.', 'Le', 'Van Cuong',
    '78 Hai Ba Trung, Q Binh Thanh', '0901234503',
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO INSTRUCTOR VALUES (204, 'Th.S', 'Pham', 'Thi Dung',
    '90 Cach Mang Thang 8, Q10', '0901234504',
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO INSTRUCTOR VALUES (205, 'TS.', 'Hoang', 'Minh Em',
    '23 Truong Chinh, Q Tan Binh', '0901234505',
    USER, SYSDATE, USER, SYSDATE);


-- 0.3. INSERT du lieu COURSE (5 mon hoc)
INSERT INTO COURSE VALUES (10, 'Co So Du Lieu',          2500000, NULL,
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO COURSE VALUES (20, 'Lap Trinh Huong DT',     3000000, 10,
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO COURSE VALUES (30, 'Mang May Tinh',           2800000, 10,
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO COURSE VALUES (40, 'Tri Tue Nhan Tao',        3500000, 20,
    USER, SYSDATE, USER, SYSDATE);

INSERT INTO COURSE VALUES (50, 'Ky Thuat Phan Mem',       2200000, 10,
    USER, SYSDATE, USER, SYSDATE);


-- 0.4. INSERT du lieu CLASS (12 lop hoc)
-- GV 201 (Nguyen Van An): day 4 lop 
INSERT INTO CLASS VALUES (1,  10, 1, TO_DATE('2024-09-01','YYYY-MM-DD'), 'Phong A101', 201, 40, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (2,  10, 2, TO_DATE('2024-09-01','YYYY-MM-DD'), 'Phong A102', 201, 40, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (3,  20, 1, TO_DATE('2024-09-08','YYYY-MM-DD'), 'Phong B201', 201, 35, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (4,  20, 2, TO_DATE('2024-09-08','YYYY-MM-DD'), 'Phong B202', 201, 35, USER, SYSDATE, USER, SYSDATE);
-- GV 202 (Tran Thi Bich): day 3 lop
INSERT INTO CLASS VALUES (5,  30, 1, TO_DATE('2024-09-10','YYYY-MM-DD'), 'Phong C301', 202, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (6,  30, 2, TO_DATE('2024-09-10','YYYY-MM-DD'), 'Phong C302', 202, 30, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (7,  40, 1, TO_DATE('2024-09-15','YYYY-MM-DD'), 'Phong D401', 202, 25, USER, SYSDATE, USER, SYSDATE);
-- GV 203 (Le Van Cuong): day 2 lop
INSERT INTO CLASS VALUES (8,  50, 1, TO_DATE('2024-09-12','YYYY-MM-DD'), 'Phong E501', 203, 40, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (9,  50, 2, TO_DATE('2024-09-12','YYYY-MM-DD'), 'Phong E502', 203, 40, USER, SYSDATE, USER, SYSDATE);
-- GV 204 (Pham Thi Dung): day 1 lop --> it nhat
INSERT INTO CLASS VALUES (10, 40, 2, TO_DATE('2024-09-20','YYYY-MM-DD'), 'Phong D402', 204, 25, USER, SYSDATE, USER, SYSDATE);
-- GV 205 (Hoang Minh Em): day 2 lop
INSERT INTO CLASS VALUES (11, 10, 3, TO_DATE('2024-09-22','YYYY-MM-DD'), 'Phong A103', 205, 40, USER, SYSDATE, USER, SYSDATE);
INSERT INTO CLASS VALUES (12, 20, 3, TO_DATE('2024-09-22','YYYY-MM-DD'), 'Phong B203', 205, 35, USER, SYSDATE, USER, SYSDATE);


-- 0.5. INSERT du lieu STUDENT (7 sinh vien)
INSERT INTO STUDENT VALUES (101, 'Mr.', 'Nguyen Van', 'Anh',
    '15 Ly Thuong Kiet, Q10', '0912345601', 'FPT Software',
    TO_DATE('2023-09-01','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);

INSERT INTO STUDENT VALUES (102, 'Ms.', 'Tran Thi', 'Bao',
    '22 Nam Ky Khoi Nghia, Q3', '0912345602', 'Vingroup',
    TO_DATE('2023-09-01','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);

INSERT INTO STUDENT VALUES (103, 'Mr.', 'Le Hoang', 'Chien',
    '8 Pham Ngoc Thach, Q3', '0912345603', 'VNG Corp',
    TO_DATE('2023-09-05','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);

INSERT INTO STUDENT VALUES (104, 'Ms.', 'Pham Ngoc', 'Diem',
    '55 Tran Hung Dao, Q1', '0912345604', 'MoMo',
    TO_DATE('2023-09-05','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);

INSERT INTO STUDENT VALUES (105, 'Mr.', 'Hoang Van', 'Duc',
    '33 Vo Thi Sau, Q3', '0912345605', 'Techcombank',
    TO_DATE('2023-09-08','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);

INSERT INTO STUDENT VALUES (106, 'Ms.', 'Vo Thi', 'Giang',
    '7 Dien Bien Phu, Q Binh Thanh', '0912345606', 'VNPT',
    TO_DATE('2023-09-08','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);

INSERT INTO STUDENT VALUES (107, 'Mr.', 'Dang Minh', 'Hai',
    '101 Nguyen Dinh Chieu, Q3', '0912345607', 'Shopee',
    TO_DATE('2023-09-10','YYYY-MM-DD'), USER, SYSDATE, USER, SYSDATE);


-- 0.6. INSERT du lieu ENROLLMENT
-- SV 101 (Nguyen Van Anh): 3 lop
INSERT INTO ENROLLMENT VALUES (101, 1, TO_DATE('2024-09-01','YYYY-MM-DD'), 85, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (101, 3, TO_DATE('2024-09-08','YYYY-MM-DD'), 90, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (101, 5, TO_DATE('2024-09-10','YYYY-MM-DD'), 78, USER, SYSDATE, USER, SYSDATE);
-- SV 102 (Tran Thi Bao): 3 lop
INSERT INTO ENROLLMENT VALUES (102, 1, TO_DATE('2024-09-01','YYYY-MM-DD'), 72, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (102, 2, TO_DATE('2024-09-01','YYYY-MM-DD'), 68, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (102, 6, TO_DATE('2024-09-10','YYYY-MM-DD'), 55, USER, SYSDATE, USER, SYSDATE);
-- SV 103 (Le Hoang Chien): 2 lop
INSERT INTO ENROLLMENT VALUES (103, 2, TO_DATE('2024-09-01','YYYY-MM-DD'), 91, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (103, 7, TO_DATE('2024-09-15','YYYY-MM-DD'), 83, USER, SYSDATE, USER, SYSDATE);
-- SV 104 (Pham Ngoc Diem): 2 lop
INSERT INTO ENROLLMENT VALUES (104, 3, TO_DATE('2024-09-08','YYYY-MM-DD'), 65, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (104, 8, TO_DATE('2024-09-12','YYYY-MM-DD'), 77, USER, SYSDATE, USER, SYSDATE);
-- SV 105 (Hoang Van Duc): 1 lop
INSERT INTO ENROLLMENT VALUES (105, 4, TO_DATE('2024-09-08','YYYY-MM-DD'), 88, USER, SYSDATE, USER, SYSDATE);
-- SV 106 (Vo Thi Giang): 2 lop
INSERT INTO ENROLLMENT VALUES (106, 5, TO_DATE('2024-09-10','YYYY-MM-DD'), 92, USER, SYSDATE, USER, SYSDATE);
INSERT INTO ENROLLMENT VALUES (106, 9, TO_DATE('2024-09-12','YYYY-MM-DD'), 76, USER, SYSDATE, USER, SYSDATE);
-- SV 107 (Dang Minh Hai): 1 lop
INSERT INTO ENROLLMENT VALUES (107, 6, TO_DATE('2024-09-10','YYYY-MM-DD'), 60, USER, SYSDATE, USER, SYSDATE);

COMMIT;


-- BAI 1: KHOI LENH PL/SQL CO BAN

-- ------------------------------------------------------------
-- Cau 1a: Tao bang Cau1
-- ------------------------------------------------------------
CREATE TABLE Cau1 (
    ID    NUMBER,
    NAME  VARCHAR2(20)
);

-- ------------------------------------------------------------
-- Cau 1b: Tao sequence Cau1Seq voi buoc tang la 5
-- ------------------------------------------------------------
CREATE SEQUENCE Cau1Seq
    START WITH 5
    INCREMENT BY 5
    NOCACHE
    NOCYCLE;

-- ------------------------------------------------------------
-- Cau 1c den 1j: Block PL/SQL chinh
-- ------------------------------------------------------------
-- c. Khai bao bien v_name va v_id
-- d. Them SV dang ky nhieu mon nhat, savepoint A
-- e. Them SV dang ky it mon nhat, savepoint B
-- f. Them GV day nhieu lop nhat, savepoint C
-- g. SELECT INTO lay ID cua GV vao v_id
-- h. Rollback GV nhieu lop (quay ve savepoint B)
-- i. Them GV it lop nhat, dung v_id da luu (khong dung sequence)
-- j. Them lai GV nhieu lop, dung sequence
-- ------------------------------------------------------------
DECLARE
    v_name  VARCHAR2(50);
    v_id    NUMBER;        
BEGIN
    -- [d] Them sinh vien dang ky NHIEU lop nhat
    SELECT firstname || ' ' || lastname
    INTO v_name
    FROM student
    WHERE studentid = (
        SELECT studentid FROM enrollment
        GROUP BY studentid
        HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM enrollment GROUP BY studentid)
        FETCH FIRST 1 ROWS ONLY
    );
    INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, SUBSTR(v_name, 1, 20));
    DBMS_OUTPUT.PUT_LINE('[d] Them SV nhieu lop nhat: ' || v_name);
    SAVEPOINT sp_a;  -- Savepoint A

    -- [e] Them sinh vien dang ky IT lop nhat
    SELECT firstname || ' ' || lastname
    INTO v_name
    FROM student
    WHERE studentid = (
        SELECT studentid FROM enrollment
        GROUP BY studentid
        HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM enrollment GROUP BY studentid)
        FETCH FIRST 1 ROWS ONLY
    );
    INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, SUBSTR(v_name, 1, 20));
    DBMS_OUTPUT.PUT_LINE('[e] Them SV it lop nhat: ' || v_name);
    SAVEPOINT sp_b;  -- Savepoint B

    -- [f] Them giao vien day NHIEU lop nhat
    SELECT i.firstname || ' ' || i.lastname
    INTO v_name
    FROM instructor i
    WHERE i.instructorid = (
        SELECT instructorid FROM class
        GROUP BY instructorid
        HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM class GROUP BY instructorid)
        FETCH FIRST 1 ROWS ONLY
    );
    INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, SUBSTR(v_name, 1, 20));
    DBMS_OUTPUT.PUT_LINE('[f] Them GV nhieu lop nhat: ' || v_name);
    SAVEPOINT sp_c;  -- Savepoint C

    -- [g] SELECT INTO: lay ID cua giao vien vua them vao bien v_id
    SELECT ID INTO v_id
    FROM Cau1
    WHERE NAME = SUBSTR(v_name, 1, 20);
    DBMS_OUTPUT.PUT_LINE('[g] ID giao vien nhieu lop: ' || v_id);

    -- [h] Undo giao vien nhieu lop: rollback ve savepoint B
    ROLLBACK TO sp_b;
    DBMS_OUTPUT.PUT_LINE('[h] Da rollback giao vien nhieu lop (ve sp_b).');

    -- [i] Them giao vien IT lop nhat, dung v_id da luu (khong dung sequence)
    SELECT i.firstname || ' ' || i.lastname
    INTO v_name
    FROM instructor i
    WHERE i.instructorid = (
        SELECT instructorid FROM class
        GROUP BY instructorid
        HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM class GROUP BY instructorid)
        FETCH FIRST 1 ROWS ONLY
    );
    INSERT INTO Cau1 (ID, NAME) VALUES (v_id, SUBSTR(v_name, 1, 20));
    DBMS_OUTPUT.PUT_LINE('[i] Them GV it lop nhat voi ID=' || v_id || ': ' || v_name);

    -- [j] Them lai giao vien nhieu lop, dung ID tu sequence
    SELECT i.firstname || ' ' || i.lastname
    INTO v_name
    FROM instructor i
    WHERE i.instructorid = (
        SELECT instructorid FROM class
        GROUP BY instructorid
        HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM class GROUP BY instructorid)
        FETCH FIRST 1 ROWS ONLY
    );
    INSERT INTO Cau1 (ID, NAME) VALUES (Cau1Seq.NEXTVAL, SUBSTR(v_name, 1, 20));
    DBMS_OUTPUT.PUT_LINE('[j] Them lai GV nhieu lop (sequence): ' || v_name);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('--- Ket qua bang Cau1 ---');
    FOR r IN (SELECT * FROM Cau1 ORDER BY ID) LOOP
        DBMS_OUTPUT.PUT_LINE('  ID=' || r.id || ' | NAME=' || r.name);
    END LOOP;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Loi: Khong tim thay du lieu!');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
        ROLLBACK;
END;
/


-- ------------------------------------------------------------
-- Cau 2: Nhap ma sinh vien - kiem tra ton tai hoac them moi
-- ------------------------------------------------------------
DECLARE
    v_sid     NUMBER       := &ma_sinh_vien;
    v_fname   VARCHAR2(25) := '&ho_sinh_vien';
    v_lname   VARCHAR2(25) := '&ten_sinh_vien';
    v_addr    VARCHAR2(50) := '&dia_chi';
    v_hoten   VARCHAR2(55);
    v_so_lop  NUMBER;
BEGIN
    -- Tim sinh vien theo ma vua nhap
    SELECT firstname || ' ' || lastname
    INTO v_hoten
    FROM student
    WHERE studentid = v_sid;

    -- Tim thay: in ho ten va so lop dang hoc
    SELECT COUNT(*) INTO v_so_lop
    FROM enrollment WHERE studentid = v_sid;

    DBMS_OUTPUT.PUT_LINE('=== Thong tin sinh vien ===');
    DBMS_OUTPUT.PUT_LINE('Ho ten    : ' || v_hoten);
    DBMS_OUTPUT.PUT_LINE('So lop HT : ' || v_so_lop);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        -- Sinh vien chua ton tai: them moi
        DBMS_OUTPUT.PUT_LINE('Sinh vien chua ton tai. Dang them moi...');
        INSERT INTO student (studentid, firstname, lastname, address,
                             registrationdate, createdby, createddate,
                             modifiedby, modifieddate)
        VALUES (v_sid, v_fname, v_lname, v_addr,
                SYSDATE, USER, SYSDATE, USER, SYSDATE);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Da them sinh vien: ' || v_fname || ' ' || v_lname);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
END;
/

-- BAI 2: CAC CAU TRUC DIEU KHIEN

-- ------------------------------------------------------------
-- Cau 1: IF/ELSE - So lop giao vien, >= 5 bao nghi ngoi
-- ------------------------------------------------------------
DECLARE
    v_instructor_id  NUMBER := &ma_giao_vien;
    v_so_lop         NUMBER;
    v_check          NUMBER;
BEGIN
    -- Kiem tra giao vien co ton tai
    SELECT COUNT(*) INTO v_check
    FROM instructor WHERE instructorid = v_instructor_id;

    IF v_check = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Loi: Giao vien ma ' || v_instructor_id || ' khong ton tai!');
        RETURN;
    END IF;

    -- Dem so lop giao vien dang day
    SELECT COUNT(*) INTO v_so_lop
    FROM class WHERE instructorid = v_instructor_id;

    -- Phan nhanh
    IF v_so_lop >= 5 THEN
        DBMS_OUTPUT.PUT_LINE('Giao vien nay nen nghi ngoi!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('So lop giao vien dang day: ' || v_so_lop);
    END IF;
END;
/


-- ------------------------------------------------------------
-- Cau 2: CASE - Quy doi diem so sang diem chu
-- ------------------------------------------------------------
DECLARE
    v_sid    NUMBER := &ma_sinh_vien;
    v_cid    NUMBER := &ma_lop;
    v_score  NUMBER;
    v_grade  VARCHAR2(2);
    v_check  NUMBER;
    v_hoten  VARCHAR2(55);
BEGIN
    -- Buoc 1: Kiem tra sinh vien ton tai
    SELECT COUNT(*) INTO v_check FROM student WHERE studentid = v_sid;
    IF v_check = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Loi: Ma sinh vien ' || v_sid || ' khong ton tai!');
        RETURN;
    END IF;

    -- Buoc 2: Kiem tra lop ton tai
    SELECT COUNT(*) INTO v_check FROM class WHERE classid = v_cid;
    IF v_check = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Loi: Ma lop ' || v_cid || ' khong ton tai!');
        RETURN;
    END IF;

    -- Buoc 3: Lay ho ten sinh vien
    SELECT firstname || ' ' || lastname
    INTO v_hoten FROM student WHERE studentid = v_sid;

    -- Buoc 4: Lay diem
    SELECT finalgrade INTO v_score
    FROM enrollment
    WHERE studentid = v_sid AND classid = v_cid;

    -- Buoc 5: Quy doi diem so -> diem chu bang CASE
    CASE
        WHEN v_score >= 90 THEN v_grade := 'A';
        WHEN v_score >= 80 THEN v_grade := 'B';
        WHEN v_score >= 70 THEN v_grade := 'C';
        WHEN v_score >= 50 THEN v_grade := 'D';
        ELSE v_grade := 'F';
    END CASE;

    DBMS_OUTPUT.PUT_LINE('Ho ten   : ' || v_hoten);
    DBMS_OUTPUT.PUT_LINE('Ma lop   : ' || v_cid);
    DBMS_OUTPUT.PUT_LINE('Diem so  : ' || v_score);
    DBMS_OUTPUT.PUT_LINE('Diem chu : ' || v_grade);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Sinh vien chua dang ky lop nay hoac chua co diem!');
END;
/

-- BAI 3: CURSOR LONG NHAU
DECLARE
    -- Cursor 1: Duyet tung mon hoc
    CURSOR cur_course IS
        SELECT courseno, description
        FROM course
        ORDER BY courseno;

    -- Cursor 2: Lay cac lop cua mot mon hoc (co doi so)
    CURSOR cur_class (p_courseno NUMBER) IS
        SELECT c.classno,
               COUNT(e.studentid) AS so_sv
        FROM class c
        LEFT JOIN enrollment e ON c.classid = e.classid
        WHERE c.courseno = p_courseno
        GROUP BY c.classno
        ORDER BY c.classno;

    v_courseno  course.courseno%TYPE;
    v_desc      course.description%TYPE;
    v_classno   class.classno%TYPE;
    v_count     NUMBER;
BEGIN
    -- Vong lap ngoai: duyet tung mon hoc
    OPEN cur_course;
    LOOP
        FETCH cur_course INTO v_courseno, v_desc;
        EXIT WHEN cur_course%NOTFOUND;

        -- In ten mon hoc: <ma mon> <ten mon>
        DBMS_OUTPUT.PUT_LINE(v_courseno || ' ' || v_desc);

        -- Vong lap trong: duyet cac lop cua mon hoc nay
        OPEN cur_class(v_courseno);
        LOOP
            FETCH cur_class INTO v_classno, v_count;
            EXIT WHEN cur_class%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE('Lop: ' || v_classno ||
                                 ' co so luong sinh vien dang ki: ' || v_count);
        END LOOP;
        CLOSE cur_class;  -- Phai CLOSE truoc khi OPEN lai cho mon tiep theo

    END LOOP;
    CLOSE cur_course;

EXCEPTION
    WHEN OTHERS THEN
        IF cur_course%ISOPEN THEN CLOSE cur_course; END IF;
        IF cur_class%ISOPEN  THEN CLOSE cur_class;  END IF;
        DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
END;
/

-- BAI 4: THU TUC (PROCEDURE) VA HAM (FUNCTION)
CREATE OR REPLACE PROCEDURE find_sname (
    i_student_id  IN  student.studentid%TYPE,
    o_first_name  OUT student.firstname%TYPE,
    o_last_name   OUT student.lastname%TYPE
)
IS
BEGIN
    SELECT firstname, lastname
    INTO o_first_name, o_last_name
    FROM student
    WHERE studentid = i_student_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        o_first_name := NULL;
        o_last_name  := NULL;
        DBMS_OUTPUT.PUT_LINE('Khong tim thay sinh vien co ma: ' || i_student_id);
END find_sname;
/

-- Cau 1b: Thu tuc print_student_name
CREATE OR REPLACE PROCEDURE print_student_name (
    i_student_id IN student.studentid%TYPE
)
IS
    v_first  student.firstname%TYPE;
    v_last   student.lastname%TYPE;
BEGIN
    -- Tai su dung thu tuc find_sname da co
    find_sname(i_student_id, v_first, v_last);

    IF v_first IS NOT NULL OR v_last IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Ho ten sinh vien: ' || v_first || ' ' || v_last);
    END IF;
END print_student_name;
/

-- Thu nghiem hai thu tuc tren:
BEGIN
    print_student_name(101);  -- Nguyen Van Anh
    print_student_name(103);  -- Le Hoang Chien
    print_student_name(999);  -- Khong ton tai -> in loi
END;
/


-- ------------------------------------------------------------
-- Cau 2: Thu tuc Discount
--   Giam 5% cho tat ca mon hoc co so SV dang ky > 15
-- ------------------------------------------------------------
CREATE OR REPLACE PROCEDURE Discount
IS
BEGIN
    FOR rec IN (
        SELECT c.courseno, c.description, c.cost
        FROM course c
        WHERE (
            SELECT COUNT(*)
            FROM enrollment e
            JOIN class cl ON e.classid = cl.classid
            WHERE cl.courseno = c.courseno
        ) > 15
    ) LOOP
        -- Giam 5%
        UPDATE course
        SET cost = cost * 0.95
        WHERE courseno = rec.courseno;

        DBMS_OUTPUT.PUT_LINE(
            'Da giam gia: ' || rec.description ||
            ' | Gia cu: '   || rec.cost        ||
            ' -> Gia moi: ' || ROUND(rec.cost * 0.95, 2)
        );
    END LOOP;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Hoan tat giam gia 5%.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Loi: ' || SQLERRM);
END Discount;
/

-- Goi thu tuc Discount:
BEGIN
    Discount;
END;
/


-- ------------------------------------------------------------
-- Cau 3: Ham Total_cost_for_student
--   Tra ve tong chi phi sinh vien phai tra
--   Tra ve NULL neu sinh vien khong ton tai
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION Total_cost_for_student (
    p_student_id IN student.studentid%TYPE
)
RETURN NUMBER
IS
    v_total  NUMBER;
    v_check  NUMBER;
BEGIN
    -- Kiem tra sinh vien co ton tai
    SELECT COUNT(*) INTO v_check
    FROM student WHERE studentid = p_student_id;

    IF v_check = 0 THEN
        RETURN NULL;
    END IF;

    -- Tinh tong chi phi: ENROLLMENT -> CLASS -> COURSE
    SELECT NVL(SUM(co.cost), 0)
    INTO v_total
    FROM enrollment e
    JOIN class  cl ON e.classid   = cl.classid
    JOIN course co ON cl.courseno = co.courseno
    WHERE e.studentid = p_student_id;

    RETURN v_total;
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END Total_cost_for_student;
/

-- Thu nghiem ham:
BEGIN
    DBMS_OUTPUT.PUT_LINE('Tong chi phi SV 101 (Nguyen Van Anh)  : '
        || Total_cost_for_student(101));
    DBMS_OUTPUT.PUT_LINE('Tong chi phi SV 103 (Le Hoang Chien)  : '
        || Total_cost_for_student(103));
    DBMS_OUTPUT.PUT_LINE('Tong chi phi SV 999 (khong ton tai)   : '
        || NVL(TO_CHAR(Total_cost_for_student(999)), 'NULL'));
END;
/

-- BAI 5: TRIGGER

-- ------------------------------------------------------------
-- Cau 1: Trigger audit tu dong dien created/modified cho tat ca bang
-- ------------------------------------------------------------

-- Trigger cho bang COURSE
CREATE OR REPLACE TRIGGER trg_course_audit
    BEFORE INSERT OR UPDATE ON course
    FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby   := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby   := USER;
    :NEW.modifieddate := SYSDATE;
END trg_course_audit;
/
 
-- Trigger cho bang CLASS
CREATE OR REPLACE TRIGGER trg_class_audit
    BEFORE INSERT OR UPDATE ON class
    FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby   := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby   := USER;
    :NEW.modifieddate := SYSDATE;
END trg_class_audit;
/
 
-- Trigger cho bang STUDENT
CREATE OR REPLACE TRIGGER trg_student_audit
    BEFORE INSERT OR UPDATE ON student
    FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby   := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby   := USER;
    :NEW.modifieddate := SYSDATE;
END trg_student_audit;
/
 
-- Trigger cho bang ENROLLMENT
CREATE OR REPLACE TRIGGER trg_enrollment_audit
    BEFORE INSERT OR UPDATE ON enrollment
    FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby   := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby   := USER;
    :NEW.modifieddate := SYSDATE;
END trg_enrollment_audit;
/
 
-- Trigger cho bang INSTRUCTOR
CREATE OR REPLACE TRIGGER trg_instructor_audit
    BEFORE INSERT OR UPDATE ON instructor
    FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby   := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby   := USER;
    :NEW.modifieddate := SYSDATE;
END trg_instructor_audit;
/
 
-- Trigger cho bang GRADE
CREATE OR REPLACE TRIGGER trg_grade_audit
    BEFORE INSERT OR UPDATE ON grade
    FOR EACH ROW
BEGIN
    IF INSERTING THEN
        :NEW.createdby   := USER;
        :NEW.createddate := SYSDATE;
    END IF;
    :NEW.modifiedby   := USER;
    :NEW.modifieddate := SYSDATE;
END trg_grade_audit;
/
 
-- Kiem tra trigger hoat dong (khong can nhap created/modified):
INSERT INTO course (courseno, description, cost, createdby, createddate, modifiedby, modifieddate)
VALUES (60, 'Phat Trien Ung Dung Web', 2700000, 'x', SYSDATE, 'x', SYSDATE);
SELECT courseno, createdby, createddate FROM course WHERE courseno = 60;
ROLLBACK;


-- ------------------------------------------------------------
-- Cau 2: Trigger kiem tra moi sinh vien khong duoc dang ky qua 3 lop
-- ------------------------------------------------------------
CREATE OR REPLACE TRIGGER trg_max_enrollment
    BEFORE INSERT ON enrollment
    FOR EACH ROW
DECLARE
    v_so_lop NUMBER;
BEGIN
    -- Dem so lop sinh vien nay hien dang dang ky
    SELECT COUNT(*) INTO v_so_lop
    FROM enrollment
    WHERE studentid = :NEW.studentid;

    -- Neu da co 3 lop tro len thi tu choi
    IF v_so_lop >= 3 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Sinh vien ' || :NEW.studentid ||
            ' da dang ky du 3 lop! Khong the dang ky them.'
        );
    END IF;
END trg_max_enrollment;
/

-- Thu nghiem trigger:
-- SV 105 (Hoang Van Duc) moi co 1 lop, duoc phep dang ky them:
INSERT INTO enrollment (studentid, classid, enrolldate, createdby, createddate, modifiedby, modifieddate)
VALUES (105, 6, SYSDATE, USER, SYSDATE, USER, SYSDATE);
ROLLBACK;