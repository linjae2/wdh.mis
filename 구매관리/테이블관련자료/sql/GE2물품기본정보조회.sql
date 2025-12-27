procedure getUSE_MTR_INFO (var aDATASET : TADOQUERY ;
                       aUSE_DEPT_CD : String;
                       aASSET_CLS   : String;
                       aMTR_CD      : String;
                       aMTR_SUBCD   : String;
                       aMGT_DEPT    : String;
                       aDTE         : String;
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
                + #13#10 + '          ,isnull(A.CONV_QTY    , 1)                                              CONV_QTY        '
                + #13#10 + '          ,isnull(A.LST_PRC     , 0)                                              LST_PRC         '
                + #13#10 + '          ,isnull(A.PREORDER_YN , ''N'')                                          PREORDER_YN     '
                + #13#10 + '          ,isnull(B.MON_AVR_USE , 0)                                              MON_AVR_USE     '
                + #13#10 + '          ,isnull(B.PROT_STCK   , 0)                                              PROT_STCK       '
                + #13#10 + '          ,isnull(B.SOME_STCK   , 0)                                              SOME_STCK       '                                                                                                                              
                + #13#10 + '          ,isnull(                                                                                '
                + #13#10 + '            (select B_M_STCK_QTY                                                                  '
                + #13#10 + '              from GEUSDLDT  B                                                                    '
                + #13#10 + '             where B.ASSET_CLS = A.ASSET_CLS                                                      '
                + #13#10 + '               and B.MTR_CD    = A.MTR_CD                                                         '
                + #13#10 + '               and B.MTR_SUBCD = A.MTR_SUBCD                                                      '
                + #13#10 + '               and B.USE_DEPT_CD = A.USE_DEPT_CD                                                  '                     
                + #13#10 + '               and B.DTE       = (select max(DTE)                                                 '
                + #13#10 + '                                    from GEMTSTDT C                                               '
                + #13#10 + '                                   where C.ASSET_CLS = B.ASSET_CLS                                '
                + #13#10 + '                                     and C.MTR_CD    = B.MTR_CD                                   '
                + #13#10 + '                                     and C.MTR_SUBCD = B.MTR_SUBCD                                '
                + #13#10 + '                                     and C.USE_DEPT_CD = B.USE_DEPT_CD                            '                                     
                + #13#10 + '                                     and C.DTE       <= :DTE ) ),0)               B_M_STCK_QTY    '

                + #13#10 + '     from GEMTCDIT A   , GEUSDSTT B                                                               '
                + #13#10 + '    where B.ASSET_CLS = :ASSET_CLS                                                                '
                + #13#10 + '      and B.MTR_CD    = :MTR_CD                                                                   '
                + #13#10 + '      and B.MTR_SUBCD = :MTR_SUBCD                                                                '
                + #13#10 + '      and B.USE_DEPT_CD = :USE_DEPT_CD                                                            '
                + #13#10 + '      and B.MGT_DEPT  like isnull(rtrim( :MGT_DEPT), ''%'')                                       '  //관리부서              
                + #13#10 + '      and A.ASSET_CLS = B.ASSET_CLS                                                               '
                + #13#10 + '      and A.MTR_CD    = B.MTR_CD                                                                  '
                + #13#10 + '      and A.MTR_SUBCD = B.MTR_SUBCD                                                               '

      Parameters.ParamByName('ASSET_CLS').Value    := aASSET_CLS     ;
      Parameters.ParamByName('MTR_CD').Value       := aMTR_CD        ;
      Parameters.ParamByName('MTR_SUBCD').Value    := aMTR_SUBCD     ;
      Parameters.ParamByName('MGT_DEPT').Value     := aMGT_DEPT      ;      
      Parameters.ParamByName('DTE').Value          := aDTE           ;

      
      
      
                              
      Open;
   end;
end;