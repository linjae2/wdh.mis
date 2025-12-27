--  Procedure ID    MIS_FC_DOC_CHANGE                                        */
--  내    용        EZ계약DOC 전송데이터 MIS반영                             */
--  MIS관련테이블  GECDCMNT 일반계약공통                                     */
--                 GEUNCNCT 단가계약공통                                     */
--                 GEBFCSTT 종전단가                                        */
--   drop trigger MIS_FC_DOC_CHANGE

Create Trigger MIS_FC_DOC_CHANGE
    On MIS_FC_DOC
    For Insert, update
As

   declare @EXISTS_CNT        int
         , @iERROR            int


   /*CURSOR FETCH용*/
   declare @FC_DOCNO          varchar(20)
          ,@FC_REQDEPTID      varchar(20)
          ,@FC_BIDNO          varchar(28)
          ,@FC_NATIONALITY    char   (1 )
          ,@FC_DATE           varchar(10)
          ,@FC_OLD_DATE       varchar(10)
          ,@FC_SUPPLIERID     varchar(20)
          ,@FC_GUBUN          char   (1 )
          ,@FC_CONTBEGINDATE  varchar(10)
          ,@FC_CONTENDDATE    varchar(10)
          ,@FC_CURRENCY       char   (2 )
          ,@FC_CONTTOTPRICE   numeric(16,2)
          ,@FC_PRODCNT        numeric(5 )
          ,@FC_GUNNAME        varchar(50)
          ,@FC_CONTRACTCLS    char   (1 )
          ,@FC_WARANTY        numeric(16,2)
          ,@FC_PAYMENTKIND    char   (1 )
          ,@FC_RETURNFLAG     char   (1 )
          ,@FC_USERID         varchar(20)
          ,@FC_MODDATE        varchar(10)
          ,@FC_DOCDATE        varchar(10)
          ,@FC_EXPDATE        varchar(10)
          ,@GET_FLAG          char   (1 )
          ,@MOD_FLAG          char   (1 )
          ,@DEL_FLAG          char   (1 )
          ,@CONT_CLS          varchar(1 )
          ,@DEPT_CD           varchar(5 )
          ,@YR                varchar(4 )
          ,@SEQ               numeric(4 )
          ,@SERVICERATE_H     numeric(10,4)
          ,@SERVICERATE       numeric(10,4)
          
          
          
          
       
                       

 Declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------        
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'          

  

   /*계약공통 수정.삭제분 조회 cursor선언*/
   declare curEZ_FC_DOC cursor for
       select  A.FC_DOCNO
             , A.FC_REQDEPTID
             , A.FC_BIDNO
             , A.FC_NATIONALITY
             , Str_replace(convert(varchar,A.FC_DATE,111),'/','-')
             , Str_replace(convert(varchar,B.FC_DATE,111),'/','-')
             , A.FC_SUPPLIERID
             , A.FC_GUBUN
             , Str_replace(convert(varchar,A.FC_CONTBEGINDATE,111),'/','-')
             , Str_replace(convert(varchar,A.FC_CONTENDDATE  ,111),'/','-')
             , A.FC_CURRENCY
             , A.FC_CONTTOTPRICE
             , A.FC_PRODCNT
             , A.FC_GUNNAME
             , A.FC_CONTRACTCLS
             , A.FC_WARANTY
             , A.FC_PAYMENTKIND
             , A.FC_RETURNFLAG
             , A.FC_USERID
             , Str_replace(convert(varchar,A.FC_MODDATE ,111),'/','-')
             , Str_replace(convert(varchar,A.FC_DOCDATE ,111),'/','-')
             , Str_replace(convert(varchar,A.FC_EXPDATE ,111),'/','-')
             , rtrim(A.GET_FLAG)
             , rtrim(A.MOD_FLAG)
             , rtrim(A.DEL_FLAG)
             , substring(A.FC_HOSDOCNO,1,1)
             , rtrim(Str_replace(substring(A.FC_HOSDOCNO,2,5),'-',''))
             , substring(A.FC_HOSDOCNO,7,4)
             , convert(int, substring(A.FC_HOSDOCNO,11,4))
             , A.FC_SERVICERATE_H     
             , A.FC_SERVICERATE         
             
         from inserted  A, deleted B
        where (A.GET_FLAG = 'G' or A.MOD_FLAG = 'M' or A.DEL_FLAG = 'D')
          and B.FC_DOCNO   =* A.FC_DOCNO
     order by A.FC_CONTRACTCLS, A.MOD_FLAG, A.DEL_FLAG


   open curEZ_FC_DOC

   fetch curEZ_FC_DOC into
             @FC_DOCNO
            ,@FC_REQDEPTID
            ,@FC_BIDNO
            ,@FC_NATIONALITY
            ,@FC_DATE
            ,@FC_OLD_DATE
            ,@FC_SUPPLIERID
            ,@FC_GUBUN
            ,@FC_CONTBEGINDATE
            ,@FC_CONTENDDATE
            ,@FC_CURRENCY
            ,@FC_CONTTOTPRICE
            ,@FC_PRODCNT
            ,@FC_GUNNAME
            ,@FC_CONTRACTCLS
            ,@FC_WARANTY
            ,@FC_PAYMENTKIND
            ,@FC_RETURNFLAG
            ,@FC_USERID
            ,@FC_MODDATE
            ,@FC_DOCDATE
            ,@FC_EXPDATE
            ,@GET_FLAG
            ,@MOD_FLAG
            ,@DEL_FLAG
            ,@CONT_CLS
            ,@DEPT_CD
            ,@YR
            ,@SEQ  
            ,@SERVICERATE_H 
            ,@SERVICERATE     
            
            


   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0 begin

      /*계약일자가 변경되었을경우               */
      /*OLD계약일자로 설정된 종전단가테이블 삭제*/
      if @FC_DATE <> @FC_OLD_DATE
      begin
         delete
           from GEBFCSTT
          where exists (select 'Y'
                          from ( select ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_DTE
                                   from GEBFCSTT  A , MIS_FC_ITEM D
                                  where D.FC_DOCNO     = @FC_DOCNO
                                    and A.ASSET_CLS    = substring(D.FC_PRODCODE,1,1)
                                    and A.MTR_CD       = rtrim(substring(D.FC_PRODCODE,7,7))
                                    and A.MTR_SUBCD    = '01'
                                    and A.CONT_DTE     = @FC_OLD_DATE) AA
                        )
         if @@ERROR <> 0
         begin
            SELECT @iERROR = 20000 + @@ERROR
            ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS종전단가 정보(GEBFCSTT) 삭제오류'            
         end                                                           
      end
      
      
      --print 'GET_FLAG' + @GET_FLAG
      
      

      if @FC_CONTRACTCLS = '1' /*일반계약*/
      begin
         if @GET_FLAG = 'G'    /*신규등록일경우*/
         begin
         
            /*EZ일반계약 신규등록-> MIS일반계약공통 등록*/
            insert into GECDCMNT ( CONT_SEND_CD
                                 , DEPT_CD
                                 , YR
                                 , SEQ
                                 , REQ_DEPT_CD
                                 , CNSLT_NO
                                 , BID_NO
                                 , NAT_YN
                                 , CONT_DTE
                                 , VENDOR_CD
                                 , CONT_WAY_CD
                                 , CONT_SDTE
                                 , CONT_EDTE
                                 , CUR_UNT
                                 , CONT_MONY
                                 , MTR_CNT
                                 , EXP_NM
                                 , OCC_CD
                                 , SEND_END_CD
                                 , CONT_CLS
                                 , CONT_EVI_MONY
                                 , CASH_CD
                                 , REFUND_YN
                                 , CHRG
                                 , ID
                                 , USER_DATE       
                                 , SERVICERATE_H 
                                 , SERVICERATE   
                                 
                                 )
                         select
                                   substring(FC_HOSDOCNO,1,1)
                                ,  rtrim(Str_replace(substring(FC_HOSDOCNO,2,5),'-',''))
                                ,  substring(FC_HOSDOCNO,7,4)
                                ,  convert(int, substring(FC_HOSDOCNO,11,4))
                                ,  rtrim(FC_REQDEPTID     )                                           /* 계약요청부서                       */
                                ,  NULL                                                               /* 품의번호                           */
                                ,  rtrim(FC_BIDNO         )                                           /* 입찰번호                           */
                                ,  rtrim(FC_NATIONALITY   )                                           /* 국적구분국적구분                   */
                                ,  rtrim(Str_replace(convert(varchar,FC_DATE,111),'/','-'))           /* 계약일자                           */
                                ,  rtrim(FC_SUPPLIERID    )                                           /* 거래처ID                           */
                                ,  '5'                      /*rtrim(FC_GUBUN         )*/              /* 계약방법코드                       */
                                ,  rtrim(Str_replace(convert(varchar,FC_CONTBEGINDATE,111),'/','-'))  /* 계약시작일                         */
                                ,  rtrim(Str_replace(convert(varchar,FC_CONTENDDATE  ,111),'/','-'))  /* 계약종료일                         */
                                ,  rtrim(FC_CURRENCY      )                                           /* 화폐단위                           */
                                ,  FC_CONTTOTPRICE                                                    /* 계약금액                           */
                                ,  FC_PRODCNT                                                         /* 물품건수                           */
                                ,  rtrim(FC_GUNNAME       )                                           /* 건명                               */
                                ,  NULL                                                               /* 발주구분                           */
                                ,  NULL                                                               /* 납품완료구분                       */
                                ,  rtrim(FC_CONTRACTCLS   )                                           /* 계약구분                           */
                                ,  FC_WARANTY                                                         /* 계약보증금                         */
                                ,  rtrim(FC_PAYMENTKIND   )                                           /* 현금종류(1-증권,2-현금,3-확인서)   */
                                ,  rtrim(FC_RETURNFLAG    )                                           /* 환불여부                           */
                                ,  rtrim(FC_USERID        )                                           /* 담당                               */
                                ,  rtrim(FC_USERID        )                                           /* User-Id                            */
                                ,  rtrim(Str_replace(convert(varchar,isnull(FC_MODDATE, FC_DOCDATE),111),'/','-'))  /* User-Date            */
                                ,  FC_SERVICERATE_H                                                   /* 병원  수수료율                     */
                                ,  FC_SERVICERATE                                                     /* 공급사수수료율                     */                         
                           from inserted
                          where FC_CONTRACTCLS = '1'   /*일반계약*/
                            and FC_DOCNO       = @FC_DOCNO
            
            
            if @@ERROR <> 0
            begin     
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS일반계약공통(GECDCMNT) 등록오류'      
            end                         
         end
      
      
         if @MOD_FLAG = 'M'    /*수정일경우*/
         begin
            update GECDCMNT
               set
                   CONT_DTE             = rtrim(@FC_DATE          )                     /* 계약일자                           */
                 , VENDOR_CD            = rtrim(@FC_SUPPLIERID    )                     /* 거래처ID                           */
                 , CONT_WAY_CD          = rtrim(@FC_GUBUN         )                     /* 계약방법코드                       */
                 , CONT_SDTE            = rtrim(@FC_CONTBEGINDATE )                     /* 계약시작일                         */
                 , CONT_EDTE            = rtrim(@FC_CONTENDDATE   )                     /* 계약종료일                         */
                 , CUR_UNT              = rtrim(@FC_CURRENCY      )                     /* 화폐단위                           */
                 , CONT_MONY            = @FC_CONTTOTPRICE                              /* 계약금액                           */
                 , MTR_CNT              = @FC_PRODCNT                                   /* 물품건수                           */
                 , EXP_NM               = rtrim(@FC_GUNNAME       )                     /* 건명                               */
                 , CONT_EVI_MONY        = @FC_WARANTY                                   /* 계약보증금                         */
                 , CASH_CD              = rtrim(@FC_PAYMENTKIND   )                     /* 현금종류(1-증권,2-현금,3-확인서)   */
                 , REFUND_YN            = rtrim(@FC_RETURNFLAG    )                     /* 환불여부                           */
                 , CHRG                 = rtrim(@FC_USERID        )                     /* 담당                               */
                 , ID                   = rtrim(@FC_USERID        )                     /* User-Id                            */
                 , USER_DATE            = rtrim(isnull(@FC_MODDATE, @FC_DOCDATE))       /* User-Date                          */
                 , SERVICERATE_H        = @SERVICERATE_H                                /* 병원  수수료율                     */   
                 , SERVICERATE          = @SERVICERATE                                  /* 공급사수수료율                     */  
            where  CONT_SEND_CD         = @CONT_CLS
              and  DEPT_CD              = @DEPT_CD
              and  YR                   = @YR
              and  SEQ                  = @SEQ
              
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS입반계약 공통(GECDCMNT) 수정오류'               
            end                                                                         
              
         end

         if @DEL_FLAG = 'D'    /*삭제일경우*/
         begin
         
         
            delete
              from GEBFCSTT
             where exists (select 'Y'
                             from GECDDETT  B
                            where B.CONT_SEND_CD     = @CONT_CLS
                              and B.DEPT_CD          = @DEPT_CD
                              and B.YR               = @YR
                              and B.SEQ              = @SEQ
                              and GEBFCSTT.ASSET_CLS = B.ASSET_CLS
                              and GEBFCSTT.MTR_CD    = B.MTR_CD
                              and GEBFCSTT.MTR_SUBCD = B.MTR_SUBCD)
               and CONT_DTE = @FC_DATE
               
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS종전단가정보(GEBFCSTT) 삭제오류'               
            end            
         
            delete
              from GECDDETT
            where  CONT_SEND_CD         = @CONT_CLS
              and  DEPT_CD              = @DEPT_CD
              and  YR                   = @YR
              and  SEQ                  = @SEQ

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS입반계약 명세(GECDDETT) 삭제오류'               
            end             
         
            delete
              from GECDCMNT
            where  CONT_SEND_CD         = @CONT_CLS
              and  DEPT_CD              = @DEPT_CD
              and  YR                   = @YR
              and  SEQ                  = @SEQ

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS입반계약 공통(GECDCMNT) 삭제오류'               
            end      
            
                                                                       

         end
      end
      else if @FC_CONTRACTCLS = '2' /*단가계약*/
      begin
         if @GET_FLAG = 'G'    /*신규일경우*/
         begin

            /*EZ단가계약 신규등록-> MIS단가계약공통 등록*/
            insert into GEUNCNCT  (PRC_CONT_CLS
                                  ,DEPT_CD
                                  ,YR
                                  ,SEQ
                                  ,CNSLT_NO
                                  ,CONT_DTE
                                  ,REQ_DEPT_CD
                                  ,VENDOR_CD
                                  ,CONT_SDTE
                                  ,CONT_EDTE
                                  ,EXT_EDTE
                                  ,CUR_UNT
                                  ,CONT_MONY
                                  ,MTR_CNT
                                  ,EXP_NM
                                  ,BID_NO
                                  ,CONT_EVI_MONY
                                  ,CASH_CD
                                  ,REFUND_YN
                                  ,CHRG
                                  ,ID
                                  ,USER_DATE                         
                                  ,SERVICERATE_H                
                                  ,SERVICERATE                  
                                  
                                  )
                         select
                                   substring(FC_HOSDOCNO,1,1)
                                ,  rtrim(Str_replace(substring(FC_HOSDOCNO,2,5),'-',''))
                                ,  substring(FC_HOSDOCNO,7,4)
                                ,  convert(int, substring(FC_HOSDOCNO,11,4))
                                ,  NULL                                                               /* 품의번호                           */
                                ,  rtrim(Str_replace(convert(varchar,FC_DATE,111),'/','-'))           /* 계약일자                           */
                                ,  rtrim(FC_REQDEPTID     )                                           /* 계약요청부서                       */
                                ,  rtrim(FC_SUPPLIERID    )                                           /* 거래처ID                           */
                                ,  rtrim(Str_replace(convert(varchar,FC_CONTBEGINDATE,111),'/','-'))  /* 계약시작일                         */
                                ,  rtrim(Str_replace(convert(varchar,FC_CONTENDDATE  ,111),'/','-'))  /* 계약종료일                         */
                                ,  rtrim(Str_replace(convert(varchar,FC_EXPDATE      ,111),'/','-'))  /* 연장기간_TO                        */
                                ,  rtrim(FC_CURRENCY      )                                           /* 화폐단위                           */
                                ,  FC_CONTTOTPRICE                                                    /* 계약금액                           */
                                ,  FC_PRODCNT                                                         /* 물품건수                           */
                                ,  rtrim(FC_GUNNAME       )                                           /* 건명                               */
                                ,  rtrim(FC_BIDNO         )                                           /* 입찰번호                           */
                                ,  FC_WARANTY                                                         /* 계약보증금                         */
                                ,  rtrim(FC_PAYMENTKIND   )                                           /* 현금종류(1-증권,2-현금,3-확인서)   */
                                ,  rtrim(FC_RETURNFLAG    )                                           /* 환불여부                           */
                                ,  rtrim(FC_USERID        )                                           /* 담당                               */
                                ,  rtrim(FC_USERID        )                                           /* User-Id                            */
                                ,  rtrim(Str_replace(convert(varchar,isnull(FC_MODDATE, FC_DOCDATE),111),'/','-'))  /* User-Date            */
                                ,  FC_SERVICERATE_H                                                   /* 병원  수수료율                     */
                                ,  FC_SERVICERATE                                                     /* 공급사수수료율                     */  
                           from inserted
                          where FC_CONTRACTCLS = '2'   /*단가계약*/
                            and FC_DOCNO       = @FC_DOCNO
            
            --print 'MIS단가계약공통(GEUNCNCT) '
                            
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약공통(GEUNCNCT) 등록오류'      
            end            
         
         end
      
      
      
      
         if @MOD_FLAG = 'M'    /*수정일경우*/
         begin
            update GEUNCNCT
               set
                   CONT_DTE             = rtrim(@FC_DATE          )                     /* 계약일자                           */
                 , VENDOR_CD            = rtrim(@FC_SUPPLIERID    )                     /* 거래처ID                           */
                 , CONT_SDTE            = rtrim(@FC_CONTBEGINDATE )                     /* 계약시작일                         */
                 , CONT_EDTE            = rtrim(@FC_CONTENDDATE   )                     /* 계약종료일                         */
                 , EXT_EDTE             = rtrim(@FC_EXPDATE       )                     /* 연장기간_TO                        */
                 , CUR_UNT              = rtrim(@FC_CURRENCY      )                     /* 화폐단위                           */
                 , CONT_MONY            = @FC_CONTTOTPRICE                              /* 계약금액                           */
                 , EXP_NM               = rtrim(@FC_GUNNAME       )                     /* 건명                               */
                 , CONT_EVI_MONY        = @FC_WARANTY                                   /* 계약보증금                         */
                 , CASH_CD              = rtrim(@FC_PAYMENTKIND   )                     /* 현금종류(1-증권,2-현금,3-확인서)   */
                 , REFUND_YN            = rtrim(@FC_RETURNFLAG    )                     /* 환불여부                           */
                 , CHRG                 = rtrim(@FC_USERID        )                     /* 담당                               */
                 , ID                   = rtrim(@FC_USERID        )                     /* User-Id                            */
                 , USER_DATE            = rtrim(isnull(@FC_MODDATE, @FC_DOCDATE))       /* User-Date                          */
                 , SERVICERATE_H        = @SERVICERATE_H                                /* 병원  수수료율                     */                   
                 , SERVICERATE          = @SERVICERATE                                  /* 공급사수수료율                     */                   
            where  PRC_CONT_CLS         = @CONT_CLS
              and  DEPT_CD              = @DEPT_CD
              and  YR                   = @YR
              and  SEQ                  = @SEQ
              
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약 공통(GEUNCNCT) 등록오류'               
            end                                                                                 

         end

         if @DEL_FLAG = 'D'    /*삭제일경우*/
         begin  
         
            delete
              from GEBFCSTT
             where exists (select 'Y'
                             from GEUNCNDT  B
                            where B.PRC_CONT_CLS     = @CONT_CLS
                              and B.DEPT_CD          = @DEPT_CD
                              and B.YR               = @YR
                              and B.SEQ              = @SEQ
                              and GEBFCSTT.ASSET_CLS = B.ASSET_CLS
                              and GEBFCSTT.MTR_CD    = B.MTR_CD
                              and GEBFCSTT.MTR_SUBCD = B.MTR_SUBCD)
               and CONT_DTE =  @FC_DATE
               
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS종전단가정보(GEBFCSTT) 삭제오류'          
            end   
         
            
            delete
              from GEUNCNDT
            where  PRC_CONT_CLS         = @CONT_CLS
              and  DEPT_CD              = @DEPT_CD
              and  YR                   = @YR
              and  SEQ                  = @SEQ
              
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약 명세(GEUNCNDT) 삭제오류'               
            end   


            delete
              from GEUNCNCT
            where  PRC_CONT_CLS         = @CONT_CLS
              and  DEPT_CD              = @DEPT_CD
              and  YR                   = @YR
              and  SEQ                  = @SEQ
              
            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS단가계약 공통(GEUNCNCT) 삭제오류'               
            end                                                               
           
            
         end
      end    /*계약구분별 처리 완료*/
      
      
      if @GET_FLAG = 'G' 
      begin        

         /*신규등록 계약건일 경우 관리부서별 거래처 등록*/
         insert into GEMDVNDT(MANA_DEPT_CD,
                              VENDOR_CD )
                       select FC_REQDEPTID
                             ,FC_SUPPLIERID
                        from inserted  A
                       where GET_FLAG       = 'G'
                         and FC_DOCNO       = @FC_DOCNO
                         and not exists (select 'Y'
                                           from GEMDVNDT B
                                          where MANA_DEPT_CD  = A.FC_REQDEPTID
                                            and VENDOR_CD     = A.FC_SUPPLIERID  )
         if @@ERROR <> 0
         begin
            SELECT @iERROR = 20000 + @@ERROR
            ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS관리부서별 거래처(GEMDVNDT) 등록오류'      
         end          
      
      end
      
      
      update MIS_FC_DOC
         set GET_FLAG = (case when @GET_FLAG = 'G' then 'Y' else GET_FLAG end)
            ,MOD_FLAG = (case when @MOD_FLAG = 'M' then 'Y' else MOD_FLAG end)
            ,DEL_FLAG = (case when @DEL_FLAG = 'D' then 'Y' else DEL_FLAG end)
        where FC_DOCNO = @FC_DOCNO            
        
      if @@ERROR <> 0
      begin
         SELECT @iERROR = 20000 + @@ERROR
         ROLLBACK TRIGGER WITH RAISERROR @iERROR  'MIS_FC_DOC 처리상태 수정 오류'      
      end         
      
      
      fetch curEZ_FC_DOC into
                @FC_DOCNO
               ,@FC_REQDEPTID
               ,@FC_BIDNO
               ,@FC_NATIONALITY
               ,@FC_DATE
               ,@FC_OLD_DATE
               ,@FC_SUPPLIERID
               ,@FC_GUBUN
               ,@FC_CONTBEGINDATE
               ,@FC_CONTENDDATE
               ,@FC_CURRENCY
               ,@FC_CONTTOTPRICE
               ,@FC_PRODCNT
               ,@FC_GUNNAME
               ,@FC_CONTRACTCLS
               ,@FC_WARANTY
               ,@FC_PAYMENTKIND
               ,@FC_RETURNFLAG
               ,@FC_USERID
               ,@FC_MODDATE
               ,@FC_DOCDATE
               ,@FC_EXPDATE
               ,@GET_FLAG
               ,@MOD_FLAG
               ,@DEL_FLAG
               ,@CONT_CLS
               ,@DEPT_CD
               ,@YR
               ,@SEQ  
               ,@SERVICERATE_H
               ,@SERVICERATE  
      
   end
   
   /* Cursor Close */            
   close curEZ_FC_DOC         
                         
   /* Cusor Deallocate */
   deallocate cursor curEZ_FC_DOC 
   
   return
    
