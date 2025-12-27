unit GCCMNDMT;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   Db,
   DBClient,
   DBTables,
   ExtCtrls,
   ADODB,
   Grids,
   ImgList,
   Menus,
   ActnList;

type
   TGCCmnDMS = class(TDataModule)
      DS01 : TDataSource;
      DS02 : TDataSource;
      DS03 : TDataSource;
      DS04 : TDataSource;
      DS05 : TDataSource;
      DS06 : TDataSource;
      DS07 : TDataSource;
      DS08 : TDataSource;
      DS09 : TDataSource;
      DS10 : TDataSource;
      DS11 : TDataSource;
      DS15 : TDataSource;
      DS16 : TDataSource;
      DSAC : TDataSource;
      DSCU : TDataSource;
      DSCUFA : TDataSource;
      DSVC : TDataSource;
      DSACNF : TDataSource;
      DS18 : TDataSource;
      DS21 : TDataSource;
      DSUser : TDataSource;
      DSFXAC : TDataSource;
      DS22 : TDataSource;
      DSID : TDataSource;
      DS23 : TDataSource;
    ADOConnection1: TADOConnection;
      CDSetCDD : TADOQuery;
      CDSet01 : TADOQuery;
      CDSet02 : TADOQuery;
      CDSet03 : TADOQuery;
      CDSet04 : TADOQuery;
      CDSet05 : TADOQuery;
      CDSet06 : TADOQuery;
      CDSet07 : TADOQuery;
      CDSet08 : TADOQuery;
      CDSet09 : TADOQuery;
      CDSet10 : TADOQuery;
      CDSet11 : TADOQuery;
      CDSet15 : TADOQuery;
      CDSet16 : TADOQuery;
      CDSet18 : TADOQuery;
      CDSet23 : TADOQuery;
      CDSet22 : TADOQuery;
      CDSet21 : TADOQuery;
      CDSetAC : TADOQuery;
      CDSetACNF : TADOQuery;
      CDSetID : TADOQuery;
      CDSetVC : TADOQuery;
      CDSetCUFA : TADOQuery;
      CDSetCU : TADOQuery;
      CDSetUser : TADOQuery;
      CDSetFXAC : TADOQuery;
      CDSetAC01 : TADOQuery;
      CDSetSNUDH : TADOQuery;
      CDSet20 : TADOQuery;
      DS20 : TDataSource;
      DSMK : TDataSource;
      CDSetMK : TADOQuery;
      CDSet190 : TADOQuery;
      DS190 : TDataSource;
      CDSetBudAC : TADOQuery;
      dsBudAC : TDataSource;
      CDSetCU1 : TADOQuery;
      DSCU1 : TDataSource;
      qry_Trigger : TADOQuery;
      qry_Triggername : TStringField;
      SaveDialog1 : TSaveDialog;
      OpenDialog1 : TOpenDialog;
      DS12 : TDataSource;
      CDSet12 : TADOQuery;
      DS13 : TDataSource;
      DS14 : TDataSource;
      CDSet13 : TADOQuery;
      CDSet14 : TADOQuery;
      DS17 : TDataSource;
      CDSet17 : TADOQuery;
      DS19 : TDataSource;
      CDSet19 : TADOQuery;
      CDSetNewACCT : TADOQuery;
      CDSetNewACCTCCD : TIntegerField;
      CDSetNewACCTCODNAME : TStringField;
      DSNewAcct : TDataSource;
      DSRoom : TDataSource;
      CDSetCDM : TADOQuery;
      CDSetRoom : TADOQuery;
    CDSetAC03: TADOQuery;
    DSAC03: TDataSource;
    CDSetAC03ACCT_CD01: TStringField;
    CDSetAC03ACCT_NM01: TStringField;
    qry_124: TADOQuery;
    ADOQuery1: TADOQuery;
      procedure GCCmnDMSCreate(Sender : TObject);
      procedure DataModuleDestroy(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      function CheckingBudRange_PAST(asCOSTUNT, asACCTCD, asBUD_CD : string; adMoney : double) : Boolean;
      function CheckingBudRange(asCOSTUNT, asACCTCD, asBUD_CD : string; adMoney : double) : Boolean;

      function getBudReminiderMoney(asCOSTUNT, asACCTCD, asBUD_CD : string) : Double;
      function getBudReminiderMoney_PAST(asCOSTUNT, asACCTCD, asBUD_CD, i_fis_yr : string) : Double;
            
      function getAttachDocInfo(asKind, as_SlipNo : string) : string;
      function isAttachDocRegOfGCTAXBLT(asKeyWord : string; asKind : string = '0') : Boolean;
      function isAttachDocExists(asKeyWordHospi, asKeyWord : string; asKind : string = '0') : Boolean;
      function getFieldCaption(asSQL, asFieldName : string) : string;

      procedure getPayBankInfo(key : integer; value : string; sg : TStringGrid);
      procedure TemporarySave(CDSet : TADOQuery);
   end;

var
   GCCmnDMS : TGCCmnDMS;

implementation

uses
   mUtils,
   GCCommon, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGCCmnDMS.TemporarySave(CDSet : TADOQuery);
var
   TempFileName : string;

begin

   TempFileName := s_UserID + '-'
      + CDSet.FieldByName('REGDTE').AsString + '-'
      + CDSet.FieldByName('SLP_CD').AsString + '-'
      + CDSet.FieldByName('SEQNO').AsString + '.XML';

   GCCmnDMS.SaveDialog1.Filter := '결의요청서 임시파일|*.xml';
   GCCmnDMS.SaveDialog1.FileName := TempFileName;
   GCCmnDMS.SaveDialog1.DefaultExt := '.xml';

   if GCCmnDMS.SaveDialog1.Execute then
   begin
      if FileExists(GCCmnDMS.SaveDialog1.FileName) then
      begin
         try
            DeleteFile(GCCmnDMS.SaveDialog1.FileName);
         except
            ShowMessage('중복된 파일이 존재하며 덮어쓰기 할 수 없습니다.' + #13 + '다른 파일명을 지정하십시오.');
            Exit;
         end;
      end;

      try
         CDSet.SaveToFile(GCCmnDMS.SaveDialog1.FileName, pfXML);
      except
         ShowMessage('결의요청서 임시저장중 오류가 발생하였습니다.');
         exit;
      end;
   end;

end;

procedure TGCCmnDMS.getPayBankInfo(key : integer; value : string; sg : TStringGrid);
var
   iQuery : TADOQuery;

   i : integer;
begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         iQuery.Connection := Self.ADOConnection1;
         iQuery.LockType := ltReadOnly;
         iQuery.CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add('SELECT ID, NM, SSN, ');
         SQL.Add('       KOR_NM AS BANK,');
         SQL.Add('       PY_BOOK_1 AS BOOK');
         SQL.Add('  FROM GBSALBCT M, GBCCODET D');
         SQL.Add(' WHERE PY_BNK_CD1 = SMAGRP_CD ');
         SQL.Add('   AND RET_DT IS NULL');
         SQL.Add('   AND LARGRP_CD = ''C''');
         case key of
            0 : SQL.Add('   AND ID  LIKE ' + QuotedStr(Trim(Value) + '%') + ' ORDER BY ID ');
            1 : SQL.Add('   AND NM  LIKE ' + QuotedStr(Trim(Value) + '%') + ' ORDER BY NM ');
            2 : SQL.Add('   AND SSN LIKE ' + QuotedStr(Trim(Value) + '%') + ' ORDER BY SSN ');
         else
            begin
               sg.Rows[1].CommaText := ',,조회조건오류,,';
            end;
         end;
         Open;

         sg.RowCount := RecordCount + 2;
         for i := 1 to sg.RowCount - 1 do
         begin
            sg.Rows[i].CommaText := EmptyStr;
         end;

         if not isEmpty then
         begin
            while not Eof do
            begin
               //'사원번호,성명,주민번호,은행,계좌번호'
               sg.Rows[RecNo].CommaText := FieldByName('ID').AsString + ','
                  + FieldByName('NM').AsString + ','
                  + FieldByName('SSN').AsString + ','
                  + FieldByName('BANK').AsString + ','
                  + FieldByName('BOOK').AsString;
               Next;
            end;
         end
         else
         begin
            sg.Rows[1].CommaText := ',,자료없음,,'
         end;
      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.CheckingBudRange(asCOSTUNT, asACCTCD, asBUD_CD : string; adMoney : double) : Boolean;
var
   iQuery : TADOQuery;

   i : integer;

   ldMoney : double;
begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add(' SELECT BUD_CD ');
         SQL.Add('   FROM GCCACCTT A ');
         SQL.Add('  WHERE A.ACCT_CD = ' + QuotedStr(asACCTCD));
         Open;

         // 비용계정이 아니면...
         // 전도금이 아니고
         Result := not SameText(FieldByName('BUD_CD').AsString, asBUD_CD);

         // 비용계정이면...
         if not Result then
            // 전도금이면...
            Result := SameText(asACCTCD, '11291');

         // 비용계정이면...
         if not Result OR (Copy(asACCTCD, 1, 2)='12') then  //2025.01.23 배정잔액 0원 일 때, 저장안되게 수정. -총무팀 권민정 선생님  요청.
         begin
            if (Copy(asACCTCD, 1, 2)='12') then
               ldMoney := getBudReminiderMoney(asCOSTUNT, asACCTCD, '4')   //2025.01.23 배정잔액 0원 일 때, 저장안되게 수정. BUD_CD '4' -총무팀 권민정 선생님 요청.
            else
               ldMoney := getBudReminiderMoney(asCOSTUNT, asACCTCD, '2');
            if ldMoney <= 0 then
               Result := False
            else
               Result := (adMoney <= ldMoney);

            if not Result then
            begin
               MessageDlg('해당부서(' + asCOSTUNT + ')의 계정코드(' + asACCTCD + ')에 대한 분기 배정액을 초과하므로 작업을 계속할 수 없습니다.' + #13 + #10 + '' + #13#10 +
                  '예산관리시스템 예산관리 > 분기예산 배정조회 화면에서 분기 배정액을 확인후 작업하십시오.' + #13#10 +
                  '분기배정 잔액은 ' + FormatFloat('#,##0', ldMoney) + '원 입니다.' + #13#10#13#10 +
                  '기타 자세한 사항은 예산 담당자에게 문의 바랍니다.' + #13#10#13#10
                  , mtInformation, [mbOK], 0);
            end;
         end;
      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.CheckingBudRange_PAST(asCOSTUNT, asACCTCD, asBUD_CD : string; adMoney : double) : Boolean;
var
   iQuery : TADOQuery;

   i : integer;

   ldMoney : double;
begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add(' SELECT BUD_CD ');
         SQL.Add('   FROM GCCACCTT A ');
         SQL.Add('  WHERE A.ACCT_CD = ' + QuotedStr(asACCTCD));
         Open;

         // 비용계정이 아니면...
         // 전도금이 아니고
         Result := not SameText(FieldByName('BUD_CD').AsString, asBUD_CD);

         // 비용계정이면...
         if not Result then
            // 전도금이면...
            Result := SameText(asACCTCD, '11291');

         // 비용계정이면...
         if not Result then
         begin

            ldMoney := getBudReminiderMoney(asCOSTUNT, asACCTCD, '2');
            if ldMoney <= 0 then
               Result := False
            else
               Result := (adMoney <= ldMoney);

            if not Result then
            begin
               MessageDlg('해당부서(' + asCOSTUNT + ')의 계정코드(' + asACCTCD + ')에 대한 분기 배정액을 초과하므로 작업을 계속할 수 없습니다.' + #13 + #10 + '' + #13#10 +
                  '예산관리시스템 예산관리 > 분기예산 배정조회 화면에서 분기 배정액을 확인후 작업하십시오.' + #13#10 +
                  '분기배정 잔액은 ' + FormatFloat('#,##0', ldMoney) + '원 입니다.' + #13#10#13#10 +
                  '기타 자세한 사항은 예산 담당자에게 문의 바랍니다.' + #13#10#13#10
                  , mtInformation, [mbOK], 0);
            end;
         end;
      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.getFieldCaption(asSQL, asFieldName : string) : string;
var
   iQuery : TADOQuery;

   lsTableName : string;
begin
   Result := asFieldName;
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add(' select m.name TableName ');
         SQL.Add(' from sysobjects m, syscolumns d ');
         SQL.Add(' where m.id = d.id and d.name = ' + QuotedStr(asFieldName));
         try
            Open;
         except
         end;

         if not isEmpty then
         begin
            while not Eof do
            begin
               if pos(FieldByName('TableName').asString, asSQL) > 0 then
               begin
                  lsTableName := FieldByName('TableName').asString;
                  Close;

                  SQL.Clear;
                  SQL.Add(' select comment ');
                  SQL.Add(' from colcomments ');
                  SQL.Add(' where tableid = object_id(' + QuotedStr(lsTableName) + ')');
                  SQL.Add(' and columnid = (select colid from syscolumns where id = object_id(' + QuotedStr(lsTableName) + ') and name = ' + QuotedStr(asFieldName) + ')');
                  try
                     Open;
                  except
                  end;

                  if not isEmpty then
                     Result := FieldByName('comment').asString
                  else
                     Result := asFieldName;

                  Break;
               end;
               Next;
            end;
         end;

      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.getBudReminiderMoney_PAST(asCOSTUNT, asACCTCD, asBUD_CD, i_fis_yr : string) : Double;
var
   iQuery : TADOQuery;

   i : integer;
begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add(' SELECT SUM(ISNULL(A.BASE_BUD,0)+ISNULL(A.ADD_BUD,0)+ISNULL(A.TRANS_BUD,0)-ISNULL(A.ESTI_MONY,0)) BUD_Money ');
         SQL.Add('   FROM GCBGEXTT A ');
         SQL.Add('  WHERE A.FIS_YR = ' + QuotedStr(Copy(i_fis_yr,1,4)));
         SQL.Add('    AND A.BUD_SEQNO = 1 ');
         SQL.Add('    AND A.BUD_CD = ' + QuotedStr(asBUD_CD));
         SQL.Add('    AND A.FIS_MONTH BETWEEN ''01'' AND ''12'' ');
         SQL.Add('    AND DATEPART(QUARTER,A.FIS_YR+A.FIS_MONTH+''01'') <= DATEPART(QUARTER, ' + QuotedStr(i_fis_yr) + ') ');
//         SQL.Add('    AND DATEPART(QUARTER,A.FIS_YR+A.FIS_MONTH+''01'') <= DATEPART(QUARTER,GETDATE()) ');
         SQL.Add('    AND	A.COST_UNT  = ' + QuotedStr(asCOSTUNT));
         SQL.Add('    AND A.ACCT_CD   = ' + QuotedStr(asACCTCD));
         SQL.Add('    GROUP BY A.ACCT_CD, A.COST_UNT   ');
         Open;

         if isEmpty then
            Result := 0
         else
            Result := FieldByName('BUD_Money').AsFloat;
      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.getBudReminiderMoney(asCOSTUNT, asACCTCD, asBUD_CD : string) : Double;
var
   iQuery : TADOQuery;

   i : integer;
begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add(' SELECT SUM(ISNULL(A.BASE_BUD,0)+ISNULL(A.ADD_BUD,0)+ISNULL(A.TRANS_BUD,0)-ISNULL(A.ESTI_MONY,0)) BUD_Money ');
         SQL.Add('   FROM GCBGEXTT A ');
         SQL.Add('  WHERE A.FIS_YR = CONVERT(VARCHAR(4),GETDATE(),112) ');
         SQL.Add('    AND A.BUD_SEQNO = 1 ');
         SQL.Add('    AND A.BUD_CD = ' + QuotedStr(asBUD_CD));
         SQL.Add('    AND A.FIS_MONTH BETWEEN ''01'' AND ''12'' ');
         SQL.Add('    AND DATEPART(QUARTER,A.FIS_YR+A.FIS_MONTH+''01'') <= DATEPART(QUARTER,GETDATE()) ');
         SQL.Add('    AND	A.COST_UNT  = ' + QuotedStr(asCOSTUNT));
         SQL.Add('    AND A.ACCT_CD   = ' + QuotedStr(asACCTCD));
         SQL.Add('    GROUP BY A.ACCT_CD, A.COST_UNT   ');
         Open;

         if isEmpty then
            Result := 0
         else
            Result := FieldByName('BUD_Money').AsFloat;
      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.getAttachDocInfo(asKind, as_SlipNo : string) : string;
var
   iQuery : TADOQuery;

   i : integer;
begin
   iQuery := TADOQuery.Create(self);
   try
      with iQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

//////////////// 2008.07.08 (*) 매입/매출 구분하여 출력
{
         SQL.Clear;
         SQL.Add('SELECT COUNT(*) DAT_CNT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''0'' THEN 1 ELSE 0 END) TAX_CNT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''0'' THEN ISNULL(AMOUNT,0)+ISNULL(TAX,0) ELSE 0 END) TAX_AMT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''1'' THEN 1 ELSE 0 END) BILL_CNT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''1'' THEN ISNULL(AMOUNT,0) ELSE 0 END) BILL_AMT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''2'' THEN 1 ELSE 0 END) CREDIT_CNT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''2'' THEN ISNULL(AMOUNT,0) ELSE 0 END) CREDIT_AMT ');
         SQL.Add('FROM GCATCHDC ');
}

         SQL.Clear;
         SQL.Add('SELECT COUNT(*) DAT_CNT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''0'' AND IN_YN = ''2'' THEN 1 ELSE 0 END) TAX_IN_CNT,                               ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''0'' AND IN_YN = ''2'' THEN ISNULL(AMOUNT,0)+ISNULL(TAX,0) ELSE 0 END) TAX_IN_AMT,  ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''0'' AND IN_YN = ''1'' THEN 1 ELSE 0 END) TAX_OUT_CNT,                              ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''0'' AND IN_YN = ''1'' THEN ISNULL(AMOUNT,0)+ISNULL(TAX,0) ELSE 0 END) TAX_OUT_AMT, ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''1'' AND IN_YN = ''2'' THEN 1 ELSE 0 END) BILL_IN_CNT,                              ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''1'' AND IN_YN = ''2'' THEN ISNULL(AMOUNT,0) ELSE 0 END) BILL_IN_AMT,               ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''1'' AND IN_YN = ''1'' THEN 1 ELSE 0 END) BILL_OUT_CNT,                             ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''1'' AND IN_YN = ''1'' THEN ISNULL(AMOUNT,0) ELSE 0 END) BILL_OUT_AMT,              ' );
         SQL.Add('       SUM(CASE WHEN KIND = ''2'' THEN 1 ELSE 0 END) CREDIT_CNT, ');
         SQL.Add('       SUM(CASE WHEN KIND = ''2'' THEN ISNULL(AMOUNT,0) ELSE 0 END) CREDIT_AMT ');
         SQL.Add('FROM GCATCHDC ');

//////////////////////////////////////////
         if SameText(asKind, '0') then
            SQL.Add('WHERE REG_NO = ' + QuotedStr(as_SlipNo))
         else
            SQL.Add('WHERE SLIP_NO = ' + QuotedStr(as_SlipNo));

         Open;

         Result := '증빙  ' + #13;
//////////////// 2008.07.08 (*) 매입/매출 구분하여 출력
{
         if FieldByName('TAX_CNT').AsInteger > 0 then
            Result := Result + '      세금계산서 : ' + intTostr(FieldByName('TAX_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('TAX_AMT').AsFloat) + '원' + #13;

         if FieldByName('BILL_CNT').AsInteger > 0 then
            Result := Result + '          계산서 : ' + intTostr(FieldByName('BILL_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('BILL_AMT').AsFloat) + '원' + #13;
}
         if FieldByName('TAX_IN_CNT').AsInteger > 0 then
            Result := Result + '    세금계산서(매입) : ' + intTostr(FieldByName('TAX_IN_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('TAX_IN_AMT').AsFloat) + '원' + #13;

         if FieldByName('TAX_OUT_CNT').AsInteger > 0 then
            Result := Result + '    세금계산서(매출) : ' + intTostr(FieldByName('TAX_OUT_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('TAX_OUT_AMT').AsFloat) + '원' + #13;

         if FieldByName('BILL_IN_CNT').AsInteger > 0 then
            Result := Result + '        계산서(매입) : ' + intTostr(FieldByName('BILL_IN_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('BILL_IN_AMT').AsFloat) + '원' + #13;

         if FieldByName('BILL_OUT_CNT').AsInteger > 0 then
            Result := Result + '        계산서(매출) : ' + intTostr(FieldByName('BILL_OUT_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('BILL_OUT_AMT').AsFloat) + '원' + #13;

//////////////////////////////////////////////////////////
         if FieldByName('CREDIT_CNT').AsInteger > 0 then
            Result := Result + '        신용카드 : ' + intTostr(FieldByName('CREDIT_CNT').AsInteger) + '건     '
               + FormatFloat('#,##0', FieldByName('CREDIT_AMT').AsFloat) + '원';

         if FieldByName('DAT_CNT').AsInteger = 0 then
         begin
            Result := '증빙 해당없음.';
         end;

         Result := Result + '        끝.';

      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.isAttachDocRegOfGCTAXBLT(asKeyWord : string; asKind : string = '0') : Boolean;
var
   iQuery : TADOQuery;

begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         {
         CREATE INDEX idx_GCTAXBLT_PSLPFT_NO ON dbo.GCTAXBLT(PSLPFT_NO)
         go
         CREATE INDEX idx_GCTAXBLT_SLIPFT_NO ON dbo.GCTAXBLT(SLIPFT_NO)
         GO
         }
         SQL.Add(' SELECT COUNT(*) AS CNT ');
         SQL.Add(' FROM GCTAXBLT ');

         if asKind = '0' then
            SQL.Add(' WHERE PSLPFT_NO = ' + QuotedStr(asKeyWord))
         else
            SQL.Add(' WHERE SLIPFT_NO = ' + QuotedStr(asKeyWord));

         Open;

         Result := (FieldByName('CNT').AsInteger > 0);
      end;

   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

function TGCCmnDMS.isAttachDocExists(asKeyWordHospi, asKeyWord : string; asKind : string = '0') : Boolean;
var
   iQuery : TADOQuery;

begin
   iQuery := TADOQuery.Create(self);
   try
      with IQuery do
      begin
         Close;
         Connection := Self.ADOConnection1;
         LockType := ltReadOnly;
         CursorType := ctOpenForwardOnly;

         SQL.Clear;
         SQL.Add('SELECT COUNT(*) AS CNT ');
         SQL.Add('  FROM GCATCHDC ');
         SQL.Add(' WHERE HOSPI = ' + QuotedStr(asKeyWordHospi));

         if asKind = '0' then
            SQL.Add(' AND REG_NO = ' + QuotedStr(asKeyWord))
         else
            SQL.Add(' AND SLIP_NO = ' + QuotedStr(asKeyWord));
         LogWrite(TraceValue, 'TGC1101S', 'BitBtnSelClick' + CRLF + SQLDebug(IQuery));
         Open;

         Result := FieldByName('CNT').AsInteger > 0;
      end;

   finally
      iQuery.Close;
      iQuery.Free;
   end;
end;

procedure TGCCmnDMS.GCCmnDMSCreate(Sender : TObject);
var
   wExeName, errTrigger : string;
begin
   wExeName := Copy(Application.ExeName, Length(Application.ExeName) - 6, 3);

   // 2-Tier변경작업(04.3.30) JJY
   try
      with ADOConnection1 do
      begin
         Connected := False;
         ConnectionString := '';
         ConnectionString := OleProvider_Returnn_Value;
         DefaultDatabase  := 'jmis';//DataBaseString_Returnn_Value;
         LoginPrompt := False;
         Connected := True;
      end;

   except
      on E : exception do
      begin
         Showmessage('SYBASE Server[MIS]에 접속할 수 없습니다. 관리자에게 문의 바랍니다.!!' + #13 + e.ClassName + #13 + e.Message);
         Application.Terminate;
      end;
   end;

   try
      // 사용자에 해당하는 부서, 사업장을 가져온다.
      try
         with CDSetID do
         begin
            Close;
            Sql.Clear;
            Sql.Text := ' SELECT a.ID, a.NM, (CASE WHEN ''' + s_UserID + ''' = ''US001'' THEN ISNULL(a.DEPT_CD,''' + gsAC + ''') ELSE a.DEPT_CD END) DEPT_CD, b.HSP_CLS '
               + '   FROM GAINSAMV a, CCDEPART b           '
               + '  WHERE a.ID      = ''' + s_UserID + '''     '
               + '    AND ISNULL(RTRIM(b.DEPT_CD),''*'') = (CASE WHEN ''' + s_UserID + ''' = ''US001'' THEN ISNULL(RTRIM(b.DEPT_CD),''*'') ELSE a.DEPT_CD END)      '
               + '    AND a.GUBUN   = ''M''                '
               + '    AND a.RET_DTE IS NULL                ';
            Open;
         end;
      except
         ShowMessage('사용자정보 조회중 오류 발생');
         Application.ProcessMessages;
         Application.Terminate;
      end;

      gUserDept := Trim(CDSetID.FieldByName('DEPT_CD').AsString);

      if SameText(Trim(s_DEPT_CD), EmptyStr) then
         s_DEPT_CD := gUserDept;

//--------> 2010-02-02 임시... 나중에 지우시오
{
      // 로그인한 사번이 사용자 정보등록이 되어있는지 검사한다.
      if SameText(gUserDept, EmptyStr) then
      begin
         MessageDlg('현재 사용자등록이 되어있지 않습니다.', mtWarning, [mbOK], 0);
         Application.ProcessMessages;
         Application.Terminate;
         Exit;
      end;
}
///////////////////////////////////////////////

      gUserId := s_UserID;
      gUserNm := CDSetID.FieldByName('NM').AsString;
      gUserHospi := CDSetID.FieldByName('HSP_CLS').AsString;

      // 사업장명
      try
         CDSet07.Active := True;
         if CDSet07.Locate('CCD', gUserHospi, [loCaseInsensitive]) then
            gUserHospiNm := CDSet07.FieldByName('CODNAME').AsString
         else
            gUserHospiNm := '';
         CDSet07.First;
      except
         ShowMessage('사업장코드 조회중 오류 발생');
         Application.ProcessMessages;
         Application.Terminate;
      end;

      // 부서명
      try
         CDSetCU.Active := True;
         if CDSetCU.Locate('DEPT_CD', gUserDept, [loCaseInsensitive]) then
            gUserDeptNm := CDSetCU.FieldByName('DEPT_NM').AsString
         else
            gUserDeptNm := '';
         CDSetCU.First;
      except
         ShowMessage('부서코드 조회중 오류 발생');
         Application.ProcessMessages;
         Application.Terminate;
      end;

      // 서울대학교치과병원 사업자정보  (04/07/03)
      try
         with CDSetSNUDH do
         begin
            Close;
            Open;
            gBIZSNO   := FieldByName('BIZSNO').AsString;
            gPRESI    := FieldByName('PRESI').AsString;
            gADDR     := FieldByName('ADDR').AsString;
            gBIZ_CLS  := FieldByName('BIZ_CLS').AsString;
            gBIZ_TYPE := FieldByName('BIZ_TYPE').AsString;
            gPHONE    := FieldByName('PHONE1').AsString;
            gZIPCODE  := FieldByName('ZIPCODE').AsString;
            Close;
         end;

      except
         ShowMessage('서울대치과병원 사업자정보 조회중 오류 발생');
         Application.ProcessMessages;
         Application.Terminate;
      end;

      // 계좌별 자료 세팅
      SetACCNO;

      try
         // 시스템에 필요한 트리거들이 정상적으로 존재하는지 검사한다.
         with qry_Trigger do
         begin
            Close;
            Open;
            if not isEmpty or (qry_Trigger.RecordCount > 0) then
            begin
               errTrigger := qry_trigger.Fields.Fields[0].AsString;
               Close;
               ShowMessage('데이터 베이스 자동화 시스템(Trigger) 점검 오류 발생' + #13#13 + '오류 발생 원인 :' + errTrigger + '의 상태가 비정상입니다.');
               Application.ProcessMessages;
               Application.Terminate;
            end;
            Close;
         end;
      except
         ShowMessage('데이터 베이스 자동화 시스템(Trigger) 점검 오류 발생');
         Application.ProcessMessages;
         Application.Terminate;
      end;

   finally
   end;
end;

procedure TGCCmnDMS.DataModuleDestroy(Sender : TObject);
begin
   ADOConnection1.Connected := False;
end;

end.

