BEGIN TRANSACTION

--비품입고명세
delete from GEEMMIDT



--비품입고공통
delete
  from GEEMMICT


--비품원장
delete
  from GEEMMSTT

--비품일통계
delete
  from GEEMMLDT
 where DTE IN ( '2004-09-01', '2004-09-21')

INSERT INTO GEEMMSTT
            (USE_DEPT_CD
            ,WARD_CD
            ,ASSET_CLS
            ,MTR_CD
            ,MTR_SUBCD
            ,CURR_STCK_QTY  )
    SELECT  '14AA'
           ,USE_DEPT_CD
           ,'1'
           ,isnull(NEW_MTR_CD,MTR_CD)
           ,'01'
           ,QTY
       FROM mis1..USE_14AA
     WHERE MTR_CD <>  'PEP5I'


INSERT INTO GEEMMLDT
           (USE_DEPT_CD
           ,WARD_CD
           ,ASSET_CLS
           ,MTR_CD
           ,MTR_SUBCD
           ,DTE
           ,B_M_STCK_QTY
           ,PUTIN_SUM_QTY
           ,TOUT_SUM_QTY
           ,BACK_PUTIN_SUM_QTY
           ,BACK_POUT_SUM_QTY)
   SELECT '14AA'
          ,USE_DEPT_CD
          ,'1'
          ,isnull(NEW_MTR_CD,MTR_CD)
          ,'01'
          ,'2004-09-00'
          ,QTY
          ,0
          ,0
          ,0
          ,0
     FROM mis1..USE_14AA
    WHERE MTR_CD <>  'PEP5I'


--입고 9월21일자 재생성-트리거에 의해 비품입고트리거 반영
insert into GEEMMICT
select *
  from GEEMMICT0921

insert into GEEMMIDT
select *
  from GEEMMIDT0921

select  A.*
       ,B.CURR_STCK_QTY
  from GEEMMLDT  A
       ,GEEMMSTT B
  where A.USE_DEPT_CD = B.USE_DEPT_CD
    and A.WARD_CD      = B.WARD_CD
    AND A.ASSET_CLS   = B.ASSET_CLS
    AND A.MTR_CD      = B.MTR_CD
    AND A.MTR_SUBCD   = B.MTR_SUBCD
ORDER BY A.WARD_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, A.DTE

delete from GEEMMLDT
where USE_DEPT_CD = '14AA'
and WARD_CD = '13CA'
and MTR_CD  = 'TRMI'
and DTE = '2004-11-19'

commit transaction
rollback transaction

