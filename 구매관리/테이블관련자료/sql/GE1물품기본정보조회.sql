procedure getMTR_INFO (var aDATASET : TADOQUERY ;
                       aASSET_CLS   : String;
                       aMTR_CD      : String;
                       aMTR_SUBCD   : String;
                       aMGT_DEPT    : String='';
                       aDTE         : String='';
                       aVENDOR      : String='';
                       aPRC_CONT_YN : String='';
                       aBUY_REQ_YN  : String=''
                       );
begin

   with aDATASET do
   begin
   
      SQL.Clear;
      SQL.Text := SQL.Text
                + #13#10 + '    select                                                                                        '
                + #13#10 + '           A.ASSET_CLS                                                            ASSET_CLS       '
                + #13#10 + '          ,A.MTR_CD                                                               MTR_CD          '
                + #13#10 + '          ,A.MTR_SUBCD                                                            MTR_SUBCD       '
                + #13#10 + '          ,A.MGT_DEPT                                                             MGT_DEPT        '
                + #13#10 + '          ,A.ACCT_CD                                                              ACCT_CD         '
                + #13#10 + '          ,A.EDI_NO                                                               EDI_NO          '
                + #13#10 + '          ,A.FEECD                                                                FEECD           '
                + #13#10 + '          ,A.VENDOR_CD                                                            VENDOR_CD       '
                + #13#10 + '          ,A.MAKER_CD                                                             MAKER_CD        '
                + #13#10 + '          ,A.MTR_NM_KOR                                                           MTR_NM_KOR      '
                + #13#10 + '          ,A.SZ                                                                   SZ              '
                + #13#10 + '          ,A.UNT                                                                  UNT             '
                + #13#10 + '          ,A.CASE_UNT                                                             CASE_UNT        '
                + #13#10 + '          ,A.AFTER_MTR_YN                                                         AFTER_MTR_YN    '
                + #13#10 + '          ,isnull(A.CONV_QTY    , 1)                                              CONV_QTY        '
                + #13#10 + '          ,isnull(A.LST_PRC     , 0)                                              LST_PRC         '
                + #13#10 + '          ,isnull(A.PREORDER_YN , ''N'')                                          PREORDER_YN     '
                + #13#10 + '          ,isnull(B.MON_AVR_USE , 0)                                              MON_AVR_USE     '
                + #13#10 + '          ,isnull(B.PROT_STCK   , 0)                                              PROT_STCK       '
                + #13#10 + '          ,isnull(B.SOME_STCK   , 0)                                              SOME_STCK       '
                + #13#10 + '          ,isnull(B.USE_UNT     ,A.UNT)                                           CONV_UNT        '
                + #13#10 + '          ,isnull(                                                                                '
                + #13#10 + '            (select B_M_STCK_QTY                                                                  '
                + #13#10 + '              from GEMTSTDT  B                                                                    '
                + #13#10 + '             where B.ASSET_CLS = A.ASSET_CLS                                                      '
                + #13#10 + '               and B.MTR_CD    = A.MTR_CD                                                         '
                + #13#10 + '               and B.MTR_SUBCD = A.MTR_SUBCD                                                      '
                + #13#10 + '               and B.DTE       = (select max(DTE)                                                 '
                + #13#10 + '                                    from GEMTSTDT C                                               '
                + #13#10 + '                                   where C.ASSET_CLS = B.ASSET_CLS                                '
                + #13#10 + '                                     and C.MTR_CD    = B.MTR_CD                                   '
                + #13#10 + '                                     and C.MTR_SUBCD = B.MTR_SUBCD                                '
                + #13#10 + '                                     and C.DTE       <= :DTE ) ),0)               B_M_STCK_QTY    '
                + #13#10 + '          ,isnull(                                                                                '
                + #13#10 + '            (select AVE_PRC                                                                       '
                + #13#10 + '              from GEMAVPRT  B                                                                    '
                + #13#10 + '             where B.ASSET_CLS = A.ASSET_CLS                                                      '
                + #13#10 + '               and B.MTR_CD    = A.MTR_CD                                                         '
                + #13#10 + '               and B.MTR_SUBCD = A.MTR_SUBCD                                                      '
                + #13#10 + '               and B.OCC_DTE       = (select max(OCC_DTE)                                         '
                + #13#10 + '                                    from GEMAVPRT C                                               '
                + #13#10 + '                                   where C.ASSET_CLS = B.ASSET_CLS                                '
                + #13#10 + '                                     and C.MTR_CD    = B.MTR_CD                                   '
                + #13#10 + '                                     and C.MTR_SUBCD = B.MTR_SUBCD                                '
                + #13#10 + '                                     and C.OCC_DTE       <= :OCC_DTE ) ),0)       AVE_PRC         '
                + #13#10 + '     from GEMTCDIT A   , GEMDPSRT B                                                               '
                + #13#10 + '    where A.ASSET_CLS = :ASSET_CLS                                                                '
                + #13#10 + '      and A.MTR_CD    = :MTR_CD                                                                   '
                + #13#10 + '      and A.MTR_SUBCD = :MTR_SUBCD                                                                '
                + #13#10 + '      and A.MGT_DEPT  like isnull(rtrim( :MGT_DEPT), ''%'')                                       '  //관리부서              
                + #13#10 + '      and A.VENDOR_CD like isnull(rtrim( :VENDOR  ), ''%'')                                       '  //거래처
                + #13#10 + '      and A.PRC_CONT_YN like isnull(rtrim(:PRC_CONT_YN , ''%'')                                   '  //구매요구여부
                + #13#10 + '      and A.BUY_REQ_YN  like isnull(rtrim(:BUY_REQ_YN  , ''%'')                                   '  //단가계약여부
                + #13#10 + '      and B.ASSET_CLS = A.ASSET_CLS                                                               '
                + #13#10 + '      and B.MTR_CD    = A.MTR_CD                                                                  '
                + #13#10 + '      and B.MTR_SUBCD = A.MTR_SUBCD                                                               '

      Parameters.ParamByName('ASSET_CLS').Value    := aASSET_CLS     ;
      Parameters.ParamByName('MTR_CD').Value       := aMTR_CD        ;
      Parameters.ParamByName('MTR_SUBCD').Value    := aMTR_SUBCD     ;
      Parameters.ParamByName('MGT_DEPT').Value     := aMGT_DEPT      ;
      Parameters.ParamByName('VENDOR').Value       := aVENDOR        ;
      Parameters.ParamByName('DTE').Value          := aDTE           ;
      Parameters.ParamByName('OCC_DTE').Value      := aDTE           ;
      Parameters.ParamByName('PRC_CONT_YN').Value  := aPRC_CONT_YN   ; 
      Parameters.ParamByName('BUY_REQ_YN').Value   := aBUY_REQ_YN    ; 
      
      
      
                              
      Open;
   end;
end;