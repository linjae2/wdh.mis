DROP TABLE dbo.GW_REPORT
GO
CREATE TABLE dbo.GW_REPORT(
        LOGIN_ID        VARCHAR(5) NOT NULL, -- 로그인사번
        JOB_DTE         VARCHAR(8) DEFAULT CONVERT(VARCHAR(8),GETDATE(),112) NOT NULL, -- 기안일자
        DOC_CLS         VARCHAR(5) NOT NULL, -- 문서코드
        DOC_NO          INT DEFAULT 0 NOT NULL, -- 문서번호 (동일문서를 같은날짜에 여러번 처리할경우 순번)
        DOC_REC         INT DEFAULT 0 NOT NULL, -- 문서코드 (해당문서에 여러건의 데이터가 존재할경우)
        CONTENTS        TEXT NULL, -- 내용
        PK_COLS         VARCHAR(50) NULL, -- 키컬럼 ( 내용에 포함된 자료의 PK 컬럼 정보)
        DRAFT_SQL       VARCHAR(500) NULL, -- 접수처리 (기안 접수처리에 사용할 UPDATE SQL문장)
        REJEC_SQL       VARCHAR(500) NULL, -- 삭제처리
        END_SQL         VARCHAR(500) NULL, -- 완료처리
        APPROVER        VARCHAR(5) NULL, -- 결재자 (최종결재처리자 - 완료처리 SQL에서 처리할 것임.)
        EDIT_ID         VARCHAR(5) NULL, -- 수정자
        EDIT_DTE        VARCHAR(8) NULL, -- 수정일자
        INS_DTE         VARCHAR(8)DEFAULT CONVERT(VARCHAR(8),GETDATE(),112) NOT NULL -- 자료생성일
)
GO
ALTER TABLE dbo.GW_REPORT ADD PRIMARY KEY (LOGIN_ID, JOB_DTE, DOC_CLS, DOC_NO, DOC_REC)
GO

/*
url string
?empno=login_id	&form=doc_cls	&field=doc_no

휴가원 : VAC
*/




select d.* from syscolumns d where exists (select 1 from sysobjects m where m.name = 'GAWRKSAT' and m.id = d.id)

