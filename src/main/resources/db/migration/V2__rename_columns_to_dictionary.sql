-- ==========================================================================================
-- 컬럼명을 DB 약어 사전에 맞게 변경
-- 기준: atlas-flight-core-lib/docs/db-convention.md, db-dictionary.js
-- 컬럼 이름과 COMMENT 만 바꾼다. 타입·NULL 여부·기본값·테이블명·인덱스명은 그대로 둔다
-- ==========================================================================================

ALTER TABLE TBL_USER
    CHANGE COLUMN CUSTOMER_ID CUST_ID VARCHAR(30) NOT NULL COMMENT '고객_아이디',
    CHANGE COLUMN PASSWORD    PSWD    VARCHAR(255) NOT NULL COMMENT '비밀번호 — 해시(Base64)';
