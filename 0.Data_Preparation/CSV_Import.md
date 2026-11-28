# CSV 파일 MySQL Import 가이드

# 목적

2009–2010년과 2010–2011년으로 나뉘어 있는 총 100만 건 이상의 Online Retail II CSV 데이터를 보다 빠르게 MySQL 데이터베이스에 가져온 후 두 데이터를 하나의 테이블로 통합하는 작업.

# 작업 순서

MySQL의 LOCAL INFILE 활성화 여부 확인
필요시 LOCAL INFILE 활성화

데이터베이스 생성 및 선택
CSV 구조에 맞는 테이블 생성
CSV 파일을 각각의 테이블에 Import

두 테이블의 데이터를 UNION ALL로 통합
Customer ID 컬럼명을 Customer_ID로 변경
데이터 건수와 날짜 범위 확인

# 주요 SQL 기능

SHOW GLOBAL VARIABLES: MySQL 전역 설정 확인
SET GLOBAL: MySQL 전역 설정 변경
CREATE DATABASE: 데이터베이스 생성
CREATE TABLE: 테이블 생성
LOAD DATA LOCAL INFILE: CSV 데이터 가져오기
UNION ALL: 두 테이블의 데이터 결합
ALTER TABLE: 테이블 구조 변경
SHOW COLUMNS: 컬럼 정보 확인

# 데이터 확인 결과

데이터셋: Online Retail II
데이터베이스: uk
통합 테이블: online_retail
데이터 기간: 2009.12.01 ~ 2011.12.09
전체 데이터 건수: 1,067,371 개

# 참고 사항
CSV 파일 경로는 개인 PC 환경에 따라 변경해야 한다.
LOCAL INFILE 사용이 제한되어 있을 경우 MySQL 서버 및 클라이언트 설정을 확인해야 한다.