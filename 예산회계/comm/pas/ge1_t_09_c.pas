unit ge1_t_09_c;

interface

uses SysUtils,
   Windows,
   Messages,
   Classes,
   Controls,
   Forms,
   ADODB,
   Dialogs,
   myDialogs,
   Variants;

function ge1_t_09_001(DATE_F: string;
   DATE_T: string;
   DEPT_CD: string;
   MTR: string;
   Check: string): LongInt;
function ge1_t_09_002(DEPT_CD: string;
   DATE_F: string;
   DATE_T: string): LongInt;
function ge1_t_09_003(CODEGUBN: string;
   NOWYR: string;
   NEXTYR: string;
   CODNAME: string): LongInt;
function ge1_t_09_004(ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string;
   DTE: string;
   T_STCK: string;
   T_STCK_MONY: string;
   AVE_PRC: string): LongInt;

implementation
uses DBT0,
   GECommon;

function ge1_t_09_001(DATE_F: string;
   DATE_T: string;
   DEPT_CD: string;
   MTR: string;
   Check: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_09_002(DEPT_CD: string;
   DATE_F: string;
   DATE_T: string): LongInt;
var
   ADOQuery9, ADOTemp: TADOQuery;
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      ADOTemp := TADOQuery.Create(Application);
      ADOTemp.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);

      with ADOTemp do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select                                                                   '
            + '      isnull(Round(SUM(B.QTY) / 3,0), 0)                     MON_AVE_USE, '
            + '      round(isnull(Round(SUM(B.QTY) / 3,0), 0) * 7 / 30 ,0)  PROT_STCK,   '
            + '      round(isnull(Round(SUM(B.QTY) / 3,0), 0) * 14 / 30,0)  SOME_STCK,   '
            + '      B.ASSET_CLS                                       ASSET_CLS,   '
            + '      B.MTR_CD                                          MTR_CD   ,   '
            + '      B.MTR_SUBCD                                       MTR_SUBCD,   '
            + '      C.ACCT_CD                                         ACCT_CD      '
            + ' from GEMDPOCT A, GEMDPODT B, GEMTCDIT C                             '
            + ' where A.TOUT_CLS  =  B.TOUT_CLS                                     '
            + '   and A.DEPT_CD   =  B.DEPT_CD                                      '
            + '   and A.YR        =  B.YR                                           '
            + '   and A.SEQ       =  B.SEQ                                          '
            + '   and B.ASSET_CLS =  C.ASSET_CLS                                    '
            + '   And B.MTR_CD    =  C.MTR_CD                                       '
            + '   And B.MTR_SUBCD =  C.MTR_SUBCD                                    '
            + '   and A.DEPT_CD   =  :I_DEPT_CD                                     '
            + '   And A.TOUT_DTE  >= :TOUT_DTE_F                                    '
            + '   And A.TOUT_DTE  <= :TOUT_DTE_T                                    '
            + ' Group by B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.ACCT_CD              ';

         Parameters.ParamByName('I_DEPT_CD').Value := DEPT_CD;
         Parameters.ParamByName('TOUT_DTE_F').Value := DATE_F;
         Parameters.ParamByName('TOUT_DTE_T').Value := DATE_T;
         Open;

         if RecordCount < 1 then
         begin
            MessageDlgTimer(' 불출물품조회자료가 없습니다.');
            Exit;
         end;
         First;
      end;

      while not ADOTemp.Eof do
      begin
         with ADOQuery9 do
         begin
            SQL.Clear;
            if ADOTemp.FieldByName('ACCT_CD').AsString <> '1312' then
            begin
               SQL.Text := ' update GEMDPSRT                     '
                  + '    Set MON_AVR_USE = ' + ADOTemp.FieldByName('MON_AVR_USE').Value
                  + '       ,PROT_STCK   = ' + ADOTemp.FieldByName('PROT_STCK').Value
                  + '       ,SOME_STCK   = ' + ADOTemp.FieldByName('SOME_STCK').Value
                  + ' Where ASSET_CLS    = ''' + ADOTemp.FieldByName('ASSET_CLS').AsString
                  + '   And MTR_CD       = ''' + ADOTemp.FieldByName('MTR_CD').AsString
                  + '   And MTR_SUBCD    = ''' + ADOTemp.FieldByName('MTR_SUBCD').AsString;
            end
            else
               if ADOTemp.FieldByName('ACCT_CD').AsString = '1312' then
            begin
               SQL.Text := ' update GEMDPSRT                     '
                  + '    Set MON_AVR_USE = ' + ADOTemp.FieldByName('MON_AVR_USE').Value
                  + '       ,PROT_STCK   = ' + ADOTemp.FieldByName('SOME_STCK').Value
                  + '       ,SOME_STCK   = ' + ADOTemp.FieldByName('SOME_STCK').Value
                  + ' Where ASSET_CLS    = ''' + ADOTemp.FieldByName('ASSET_CLS').AsString
                  + '   And MTR_CD       = ''' + ADOTemp.FieldByName('MTR_CD').AsString
                  + '   And MTR_SUBCD    = ''' + ADOTemp.FieldByName('MTR_SUBCD').AsString;
            end;
            {      if ExecSQL <= 0 then
                  begin
                     MessageDlgTimer('자산관리부재고원장 수정 실패했습니다.');
                     Exit;
                  end;
             }ExecSQL;
         end;
         ADOTemp.Next;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_09_003(CODEGUBN: string;
   NOWYR: string;
   NEXTYR: string;
   CODNAME: string): LongInt;
var
   ADOQuery9, ADOTemp: TADOQuery;
   llRc: Integer;
   liInx: Integer;
   lsCCD: string;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      ADOTemp := TADOQuery.Create(Application);
      ADOTemp.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOTemp do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select distinct      '
            + '   	 MGT_DEPT_CD      '
            + '   from GEMGTACT      ';
         Open;

         if RecordCount < 1 then
         begin
            MessageDlgTimer(' 관리부서별계정과목 테이블 조회자료가 없습니다.');
            Exit;
         end;
         First;
      end;
      with ADOQuery9 do
      begin
         while not ADOTemp.Eof do
         begin
            lsCCD := NEXTYR + ADOTEmp.fieldByName('MGT_DEPT_CD').AsString;
            Close;
            SQL.Clear;
            SQL.Text := ' select CCD from CCCODEST                    '
               + ' Where  CODEGUBN = rtrim(''' + CODEGUBN + ''')'
               + ' and    CCD      = rtrim(''' + lsCCD + ''')';
            Open;
            if RecordCount > 0 then
            begin
               Close;
               SQL.Clear;
               SQL.Text := ' update 	CCCODEST                            '
                  + '   Set  CODNAME  = rtrim(''' + CODNAME + ''')'
                  + '       , YN      =  ''Y''                    '
                  + ' Where  CODEGUBN = rtrim(''' + CODEGUBN + ''')'
                  + ' and    CCD      = rtrim(''' + lsCCD + ''')';
            end
            else
            begin
               Close;
               SQL.Clear;
               SQL.Text := ' insert into CCCODEST(CODEGUBN,                 '
                  + '                     CCD,                       '
                  + '                     CODNAME,                   '
                  + '                     YN)                        '
                  + '              values( rtrim(''' + CODEGUBN + ''')'
                  + '                    , rtrim(''' + lsCCD + ''')'
                  + '                    , rtrim(''' + CODNAME + ''')'
                  + '                    , ''Y''                    )';
            end;

            {
             if ExecSQL <= 0 then
             begin
                MessageDlgTimer('일반코드 테이블 수정 실패했습니다.');
                Exit;
             end;
             }
            ExecSQL;
            ADOTemp.Next;
         end;
         (*이동평균단가테이블을 조회해서 물품재고현황월통계 테이블을 insert 한다.*)
         SQL.Clear;
         SQL.Text := ' insert into GEMTSTDT(ASSET_CLS,                                          '
            + '                      MTR_CD,                                             '
            + '                      MTR_SUBCD,                                          '
            + '                      DTE,                                                '
            + '                      B_M_STCK_QTY,                                       '
            + '                      B_M_STCK_MONY)                                      '
            + '              select    A.ASSET_CLS                                       '
            + '              	        ,A.MTR_CD                                          '
            + '              	        ,A.MTR_SUBCD                                       '
            + '              	        ,''' + NEXTYR + '-01-00''                            '
            + '              	        ,isnull(A.T_STCK, 0)                               '
            + '              	        ,isnull(A.T_STCK_MONY, 0)                          '
            + '                 from 	GEMAVPRT A                                         '
            + '                Where  A.OCC_DTE    = (select Max(AA.OCC_DTE)             '
            + '              			               from  GEMAVPRT AA                         '
            + '              		                  Where  AA.ASSET_CLS  = A.ASSET_CLS      '
            + '                 			                And  AA.MTR_CD     = A.MTR_CD         '
            + '                 			                And  AA.MTR_SUBCD  = A.MTR_SUBCD      '
            + '              			                And  AA.OCC_DTE    >= ''' + NOWYR + '''  '
            + '              			                And  AA.OCC_DTE    <  ''' + NEXTYR + ''' )';
         {if ExecSQL <= 0 then
          begin
            MessageDlgTimer('물품재고현황월통계 테이블 생성 실패했습니다.');
            Exit;
          end;
         }
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_09_004(ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string;
   DTE: string;
   T_STCK: string;
   T_STCK_MONY: string;
   AVE_PRC: string): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   liInx: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

end.

