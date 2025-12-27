unit GC7120T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  StdCtrls, ExtCtrls, Buttons, Grids, DBGridEH, ComCtrls, Mask, DBCtrls,
  Db,    DBGrids;

type
  TGC7120S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    BitBtnDel: TBitBtn;
    BitBtnSav: TBitBtn;
    BitBtnEnd: TBitBtn;
    Label12: TLabel;
    Label1: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    DTP1: TDateTimePicker;
    Edit1: TEdit;
    Edit2: TEdit;
    Button2: TButton;
    DBLCBoxCU: TDBLookupComboBox;
    BitBtnNew: TBitBtn;
    EP7120_1: TEnteraProvider;
    DBGrid1: TDBGrid;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    EP7120_3: TEnteraProvider;
    CDSet3: TClientDataSet;
    CDSet3MGTNO: TStringField;
    CDSet3ACQ_DTE: TStringField;
    CDSet3MODEL_NM: TStringField;
    CDSet3SZ: TStringField;
    CDSet3UNT: TStringField;
    CDSet3OLD_ACCT_CD: TStringField;
    CDSet3NEW_ACCT_CD: TStringField;
    CDSet3OLD_COST_UNT: TStringField;
    CDSet3OLD_DEPT_CD: TStringField;
    CDSet3NEW_COST_UNT: TStringField;
    CDSet3NEW_DEPT_CD: TStringField;
    CDSet3OLD_BLDG: TStringField;
    CDSet3OLD_FLOOR: TStringField;
    CDSet3OLD_POS: TStringField;
    CDSet3NEW_BLDG: TStringField;
    CDSet3NEW_FLOOR: TStringField;
    CDSet3NEW_POS: TStringField;
    CDSet3MV_DTE: TStringField;
    CDSet3CHK_YN: TStringField;
    CDSet1MGTNO: TStringField;
    CDSet1MV_DTE: TStringField;
    CDSet1MODEL_NM: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1ACQ_DTE: TStringField;
    CDSet1OLD_ACCT_CD: TStringField;
    CDSet1NEW_ACCT_CD: TStringField;
    CDSet1OLD_COST_UNT: TStringField;
    CDSet1OLD_DEPT_CD: TStringField;
    CDSet1NEW_COST_UNT: TStringField;
    CDSet1NEW_DEPT_CD: TStringField;
    CDSet1OLD_BLDG: TStringField;
    CDSet1OLD_FLOOR: TStringField;
    CDSet1OLD_POS: TStringField;
    CDSet1NEW_BLDG: TStringField;
    CDSet1NEW_FLOOR: TStringField;
    CDSet1NEW_POS: TStringField;
    CDSet1CHK_YN: TStringField;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CDSet1LuOLD_BLDG: TStringField;
    CDSet1LuNEW_BLDG: TStringField;
    CDSet1LuOLD_ACCT_CD: TStringField;
    CDSet1LuNEW_ACCT_CD: TStringField;
    CDSet1LuOLD_COST_UNT: TStringField;
    CDSet1LuOLD_DEPT_CD: TStringField;
    CDSet1LuNEW_COST_UNT: TStringField;
    CDSet1LuNEW_DEPT_CD: TStringField;
    DTP2: TDateTimePicker;
    BitBtnReg: TBitBtn;
    BitBtn1: TBitBtn;
    CDSet1State: TStringField;
    CDSet3State: TStringField;
    Edit3: TEdit;
    CDSet6: TClientDataSet;
    DTP3: TDateTimePicker;
    Label2: TLabel;
    CheckBox4: TCheckBox;
    procedure Button2Click(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtnSavClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1BeforeEdit(DataSet: TDataSet);
    procedure CDSet1ASSET_USE_DEPTChange(Sender: TField);
    procedure CDSet1OBJECT_PLACEChange(Sender: TField);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure DBGrid1DrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure DTP2Change(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DTP2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtnDelClick(Sender: TObject);
    procedure BitBtnNewClick(Sender: TObject);
    procedure BitBtnRegClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBoxCUClick(Sender: TObject);
    procedure CheckBox4Click(Sender: TObject);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBoxCUKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7120S: TGC7120S;

implementation

uses GC7DMT, GCCMNDMT, mUtils;//GC0001T,

var
   iControl: integer;
   sTMP1, sTMP2: string;
{$R *.DFM}

procedure TGC7120S.Button2Click(Sender: TObject);
begin
//  GC0001S.Visible := True;
//  GC0001S.BringToFront;
end;

procedure TGC7120S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

procedure TGC7120S.FormShow(Sender: TObject);
begin
  DTP1.Date := Date;//이동일자시작
  DTP3.Date := Date;//이동일자종료

  {CDSet1.FieldByName('NEW_ACCT_CD').Visible := False;
  CDSet1.FieldByName('NEW_COST_UNT').Visible := False;
  CDSet1.FieldByName('NEW_DEPT_CD').Visible := False;
  CDSet1.FieldByName('NEW_BLDG').Visible := False;
  CDSet1.FieldByName('NEW_FLOOR').Visible := False;
  CDSet1.FieldByName('NEW_POS').Visible := False;}

  CDSet1.Active := True;

  //부서를 세팅.
  DBLCBoxCU.KeyValue := 'AC';//s_DEPT_CD;
  Edit3.Text := 'AC';//s_DEPT_CD;

  //관리부서면 계정과목이동을 가능하게 함.
  CDSet6.CloneCursor(GCCmnDMS.CDSetCUFA,False);
  CDSet6.First;
  while not CDSet6.EOF do
  begin
    if CDSet6.FieldByName('COST_UNT').Value = 's_DEPT_CD' then
    begin
      CheckBox1.Visible := True;//계정이동을 세팅할 수 있게 함.
      CDSet1.FieldByName('CHK_YN').ReadOnly := False;//확인여부의 체크.
      Exit;
    end;
    CDSet6.Next;
  end;
end;

procedure TGC7120S.BitBtnSavClick(Sender: TObject);
begin
  CDSet1.ApplyUpdates(0);
end;

procedure TGC7120S.CDSet1CalcFields(DataSet: TDataSet);
begin
  {with DataSet do
  begin
    if FieldByName('ASSET_USE_DEPT').Tag = 0 then
      FieldByName('CaUSE_DEPT').Value := FieldByName('ASSET_USE_DEPT').Value
    else
      FieldByName('CaUSE_DEPT').Value := sTMP1;

    if FieldByName('OBJECT_PLACE').Tag = 0 then
      FieldByName('CaOBJECT_PLACE').Value := sTMP2
    else
      FieldByName('CaOBJECT_PLACE').Value := FieldByName('OBJECT_PLACE').Value;
  end;}
end;

procedure TGC7120S.CDSet1BeforeEdit(DataSet: TDataSet);
begin
  //CalcField의 값을 정하기 위해 Tag를 사용한다.
  //with DataSet do
  //begin
  //  if FieldByName('ASSET_USE_DEPT').Tag = 0 then
  //    sTMP1 := FieldByName('ASSET_USE_DEPT').Value
  //  else
  //    sTMP1 := FieldByName('CaUSE_DEPT').Value;

    {if FieldByName('CaOBJECT_PLACE').Tag = 0 then
      sTMP1 := FieldByName('ASSET_USE_DEPT').Value
    else
      sTMP1 := FieldByName('OBJECT_PLACE').Value;}
  //end;
end;


procedure TGC7120S.CDSet1ASSET_USE_DEPTChange(Sender: TField);
begin
  Sender.Tag := Sender.Tag + 1;
end;

procedure TGC7120S.CDSet1OBJECT_PLACEChange(Sender: TField);
begin
  Sender.Tag := Sender.Tag + 1;
end;

procedure TGC7120S.DS1DataChange(Sender: TObject; Field: TField);
var
  i: integer;
begin
  if (Field = CDSet1MGTNO) {(Field = CDSet1MV_DTE)} and (Field.Value <> '') then
  begin
    CDSet3.Active := False;
    with EP7120_3 do
    begin
      //MessageDlgTimer(CDSet1.FieldByName('MGTNO').Value);
      SelectRPC.Params.ParamByName('iMGTNO').Value := CDSet1.FieldByName('MGTNO').Value;
      SelectRPC.Params.ParamByName('iMV_DTE').Value := CDSet1.FieldByName('MV_DTE').Value;
    end;
    CDSet3.Active := True;

    for i:=0 to CDSet1.FieldCount -1 do
      if CDSet1.Fields[i].Tag = 1 then
        CDSet1.Fields[i].ReadOnly := False;

    with CDSet1 do
    begin
      //FieldByName('MV_DTE').Value := CDSet3.FieldByName('MV_DTE').Value;
      FieldByName('MODEL_NM').Value := CDSet3.FieldByName('MODEL_NM').Value;
      FieldByName('SZ').Value := CDSet3.FieldByName('SZ').Value;
      FieldByName('UNT').Value := CDSet3.FieldByName('UNT').Value;
      FieldByName('ACQ_DTE').Value := CDSet3.FieldByName('ACQ_DTE').Value;
      FieldByName('OLD_ACCT_CD').Value := CDSet3.FieldByName('OLD_ACCT_CD').Value;
      FieldByName('NEW_ACCT_CD').Value := CDSet3.FieldByName('NEW_ACCT_CD').Value;
      MessageDlgTimer(FieldByName('NEW_ACCT_CD').Value);
      FieldByName('OLD_COST_UNT').Value := CDSet3.FieldByName('OLD_COST_UNT').Value;
      FieldByName('OLD_DEPT_CD').Value := CDSet3.FieldByName('OLD_DEPT_CD').Value;
      FieldByName('NEW_COST_UNT').Value := CDSet3.FieldByName('NEW_COST_UNT').Value;
      FieldByName('NEW_DEPT_CD').Value := CDSet3.FieldByName('NEW_DEPT_CD').Value;
      FieldByName('OLD_BLDG').Value := CDSet3.FieldByName('OLD_BLDG').Value;
      FieldByName('OLD_FLOOR').Value := CDSet3.FieldByName('OLD_FLOOR').Value;
      FieldByName('OLD_POS').Value := CDSet3.FieldByName('OLD_POS').Value;
      FieldByName('NEW_BLDG').Value := CDSet3.FieldByName('NEW_BLDG').Value;
      FieldByName('NEW_FLOOR').Value := CDSet3.FieldByName('NEW_FLOOR').Value;
      FieldByName('NEW_POS').Value := CDSet3.FieldByName('NEW_POS').Value;
      FieldByName('CHK_YN').Value := CDSet3.FieldByName('CHK_YN').Value;
      FieldByName('State').Value := CDSet3.FieldByName('State').Value;
      MessageDlgTimer(CDSet3.FieldByName('State').Value);
    end;

    for i:=0 to CDSet1.FieldCount -1 do
      if CDSet1.Fields[i].Tag = 1 then
        CDSet1.Fields[i].ReadOnly := True;
  end;
end;

procedure TGC7120S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if Column.Field.Tag = 1 then
    Column.Color := clLtGray;
  if (Column.Field = CDSet1MV_DTE) and (State = [gdSelected,gdFocused]) then
  begin
    if (CDSet1.FieldByName('MV_DTE').Value <> Null) then //or
    //   (CDSet1.FieldByName('MV_DTE').Value <> '') then
      DTP2.Date := StrToDate2(CDSet1.FieldByName('MV_DTE').Value);
    DTP2.Visible := True;
    DTP2.Left := DBGrid1.Left + Rect.Left;
    DTP2.Top := DBGrid1.Top + Rect.Top;
  end
  else
    DTP2.Visible := False;
end;

procedure TGC7120S.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked then
  begin
    CDSet1LuNEW_ACCT_CD.Visible := True;
  end
  else
  begin
    CDSet1LuNEW_ACCT_CD.Visible := False;
  end;
end;

procedure TGC7120S.CheckBox2Click(Sender: TObject);
begin
  if CheckBox2.Checked then
  begin
    CDSet1NEW_COST_UNT.Visible := True;
    CDSet1LuNEW_COST_UNT.Visible := True;
  end
  else
  begin
    CDSet1NEW_COST_UNT.Visible := False;
    CDSet1LuNEW_COST_UNT.Visible := False;
  end;
end;

procedure TGC7120S.CheckBox3Click(Sender: TObject);
begin
  if CheckBox3.Checked then
  begin
    CDSet1LuNEW_BLDG.Visible := True;
    CDSet1NEW_FLOOR.Visible := True;
    CDSet1NEW_POS.Visible := True;
  end
  else
  begin
    CDSet1LuNEW_BLDG.Visible := False;
    CDSet1NEW_FLOOR.Visible := False;
    CDSet1NEW_POS.Visible := False;
  end;
end;

procedure TGC7120S.DBGrid1DrawDataCell(Sender: TObject; const Rect: TRect;
  Field: TField; State: TGridDrawState);
begin
//  if Field.ReadOnly then
end;

procedure TGC7120S.DTP2Change(Sender: TObject);
begin
  if (CDSet1.State <> dsEdit) and (CDSet1.State <> dsInsert) then
    CDSet1.Edit; 
  CDSet1.FieldByName('MV_DTE').Value := DateToStr2(DTP2.Date);
end;

procedure TGC7120S.CDSet1BeforePost(DataSet: TDataSet);
var
  i: integer;
begin
  if CDSet1.FieldByName('MV_DTE').AsString = '' then
    Abort;

  with CDSet1 do
  if (CDSet1.FieldByName('NEW_ACCT_CD').AsString = '') and
     (CDSet1.FieldByName('NEW_COST_UNT').AsString = '') and
     (CDSet1.FieldByName('NEW_DEPT_CD').AsString = '') and
     (CDSet1.FieldByName('NEW_BLDG').AsString = '') and
     (CDSet1.FieldByName('NEW_FLOOR').AsString = '') and
     (CDSet1.FieldByName('NEW_POS').AsString = '') then
  begin
    MessageDlgTimer('변경사항이 없습니다.');
    Abort;
  end;

  CDSet1.FieldByName('MV_DTE').Value := DateToStr2(DTP1.Date)
end;

procedure TGC7120S.DTP2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Back then
  begin
    CDSet1.FieldByName('MV_DTE').Value := '';
    DBGrid1.SelectedIndex := 0;
    DBGrid1.SetFocus;
    DTP2.Visible := False;
  end;
end;

procedure TGC7120S.BitBtnDelClick(Sender: TObject);
begin
  CDSet1.Delete;
end;

procedure TGC7120S.BitBtnNewClick(Sender: TObject);
begin
  CDSet1.Append;
end;

procedure TGC7120S.BitBtnRegClick(Sender: TObject);
begin
  //자산의 이동사항을 등록하는 루틴.
end;

procedure TGC7120S.BitBtn1Click(Sender: TObject);
begin
  //관리번호와 조회 일자를 가지고 변동현황을 조회하는 부분.
  CDSet1.DisableControls;

  CDSet1.Active := False;
  with EP7120_1 do
  begin
    SelectRPC.Params.ParamByName('iMV_DTE1').Value := DateToStr2(DTP1.Date);
    SelectRPC.Params.ParamByName('iMV_DTE2').Value := DateToStr2(DTP3.Date);

    if Edit1.Text = '' then
      SelectRPC.Params.ParamByName('iMGTNO1').Value := '0'
    else
      SelectRPC.Params.ParamByName('iMGTNO1').Value := Edit1.Text;

    if Edit2.Text = '' then
      SelectRPC.Params.ParamByName('iMGTNO2').Value := '999999999'
    else
      SelectRPC.Params.ParamByName('iMGTNO2').Value := Edit2.Text;
  end;
  CDSet1.Active := True;

  CDSet1.EnableControls;
  //DBGrid1.Columns[5].Assign(DBGrid1.Columns[3]);
end;

procedure TGC7120S.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    CDSet6.CloneCursor(GCCmnDMS.CDSetCU,False);
    CDSet6.IndexFieldNames := 'DEPT_CD';
    CDSet6.FindNearest([Edit3.Text]);
    {if CDSet6.Locate('DEPT_CD',VarArrayOf([Edit1.Text])[0],
                                        [loPartialKey, loCaseInsensitive]) then
    begin}
    Edit3.Text := CDSet6.FieldByName('DEPT_CD').Value;
    DBLCBoxCU.KeyValue := Edit3.Text;
    //end;
  end;
end;

procedure TGC7120S.DBLCBoxCUClick(Sender: TObject);
begin
  Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7120S.CheckBox4Click(Sender: TObject);
begin
  if CheckBox4.Checked then
  begin
    CDSet1NEW_DEPT_CD.Visible := True;
    CDSet1LuNEW_DEPT_CD.Visible := True;
  end
  else
  begin
    CDSet1NEW_DEPT_CD.Visible := False;
    CDSet1LuNEW_DEPT_CD.Visible := False;
  end;
end;

procedure TGC7120S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

procedure TGC7120S.DBLCBoxCUKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Back then
  begin
    TDBLookupComboBox(Sender).KeyValue := '';
    Edit3.Text := '';
  end;
end;

procedure TGC7120S.DBGrid1DblClick(Sender: TObject);
begin
  if DBGrid1.SelectedIndex = 0 then
  begin
    CDSet1.Edit;
    if (CDSet1.FieldByName('CHK_YN').AsString = '') or
      (CDSet1.FieldByName('CHK_YN').AsString = 'N')  then
      CDSet1.FieldByName('CHK_YN').Value := 'Y'
    else
      CDSet1.FieldByName('CHK_YN').Value := 'N';
  end;
end;

procedure TGC7120S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

end.
