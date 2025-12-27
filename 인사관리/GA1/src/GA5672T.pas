unit GA5672T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  ExtCtrls, DB, ADODB, NumEdit, AdvObj;

type
  TGA5672S = class(TForm)
    Panel3: TPanel;
    AdvCGrid: TAdvColumnGrid;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    dtMonth: TDateTimePicker;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Panel4: TPanel;
    lblNm: TLabel;
    edtName: TEdit;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    BitBtn2: TBitBtn;
    Label4: TLabel;
    AdoQry: TADOQuery;
    pnlPerInfo: TPanel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    nedtTotOverTime: TNumEdit;
    nedtExpectOverAmt: TNumEdit;
    Memo1: TMemo;
    Shape1: TShape;
    Shape2: TShape;
    bb_OpenPage: TBitBtn;
    BitBtn1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure AdvCGridEditChange(Sender: TObject; ACol, ARow: Integer; Value: String);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure AdvCGridCellsChanged(Sender: TObject; R: TRect);
    procedure AdvCGridCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure AdvCGridGetEditorType(Sender: TObject; ACol, ARow: Integer;  var AEditor: TEditorType);
    procedure AdvCGridEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure AdvCGridKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure AdvCGridGetCellColor(Sender: TObject; ARow, ACol: Integer;
                                   AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure BitBtn5Click(Sender: TObject);
    procedure bb_OpenPageClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    function  IsDayOfHoliday(aDate: TDate): Boolean;
    function  SearchData(aDate: TDate; aSearchStr: String; aQry: TADOQuery): Integer;
    procedure FillData(aQry: TADOQuery; aGrid: TAdvcolumnGrid);
    procedure UpdateQry(aQry: TADOQuery);
    procedure SaveData;
    function  GetCDList(advGrid: TAdvColumnGrid; CDGUBN: String): Boolean;
    function  GetCDNMToCD(aCdNM, GUBN: String; var CD: String): Boolean;
    procedure DispOverTimeInfo(aID: String);
    function GetFamilyAmt(aID: String): Integer;
    function fn_get_baiuja(ID, PY_DT: string): Integer;       // 배우자 가족수당 수량을 가져온다. 2007-01-18
    function fn_get_buyang_n(ID, PY_DT: string): Integer;     // 만 20세 이하 자녀 및 자녀와 부인 또는 남편을 제외한 나머지 가족들의 수량을 가져온다. 2007-01-18
    function fn_get_buyang_a_n(ID, PY_DT: string): String;   // 만 20세 이하 자녀 및 자녀와 부인 또는 남편을 제외한 나머지 가족들의 수량을 가져온다. 2007-01-18
    function fn_get_pynmmt_n(code1, code2: string): Integer;
    function GetOverTime(aID: String): Integer;
    function GetOverAmt(aID: String): Integer;
    function RtnRowIdx(aDate, ID: String): Integer;
    procedure GetPaperApp(aMonth: String);

  public
    { Public declarations }
    procedure SearchDataInMonth(aDate: TDate=0; aID: String='');
  end;

var
  GA5672S: TGA5672S;

implementation

uses GADMCOT, mUtils, Math, imm;

{$R *.dfm}


procedure TGA5672S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5672S := nil;
   Action  := caFree;
end;

procedure TGA5672S.FillData(aQry: TADOQuery; aGrid: TAdvcolumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      nedtTotOverTime.Value   := 0;
      nedtExpectOverAmt.Value := 0;
      exit;
   end;

   aGrid.RowCount := aQry.RecordCount + 1;

   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1] := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1] := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1] := Copy(Trim(aQry.FieldByName('DTE').AsString), 1, 4) + '-'    //날짜
                           + Copy(Trim(aQry.FieldByName('DTE').AsString), 5, 2) + '-'
                           + Copy(Trim(aQry.FieldByName('DTE').AsString), 7, 2) ;
      aGrid.Cells[3, i+1] := Trim(aQry.FieldByName('OT_STM').AsString);    //출근시간
      aGrid.Cells[4, i+1] := Trim(aQry.FieldByName('OT_ETM').AsString);    //퇴근시간
      aGrid.Cells[5, i+1] := Trim(aQry.FieldByName('OT_AMT').AsString);    //산정시간
      aGrid.Cells[7, i+1] := Trim(aQry.FieldByName('REMNM').AsString);     //사유
      aGrid.Cells[8, i+1] := Trim(aQry.FieldByName('DateType').AsString);
      aGrid.Cells[9, i+1] := '';

      if Trim(aGrid.Cells[8, i+1]) = '' then
         aGrid.FontColors[2, i+1] := clBlack
      else if AnsiCompareText(Trim(aGrid.Cells[8, i+1]), 'ST') = 0 then
         aGrid.FontColors[2, i+1] := clBlue
      else
         aGrid.FontColors[2, i+1] := clRed;

      aQry.Next;
   end;

   pnlPerInfo.Visible := Trim(edtName.Text) <> '';

   if pnlPerInfo.Visible then
      DispOverTimeInfo(Trim(aQry.FieldByName('ID').AsString));
end;

procedure TGA5672S.InitControl;
begin
   dtMonth.Date := StrToDate(Get_SYS_DATE);
   edtName.Text := '';
   AdvCGrid.ClearRows(1, AdvCGrid.RowCount-1);

   if AnsiCompareText(ExtractFileName(Application.ExeName), 'GA4.exe') = 0 then
   begin
      edtName.Text      := s_UserId;
      lblNM.Visible     := False;
      edtName.Visible   := False;
      Panel1.Visible    := False;
      GroupBox2.Visible := False;
      Panel2.Height     := 81;

      bb_OpenPage.Visible := False;

      AdvcGrid.Columns[0].Width := 0;
      AdvcGrid.Columns[1].Width := 0;
      AdvcGrid.Columns[6].Width := 0;
   end;
end;

function TGA5672S.IsDayOfHoliday(aDate: TDate): Boolean;
begin
   Result := False;
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT * FROM jocs..coholymt WHERE holiday = :holiday';
      Parameters.ParamByName('holiday').Value := FormatDateTime('YYYY-MM-DD', aDate);
      Open;

      if RecordCount >= 1 then Result := True;
   end;
end;

function TGA5672S.SearchData(aDate: TDate; aSearchStr: String; aQry: TADOQuery): Integer;
begin
   Result := -1;
   with aQry do
   begin
      Close;

      SQL.Clear;
      SQL.Add( ' SELECT a.ID,                                                                ' );
      SQL.Add( '         b.NM,                                                               ' );
      SQL.Add( '         a.DTE,                                                              ' );
      SQL.Add( '         a.OT_AMT,                                                           ' );
      SQL.Add( '         a.OT_STM,                                                           ' );
      SQL.Add( '         a.OT_ETM,                                                           ' );
      SQL.Add( '         a.REM,                                                              ' );
      SQL.Add( '         CASE WHEN RTRIM(c.holiday) IS NOT NULL THEN ''HO''                  ' );
      SQL.Add( '              WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 1 THEN ''SU''   ' );
      SQL.Add( '              WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 7 THEN ''ST''   ' );
      SQL.Add( '              ELSE '''' END  DateType,                                       ' );
      SQL.Add( '         d.CODNAME REMNM                                                     ' );
      SQL.Add( '    FROM GASPWRKTJ a,                                                        ' );
      SQL.Add( '         GAINSAMT  b,                                                        ' );
      SQL.Add( '         jocs..coholymt c,                                                   ' );
      SQL.Add( '         CCCODEST d                                                          ' );
      SQL.Add( '   WHERE a.ID = b.ID                                                         ' );
      SQL.Add( '     AND a.DTE  *= CONVERT(VARCHAR(8), c.holiday, 112)                        ' );
      SQL.Add( '     AND a.DESTMM   = ''' + FormatDateTime('YYYYMM', aDate) + '''            ' );
      SQL.Add( '     AND d.CODEGUBN = ''915''                                                ' );
      SQL.Add( '     AND a.REM *= d.CCD                                                      ' );

      if Trim(aSearchStr) <> '' then
      begin
         SQL.Add( '     AND (a.ID  LIKE :ID                     ' );
         SQL.Add( '          OR b.NM  LIKE :NM)                 ' );

         Parameters.ParamByName('ID').Value   := Trim(aSearchStr) + '%';
         Parameters.ParamByName('NM').Value   := Trim(aSearchStr) + '%';
      end;

      SQL.Add( ' ORDER BY a.ID, CASE WHEN SUBSTRING(a.DTE,7,2) > ''15'' THEN ''1'' ELSE ''2'' END, a.DTE ' );

      Open;

      Result := RecordCount;
      if RecordCount > 0 then First;
   end;

end;

procedure TGA5672S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5672S.UpdateQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'UPDATE GASPWRKTJ SET                                      ' + #13#10
                + '        OT_AMT    = :OT_AMT,                              ' + #13#10
                + '        OT_STM    = :OT_STM,                              ' + #13#10
                + '        OT_ETM    = :OT_ETM,                              ' + #13#10
                + '        REM       = :REM,                                 ' + #13#10
                + '        EDIT_DTE  = CONVERT(VARCHAR(10), GETDATE(), 112), ' + #13#10
                + '        EDIT_ID   = :EDIT_ID,                             ' + #13#10
                + '        IN_FLAG   = NULL                                  ' + #13#10
                + ' WHERE ID  = :ID                                          ' + #13#10
                + '   AND DTE = :DTE                                         '
   end;
end;

procedure TGA5672S.SaveData;
var
  i: Integer;
  iSavedData: Integer;
begin
   iSavedData := 0;
   for i:=0 to AdvCGrid.RowCount-1 do
   begin
      if (Trim(AdvCGrid.Cells[8, i]) <> '') and (Trim(AdvCGrid.Cells[9, i]) = 'Y') then
      begin
         UpdateQry(AdoQry);
         AdoQry.Parameters.ParamByName('ID').Value      := Trim(AdvCGrid.Cells[0, i]);
         AdoQry.Parameters.ParamByName('DTE').Value     := StringReplace(Trim(AdvCGrid.Cells[2, i]), '-', '', [rfReplaceAll]);
         AdoQry.Parameters.ParamByName('OT_STM').Value  := Trim(AdvCGrid.Cells[3, i]);     // 출근시간
         AdoQry.Parameters.ParamByName('OT_ETM').Value  := Trim(AdvCGrid.Cells[4, i]);     // 퇴근시간
         AdoQry.Parameters.ParamByName('OT_AMT').Value  := Trim(AdvCGrid.Cells[5, i]);
         AdoQry.Parameters.ParamByName('REM').Value     := Trim(AdvCGrid.Cells[10, i]);
         AdoQry.Parameters.ParamByName('EDIT_ID').Value := s_UserId;

         AdoQry.ExecSQL;
         Inc(iSavedData);
      end;
   end;
   if iSavedData <= 0 then
      MessageDlg('변경된 데이터가 없습니다.', mtInformation, [mbOk], 0)
   else begin
      MessageDlg(Format('%d건의 데이터가 변경되었습니다.', [iSavedData]), mtInformation, [mbOk], 0);
      BitBtn5Click(nil);
   end;

end;

procedure TGA5672S.AdvCGridEditChange(Sender: TObject; ACol, ARow: Integer;
  Value: String);
begin
   if AnsiCompareText(Trim(AdvCGrid.Cells[ACol, ARow]), Value) <> 0 then
      if AnsiCompareText(Trim(AdvCGrid.Cells[8, ARow]), 'Y')   <> 0 then
         AdvCGrid.Cells[8, ARow] := 'Y';
end;

procedure TGA5672S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGA5672S.SearchDataInMonth(aDate: TDate=0; aID: String='');
begin
   try
      Screen.Cursor := crHourGlass;
      if aDate <> 0 then
         dtMonth.Date := aDate;

      if Trim(aID) <> '' then
         edtName.Text := Trim(aID);

      AdvCGrid.ClearRows(1, AdvCGrid.RowCount-1);
      if SearchData(dtMonth.Date, Trim(edtName.Text), AdoQry) > 0 then
         FillData(AdoQry, AdvCGrid);
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5672S.BitBtn2Click(Sender: TObject);
begin
   SaveData;
end;

procedure TGA5672S.AdvCGridCellsChanged(Sender: TObject; R: TRect);
begin
   AdvCGrid.Cells[9, AdvCGrid.Row] := 'Y';
end;

procedure TGA5672S.AdvCGridCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
var
  Mode: HIMC;
begin
   CanEdit := False;

   if ACol in [5,7] then
      CanEdit := True;

   if (CanEdit) then begin
      Mode := ImmGetContext(advCGrid.Handle);
      ImmSetConversionStatus(Mode, IME_CMODE_HANGEUL, IME_SMODE_NONE);
   end;

end;

procedure TGA5672S.AdvCGridGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if (ACol = 7) then
   begin
      AEditor := edComboEdit ;

      if not GetCDList(advCGrid, '915') then
         MessageDlg('존재하지않는 사유입니다!!', mtInformation, [mbOK], 0);
   end;
end;

procedure TGA5672S.AdvCGridEditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
   tmpStr : string;
begin
   if (ACol = 7) and (AdvCGrid.Cells[7,ARow] <> '')  then
   begin
      if GetCDNMToCD(Trim(AdvCGrid.Cells[7,AdvCGrid.Row]), '915', tmpStr) then
         AdvCGrid.Cells[10, AdvCGrid.row] := tmpStr
      else begin
         MessageDlg('존재하지않는 사유입니다!!' + #13#10, mtInformation, [mbOk], 0);
         AdvCGrid.Cells[7, AdvCGrid.Row] := '';
         AdvCGrid.Col := ACol;
         exit;
      end;
   end;

end;

procedure TGA5672S.AdvCGridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (Sender is TAdvColumnGrid) then
    Exit;

  if Key >= 128 then begin
     if not TAdvColumnGrid(Sender).EditorMode then
        TAdvColumnGrid(Sender).EditorMode := True;
  end;
end;

function TGA5672S.GetCDList(advGrid: TAdvColumnGrid; CDGUBN: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   advGrid.ClearComboString;

   try
      with AdoQry do
      begin
         Close;
         SqL.Clear;
         SqL.Text := ' SELECT CODNAME, CCD,ISNULL(SORT, 0) SORT   '
                   + '   FROM CCCODEST                             '
                   + '  WHERE CODEGUBN = :CDGUBN                   '
                   + '    AND   ISNULL(YN,''Y'') =''Y''            '
                   + ' ORDER BY SORT                               ';

         Parameters.ParamByName('CDGUBN').Value := CDGUBN;
         Open;

         if AdoQry.RecordCount <= 0 then
            exit;

         Result := True;

         First;
         for i:=0 to AdoQry.RecordCount-1 do
         begin
            advGrid.AddComboString(AdoQry.Fields[0].AsString);
            Next;
         end;
   end
   except
   end;
end;

function TGA5672S.GetCDNMToCD(aCdNM, GUBN: String; var CD: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   CD := '';
   if (aCdNM = '') or (GUBN = '') then exit;

   try
      With AdoQry Do Begin
         Close;
         SQL.Clear;
         SQL.Add('SELECT CCD                           ');
         SQL.Add('  FROM CCCODEST                      ');
         SQL.Add(' WHERE CODNAME  = :CODNAME           ');
         SQL.Add('   AND CODEGUBN = :GUBN              ');

         Parameters.ParamByName('CODNAME').Value := aCdNM;
         Parameters.ParamByName('GUBN').Value    := GUBN;
         Open;

         if AdoQry.RecordCount <= 0 then exit;

         First;
         for i:=0 to AdoQry.RecordCount-1 do
         begin
            CD := FieldByName('CCD').AsString;
            Result := True;
         end;
      end;
   except
   end;
end;

procedure TGA5672S.DispOverTimeInfo(aID: String);
begin
   nedtTotOverTime.Value   := GetOverTime(aID);
   nedtExpectOverAmt.Value := GetOverAmt(aID);
end;

function TGA5672S.GetOverTime(aID: String): Integer;
begin
   Result := 0;
   try
      With AdoQry Do Begin
         Close;
         SQL.Clear;

         SQL.Add(' SELECT SUM(CONVERT(NUMERIC, ISNULL(RTRIM(OT_AMT), ''0''))) TOTAMT ');
         SQL.Add('   FROM GASPWRKTJ                                                  ');
         SQL.Add('  WHERE ID = :ID                                                   ');
         SQL.Add('    AND DESTMM = :DESTMM                                           ');

         Parameters.ParamByName('ID').Value  := aID;
         Parameters.ParamByName('DESTMM').Value := FormatDateTime('YYYYMM', dtMonth.Date);
         Open;

         if AdoQry.RecordCount <= 0 then exit;

         First;
         Result := FieldByName('TOTAMT').AsInteger;
      end;
   except
   end;
end;

function TGA5672S.fn_get_baiuja(ID, PY_DT: string): Integer;   // 배우자 가족수당 수량을 가져온다. 2007-01-18
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT COUNT(*) FROM  GBCAREFT                ');
            Sql.Add('  WHERE  ID = ' + Quotedstr(Trim(ID)) + '      ');
            Sql.Add('    AND REL_CD IN (''02'', ''07'')             ');
            Sql.Add('    AND FM_ALW_CLS = ''Y''                     ');
            Open;
            Result := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
               wADOQuery.Destroy;            
               Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;

function TGA5672S.fn_get_buyang_n(ID, PY_DT: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT COUNT(*) BCNT                                                                                     ' );
            Sql.Add('   FROM                                                                                                   ' );
            Sql.Add('       (                                                                                                  ' );
            Sql.Add('       SELECT A.REL_CD,                                                                                   ' );
            Sql.Add('              B.*,                                                                                        ' );
            Sql.Add('              CASE WHEN SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 5,4) < B.MONTH                          ' );
            Sql.Add('                        THEN DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4))-1       ' );
            Sql.Add('                        ELSE DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4)) END AGE ' );
            Sql.Add('                                                                                                          ' );
            Sql.Add('         FROM GBCAREFT A,                                                                                 ' );
            Sql.Add('             (                                                                                            ' );
            Sql.Add('                SELECT ID,                                                                                ' );
            Sql.Add('                       SSN,                                                                               ' );
            Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                               WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                               WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                                          ELSE ''19'' || SUBSTRING(SSN,1,2) END YY,       ' );
            Sql.Add('                       SUBSTRING(SSN,3,4) MONTH                                                           ' );
            Sql.Add('                                                                                                          ' );
            Sql.Add('                 FROM  GBCAREFT                                                                           ' );
            Sql.Add('                WHERE ID = ' + Quotedstr(Trim(ID)) + ' ) B                                            ' );
            Sql.Add('          WHERE A.ID = B.ID                                                                               ' );
            Sql.Add('            AND A.SSN = B.SSN                                                                             ' );
            Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                      ' );
            Sql.Add('        ) C                                                                                               ' );
            Sql.Add('   WHERE ((C.REL_CD = ''05'') AND C.AGE <= 20)                                                            ' );
            Sql.Add('      OR ((C.REL_CD IN (''03'', ''10'', ''12'')) AND C.AGE >= 60)                                         ' );
            Sql.Add('      OR ((C.REL_CD IN (''04'', ''11'', ''13'')) AND C.AGE >= 55)                                         ' );
            memo1.Text := sql.text;
            Open;
            Result := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;

function TGA5672S.fn_get_buyang_a_n(ID, PY_DT: string): String;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := '';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            Sql.Add(' SELECT COUNT(*) BCNT                                                                                     ' );
            Sql.Add('   FROM                                                                                                   ' );
            Sql.Add('       (                                                                                                  ' );
            Sql.Add('       SELECT A.REL_CD,                                                                                   ' );
            Sql.Add('              B.*,                                                                                        ' );
            Sql.Add('              CASE WHEN SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 5,4) < B.MONTH                          ' );
            Sql.Add('                        THEN DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4))-1       ' );
            Sql.Add('                        ELSE DATEDIFF(year, B.YY, SUBSTRING(' + Quotedstr(Trim(PY_DT)) + ', 1,4)) END AGE ' );
            Sql.Add('                                                                                                          ' );
            Sql.Add('         FROM GBCAREFT A,                                                                                 ' );
            Sql.Add('             (                                                                                            ' );
            Sql.Add('                SELECT ID,                                                                                ' );
            Sql.Add('                       SSN,                                                                               ' );
            Sql.Add('                       CASE SUBSTRING(SSN,7,1) WHEN ''3'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                               WHEN ''4'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                               WHEN ''7'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                               WHEN ''8'' THEN ''20'' || SUBSTRING(SSN,1,2)               ' );
            Sql.Add('                                                          ELSE ''19'' || SUBSTRING(SSN,1,2) END YY,       ' );
            Sql.Add('                       SUBSTRING(SSN,3,4) MONTH                                                           ' );
            Sql.Add('                                                                                                          ' );
            Sql.Add('                 FROM  GBCAREFT                                                                           ' );
            Sql.Add('                WHERE ID = ' + Quotedstr(Trim(ID)) + ' ) B                                                ' );
            Sql.Add('          WHERE A.ID = B.ID                                                                               ' );
            Sql.Add('            AND A.SSN = B.SSN                                                                             ' );
            Sql.Add('            AND A.FM_ALW_CLS = ''Y''                                                                      ' );
            Sql.Add('        ) C                                                                                               ' );
            Sql.Add('   WHERE C.REL_CD = ''05''                                                                                ' );
            Sql.Add('     AND C.AGE <= 20                                                                                      ' );

            memo1.Text := sql.text;
            Open;
            if Fields[0].AsInteger >= 3 then
               Result := '3';
        except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               Exit;
            end;
        end;
    end;
    wADOQuery.Destroy;
end;

function TGA5672S.fn_get_pynmmt_n(code1, code2: string): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
  wRc: Integer;
begin
   result := 0;

   if (Trim(code1) = '') or (Trim(code2) = '') then exit;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GADMCOS.ADOConn;

   with wADOQuery do
   begin
      try
         Sql.Clear;

         sSql := 'SELECT ITM_MN                       ' +
                 '  FROM GBPYNMMT                     ' +
                 ' WHERE ITM_LAR_CD = :tpm_ITM_LAR_CD ' +
                 '   AND ITM_SMA_CD = :tpm_ITM_SMA_CD ' +
                 '   AND USE_YN = ''Y''';

         Sql.Add(sSql);
         Parameters.ParamByName('tpm_ITM_LAR_CD').Value := code1;
         Parameters.ParamByName('tpm_ITM_SMA_CD').Value := code2;

         Open;
         Result := Fields[0].AsInteger;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            Exit;
         end;
      end;
   end;
   wADOQuery.Destroy;
end;


function TGA5672S.GetFamilyAmt(aID: String): Integer;
const
   MAX_FAMILY  = 5;
var
  sBaiuja, sBuyang : Integer;
  paydt: String;
begin
   Result := 0;
   paydt  := FormatDateTime('YYYYMM25', dtMonth.Date);
   sBaiuja := fn_get_baiuja(aID, paydt);
   if (sBaiuja > 0) then //*배우자이 1이상이면 */
   begin
      Result := fn_get_pynmmt_n('EK', '2');
      Result := (Result * sBaiuja);
   end;

   sBuyang := 0;
   sBuyang := sBuyang + fn_get_buyang_n(aID, paydt);
   if (sBuyang > 0) then //*부양가족이 1이상이면 */
   begin
      Result := Result + (fn_get_pynmmt_n('EK', '1') * sBuyang);
   end;

   // 자녀가 3인 이상일 경우 추가 공제
   Result := Result + fn_get_pynmmt_n('EK', fn_get_buyang_a_n(aID, paydt));
end;

function TGA5672S.GetOverAmt(aID: String): Integer;
const
// 2010.01.01 변경
//   WORKINGTIMEMONTH = 209;
   WORKINGTIMEMONTH = 184;
////////////
   OVERRATE = 1.5;
var
   TotSal: Integer;
begin
   Result := 0;
   try
      With AdoQry Do Begin
         Close;
         SQL.Clear;

         SQL.Add(' SELECT a.ID,                                              ');
         SQL.Add('        a.NORMAL_SAL,                                      ');
         SQL.Add('        c.ITM_MN     DUTYAMT,                              ');
         SQL.Add('        d.ITM_MN     OTH5AMT,                              ');
         SQL.Add('        ISNULL(RTRIM(e.INTERN_YN), ''N'')     INTERN_YN,   ');
         SQL.Add('        ISNULL(b.BBNS_ALW, 0)                 BBNS_ALW     ');
         SQL.Add('                                                           ');
         SQL.Add('   FROM GBMOSALTJ_FIX a,                                   ');
         SQL.Add('        GBSALBCT      b,                                   ');
         SQL.Add('        GBPYNMMT      c,                                   ');
         SQL.Add('        GBPYNMMT      d,                                   ');
         SQL.Add('        GAINSAMT      e                                    ');
         SQL.Add('  WHERE a.YR = (SELECT MAX(YR)                             ');
         SQL.Add('                FROM GBMOSALTJ_FIX                         ');
         SQL.Add('               WHERE ID = a.ID)                            ');
         SQL.Add('    AND a.ID = :ID                                         ');
         SQL.Add('    AND a.ID = b.ID                                        ');
         SQL.Add('    AND c.ITM_LAR_CD = ''SC''                              ');
         SQL.Add('    AND d.ITM_LAR_CD = ''SW''                              ');
         SQL.Add('    AND b.DUTY_ALWCD *= c.ITM_SMA_CD                       ');
         SQL.Add('    AND b.OTH5_ALWCD *= d.ITM_SMA_CD                       ');
         SQL.Add('    AND a.ID = e.ID                                        ');

         Parameters.ParamByName('ID').Value  := aID;
         Open;

         if RecordCount <= 0 then exit;

         First;
         TotSal := 0;
         TotSal := AdoQry.FieldByName('NORMAL_SAL').AsInteger +
                   AdoQry.FieldByName('OTH5AMT').AsInteger    ;
// 2010.03.23 상여수당추가
{
         TotSal := AdoQry.FieldByName('NORMAL_SAL').AsInteger +
                   AdoQry.FieldByName('OTH5AMT').AsInteger    ;
}
         TotSal := AdoQry.FieldByName('NORMAL_SAL').AsInteger +
                   AdoQry.FieldByName('OTH5AMT').AsInteger    +
                   AdoQry.FieldByName('BBNS_ALW').AsInteger   ;

//////////

// 인턴일경우 기본급에 80% = (월봉 + 장애인진료수당)
         if AnsiCompareText(Trim(AdoQry.FieldByName('INTERN_YN').AsString), 'Y') = 0 then
            TotSal := Trunc(TotSal * 0.8 * 0.1) * 10;       // CEIL

         TotSal := TotSal +  GetFamilyAmt(aID)
                          +  AdoQry.FieldByName('DUTYAMT').AsInteger;

         Result := Trunc((TotSal * OVERRATE / WORKINGTIMEMONTH) * nedtTotOverTime.Value * 0.1) * 10;

//// 2010.01.01 제한사항 없다함... 인사규졍 변경!!!
         // 시간외 수당은 본봉의 50%로를 넘지 않도록.. 넘을 경우는 본봉의 50%로로 산정함.
//         if ((Trunc(TotSal / 2 * 0.1) * 10) < Result) then
//            Result := (Trunc(TotSal / 2 * 0.1) * 10);
/////////////////////////
      end;
   except
   end;

end;

function TGA5672S.RtnRowIdx(aDate, ID: String): Integer;
var
  i: Integer;
  tmpDte: String;
begin
   Result := -1;
   tmpDte := InsertBar(aDate);
   for i:=1 to AdvCGrid.RowCount-1 do
   begin
      if (AnsiCompareText(Trim(tmpDte), Trim(AdvCGrid.Cells[2,i])) = 0) and
         (AnsiCompareText(Trim(ID), Trim(AdvCGrid.Cells[0,i])) = 0) then
      begin
         Result := i;
         exit;
      end;
   end;
end;

procedure TGA5672S.GetPaperApp(aMonth: String);
const
//  bSDay = '21';
//  cEDAy = '20';
// 2010. 02. 01 기준일변경
  bSDay = '16';
  cEDAy = '15';
var
  i: Integer;
  rIdx: Integer;
begin
   with AdoQry do
   Begin
      Close;
      SQL.Clear;

      SQL.Add('SELECT A.ID,                         ');
      SQL.Add('       A.DTE,                        ');
      SQL.Add('       A.OT_AMT                      ');
      SQL.Add('  FROM GASPWRKTP A,                  ');
      SQL.Add('       GAINSAMT  B                   ');
      SQL.Add(' WHERE A.ID = B.ID                   ');
      SQL.Add('   AND DTE BETWEEN :SDTE AND :EDTE   ');

      Parameters.ParamByName('SDTE').Value  := FormatDateTime('YYYYMMDD',IncMonth(StrToDate2(aMonth + bSDay),-1));
      Parameters.ParamByName('EDTE').Value  := aMonth + cEDay;

      if Trim(edtName.Text) <> '' then
      begin
         SQL.Add('   AND (A.ID = :ID OR B.NM = :NM)    ');
         Parameters.ParamByName('ID').Value    := Trim(edtName.Text);
         Parameters.ParamByName('NM').Value    := Trim(edtName.Text);
      end;


      Open;

      if RecordCount <= 0 then exit;

      First;

      for i:=0 to RecordCount-1 do
      begin
         rIdx := RtnRowIdx(Trim(FieldByName('DTE').asString), Trim(FieldByName('ID').asString));
         if rIdx > 0 then
            AdvCGrid.Cells[6, ridx] := Trim(FieldByName('OT_AMT').AsString);

         Next;
      end;
   end;
end;

procedure TGA5672S.AdvCGridGetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if AdvCGrid.ColWidths[6] <= 0 then
      exit;
   if StrToIntDef(Trim(AdvCGrid.Cells[5, ARow]),0) <>
      StrToIntDef(Trim(AdvCGrid.Cells[6, ARow]),0) then
      ABrush.Color := $00DDE8FF
   else
      ABrush.Color := clWindow;


   if Trim(AdvCGrid.Cells[9, ARow]) = 'Y' then
      AFont.Style := AFont.Style + [fsBold]
   else
      AFont.Style := AFont.Style - [fsBold];
end;

procedure TGA5672S.BitBtn5Click(Sender: TObject);
begin
   SearchDataInMonth(0);
end;

procedure TGA5672S.bb_OpenPageClick(Sender: TObject);
begin
   GetPaperApp(FormatDateTime('YYYYMM', dtMonth.Date));
end;

procedure TGA5672S.BitBtn1Click(Sender: TObject);
begin
   if (AdvCGrid.RowCount = 2 ) and (Trim(AdvCGrid.Cells[0,1]) = '') then
   begin
      MessageDlg('변환할 데이터가 없습니다.', mtWarning, [mbOK], 0);
      exit;
   end;

   GridToExcel1(AdvCGrid);

end;

end.


