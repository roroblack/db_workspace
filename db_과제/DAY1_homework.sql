USE homeworkdb;



-- -----------------------------------------------------------
-- 1
CREATE TABLE TB_CATEGORY (
	NAME VARCHAR(10)  
	, USE_YN CHAR(1) DEFAULT 'Y'
);



-- -----------------------------------------------------------
-- 2
CREATE TABLE TB_CLASS_TYPE (
	NO  VARCHAR(5) PRIMARY KEY 
	, NAME VARCHAR(10) 
);



-- -----------------------------------------------------------
-- 3
/*
TB_CATAGORY 테이블의 NAME 컬럼에 PRIMARY KEY를 생성하시오. 
(KEY 이름을 생성하지 않아도 무방함. 만일 KEY 이를 지정하고자 한다면 이름은 본인이 
알아서 적당한 이름을 사용한다.)
*/
ALTER TABLE TB_CATEGORY
ADD CONSTRAINT PK_TBCG_NAME PRIMARY KEY (NAME);



-- -----------------------------------------------------------
-- 4
/*
 TB_CLASS_TYPE 테이블의 NAME 컬럼에 NULL 값이 들어가지 않도록 속성을 변경하시오.
*/
ALTER TABLE TB_CATEGORY
MODIFY NAME VARCHAR(10) NOT NULL;



-- -----------------------------------------------------------
-- 5
/*
두 테이블에서 컬럼 명이 NO인 것은 기존 타입을 유지하면서 크기는 10 으로, 컬럼명이 
NAME 인 것은 마찪가지로 기존 타입을 유지하면서 크기 20 으로 변경하시오. 
*/
ALTER TABLE TB_CATEGORY
MODIFY NAME VARCHAR(20);

ALTER TABLE TB_CLASS_TYPE
MODIFY NO VARCHAR(10),
MODIFY NAME VARCHAR(20);



-- -----------------------------------------------------------
-- 6
/*
두 테이블의 NO 컬럼과 NAME 컬럼의 이름을 각 각 TB_ 를 제외핚 테이블 이름이 앞에 
붙은 형태로 변경한다. 
(ex. CATEGORY_NAME) 
*/
ALTER TABLE TB_CATEGORY
CHANGE COLUMN 	NAME 	CATEGORY_NAME 	VARCHAR(20);

ALTER TABLE TB_CLASS_TYPE
CHANGE COLUMN 	NO 		CLASS_TYPE_NO			VARCHAR(10),
CHANGE COLUMN 	NAME 	CLASS_TYPE_NAME		VARCHAR(20);



-- -----------------------------------------------------------
-- 7
/*
TB_CATAGORY 테이블과 TB_CLASS_TYPE 테이블의 PRIMARY KEY 이름을 다음과 같이 
변경하시오. 
Primary Key 의 이름은 ‚PK_ + 컬럼이름‛으로 지정하시오. (ex. PK_CATEGORY_NAME ) 
*/
ALTER TABLE TB_CATEGORY DROP PRIMARY KEY;
ALTER TABLE TB_CATEGORY 
ADD CONSTRAINT PK_CATEGORY_NAME PRIMARY KEY (CATEGORY_NAME);

ALTER TABLE tb_class_type DROP PRIMARY KEY;
ALTER TABLE tb_class_type 
ADD CONSTRAINT PK_CLASS_TYPE_NO PRIMARY KEY (CLASS_TYPE_NO);



-- -----------------------------------------------------------
-- 8
INSERT INTO TB_CATEGORY VALUES ('공학','Y'); 
INSERT INTO TB_CATEGORY VALUES ('자연과학','Y'); 
INSERT INTO TB_CATEGORY VALUES ('의학','Y'); 
INSERT INTO TB_CATEGORY VALUES ('예체능','Y'); 
INSERT INTO TB_CATEGORY VALUES ('인문사회','Y'); 
COMMIT; 



-- -----------------------------------------------------------
-- 9
/*
TB_DEPARTMENT 의 CATEGORY 컬럼이 TB_CATEGORY 테이블의 CATEGORY_NAME 컬럼을 부모 
값으로 참조하도록 FOREIGN KEY를 지정하시오. 이 때 KEY 이름은 
FK_테이블이름_컬럼이름으로 지정한다. (ex. FK_DEPARTMENT_CATEGORY ) 
*/
ALTER TABLE tb_department
ADD CONSTRAINT FK_DEPARTMENT_CATEGORY foreign key (CATEGORY)
			references tb_category (CATEGORY_NAME);
            
            
            
-- -----------------------------------------------------------
-- 10
/*
 춘 기술대학교 학생들의 정보만이 포함되어 있는 학생일반정보 VIEW를 만들고자 한다. 
아래 내용을 참고하여 적절한 SQL 문을 작성하시오.
*/
CREATE OR REPLACE VIEW VW_CHUN_STU_INFO
AS
SELECT STUDENT_NO, STUDENT_NAME, STUDENT_ADDRESS
FROM TB_STUDENT;



-- -----------------------------------------------------------
-- 11
/*
춘 기술대학교는 1년에 두 번씩 학과별로 학생과 지도교수가 지도 면담을 진행한다. 
이를 위해 사용핛 학생이름, 학과이름, 담당교수이름 으로 구성되어 있는 VIEW 를 만드시오. 
이때 지도 교수가 없는 학생이 있을 수 있음을 고려하시오 (단, 이 VIEW 는 단순 SELECT 
만을 한 경우 학과별로 정렬되어 화면에 보여지게 만드시오.)  
*/
CREATE OR REPLACE VIEW VW_STU_ADVISE
AS
SELECT STUDENT_NAME AS "학생이름"
, (SELECT DEPARTMENT_NAME 	FROM tb_department 	WHERE DEPARTMENT_NO 	= TBS.DEPARTMENT_NO) AS "학과이름"
, (SELECT PROFESSOR_NAME 	FROM tb_professor 		WHERE PROFESSOR_NO 	= TBS.COACH_PROFESSOR_NO) AS "담당교수이름"
FROM TB_STUDENT 	TBS
ORDER BY "학과이름";

-- DESC TB_STUDENT;
-- SELECT * FROM VW_STU_ADVISE;


-- -----------------------------------------------------------
-- 12
/*
 모든 학과의 학과별 학생 수를 확인핛 수 있도록 적절한 VIEW 를 작성해 보자. 
뷰 이름 
	VW_학과별학생수 
컬럼 
	DEPARTMENT_NAME 
	STUDENT_COUNT 
*/
CREATE OR REPLACE VIEW VW_STR_CNT_BY_DPRT
AS
SELECT DEPARTMENT_NAME
, (SELECT COUNT(STUDENT_NO) FROM tb_student WHERE DEPARTMENT_NO = TBD.DEPARTMENT_NO) AS STUDENT_COUNT
FROM tb_department TBD;

-- SELECT * FROM VW_STR_CNT_BY_DPRT;



-- -----------------------------------------------------------
-- 13
/*
위에서 생성한 학생일반정보 View를 통해서 학번이 A213046인 학생의 이름을 본인 
이름으로 변경하는 SQL 문을 작성하시오. 
*/
-- SELECT * FROM VW_CHUN_STU_INFO;
UPDATE VW_CHUN_STU_INFO
SET STUDENT_NAME = '최연우'
WHERE STUDENT_NO = 'A213046';



-- -----------------------------------------------------------
-- 14
/*
13 번에서와 같이 VIEW를 통해서 데이터가 변경될 수 있는 상황을 막으려면 VIEW를 
어떻게 생성해야 하는지 작성하시오
*/
CREATE OR REPLACE VIEW VW_CHUN_STU_INFO
AS
SELECT DISTINCT STUDENT_NO, STUDENT_NAME, STUDENT_ADDRESS
FROM TB_STUDENT;


-- -----------------------------------------------------------
-- 15
/*
춘 기술대학교는 매년 수강신청 기갂맊 되면 특정 인기 과목들에 수강 신청이 몰려 
문제가 되고 있다. 최근 3년을 기준으로 수강인원이 가장 맋았던 3 과목을 찾는 구문을 
작성해보시오. 
*/
-- SELECT * FROM TB_CLASS;
-- SELECT * FROM TB_GRADE;
/*
CREATE OR REPLACE VIEW VW_FND_HOT_CLS
AS
SELECT 
	CLASS_NO AS '과목번호'
	,	CLASS_NAME AS '과목이름'
    ,	(SELECT COUNT(STUDENT_NO) 
					FROM TB_GRADE TBG
					WHERE TBC.CLASS_NO = CLASS_NO 
					AND SUBSTR(TERM_NO, 1, 4) >= 2014) AS '누적수강생수(명)'
FROM TB_CLASS TBC;
*/
-- WHERE COUNT(3)
-- ORDER BY '누적수강생수(명)'
-- AND EXTRACT(YEAR FROM TERM_NO) >= EXTRACT(YEAR FROM MAX(TERM_NO))
/*


CREATE OR REPLACE VIEW VW_FND_HOT_CLS AS 
SELECT  
    CLASS_NO AS '과목번호',
    CLASS_NAME AS '과목이름',
    (SELECT COUNT(*) 
     FROM TB_GRADE G
     WHERE G.CLASS_NO = TBC.CLASS_NO  
       AND CAST(SUBSTR(G.TERM_NO, 1, 4) AS UNSIGNED) >= 
           (SELECT MAX(CAST(SUBSTR(TERM_NO, 1, 4) AS UNSIGNED)) - 2 FROM TB_GRADE)
    ) AS '누적수강생수(명)'
FROM TB_CLASS TBC;
*/
CREATE OR REPLACE VIEW VW_FND_HOT_CLS
AS
SELECT 
	CLASS_NO AS '과목번호'
	,	CLASS_NAME AS '과목이름'
    ,	(SELECT COUNT(STUDENT_NO) 
					FROM TB_GRADE
					WHERE TBC.CLASS_NO = CLASS_NO  
								AND 	CAST(TERM_NO AS UNSIGNED) > 
										(SELECT MAX(CAST(TERM_NO AS UNSIGNED)) - 300 FROM TB_GRADE)
		) AS '누적수강생수(명)'
FROM TB_CLASS TBC;

-- SELECT * FROM VW_FND_HOT_CLS;
SELECT * FROM VW_FND_HOT_CLS
ORDER BY `누적수강생수(명)` DESC
LIMIT 3;




-- --------------------------------------------------------------------------------
-- DML
-- --------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------
-- 1
/*
과목유형 테이블(TB_CLASS_TYPE)에 아래와 같은 데이터를 입력하시오. 
번호, 유형이름 
------------ 
01, 전공필수 
02, 전공선택 
03, 교양필수 
04, 교양선택 
05. 논문지도  
*/
INSERT INTO TB_CLASS_TYPE VALUES ('01','전공필수'); 
INSERT INTO TB_CLASS_TYPE VALUES ('02','전공선택');
INSERT INTO TB_CLASS_TYPE VALUES ('03','교양필수');
INSERT INTO TB_CLASS_TYPE VALUES ('04','교양선택');
INSERT INTO TB_CLASS_TYPE VALUES ('05','논문지도');
COMMIT;

-- SELECT * FROM tb_class_type;



-- ------------------------------------------------------------
-- 2
/*
 춘 기술대학교 학생들의 정보가 포함되어 있는 학생일반정보 테이블을 맊들고자 핚다. 
아래 내용을 참고하여 적젃핚 SQL 문을 작성하시오. (서브쿼리를 이용하시오)
테이블이름 
  TB_학생일반정보 
컬럼 
   학번 
   학생이름 
   주소 
*/
CREATE TABLE TB_STU_INFO AS
SELECT 
    STUDENT_NO AS '학번'
    , STUDENT_NAME AS '학생이름'
    , STUDENT_ADDRESS AS '주소'
FROM TB_STUDENT;

-- DESC TB_STU_INFO;
-- SELECT * FROM TB_STU_INFO;

-- -------------------------------------------------
-- 3
/*
 국어국문학과 학생들의 정보맊이 포함되어 있는 학과정보 테이블을 맊들고자 핚다. 
아래 내용을 참고하여 적젃핚 SQL 문을 작성하시오. (힌트 : 방법은 다양함, 소신껏 
작성하시오) 
테이블이름 
  TB_국어국문학과 
컬럼 
   학번 
   학생이름 
   출생년도 <= 네자리 년도로 표기 
   교수이름 
*/
CREATE TABLE TB_KOR_LIT AS
SELECT
	STUDENT_NO AS '학번'
    , STUDENT_NAME AS '학생이름'
    , CONCAT('19', SUBSTR(STUDENT_SSN, 1, 2)) AS '출생년도'
	, (SELECT PROFESSOR_NAME FROM tb_professor WHERE PROFESSOR_NO = TBS.COACH_PROFESSOR_NO) AS '교수이름'
FROM TB_STUDENT TBS;


-- -------------------------------------------------
-- 4
/*
현 학과들의 정원을 10% 증가시키게 되었다. 이에 사용핛 SQL 문을 작성하시오. (단, 
반올림을 사용하여 소수점 자릿수는 생기지 않도록 핚다)
*/
/*
SELECT * FROM tb_department;
CREATE TABLE TB_DPRT_CPY(SELECT * FROM tb_department);
SELECT * FROM TB_DPRT_CPY;

UPDATE TB_DPRT_CPY
SET CAPACITY = ROUND(CAPACITY * 1.1, 0);
*/
UPDATE tb_department
SET CAPACITY = ROUND(CAPACITY * 1.1, 0);
-- SELECT * FROM tb_department;



-- -------------------------------------------------------------------------
-- 5
/*
학번 A413042 인 박건우 학생의 주소가 "서울시 종로구 숭인동 181-21 "로 변경되었다고 
한다. 주소지를 정정하기 위해 사용한 SQL 문을 작성하시오. 
*/
-- SELECT * FROM TB_STUDENT;
UPDATE TB_STUDENT
SET STUDENT_ADDRESS = '서울시 종로구 숭인동 181-21'
WHERE STUDENT_NO = 'A413042';
-- SELECT * FROM TB_STUDENT WHERE STUDENT_NO = 'A413042';


-- -------------------------------------------------------------------------
-- 6
/*
주민등록번호 보호법에 따라 학생정보 테이블에서 주민번호 뒷자리를 저장하지 않기로 
결정하였다. 이 내용을 반영한 적절한 SQL 문장을 작성하시오. 
(예. 830530-2124663 ==> 830530 ) 
*/
/*
CREATE TABLE TB_STU_CPY (SELECT * FROM TB_STUDENT);
SELECT * FROM TB_STU_CPY;
UPDATE TB_STU_CPY
SET STUDENT_SSN = SUBSTR(STUDENT_SSN, 1, 6);
*/
UPDATE tb_student
SET STUDENT_SSN = SUBSTR(STUDENT_SSN, 1, 6);



-- ---------------------------------------------------------------
-- 7
/*
 의학과 김명훈 학생은 2005년 1학기에 자신이 수강한 '피부생리학' 점수가 
잘못되었다는 것을 발견하고는 정정을 요청하였다. 담당 교수의 확인 받은 결과 해당 
과목의 학점을 3.5로 변경키로 결정되었다. 적절한 SQL 문을 작성하시오.
*/
-- SELECT * FROM TB_GRADE;
-- SELECT * FROM TB_STUDENT;
-- SELECT * FROM tb_department;
-- SELECT *FROM TB_CLASS WHERE CLASS_NAME = '피부생리학';

UPDATE TB_GRADE
SET POINT = 3.50
WHERE STUDENT_NO = (SELECT STUDENT_NO FROM tb_student WHERE 
												'053' = DEPARTMENT_NO -- tb_department = (SELECT DEPARTMENT_NO FROM TB_DEPARTMENT WHERE '의학과' = DEPARTMENT_NAME)
                                                AND STUDENT_NAME = '김명훈'
                                                AND '200501' = TERM_NO -- '201501'
									);
/*
SELECT * FROM TB_GRADE WHERE STUDENT_NO = (SELECT STUDENT_NO FROM tb_student WHERE 
												'053' = DEPARTMENT_NO -- tb_department = (SELECT DEPARTMENT_NO FROM TB_DEPARTMENT WHERE '의학과' = DEPARTMENT_NAME)
                                                AND STUDENT_NAME = '김명훈');
*/



-- ---------------------------------------------------------------
-- 8
/*
 성적 테이블(TB_GRADE) 에서 휴학생들의 성적항목을 제거하시오.
*/
/*
CREATE TABLE TBG_CPY (SELECT * FROM TB_GRADE);
SELECT * FROM TBG_CPY WHERE STUDENT_NO IN (SELECT STUDENT_NO FROM TB_STUDENT WHERE  ABSENCE_YN = 'Y');
SELECT * FROM tb_student;
SELECT * FROM TB_GRADE WHERE STUDENT_NO IN (SELECT STUDENT_NO FROM TB_STUDENT WHERE  ABSENCE_YN = 'Y');
*/
DELETE FROM TBG_CPY
WHERE STUDENT_NO IN (SELECT STUDENT_NO FROM TB_STUDENT WHERE  ABSENCE_YN = 'Y');









/*
SHOW CREATE TABLE TB_CATEGORY;
SELECT * FROM information_schema.TABLE_CONSTRAINTS 
WHERE TABLE_NAME = 'tb_category';

DESC TB_CATEGORY;
DESC TB_CLASS_TYPE;
DESC tb_department;

SELECT * FROM tb_category;
SELECT * FROM TB_STUDENT;
SELECT * FROM TB_CLASS;
SELECT * FROM TB_CLASS_PROFESSOR;
SELECT * FROM tb_department;
SELECT * FROM tb_professor;
SELECT * FROM tb_grade;
*/

