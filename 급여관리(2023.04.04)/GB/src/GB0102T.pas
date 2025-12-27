unit GB0102T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  ExtCtrls, DB, ADODB, AdvCombo, ColCombo, ComObj{, AdvGridExcel};

type
  TGB0102S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    Label1: TLabel;
    Label2: TLabel;
    edtID: TEdit;
    dtSdate: TDateTimePicker;
    lb_1: TLabel;
    dtEdate: TDateTimePicker;
    chkInRetire: TCheckBox;
    BitBtn6: TBitBtn;
    BitBtn5: TBitBtn;
    chkInDte: TCheckBox;
    Image1: TImage;
    CdSet1: TADOQuery;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    Label3: TLabel;
    edteID: TEdit;
    Label4: TLabel;
    edteNM: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    edteSSN: TEdit;
    Label7: TLabel;
    edtEDeptNM: TEdit;
    Label8: TLabel;
    edteJobNM: TEdit;
    Label9: TLabel;
    edtePorskNM: TEdit;
    Label10: TLabel;
    edteIndte: TEdit;
    Label11: TLabel;
    edteretdte: TEdit;
    ccbBank1: TColumnComboBox;
    Label12: TLabel;
    edtAccNo1: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    ccbBank2: TColumnComboBox;
    Label15: TLabel;
    edtAccNo2: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel4: TPanel;
    bbt_ToExcel: TBitBtn;
    lblPerInfo: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure chkInDteClick(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure ccbBank1Change(Sender: TObject);
    procedure ccbBank2Change(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure AdvColumnGrid1DblClick(Sender: TObject);
    procedure bbt_ToExcelClick(Sender: TObject);
  private
    { Private declarations }
    function  GetSysDate: String;
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure SetChkBoxIndte(aValue: Boolean);
    procedure SetQry(aQry: TAdoQuery);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure ClearPerInfo;
    procedure InitCombo(aCombo: TColumnComboBox);
    procedure SetQryPerInfo(ID: String);
    procedure DispperInfo(aQry: TAdoQuery);
    function UpdateInfo: Boolean;
    procedure SetAccControl(aValue: Boolean; aEdit: TEdit );

    procedure SetComboValue(aCombo: TColumnComboBox; aStr: String);
    procedure ComBoxToValue(aCombo: TColumnComboBox; var BankCD, AccNo: String);

  public
    { Public declarations }
  end;

var
  GB0102S: TGB0102S;

implementation

uses
   mUtils, GBDMT, Math, GASPLHT;

{$R *.dfm}

procedure TGB0102S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB0102S := nil;
   Action := caFree;
end;

function TGB0102S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGB0102S.InitControl;
begin
   edtID.Text := '';
   dtSDate.Date := StrToDate2(GetSysDate);
   dtEDate.Date := StrToDate2(GetSysDate);
   chkInRetire.Checked := False;
   chkInDte.Checked    := False;
   SetChkBoxIndte(chkIndte.Checked);
   InitGrid(AdvColumnGrid1);
   InitCombo(ccbBank1);
   InitCombo(ccbBank2);

   TabSheet1.TabVisible := False;
   TabSheet2.TabVisible := False;
   PageControl1.ActivePageIndex := 0;
   if edtID.CanFocus then edtID.SetFocus;
end;

procedure TGB0102S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.Row := 1;
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.RowCount := 2;
end;

procedure TGB0102S.SetChkBoxIndte(aValue: Boolean);
begin
   dtSdate.Enabled := aValue;
   dtEdate.Enabled := aValue;
end;

procedure TGB0102S.SetQry(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT A.ID,                       ');
      SQL.Add('       A.NM,                       ');
      SQL.Add('       A.SSN,                      ');
      SQL.Add('       A.JOBTYPE1_CD,              ');
      SQL.Add('       E.CODNAME        JOBNM,     ');
      SQL.Add('       A.POSRK_CD,                 ');
      SQL.Add('       F.CODNAME        POSRKNM,   ');
      SQL.Add('       A.COST_UNT_CD,              ');
      SQL.Add('       G.DEPT_NM,                  ');
      SQL.Add('       A.IN_HOSPI_DT,              ');
      SQL.Add('       A.RET_DT,                   ');
      SQL.Add('       A.PY_BNK_CD1,               ');
      SQL.Add('       A.PY_BOOK_1,                ');
      SQL.Add('       C.KOR_NM         PYBANKNM1, ');
      SQL.Add('       A.PY_BNK_CD2,               ');
      SQL.Add('       A.PY_BOOK_2,                ');
      SQL.Add('       D.KOR_NM         PYBANKNM2  ');
      SQL.Add('  FROM GBSALBCT A,                 ');
      SQL.Add('       GBCCODET C,                 ');
      SQL.Add('       GBCCODET D,                 ');
      SQL.Add('       CCCODEST E,                 ');
      SQL.Add('       CCCODEST F,                 ');
      SQL.Add('       CCDEPART G                  ');
      SQL.Add(' WHERE                             ');
      SQL.Add('       C.LARGRP_CD  = ''C''        ');
      SQL.Add('   AND D.LARGRP_CD  = ''C''        ');
      SQL.Add('   AND A.PY_BNK_CD1 *= C.SMAGRP_CD ');
      SQL.Add('   AND A.PY_BNK_CD2 *= D.SMAGRP_CD ');
      SQL.Add('   AND E.CODEGUBN = ''005''        ');
      SQL.Add('   AND F.CODEGUBN = ''007''        ');
      SQL.Add('   AND A.JOBTYPE1_CD *= E.CCD      ');
      SQL.Add('   AND A.POSRK_CD    *= F.CCD      ');
      SQL.Add('   AND A.COST_UNT_CD *= G.DEPT_CD  ');

      if not chkInRetire.Checked then
         SQL.Add('   AND RTRIM(A.RET_DT) IS NULL  ');

      if chkInDte.Checked then
      begin
         SQL.Add('   AND A.IN_HOSPI_DT BETWEEN :INSDTE AND :INEDTE ');
         Parameters.ParamByName('INSDTE').Value  := DateToStr2(dtSdate.Date);
         Parameters.ParamByName('INEDTE').Value := DateToStr2(dtEdate.Date);
      end;

      if Trim(edtID.Text) <> '' then
      begin
         SQL.Add('   AND (A.ID = :ID OR A.NM = :NM) ');
         Parameters.ParamByName('ID').Value := Trim(edtID.Text);
         Parameters.ParamByName('NM').Value := Trim(edtID.Text);
      end;

      Open;

   end;
end;

function InsertChar(aStr: String; InIdx: Integer; IncludeStr: String): String;
begin
   Result := '';
   if (Trim(aStr) = '') or (Trim(IncludeStr) = '') then exit;
   Result := Copy(aStr, 1, InIdx-1);
   Result := Result + IncludeStr;
   Delete(aStr, 1, InIdx-1);
   Result := Result + aStr;
end;

function StrToDateF(aStr: String): String;
begin
   Result := '';
   if Trim(aStr) = '' then exit;
   Result := Format('%s-%s-%s', [Copy(aStr,1,4),
                                 Copy(aStr,5,2),
                                 Copy(aStr,7,2)]);
end;

procedure TGB0102S.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1]  := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1]  := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1]  := InsertChar(Trim(aQry.FieldByName('SSN').AsString), 7, '-');
      aGrid.Cells[3, i+1]  := Trim(aQry.FieldByName('JOBNM').AsString);
      aGrid.Cells[4, i+1]  := Trim(aQry.FieldByName('POSRKNM').AsString);
      aGrid.Cells[5, i+1]  := Trim(aQry.FieldByName('DEPT_NM').AsString);
      aGrid.Cells[6, i+1]  := StrToDateF(Trim(aQry.FieldByName('IN_HOSPI_DT').AsString));
      aGrid.Cells[7, i+1]  := StrToDateF(Trim(aQry.FieldByName('RET_DT').AsString));
      aGrid.Cells[8, i+1]  := Trim(aQry.FieldByName('PYBANKNM1').AsString);
      aGrid.Cells[9, i+1]  := Trim(aQry.FieldByName('PY_BOOK_1').AsString);
      aGrid.Cells[10, i+1] := Trim(aQry.FieldByName('PYBANKNM2').AsString);
      aGrid.Cells[11, i+1] := Trim(aQry.FieldByName('PY_BOOK_2').AsString);
      aQry.Next;
   end;
end;

procedure TGB0102S.chkInDteClick(Sender: TObject);
begin
   if Sender is TCheckBox then
      SetChkBoxIndte((Sender as TCheckBox).Checked);
end;

procedure TGB0102S.BitBtn5Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry(Cdset1);
   DispGrid(CdSet1, AdvColumnGrid1);
end;

procedure TGB0102S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB0102S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB0102S.ClearPerInfo;
begin
   lblPerInfo.Caption := '';

   edteID.Text  := '';
   edteNM.Text  := '';
   edteSSN.Text := '';
   edteDeptNM.Text  := '';
   edteJobNM.Text   := '';
   edtePorskNM.Text := '';
   edteIndte.Text   := '';
   edteRetdte.Text  := '';
   edtAccNo1.Text   := '';
   edtAccNo2.Text   := '';

end;

procedure TGB0102S.InitCombo(aCombo: TColumnComboBox);
var
  i: Integer;
begin
   aCombo.Clear;

   with aCombo.ComboItems.Add do
   begin
      Strings.Add(' - 선택안함 - ');
      Strings.Add('000');
   end;

   with Cdset1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT SMAGRP_CD,       ');
      SQL.Add('       KOR_NM           ');
      SQL.Add('  FROM GBCCODET         ');
      SQL.Add(' WHERE LARGRP_CD = ''C''');
      Open;

      if RecordCount < 1 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('KOR_NM').AsString);
            Strings.Add(FieldByName('SMAGRP_CD').AsString);
         end;
         Next;
      end;
   end;
   aCombo.ItemIndex := -1;
end;

procedure TGB0102S.SetQryPerInfo(ID: String);
begin
   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT A.ID,                       ');
      SQL.Add('       A.NM,                       ');
      SQL.Add('       A.SSN,                      ');
      SQL.Add('       A.JOBTYPE1_CD,              ');
      SQL.Add('       E.CODNAME        JOBNM,     ');
      SQL.Add('       A.POSRK_CD,                 ');
      SQL.Add('       F.CODNAME        POSRKNM,   ');
      SQL.Add('       A.COST_UNT_CD,              ');
      SQL.Add('       G.DEPT_NM,                  ');
      SQL.Add('       A.IN_HOSPI_DT,              ');
      SQL.Add('       A.RET_DT,                   ');
      SQL.Add('       A.PY_BNK_CD1,               ');
      SQL.Add('       A.PY_BOOK_1,                ');
      SQL.Add('       A.PY_BNK_CD2,               ');
      SQL.Add('       A.PY_BOOK_2                 ');
      SQL.Add('  FROM GBSALBCT A,                 ');
      SQL.Add('       CCCODEST E,                 ');
      SQL.Add('       CCCODEST F,                 ');
      SQL.Add('       CCDEPART G                  ');
      SQL.Add(' WHERE                             ');
      SQL.Add('       E.CODEGUBN = ''005''        ');
      SQL.Add('   AND F.CODEGUBN = ''007''        ');
      SQL.Add('   AND A.JOBTYPE1_CD *= E.CCD      ');
      SQL.Add('   AND A.POSRK_CD    *= F.CCD      ');
      SQL.Add('   AND A.COST_UNT_CD *= G.DEPT_CD  ');

      SQL.Add('   AND A.ID = :ID               ');
      Parameters.ParamByName('ID').Value := Trim(ID);

      Open;

   end;
end;

procedure TGB0102S.DispperInfo(aQry: TAdoQuery);
begin
   if aQry.RecordCount < 1 then exit;
   edteID.Text      := Trim(aQry.FieldByName('ID').AsString);
   edteNM.Text      := Trim(aQry.FieldByName('NM').AsString);
   edteSSN.Text     := InsertChar(Trim(aQry.FieldByName('SSN').AsString), 7, '-');
   edteDeptNM.Text  := Trim(aQry.FieldByName('DEPT_NM').AsString);
   edteJobNM.Text   := Trim(aQry.FieldByName('JOBNM').AsString);
   edtePorskNM.Text := Trim(aQry.FieldByName('POSRKNM').AsString);
   edteIndte.Text   := StrToDateF(Trim(aQry.FieldByName('IN_HOSPI_DT').AsString));
   edteRetdte.Text  := StrToDateF(Trim(aQry.FieldByName('RET_DT').AsString));
   edtAccNo1.Text   := Trim(aQry.FieldByName('PY_BOOK_1').AsString);
   edtAccNo2.Text   := Trim(aQry.FieldByName('PY_BOOK_2').AsString);
   SetComboValue(ccbBank1, Trim(aQry.FieldByName('PY_BNK_CD1').AsString));
   SetComboValue(ccbBank2, Trim(aQry.FieldByName('PY_BNK_CD2').AsString));
   SetAccControl(ccbBank1.ItemIndex < 1, edtAccNo1);
   SetAccControl(ccbBank2.ItemIndex < 1, edtAccNo2);
   lblPerInfo.Caption := Format('%s(%s) 사원의 급여계좌 정보입니다.', [Trim(aQry.FieldByName('NM').AsString),
                                                                       Trim(aQry.FieldByName('ID').AsString)])
end;

procedure TGB0102S.ComBoxToValue(aCombo: TColumnComboBox; var BankCD, AccNo: String);
begin
   BankCD := '';
   AccNo  := '';

   if aCombo.ItemIndex < 1 then exit;

   BankCD := Trim(aCombo.ColumnItems[aCombo.itemindex, 1]);
   AccNo  := Trim(edtAccNo1.Text);

end;

function ChkValid(aCombo: TColumnComboBox; aEdit: TEdit): Boolean;
begin
   Result := True;
   if aCombo.ItemIndex < 1  then exit;
   if Trim(aEdit.Text) = '' then
   begin
      MessageDlg('계좌번호를 입력하세요', mtInformation, [mbOK], 0);
      if aEdit.CanFocus then aEdit.SetFocus;
      Result := False;
      exit;
   end;
end;

function TGB0102S.UpdateInfo: Boolean;
var
  aBankCD, aACCNo: String;
begin
   Result := False;
   if not ChkValid(ccbBank1, edtAccNo1) then exit;
   if not ChkValid(ccbBank2, edtAccNo2) then exit;

   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' UPDATE GBSALBCT SET                            ');
      SQL.Add('    PY_BNK_CD1 = :PY_BNK_CD1,                   ');
      SQL.Add('    PY_BOOK_1  = :PY_BOOK_1,                    ');
      SQL.Add('    PY_BNK_CD2 = :PY_BNK_CD2,                   ');
      SQL.Add('    PY_BOOK_2  = :PY_BOOK_2,                    ');
      SQL.Add('    EDIT_DT    = CONVERT(CHAR(8),GETDATE(),112),');
      SQL.Add('    EDIT_ID    = :EDIT_ID                       ');
      SQL.Add(' WHERE ID = ''' + Trim(edteID.Text) + '''');

      ComBoxToValue(ccbBank1, aBankCD, aACCNo);
      Parameters.ParamByName('PY_BNK_CD1').Value := aBankCD;
      Parameters.ParamByName('PY_BOOK_1').Value  := aACCNo;
      ComBoxToValue(ccbBank2, aBankCD, aACCNo);
      Parameters.ParamByName('PY_BNK_CD2').Value := aBankCD;
      Parameters.ParamByName('PY_BOOK_2').Value  := aACCNo;
      Parameters.ParamByName('EDIT_ID').Value    := s_UserId;
      ExecSQL;
   end;
   MessageDlg(Format('%s(%s)사원의 계좌정보가 저장되었습니다.', [edteNM.Text, edteID.Text]),
              mtInformation, [mbOk], 0);
   Result := True;
end;

procedure TGB0102S.SetAccControl(aValue: Boolean; aEdit: TEdit);
begin
   aEdit.ReadOnly := aValue;
   aEdit.TabStop  := not aValue;
   if aEdit.ReadOnly then
   begin
      aEdit.Color := clInfoBk;
      aEdit.Text  := '';
   end
   else begin
      aEdit.Color := clWindow;
      if aEdit.CanFocus then aEdit.SetFocus;
   end;

end;

procedure TGB0102S.SetComboValue(aCombo: TColumnComboBox; aStr: String);
var
  i: Integer;
begin
   if Trim(aStr) = '' then
   begin
      aCombo.ItemIndex := 0;
      exit;
   end;

   for i:=1 to aCombo.ComboItems.Count-1 do
   begin
      if AnsiCompareText(Trim(aCombo.ColumnItems[i, 1]), Trim(aStr))=0 then
      begin
         aCombo.ItemIndex := i;
         exit;
      end;
   end;

end;

procedure TGB0102S.ccbBank1Change(Sender: TObject);
begin
   SetAccControl((Sender as TColumnComboBox).ItemIndex<1, edtAccNo1);
end;

procedure TGB0102S.ccbBank2Change(Sender: TObject);
begin
   SetAccControl((Sender as TColumnComboBox).ItemIndex<1, edtAccNo2);
end;

procedure TGB0102S.BitBtn1Click(Sender: TObject);
begin
   if not UpdateInfo then exit;
   PageControl1.ActivePageIndex := 0;
   BitBtn5Click(nil);
end;

procedure TGB0102S.BitBtn2Click(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
end;

procedure TGB0102S.AdvColumnGrid1DblClick(Sender: TObject);
begin
   if (AdvColumnGrid1.Row < 1) then exit;
   if (Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) = '') then exit;

   ClearPerInfo;
   SetQryPerInfo(Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]));
   DispperInfo(CDSet1);

   PageControl1.ActivePageIndex := 1;

end;

procedure TGB0102S.bbt_ToExcelClick(Sender: TObject);
begin
   if (AdvColumnGrid1.RowCount <= 1) or (Trim(AdvColumnGrid1.Cells[0,1]) = '') then
   begin
      MessageDlg('변환할 데이터가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 변환 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      GridToExcel(AdvColumnGrid1);
    Finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;

end;

end.
