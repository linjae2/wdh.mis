/*****************************************************************************/
/*  PROJECT 명   :  자산관리부 불출                                           */
/*  DB 명        :                               */
/*  Procedure ID :                                                       */
/*  내    용     :                                                       */
/*  개발일자     :                                                       */
/*  개 발 자     :                                           */
/*****************************************************************************/
-- Else (Case When  @TOT_DEMND_QTY > (@TOUT_SUM_QTY - @fQty)  Then 'N' Else 'Y' End) End),
if exists (select 1 from sysobjects where name = 'GEMDPODT_D')
   drop trigger GEMDPODT_D
go

Create Trigger GEMDPODT_D
    On GEMDPODT
    For Delete
As
-------------------------------------------------------------------------------------------------------------
 Declare @TOUT_END_CD varchar(01),
         @CONV_QTY Float,
         @fQty Float,
         @fDmdQty Float,
         @SDmdQty Float,
         @IP_SEQ Int,
         @TOUT_SUM_QTY Float,
         @TOT_DEMND_QTY Float,
         @TOUT_ACCU_QTY Float,
         @TOUT_DMD_QTY Float,
         @RET_STATUS Int

 Declare @TOUT_CLS  varchar(01),
         @DEPT_CD varchar(05),
         @YR  varchar(04),
         @SEQ Int,
         @LINE_NO Int,
         @ASSET_CLS varchar(01),
         @MTR_CD  varchar(07),
         @MTR_SUBCD varchar(02),
         @QTY Float,
         @DMD_QTY Float,
         @CHA_RSN varchar(01),
         @AVE_PRC Float,
         @TOUT_MONY Float,
         @IVPJ_CD varchar(10)

 Declare @RECE_DEPT_CD  varchar(05),
         @SUB_DOC_NO    varchar(15),
         @TOUT_DTE  varchar(10),
         @BACK_RSN  varchar(01),
         @MTR_CNT   Int,
         @TOT_MONY  Float,
         @TOUT_CLS_CD   varchar(01),
         @EQUIP_MGTNO   varchar(10),
         @ID    varchar(05),
         @USER_DATE varchar(10),
         @DMD_CLS varchar(01),
         @DMD_CLS_DEPT_CD varchar(05),
         @DMD_CLS_YR varchar(04),
         @DMD_CLS_SEQ int
         
 Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------        
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'         
         

----------------------------------------------------------------------------------------------------------
   Select @TOUT_END_CD = '',@CONV_QTY = 0,@fQty = 0,@IP_SEQ = 0,@TOUT_SUM_QTY = 0,@TOT_DEMND_QTY = 0,
          @TOUT_ACCU_QTY = 0,@fDmdQty = 0,@TOUT_DMD_QTY = 0,@SDmdQty = 0,@RET_STATUS = 0
   Select @TOUT_CLS = '',@DEPT_CD = '',@YR = '',@SEQ = 0,@LINE_NO = 0 ,@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD = '',
          @QTY = 0,@DMD_QTY = 0,@CHA_RSN = '',@AVE_PRC = 0,@TOUT_MONY = 0,@IVPJ_CD = '',@TOUT_DMD_QTY = 0
   Select @RECE_DEPT_CD = '',@SUB_DOC_NO = '',@TOUT_DTE = '',@BACK_RSN  = '',@MTR_CNT  = 0,@TOT_MONY = 0,
          @TOUT_CLS_CD  = '',@EQUIP_MGTNO   = '',@ID    = '',@USER_DATE = '',@DMD_CLS = '',@DMD_CLS_DEPT_CD = '',@DMD_CLS_YR = '',@DMD_CLS_SEQ = 0
   ----------------------------------------------------------------------------------------------------------
   ------- 불출명세(GEMDPODT)
   ----------------------------------------------------------------------------------------------------------
   declare curGEMDPODT cursor for
      SELECT  TOUT_CLS,             -- 불출구분
              DEPT_CD,              -- 부서코드
              YR,                   -- 년도
              SEQ,                  -- SQL
              LINE_NO,              -- Line
              ASSET_CLS,            --자산구분
              MTR_CD,               --물품코드
              MTR_SUBCD,            --물품부코드
              IsNull(QTY,0),        -- 수량
              IsNull(TOUT_MONY,0),  -- 불출금액
              IsNull(DMD_QTY,0),    -- 청구수량
              CHA_RSN,              -- 변경사유
              IsNull(AVE_PRC,0),    -- 이동평균단가
              IVPJ_CD 
        FROM deleted
          
   open curGEMDPODT
   fetch curGEMDPODT into  @TOUT_CLS  ,
                           @DEPT_CD   ,
                           @YR        ,
                           @SEQ       ,
                           @LINE_NO   ,
                           @ASSET_CLS ,
                           @MTR_CD    ,
                           @MTR_SUBCD ,
                           @QTY       ,
                           @TOUT_MONY ,
                           @DMD_QTY   ,
                           @CHA_RSN   ,
                           @AVE_PRC   ,
                           @IVPJ_CD   
                          
   while @@sqlstatus = 0
   begin                          
                             
      ----------------------------------------------------------------------------------------------------------
      ------- 불출공통(GEMDPOCT)
      ----------------------------------------------------------------------------------------------------------
      Select @RECE_DEPT_CD= RECE_DEPT_CD,           --수신부서코드
             @DMD_CLS     = Left(SUB_DOC_NO,1),    --청구구분
             @DMD_CLS_DEPT_CD=str_replace(Substring(SUB_DOC_NO,2,5),'-',''), --청구부서
             @DMD_CLS_YR  = Substring(SUB_DOC_NO,7,4), --청구년도
             @DMD_CLS_SEQ = Convert(int,IsNull(Substring(SUB_DOC_NO,11,5),'')),-- 청구일련번호
             @SUB_DOC_NO  = SUB_DOC_NO,     --참조장표번호  2004-09-30
             @TOUT_DTE    = TOUT_DTE,       --불출일자
             @BACK_RSN    = BACK_RSN,       --반납사유
             @MTR_CNT     = MTR_CNT,        --물품건수
             @TOT_MONY    = TOT_MONY,      -- 합계금액
             @TOUT_CLS_CD = TOUT_CLS_CD,   --불출구분코드
             @EQUIP_MGTNO = EQUIP_MGTNO,   --장비관리번호
             @IP_SEQ      = IP_SEQ,        --사용부서 입고 SEQ
             @ID          = ID,
             @USER_DATE   = USER_DATE 
        From GEMDPOCT
      Where TOUT_CLS = @TOUT_CLS
        And DEPT_CD  = @DEPT_CD
        And YR       = @YR
        And SEQ      = @SEQ
      ----------------------------------------------------------------------------------------------------------
      Select @fQty    = @QTY
      Select @fDmdQty = @DMD_QTY
      ----------------------------------------------------------------------------------------------------------
      -- 불출
      ----------------------------------------------------------------------------------------------------------
      If @TOUT_CLS = 'B'
      Begin
         ----------------------------------------------------------------------------------------------------------
         -- 청구
         ----------------------------------------------------------------------------------------------------------
         If IsNull(@DMD_CLS,'') <> ''
         Begin
            ----------------------------------------------------------------------------------------------------------
            -- 청구 공통 ('' = 불출하나도없다 ,N = 하나라도 불출 ,Y = 불출완료)
            ----------------------------------------------------------------------------------------------------------
            -- 2004-09-30 해당 청구번호로 불출된 모든 불출수량으로 불출누계수량을 조회하게 수정
            select @TOUT_SUM_QTY = isnull(sum(QTY),0)
              from GEMDPODT 
             where exists ( select 'Y'
                              from GEMDPOCT B
                             where B.SUB_DOC_NO = @SUB_DOC_NO
                               and B.TOUT_CLS   = GEMDPODT.TOUT_CLS
                               and B.DEPT_CD    = GEMDPODT.DEPT_CD
                               and B.YR         = GEMDPODT.YR
                               and B.SEQ        = GEMDPODT.SEQ ) 
                               
            
            Select  /*2004-09-30 삭제 @TOUT_SUM_QTY  = IsNull(TOUT_SUM_QTY,0),  --불출누계수량 */
                    @TOT_DEMND_QTY = IsNull(TOT_DEMND_QTY,0)  --총청구수량
            From GEREQCMT
            Where DMD_CLS = @DMD_CLS
              And DEPT_CD = @DMD_CLS_DEPT_CD
              And YR      = @DMD_CLS_YR
              And SEQ     = @DMD_CLS_SEQ
            ----------------------------------------------------------------------------------------------------------
            Update GEREQCMT Set
              /*2004-09-30  삭제 TOUT_END_CD = (Case When (@TOUT_SUM_QTY - @fQty) = 0 Then Null Else 'Y' End), 
                TOUT_SUM_QTY = @TOUT_SUM_QTY - @fQty,                                               */
                TOUT_END_CD  = (case when @TOUT_SUM_QTY = @TOT_DEMND_QTY then 'Y'                                      
                                     when (( @TOUT_SUM_QTY <> @TOT_DEMND_QTY ) and 
                                          ( @TOUT_SUM_QTY > 0              )  ) then 'N' 
                                     when @TOUT_SUM_QTY = 0                     then null
                                 else null 
                                 end),
                TOUT_SUM_QTY = @TOUT_SUM_QTY,
                ID           = @ID,
                USER_DATE    = @USER_DATE
            Where DMD_CLS = @DMD_CLS
              And DEPT_CD = @DMD_CLS_DEPT_CD
              And YR      = @DMD_CLS_YR
              And SEQ     = @DMD_CLS_SEQ
            If @@ERROR <> 0
            Begin
      
               ROLLBACK TRIGGER WITH RAISERROR 20100 'Update GEREQCMT Error 발생.' 
            End
            ----------------------------------------------------------------------------------------------------------
            -- 청구 명세 ger_upd_GEREQDET02
            ----------------------------------------------------------------------------------------------------------
            -- 2004-09-30 해당 청구번호로 불출된 해당 물품의 불출수량으로 불출누적수량 조회하게 수정
            select @TOUT_ACCU_QTY = isnull(sum(QTY),0)
              from GEMDPODT 
             where exists ( select 'Y'
                              from GEMDPOCT B
                             where B.SUB_DOC_NO = @SUB_DOC_NO
                               and B.TOUT_CLS   = GEMDPODT.TOUT_CLS
                               and B.DEPT_CD    = GEMDPODT.DEPT_CD
                               and B.YR         = GEMDPODT.YR
                               and B.SEQ        = GEMDPODT.SEQ ) 
              And ASSET_CLS = @ASSET_CLS
              And MTR_CD    = @MTR_CD
              And MTR_SUBCD = @MTR_SUBCD                               
            
            
            
            
            
            Select /* 2004-09-30 삭제 @TOUT_ACCU_QTY = IsNull(TOUT_ACCU_QTY,0), -- 불출누적수량 */
                   @TOUT_DMD_QTY  = IsNull(DMD_QTY,0)        -- 청구수량
            From GEREQDET
            Where DMD_CLS = @DMD_CLS
              And DEPT_CD = @DMD_CLS_DEPT_CD
              And YR      = @DMD_CLS_YR
              And SEQ     = @DMD_CLS_SEQ
              And ASSET_CLS = @ASSET_CLS
              And MTR_CD    = @MTR_CD
              And MTR_SUBCD = @MTR_SUBCD
            ----------------------------------------------------------------------------------------------------------
            Update GEREQDET Set
               /* 2004-09-30 삭제  
                TOUT_END_CD   = (Case When (@TOUT_ACCU_QTY - @fQty) = 0 Then Null Else 'Y' End),
                TOUT_ACCU_QTY =  @TOUT_ACCU_QTY - @fQty
               */ 
               TOUT_END_CD   =   (case when @TOUT_ACCU_QTY = @TOUT_DMD_QTY then 'Y' 
                                       when (( @TOUT_ACCU_QTY <> @TOUT_DMD_QTY) and 
                                             ( @TOUT_ACCU_QTY > 0           )) then 'N' 
                                       when @TOUT_ACCU_QTY = 0                     then null           
                                       else null 
                                   end) ,
               TOUT_ACCU_QTY = @TOUT_ACCU_QTY               
            Where DMD_CLS = @DMD_CLS
              And DEPT_CD = @DMD_CLS_DEPT_CD
              And YR      = @DMD_CLS_YR
              And SEQ     = @DMD_CLS_SEQ
              And ASSET_CLS = @ASSET_CLS
              And MTR_CD    = @MTR_CD
              And MTR_SUBCD = @MTR_SUBCD
            If @@ERROR <> 0
            Begin
      
               ROLLBACK TRIGGER WITH RAISERROR 20200 'Update GEREQDET Error 발생.' 
            End
         End
         
         ----------------------------------------------------------------------------------------------------------
         -- 물품재고
         ----------------------------------------------------------------------------------------------------------
         Exec @RET_STATUS = CALQTYGEMTSTDT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,0,0,@fQty,0,0,0,0,'Y', @sMsg output
         If @RET_STATUS <> 0
         Begin
      
            ROLLBACK TRIGGER WITH RAISERROR 20600 @sMsg
         End      
         
         ----------------------------------------------------------------------------------------------------------
         -- 사용부서 재고관리 여부 확인 - 사용부서 재고원장테이블조회 geu_sel_GEUSDSTT03
         ----------------------------------------------------------------------------------------------------------
         If exists(Select 1 From GEUSDSTT
                   Where USE_DEPT_CD  = @RECE_DEPT_CD
                     And MANA_DEPT_CD = @DEPT_CD And ASSET_CLS = @ASSET_CLS
                     And MTR_CD       = @MTR_CD  And MTR_SUBCD = @MTR_SUBCD)
         Begin
                  -------------- 사용부서 재고관리 여부 확인 - 사용부서 재고원장테이블조회-----------
             Select @CONV_QTY = IsNull((Select Case When IsNull(CONV_QTY,0) = 0 Then 1 Else CONV_QTY End
                                        From GEUSDSTT Where USE_DEPT_CD  = @RECE_DEPT_CD
                                         And MANA_DEPT_CD = @DEPT_CD And ASSET_CLS = @ASSET_CLS
                                         And MTR_CD       = @MTR_CD  And MTR_SUBCD = @MTR_SUBCD),1)
             Select @fQty    = @QTY    * @CONV_QTY
             Select @SDmdQty = @DMD_QTY* @CONV_QTY
             ----------------------------------------------------------------------------------------------------------
             --사용부서 입고명세 테이블 delete geu_del_GEUSDIDT01
             ----------------------------------------------------------------------------------------------------------
             Delete GEUSDIDT
             Where PUTIN_CLS = 'A'
               And DEPT_CD = @RECE_DEPT_CD
               And YR      = @YR
               And SEQ     = @IP_SEQ
               And LINE_NO = @LINE_NO
             If @@ERROR <> 0
             Begin
      
                ROLLBACK TRIGGER WITH RAISERROR 20300 'Delete GEUSDIDT Error 발생.' 
             End
             ----------------------------------------------------------------------------------------------------------
             --사용부서 입고공통 테이블 수정
             ----------------------------------------------------------------------------------------------------------
             If exists(Select 1 From GEUSDIDT
                            Where PUTIN_CLS = 'A' And DEPT_CD = @RECE_DEPT_CD
                             And YR = @YR  And SEQ = @IP_SEQ)
             Begin
                Update GEUSDICT Set
                   MTR_CNT  = IsNull(MTR_CNT,0) - 1
                Where PUTIN_CLS = 'A'
                  And DEPT_CD   = @RECE_DEPT_CD
                  And YR        = @YR
                  And SEQ       = @IP_SEQ
                If @@ERROR <> 0
                Begin
      
                   ROLLBACK TRIGGER WITH RAISERROR 20400 'Update GEUSDICT Error 발생.' 
                End
             End Else
             Begin
                Delete From GEUSDICT
                Where PUTIN_CLS = 'A'
                  And DEPT_CD = @RECE_DEPT_CD
                  And YR      = @YR
                  And SEQ     = @IP_SEQ
                If @@ERROR <> 0
                Begin
      
                   ROLLBACK TRIGGER WITH RAISERROR 20500 'Delete GEUSDICT Error 발생.' 
                End
             End
         End
         
         Select @fQty    = @QTY /*2004-06-19 수량을 다시 불출수량으로 변경*/
      
      End
      ----------------------------------------------------------------------------------------------------------
      -- 반납불출
      ----------------------------------------------------------------------------------------------------------
      If @TOUT_CLS = 'C'  --반납
      Begin
         ----------------------------------------------------------------------------------------------------------
         -- 물품재고
         ----------------------------------------------------------------------------------------------------------
         Exec @RET_STATUS = CALQTYGEMTSTDT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,0,0,0,0,@fQty,0,0,'Y', @sMsg output
         If @RET_STATUS <> 0
         Begin
      
            ROLLBACK TRIGGER WITH RAISERROR 20700 @sMsg
         End
      End
      ----------------------------------------------------------------------------------------------------------
      -- 재고조정
      ----------------------------------------------------------------------------------------------------------
      If @TOUT_CLS = 'D'
      Begin
         Set @fDmdQty = 0
         ----------------------------------------------------------------------------------------------------------
         -- 물품재고
         ----------------------------------------------------------------------------------------------------------
         Exec @RET_STATUS = CALQTYGEMTSTDT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,0,0,0,0,0,@fQty,0,'Y', @sMsg output
         If @RET_STATUS <> 0
         Begin
            ROLLBACK TRIGGER WITH RAISERROR 20800 @sMsg
         End
      End
      ----------------------------------------------------------------------------------------------------------
      -- 이동평균단가,재고 원장의 단가, 수량, 금액, 가용재고 수정
      ----------------------------------------------------------------------------------------------------------
      Exec @RET_STATUS = SETGEMAVPRT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@TOUT_DTE,'',@fQty,@TOUT_MONY,'B-',@fDmdQty,'+', '', @sMsg output
      If @RET_STATUS <> 0
      Begin
         ROLLBACK TRIGGER WITH RAISERROR 20900 @sMsg
      End


      fetch curGEMDPODT into  @TOUT_CLS  ,
                              @DEPT_CD   ,
                              @YR        ,
                              @SEQ       ,
                              @LINE_NO   ,
                              @ASSET_CLS ,
                              @MTR_CD    ,
                              @MTR_SUBCD ,
                              @QTY       ,
                              @TOUT_MONY ,
                              @DMD_QTY   ,
                              @CHA_RSN   ,
                              @AVE_PRC   ,
                              @IVPJ_CD   
      
      
   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEMDPODT

   /* Cusor Deallocate */
   deallocate cursor curGEMDPODT      

Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------




