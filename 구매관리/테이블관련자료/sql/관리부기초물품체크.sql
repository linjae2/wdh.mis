

funcation  crtGEMTINIT(aINIT_YM  : String;
                      ,aMGT_DEPT  : String) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : String;   
   llRc : Integer;
begin
   Result := 0;
   lsStep := '';
   if aINIT_YM = '' then aINIT_YM := FormatDateTime('YYYY-MM',Date);
   
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
          Close;
          SQL.Clear;
          lsStep := '관리부 기초물품 생성';
          SQL.Text := SQL.Text
                    +#13#10+ ' insert into GEMTINIT ( INIT_YM                                                     '
                    +#13#10+ '                       ,MGT_DEPT                                                    '
                    +#13#10+ '                       ,ASSET_CLS                                                   '
                    +#13#10+ '                       ,MTR_CD                                                      '
                    +#13#10+ '                       ,MTR_SUBCD                                                   '
                    +#13#10+ '                      )                                                             '
                    +#13#10+ '                select '''+aINIT_YM +'''  INIT_YM                                   '
                    +#13#10+ '                      , MGT_DEPT                                                    '
                    +#13#10+ '                      , ASSET_CLS                                                   '
                    +#13#10+ '                      , MTR_CD                                                      '
                    +#13#10+ '                      , MTR_SUBCD                                                   '
                    +#13#10+ '                  from gEMTCDIT KK                                                  '
                    +#13#10+ '                 where aSSET_CLS = ''1''                                            '
                    +#13#10+ '                   and mGT_DEPT  = '''+aMGT_DEPT+'''                                '
                    +#13#10+ '                   and rtrim(DEL_DTE) is null                                       '
                    +#13#10+ '               and not exists   (select 1                                           '
                    +#13#10+ '                                  from GEMTINIT                                     '
                    +#13#10+ '                                 where INIT_YM  = '''+aINIT_YM +'''                 '
                    +#13#10+ '                                   and MGT_DEPT = KK.MGT_DEPT                       '
                    +#13#10+ '                                   and ASSET_CLS= KK.ASSET_CLS                      '
                    +#13#10+ '                                   and MTR_CD   = KK.MTR_CD                         '
                    +#13#10+ '                                   and MTR_SUBCD= KK.MTR_SUBCD)                     '
                    +#13#10+ '                 union                                                              '
                    +#13#10+ '                select '''+aINIT_YM +'''  INIT_YM                                   '
                    +#13#10+ '                     , '''+aMGT_DEPT+'''  MGT_DEPT                                  '
                    +#13#10+ '                     , ASSET_CLS                                                    '
                    +#13#10+ '                     , MTR_CD                                                       '
                    +#13#10+ '                     , MTR_SUBCD                                                    '
                    +#13#10+ '                  from GEMAVPRT                                                     '
                    +#13#10+ '                 where ASSET_CLS = ''1''                                            '
                    +#13#10+ '                   and OCC_DTE < '''+aMGT_DEPT+'''||''-01''                         '
                    +#13#10+ '                   and not exists (select 1                                         '
                    +#13#10+ '                                     from GEMTINIT                                  '
                    +#13#10+ '                                    where INIT_YM  = '''+aINIT_YM +'''              '
                    +#13#10+ '                                      and MGT_DEPT = '''+aMGT_DEPT+'''              '
                    +#13#10+ '                                      and ASSET_CLS= GEMAVPRT.ASSET_CLS             '
                    +#13#10+ '                                      and MTR_CD   = GEMAVPRT.MTR_CD                '
                    +#13#10+ '                                      and MTR_SUBCD= GEMAVPRT.MTR_SUBCD)            '
                    +#13#10+ '               group by ASSET_CLS, MTR_CD, MTR_SUBCD                                '
                    +#13#10+ '                 having OCC_DTE = MAX(OCC_DTE)                                      '
                    +#13#10+ '                    and T_STCK <> 0 and T_STCK_MONY <> 0                            '
                    +#13#10+ '                    and exists( select 1 FROM GEMTCDIT                              '
                    +#13#10+ '                                 where ASSET_CLS   = GEMAVPRT.ASSET_CLS             '
                    +#13#10+ '                                   and MTR_CD      = GEMAVPRT.MTR_CD                '
                    +#13#10+ '                                   and MTR_SUBCD   = GEMAVPRT.MTR_SUBCD             '
                    +#13#10+ '                                   and MGT_DEPT    = '''+aMGT_DEPT+''')             ' ;
           
          ExecSQL;
      end; 
   except  
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;

end;                      
                      


