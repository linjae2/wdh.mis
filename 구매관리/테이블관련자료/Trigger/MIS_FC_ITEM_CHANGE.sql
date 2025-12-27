/*****************************************************************************/
/*  Procedure ID    MIS_FC_ITEM_CHANGE                                       */
/*  내    용        EZ계약ITEM 전송데이터 MIS반영                            */
/*  개발일자                                                                 */
/*  개 발 자                                                                 */
/*  MIS관련테이블   GECDDETT 일반계약명세                                    */
/*                  GEUNCNDT 단가계약명세                                    */
/*                  GEBFCSTT 종전단가    ,                                   */
/*                  GEMTCDIT 물품코드    , GEMTRCLT  물품이력                */
/*                                                                           */
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'MIS_FC_ITEM_CHANGE')
   drop trigger MIS_FC_ITEM_CHANGE
go

Create Trigger MIS_FC_ITEM_CHANGE
    On MIS_FC_ITEM
    For Insert, update
As

   declare @EXISTS_CNT        int
         , @iERROR            int

   /*CURSOR FETCH용*/
   declare
           @FC_DOCNO           varchar(20)
          ,@FC_CONTROLCLS      char   (1 )
          ,@FC_CONTRACTCLS     char   (1 )
          ,@CONT_SEND_CD       varchar(1 )
          ,@DEPT_CD            varchar(5 )
          ,@YR                 varchar(4 )
          ,@SEQ                numeric(5 )
          ,@LINE_NO            numeric(4 )
          ,@CNSLT_GRP_CD       varchar(4 )
          ,@FC_GUBN            char   (1 )
          ,@ASSET_CLS          varchar(1 )
          ,@MTR_CD             varchar(7 )
          ,@MTR_SUBCD          varchar(2 )
          ,@CASE_UNT           varchar(4 )
          ,@CONV_QTY           numeric(10)
          ,@ACCT_CD            varchar(9 )
          ,@CONT_DTE           varchar(10)
          ,@CONT_SDTE          varchar(10)
          ,@CONT_EDTE          varchar(10)
          ,@REQ_QTY            numeric(12,2)
          ,@CONT_QTY           numeric(12,2)
          ,@PRC                numeric(16,2)
          ,@CONT_MONY          numeric(16,2)
          ,@MAKER_CD           varchar(5 )
          ,@VENDOR_CD          varchar(5 )
          ,@ACPTNO             varchar(20)
          ,@CTHOSDOCNO         varchar(20)   /*2004-07-01병원구매요구번호*/
          ,@GET_FLAG           char   (1 )
          ,@MOD_FLAG           char   (1 )
          ,@DEL_FLAG           char   (1 )
          ,@USERID             varchar(20)
          ,@USERDATE           varchar(10)
          ,@MTR_NM_KOR         varchar(50)
          ,@MTR_NM_ENG2        varchar(50)
          ,@SZ                 varchar(40)
          ,@UNT                varchar(4 )
          ,@SERVICERATE_H      numeric(10,4)
          ,@SERVICERATE        numeric(10,4)
          ,@EDICODE            varchar(14)    /* 2007-05-03 EDICODE 추가 */

/*
    최초 등록시 GET_FLAG에 'G'가 셋팅되어 들어온다.
    수정된 자료를 보낼때는 MOD_FLAG = 'M' 이다.
    삭제된 자료가 들어올때는 DEL_FLAG = 'D' 이다.

    고로 G,M,D 플래그가 있는 자료를 대상으로만 처리를 한다.

    그외 자료는 처리대상에서 제외한다.

    처리후에는 해당 플래그 값을 'Y'로 변경한다.

*/
   if not exists (select 'Y'
                    from inserted
                   where GET_FLAG = 'G'
                  or MOD_FLAG = 'M'
                    or DEL_FLAG = 'D')
   begin
      return
   end


 Declare @sMsg   varchar(300)
    --// -----------------------------------------------------------------------------------------------------
    --//  델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..    
    --// -----------------------------------------------------------------------------------------------------
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'



   declare curEZ_FC_ITEM  cursor for
         select    A.FC_DOCNO                           FC_DOCNO
                 , A.FC_CONTROLCLS                      FC_CONTROLCLS
                 , A.FC_CONTRACTCLS                     FC_CONTRACTCLS
                 , substring(A.FC_HOSDOCNO,1,1)         CONT_SEND_CD
                 , rtrim(Str_replace(substring(A.FC_HOSDOCNO,2,5),'-','')) DEPT_CD
                 , substring(A.FC_HOSDOCNO,7,4)         YR
                 , convert(int, substring(A.FC_HOSDOCNO,11,4))       SEQ
                 , B.FC_SEQNO                                        LINE_NO
                 , convert(varchar,B.FC_GRPPRODNO)                   CNSLT_GRP_CD
                 , A.FC_GUBUN                                        FC_GUBN
                 , substring(B.FC_PRODCODE,1,1)                      ASSET_CLS
                 , substring(B.FC_PRODCODE,7,7)                      MTR_CD
                 , '01'                                              MTR_SUBCD
                 , B.FC_PRODUNIT                                     CASE_UNT
                 , B.FC_CONVQTY                                      CONV_QTY
                 , A.FC_ACCOUNTCODE                                  ACCT_CD
                 , Str_replace(convert(varchar,FC_DATE,111),'/','-')                                   CONT_DTE
                 , rtrim(Str_replace(convert(varchar,FC_CONTBEGINDATE,111),'/','-'))                   CONT_SDTE
                 , rtrim(Str_replace(convert(varchar,FC_CONTENDDATE  ,111),'/','-'))                   CONT_EDTE
                 , B.FC_DEMANDQTY                                                                      REQ_QTY
                 , B.FC_CHGQTY                                                                         CONT_QTY
                 , B.FC_MODCONTPRICE                                                                   PRC
                 , B.FC_MODCONTPRICE * B.FC_CHGQTY                                                     CONT_MONY
                 , B.FC_MAKERID                                                  MAKER_CD
                 , A.FC_SUPPLIERID                                               VENDOR_CD
                 , B.FC_ACCTNO                                                   ACPTNO
                 , B.FC_CTHOSDOCNO                                               CTHOSDOCNO
                 , (case when B.GET_FLAG = 'G' then B.GET_FLAG else 'X' end)                           GET_FLAG
                 , (case when B.MOD_FLAG = 'M' then B.MOD_FLAG else 'X' end)                           MOD_FLAG
                 , (case when B.DEL_FLAG = 'D' then B.DEL_FLAG else 'X' end)                           DEL_FLAG
                 , rtrim(A.FC_USERID    )                                       USERID
                 , rtrim(Str_replace(convert(varchar,isnull(A.FC_MODDATE, A.FC_DOCDATE),111),'/','-')) USERDATE
                 , B.FC_PRODKORNAME                                        MTR_NM_KOR
                 , B.FC_PRODNAME                                           MTR_NM_ENG2
                 , B.FC_PRODSTD                                            SZ
                 , B.FC_PRODUNIT                                           UNT
                 , A.FC_SERVICERATE_H                                      SERVICERATE_H
                 , A.FC_SERVICERATE   SERVICERATE
                 , rtrim(B.FC_EDICODE)       EDICODE                              /* 2007-05-03 EDICODE */
              from MIS_FC_DOC A, inserted B
             where A.FC_DOCNO    = B.FC_DOCNO
         order by FC_CONTRACTCLS
                  ,CONT_SEND_CD
                  ,DEPT_CD
                  ,YR
                  ,SEQ
                  ,LINE_NO
                  ,GET_FLAG
                  ,MOD_FLAG
                  ,DEL_FLAG

   open  curEZ_FC_ITEM

   fetch curEZ_FC_ITEM into
           @FC_DOCNO
          ,@FC_CONTROLCLS
          ,@FC_CONTRACTCLS
          ,@CONT_SEND_CD
          ,@DEPT_CD
          ,@YR
          ,@SEQ
          ,@LINE_NO
          ,@CNSLT_GRP_CD
          ,@FC_GUBN
          ,@ASSET_CLS
          ,@MTR_CD
          ,@MTR_SUBCD
          ,@CASE_UNT
          ,@CONV_QTY
          ,@ACCT_CD
          ,@CONT_DTE
          ,@CONT_SDTE
          ,@CONT_EDTE
          ,@REQ_QTY
          ,@CONT_QTY
          ,@PRC
          ,@CONT_MONY
          ,@MAKER_CD
          ,@VENDOR_CD
          ,@ACPTNO
          ,@CTHOSDOCNO
          ,@GET_FLAG
          ,@MOD_FLAG
          ,@DEL_FLAG
          ,@USERID
          ,@USERDATE
          ,@MTR_NM_KOR
          ,@MTR_NM_ENG2
          ,@SZ
          ,@UNT
          ,@SERVICERATE_H
          ,@SERVICERATE
          ,@EDICODE                     /* 2007-05-03EDICODE */




   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin

      if @FC_CONTRACTCLS  = '1'    /*일반계약일경우*/
      begin
        if @GET_FLAG = 'G'  /*신규등록일경우*/
        begin
            /*병원구매요구번호로 병원의 접수번호를 조회하여 접수번호를 설정한다. 2005-02-24 */
            select @ACPTNO = ACPTNO
              from GEBRCMST
             where BUY_CLS    = substring(@CTHOSDOCNO,1,1)
               and DEPT_CD    = rtrim(Str_replace(substring(@CTHOSDOCNO,2,5),'-',''))
               and YR         = substring(@CTHOSDOCNO,7,4)
               and SEQ        = convert(int, substring(@CTHOSDOCNO,11,4))


            /*EZ일반계약 신규등록-> MIS일반계약명세 등록*/
            insert into GECDDETT ( CONT_SEND_CD
                                 , DEPT_CD
                                 , YR
                                 , SEQ
                                 , LINE_NO
                                 , CNSLT_GRP_CD
                                 , ASSET_CLS
                                 , MTR_CD
                                 , MTR_SUBCD
                                 , CASE_UNT
                                 , CONV_QTY
                                 , ACCT_CD
                                 , REQ_QTY
                                 , CONT_POINT_QTY
                                 , PRC
                                 , MONY
                                 , MAKER_CD
                                 , ACPTNO
                                 , EZTRAN )
                 values  (
                                  @CONT_SEND_CD
                                , @DEPT_CD
                                , @YR
                                , @SEQ
                                , @LINE_NO
                                , @CNSLT_GRP_CD
                                , @ASSET_CLS
                                , @MTR_CD
                                , @MTR_SUBCD
                                , @CASE_UNT
                                , @CONV_QTY
                                , @ACCT_CD
                                , @REQ_QTY
                                , @CONT_QTY
                                , @PRC
                                , @CONT_MONY
                                , @MAKER_CD
                                , @ACPTNO
                                , 'Y' )

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGERWITH RAISERROR @iERROR  'MIS일반계약명세(GECDDETT) 등록오류'
            end

         end

         if @MOD_FLAG = 'M'  /*수정일경우*/
         begin

            update GECDDETT
               set CONT_POINT_QTY     = @CONT_QTY
                 , PRC                = @PRC
                 , MONY               = @CONT_MONY
                 , MAKER_CD           = @MAKER_CD
                 , EZTRAN             =  'Y'
             where CONT_SEND_CD       = @CONT_SEND_CD
               and DEPT_CD            = @DEPT_CD
               and YR                 = @YR
               and SEQ                = @SEQ
               and LINE_NO            = @LINE_NO

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS일반계약명세(GECDDETT) 수정오류'
            end

         end

         if @DEL_FLAG = 'D'  /*삭제일경우*/
         begin

            delete
              from GECDDETT
             where CONT_SEND_CD       = @CONT_SEND_CD
               and DEPT_CD            = @DEPT_CD
               and YR                 = @YR
               and SEQ                = @SEQ
               and LINE_NO            = @LINE_NO

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS일반계약명세(GECDDETT) 삭제오류'
            end

         end

      end
      else if @FC_CONTRACTCLS  = '2'    /*단가계약일경우*/
      begin
         if @GET_FLAG = 'G'  /*신규등록일경우*/
         begin
            /*EZ단가계약 신규등록-> MIS단가계약명세 등록*/
            insert into GEUNCNDT (PRC_CONT_CLS
                                , DEPT_CD
                                , YR
                                , SEQ
                                , LINE_NO
                                , CNSLT_GRP_CD
                                , CONT_WAY_CD
                                , ASSET_CLS
                                , MTR_CD
                                , MTR_SUBCD
                                , CASE_UNT
                                , CONV_QTY
                                , ACCT_CD
                                , CONT_DTE
                                , REQ_QTY
                                , CONT_QTY
                                , PRC
                                , CONT_MONY
                                , MAKER_CD
                                , BUY_REQ_NO       /*구매요구번호2004-07-01*/
                                , EZTRAN        )
                       values  (  @CONT_SEND_CD
                                , @DEPT_CD
                                , @YR
                                , @SEQ
                                , @LINE_NO
                                , @CNSLT_GRP_CD
                                , '2'  /*@FC_GUBN */
                                , @ASSET_CLS
                                , @MTR_CD
                                , @MTR_SUBCD
                                , @CASE_UNT
                                , @CONV_QTY
                                , @ACCT_CD
                                , @CONT_DTE
                                , @REQ_QTY
                                , @CONT_QTY
                                , @PRC
                                , @CONT_MONY
                                , @MAKER_CD
                                , @CTHOSDOCNO
                                , 'Y'   )   /*구매요구번호2004-07-01*/
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약명세(GEUNCNDT) 등록오류'
            end

         end

         if @MOD_FLAG = 'M'  /*수정일경우*/
         begin
            update GEUNCNDT
               set CONT_DTE           = @CONT_DTE
                 , CONT_QTY           = @CONT_QTY
                 , PRC                = @PRC
                 , CONT_MONY          = @CONT_MONY
                 , MAKER_CD           = @MAKER_CD
                 , EZTRAN             =  'Y'
             where PRC_CONT_CLS       = @CONT_SEND_CD
               and DEPT_CD            = @DEPT_CD
               and YR                 = @YR
               and SEQ                = @SEQ
            and LINE_NO=@LINE_NO

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약명세(GEUNCNDT) 수정오류'
            end
        end

         if @DEL_FLAG = 'D'  /*삭제일경우*/
         begin
            delete
              from GEUNCNDT
             where PRC_CONT_CLS       = @CONT_SEND_CD
               and DEPT_CD            = @DEPT_CD
               and YR                 = @YR
               and SEQ                = @SEQ
               and LINE_NO            = @LINE_NO
            
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약명세(GEUNCNDT)삭제오류'
            end
         end
    end


      if (@GET_FLAG='G' or @MOD_FLAG = 'M')   /*신규, 수정일경우 종전단가 테이블 반영*/
      begin
         if exists (select 'Y'
                      from GEBFCSTT
                     where ASSET_CLS   = @ASSET_CLS
                       and MTR_CD      = @MTR_CD
                       and MTR_SUBCD   = @MTR_SUBCD
                       and CONT_DTE    = @CONT_DTE  )
         begin
             update GEBFCSTT
                set CASE_UNT     = @CASE_UNT
                  , CONV_QTY     = @CONV_QTY
                  , VENDOR_CD    = @VENDOR_CD
                  , MAKER_CD     = @MAKER_CD
                  , CONT_PRC     = @PRC
                  , MGT_CLS      = @CNSLT_GRP_CD
                  , BUY_REQ_CLS  = @FC_CONTRACTCLS
                  , SDTE         = @CONT_SDTE
                  , EDTE         = @CONT_EDTE
              where ASSET_CLS   = @ASSET_CLS
                and MTR_CD       = @MTR_CD
                and MTR_SUBCD    = @MTR_SUBCD
                and CONT_DTE     = @CONT_DTE

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS종전단가정보(GEBFCSTT) 수정오류'
            end

         end
         else
         begin
             insert into GEBFCSTT(ASSET_CLS,
                                  MTR_CD,
                                  MTR_SUBCD,
                                  CONT_DTE,
                                  CASE_UNT,
                                  CONV_QTY,
                                  VENDOR_CD,
                                  MAKER_CD,
                                  CONT_PRC,
                                  MGT_CLS,
                                  BUY_REQ_CLS,
                                  SDTE,
                                  EDTE)
                         values ( @ASSET_CLS
                                , @MTR_CD
                                , @MTR_SUBCD
                                , @CONT_DTE
                                , @CASE_UNT
                                , @CONV_QTY
                                , @VENDOR_CD
                                , @MAKER_CD
                                , @PRC
                                , @CNSLT_GRP_CD
                                , @FC_CONTRACTCLS
                                , @CONT_SDTE
                                , @CONT_EDTE  )
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS종전단가정보(GEBFCSTT) 등록오류'
            end

         end

         /*물품코드 테이블이력[GEMTRCLT] 등록 */
         insert into GEMTRCLT(ASSET_CLS,
                              MTR_CD,
                              MTR_SUBCD,
                              CHA_DTETM,
                              MGT_DEPT,
                              ACCT_CD,
                              MTR_FRCT_CLS,
                              DRUG_MGT_CLS,
                              EDI_NO,
                              INS_CLS,
                              FEECD,
                              SUGA_DTE,
                              FRM_CLS,
                              DRUG_CLS,
                              VENDOR_CD,
                              MAKER_CD,
                              MTR_NM_KOR,
                              MTR_NM_ENG2,
                              MTR_NM_ENG1,
                              SZ,
                              UNT,
                              CASE_UNT,
                              CONV_QTY,
                              DCMAL_YN,
                              LST_PRC,
                              LST_CONT_DTE,
                              LAST_CONT_EDTE,
                              PRC_CONT_YN,
                              PREORDER_YN,
                              BUY_REQ_YN,
                              INP_LIST_CD,
                              SELF_PROD_CD,
                              PUBL_EFT,
                              SNUH_EFT,
                              USE_DEPT_STCK_FLG,
                              EQUIP_MGTNO,
                              POSI_CD,
                              CHK_YN,
                              SUGA_CONF_FLAG,
                              MGT_CLS,
                              KIND,
                              SAVE_CLS,
                              REQ_PERS_NO,
                              DRUG_GRP,
                              CMT,
                              AVG_USE,
                              CUR_STCK,
                              REG_DTE,
                              DEL_YN,
                              DEL_DTE,
                              UPDT_DTE,
                              UPDTPS             )
                      select  ASSET_CLS,
                              MTR_CD,
                              MTR_SUBCD,
                              getDate(),
                              MGT_DEPT,
                              ACCT_CD,
                              MTR_FRCT_CLS,
                              DRUG_MGT_CLS,
                              EDI_NO,
                              INS_CLS,
                              FEECD,
                              SUGA_DTE,
                              FRM_CLS,
                              DRUG_CLS,
                              VENDOR_CD,
                              MAKER_CD,
                              MTR_NM_KOR,
                              MTR_NM_ENG2,
                              MTR_NM_ENG1,
                              SZ,
                              UNT,
                              CASE_UNT,
                              CONV_QTY,
                              DCMAL_YN,
                              LST_PRC,
                              LST_CONT_DTE,
                              LAST_CONT_EDTE,
                              PRC_CONT_YN,
                              PREORDER_YN,
                              BUY_REQ_YN,
                              INP_LIST_CD,
                              SELF_PROD_CD,
                              PUBL_EFT,
                              SNUH_EFT,
                              USE_DEPT_STCK_FLG,
                              EQUIP_MGTNO,
                              POSI_CD,
                              CHK_YN,
                              SUGA_CONF_FLAG,
                              MGT_CLS,
                              KIND,
                              SAVE_CLS,
                              REQ_PERS_NO,
                              DRUG_GRP,
                              CMT,
                              AVG_USE,
                              CUR_STCK,
                              REG_DTE,
                              DEL_YN,
                              DEL_DTE,
                              @USERDATE,
                              @USERID
                         from GEMTCDIT
                        where ASSET_CLS  = @ASSET_CLS
                          and MTR_CD     = @MTR_CD
                          and MTR_SUBCD  = @MTR_SUBCD

         if @@ERROR <> 0
         begin
            SELECT @iERROR = 20000 + @@ERROR
            ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS물품코드이력(GEMTRCLT) 등록오류'
         end


         /*물품코드 테이블[GEMTCDIT] 계약정보 수정*/
         update GEMTCDIT
           set  VENDOR_CD         = @VENDOR_CD
               , MAKER_CD         = @MAKER_CD
               , LST_PRC          = @PRC
               , LST_CONT_DTE     = @CONT_DTE
               , LAST_CONT_EDTE   = @CONT_EDTE
               , PRC_CONT_YN      = (case when @FC_CONTRACTCLS = '2' then 'Y' else 'N' end)
               , PREORDER_YN      = (case when @FC_CONTROLCLS  = '3' then 'Y' else 'N' end) /*2004-06-24선납계약건일경우 선납여부에 설정*/
               , MTR_NM_KOR       = @MTR_NM_KOR
               , MTR_NM_ENG2      = @MTR_NM_ENG2
               , SZ               = @SZ
               , UNT              = @UNT
               , CONV_QTY         = @CONV_QTY
               , SERVICERATE      = (case when @FC_CONTRACTCLS = '2' then @SERVICERATE   else SERVICERATE    end )
               , SERVICERATE_H    = (case when @FC_CONTRACTCLS = '2' then @SERVICERATE_H else SERVICERATE_H  end )
               , EDI_NO           = rtrim(@EDICODE)      /* 2007-05-03 EDICODE */
          where ASSET_CLS         = @ASSET_CLS
            and MTR_CD            = @MTR_CD
            and MTR_SUBCD         = @MTR_SUBCD
         
         if @@ERROR <> 0
         begin
            SELECT @iERROR = 20000 + @@ERROR
            ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS물품코드(GEMTCDIT) 수정오류'
         end

      end
      else if @DEL_FLAG = 'D'   /*삭제일경우 종전단가 테이블 삭제*/
      begin
         if exists (select 'Y'
                      from GEBFCSTT
                     where ASSET_CLS   = @ASSET_CLS
                       and MTR_CD      = @MTR_CD
                       and MTR_SUBCD   = @MTR_SUBCD
                       and CONT_DTE    = @CONT_DTE  )
         begin
            delete
              from GEBFCSTT
             where ASSET_CLS    = @ASSET_CLS
               and MTR_CD       = @MTR_CD
               and MTR_SUBCD    = @MTR_SUBCD
               and CONT_DTE     = @CONT_DTE

           if @@ERROR <> 0
           begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS종전단가정보(GEBFCSTT) 삭제오류'
            end

         end
      end

      update MIS_FC_ITEM
         set GET_FLAG = (case when @GET_FLAG = 'G' then 'Y' else GET_FLAG end)
            ,MOD_FLAG = (case when @MOD_FLAG = 'M' then 'Y' else MOD_FLAG end)
            ,DEL_FLAG = (case when @DEL_FLAG = 'D' then 'Y' else DEL_FLAG end)
       where FC_DOCNO = @FC_DOCNO
         and FC_SEQNO = @LINE_NO

      if @@ERROR <> 0
      begin
         SELECT @iERROR = 20000 + @@ERROR
         ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS_FC_ITEM 처리상태 수정 오류'
      end

      fetch curEZ_FC_ITEM into
              @FC_DOCNO
             ,@FC_CONTROLCLS
             ,@FC_CONTRACTCLS
             ,@CONT_SEND_CD
             ,@DEPT_CD
             ,@YR
             ,@SEQ
             ,@LINE_NO
             ,@CNSLT_GRP_CD
             ,@FC_GUBN
             ,@ASSET_CLS
             ,@MTR_CD
             ,@MTR_SUBCD
             ,@CASE_UNT
             ,@CONV_QTY
             ,@ACCT_CD
             ,@CONT_DTE
             ,@CONT_SDTE
             ,@CONT_EDTE
             ,@REQ_QTY
             ,@CONT_QTY
             ,@PRC
             ,@CONT_MONY
             ,@MAKER_CD
             ,@VENDOR_CD
             ,@ACPTNO
             ,@CTHOSDOCNO  /*병원구매요구번호 2004-07-01*/
             ,@GET_FLAG
             ,@MOD_FLAG
             ,@DEL_FLAG
             ,@USERID
             ,@USERDATE
             ,@MTR_NM_KOR
             ,@MTR_NM_ENG2
             ,@SZ
             ,@UNT
             ,@SERVICERATE_H
             ,@SERVICERATE
       	     ,@EDICODE      /* EDICODE 2007-05-03 */
   end

   /* Cursor Close */
   close curEZ_FC_ITEM

   /* Cusor Deallocate */
   deallocate cursor curEZ_FC_ITEM

   return

