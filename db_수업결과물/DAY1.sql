-- DAY1.sql (sql script file 이라고 함)
-- 작성된 쿼리문 저장한 파일임
/*
여러줄 주석 (comment)
폰트 크기 변경 : EDIT 메뉴 > PREFERENCES > FONT AND COLOR 에서 수정 > 재시작 해야 적용 됨
Query 메뉴 > 메뉴와 단축키 확인함
	- 쿼리문 하나만 실행 : 문장 아무대나 커서 두고 ctrl + enter (상단에 툴바에서 대문자 I 붙은 번개 아이콘 
    - 선택한 (범위 지정한) 쿼리를 실행 : ctrl + shift + enter (번개 아이콘)
    - 그냥 번개 아이콘 클릭 :스크립트 전체 실행
*/

/*
WorkBench 처음 실행시 root (관리자 계정, MySQL 설치시 기본 제공됨) 계정 접속 방법 : 
 1. 아래쪽의 보여지는 Local Instance MySQL80 을 더블 클릭
 2. 상단 메뉴바의 Database 메뉴 > Connect to Database... 선택 (ctrl + u)
*/

-- root 계정에서 할 일 : 사용자 계정 생성 > 권한 추가 (2가지 방법)
-- 방법 1 : 메뉴바 > 서버메뉴 > Users and Privileges 메뉴 선택 
-- 수업용 계정 만들기
-- 에드 - 스키마 - 전부체크
-- Login name : student
-- Host : %
-- password : student80 (Student80*)
-- Schema Priviliges 탭 클릭 > Add Entry > % : All > select 'All' > Apply

-- 현재 접속된 사용자의 계정 보기 :
-- show USER;

-- 방법 2 : sql 구문 직접 작성 (대소문자 구분 없음)
-- CREATE USER 계정명 IDENTIFIED BY 암호; -- 공유 서버에서 적용
-- CREATE USER '계정명'@'localhost' IDENTIFIED BY '암호';
-- 과제용 계정 만들기 :
CREATE USER homework IDENTIFIED BY 'Homework80*';
-- 권한 부여 : GRANT 권한종류 | 롤이름 ON 데이타베이스이름 TO 사용자계정;
SHOW DATABASES;
-- GRANT CREATE, ALTER, DROP, INSERT, UPDATE, DELETE ON mysql.* TO 'homework'@'%';
GRANT ALL privileges ON mysql.* to homework; -- 모든 권한 부여 (일부제외)

-- 데이터베이스 생성 명령 (root 계정에서 사용할 것)
-- CREATE DATABASE 데이터베이스이름
create database mydb;

-- ROOT 계정에서 만들어진 데이터베이스 확인할 수 있음
SHOW DATABASES;

-- 데이터베이스 제거
-- DROP 데이터베이스이름;









