/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GEMDPIDT_Change                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep 27 2006 10:17AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GEMDPIDT_Change                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'GEMDPIDT_Change')
begin
    DROP procedure GEMDPIDT_Change
end
go
Create Trigger GEMDPIDT_Change
    On GEMDPIDT
    For insert, update, delete
As


declare @RET_STATUS Int
       ,@sMsg       varchar(300)
       ,@JOB_TYPE   varchar(10)
       ,@DEL_YN     varchar(1)



declare  @PUTIN_CLS        VarChar(01)
        ,@DEPT_CD          Varchar(5)
        ,@YR               Varchar(4)
        ,@SEQ              numeric(05)
        ,@PUTIN_DTE        Varchar(10)
        ,@LINE_NO          numeric(05)
        ,@ASSET_CLS        Varchar(1)
        ,@MTR_CD           Varchar(7)
        ,@MTR_SUBCD        Varchar(3)
        ,@OLD_PRC          numeric(12,2)
        ,@NEW_PRC          numeric(12,2)
        ,@OLD_QTY          numeric(12,2)
        ,@OLD_PUTIN_MONY   numeric(16,2)
        ,@NEW_QTY      numeric(12,2)
        ,@NEW_PUTIN_MONY   numeric(16,2)
        ,@PUTIN_QTY        numeric(12,2)
        ,@BACK_POUT_QTY    numeric(12,2)
        ,@PUTIN_MONY       numeric(16,2)
        ,@maxtrans         numeric(16,2)

    SELECT  @RET_STATUS        = 0
           ,@sMsg              = null
           ,@JOB_TYPE          = 'UPDATE'
           ,@DEL_YN            = 'N'
           ,@PUTIN_CLS         = null
           ,@DEPT_CD           = null
           ,@YR                = null
       ,@SEQ               = 0
           ,@PUTIN_DTE         = null
           ,@LINE_NO           = 0
           ,@ASSET_CLS         = null
           ,@MTR_CD            = null
           ,@MTR_SUBCD         = null
           ,@OLD_PRC= 0
           ,@NEW_PRC           = 0
           ,@OLD_QTY           = 0
           ,@OLD_PUTIN_MONY    = 0
           ,@NEW_QTY           = 0
           ,@NEW_PUTIN_MONY    = 0
           ,@PUTIN_QTY         = 0
           ,@BACK_POUT_QTY     = 0
           ,@PUTIN_MONY        = 0
           ,@maxtrans          = 0



    /*inserted가 없으면 DELETE모드 */
    SELECT @JOB_TYPE = (case when COUNT(1) = 0 then 'DELETE' else 'UPDATE' end)
      FROM inserted

    /*deleted가 없으면 INSERT모드  */
    if @JOB_TYPE <> 'DELETE'
    begin
       SELECT @JOB_TYPE = (case when COUNT(1) = 0 then 'INSERT' else 'UPDATE' end)
         FROM deleted
    end


    if @JOB_TYPE = 'INSERT'
    begin
       declare curGEMDPIDT cursor for
  SELECT  A.PUTIN_CLS                 -- 입고구분
                 ,A.DEPT_CD            -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO          -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD                    -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,0                           -- old추정단가
           ,A.PRC                       -- new추정단가
                 ,0                           -- old입고수량(12,2)
                 ,0                           -- old입고금액(16,2)
                 ,IsNull(A.QTY,0)             -- new입고수량(12,2)
                 ,IsNull(A.PUTIN_MONY,0)      -- new입고금액
          FROM inserted A
    end
    else if @JOB_TYPE = 'DELETE'
    begin
       declare curGEMDPIDT cursor for
          SELECT  A.PUTIN_CLS                 -- 입고구분
        ,A.DEPT_CD                   -- 부서코드
                 ,A.YR                        -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO                   -- Line
                 ,A.ASSET_CLS          -- 자산구분
                 ,A.MTR_CD  -- 물품코드
                 ,A.MTR_SUBCD                 -- 물품부코드
                 ,A.PRC                       -- old추정단가
                 ,0                           -- new추정단가
           ,IsNull(A.QTY,0)             -- old입고수량(12,2)
                 ,IsNull(A.PUTIN_MONY,0)      -- old입고금액(16,2)
                 ,0                           -- new입고수량(12,2)
                 ,0-- new입고금액
            FROM deleted A

       select @DEL_YN = 'Y'
    end
    else
    begin
       declare curGEMDPIDT cursor for
          SELECT A.PUTIN_CLS                 -- 입고구분
                 ,A.DEPT_CD                   -- 부서코드
                 ,A.YR              -- 년도
                 ,A.SEQ                       -- 일련번호
                 ,A.LINE_NO  -- Line
                 ,A.ASSET_CLS                 -- 자산구분
                 ,A.MTR_CD        -- 물품코드
                 ,A.MTR_SUBCD       -- 물품부코드
                 ,B.PRC                       -- old추정단가
                 ,A.PRC                       -- new추정단가
                 ,IsNull(B.QTY,0) * -1         -- old입고수량(12,2)
                 ,IsNull(B.PUTIN_MONY,0)* -1  -- old입고금액(16,2)
                 ,IsNull(A.QTY,0)             -- new입고수량(12,2)
                 ,IsNull(A.PUTIN_MONY,0)      -- new입고금액
            FROM inserted A, deleted B
           WHERE A.PUTIN_CLS  = B.PUTIN_CLS
 AND A.DEPT_CD    = B.DEPT_CD
             AND A.YR         = B.YR
             AND A.SEQ        = B.SEQ
             AND A.LINE_NO    = B.LINE_NO

    end

   open curGEMDPIDT
   fetch curGEMDPIDT into  @PUTIN_CLS
                          ,@DEPT_CD
                          ,@YR
                          ,@SEQ
                          ,@LINE_NO
                          ,@ASSET_CLS
                          ,@MTR_CD
                          ,@MTR_SUBCD
                          ,@OLD_PRC
                          ,@NEW_PRC
                          ,@OLD_QTY
                          ,@OLD_PUTIN_MONY
                          ,@NEW_QTY
                          ,@NEW_PUTIN_MONY


   while @@sqlstatus = 0
   begin
      -- 2005-01-08 입고공통에 존재하지 않을경우 error리턴
      select @PUTIN_DTE = PUTIN_DTE
        From GEMDPICT
       Where PUTIN_CLS = @PUTIN_CLS
         And DEPT_CD   = @DEPT_CD
         And YR= @YR
         And SEQ       = @SEQ

      if rtrim(@PUTIN_DTE) is null
      begin
         ROLLBACK TRIGGER WITH RAISERROR 20010 '입고공통(GEMDPICT)정보가 없습니다.'
      end


      select @PUTIN_QTY      = ( case when @PUTIN_CLS = 'C' then 0 else Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0) end)
    ,@BACK_POUT_QTY  = ( case when @PUTIN_CLS = 'C' then Isnull(@OLD_QTY,0) + Isnull(@NEW_QTY,0) else 0 end)
            ,@PUTIN_MONY     = ( case when @PUTIN_CLS = 'C' then 0 else Isnull(@OLD_PUTIN_MONY,0)+ Isnull(@NEW_PUTIN_MONY,0) end)

      --------------------------------------------------------------------
      --  품목별 일통계테이블 수정 프로시져 호출
      --  입고일부터 다음 재고조정일까지 현재고량, 이동평균단가 수정
      --------------------------------------------------------------------
      Exec @RET_STATUS = SETGEMTSTDT   @ASSET_CLS              /* 자산구분        */
                                      ,@MTR_CD                 /* 물품코드        */
                                      ,@MTR_SUBCD              /* 물품부코드    */
                                      ,@PUTIN_DTE              /* 일자            */
                                      ,@PUTIN_QTY              /* 입고수량        */
                                      ,0                       /* 불출수량       */
                                      ,0                       /* 반납입고수량    */
                                      ,@BACK_POUT_QTY          /* 반납불출수량    */
                                      ,0                       /* 재고조정수량    */
                                      ,@PUTIN_MONY             /* 입고금액        */
                                      ,@DEL_YN                 /* 삭제여부        */
                                      ,@sMsg output            /* MSG처리         */
      If @RET_STATUS <> 0
      Begin
         ROLLBACK TRIGGER WITH RAISERROR 20200 'mdogoldi_insert_error 0' --@sMsg
      End

      --------------------------------------------------------------------
      --  ocs로 금관련 입고내역 전송.
      --------------------------------------------------------------------
      IF @JOB_TYPE = 'INSERT' BEGIN
      --IF @JOB_TYPE = 'UPDATE' BEGIN
          --select * from ocs..mdogoldi
          --select *from ocs..mdogoldm
  If exists (select 1
                       from ocs..mdogoldm
                       where mtr_cd        = @MTR_CD
                         And mtr_subcd     = @MTR_SUBCD
                         And use_yn        = 'Y')
            Begin
        select @maxtrans = ISNULL(MAX(trans_seq),0) + 1   from ocs..mdogoldi
                where trans_yy = substring(@PUTIN_DTE,1,4)
                --Print '         %1!, %2!', @maxtrans, @PUTIN_DTE
                 insert into ocs..mdogoldi
           (trans_yy, trans_seq,mtr_cd, mtr_subcd, in_date, in_qty, unit, in_user_id, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, price, in_amt)
                values
                (substring(@PUTIN_DTE,1,4), @maxtrans, @MTR_CD, @MTR_SUBCD, CONVERT(DATETIME,@PUTIN_DTE), @NEW_QTY, '', 'MIS',@PUTIN_CLS, @DEPT_CD, @YR, @SEQ, @LINE_NO, @NEW_PRC, @NEW_PUTIN_MONY)                --select @YR, ISNULL(MAX(trans_seq),0) + 1, @MTR_CD, @MTR_SUBCD, CONVERT(DATETIME,@PUTIN_DTE), @NEW_QTY, '', 'MIS',@PUTIN_CLS, @DEPT_
CD, @YR, @SEQ, @LINE_NO, @NEW_PRC, @NEW_PUTIN_MONY
                --select @YR, @maxtrans, @MTR_CD, @MTR_SUBCD, CONVERT(DATETIME,@PUTIN_DTE), @NEW_QTY, '', 'MIS',@PUTIN_CLS, @DEPT_CD, @YR, @SEQ, @LINE_NO, @NEW_PRC, @NEW_PUTIN_MONY
                 -- from ocs..mdogoldi OCS
                 --where @MTR_CD + @MTR_SUBCD IN (select mtr_cd + mtr_subcd
                 --                                 from ocs..mdogoldm
                 -- where use_yn = 'Y')
                    IF @@ERROR <> 0
               Begin
                       ROLLBACK TRIGGER WITH RAISERROR 20200 'mdogoldi_insert_error 1'
                    End
           end
      END IF @JOB_TYPE = 'UPDATE'
      BEGIN
        set @JOB_TYPE = 'UPDATE'
        If exists (select 1
                   from ocs..mdogoldm
                   where mtr_cd        = @MTR_CD
                     And mtr_subcd     = @MTR_SUBCD
                     And use_yn        = 'Y')
        Begin
            DELETE FROM ocs..mdogoldi
       WHERE PUTIN_CLS = @PUTIN_CLS
                AND DEPT_CD = @DEPT_CD
                AND YR = @YR
                AND SEQ = @SEQ
                AND LINE_NO = @LINE_NO

            IF @@ERROR <> 0
            Begin
                ROLLBACK TRIGGER WITH RAISERROR 20200 'mdogoldi_Update_error 5'
            End

            select @maxtrans = ISNULL(MAX(trans_seq),0) + 1   from ocs..mdogoldi
            where trans_yy = substring(@PUTIN_DTE,1,4)

            insert into ocs..mdogoldi
              (trans_yy, trans_seq,mtr_cd, mtr_subcd, in_date, in_qty, unit, in_user_id, PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO, price, in_amt)
            values
                (substring(@PUTIN_DTE,1,4), @maxtrans, @MTR_CD, @MTR_SUBCD, CONVERT(DATETIME,@PUTIN_DTE), @NEW_QTY, '', 'MIS',@PUTIN_CLS, @DEPT_CD, @YR, @SEQ, @LINE_NO, @NEW_PRC, @NEW_PUTIN_MONY)
            IF @@ERROR <> 0
            Begin
                ROLLBACK TRIGGER WITH RAISERROR 20200 'mdogoldi_Update_error 1'
            End
    end
      END IF @JOB_TYPE = 'DELETE'
      BEGIN
          DELETE FROM ocs..mdogoldi
           WHERE PUTIN_CLS = @PUTIN_CLS
             AND DEPT_CD = @DEPT_CD
             AND YR = @YR
             AND SEQ = @SEQ
             AND LINE_NO =@LINE_NO

              IF @@ERROR <> 0
              Begin
                 ROLLBACK TRIGGER WITH RAISERROR 20200 'mdogoldi_insert_error 5'
              End
      END

      fetch curGEMDPIDT into  @PUTIN_CLS
                             ,@DEPT_CD
                             ,@YR
                             ,@SEQ
                             ,@LINE_NO
                             ,@ASSET_CLS
                             ,@MTR_CD
                             ,@MTR_SUBCD
             ,@OLD_PRC
                             ,@NEW_PRC
                             ,@OLD_QTY
                             ,@OLD_PUTIN_MONY
                             ,@NEW_QTY
                             ,@NEW_PUTIN_MONY


   end /*end-while @@sqlstatus = 0 */
   /* Cursor Close */
   close curGEMDPIDT

   /* Cusor Deallocate */
   deallocate cursor curGEMDPIDT

Return



