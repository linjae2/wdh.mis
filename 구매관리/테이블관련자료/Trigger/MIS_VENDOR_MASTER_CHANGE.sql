/*****************************************************************************/
/*  Procedure ID    MIS_VENDOR_MASTER_CHANGE                                */
/*  내    용        EZ거래처/제조사 전송데이터 MIS반영                      */
/*  개발일자                                                                */
/*  개 발 자                                                                */
/*  MIS관련테이블   GEVNDIFT거래처, GEMDVNDT 관리부서별거래처               */
/*                  GEMANCOT제조사, GEMDMKRT 관리부서별제조사               */ 
/*****************************************************************************/
if exists (select 1 from sysobjects where name = 'MIS_VENDOR_MASTER_CHANGE')
   drop trigger MIS_VENDOR_MASTER_CHANGE
go

Create Trigger MIS_VENDOR_MASTER_CHANGE
    On MIS_VENDOR_MASTER
    For Insert 
As

   declare @EXISTS_CNT        int
         , @iERROR            int


   /*CURSOR FETCH용 변수 선언*/
   declare @NEW_TR_KIND       varchar (1  )
         , @NEW_TR_CLASS      varchar (1  )
         , @NEW_VENDOR_CD     varchar (5  )
         , @NEW_VENDOR_NM     varchar (60 )
         , @NEW_NAT_YN        varchar (1  )
         , @NEW_REG_DEPT_CD   varchar (5  )
         , @NEW_VALID         varchar (1  )
         , @NEW_BIZSNO        varchar (13 )
         , @NEW_PRESI         varchar (20 )
         , @NEW_ADDR          varchar (100)
         , @NEW_ZIPCODE       varchar (10 )
         , @NEW_PHONE1        varchar (20 )
         , @NEW_PHONE2        varchar (20 )
         , @NEW_FAX1          varchar (20 )
         , @NEW_FAX2          varchar (20 )
         , @NEW_BIZ_CLS       varchar (40 )
         , @NEW_BIZ_TYPE      varchar (40 )
         , @NEW_EMAIL         varchar (50 )
         , @NEW_ID            varchar (5  )
         , @NEW_USER_DATE     varchar (10 )

   declare @sMsg   varchar(300)
    -------------------------------------------------------------------------------------------------------
    -- 델파이에서 트리거 에러 메세지처리오류때문에 빈쿼리 하나를 select한다..                             --
    -------------------------------------------------------------------------------------------------------        
    SELECT @sMsg = ACCT_CD
      FROM GCCACCTT
     WHERE ACCT_CD = '00000'




   /*변수 초기화*/
   select @NEW_TR_KIND      = ''
        , @NEW_TR_CLASS     = ''
        , @NEW_VENDOR_CD    = ''
        , @NEW_VENDOR_NM    = ''
        , @NEW_NAT_YN       = ''
        , @NEW_REG_DEPT_CD  = ''
        , @NEW_VALID        = ''
        , @NEW_BIZSNO       = ''
        , @NEW_PRESI        = ''
        , @NEW_ADDR         = ''
        , @NEW_ZIPCODE      = ''
        , @NEW_PHONE1       = ''
        , @NEW_PHONE2       = ''
        , @NEW_FAX1         = ''
        , @NEW_FAX2         = ''
        , @NEW_BIZ_CLS      = ''
        , @NEW_BIZ_TYPE     = ''
        , @NEW_EMAIL        = ''
        , @NEW_ID           = ''
        , @NEW_USER_DATE    = ''

   declare curEZ_VENDOR_MASTER cursor for
      select  rtrim(TR_KIND     )   TR_KIND     
             ,rtrim(TR_CLASS    )   TR_CLASS    
             ,rtrim(VENDOR_CD   )   VENDOR_CD   
             ,rtrim(VENDOR_NM   )   VENDOR_NM   
             ,rtrim(NAT_YN      )   NAT_YN      
             ,rtrim(REG_DEPT_CD )   REG_DEPT_CD 
             ,rtrim(VALID       )   VALID       
             ,rtrim(BIZSNO      )   BIZSNO      
             ,rtrim(PRESI       )   PRESI       
             ,rtrim(ADDR        )   ADDR        
             ,rtrim(ZIPCODE     )   ZIPCODE     
             ,rtrim(PHONE1      )   PHONE1      
             ,rtrim(PHONE2      )   PHONE2      
             ,rtrim(FAX1        )   FAX1        
             ,rtrim(FAX2        )   FAX2        
             ,rtrim(BIZ_CLS     )   BIZ_CLS     
             ,rtrim(BIZ_TYPE    )   BIZ_TYPE    
             ,rtrim(EMAIL       )   EMAIL       
             ,rtrim(ID          )   ID          
             ,rtrim(Str_replace(convert(varchar,USER_DATE,111),'/','-') ) UER_DATE
        from inserted
       where TR_NO   like 'E%'
    order by TR_CLASS, TR_KIND


    open curEZ_VENDOR_MASTER

    fetch  curEZ_VENDOR_MASTER into
            @NEW_TR_KIND
          , @NEW_TR_CLASS
          , @NEW_VENDOR_CD
          , @NEW_VENDOR_NM
          , @NEW_NAT_YN
          , @NEW_REG_DEPT_CD
          , @NEW_VALID
          , @NEW_BIZSNO
          , @NEW_PRESI
          , @NEW_ADDR
          , @NEW_ZIPCODE
          , @NEW_PHONE1
          , @NEW_PHONE2
          , @NEW_FAX1
          , @NEW_FAX2
          , @NEW_BIZ_CLS
          , @NEW_BIZ_TYPE
          , @NEW_EMAIL
          , @NEW_ID
          , @NEW_USER_DATE

   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0 begin

      if @NEW_TR_CLASS = 'V'   /*거래처*/
      begin

         /*EZ거래처 변경분(insert,update,delete) -> MIS 거래처이력*/
         insert into GEVENCLT
                    ( VENDOR_CD
                     ,CHA_DTETM
                     ,VENDOR_NM
                     ,REG_DEPT_CD
                     ,REG_USR
                     ,REGDTE
                     ,VALID
                     ,BIZSNO
                     ,PRESI
                     ,ADDR
                     ,ZIPCODE
                     ,PHONE1
                     ,PHONE2
                     ,FAX1
                     ,FAX2
                     ,BIZ_CLS
                     ,BIZ_TYPE
                     ,EMAIL               )
              values (
                       @NEW_VENDOR_CD
                     , getdate()
                     , @NEW_VENDOR_NM
                     , @NEW_REG_DEPT_CD
                     , @NEW_ID
                     , @NEW_USER_DATE
                     , @NEW_VALID
                     , @NEW_BIZSNO
                     , @NEW_PRESI
                     , @NEW_ADDR
                     , @NEW_ZIPCODE
                     , @NEW_PHONE1
                     , @NEW_PHONE2
                     , @NEW_FAX1
                     , @NEW_FAX2
                     , @NEW_BIZ_CLS
                     , @NEW_BIZ_TYPE
                     , @NEW_EMAIL        )

         if @@ERROR <> 0
         begin
            SELECT @iERROR = 20000 + @@ERROR
            ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS거래처변경이력(GEVENCLT) 등록오류'
         end


         select @EXISTS_CNT = count(1)
           from GEVNDIFT
          where VENDOR_CD = @NEW_VENDOR_CD

         if @EXISTS_CNT = 0    /*기존 거래처CD가 없을경우*/
         begin
            /*EZ거래처  -> MIS 거래처 등록*/
            insert into GEVNDIFT
                       ( VENDOR_CD
                        ,VENDOR_NM
                        ,REG_DEPT_CD
                        ,REG_USR
                        ,REGDTE
                        ,VALID
                        ,BIZSNO
                        ,PRESI
                        ,ADDR
                        ,ZIPCODE
                        ,PHONE1
                        ,PHONE2
                        ,FAX1
                        ,FAX2
                        ,BIZ_CLS
                        ,BIZ_TYPE
                        ,EMAIL          )
                values (
                         @NEW_VENDOR_CD
                       , @NEW_VENDOR_NM
                       , @NEW_REG_DEPT_CD
                       , @NEW_ID
                       , @NEW_USER_DATE
                       , @NEW_VALID
                       , @NEW_BIZSNO
                       , @NEW_PRESI
                       , @NEW_ADDR
                       , @NEW_ZIPCODE
                       , @NEW_PHONE1
                       , @NEW_PHONE2
                       , @NEW_FAX1
                       , @NEW_FAX2
                       , @NEW_BIZ_CLS
                       , @NEW_BIZ_TYPE
                       , @NEW_EMAIL     )

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS거래처(GEVNDIFT) 등록오류'
            end

         end
         else
         begin
            /*EZ거래처   -> MIS 거래처 수정-트랜잭션종류(TR_KIND)가 삭제(D)면 유효여부(VALID)를 'N'으로 */
            update GEVNDIFT
             set
                   VENDOR_NM           = @NEW_VENDOR_NM
                ,  REG_DEPT_CD         = @NEW_REG_DEPT_CD
                ,  REG_USR             = @NEW_ID
                ,  REGDTE              = @NEW_USER_DATE
                ,  VALID               = (case when @NEW_TR_KIND='D' then 'N' else @NEW_VALID end)
                ,  BIZSNO              = @NEW_BIZSNO
                ,  PRESI               = @NEW_PRESI
                ,  ADDR                = @NEW_ADDR
                ,  ZIPCODE             = @NEW_ZIPCODE
                ,  PHONE1              = @NEW_PHONE1
                ,  PHONE2              = @NEW_PHONE2
                ,  FAX1                = @NEW_FAX1
                ,  FAX2                = @NEW_FAX2
                ,  BIZ_CLS             = @NEW_BIZ_CLS
                ,  BIZ_TYPE            = @NEW_BIZ_TYPE
                ,  EMAIL               = @NEW_EMAIL
            where  VENDOR_CD           = @NEW_VENDOR_CD

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS거래처(GEVNDIFT) 수정오류'
            end

            if @NEW_TR_KIND='D'    /*트랜잭션종류(TR_KIND)가 삭제(D)*/
            begin
               /*관리부서별 거래처 테이블[GEMDVNDT] 삭제 */
               delete
                 from GEMDVNDT
                where VENDOR_CD = @NEW_VENDOR_CD

               if @@ERROR <> 0
               begin
                  SELECT @iERROR = 20000 + @@ERROR
                  ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS관리부서별 거래처 테이블(GEMDVNDT) 삭제오류'
               end

            end
         end
      end  /*end-if @NEW_TR_CLASS = 'V' 거래처*/

      else if @NEW_TR_CLASS = 'M'   /*제조사*/
      begin
         select @EXISTS_CNT = count(1)
           from GEMANCOT
          where MAKER_CD = @NEW_VENDOR_CD

         if @EXISTS_CNT = 0    /*기존 제조사CD가 없을경우*/
         begin
            /*EZ 제조회사 신규등록 -> MIS 제조회사 */
            insert into GEMANCOT
                       (  MAKER_CD
                        , MAKER_NM
                        , NAT_YN
                        , BIZNO
                        , PRESI
                        , ZIPCODE
                        , ADDR
                        , EMAIL
                        , PHONE1
                        , PHONE2
                        , FAX1
                        , FAX2
                        , BIZ_CLS
                        , BIZ_TYPE
                        , ID
                        , USER_DATE       )
                 values (
                          @NEW_VENDOR_CD
                        , @NEW_VENDOR_NM
                        , @NEW_NAT_YN
                        , @NEW_BIZSNO
                        , @NEW_PRESI
                        , @NEW_ZIPCODE
                        , @NEW_ADDR
                        , @NEW_EMAIL
                        , @NEW_PHONE1
                        , @NEW_PHONE2
                        , @NEW_FAX1
                        , @NEW_FAX2
                        , @NEW_BIZ_CLS
                        , @NEW_BIZ_TYPE
                        , @NEW_ID
                        , @NEW_USER_DATE
                        )

            if @@ERROR <> 0
            begin
               SELECT @iERROR = 20000 + @@ERROR
               ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS제조사(GEMANCOT) 등록오류'
            end
         end
         else
         begin
            if @NEW_TR_KIND <> 'D'
            begin
               /*EZ제조사   -> MIS 제조사 수정*/
               update GEMANCOT
                  Set
                      MAKER_NM       = @NEW_VENDOR_NM
                    , NAT_YN         = @NEW_NAT_YN
                    , BIZNO          = @NEW_BIZSNO
                    , PRESI          = @NEW_PRESI
                    , ZIPCODE        = @NEW_ZIPCODE
                    , ADDR           = @NEW_ADDR
                    , EMAIL          = @NEW_EMAIL
                    , PHONE1         = @NEW_PHONE1
                    , PHONE2         = @NEW_PHONE2
                    , FAX1           = @NEW_FAX1
                    , FAX2           = @NEW_FAX2
                    , BIZ_CLS        = @NEW_BIZ_CLS
                    , ID             = @NEW_ID
                    , USER_DATE      = @NEW_USER_DATE
                where MAKER_CD       = @NEW_VENDOR_CD

               if @@ERROR <> 0
               begin
                  SELECT @iERROR = 20000 + @@ERROR
                  ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS제조사(GEMANCOT) 수정오류'
               end
            end
            else if @NEW_TR_KIND = 'D'
            begin
               /*EZ제조사   -> MIS 제조사 삭제*/
               delete
                 from GEMANCOT
                where MAKER_CD       = @NEW_VENDOR_CD

               if @@ERROR <> 0
               begin
                  SELECT @iERROR = 20000 + @@ERROR
                  ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS제조사(GEMANCOT) 삭제오류'
               end

               /*EZ제조사   -> MIS 관리부서별 제조회사 삭제*/
               delete
                 from GEMDMKRT
                where MAKER_CD       = @NEW_VENDOR_CD

               if @@ERROR <> 0
               begin
                  SELECT @iERROR = 20000 + @@ERROR
                  ROLLBACK TRIGGER WITH RAISERROR @iERROR 'MIS관리부서별 제조회사(GEMDMKRT) 삭제오류'
               end
            end
         end
      end    /*end-if @NEW_TR_CLASS = 'M' 제조사*/

      fetch  curEZ_VENDOR_MASTER into
              @NEW_TR_KIND
            , @NEW_TR_CLASS
            , @NEW_VENDOR_CD
            , @NEW_VENDOR_NM
            , @NEW_NAT_YN
            , @NEW_REG_DEPT_CD
            , @NEW_VALID
            , @NEW_BIZSNO
            , @NEW_PRESI
            , @NEW_ADDR
            , @NEW_ZIPCODE
            , @NEW_PHONE1
            , @NEW_PHONE2
            , @NEW_FAX1
            , @NEW_FAX2
            , @NEW_BIZ_CLS
            , @NEW_BIZ_TYPE
            , @NEW_EMAIL
            , @NEW_ID
            , @NEW_USER_DATE

   end  /*end-while @@sqlstatus = 0 */

   /* Cursor Close */
   close curEZ_VENDOR_MASTER

   /* Cusor Deallocate */
   deallocate cursor curEZ_VENDOR_MASTER

   RETURN


GO







