(****************************************************************************
  불출시 사용부서 입고자동 생성 작업
  ***************************************************************************)                                 
function crt_GEUSDICT(ADOQuery9 : TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD  : String) :Integer;
var                                                                                                            
   lsStep : String;                                                                                            
   lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR, lsPUTIN_SEQ : String;
   lsSUB_DOC_NO : String;
begin
   Result := 0;
   lsStep := '';

   lsPUTIN_CLS  := 'A';
   if TOUT_CLS = 'C' then lsPUTIN_CLS := 'C';
   lsPUTIN_DEPT := RECE_DEPT_CD;
   lsPUTIN_YR   := YR;
   lsPUTIN_SEQ  := '0';
   
   
   lsSUB_DOC_NO := TOUT_CLS+ concatDept(DEPT_CD) + YR + SEQ; 
   try                                                                                                                                                                                                                        
      with ADOQuery9 do                                                                                        
      begin        
         Close;                                                                                            
         SQL.Clear;
         (*현 불출번호로 사용부서 입고정보 있는지 조회*)         
         lsStep := '불출번호로 사용부서 입고정보 있는지 조회';
         SQL.Text := SQL.Text
                   + 'select PUTIN_CLS                             '
                   + '      ,DEPT_CD                               '
                   + '      ,YR                                    '
                   + '      ,SEQ                                   '
                   + '  from GEUSDICT                              '
                   + ' where PUTIN_DTE  = ''' + TOUT_DTE      + ''''
                   + '   and DEPT_CD    = ''' + lsPUTIN_DEPT  + ''''
                   + '   and SUB_DOC_NO = ''' + lsSUB_DOC_NO  + ''''  ;
         Open;
         if RecordCount > 0 then
         begin
            lsPUTIN_CLS  := FieldByName('PUTIN_CLS').AsString;
            lsPUTIN_DEPT := FieldByName('DEPT_CD').AsString;
            lsPUTIN_YR   := FieldByName('YR').AsString;
            lsPUTIN_SEQ  := IntTostr(FieldByName('SEQ').AsInteger);
            
            Close;
            SQL.Clear;                 
            lsStep := '불출번호로 사용부서 입고 명세 삭제';  
            SQL.Text := SQL.Text
                      + ' delete                                       '
                      + '   from GEUSDIDT                              '
                      + '  where PUTIN_CLS = ''' + lsPUTIN_CLS   +  ''''
                      + '    and DEPT_CD   = ''' + lsPUTIN_DEPT  +  ''''
                      + '    and YR        = ''' + lsPUTIN_YR    +  ''''
                      + '    and SEQ       = '   + lsPUTIN_SEQ         ;
                      
            
            ExecSQL;
            
            Close;
            SQL.Clear;
            lsStep := '불출번호로 사용부서 입고 공통 삭제';  
            SQL.Text := SQL.Text
                      + ' delete                                       '
                      + '   from GEUSDICT                              '
                      + '  where PUTIN_CLS = ''' + lsPUTIN_CLS   +  ''''
                      + '    and DEPT_CD   = ''' + lsPUTIN_DEPT  +  ''''
                      + '    and YR        = ''' + lsPUTIN_YR    +  ''''
                      + '    and SEQ       = '                         ;                      
            
            ExecSQL;
         end;          

         //수신부서 <> 불출부서일경우 
         if lsPUTIN_DEPT <> DEPT_CD then
         begin

            Close;
            SQL.Clear;
            (*불출물품중 사용부서 재고물품이 있는지 조회*)
            SQL.Text := SQL.Text
                      + ' select 1                                                       '
                      + '   from GEUSDODT A                                              '
                      + '  where A.TOUT_CLS = ''' + TOUT_CLS +                        ''''
                      + '    and A.DEPT_CD  = ''' + DEPT_CD  +                        ''''
                      + '    and A.YR       = ''' + YR       +                        ''''
                      + '    and A.SEQ      = '   + SEQ      +                        ''''
                      + '    and exists   (select 1                                      '
                      + '                    from GEUSDSTT B                             '
                      + '                   where B.USE_DEPT_CD = ''' + lsPUTIN_DEPT +''''
                      + '                     and B.ASSET_CLS   = A.ASSET_CLS            '
                      + '                     and B.MTR_CD      = A.MTR_CD               '
                      + '                     and B.MTR_SUBCD   = A.MTR_SUBCD           )';
                   
            if RecordCount > 0 then
            begin
                 if StrToIntDef(lsPUTIN_SEQ,0) = 0 then
                 begin
                    lsPUTIN_SEQ :=  get_nextSEQ( lsPUTIN_CLS, RECE_DEPT_CD, YR) ;
                 end;
              
                 Close;
                 SQL.clear;
                 lsStep := '불출번호로 사용부서 입고 공통 생성';     
                 SQL.Text := SQL.Text 
                           + ' Insert into GEUSDICT(PUTIN_CLS                        '
                           + '                     ,DEPT_CD                          '
                           + '                     ,YR                               '
                           + '                     ,SEQ                              '
                           + '                     ,SEND_DEPT_CD                     '
                           + '                     ,SUB_DOC_NO                       '
                           + '                     ,PUTIN_DTE                        '
                           + '                     ,MTR_CNT                          '
                           + '                     ,ID                               '
                           + '                     ,USER_DATE)                       '
                           + '           select   rtrim(''' + lsPUTIN_CLS  +  ''')   '
                           + '                  , rtrim(''' + lsPUTIN_DEPT +  ''')   '
                           + '                  , rtrim(''' + lsPUTIN_YR   +  ''')   '
                           + '                  , rtrim(''' + lsPUTIN_SEQ            
                           + '                  , rtrim(''' + DEPT_CD      +  ''')   '
                           + '                  , rtrim(''' + lsSUB_DOC_NO +  ''')   '
                           + '                  , TOUT_DTE                           '
                           + '                  , MTR_CNT                            '
                           + '                  , ID                                 '
                           + '                  , USER_DATE                          '
                           + '              from GEUSDOCT                            '
                           + '             where TOUT_CLS = ''' + TOUT_CLS +  '''    '                            
                           + '               and DEPT_CD  = ''' + DEPT_CD  +  '''    '                            
                           + '               and YR       = ''' + YR       +  '''    '                            
                           + '               and SEQ      = '   + SEQ                 ;

                 ExecSQL;
         
                 Close;
                 SQL.clear;
                 lsStep := '불출번호로 사용부서 입고 명세 생성';     
                 SQL.Text := SQL.Text
                           + ' Insert Into GEUSDIDT(PUTIN_CLS                                          '
                           + '                     ,DEPT_CD                                            '
                           + '                     ,YR                                                 '
                           + '                     ,SEQ                                                '
                           + '                     ,LINE_NO                                            '
                           + '                     ,ASSET_CLS                                          '
                           + '                     ,MTR_CD                                             '
                           + '                     ,MTR_SUBCD                                          '
                           + '                     ,QTY                                                '
                           + '                     ,DMD_QTY)                                           '
                           + '           select   rtrim(''' + lsPUTIN_CLS  +  ''')                     '
                           + '                  , rtrim(''' + lsPUTIN_DEPT +  ''')                     '
                           + '                  , rtrim(''' + lsPUTIN_YR   +  ''')                     '
                           + '                  , rtrim(''' + lsPUTIN_SEQ                             
                           + '                  , A.LINE_NO                                            '
                           + '                  , A.ASSET_CLS                                          '
                           + '                  , A.MTR_CD                                             '
                           + '                  , A.MTR_SUBCD                                          '
                           + '                  , A.QTY                                                '
                           + '                  , A.DMD_QTY                                            '
                           + '             from GEUSDODT  A                                            '  
                           + '           where A.TOUT_CLS = ''' + TOUT_CLS +                        ''''           
                           + '             and A.DEPT_CD  = ''' + DEPT_CD  +                        ''''           
                           + '             and A.YR       = ''' + YR       +                        ''''           
                           + '             and A.SEQ      = '   + SEQ      +                        ''''           
                           + '             and exists   (select 1                                      '           
                           + '                             from GEUSDSTT B                             '           
                           + '                            where B.USE_DEPT_CD = ''' + lsPUTIN_DEPT +''''           
                           + '                              and B.ASSET_CLS   = A.ASSET_CLS            '           
                           + '                              and B.MTR_CD      = A.MTR_CD               '           
                           + '                              and B.MTR_SUBCD   = A.MTR_SUBCD           )';          
                  ExecSQL;
            end;
         end;
      end;
   except
      on E: Exception do                                                                                       
      begin                                                                                                    
         result := 0;                                                                                          
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10 ;
         ShowMessage(lsStep + E.Message);
         Exit;                                                                                                 
      end;                                                                                                     
   end;                                                                                                        
   Result := 1;                                                                                                
end;