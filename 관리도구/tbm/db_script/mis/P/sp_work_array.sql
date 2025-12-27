/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : sp_work_array                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul 14 2006  6:13PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : sp_work_array                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'sp_work_array')
begin
    DROP procedure sp_work_array
end
gocreate procedure sp_work_array(
  @sid        varchar(10),
  @basedate   varchar(10),
  @appenddate varchar(10)
)
as
begin
      /* 경력사항 조회  */
      SELECT JOBTYPE_CD,POSRK_CD,MIN(DTE) START_DTE into #gaapoint
      FROM GAAPOINT
      WHERE ID  = @sid
      GROUP BY JOBTYPE_CD,POSRK_CD


      SELECT JOBTYPE_CD ,POSRK_CD,
      CASE WHEN START_DTE < @basedate THEN @basedate ELSE START_DTE END  START_DTE
      INTO #gaapoint_apply
      FROM #gaapoint
      WHERE START_DTE >= ISNULL((SELECT MAX(START_DTE) FROM #gaapoint
                                WHERE START_DTE < @basedate ),'19000101')


      insert INTO #gaapoint_apply
      SELECT JOBTYPE_CD ,POSRK_CD,
      CASE WHEN START_DTE <  @appenddate THEN  @appenddate ELSE START_DTE END  START_DTE
      FROM #gaapoint
      WHERE START_DTE >= ISNULL((SELECT MAX(START_DTE) FROM #gaapoint
                                 WHERE START_DTE < @appenddate ),'19000101')

    SELECT distinct A.JOBTYPE_CD, A.POSRK_CD, A.START_DTE                                                                                                                                     ,B.CODNAME JOBTYPE_NAME,C.CODNAME POSRK_NAME
    FROM #gaapoint_apply A,
    (SELECT CCCODEST.CODEGUBN, CCCODEST.CCD,CCCODEST.CODNAME, CCCODEST.ETC, CCCODEST.SORT, CCCODEST.YN, CCCODEST.CODNM2                                                                                             FROM CCCODEST WHERE CODEGUBN = '005') B,    (SELECT CCCODEST.CODEGUBN, CCCODEST.CCD,
CCCODEST.CODNAME, CCCODEST.ETC, CCCODEST.SORT, CCCODEST.YN, CCCODEST.CODNM2                                                        FROM CCCODEST WHERE CODEGUBN = '007') C
     WHERE A.JOBTYPE_CD *= B.CCD
       AND A.POSRK_CD   *= C.CCD
    ORDER BY START_DTE DESC

    drop table #gaapoint_apply

end

--exec sp_work_array 'D0026','20020731','19980731'

