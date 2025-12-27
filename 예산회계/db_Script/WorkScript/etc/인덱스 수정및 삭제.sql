-- 테이블 정보를 조회한다.
sp_help mis1.dbo.GCBGTRDT

-- Primary key 로 추가하고자 하는 컬럼의 
-- 데이터가 null인 자료가 있는지 확인한다.
SELECT * 
  FROM mis1.dbo.GCBGTRDT
 WHERE TRANS_DTE IS NULL OR TRANS_SEQNO IS NULL

-- 컬럼에 Not Null 속성을 부여한다.
ALTER TABLE mis1.dbo.GCBGTRDT
MODIFY TRANS_DTE NOT NULL, 
       TRANS_SEQNO NOT NULL

-- 해당인덱스를 삭제한다.
ALTER TABLE mis1.dbo.GCBGTRDT 
 DROP CONSTRAINT GCBGTRDT_13412448021

-- 인덱스를 새로 생성한다.
ALTER TABLE mis1.dbo.GCBGTRDT
ADD CONSTRAINT GCBGTRDT_13412448021 
    PRIMARY KEY CLUSTERED(\
        FIS_YR, FIS_MONTH, 
        COST_UNT, BUD_CD, 
        ACCT_CD, BUD_SEQNO, 
        HOSPI, TRANS_DTE, 
        TRANS_SEQNO)
ON 'DEFAULT'

-- 테이블 정보를 조회한다.
sp_help mis1.dbo.GCBGTRDT

-- 일반적인 인덱스 삭제...
DROP INDEX GCBGTRDT.GCBGTRDT_idx

-- 인덱스 생성.
CREATE NONCLUSTERED INDEX mis1.dbo.GCBGTRDT 
    ON mis1.dbo.GCBGTRDT (FIS_YR)


