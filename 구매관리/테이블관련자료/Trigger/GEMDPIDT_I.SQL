/*****************************************************************************/
/*  PROJECT 명   :   자산관리부  입고                                        */
/*  DB 명        :                                                           */
/*  Procedure ID :                                                           */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  개 발 자     :                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'GEMDPIDT_I')
   drop trigger GEMDPIDT_I
go

Create Trigger GEMDPIDT_I
    On GEMDPIDT
    For Insert
As
-------------------------------------------------------------------------------------------------------------
Declare @IpGoDate VarChar(01),
        @IPSUM_QTY Float,
        @CONV_QTY  Float,
        @PUTIN_SUM_QTY Float,
        @BUD_AGRE_NO VarChar(15),
        @BUY_LINE_NO Float,
        @Old_QTY Float,
        @Old_MONY Float,
        @New_QTY Float,
        @New_MONY Float,
        @RET_STATUS int


Declare @PUTIN_CLS VarChar(01),
        @DEPT_CD VarChar(05),
        @YR  VarChar(04),
        @SEQ numeric(05),
        @LINE_NO Float,
        @ASSET_CLS VarChar(01),
        @MTR_CD VarChar(07),
        @MTR_SUBCD VarChar(02),
        @QTY Float,
        @PRC Float ,
        @PUTIN_MONY Float,
        @MAKER_CD  VarChar(05),
        @CONT_POINT_QTY Float,
        @ACPTNO VarChar(05),
        @FXASSET_MGTNO VarChar(10),
        @EDI_NO VarChar(14),
        @IVPJ_CD VarChar(10)

Declare @SEND_DEPT_CD VarChar(05),
        @VENDOR_CD VarChar(05),
        @CONT_SEND_CD VarChar(01),
        @CONT_DEPT_CD VarChar(05),
        @CONT_YR VarChar(04),
        @CONT_SEQ Float,
        @PUTIN_DTE VarChar(10),
        @TOT_MONY Float,
        @MTR_CNT Float,
        @PUTIN_CLS_CD  VarChar(01),
        @BACK_RSN  VarChar(01),
        @DELAY_DAYS Float,
        @PLACE  Float,
        @ID VarChar(05),
        @USER_DATE VarChar(10),
        @SLP_YN VarChar(01),
        @IP_SEQ  numeric(05)     /* 2004-08-18 약국 자체사용부서입고처리 요청으로 추가 */


 Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                            --
    -------------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'




----------------------------------------------------------------------------------------------------------
   Select @IpGoDate = '',@BUD_AGRE_NO = '',@BUY_LINE_NO = 0,@RET_STATUS = 0
   Select @Old_QTY = 0.00,@Old_MONY = 0.00,@New_QTY = 0.00,@New_MONY = 0.00
   Select @IPSUM_QTY = 0.00,@CONV_QTY = 0.00,@CONT_POINT_QTY = 0.00,@PUTIN_SUM_QTY = 0.00
   Select @PUTIN_CLS = '',@DEPT_CD = '',@YR = '',@ASSET_CLS = '',@MTR_CD = '',@MTR_SUBCD= '',@MAKER_CD = '',
          @FXASSET_MGTNO = '',@EDI_NO = '',@IVPJ_CD = '',@ACPTNO = ''
   Select @SEQ = 0,@LINE_NO  = 0,@QTY = 0.00,@PRC = 0.00000,@PUTIN_MONY = 0.00,
          @CONT_SEQ = 0,@TOT_MONY = 0.00,@MTR_CNT = 0,@DELAY_DAYS = 0,@PLACE = 0
   Select @SEND_DEPT_CD = '',@VENDOR_CD = '',@CONT_SEND_CD = '',@CONT_DEPT_CD = '',@CONT_YR = '',@PUTIN_DTE = '',
          @PUTIN_CLS_CD = '',@BACK_RSN = '',@ID = '',@USER_DATE = '',@SLP_YN = '', @IP_SEQ=0





   ----------------------------------------------------------------------------------------------------------
   ------- 입고명세(GEMDPIDT)
   ----------------------------------------------------------------------------------------------------------   
   declare curGEMDPIDT cursor for
      SELECT PUTIN_CLS,         -- 입고구분
             DEPT_CD,           -- 부서코드
             YR,                -- 년도
             SEQ,               -- 일련번호
             LINE_NO,           -- Line
             ASSET_CLS,         -- 자산구분
             MTR_CD,            -- 물품코드
             MTR_SUBCD,         -- 물품부코드
             IsNull(QTY,0),               -- 입고수량(12,2)
             IsNull(PRC,0),               -- 단가(19,5)
             IsNull(PUTIN_MONY,0),        -- 입고금액(16,2)
             MAKER_CD,          -- 제조회사코드
             IsNull(CONT_POINT_QTY,0), -- 계약지시수량(12,2)
             ACPTNO,            -- 접수번호(15)
             FXASSET_MGTNO, -- 고정자산관리번호
             EDI_NO,            --제조회사EDI코드
             IVPJ_CD 
        FROM inserted
        
   Open curGEMDPIDT
   fetch curGEMDPIDT into  @PUTIN_CLS      , 
                           @DEPT_CD        , 
                           @YR             , 
                           @SEQ            , 
                           @LINE_NO        , 
                           @ASSET_CLS      , 
                           @MTR_CD         , 
                           @MTR_SUBCD      , 
                           @QTY            , 
                           @PRC            , 
                           @PUTIN_MONY     , 
                           @MAKER_CD       , 
                           @CONT_POINT_QTY , 
                           @ACPTNO         , 
                           @FXASSET_MGTNO  , 
                           @EDI_NO         , 
                           @IVPJ_CD         
   
   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0 
   begin  
           
      ----------------------------------------------------------------------------------------------------------
      ------- 입고공통(GEMDPICT)
      ----------------------------------------------------------------------------------------------------------
      Select @SEND_DEPT_CD  = SEND_DEPT_CD,                      -- 발신부서
             @VENDOR_CD     = VENDOR_CD,                         -- 공급처코드
             @CONT_SEND_CD  = Left(SUB_DOC_NO,1),                -- 계약납품구분
             @CONT_DEPT_CD  = str_replace(Substring(SUB_DOC_NO,2,5),'-',''), --청구부서
             @CONT_YR       = Substring(SUB_DOC_NO,7,4),            -- 계약납품년도
             @CONT_SEQ      = Convert(int,IsNull(Substring(SUB_DOC_NO,11,5),'')),-- 계약납품일련번호
             @PUTIN_DTE     = PUTIN_DTE,                        -- 입고일자
             @TOT_MONY      = Isnull(TOT_MONY,0),               -- 합계금액
             @MTR_CNT       = Isnull(MTR_CNT,0),                -- 수량
             @PUTIN_CLS_CD  = PUTIN_CLS_CD,                     -- 입고구분코드
             @BACK_RSN      = BACK_RSN,                         -- 반납사유
             @DELAY_DAYS    = DELAY_DAYS,                       -- 지체일수
             @PLACE         = Isnull(PLACE,0),                  -- 지체상금
             @ID            = ID,                               -- User-Id
             @USER_DATE     = USER_DATE,                        -- User-Date
             @SLP_YN        = SLP_YN,
             @IP_SEQ        = IP_SEQ                            -- 사용부서입고번호 2004-08-18추가
       From GEMDPICT
      Where PUTIN_CLS = @PUTIN_CLS
        And DEPT_CD   = @DEPT_CD
        And YR        = @YR
        And SEQ       = @SEQ
      ----------------------------------------------------------------------------------------------------------
      --if LEFT(@PUTIN_DTE,7) <= '2004-05' Begin
      --   ROLLBACK TRIGGER WITH RAISERROR 20100 'OLD DATA 수정 불가 .'
      --End
      ----------------------------------------------------------------------------------------------------------
      -- 입고
      ----------------------------------------------------------------------------------------------------------
      If @PUTIN_CLS = 'A'  -- 입고
      Begin
          ----------------------------------------------------------------------------------------------------------
          -- 일반계약에서 입고시키는 경우만 해당 - 계/납테이블의 예산합의번호가 존재하는 경우
          ----------------------------------------------------------------------------------------------------------
          If @CONT_SEND_CD = 'N'
          Begin   --gec_sel_GECDDETT03
            Select @BUD_AGRE_NO = BUD_AGRE_NO,
                   @BUY_LINE_NO = BUY_LINE_NO
            From  GECDDETT
            WHERE CONT_SEND_CD = @CONT_SEND_CD
              And DEPT_CD      = @CONT_DEPT_CD
              And YR           = @CONT_YR
              And SEQ          = @CONT_SEQ
              And LINE_NO      = @LINE_NO
              And RTrim(BUD_AGRE_NO) > ''
            If @BUD_AGRE_NO <> ''
            Begin
              Update GCBGAGRT Set  --gcb_upd_GCBGAGRT
                 ESTI_MONY  = IsNull(@PUTIN_MONY,0),
                 USED_MONY  = IsNull(@PUTIN_MONY,0)
              Where BUD_DTE = Substring(@BUD_AGRE_NO,1,8)
                And AGRENO  = Convert(Integer,Substring(@BUD_AGRE_NO,9,4))
                And ROWNO   = @BUY_LINE_NO
              If @@ERROR <> 0
              Begin
      
                 ROLLBACK TRIGGER WITH RAISERROR 20200 'Update GCBGAGRT Error 발생.'
              End
            End
          End
          ----------------------------------------------------------------------------------------------------------
          -- 거래처 별 통계 테이블 입고누계수량, 입고누계금액  update gev_sel_GEVNDSTT01
          ----------------------------------------------------------------------------------------------------------
          If Not exists(Select 1 From GEVNDSTT
                        Where VENDOR_CD = @VENDOR_CD And ASSET_CLS = @ASSET_CLS
                          And MTR_CD    = @MTR_CD    And MTR_SUBCD = @MTR_SUBCD
                          And YR_MON    = Substring(@PUTIN_DTE,1,7))
          Begin  --gev_ins_GEVNDSTT
            Insert into GEVNDSTT(VENDOR_CD,ASSET_CLS,MTR_CD,MTR_SUBCD,YR_MON,PUTIN_SUM_QTY,PUTIN_SUM_MONY)
              Values (@VENDOR_CD,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,Substring(@PUTIN_DTE,1,7),IsNull(@QTY,0),IsNull(@PUTIN_MONY,0))
            If @@ERROR <> 0
            Begin
      
               ROLLBACK TRIGGER WITH RAISERROR 20300 'Insert GEVNDSTT Error 발생.'
            End
          End Else
          Begin  -- gev_upd_GEVNDSTT01
            Update GEVNDSTT Set
                  PUTIN_SUM_QTY   = IsNull(PUTIN_SUM_QTY,0)  + IsNull(@QTY,0),
                  PUTIN_SUM_MONY  = IsNull(PUTIN_SUM_MONY,0) + IsNull(@PUTIN_MONY,0)
            Where VENDOR_CD = @VENDOR_CD
              And ASSET_CLS = @ASSET_CLS
              And MTR_CD    = @MTR_CD
              And MTR_SUBCD = @MTR_SUBCD
              And YR_MON    = Substring(@PUTIN_DTE,1,7)
            If @@ERROR <> 0
            Begin
      
               ROLLBACK TRIGGER WITH RAISERROR 20400 'Update GEVNDSTT Error 발생.'
            End
          End
          ----------------------------------------------------------------------------------------------------------
          -- 이동평균법
          ----------------------------------------------------------------------------------------------------------
          Exec @RET_STATUS = CALQTYGEMTSTDT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@PUTIN_DTE,0,@QTY,0,0,0,0,@PUTIN_MONY,'N', @sMsg output
          If @RET_STATUS <> 0
          Begin
      
             ROLLBACK TRIGGER WITH RAISERROR 20500 @sMsg
          End
      
          ----------------------------------------------------------------------------------------------------------
          -- 이동평균단가,재고 원장의 단가, 수량, 금액, 가용재고 수정
          ----------------------------------------------------------------------------------------------------------
          Exec @RET_STATUS = SETGEMAVPRT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@PUTIN_DTE,'A',@QTY,@PUTIN_MONY,'A+',0,'+', 'A', @sMsg output
          If @RET_STATUS <> 0
          Begin
      
             ROLLBACK TRIGGER WITH RAISERROR 20600  @sMsg
          End
      
      
          ----------------------------------------------------------------------------------------------------------
          -- 자체사용부서 입고번호 존재할경우(약국요청으로 추가 2004-08-18) 사용부서 입고 반영해줘야 함.
          ----------------------------------------------------------------------------------------------------------
          if isnull(@IP_SEQ,0) > 0
          begin
      
             ----------------------------------------------------------------------------------------------------------
             -- 사용부서 재고관리 여부 확인 - 사용부서 재고원장테이블조회 geu_sel_GEUSDSTT03
             ----------------------------------------------------------------------------------------------------------
             If exists(Select 1 From GEUSDSTT
                       Where USE_DEPT_CD  = @DEPT_CD
                         And MANA_DEPT_CD = @DEPT_CD And ASSET_CLS = @ASSET_CLS
                         And MTR_CD       = @MTR_CD  And MTR_SUBCD = @MTR_SUBCD)
             Begin
                 -------------- 사용부서 재고관리 여부 확인 - 사용부서 재고원장테이블조회-----------
                 Select @CONV_QTY = IsNull((Select Case When IsNull(CONV_QTY,0) = 0 Then 1 Else CONV_QTY End
                                            From GEUSDSTT Where USE_DEPT_CD  = @DEPT_CD
                                             And MANA_DEPT_CD = @DEPT_CD And ASSET_CLS = @ASSET_CLS
                                             And MTR_CD       = @MTR_CD  And MTR_SUBCD = @MTR_SUBCD),1)
                 Select @QTY    = @QTY    * @CONV_QTY  /*수량=입고수량*사용부서환산수량*/
                 ----------------------------------------------------------------------------------------------------------
                 --사용부서 입고공통 테이블 생성 geu_ins_GEUSDICT01
                 ----------------------------------------------------------------------------------------------------------
                 If Not exists(Select 1 From GEUSDICT
                                Where PUTIN_CLS = 'A' And DEPT_CD = @DEPT_CD
                                 And YR = @YR  And SEQ = @IP_SEQ)
                 Begin
      
                    Insert into GEUSDICT(PUTIN_CLS,DEPT_CD,YR,SEQ,SEND_DEPT_CD,SUB_DOC_NO,PUTIN_DTE,MTR_CNT,ID,USER_DATE)
                             Values ('A',@DEPT_CD,@YR,@IP_SEQ,@DEPT_CD,@PUTIN_CLS||rtrim(@DEPT_CD)+replicate('-', 5-char_length(rtrim(@DEPT_CD)))||@YR||Convert(VarChar(05),@SEQ),
                                  @PUTIN_DTE,1,@ID,@USER_DATE)
                    If @@ERROR <> 0
                    Begin
      
                       ROLLBACK TRIGGER WITH RAISERROR 20300 'Insert GEUSDICT Error 발생.'
                    End
                 End Else
                 Begin
                    Update GEUSDICT Set
                       MTR_CNT  = IsNull(MTR_CNT,0) + 1
                    Where PUTIN_CLS = 'A'
                      And DEPT_CD   = @DEPT_CD
                      And YR        = @YR
                      And SEQ       = @IP_SEQ
                    If @@ERROR <> 0
                    Begin
      
                       ROLLBACK TRIGGER WITH RAISERROR 20400 'Update GEUSDICT Error 발생'
                    End
                 End
                 ----------------------------------------------------------------------------------------------------------
                 --사용부서 입고명세 테이블 생성 geu_ins_GEUSDIDT01
                 ----------------------------------------------------------------------------------------------------------
                 Insert Into GEUSDIDT(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY)
                      Values ('A',@DEPT_CD,@YR,@IP_SEQ,@LINE_NO,@ASSET_CLS,@MTR_CD,@MTR_SUBCD,@QTY, null)
                 If @@ERROR <> 0
                 Begin
      
                    ROLLBACK TRIGGER WITH RAISERROR 20500 'Insert GEUSDIDT Error 발생'
                 End
             End
      
          end
      
      
      End
      ----------------------------------------------------------------------------------------------------------
      -- 반납입고
      ----------------------------------------------------------------------------------------------------------
      If @PUTIN_CLS = 'C'  -- 입고
      Begin
          ----------------------------------------------------------------------------------------------------------
          -- 사용부서불출공통의 참조장표에는 자산관리부 반납입고번호는 넣지 않는다. 왜냐면 그자리에 청구번호가 있기때문
          ---------------------------------------------------------------------------------------------------------- geu_upd_GEUSDOCT04
          Update GEUSDOCT Set
             BACK_YN  = 'Y',
             ID       = @ID,
             USER_DATE= @USER_DATE
          Where TOUT_CLS = @CONT_SEND_CD
            And DEPT_CD  = @CONT_DEPT_CD
            And YR       = @CONT_YR
            And SEQ      = @CONT_SEQ
          If @@ERROR <> 0
          Begin
      
             ROLLBACK TRIGGER WITH RAISERROR 20700 'Update GEUSDOCT Error 발생'
          End
          ----------------------------------------------------------------------------------------------------------
          -- 이동평균법
          ----------------------------------------------------------------------------------------------------------
          Exec @RET_STATUS = CALQTYGEMTSTDT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@PUTIN_DTE,0,0,0,@QTY,0,0,0,'N', @sMsg output
          If @RET_STATUS <> 0
          Begin
      
             ROLLBACK TRIGGER WITH RAISERROR 20800 @sMsg
          End
          ----------------------------------------------------------------------------------------------------------
          -- 이동평균단가,재고 원장의 단가, 수량, 금액, 가용재고 수정
          ----------------------------------------------------------------------------------------------------------
          Exec @RET_STATUS = SETGEMAVPRT @ASSET_CLS,@MTR_CD,@MTR_SUBCD,@PUTIN_DTE,'',@QTY,@PUTIN_MONY,'B-',0,'+', 'A', @sMsg output
          If @RET_STATUS <> 0
          Begin
      
             ROLLBACK TRIGGER WITH RAISERROR 20900 @sMsg
          End
      End

      fetch curGEMDPIDT into  @PUTIN_CLS      , 
                              @DEPT_CD        , 
                              @YR             , 
                              @SEQ            , 
                              @LINE_NO        , 
                              @ASSET_CLS      , 
                              @MTR_CD         , 
                              @MTR_SUBCD      , 
                              @QTY            , 
                              @PRC            , 
                              @PUTIN_MONY     , 
                              @MAKER_CD       , 
                              @CONT_POINT_QTY , 
                              @ACPTNO         , 
                              @FXASSET_MGTNO  , 
                              @EDI_NO         , 
                              @IVPJ_CD         
      
      
   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curGEMDPIDT

   /* Cusor Deallocate */
   deallocate cursor curGEMDPIDT      

   Return
Go
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------

