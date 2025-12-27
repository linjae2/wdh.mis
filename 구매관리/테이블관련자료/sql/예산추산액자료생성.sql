if exists (select 1 from sysobjects where name = 'GCBGAGRT_CONV')
   Drop table GCBGAGRT_CONV
GO

create table GCBGAGRT_CONV (    BUY_CLS            varchar(1)
                                  , DEPT_CD            varchar(5)
                                  , YR                 varchar(4)
                                  , SEQ                varchar(5)
                                  , DTE                varchar(10)
                                  , HOSPI              varchar(1)
                                  , BUD_SEQNO          varchar(5)
                                  , NEW_BUD_AGRE_NO    varchar(15)
                                  , SELF_BUD_YN        varchar(1)
                                )
go                                

if exists (select 1 from sysobjects where name = 'GCBGAGRT_CRT')
   Drop procedure GCBGAGRT_CRT
GO

create procedure GCBGAGRT_CRT @FROM_DTE varchar(10)
                             ,@TO_DTE   varchar(10)
as
   declare @BUY_CLS            varchar(1)
         , @DEPT_CD            varchar(5)
         , @YR                 varchar(4)
         , @SEQ                varchar(5)
         , @DTE                varchar(10)
         , @HOSPI              varchar(1)
         , @BUD_SEQNO          varchar(5)
         , @NEW_BUD_AGRE_NO    varchar(15)
         , @SELF_BUD_YN        varchar(1)
         , @iERROR             int

begin

   declare curGEBRCMST cursor for
       select BUY_CLS
             ,DEPT_CD
             ,YR
             ,convert(varchar,SEQ  )
             ,DTE
             ,HOSPI
             ,'1'
         from GEBRCMST
        where DTE between  @FROM_DTE and @TO_DTE
          and BUY_REQ_CLS = '1'      --일반계약건만
          and EZ_DEL_DATE is null



   declare curGECDCMNT cursor for
       select A.CONT_SEND_CD
             ,A.DEPT_CD
             ,A.YR
             ,convert(varchar,A.SEQ  )
             ,A.CONT_DTE
             ,B.HSP_CLS
             ,'1'
         from GECDCMNT  A, CCDEPART B
        where B.DEPT_CD   = A.DEPT_CD
          and A.CONT_DTE between  @FROM_DTE and @TO_DTE
          and A.CONT_SEND_CD = 'R'


   declare curGEMDPICT cursor for
       select A.PUTIN_CLS
             ,A.DEPT_CD
             ,A.YR
             ,convert(varchar,A.SEQ  )
             ,A.PUTIN_DTE
             ,B.HSP_CLS
             ,'1'
         from GEMDPICT  A, CCDEPART B
        where B.DEPT_CD   = A.DEPT_CD
          and A.PUTIN_DTE between  @FROM_DTE and @TO_DTE
          and A.PUTIN_CLS = 'A'


   delete from GCBGAGRT_CONV

   ----------------------------------------------------------------------------------------------------
   --구매요구서 추산액 처리
   ----------------------------------------------------------------------------------------------------
   open curGEBRCMST
   fetch curGEBRCMST into   @BUY_CLS
                          , @DEPT_CD
                          , @YR
                          , @SEQ
                          , @DTE
                          , @HOSPI
                          , @BUD_SEQNO


   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin

         /*구매요구부서 자체통제예산 여부
          - 재고자산 일반계약 구매요구명세 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" 일경우는 자체통제예산
          - 재고자산이 아닐경우는 자체통제예산이 아님.*/
      SELECT @SELF_BUD_YN = (case when sum(case when A.BUD_CD='3' then 0 else 1 end) = 0 then 'Y' else 'N' end)
        FROM GEBRDEST B,  GEBRCMST D, GEMTCDIT C, GCCACCTT A
       WHERE B.BUY_CLS   = D.BUY_CLS
         AND B.DEPT_CD   = D.DEPT_CD
         AND B.YR        = D.YR
         AND B.SEQ       = D.SEQ
         AND C.ASSET_CLS = B.ASSET_CLS
         AND C.MTR_CD    = B.MTR_CD
         AND C.MTR_SUBCD = B.MTR_SUBCD
         AND A.ACCT_CD   = C.ACCT_CD
         AND D.BUY_CLS   = @BUY_CLS
         AND D.DEPT_CD   = @DEPT_CD
         AND D.YR        = @YR
         AND D.SEQ       = convert(int,@SEQ)
         AND D.BUY_REQ_CLS = '1'           /*일반계약*/
         AND D.EZ_DEL_DTE is null

      insert into GCBGAGRT_CONV
         values (@BUY_CLS
                , @DEPT_CD
                , @YR
                , @SEQ
                , @DTE
                , @HOSPI
                , @BUD_SEQNO
                , null
                , @SELF_BUD_YN )



      if @SELF_BUD_YN = 'Y'
      begin

         if exists (select 1
                      from GCBGAGRT
                     where BUY_CLS = '2'
                       and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                       and BUD_SEQ    = 3  /*구매요구자체통제예산 Interface자료*/ )
         begin
            /*-----------------------------------------------------------------
              추산지출내역 삭제
            -----------------------------------------------------------------*/
            delete
              from GCBGAGRT
             where BUY_CLS = '2'
               and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
                raiserror @@ERROR '구매요구운영 합의취소시 예산합의테이블(GCBGAGRT) 삭제오류입니다.'

            end
         end



         SELECT @NEW_BUD_AGRE_NO = convert(varchar,ISNULL(MAX(AGRENO),0)+1 )
           FROM GCBGAGRT
          WHERE BUD_DTE  = str_replace(@DTE,'-',null)

         SELECT @NEW_BUD_AGRE_NO = str_replace(@DTE,'-',null)  ||replicate('0',4-Len(@NEW_BUD_AGRE_NO)) ||@NEW_BUD_AGRE_NO



         /*-----------------------------------------------------------------
           협의시 --> 추산지출내역 생성
         -----------------------------------------------------------------*/
         INSERT INTO GCBGAGRT ( BUD_DTE ,
                                BUD_SEQ ,
                                FIS_YR,
                                HOSPI ,
                                COST_UNT ,
                                BUD_CD,
                                ACCT_CD ,
                                BUD_SEQNO ,
                                FIS_MONTH,
                                BUY_REQ_NO,
                                LINE_NO,
                                REGDTE ,
                                REG_USR,
                                BUD_REQ_NO ,
                                ROWNO ,
                                ESTI_MONY,
                                USED_MONY,
                                AGRENO ,
                                TITLE ,
                                VENDOR,
                                AGRE_STEP,
                                BUY_CLS )
                        SELECT substring(@NEW_BUD_AGRE_NO, 1,8) ,
                               3 ,  /*2005-01-05 자체통제예산은 3으로 그외는 1*/
                               substring(@NEW_BUD_AGRE_NO,1,4),
                               @HOSPI ,
                               @DEPT_CD ,
                               C.BUD_CD ,
                               C.ACCT_CD ,
                               convert(int,@BUD_SEQNO),
                               substring(@NEW_BUD_AGRE_NO, 5, 2),
                               (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                               A.LINE_NO ,
                               convert(varchar,getDate(),112),  /*YYYYMMDD*/
                               'GE001',
                               (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                               A.LINE_NO ,
                               A.MONY,
                               0,
                               convert(int,substring(@NEW_BUD_AGRE_NO, 9,4)) ,
                               substring(B.MTR_NM_KOR, 1, 50) ,
                               NULL,
                               '3' /*예산합의단계 */,
                               '2' /*구매요구 자산*/
                          FROM GEBRDEST A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD
                                                          FROM GCCACCTT
                                                         WHERE BUD_AGRE_YN = 'Y'
                                                            or BUD_CD = '3' ) C
                         WHERE A.BUY_CLS    = @BUY_CLS
                           AND A.DEPT_CD    = @DEPT_CD
                           AND A.YR         = @YR
                           AND A.SEQ        = convert(int,@SEQ)
                           AND B.ASSET_CLS  = A.ASSET_CLS
                           AND B.MTR_CD     = A.MTR_CD
                           AND B.MTR_SUBCD  = A.MTR_SUBCD
                           AND B.ACCT_CD    = C.ACCT_CD

         if @@ERROR <> 0
         begin
             SELECT @iERROR = 20000 + @@ERROR
             raiserror @@ERROR '구매요구운영 합의처리시 예산합의테이블(GCBGAGRT) 등록오류입니다.'
         end

         update GEBRCMST
            set BUD_AGRE_YN = 'Y'
               ,BUD_AGRE_NO = @NEW_BUD_AGRE_NO
         WHERE BUY_CLS    = @BUY_CLS
           AND DEPT_CD    = @DEPT_CD
           AND YR         = @YR
           AND SEQ        = convert(int,@SEQ)

         if @@ERROR <> 0
         begin
             SELECT @iERROR = 20000 + @@ERROR
             raiserror @@ERROR '구매요구운영 합의처리시 예산합의테이블(GCBGAGRT) 등록오류입니다.'
         end


         update GCBGAGRT_CONV
           set NEW_BUD_AGRE_NO = @NEW_BUD_AGRE_NO
         where BUY_CLS    = @BUY_CLS
           and DEPT_CD    = @DEPT_CD
           and YR         = @YR
           and SEQ        = @SEQ

      end


      fetch curGEBRCMST into
                            @BUY_CLS
                          , @DEPT_CD
                          , @YR
                          , @SEQ
                          , @DTE
                          , @HOSPI
                          , @BUD_SEQNO
   end

      /* Cursor Close */
   close curGEBRCMST

   /* Cusor Deallocate */
   deallocate cursor curGEBRCMST







   ----------------------------------------------------------------------------------------------------
   --납품지시서 추산액 처리
   ----------------------------------------------------------------------------------------------------
   open curGECDCMNT
   fetch curGECDCMNT into   @BUY_CLS
                          , @DEPT_CD
                          , @YR
                          , @SEQ
                          , @DTE
                          , @HOSPI
                          , @BUD_SEQNO


   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin

         /*구매요구부서 자체통제예산 여부
          - 재고자산 일반계약 구매요구명세 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" 일경우는 자체통제예산
          - 재고자산이 아닐경우는 자체통제예산이 아님.*/
      SELECT @SELF_BUD_YN = (case when sum(case when A.BUD_CD='3' then 0 else 1 end) = 0 then 'Y' else 'N' end)
        FROM GECDDETT B,  GECDCMNT D, GEMTCDIT C, GCCACCTT A
       WHERE B.CONT_SEND_CD   = D.CONT_SEND_CD
         AND B.DEPT_CD   = D.DEPT_CD
         AND B.YR        = D.YR
         AND B.SEQ       = D.SEQ
         AND C.ASSET_CLS = B.ASSET_CLS
         AND C.MTR_CD    = B.MTR_CD
         AND C.MTR_SUBCD = B.MTR_SUBCD
         AND A.ACCT_CD   = C.ACCT_CD
         AND D.CONT_SEND_CD   = @BUY_CLS
         AND D.DEPT_CD   = @DEPT_CD
         AND D.YR        = @YR
         AND D.SEQ       = convert(int,@SEQ)

      insert into GCBGAGRT_CONV
         values (@BUY_CLS
                , @DEPT_CD
                , @YR
                , @SEQ
                , @DTE
                , @HOSPI
                , @BUD_SEQNO
                , null
                , @SELF_BUD_YN )


      if @SELF_BUD_YN = 'Y'
      begin


         if exists (select 1
                      from GCBGAGRT
                     where BUY_CLS = '2'
                       and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                       and BUD_SEQ    = 3  /*구매요구자체통제예산 Interface자료*/ )
         begin
            /*-----------------------------------------------------------------
              추산지출내역 삭제
            -----------------------------------------------------------------*/
            delete
              from GCBGAGRT
             where BUY_CLS = '2'
               and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
                raiserror @@ERROR '구매요구운영 합의취소시 예산합의테이블(GCBGAGRT) 삭제오류입니다.'

            end
         end



         SELECT @NEW_BUD_AGRE_NO = convert(varchar,ISNULL(MAX(AGRENO),0)+1 )
           FROM GCBGAGRT
          WHERE BUD_DTE  = str_replace(@DTE,'-',null)

         SELECT @NEW_BUD_AGRE_NO = str_replace(@DTE,'-',null)  ||replicate('0',4-Len(@NEW_BUD_AGRE_NO)) ||@NEW_BUD_AGRE_NO



         /*-----------------------------------------------------------------
           협의시 --> 추산지출내역 생성
         -----------------------------------------------------------------*/
         INSERT INTO GCBGAGRT ( BUD_DTE ,
                                BUD_SEQ ,
                                FIS_YR,
                                HOSPI ,
                                COST_UNT ,
                                BUD_CD,
                                ACCT_CD ,
                                BUD_SEQNO ,
                                FIS_MONTH,
                                BUY_REQ_NO,
                                LINE_NO,
                                REGDTE ,
                                REG_USR,
                                BUD_REQ_NO ,
                                ROWNO ,
                                ESTI_MONY,
                                USED_MONY,
                                AGRENO ,
                                TITLE ,
                                VENDOR,
                                AGRE_STEP,
                                BUY_CLS )
                        SELECT substring(@NEW_BUD_AGRE_NO, 1,8) ,
                               3 ,  /*2005-01-05 자체통제예산은 3으로 그외는 1*/
                               substring(@NEW_BUD_AGRE_NO,1,4),
                               @HOSPI ,
                               @DEPT_CD ,
                               C.BUD_CD ,
                               C.ACCT_CD ,
                               convert(int,@BUD_SEQNO),
                               substring(@NEW_BUD_AGRE_NO, 5, 2),
                               (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                               A.LINE_NO ,
                               convert(varchar,getDate(),112),  /*YYYYMMDD*/
                               'GE001',
                               (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                               A.LINE_NO ,
                               A.MONY,
                               0,
                               convert(int,substring(@NEW_BUD_AGRE_NO, 9,4)) ,
                               substring(B.MTR_NM_KOR, 1, 50) ,
                               NULL,
                               '3' /*예산합의단계 */,
                               '2' /*구매요구 자산*/
                          FROM GECDDETT A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD
                                                          FROM GCCACCTT
                                                         WHERE BUD_AGRE_YN = 'Y'
                                                            or BUD_CD = '3' ) C
                         WHERE A.CONT_SEND_CD    = @BUY_CLS
                           AND A.DEPT_CD         = @DEPT_CD
                           AND A.YR              = @YR
                           AND A.SEQ             = convert(int,@SEQ)
                           AND B.ASSET_CLS       = A.ASSET_CLS
                           AND B.MTR_CD          = A.MTR_CD
                           AND B.MTR_SUBCD       = A.MTR_SUBCD
                           AND B.ACCT_CD         = C.ACCT_CD

         if @@ERROR <> 0
         begin
             SELECT @iERROR = 20000 + @@ERROR
             raiserror @@ERROR '구매요구운영 합의처리시 예산합의테이블(GCBGAGRT) 등록오류입니다.'
         end

         update GCBGAGRT_CONV
           set NEW_BUD_AGRE_NO = @NEW_BUD_AGRE_NO
         where BUY_CLS    = @BUY_CLS
           and DEPT_CD    = @DEPT_CD
           and YR         = @YR
           and SEQ        = @SEQ

      end


      fetch curGECDCMNT into   @BUY_CLS
                             , @DEPT_CD
                             , @YR
                             , @SEQ
                             , @DTE
                             , @HOSPI
                             , @BUD_SEQNO
   end

      /* Cursor Close */
   close curGECDCMNT

   /* Cusor Deallocate */
   deallocate cursor curGECDCMNT








   ----------------------------------------------------------------------------------------------------
   --입고 집행액 처리
   ----------------------------------------------------------------------------------------------------
   open curGEMDPICT
   fetch curGEMDPICT into   @BUY_CLS
                          , @DEPT_CD
                          , @YR
                          , @SEQ
                          , @DTE
                          , @HOSPI
                          , @BUD_SEQNO


   /* 입력된 건수만큼 처리한다 */
   while @@sqlstatus = 0
   begin

         /*입고 자체통제예산 여부
          - 재고자산 일반계약 구매요구명세 물품에 대해  계정과목 예산편성구분(BUD_CD)이 모두 "3 구매" "4"자본 일경우는 자체통제예산
          - 재고자산이 아닐경우는 자체통제예산이 아님.*/
      SELECT @SELF_BUD_YN = (case when sum(case when A.BUD_CD in ('3','4') then 0 else 1 end) = 0 then 'Y' else 'N' end)
        FROM GEMDPIDT B,  GEMDPICT D, GEMTCDIT C, GCCACCTT A
       WHERE B.PUTIN_CLS   = D.PUTIN_CLS
         AND B.DEPT_CD   = D.DEPT_CD
         AND B.YR        = D.YR
         AND B.SEQ       = D.SEQ
         AND C.ASSET_CLS = B.ASSET_CLS
         AND C.MTR_CD    = B.MTR_CD
         AND C.MTR_SUBCD = B.MTR_SUBCD
         AND A.ACCT_CD   = C.ACCT_CD
         AND D.PUTIN_CLS   = @BUY_CLS
         AND D.DEPT_CD   = @DEPT_CD
         AND D.YR        = @YR
         AND D.SEQ       = convert(int,@SEQ)

      insert into GCBGAGRT_CONV
         values (@BUY_CLS
                , @DEPT_CD
                , @YR
                , @SEQ
                , @DTE
                , @HOSPI
                , @BUD_SEQNO
                , null
                , @SELF_BUD_YN )


      if @SELF_BUD_YN = 'Y'
      begin


         if exists (select 1
                      from GCBGAGRT
                     where BUY_CLS = '2'
                       and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )
                       and BUD_SEQ    = 3  /*구매요구자체통제예산 Interface자료*/ )
         begin
            /*-----------------------------------------------------------------
              추산지출내역 삭제
            -----------------------------------------------------------------*/
            delete
              from GCBGAGRT
             where BUY_CLS = '2'
               and BUY_REQ_NO = (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ )

            if @@ERROR <> 0
            begin
                SELECT @iERROR = 20000 + @@ERROR
                raiserror @@ERROR '구매요구운영 합의취소시 예산합의테이블(GCBGAGRT) 삭제오류입니다.'

            end
         end





         SELECT @NEW_BUD_AGRE_NO = convert(varchar,ISNULL(MAX(AGRENO),0)+1 )
           FROM GCBGAGRT
          WHERE BUD_DTE  = str_replace(@DTE,'-',null)

         SELECT @NEW_BUD_AGRE_NO = str_replace(@DTE,'-',null)  ||replicate('0',4-Len(@NEW_BUD_AGRE_NO)) ||@NEW_BUD_AGRE_NO



         /*-----------------------------------------------------------------
           협의시 --> 추산지출내역 생성
         -----------------------------------------------------------------*/
         INSERT INTO GCBGAGRT ( BUD_DTE ,
                                BUD_SEQ ,
                                FIS_YR,
                                HOSPI ,
                                COST_UNT ,
                                BUD_CD,
                                ACCT_CD ,
                                BUD_SEQNO ,
                                FIS_MONTH,
                                BUY_REQ_NO,
                                LINE_NO,
                                REGDTE ,
                                REG_USR,
                                BUD_REQ_NO ,
                                ROWNO ,
                                ESTI_MONY,
                                USED_MONY,
                                AGRENO ,
                                TITLE ,
                                VENDOR,
                                AGRE_STEP,
                                BUY_CLS )
                        SELECT substring(@NEW_BUD_AGRE_NO, 1,8) ,
                               3 ,  /*2005-01-05 자체통제예산은 3으로 그외는 1*/
                               substring(@NEW_BUD_AGRE_NO,1,4),
                               @HOSPI ,
                               @DEPT_CD ,
                               C.BUD_CD ,
                               C.ACCT_CD ,
                               convert(int,@BUD_SEQNO),
                               substring(@NEW_BUD_AGRE_NO, 5, 2),
                               (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                               A.LINE_NO ,
                               convert(varchar,getDate(),112),  /*YYYYMMDD*/
                               'GE001',
                               (@BUY_CLS || @DEPT_CD || replicate(' ', 5-LEN(@DEPT_CD)) || @YR || replicate('0',5-LEN(@SEQ)) || @SEQ ),
                               A.LINE_NO ,
                               0,
                               A.PUTIN_MONY,
                               convert(int,substring(@NEW_BUD_AGRE_NO, 9,4)) ,
                               substring(B.MTR_NM_KOR, 1, 50) ,
                               NULL,
                               '3' /*예산합의단계 */,
                               '2' /*구매요구 자산*/
                          FROM GEMDPIDT A, GEMTCDIT B, (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD
                                                          FROM GCCACCTT
                                                         WHERE BUD_AGRE_YN = 'Y'
                                                            or BUD_CD = '3' ) C
                         WHERE A.PUTIN_CLS       = @BUY_CLS
                           AND A.DEPT_CD         = @DEPT_CD
                           AND A.YR              = @YR
                           AND A.SEQ             = convert(int,@SEQ)
                           AND B.ASSET_CLS       = A.ASSET_CLS
                           AND B.MTR_CD          = A.MTR_CD
                           AND B.MTR_SUBCD       = A.MTR_SUBCD
                           AND B.ACCT_CD         = C.ACCT_CD

         if @@ERROR <> 0
         begin
             SELECT @iERROR = 20000 + @@ERROR
             raiserror @@ERROR '구매요구운영 합의처리시 예산합의테이블(GCBGAGRT) 등록오류입니다.'
         end

         update GCBGAGRT_CONV
           set NEW_BUD_AGRE_NO = @NEW_BUD_AGRE_NO
         where BUY_CLS    = @BUY_CLS
           and DEPT_CD    = @DEPT_CD
           and YR         = @YR
           and SEQ        = @SEQ

      end


      fetch curGEMDPICT into   @BUY_CLS
                          , @DEPT_CD
                          , @YR
                          , @SEQ
                          , @DTE
                          , @HOSPI
                          , @BUD_SEQNO
   end

      /* Cursor Close */
   close curGEMDPICT

   /* Cusor Deallocate */
   deallocate cursor curGEMDPICT

  
   select * 
     from GCBGAGRT_CONV
    order by BUY_CLS, DEPT_CD,  DTE 

end
go