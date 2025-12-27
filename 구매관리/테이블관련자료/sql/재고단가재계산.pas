function   SETMANAGE_STOCK_TEST     ( aMGT_DEPT   :  String;
                                     aFROM_DTE   :  String;
                                     aTO_DTE     :  String;
                                     aFROM_ACCT  :  String;
                                     aTO_ACCT    :  String;
                                     aFROM_MTR   :  String;
                                     aTO_MTR     :  String ) : Integer;
                                   
var
   ExeQuery : TADOQuery;     
   InOutQuery : TADOQuery;   
   SelQuery : TADOQuery;   
   
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
 

   lsCurrASSET_CLS                 :     String ;    
   lsCurrMTR_CD                    :     String ;    
   lsCurrMTR_SUBCD                 :     String ;    
   lsCurrDTE                       :     String ;    
   lfCurrPUTIN_SUM_QTY             :     Double ;
   lfCurrBACK_POUT_SUM_QTY         :     Double ;
   lfCurrTOUT_SUM_QTY              :     Double ;
   lfCurrBACK_PUTIN_SUM_QTY        :     Double ;
   lfCurrADJ_SUM_QTY               :     Double ;
   lfCurrPUTIN_SUM_MONY            :     Double ;
   lfCurrBACK_POUT_SUM_MONY        :     Double ;
   lfPrevB_M_STCK_QTY              :     Double ;
   lfPrevB_M_STCK_MONY             :     Double ;
   lfPrevAVE_PRC                   :     Double ;
   lfCurrB_M_STCK_QTY              :     Double ;
   lfCurrB_M_STCK_MONY             :     Double ;
   lfCurrAVE_PRC                   :     Double ;
   lfCurrTOUT_SUM_MONY             :     Double ;
   lfCurrBACK_PUTIN_SUM_MONY       :     Double ;
   lfCurrADJ_SUM_MONY              :     Double ;

Begin

   Result := 0; 

   lsCurrASSET_CLS                      := ''''  ;
   lsCurrMTR_CD                         := ''''  ;
   lsCurrMTR_SUBCD                      := ''''  ;
   lsCurrDTE                            := ''''  ;
   lfCurrPUTIN_SUM_QTY                  := 0.0 ;
   lfCurrBACK_POUT_SUM_QTY              := 0.0 ;
   lfCurrTOUT_SUM_QTY                   := 0.0 ;
   lfCurrBACK_PUTIN_SUM_QTY             := 0.0 ;
   lfCurrADJ_SUM_QTY                    := 0.0 ;
   lfCurrPUTIN_SUM_MONY                 := 0.0 ;
   lfCurrBACK_POUT_SUM_MONY             := 0.0 ;
   lfPrevB_M_STCK_QTY                   := 0.0 ;
   lfPrevB_M_STCK_MONY                  := 0.0 ;
   lfPrevAVE_PRC                        := 0.0 ;
   lfCurrB_M_STCK_QTY                   := 0.0 ;
   lfCurrB_M_STCK_MONY                  := 0.0 ;
   lfCurrAVE_PRC                        := 0.0 ;
   lfCurrTOUT_SUM_MONY                  := 0.0 ;
   lfCurrBACK_PUTIN_SUM_MONY            := 0.0 ;
   lfCurrADJ_SUM_MONY                   := 0.0 ;


   llRc := 0;
   lsStep := '''';
   Result := llRc;
   try
      ExeQuery := TADOQuery.Create(Application);
      ExeQuery.Connection := DM0.ADOConnection1;
      InOutQuery := TADOQuery.Create(Application);
      InOutQuery.Connection := DM0.ADOConnection1;
      SelQuery := TADOQuery.Create(Application); 
      SelQuery.Connection := DM0.ADOConnection1; 
      
      llRc := begin_work(ExeQuery);
      with ExeQuery do
      begin


         InOutQuery.Close;
         InOutQuery.SQL.Clear;          
         lsStep := '기간별 입출고내역조회';
         InOutQuery.SQL.Text := InOutQuery.SQL.Text
                   + ' select ASSET_CLS                           ASSET_CLS                                                      '
                   + '       ,MTR_CD                              MTR_CD                                                         '
                   + '       ,MTR_SUBCD                           MTR_SUBCD                                                      '
                   + '       ,DTE                                 DTE                                                            '
                   + '       ,sum(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY                                                  '
                   + '       ,sum(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY                                              '
                   + '       ,sum(TOUT_SUM_QTY         )          TOUT_SUM_QTY                                                   '
                   + '       ,sum(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY                                             '
                   + '       ,sum(ADJ_SUM_QTY          )          ADJ_SUM_QTY                                                    '
                   + '       ,sum(PUTIN_SUM_MONY       )          PUTIN_SUM_MONY                                                 '
                   + '       ,sum(BACK_POUT_SUM_MONY   )          BACK_POUT_SUM_MONY                                             '
                   + '   from (                                                                                                  '
                   (*일출고내역조회*)                                                                                            '
                   + '   SELECT   A.PUTIN_DTE                                                           DTE                      '
                   + '           ,B.ASSET_CLS                                                           ASSET_CLS                '
                   + '           ,B.MTR_CD                                                              MTR_CD                   '
                   + '           ,B.MTR_SUBCD                                                           MTR_SUBCD                '
                   + '           ,(case when A.PUTIN_CLS = ''A'' then B.QTY else 0 end)                 PUTIN_SUM_QTY            '
                   + '           ,(case when A.PUTIN_CLS = ''C'' then B.QTY else 0 end)                 BACK_POUT_SUM_QTY        '
                   + '           , 0                                                                    TOUT_SUM_QTY             '
                   + '           , 0                                                                    BACK_PUTIN_SUM_QTY       '
                   + '           , 0                                                                    ADJ_SUM_QTY              '
                   + '           ,(case when A.PUTIN_CLS = ''A'' then B.PUTIN_MONY else 0 end)          PUTIN_SUM_MONY           '
                   + '           ,(case when A.PUTIN_CLS = ''C'' then B.PUTIN_MONY else 0 end)          BACK_POUT_SUM_MONY       '
                   + '       FROM GEMDPICT A                                                                                     '
                   + '           ,GEMDPIDT B                                                                                     '
                   + '           ,GEMTCDIT C                                                                                     '
                   + '                                                                                                           '
                   + '      WHERE A.PUTIN_CLS            = B.PUTIN_CLS                                                           '
                   + '        AND A.DEPT_CD              = B.DEPT_CD                                                             '
                   + '        AND A.YR                   = B.YR                                                                  '
                   + '        AND A.SEQ                  = B.SEQ                                                                 '
                   + '                                                                                                           '
                   + '        AND C.ASSET_CLS            = B.ASSET_CLS                                                           '
                   + '        AND C.MTR_CD               = B.MTR_CD                                                              '
                   + '        AND C.MTR_SUBCD            = B.MTR_SUBCD                                                           '
                   + '                                                                                                           '
                   + '        AND C.ACCT_CD    BETWEEN isnull(rtrim('''+ aFROM_ACCT+''' ), C.ACCT_CD  )                          '
                   + '                             AND isnull(rtrim('''+ aTO_ACCT  +''' ), C.ACCT_CD  )                          '
                   + '                                                                                                           '
                   + '        AND A.DEPT_CD              = '''+ aMGT_DEPT + '''                                                  '
                   + '        AND B.QTY                 <> 0                                                                     '
                   + '        AND B.MTR_CD     BETWEEN isnull(rtrim('''+ aFROM_MTR +'''  ), B.MTR_CD    )                        '
                   + '                             AND isnull(rtrim('''+ aTO_MTR   +'''  ), B.MTR_CD    )                        '
                   + '        AND A.PUTIN_DTE  BETWEEN isnull(rtrim('''+ aFROM_DTE +'''  ), A.PUTIN_DTE )                        '
                   + '                             AND isnull(rtrim('''+ aTO_DTE   +'''  ), A.PUTIN_DTE )                        '
                   + '  union all                                                                                                '
                   + '   SELECT    A.TOUT_DTE                                                           DTE                      '
                   + '           ,B.ASSET_CLS                                                           ASSET_CLS                '
                   + '           ,B.MTR_CD                                                              MTR_CD                   '
                   + '           ,B.MTR_SUBCD                                                           MTR_SUBCD                '
                   + '           ,0                                                                     PUTIN_SUM_QTY            '
                   + '           ,0                                                                     BACK_POUT_SUM_QTY        '
                   + '           ,(case when A.TOUT_CLS not in (''C'',''D'',''T'') then B.QTY else 0 end)   TOUT_SUM_QTY         '
                   + '           ,(case when A.TOUT_CLS = ''C'' then B.QTY else 0 end)                      BACK_PUTIN_SUM_QTY   '
                   + '           ,(case when A.TOUT_CLS in (''D'',''T'') then B.QTY else 0 end)             ADJ_SUM_QTY          '
                   + '           , 0                                                                    PUTIN_SUM_MONY           '
                   + '           , 0                                                                    BACK_POUT_SUM_MONY       '
                   + '       FROM GEMDPOCT A                                                                                     '
                   + '          , GEMDPODT B                                                                                     '
                   + '          , GEMTCDIT C                                                                                     '
                   + '      WHERE A.TOUT_CLS             = B.TOUT_CLS                                                            '
                   + '        AND A.DEPT_CD              = B.DEPT_CD                                                             '
                   + '        AND A.YR                   = B.YR                                                                  '
                   + '        AND A.SEQ                  = B.SEQ                                                                 '
                   + '                                                                                                           '
                   + '        AND C.ASSET_CLS            = B.ASSET_CLS                                                           '
                   + '        AND C.MTR_CD               = B.MTR_CD                                                              '
                   + '        AND C.MTR_SUBCD            = B.MTR_SUBCD                                                           '
                   + '        AND C.ACCT_CD    BETWEEN isnull(rtrim('''+ aFROM_ACCT + '''), C.ACCT_CD  )                         '
                   + '                             AND isnull(rtrim('''+ aTO_ACCT   + '''), C.ACCT_CD  )                         '
                   + '                                                                                                           '
                   + '        AND A.DEPT_CD              = '''+ aMGT_DEPT + '''                                                  '
                   + '        AND B.QTY                 <> 0                                                                     '
                   + '        AND B.MTR_CD    BETWEEN isnull(rtrim('''+ aFROM_MTR + '''  ), B.MTR_CD    )                        '
                   + '                            AND isnull(rtrim('''+ aTO_MTR   + '''  ), B.MTR_CD    )                        '
                   + '        AND A.TOUT_DTE  BETWEEN isnull(rtrim('''+ aFROM_DTE + '''  ), A.TOUT_DTE  )                        '
                   + '                            AND isnull(rtrim('''+ aTO_DTE   + '''  ), A.TOUT_DTE  )                        '
                   + ' )  KK                                                                                                     '
                   + ' group by  ASSET_CLS                                                                                       '
                   + '         , MTR_CD                                                                                          '
                   + '         , MTR_SUBCD                                                                                       '
                   + '         , DTE                                                                                             ';
                   
      InOutQuery.Open;
      
      if InOutQuery.RecordCount = 0 then
      begin
         llRc := rollback_work(ExeQuery);
         llRc := 1;
         Result := 0;
         Exit;         
      end;    
      

      (*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*)
      SQL.Clear;
      lsSTep := '재고자산 일통계 정보 삭제';
      SQL.Text := SQL.Text 
                + '   delete                                                                                       '                                                                                   
                + '     from GEMTSTDT                                                                              '
                + '    where DTE   between  '''+ aFROM_DTE  + '''                                                  '
                + '                    and  '''+ aTO_DTE    + '''                                                  '
                + '      and DTE Not like ''%00''                                                                  '
                + '      and DTE > ''2004-09-00''                                                                  '
                + '      and ASSET_CLS = ''1''                                                                     '
                + '      and exists ( select 1                                                                     '
                + '                     from GEMTINIT  A                                                           '
                + '                    where A.MGT_DEPT  = '''+ aMGT_DEPT + '''                                    '
                + '                      and A.INIT_YM  between substring('''+ aFROM_DTE + ''',1,7)                '
                + '                                         and substring('''+ aTO_DTE   + ''',1,7)                '
                + '                      and A.MTR_CD   between isnull(rtrim('''+ aFROM_MTR  + '''),A.MTR_CD)      '
                + '                                         and isnull(rtrim('''+ aTO_MTR    + '''),A.MTR_CD)      '
                + '                      and A.ASSET_CLS = GEMTSTDT.ASSET_CLS                                      '
                + '                      and A.MTR_CD    = GEMTSTDT.MTR_CD                                         '
                + '                      and A.MTR_SUBCD = GEMTSTDT.MTR_SUBCD                                      '
                + '                          )                                                                     '
                + '      and exists (select 1                                                                      '
                + '                    from GEMTCDIT B                                                             '
                + '                   where B.ASSET_CLS = GEMTSTDT.ASSET_CLS                                       '
                + '                     and B.MTR_CD    = GEMTSTDT.MTR_CD                                          '
                + '                     and B.MTR_SUBCD = GEMTSTDT.MTR_SUBCD                                       '
                + '                     and B.ACCT_CD   between isnull(rtrim('''+ aFROM_ACCT  + '''),B.ACCT_CD)    '
                + '                                         and isnull(rtrim('''+ aTO_ACCT    + '''),B.ACCT_CD) )  ';
                
      ExecSQL;
   

      SQL.Clear;
      lsSTep := '재고자산 이동평균단가 정보 삭제';
      SQL.Text := SQL.Text 
                + ' delete                                                                                         '
                + '   from GEMAVPRT                                                                                '
                + '  where OCC_DTE   between  '''+ aFROM_DTE + '''                                                 '
                + '                      and  '''+ aTO_DTE   + '''                                                 '
                + '    and OCC_DTE Not like ''%00''                                                                '
                + '    and OCC_DTE > ''2004-09-00''                                                                '
                + '    and ASSET_CLS = ''1''                                                                       '
                + '   and exists ( select 1                                                                        '
                + '                   from GEMTINIT  A                                                             '
                + '                  where A.MGT_DEPT  = '''+ aMGT_DEPT                                            '
                + '                    and A.INIT_YM  between substring('''+ aFROM_DTE + ''',1,7)                  '
                + '                                       and substring('''+ aTO_DTE   + ''',1,7)                  '
                + '                    and A.MTR_CD   between isnull(rtrim('''+ aFROM_MTR  + '''),A.MTR_CD)        '
                + '                                       and isnull(rtrim('''+ aTO_MTR    + '''),A.MTR_CD)        '
                + '                    and A.ASSET_CLS = GEMAVPRT.ASSET_CLS                                        '
                + '                    and A.MTR_CD    = GEMAVPRT.MTR_CD                                           '
                + '                    and A.MTR_SUBCD = GEMAVPRT.MTR_SUBCD                                        '
                + '                        )                                                                       '
                + '    and exists (select 1                                                                        '
                + '                  from GEMTCDIT B                                                               '
                + '                 where B.ASSET_CLS = GEMAVPRT.ASSET_CLS                                         '
                + '                   and B.MTR_CD    = GEMAVPRT.MTR_CD                                            '
                + '                   and B.MTR_SUBCD = GEMAVPRT.MTR_SUBCD                                         '
                + '                   and B.ACCT_CD   between isnull(rtrim('''+ aFROM_ACCT  + '''),B.ACCT_CD)      '
                + '                                       and isnull(rtrim('''+ aTO_ACCT    + '''),B.ACCT_CD) )    ';
                     
      ExecSQL;                     
                     

      InOutQuery.First;
      
      while NOT(InOutQuery.EOF) do
      begin
           
         lsCurrASSET_CLS            := FieldByName('ASSET_CLS').AsString;
         lsCurrMTR_CD               := FieldByName('MTR_CD').AsString;
         lsCurrMTR_SUBCD            := FieldByName('MTR_SUBCD').AsString;
         lsCurrDTE                  := FieldByName('DTE').AsString;
         lfCurrPUTIN_SUM_QTY        := FieldByName('PUTIN_SUM_QTY').AsFloat;
         lfCurrBACK_POUT_SUM_QTY    := FieldByName('BACK_POUT_SUM_QTY').AsFloat;
         lfCurrTOUT_SUM_QTY         := FieldByName('TOUT_SUM_QTY').AsFloat;
         lfCurrBACK_PUTIN_SUM_QTY   := FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
         lfCurrADJ_SUM_QTY          := FieldByName('ADJ_SUM_QTY').AsFloat;
         lfCurrPUTIN_SUM_MONY       := FieldByName('PUTIN_SUM_MONY').AsFloat;
         lfCurrBACK_POUT_SUM_MONY   := FieldByName('BACK_POUT_SUM_MONY').AsFloat;   

         lfPrevB_M_STCK_MONY := 0  ;
         lfPrevB_M_STCK_QTY  := 0  ;
         lfPrevAVE_PRC       := 0  ;
         lfCurrAVE_PRC       := 0  ;
         
         
         SelQuery.Close;
         SelQuery.SQL.Clear;
         SelQuery.SQL.Text :=  SelQuery.SQL.Text  
                            + '   select B_M_STCK_MONY                              ' 
                            + '         ,B_M_STCK_QTY                               '
                            + '     from GEMTSTDT                                   '
                            + '    where ASSET_CLS = '''+ lsCurrASSET_CLS     + ''' '
                            + '      and MTR_CD    = '''+ lsCurrMTR_CD        + ''' '
                            + '      and MTR_SUBCD = '''+ lsCurrMTR_SUBCD     + ''' '
                            + '      and DTE      <  '''+ lsCurrDTE           + ''' '
                            + ' group by ASSET_CLS, MTR_CD, MTR_SUBCD               '
                            + '   having DTE = MAX(DTE)                             ';
         open;
         
         if SelQuery.RecordCount > 0 then
         begin
            lfPrevB_M_STCK_MONY := FieldByName('B_M_STCK_MONY').AsFlaot;
            lfPrevB_M_STCK_QTY  := FieldByName('B_M_STCK_QTY').AsFlaot;
         end;          
         
         
         SelQuery.Close;
         SelQuery.SQL.Clear;
         SelQuery.SQL.Text :=  SelQuery.SQL.Text  
                            + '   select AVE_PRC    preAVE_PRC                      ' 
                            + '         ,AVE_PRC    currAVE_PRC                     '
                            + '     from GEMAVPRT                                   '
                            + '    where ASSET_CLS = '''+ lsCurrASSET_CLS     + ''' '
                            + '      and MTR_CD    = '''+ lsCurrMTR_CD        + ''' '
                            + '      and MTR_SUBCD = '''+ lsCurrMTR_SUBCD     + ''' '
                            + '      and OCC_DTE  <  '''+ lsCurrDTE           + ''' '
                            + ' group by ASSET_CLS, MTR_CD, MTR_SUBCD               '
                            + '   having OCC_DTE = MAX(OCC_DTE)                     ';
         open;
         
         if SelQuery.RecordCount > 0 then
         begin
            lfPrevAVE_PRC  := FieldByName('preAVE_PRC').AsFlaot;
            lfPrevAVE_PRC  := FieldByName('currAVE_PRC').AsFlaot;
         end;           

         //현재고량 = 전일재고량+입고량-반출량-불출량+반입량-조정량
         lfCurrB_M_STCK_QTY  :=  lfPrevB_M_STCK_QTY
                               + lfCurrPUTIN_SUM_QTY
                               - lfCurrBACK_POUT_SUM_QTY
                               - lfCurrTOUT_SUM_QTY
                               + lfCurrBACK_PUTIN_SUM_QTY
                               - lfCurrADJ_SUM_QTY             ;

         if lfCurrPUTIN_SUM_QTY <> 0   --입고수량이 존재할경우 이동평균단가 재계산
         begin
            //당일 이동평균단가(소수다섯자리이하절사) = (전일재고금액+입고금액)/(전일재고량+입고량)
            lfCurrAVE_PRC := lfPrevB_M_STCK_MONY + lfCurrPUTIN_SUM_MONY) / (lfPrevB_M_STCK_QTY + lfCurrPUTIN_SUM_QTY) );
         end;

         lfCurrBACK_POUT_SUM_MONY   := round(lfCurrBACK_POUT_SUM_QTY    * lfCurrAVE_PRC );
         lfCurrTOUT_SUM_MONY        := round(lfCurrTOUT_SUM_QTY         * lfCurrAVE_PRC );
         lfCurrBACK_PUTIN_SUM_MONY  := round(lfCurrBACK_PUTIN_SUM_QTY   * lfCurrAVE_PRC );
         lfCurrADJ_SUM_MONY         := round(lfCurrADJ_SUM_QTY          * lfCurrAVE_PRC );




         lfCurrB_M_STCK_MONY :=  lfPrevB_M_STCK_MONY
                               + lfCurrPUTIN_SUM_MONY
                               - lfCurrBACK_POUT_SUM_MONY
                               - lfCurrTOUT_SUM_MONY
                               + lfCurrBACK_PUTIN_SUM_MONY
                               - lfCurrADJ_SUM_MONY             ;

        if (lfCurrB_M_STCK_QTY = 0) and (lfCurrB_M_STCK_MONY <> 0) then
        begin
           //현재고수량이 0일경우 현재고금액을 0으로 바꿔주고..출고금액에 남은 현재고금액을 더해주다.
        
           if lfCurrTOUT_SUM_MONY > 0 then
           begin
              lfCurrTOUT_SUM_MONY := lfCurrTOUT_SUM_MONY + lfCurrB_M_STCK_MONY;        
           end
           else if lfCurrBACK_PUTIN_SUM_MONY > 0 then
           begin
              lfCurrBACK_PUTIN_SUM_MONY := lfCurrBACK_PUTIN_SUM_MONY + lfCurrB_M_STCK_MONY;
           end
           else if lfCurrADJ_SUM_MONY > 0 then
           begin
              lfCurrADJ_SUM_MONY  :=  lfCurrADJ_SUM_MONY + lfCurrB_M_STCK_MONY;
           end ;
        
           lfCurrB_M_STCK_MONY := 0;
        
        end;


        SQL.Clear;
        lsStep := '물품코드 [' + lsCurr_ASSET_CLS + '-'+lsCurrMTR_CD+'-'+lsCurrMTR_SUBCD+']-'+lsCurrDTE+'  일통계자료 생성';
        SQL.Text := SQL.Text         
                  + ' insert into GEMTSTDT ( ASSET_CLS                                       '
                  + '                      , MTR_CD                                          '
                  + '                      , MTR_SUBCD                                       '
                  + '                      , DTE                                             '
                  + '                      , B_M_STCK_QTY                                    '
                  + '                      , B_M_STCK_MONY                                   '
                  + '                      , PUTIN_SUM_QTY                                   '
                  + '                      , TOUT_SUM_QTY                                    '
                  + '                      , BACK_PUTIN_SUM_QTY                              '
                  + '                      , BACK_POUT_SUM_QTY                               '
                  + '                      , ADJ_SUM_QTY                                     '
                  + '                      , PUTIN_SUM_MONY                                  '
                  + '                      , TOUT_SUM_MONY                                   '
                  + '                      , BACK_PUTIN_SUM_MONY                             '
                  + '                      , BACK_POUT_SUM_MONY                              '
                  + '                      , ADJ_SUM_MONY  )                                 '
                  + '           values     ( ''' + lsCurrASSET_CLS  + '''                    '
                  + '                      , ''' + lsCurrMTR_CD     + '''                    '
                  + '                      , ''' + lsCurrMTR_SUBCD  + '''                    '
                  + '                      , ''' + lsCurrDTE        + '''                    '
                  + '                      , '   + FloatToStr(lfCurrB_M_STCK_QTY        )
                  + '                      , '   + FloatToStr(lfCurrB_M_STCK_MONY       )
                  + '                      , '   + FloatToStr(lfCurrPUTIN_SUM_QTY       )
                  + '                      , '   + FloatToStr(lfCurrTOUT_SUM_QTY        )
                  + '                      , '   + FloatToStr(lfCurrBACK_PUTIN_SUM_QTY  )
                  + '                      , '   + FloatToStr(lfCurrBACK_POUT_SUM_QTY   )
                  + '                      , '   + FloatToStr(lfCurrADJ_SUM_QTY         )
                  + '                      , '   + FloatToStr(lfCurrPUTIN_SUM_MONY      )
                  + '                      , '   + FloatToStr(lfCurrTOUT_SUM_MONY       )
                  + '                      , '   + FloatToStr(lfCurrBACK_PUTIN_SUM_MONY )
                  + '                      , '   + FloatToStr(lfCurrBACK_POUT_SUM_MONY  )
                  + '                      , '   + FloatToStr(lfCurrADJ_SUM_MONY        ) 
                  + '                      )                                                 '; 

        ExecSQL;


        SQL.Clear;
        lsStep := '물품코드 [' + lsCurr_ASSET_CLS + '-'+lsCurrMTR_CD+'-'+lsCurrMTR_SUBCD+']-'+lsCurrDTE+'  이동평균단가자료 생성';
        SQL.Text := SQL.Text   
                  + ' insert into GEMAVPRT ( ASSET_CLS                                                                        '
                  + '                       ,MTR_CD                                                                           '
                  + '                       ,MTR_SUBCD                                                                        '
                  + '                       ,OCC_DTE                                                                          '
                  + '                       ,PRC_CLS                                                                          '
                  + '                       ,T_STCK                                                                           '
                  + '                       ,T_STCK_MONY                                                                      '
                  + '                       ,AVE_PRC         )                                                                '
                  + '               values ( ''' + lsCurrASSET_CLS  + '''                                                     '
                  + '                      , ''' + lsCurrMTR_CD     + '''                                                     '
                  + '                      , ''' + lsCurrMTR_SUBCD  + '''                                                     '
                  + '                      , ''' + lsCurrDTE        + '''                                                     '
                  + '                      , (case when ' + FloatToStr(lfCurrPUTIN_SUM_QTY) + ' > 0 then ''A'' else null end) '
                  + '                      , ' + FloatToStr(lfCurrB_M_STCK_QTY  )
                  + '                      , ' + FloatToStr(lfCurrB_M_STCK_MONY )
                  + '                      , ' + FloatToStr(lfCurrAVE_PRC       )
                  + '                      )                                                                                   ';
                  
        ExecSQL;  
     end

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
   Result := InOutQuery.RecordCount;
end