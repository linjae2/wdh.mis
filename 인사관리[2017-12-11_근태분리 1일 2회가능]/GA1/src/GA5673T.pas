unit GA5673T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls, RzTabs, StdCtrls,
  Buttons, AdvCombo, ColCombo, ComCtrls, DB, ADODB, NumEdit, Mask, TimeEdit;

type
  TGA5673S = class(TForm)
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    TabSheet2: TRzTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtFDate: TDateTimePicker;
    dtTDate: TDateTimePicker;
    cb_deptcd: TColumnComboBox;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    AdoQry: TADOQuery;
    Label4: TLabel;
    edtID: TEdit;
    Bevel1: TBevel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Panel3: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Bevel2: TBevel;
    Label21: TLabel;
    lblPerInfo: TLabel;
    Label23: TLabel;
    edteID: TEdit;
    edteNM: TEdit;
    edteSSN: TEdit;
    edtEDeptNM: TEdit;
    edteJobNM: TEdit;
    edtePorskNM: TEdit;
    edteIndte: TEdit;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    Bevel3: TBevel;
    lbl_FTitle: TLabel;
    edt_FId: TEdit;
    bbt_FID: TBitBtn;
    Bevel4: TBevel;
    lbl_Msg_A: TLabel;
    stDate: TDateTimePicker;
    tsedt: TTimeEdit;
    teedt: TTimeEdit;
    Label15: TLabel;
    Label16: TLabel;
    mmRem: TMemo;
    nedtTime: TNumEdit;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure bbt_FIDClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure edt_FIdKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitCombo(aCombo: TColumnComboBox);

    procedure SetQry(aQry: TAdoQuery;  SDate, EDate, DeptCD, ID: String);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    function  GetComboCD(aCombo: TColumnComboBox): String;

    procedure InitEditControl(Mode: Integer);    // '0': 추가, '1': 수정
    procedure InitEditControl_S(IsVisible: Boolean);
    procedure ClearControl;
    procedure SetEmpInfo(ID, NM, SSN, DEPTNM, JOBNM, POSRK, IN_HOSPI_DT: String);
    procedure SetWRKTPInfo(DTE, STM, ETM, CTM, REM: String);
    function  SetQry_Emp(ID: String; aQry: TAdoQuery): Boolean;

    procedure SetQry_WRKTP(ID, DTE: String; aQry: TAdoQuery);

    procedure Delete_WRKTP(ID, DTE: String; aQry: TAdoQuery);

    procedure SaveData(aQry: TAdoQuery);

    function  IsVaidData: Boolean;


  public
    { Public declarations }
  end;

var
  GA5673S: TGA5673S;

implementation

uses GADMCOT, mUtils, Math;

{$R *.dfm}

procedure TGA5673S.InitCombo(aCombo: TColumnComboBox);
var
  i: Integer;
begin
   aCombo.ItemIndex := -1;

   aCombo.ComboItems.Clear;

   with aCombo.ComboItems.Add do
   begin
      Strings.Add('- 전체 -');
      Strings.Add('00');
   end;

   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT DEPT_CD, DEPT_NM           '
                + '   FROM CCDEPART                   '
                + '  WHERE GA_YN IS NOT NULL          '
                + '  ORDER BY CONVERT(INT,GA_YN),SEQ1 ';
      Open;

      if RecordCount < 1 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;
   aCombo.ItemIndex := 0;
end;

procedure TGA5673S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGA5673S.InitControl;
var
  i: Integer;
begin
   InitGrid(AdvColumnGrid1);

   InitCombo(cb_deptcd);
   dtFDate.Date := StrToDate(Get_SYS_DATE);
   dtTDate.Date := StrToDate(Get_SYS_DATE);

   edtID.Text   := '';

   for i:=0 to RzPageControl1.PageCount-1 do
      RzPageControl1.Pages[i].TabVisible := False;

   RzPageControl1.ActivePageIndex := 0;
end;

procedure TGA5673S.SetQry(aQry: TAdoQuery; SDate, EDate, DeptCD, ID: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                  ');
      Sql.Add('        B.NM,                                                  ');
      Sql.Add('        A.DTE,                                                 ');
      Sql.Add('        B.COST_UNT_CD,                                         ');
      Sql.Add('        C.DEPT_NM,                                             ');
      Sql.Add('        A.OT_STM,                                              ');
      Sql.Add('        A.OT_ETM,                                              ');
      Sql.Add('        A.OT_AMT,                                              ');
      Sql.Add('        A.REM                                                  ');
      Sql.Add('   FROM GASPWRKTP A,                                           ');
      Sql.Add('        GAINSAMT  B,                                           ');
      Sql.Add('        CCDEPART  C                                            ');
      Sql.Add('  WHERE A.ID = B.ID                                            ');
      Sql.Add('    AND B.COST_UNT_CD = C.DEPT_CD                              ');
      Sql.Add('    AND A.DTE BETWEEN :SDATE AND :EDATE                        ');
      Sql.Add('    AND B.COST_UNT_CD = ISNULL(RTRIM(:DEST_CD), B.COST_UNT_CD) ');

      Parameters.ParamByName('SDATE').Value   := Trim(SDate);
      Parameters.ParamByName('EDATE').Value   := Trim(EDate);
      Parameters.ParamByName('DEST_CD').Value := Trim(DeptCD);

      if Trim(ID) <> '' then
      begin
         Sql.Add('    AND ( A.ID LIKE :ID OR B.NM LIKE :NM )   ');
         Parameters.ParamByName('ID').Value   := Trim(ID);
         Parameters.ParamByName('NM').Value   := Trim(ID);
      end;

      Open;
   end;

end;

procedure TGA5673S.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;
   with aQry do
   begin
      aGrid.RowCount := aQry.RecordCount + 1;

      First;                                                            
                                                                        
      for i:=0 to RecordCount-1 do                                      
      begin
         aGrid.Cells[0, i+1] := InsertBar(Trim(FieldByName('DTE').AsString));
         aGrid.Cells[1, i+1] := Trim(FieldByName('ID').AsString);
         aGrid.Cells[2, i+1] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[3, i+1] := Trim(FieldByName('DEPT_NM').AsString);
         aGrid.Cells[4, i+1] := Trim(FieldByName('OT_STM').AsString);
         aGrid.Cells[5, i+1] := Trim(FieldByName('OT_ETM').AsString);
         aGrid.Cells[6, i+1] := Trim(FieldByName('OT_AMT').AsString);
         aGrid.Cells[7, i+1] := Trim(FieldByName('REM').AsString);
         aGrid.Cells[8, i+1] := Trim(FieldByName('COST_UNT_CD').AsString);

         Next;
      end;
   end;
end;

function  TGA5673S.GetComboCD(aCombo: TColumnComboBox): String;
begin
   Result := '';
   if aCombo.ItemIndex < 1 then exit;
   Result := Trim(aCombo.ColumnItems[aCombo.ItemIndex, 1]);
end;

procedure TGA5673S.InitEditControl(Mode: Integer);    // '0': 추가, '1': 수정
begin
   ClearControl;

   if Mode = 0 then
      lblPerInfo.Caption := '추가하실 정보를 입력하신 후 저장 버튼을 누르세요.'
   else
      lblPerInfo.Caption := '변경하실 정보를 수정하신 후 저장 버튼을 누르세요.';

   lbl_Msg_A.Visible  := (Mode = 0);
   lbl_FTitle.Visible := (Mode = 0);
   edt_FId.Visible    := (Mode = 0);
   bbt_FID.Visible    := (Mode = 0);

   stDate.Enabled     := False;

   if stDate.Enabled then
      stDate.Color := clWindow
   else
      stDate.Color := clInfoBk;

   InitEditControl_S(False);

   if Mode = 1 then
   begin
      SetQry_Emp(Trim(AdvColumnGrid1.Cells[1, AdvColumnGrid1.Row]), AdoQry);
      SetQry_WRKTP(Trim(AdvColumnGrid1.Cells[1, AdvColumnGrid1.Row]),
                   DeleteBar(Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row])),
                   AdoQry);
      InitEditControl_S(True);
   end;
end;

procedure TGA5673S.InitEditControl_S(IsVisible: Boolean);
var
  Color: TColor;
begin
   if IsVisible then
      Color := clWhite
   else
      Color := clInfoBk;

   tsedt.Enabled      := IsVisible;
   teedt.Enabled      := IsVisible;
   nedtTime.ReadOnly  := not IsVisible;
   mmRem.ReadOnly     := not IsVisible;

   tsedt.Color        := Color;
   teedt.Color        := Color;
   nedtTime.Color     := Color;
   mmRem.Color        := Color;
end;

procedure TGA5673S.ClearControl;
begin
   edt_FID.Text     := '';
   edteID.Text      := '';
   edteNM.Text      := '';
   edteSSN.Text     := '';
   edtEDeptNM.Text  := '';
   edteJobNM.Text   := '';
   edtePorskNM.Text := '';
   edteIndte.Text   := '';
   stDate.Date      := StrToDate(Get_SYS_DATE);
   tsedt.Clear;
   teedt.Clear;
   nedtTime.Value := 0;
   mmRem.Clear;
end;

procedure TGA5673S.SetEmpInfo(ID, NM, SSN, DEPTNM, JOBNM, POSRK, IN_HOSPI_DT: String);
begin
   edteID.Text      := Trim(ID);
   edteNM.Text      := Trim(NM);
   edteSSN.Text     := Copy(Trim(SSN),1,6)+'-'+Copy(Trim(SSN),7,7);
   edtEDeptNM.Text  := Trim(DEPTNM);
   edteJobNM.Text   := Trim(JOBNM);
   edtePorskNM.Text := Trim(POSRK);
   edteIndte.Text   := InsertBar(Trim(IN_HOSPI_DT));
end;

procedure TGA5673S.SetWRKTPInfo(DTE, STM, ETM, CTM, REM: String);
begin
   if Trim(DTE) = '' then
      exit;

   stDate.Date := StrToDate2(DTE);
   tsedt.Text  := Trim(STM);
   teedt.Text  := Trim(ETM);
   nedtTime.Value   := StrToIntDef(Trim(CTM),0);
   mmRem.Lines.Text := Trim(REM);

end;

function TGA5673S.SetQry_Emp(ID: String; aQry: TAdoQuery): Boolean;
begin
   Result := False;
   if Trim(ID) = '' then
   begin
      SetEmpInfo('','','','','','','');
      exit;
   end;

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                           ');
      Sql.Add('        A.NM,                           ');
      Sql.Add('        A.SSN,                          ');
      Sql.Add('        A.COST_UNT_CD,                  ');
      Sql.Add('        D.DEPT_NM,                      ');
      Sql.Add('        A.JOBTYPE_CD,                   ');
      Sql.Add('        B.CODNAME    JOBYPE_NM,         ');
      Sql.Add('        A.POSRK_CD,                     ');
      Sql.Add('        C.CODNAME    POSRK_NM,          ');
      Sql.Add('        A.IN_DTE                        ');
      Sql.Add('   FROM GAINSAMT A,                     ');
      Sql.Add('        (SELECT CCD, CODNAME            ');
      Sql.Add('           FROM CCCODEST                ');
      Sql.Add('          WHERE CODEGUBN = ''005'') B,  ');
      Sql.Add('        (SELECT CCD, CODNAME            ');
      Sql.Add('           FROM CCCODEST                ');
      Sql.Add('          WHERE CODEGUBN = ''008'') C,  ');
      Sql.Add('        (SELECT DEPT_CD, DEPT_NM        ');
      Sql.Add('           FROM CCDEPART        ) D     ');
      Sql.Add('  WHERE A.JOBTYPE_CD  *= B.CCD          ');
      Sql.Add('    AND A.POSRK_CD    *= C.CCD          ');
      Sql.Add('    AND A.COST_UNT_CD *= D.DEPT_CD      ');
      Sql.Add('    AND (A.ID = :ID OR A.NM = :NM)      ');

      Parameters.ParamByName('ID').Value := ID;
      Parameters.ParamByName('NM').Value := ID;      
      Open;

      if RecordCount < 1 then
      begin
         SetEmpInfo('','','','','','','');
         exit;
      end;

      SetEmpInfo(Trim(FieldByName('ID').AsString),
                 Trim(FieldByName('NM').AsString),
                 Trim(FieldByName('SSN').AsString),
                 Trim(FieldByName('DEPT_NM').AsString),
                 Trim(FieldByName('JOBYPE_NM').AsString),
                 Trim(FieldByName('POSRK_NM').AsString),
                 Trim(FieldByName('IN_DTE').AsString));
      Result := True;
   end;
end;

procedure TGA5673S.SetQry_WRKTP(ID, DTE: String; aQry: TAdoQuery);
begin
   if Trim(ID) = '' then
   begin
      SetWRKTPInfo(Get_SYS_DATE,'','','','');
      exit;
   end;

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT ID,         ');
      Sql.Add('        DTE,        ');
      Sql.Add('        OT_AMT,     ');
      Sql.Add('        OT_STM,     ');
      Sql.Add('        OT_ETM,     ');
      Sql.Add('        REM         ');
      Sql.Add('   FROM GASPWRKTP   ');
      Sql.Add('  WHERE ID  = :ID   ');
      Sql.Add('    AND DTE = :DTE  ');

      Parameters.ParamByName('ID').Value  := ID;
      Parameters.ParamByName('DTE').Value := DTE;
      Open;

      if RecordCount < 1 then
      begin
         SetWRKTPInfo(Get_SYS_DATE,'','','','');
         exit;
      end;

      SetWRKTPInfo(Trim(FieldByName('DTE').AsString),
                   Trim(FieldByName('OT_STM').AsString),
                   Trim(FieldByName('OT_ETM').AsString),
                   Trim(FieldByName('OT_AMT').AsString),
                   Trim(FieldByName('REM').AsString));
   end;

end;

procedure TGA5673S.Delete_WRKTP(ID, DTE: String; aQry: TAdoQuery);
begin
   with aQry do
   begin
      try
         Close;
         Sql.Clear;
         Sql.Add('DELETE FROM GASPWRKTP WHERE ID = :ID AND DTE = :DTE ');

         Parameters.ParamByName('ID').Value  := Trim(ID);
         Parameters.ParamByName('DTE').Value := Trim(DTE);

         ExecSQL;
      except
         on E: Exception do
         begin
            MessageDlg('삭제에 실패했습니다. 관리자에게 문의하세요.', mtError, [mbOk], 0);
            exit;
         end;
      end;
      MessageDlg('요청하신 데이터가 삭제되었습니다.', mtInformation, [mbOK], 0);
   end;
end;

procedure TGA5673S.SaveData(aQry: TAdoQuery);
var
  ID,
  DTE,
  OT_AMT,
  OT_STM,
  OT_ETM,
  REM    : String;
begin
   if not IsVaidData then
      exit;

   ID      := Trim(edteID.Text);
   DTE     := FormatDateTime('YYYYMMDD', stDate.Date);
   OT_AMT  := IntToStr(Trunc(nedtTime.Value));
   OT_STM  := Trim(tsedt.Text);
   OT_ETM  := Trim(teedt.Text);
   REM     := Trim(mmRem.Text);

   with aQry do
   begin
      try
         Close;
         Sql.Clear;
         Sql.Add(' IF NOT EXISTS (                                                ');
         Sql.Add('    SELECT ID                                                   ');
         Sql.Add('      FROM GASPWRKTP                                            ');
         Sql.Add('     WHERE ID  = ''' + Trim(ID)     + '''                       ');
         Sql.Add('       AND DTE = ''' + Trim(DTE)    + ''' )                     ');
         Sql.Add(' BEGIN                                                          ');
         Sql.Add(' 	INSERT INTO GASPWRKTP (ID,                                    ');
         Sql.Add(' 	                       DTE,                                   ');
         Sql.Add(' 	                       OT_AMT,                                ');
         Sql.Add(' 	                       OT_STM,                                ');
         Sql.Add(' 	                       OT_ETM,                                ');
         Sql.Add(' 	                       REM,                                   ');
         Sql.Add(' 	                       EDIT_DTE,                              ');
         Sql.Add(' 	                       EDIT_ID )                              ');
         Sql.Add(' 	             VALUES   (''' + Trim(ID)     + ''',              ');
         Sql.Add(' 	                       ''' + Trim(DTE)    + ''',              ');
         Sql.Add(' 	                       ''' + Trim(OT_AMT) + ''',              ');
         Sql.Add(' 	                       ''' + Trim(OT_STM) + ''',              ');
         Sql.Add(' 	                       ''' + Trim(OT_ETM) + ''',              ');
         Sql.Add(' 	                       ''' + Trim(REM)    + ''',              ');
         Sql.Add(' 	                       CONVERT(VARCHAR(10), GETDATE(), 112),  ');
         Sql.Add(' 	                       ''' + Trim(s_UserId)    + ''')         ');
         Sql.Add('    RETURN                                                      ');
         Sql.Add(' END                                                            ');
         Sql.Add(' ELSE BEGIN                                                     ');
         Sql.Add('    UPDATE GASPWRKTP SET                                        ');
         Sql.Add('      OT_AMT   = ''' + Trim(OT_AMT)      + ''',                 ');
         Sql.Add('      OT_STM   = ''' + Trim(OT_STM)      + ''',                 ');
         Sql.Add('      OT_ETM   = ''' + Trim(OT_ETM)      + ''',                 ');
         Sql.Add('      REM      = ''' + Trim(REM)         + ''',                 ');
         Sql.Add('      EDIT_DTE = CONVERT(VARCHAR(10), GETDATE(), 112) ,         ');
         Sql.Add('      EDIT_ID  = ''' + Trim(s_UserId)    + '''                  ');
         Sql.Add('    WHERE ID  = '''  + Trim(ID)          + '''                  ');
         Sql.Add('      AND DTE = '''  + Trim(DTE)         + '''                  ');
         Sql.Add('    RETURN                                                      ');
         Sql.Add(' END                                                            ');

         ExecSQL;

      except
        on E: Exception do
        begin
           MessageDlg('저장하는데 오류가 생겼습니다. 관리자에게 문의하세요.', mtError, [mbOk], 0);
           exit;
        end;
      end;

      MessageDlg('요청하신 데이터가 저장되었습니다. ', mtInformation, [mbOk], 0);
   end;
end;

function  TGA5673S.IsVaidData: Boolean;
begin
   Result := False;
   if Trim(edteID.Text) = '' then
   begin
      MessageDlg('사원번호/이름을 조회 후 데이터를 저장하시기 바랍니다.', mtWarning, [mbOk], 0);
      if edt_FID.CanFocus then edt_FID.SetFocus;
      exit;
   end;

   if Trim(tsedt.Text) = ':' then
   begin
      MessageDlg('시작시간을 입력하세요', mtWarning, [mbOk], 0);
      if tsedt.CanFocus then tsedt.SetFocus;
      exit;
   end;

   if Trim(teedt.Text) = ':' then
   begin
      MessageDlg('종료시간을 입력하세요', mtWarning, [mbOk], 0);
      if teedt.CanFocus then teedt.SetFocus;
      exit;
   end;

   if nedtTime.Value <= 0 then
   begin
      MessageDlg('산정시간을 입력하세요', mtWarning, [mbOk], 0);
      if nedtTime.CanFocus then nedtTime.SetFocus;
      exit;
   end;
   Result := True;
end;

procedure TGA5673S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5673S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5673S := nil;
   Action := caFree;
end;

procedure TGA5673S.bbt_findClick(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry(AdoQry,
          DateToStr2(dtFDate.Date),
          DateToStr2(dtTDate.Date),
          GetComboCD(cb_deptcd),
          Trim(edtID.Text));
   DispGrid(AdoQry, AdvColumnGrid1);
end;

procedure TGA5673S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5673S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
end;

procedure TGA5673S.bbt_FIDClick(Sender: TObject);
var
  bTmp: Boolean;
begin
   bTmp := SetQry_Emp(Trim(edt_FID.Text), AdoQry);
   InitEditControl_S(bTmp);
   stDate.Enabled := bTmp;

   if stDate.Enabled then
      stDate.Color := clWhite
   else
      stDate.Color := clInfoBk;
end;

procedure TGA5673S.BitBtn2Click(Sender: TObject);
begin
   if (Trim(AdvColumnGrid1.Cells[0,AdvColumnGrid1.Row]) = '') or
      (Trim(AdvColumnGrid1.Cells[1,AdvColumnGrid1.Row]) = '') then
   begin
      MessageDlg('삭제할 내역이 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;
   if MessageDlg(Format('%s 날짜의 %s(%s)사원의 초과근무내역을 삭제하시겠습니까?',[Trim(AdvColumnGrid1.Cells[0,AdvColumnGrid1.Row]),
                                                                                   Trim(AdvColumnGrid1.Cells[2,AdvColumnGrid1.Row]),
                                                                                   Trim(AdvColumnGrid1.Cells[1,AdvColumnGrid1.Row])]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;
   Delete_WRKTP(Trim(AdvColumnGrid1.Cells[1,AdvColumnGrid1.Row]),
                DeleteBar(Trim(AdvColumnGrid1.Cells[0,AdvColumnGrid1.Row])),
                AdoQry);
                
   bbt_findClick(nil);

end;

procedure TGA5673S.BitBtn1Click(Sender: TObject);
begin
   InitEditControl((Sender as TBitBtn).Tag);
   RzPageControl1.ActivePageIndex := 1;
end;

procedure TGA5673S.BitBtn5Click(Sender: TObject);
begin
   RzPageControl1.ActivePageIndex := 0;
   bbt_findClick(nil);
end;

procedure TGA5673S.BitBtn4Click(Sender: TObject);
begin
   SaveData(AdoQry);
   RzPageControl1.ActivePageIndex := 0;
   bbt_findClick(nil);

end;

procedure TGA5673S.BitBtn3Click(Sender: TObject);
begin
   if (Trim(AdvColumnGrid1.Cells[0,AdvColumnGrid1.Row]) = '') or
      (Trim(AdvColumnGrid1.Cells[1,AdvColumnGrid1.Row]) = '') then
   begin
      MessageDlg('수정할 내역이 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;
   InitEditControl((Sender as TBitBtn).Tag);
   RzPageControl1.ActivePageIndex := 1;
end;

procedure TGA5673S.edt_FIdKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(edt_FId.Text)) = 0 then
      begin
         ShowMessage('개인번호또는 성명을 입력하세요 !');
         Exit;
      end;
      bbt_FIDClick(Sender);
   end;

end;

end.
