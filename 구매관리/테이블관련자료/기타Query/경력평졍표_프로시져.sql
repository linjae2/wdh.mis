DROP PROCEDURE sp_work_array
GO
create procedure sp_work_array(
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

    SELECT distinct A.*,B.CODNAME JOBTYPE_NAME,C.CODNAME POSRK_NAME
    FROM #gaapoint_apply A,
    (SELECT * FROM CCCODEST WHERE CODEGUBN = '005') B,
    (SELECT * FROM CCCODEST WHERE CODEGUBN = '007') C
     WHERE A.JOBTYPE_CD *= B.CCD
       AND A.POSRK_CD   *= C.CCD
    ORDER BY START_DTE DESC

    drop table #gaapoint_apply

end

--exec sp_work_array 'D0026','20020731','19980731'
