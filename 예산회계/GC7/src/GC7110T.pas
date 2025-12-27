unit GC7110T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls, DBGridEH, Mask,
  DBCtrls,   Db,    Provider, DBClient  ;

type
  TGC7110S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    BitBtnDel: TBitBtn;
    BitBtnSav: TBitBtn;
    BitBtnEnd: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    StaticText1: TStaticText;
    BitBtnNew: TBitBtn;
    DS1: TDataSource;
    CDSet1: TClientDataSet;
    DBGrid1: TDBGrid;
    Label6: TLabel;
    CDSet1MGTNO: TStringField;
    CDSet1SEQNO: TIntegerField;
    CDSet1ACCT_CD: TStringField;
    CDSet1MODEL_NM: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1ACQ_DTE: TStringField;
    CDSet1ACQ_PRC: TFloatField;
    CDSet1DEAL_RQ_DTE: TStringField;
    CDSet1DEAL_YN: TStringField;
    CDSet1DEAL_DTE: TStringField;
    CDSet1DEAL_MONY: TFloatField;
    CDSet1DEAL_CTNT_CD: TStringField;
    CDSet1REMAINDER: TFloatField;
    CDSet1DEPT: TStringField;
    CDSet9: TClientDataSet;
    DS9: TDataSource;
    DTP3: TDateTimePicker;
    CDSet3: TClientDataSet;
    Edit2: TEdit;
    DBLCBoxCUFA: TDBLookupComboBox;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    BitBtnSel: TBitBtn;
    BitBtnSel1: TBitBtn;
    BitBtnPri: TBitBtn;
    Edit3: TEdit;
    DBLCBoxCU: TDBLookupComboBox;
    Edit1: TEdit;
    CDSet3MGTNO: TStringField;
    CDSet3SEQNO: TIntegerField;
    CDSet3ACCT_CD: TStringField;
    CDSet3MODEL_NM: TStringField;
    CDSet3SZ: TStringField;
    CDSet3UNT: TStringField;
    CDSet3ACQ_DTE: TStringField;
    CDSet3ACQ_PRC: TFloatField;
    CDSet3DEPT: TStringField;
    CDSet3DEAL_RQ_DTE: TStringField;
    CDSet3DEAL_YN: TStringField;
    CDSet3DEAL_DTE: TStringField;
    CDSet3DEAL_MONY: TFloatField;
    CDSet3DEAL_CTNT_CD: TStringField;
    CDSet3REMAINDER: TFloatField;
    procedure Button1Click(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtnSavClick(Sender: TObject);
    procedure BitBtnPriClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBoxCUFAClick(Sender: TObject);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBoxCUClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DTP3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DTP3Change(Sender: TObject);
    procedure BitBtnSel1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure BackKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7110S: TGC7110S;

implementation

uses GC7DMT, //GCCMNDMT,
      mUtils, GC7110T1;//GC7110T1,

{$R *.DFM}

procedure TGC7110S.Button1Click(Sender: TObject);
begin
//  GC7110S1.QuickRep1.Preview;
end;

procedure TGC7110S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

procedure TGC7110S.BitBtnSelClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  CDSet1.DisableControls;
  CDSet1.Active := False;
  with EP7110_1 do
  begin
    //처분일자 FROM ~ TO를 세팅한다.
    SelectRPC.Params.ParamByName('iDEAL_DTE1').Value := DateToStr2(DTP1.Date);
    SelectRPC.Params.ParamByName('iDEAL_DTE2').Value := DateToStr2(DTP2.Date);
    //고정자산관리번호를 세팅한다.
    SelectRPC.Params.ParamByName('iMGTNO').Value := Edit1.Text;
    //자산운영부서를 세팅한다.
    SelectRPC.Params.ParamByName('iOPER_DEPT').Value := DBLCBoxCU.KeyValue;
    //자산관리부서를 세팅한다.
    SelectRPC.Params.ParamByName('iCOST_UNT').Value := DBLCBoxCUFA.KeyValue;
  end;
  CDSet1.Active := True;

  DS1.DataSet := CDSet1;
  CDSet1.EnableControls;
  Screen.Cursor := crDefault;
  CDSet1.ReadOnly := True;
  //MessageDlgTimer('총 '+ IntToStr(CDSet1.RecordCount) + '건의 자료가 조회되었습니다.');
  //PostMessage(TWinControl(Application).Handle,WM_KeyDown,VK_Return,VK_Return);
end;

procedure TGC7110S.FormShow(Sender: TObject);
begin
  DTP1.Date := Date;//처분일자시작
  DTP2.Date := Date;//처분일자종료

  BitBtnSelClick(Sender);//그리드의 상단을 세팅하기 위해.
end;

procedure TGC7110S.BitBtnSavClick(Sender: TObject);
begin
  //if DS1.DataSet = CDSet1 then
  //  CDSet1.ApplyUpdates(0);
  if DS1.DataSet = CDSet3 then
    CDSet3.ApplyUpdates(0);
end;

procedure TGC7110S.BitBtnPriClick(Sender: TObject);
begin
  if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
    CDSet1.Post;
    
  if ( CDSet1.Active ) and ( CDSet1.RecordCount > 0 ) then
  begin
    //GC7110S1.QRLabel29.Caption := DateToStr(Date);
    GC7110S1.QuickRep1.Preview;
  end
  else
    MessageDlgTimer('조회내역이 없습니다.');
end;

procedure TGC7110S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('CaDPRC').Value := FieldByName('ACQ_PRC').Value
       - FieldByName('REMAINDER').Value;
  end;
end;

procedure TGC7110S.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
(*
  if Key = #13 then
  begin
    GCCMNDMS.CDSetCUFA.IndexFieldNames := 'COST_UNT';
    GCCMNDMS.CDSetCUFA.EditKey;
    GCCMNDMS.CDSetCUFA.FieldByName('COST_UNT').Value := Edit2.Text;
    GCCMNDMS.CDSetCUFA.GotoNearest;

    Edit2.Text:= GCCMNDMS.CDSetCUFA.FieldByName('COST_UNT').Value;
    DBLCBoxCUFA.KeyValue := Edit2.Text;
  end;
*)
end;

procedure TGC7110S.DBLCBoxCUFAClick(Sender: TObject);
begin
  Edit2.Text := DBLCBoxCUFA.KeyValue;
end;

procedure TGC7110S.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
(*
  if Key = #13 then
  begin
    GCCMNDMS.CDSetCU.IndexFieldNames := 'DEPT_CD';
    GCCMNDMS.CDSetCU.EditKey;
    GCCMNDMS.CDSetCU.FieldByName('DEPT_CD').Value := Edit3.Text;
    GCCMNDMS.CDSetCU.GotoNearest;

    Edit3.Text:= GCCMNDMS.CDSetCU.FieldByName('DEPT_CD').Value;
    DBLCBoxCU.KeyValue := Edit3.Text;
  end;
*)  
end;

procedure TGC7110S.DBLCBoxCUClick(Sender: TObject);
begin
  Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7110S.DS1DataChange(Sender: TObject; Field: TField);
begin
  with CDSet3 do
  if (FieldByName('MGTNO').AsString <> '' )
     and (FieldByName('SEQNO').AsString <> '' )
     and (Field = CDSet3SEQNO) then
  begin
    CDSet9.Active := False;
    //MessageDlgTimer(FieldByName('MGTNO').Value);
    EP7110_9.SelectRPC.Params.ParamByName('iMGTNO').Value :=
      FieldByName('MGTNO').Value;
    //MessageDlgTimer(IntToStr(FieldByName('SEQNO').Value));
    EP7110_9.SelectRPC.Params.ParamByName('iSEQNO').Value :=
      FieldByName('SEQNO').Value;
    CDSet9.Active := True;

    if CDSet9.RecordCount = 0 then
      MessageDlgTimer('해당내역이 없습니다.')
    else
    begin
      //조회내역을 CDSet1에 Assign한다.
      FieldByName('ACCT_CD').Value := CDSet9.FieldByName('ACCT_CD').Value;
      FieldByName('MODEL_NM').Value := CDSet9.FieldByName('MODEL_NM').Value;
      FieldByName('SZ').Value := CDSet9.FieldByName('SZ').Value;
      FieldByName('UNT').Value := CDSet9.FieldByName('UNT').Value;
      FieldByName('ACQ_DTE').Value := CDSet9.FieldByName('ACQ_DTE').Value;
      FieldByName('ACQ_PRC').Value := CDSet9.FieldByName('ACQ_PRC').Value;
      FieldByName('DEPT').Value := CDSet9.FieldByName('DEPT').Value;
      FieldByName('DEAL_RQ_DTE').Value := CDSet9.FieldByName('DEAL_RQ_DTE').Value;
      FieldByName('DEAL_YN').Value := CDSet9.FieldByName('DEAL_YN').Value;
      FieldByName('DEAL_DTE').Value := CDSet9.FieldByName('DEAL_DTE').Value;
      FieldByName('DEAL_MONY').Value := CDSet9.FieldByName('DEAL_MONY').Value;
      FieldByName('DEAL_CTNT_CD').Value := CDSet9.FieldByName('DEAL_CTNT_CD').Value;
      FieldByName('REMAINDER').Value := CDSet9.FieldByName('REMAINDER').Value;
    end;
  end;
end;

procedure TGC7110S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if Column.ReadOnly then
    Column.Color := clLtGray
  else
    Column.Color := clWhite;

  if (Column.Field = CDSet1DEAL_RQ_DTE) and (State = [gdSelected,gdFocused])then
  begin
    DTP3.Left := DBGrid1.Left + Rect.Left;
    DTP3.Top := DBGrid1.Top + Rect.Top;
    DTP3.Visible := True;
  end
  else
    DTP3.Visible := False;
end;

procedure TGC7110S.DTP3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Back then
  begin
    if (CDSet1.State <> dsEdit) or (CDSet1.State <> dsInsert) then
    begin
      CDSet1.Edit;
      CDSet1.FieldByName('DEAL_RQ_DTE').Value := '';
    end;
    DTP3.Visible := False;
    DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1; 
  end;
end;

procedure TGC7110S.DTP3Change(Sender: TObject);
begin
  if (CDSet1.State <> dsEdit) or (CDSet1.State <> dsInsert) then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('DEAL_RQ_DTE').Value := DateToStr2(DTP3.Date);
  end;
end;

procedure TGC7110S.BitBtnSel1Click(Sender: TObject);
begin
  CDSet3.DisableControls;
  CDSet3.Active := False;
  with EP7110_3 do
  begin
    //처분일자 FROM ~ TO를 세팅한다.
    SelectRPC.Params.ParamByName('iDEAL_RQ_DTE1').Value := DateToStr2(DTP1.Date);
    SelectRPC.Params.ParamByName('iDEAL_RQ_DTE2').Value := DateToStr2(DTP2.Date);
    //고정자산관리번호를 세팅한다.
    SelectRPC.Params.ParamByName('iMGTNO').Value := Edit1.Text;
    //자산운영부서를 세팅한다.
    SelectRPC.Params.ParamByName('iOPER_DEPT').Value := DBLCBoxCU.KeyValue;
    //자산관리부서를 세팅한다.
    SelectRPC.Params.ParamByName('iCOST_UNT').Value := DBLCBoxCUFA.KeyValue;
  end;
  CDSet3.Active := True;

  DS1.DataSet := CDSet3;
  CDSet3.EnableControls;
end;

procedure TGC7110S.DBGrid1DblClick(Sender: TObject);
begin
  //사용자가 관리부서일 때를 체크조건을 추가
  if ( DBGrid1.SelectedField = CDSet1DEAL_DTE ) then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('DEAL_DTE').Value := DateToStr2(Date);
    CDSet1.Post;
  end;
end;

procedure TGC7110S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

procedure TGC7110S.BackKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Back then
  begin
    TDBLookupComboBox(Sender).KeyValue := '';
    if TDBLookupComboBox(Sender) = DBLCBoxCUFA then
      Edit2.Text := '';
    if TDBLookupComboBox(Sender) = DBLCBoxCU then
      Edit3.Text := '';
  end;
end;

procedure TGC7110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

end.
