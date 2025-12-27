/*****************************************************************************/
/*  PROCEDURE 명 :   예금거래내역 프로시져                                   */
/*  DB 명        :   mis                                                     */
/*  Procedure ID :   GCSLIPFT_PROC                                           */
/*  내    용     :   예금처리구분에 해당하는 예금거래내역 처리               */
/*  개발일자     :   2004.06                                                 */
/*  개 발 자     :                                                           */
/*****************************************************************************/

/* 이미 존재하는 프로시져이면 삭제한다. */
IF EXISTS 
  ( select 1 
     from sysobjects 
    where type = 'P'
      and name = 'GCSLIPFT_PROC')
BEGIN
    DROP PROCEDURE GCSLIPFT_PROC
END
GO

CREATE PROCEDURE GCSLIPFT_PROC
                (  @in_state            VARCHAR(10)  ,
                   @old_fis_dte         VARCHAR(10)  ,
                   @old_slp_cd          VARCHAR(2)   ,
                   @old_bil_no          VARCHAR(20)  ,
                   @old_rowno           NUMERIC(3,0) ,
                   @old_acct_cd         VARCHAR(9)   ,
                   @old_funds_knd_cd    VARCHAR(2)   ,
                   @old_bnk_cd          VARCHAR(2)   ,
                   @old_accno           VARCHAR(22)  ,
                   @old_mgtno           VARCHAR(9)   ,
                   @old_svg_trs_cd      VARCHAR(2)   ,
                   @old_reg_usr         VARCHAR(5)   ,
                   @old_regdte          VARCHAR(10)  ,
                   @old_d_mony          NUMERIC(16,2),
                   @old_c_mony          NUMERIC(16,2),
                   @old_sdte            VARCHAR(10)  ,
                   @old_edte            VARCHAR(10)  ,
                   @old_comments        VARCHAR(200) ,
                   @new_fis_dte         VARCHAR(10)  ,  
                   @new_slp_cd          VARCHAR(2)   ,  
                   @new_bil_no          VARCHAR(20)  ,  
                   @new_rowno           NUMERIC(3,0) ,  
                   @new_acct_cd         VARCHAR(9)   ,  
                   @new_funds_knd_cd    VARCHAR(2)   ,  
                   @new_bnk_cd          VARCHAR(2)   ,  
                   @new_accno           VARCHAR(22)  ,  
                   @new_mgtno           VARCHAR(9)   ,  
                   @new_svg_trs_cd      VARCHAR(2)   ,  
                   @new_reg_usr         VARCHAR(5)   ,  
                   @new_regdte          VARCHAR(10)  ,  
                   @new_d_mony          NUMERIC(16,2),  
                   @new_c_mony          NUMERIC(16,2),  
                   @new_sdte            VARCHAR(10)  ,  
                   @new_edte            VARCHAR(10)  ,  
                   @new_comments        VARCHAR(200) ,  
                   @retmsg              VARCHAR(300) OUTPUT) /* 에러메세지 */
AS                  
  DECLARE    
    @sFunds_Knd_cd  VARCHAR(2),
    @sSvg_cd        VARCHAR(2),
    @sBnk_cd        VARCHAR(2),
    @sSeqno         VARCHAR(22),
    @sAccnoIN       VARCHAR(1), 
    
    @cFunds_Knd_cd  VARCHAR(2),
    @cSvg_cd        VARCHAR(2),
    @cBnk_cd        VARCHAR(2),
    @cSeqno         VARCHAR(22),
    @cFis_dte       VARCHAR(10), 
    @cSdte          VARCHAR(10), 
    @cEdte          VARCHAR(10), 
    @cMisu_ija      NUMERIC(16,2) 

    /* Variable Initialize */    
    SELECT @sFunds_Knd_cd   = ''
    SELECT @sSvg_cd         = ''
    SELECT @sBnk_cd         = ''
    SELECT @sSeqno          = ''
    SELECT @sAccnoIN        = 'Y'
    
    SELECT @cFunds_Knd_cd   = ''
    SELECT @cSvg_cd         = ''
    SELECT @cBnk_cd         = ''
    SELECT @cSeqno          = ''
    SELECT @cFis_dte        = ''
    SELECT @cSdte           = ''
    SELECT @cEdte           = ''
    SELECT @cMisu_ija       = 0.0

    /* 대체전표이면 처리하지 않는다. */
    -- 대체전표에는 예금계정에대한 분개가 전혀없는지
    IF (ISNULL(@old_slp_cd,'') = ISNULL(@new_slp_cd,'') ) and 
       (@new_slp_cd in ('3','6') ) BEGIN
        -- 전표구분이 변경이 없고
        -- 전표구분이 대체(3) (6)이면 처리안함
        RETURN 0
    END

    /* 수정이나 삭제인 경우 */
    IF @in_state in ('UPDATE' , 'DELETE') BEGIN

        /* 기존 예금거래 전표번호:fis_dte+slp_cd+bil_no+rowno등록분 삭제 */
        delete from GCMSVTMT
         where FIS_DTE = @old_fis_dte
           and SLPNO   = @old_fis_dte + @old_slp_cd + @old_bil_no
           and CONVERT(VARCHAR,ISNULL(ROWNO,0)) 
               LIKE CASE @old_svg_trs_cd WHEN '8' THEN 
                        (CASE ISNULL(@old_accno,'') WHEN '' THEN '%' ELSE CONVERT(VARCHAR,@old_rowno) END)
                    ELSE CONVERT(VARCHAR,@old_rowno) END

        /* Sql Error Check */
        IF @@ERROR <> 0 BEGIN
            SELECT @retmsg = 'GCSLIPFT_PROC : 기존예금거래등록분 삭제중 오류 GCMSVTMT Delete Error...'
            RETURN @@ERROR
        END

        /*미수이자 자동 계상거래 */
        IF (@old_accno is null) and (@old_svg_trs_cd = '8') and (@old_acct_cd = '11181') BEGIN
            /* 미수이자관리테이블의 전표번호 null */
            update GCMSVMMT
               set OTHER3  = null
             where FIS_DTE = @old_fis_dte
               and OTHER3  = @old_fis_dte + @old_slp_cd + @old_bil_no

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCSLIPFT_PROC : 미수이자 자동계상거래 전표번호 null로... GCMSVTMT Update Error...'
                RETURN @@ERROR
            END
        END               
        /* 예금처리구분이 '8'인경우/아닌경우 처리 */
        ELSE IF (@old_svg_trs_cd != '8') or 
               ((@old_accno > ' ') and (@old_acct_cd = '11181') and (@old_svg_trs_cd = '8')) BEGIN

            /* 전표에 발생된 계좌에 대한 예금거래 키값 찾기                         */
            /* 자금종류+계좌번호+관리번호로써 유일한 계좌를 찾아온다                */
            /* 예금처리구분이 계정간대체(svg_trs_cd = '12')가 아닐경우는 해지계좌는 */
            /* 빼고 찾게 된다 해지된것은 계정간 대체외에 일반거래는 불가능함        */
            IF EXISTS 
                  ( select 1
                     from GCMSVMBT -- 예금관리대장
                    where FUNDS_KND_CD = @old_funds_knd_cd
                      and ACCNO        = @old_accno
                      and SEQNO        = @old_mgtno
                      and BNK_CD       = @old_bnk_cd ) 
            BEGIN
                select @sFunds_Knd_cd = FUNDS_KND_CD,  
                       @sSvg_cd       = SVG_CD,  
                       @sBnk_cd       = BNK_CD,  
                       @sSeqno        = SEQNO
                  from GCMSVMBT
                 where FUNDS_KND_CD = @old_funds_knd_cd
                   and ACCNO        = @old_accno
                   and SEQNO        = @old_mgtno
                   and BNK_CD       = @old_bnk_cd
                   -- 계정간 대체에대한 처리..
                   and @old_fis_dte <= CASE @old_svg_trs_cd WHEN '12' THEN @old_fis_dte ELSE ISNULL(CLOSE_DTE, @old_fis_dte) END
            END
            ELSE BEGIN
                IF @in_state = 'DELETE'
                    RETURN 0
                ELSE 
                    SELECT @sAccnoIN = 'N'
            END                

            /* 예금정보가 있을 경우만 처리 */
            IF @sAccnoIN = 'Y' BEGIN
                /*중도해지,만기해지거래, 미수이자계상*/
                IF @old_svg_trs_cd in ('3','4','7') BEGIN
                    /* 기미수이자 계상내역의 유효여부 null로 update */
                    update GCMSVTMT  -- 예금거래관리
                       set VALID        = null
                     where FUNDS_KND_CD = @sFunds_Knd_cd
                       and SVG_CD       = @sSvg_cd
                       and BNK_CD       = @sBnk_cd
                       and SEQNO        = @sSeqno
                       and SVG_TRS_CD   = '8'
                       and FIS_DTE     <= @old_fis_dte
                       and FIS_DTE      >  (select ISNULL(MAX(FIS_DTE), '0')
                                              from GCMSVTMT
                                             where SVG_TRS_CD   = '7'
                                               and FUNDS_KND_CD = @sFunds_Knd_cd
                                               and SVG_CD       = @sSvg_cd
                                               and BNK_CD       = @sBnk_cd
                                               and SEQNO        = @sSeqno
                                               and FIS_DTE      < @old_fis_dte)

                    /* Sql Error Check */
                    IF @@ERROR <> 0 BEGIN
                        SELECT @retmsg = 'GCSLIPFT_PROC : 기미수이자 계상내역의 유효여부 null로... GCMSVTMT Update Error...'
                        RETURN @@ERROR
                    END

                    /* 예금처리구분이 해지일경우 */
                    -- 중도해지, 만기해지
                    IF @old_svg_trs_cd in ('3','4') BEGIN
                        /* 해지테이블의 전표번호 null */
                        update GCMSVEXT
                           set SLPNO_1      = null
                         where FUNDS_KND_CD = @sFunds_Knd_cd
                           and SVG_CD       = @sSvg_cd
                           and BNK_CD       = @sBnk_cd
                           and SEQNO        = @sSeqno

                        /* Sql Error Check */
                        IF @@ERROR <> 0 BEGIN
                            SELECT @retmsg = 'GCSLIPFT_PROC : 해지테이블의 전표번호 null로... GCMSVEXT Update Error...'
                            RETURN @@ERROR
                        END

                        /* 예금기본정보테이블의 해지일자 null */
                        update GCMSVMBT
                           set CLOSE_DTE    = null
                         where FUNDS_KND_CD = @sFunds_Knd_cd
                           and SVG_CD       = @sSvg_cd
                           and BNK_CD       = @sBnk_cd
                           and SEQNO        = @sSeqno

                        /* Sql Error Check */
                        IF @@ERROR <> 0 BEGIN
                            SELECT @retmsg = 'GCSLIPFT_PROC : 예금기본정보테이블의 해지일자 null로... GCMSVMBT Update Error...'
                            RETURN @@ERROR
                        END
                    END /*end-if (예금처리구분이 해지일경우 ) */
                END /*end-if (예금처리구분이 '8'이 아닐경우 해지이거나 미수이자 상계거래 처리 */
            END /* 예금정보가 있을 경우만 처리 */
        END  /* end-if (예금처리구분이 '8'인경우/아닌경우 처리 */
    END /* 수정,삭제인 경우 */

    if @in_state in ('INSERT', 'UPDATE') BEGIN

        /* 미수이자 계상을 제외하고는, 자금종류,예치기관,계좌번호,관리번호(계좌관리번호),예금처리구분는 반드시 들어와야 함 */
        IF (ISNULL(@new_svg_trs_cd, '') != '8') BEGIN
            IF (ISNULL(@new_funds_knd_cd,'') = '') or (ISNULL(@new_bnk_cd, '') = '') or
               (ISNULL(@new_accno, '') = '') or (ISNULL(@new_mgtno, '') = '') or (ISNULL(@new_svg_trs_cd,'') = '') BEGIN
                --IF (ISNULL(@new_funds_knd_cd, '')    = '') SELECT @retmsg = '[자금종류]'
                --ELSE IF (ISNULL(@new_bnk_cd, '')     = '') SELECT @retmsg = '[예치기관111]'
                --ELSE IF (ISNULL(@new_accno, '')      = '') SELECT @retmsg = '[계좌번호]'
                --ELSE IF (ISNULL(@new_mgtno, '')      = '') SELECT @retmsg = '[관리번호]'
                --ELSE IF (ISNULL(@new_svg_trs_cd, '') = '') SELECT @retmsg = '[예금처리구분]'
                
                --SELECT @retmsg = @retmsg + '의 값이 입력되지 않았습니다...'
                RETURN 0
            END
        END

        /* 미수이자 거래가 아니거나 (미수이자 계상거래이더라도 특정계좌에대한 건별 계상일경우)는 일반거래처럼 처리*/
        /* 전표에 발생된 계좌에 대한 예금거래 키값 찾기                         */
        /* 자금종류+계좌번호+관리번호로써 유일한 계좌를 찾아온다                */
        /* 예금처리구분이 계정간대체(svg_trs_cd = '12')가 아닐경우는 해지계좌는 */
        /* 빼고 찾게 된다 해지된것은 계정간 대체외에 일반거래는 불가능함        */

        IF  (@new_svg_trs_cd != '8') or
           ((@new_accno > ' ') and (@new_svg_trs_cd = '8') and (@new_acct_cd = '11181') ) BEGIN

            IF NOT EXISTS 
                  ( select 1
                      from GCMSVMBT
                     where FUNDS_KND_CD   = rtrim(@new_funds_knd_cd)
                       and ACCNO          = rtrim(@new_accno)
                       and SEQNO          = rtrim(@new_mgtno)
                       and BNK_CD         = rtrim(@new_bnk_cd)
                       and ISNULL(@old_fis_dte,'') <= CASE @new_svg_trs_cd WHEN '12' THEN @new_fis_dte ELSE ISNULL(CLOSE_DTE, @new_fis_dte) END ) BEGIN
                SELECT @retmsg = '해당하는 예금기본정보가 없습니다...'
                RETURN -1
            END    
            ELSE BEGIN  
                /* 전표에 발생된 계좌에 대한 예금거래 키값 찾기                         */
                /* 자금종류+계좌번호+관리번호로써 유일한 계좌를 찾아온다                */
                select @sFunds_Knd_cd = FUNDS_KND_CD,  
                       @sSvg_cd       = SVG_CD,  
                       @sBnk_cd       = BNK_CD,  
                       @sSeqno        = SEQNO
                  from GCMSVMBT
                 where FUNDS_KND_CD   = rtrim(@new_funds_knd_cd)
                   and ACCNO          = rtrim(@new_accno)
                   and SEQNO          = rtrim(@new_mgtno)
                   and BNK_CD         = rtrim(@new_bnk_cd)
                   and ISNULL(@old_fis_dte,'') <= CASE @new_svg_trs_cd WHEN '12' THEN @new_fis_dte ELSE ISNULL(CLOSE_DTE, @new_fis_dte) END

            END

            insert into GCMSVTMT
                      ( FUNDS_KND_CD,
                        SVG_CD      ,
                        BNK_CD      ,
                        SEQNO       ,
                        FIS_DTE     ,
                        FIS_SEQNO   ,
                        REG_USR     ,
                        REGDTE      ,
                        OCC_ACCT_CD ,
                        D_MONY      ,
                        C_MONY      ,
                        SDTE        ,
                        EDTE        ,
                        COMMENTS    ,
                        SVG_TRS_CD  ,
                        SLPNO       ,
                        ROWNO       
                      )
                select rtrim(@sFunds_Knd_cd),
                       rtrim(@sSvg_cd)      ,
                       rtrim(@sBnk_cd)      ,
                       rtrim(@sSeqno)       ,
                       rtrim(@new_fis_dte)  ,
                       SUBSTRING(REPLICATE('0',10-LEN(CONVERT(VARCHAR(10), CONVERT(NUMERIC(10),ISNULL(MAX(FIS_SEQNO),'0'))+1)))+CONVERT(VARCHAR(10), CONVERT(NUMERIC(10), ISNULL(MAX(FIS_SEQNO),'0'))+1),2,10),
                       rtrim(@new_reg_usr)  ,
                       rtrim(@new_regdte)   ,
                       rtrim(@new_acct_cd)  ,
                       @new_d_mony   ,
                       @new_c_mony   ,
                       rtrim(@new_sdte)     ,
                       rtrim(@new_edte)     ,
                       rtrim(@new_comments) ,
                       rtrim(@new_svg_trs_cd),
                       rtrim(@new_fis_dte + @new_slp_cd + @new_bil_no),
                       @new_rowno
                  from GCMSVTMT
                 where FIS_DTE       = @new_fis_dte
                   and FUNDS_KND_CD  = @sFunds_Knd_cd
                   and SVG_CD        = @sSvg_cd
                   and BNK_CD        = @sBnk_cd
                   and SEQNO         = @sSeqno

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCSLIPFT_PROC : 예금거래 신규등록... GCMSVTMT Insert Error...'
                RETURN @@ERROR
            END

            /* 자금종류+계좌번호+관리번호 를 하면 예금기본정보에 대해 유일한 값을 가짐..     */
            /* 즉, 자금종류+계좌번호+계좌관리번호 =  자금종류+예금종목+예치기관+게좌관리번호 */
            /*중도해지,만기해지거래/미수이자상계*/
            IF @new_svg_trs_cd in ('3','4', '7') BEGIN
                /* 기미수이자 계상내역의 유효여부 'N'로 update */
                update GCMSVTMT
                   set VALID        = 'N'
                 where FUNDS_KND_CD = @sFunds_Knd_cd
                   and SVG_CD       = @sSvg_cd
                   and BNK_CD       = @sBnk_cd
                   and SEQNO        = @sSeqno
                   and SVG_TRS_CD   = '8'
                   and FIS_DTE     <= @new_fis_dte
                   and FIS_DTE     >  ( select ISNULL(MAX(FIS_DTE),'0')
                                          from GCMSVTMT
                                         where SVG_TRS_CD  = '7'
                                           and FUNDS_KND_CD = @sFunds_Knd_cd
                                           and SVG_CD       = @sSvg_cd
                                           and BNK_CD       = @sBnk_cd
                                           and SEQNO        = @sSeqno
                                           and FIS_DTE      < @new_fis_dte )

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSLIPFT_PROC : 기미수이자 계상내역의 유효여부 N로... GCMSVTMT Update Error...'
                    RETURN @@ERROR
                END

                /* 해지테이블의 전표번호 새로운 번호로 설정 */
                IF @new_svg_trs_cd in ('3','4') BEGIN
                    update GCMSVEXT
                       set SLPNO_1      = @new_fis_dte + @new_slp_cd + @new_bil_no
                     where FUNDS_KND_CD = @sFunds_Knd_cd
                       and SVG_CD       = @sSvg_cd
                       and BNK_CD       = @sBnk_cd
                       and SEQNO        = @sSeqno
                    
                    /* Sql Error Check */
                    IF @@ERROR <> 0 BEGIN
                        SELECT @retmsg = 'GCSLIPFT_PROC : 해지테이블의 전표번호 새로운 번호로 설정... GCMSVEXT Update Error...'
                        RETURN @@ERROR
                    END

                    /* 예금기본정보테이블의 해지일자를 현재 회계일자로 설정  */
                    update GCMSVMBT
                       set CLOSE_DTE    = @new_fis_dte
                     where FUNDS_KND_CD = @sFunds_Knd_cd
                       and SVG_CD       = @sSvg_cd
                       and BNK_CD       = @sBnk_cd
                       and SEQNO        = @sSeqno

                    /* Sql Error Check */
                    IF @@ERROR <> 0 BEGIN
                        SELECT @retmsg = 'GCSLIPFT_PROC : 예금기본정보테이블의 해지일자를 현재 회계일자로 설정... GCMSVMBT Update Error...'
                        RETURN @@ERROR
                    END
                END  /* end-if 해지처리일경우 처리 */
            END  /* end-if 해지.미수이자상계 처리 */
        END            
        ELSE IF (@new_accno is null) and (@new_svg_trs_cd = '8') and (@new_acct_cd = '11181') BEGIN
            /* 미수이자 계상거래일경우는 미수이자 발생분 거래등록될때 거래등록함*/
            /* 미수이자관리테이블의 전표번호 설정 */
            update GCMSVMMT
               set OTHER3  = @new_fis_dte + @new_slp_cd + @new_bil_no
             where FIS_DTE = @new_fis_dte

            /* Sql Error Check */
            IF @@ERROR <> 0 BEGIN
                SELECT @retmsg = 'GCSLIPFT_PROC : 미수이자관리테이블의 전표번호 설정... GCMSVMBT Update Error...'
                RETURN @@ERROR
            END


            /* 미수이자 관리테이블에 해당전표로 발생된 거래들을 읽어서 예금거래정보에 등록해줌 */
            declare sel_cur1 cursor for

            select FUNDS_KND_CD, 
                   SVG_CD, 
                   BNK_CD, 
                   SEQNO, 
                   FIS_DTE, 
                   SDTE, 
                   EDTE, 
                   MISU_IJA
              from GCMSVMMT
             where FIS_DTE = @new_fis_dte
               and OTHER3  = (@new_fis_dte + @new_slp_cd + @new_bil_no)
                         
            open sel_cur1
    
            /* 계정 조회 */
            fetch sel_cur1 into 
                    @cFunds_Knd_cd ,
                    @cSvg_cd       ,
                    @cBnk_cd       ,
                    @cSeqno        ,
                    @cFis_dte      ,
                    @cSdte         ,
                    @cEdte         ,
                    @cMisu_ija      
                         
            /* 계정건수만큼 처리 */
            WHILE @@sqlstatus = 0 BEGIN
                /* 자금종류+계좌번호+관리번호 를 하면 예금기본정보에 대해 유일한 값을 가짐..    */
                /* 즉 자금종류+계좌번호+계좌관리번호 =  자금종류+예금종목+예치기관+게좌관리번호 */
                insert into GCMSVTMT
                         (  FUNDS_KND_CD  ,
                            SVG_CD        ,
                            BNK_CD        ,
                            SEQNO         ,
                            FIS_DTE       ,
                            FIS_SEQNO     ,
                            REG_USR       ,
                            REGDTE        ,
                            OCC_ACCT_CD   ,
                            D_MONY        ,
                            C_MONY        ,
                            SDTE          ,
                            EDTE          ,
                            COMMENTS      ,
                            SVG_TRS_CD    ,
                            SLPNO         ,
                            ROWNO         
                         )
                     select @cFunds_Knd_cd  ,
                            @cSvg_cd        ,
                            @cBnk_cd        ,
                            @cSeqno         ,
                            @cFis_dte       ,
                            SUBSTRING(REPLICATE('0',10-LEN(CONVERT(VARCHAR(10), CONVERT(NUMERIC(10), ISNULL(MAX(FIS_SEQNO),'0')))))+CONVERT(VARCHAR(10), CONVERT(NUMERIC(10), ISNULL(MAX(FIS_SEQNO),'0'))+1),2,10),
                            @new_reg_usr    ,
                            @new_regdte     ,
                            @new_acct_cd    ,
                            @cMisu_ija      ,
                            0               ,
                            @cSdte          ,
                            @cEdte          ,
                            SUBSTRING(@new_fis_dte,5,2) + '월말 미수이자계상' ,
                            @new_svg_trs_cd ,
                            @new_fis_dte + @new_slp_cd + @new_bil_no,
                            @new_rowno
                       from GCMSVTMT
                      where FUNDS_KND_CD = @cFunds_Knd_cd
                        and SVG_CD       = @cSvg_cd
                        and BNK_CD       = @cBnk_cd
                        and SEQNO        = @cSeqno
                        and FIS_DTE      = @cFis_dte

                /* Sql Error Check */
                IF @@ERROR <> 0 BEGIN
                    SELECT @retmsg = 'GCSLIPFT_PROC : 예금거래정보 등록... GCMSVTMT Insert Error...'
                    RETURN @@ERROR
                END

                /* 계정 조회 */
                fetch sel_cur1 into 
                        @cFunds_Knd_cd ,
                        @cSvg_cd       ,
                        @cBnk_cd       ,
                        @cSeqno        ,
                        @cFis_dte      ,
                        @cSdte         ,
                        @cEdte         ,
                        @cMisu_ija      
            END /* while */

            /* Cursor Close */
            close sel_cur1
            
            /* Cusor Deallocate */
            deallocate cursor sel_cur1
        END /* 예금거래구분이 '8'일경우 */
    END /* 입력, 수정인 경우 */
    
    RETURN 0
GO
