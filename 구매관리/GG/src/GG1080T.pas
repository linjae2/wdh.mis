unit GG1080T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, DBClient,
  Provider, EntProv, DBCtrls, endbclient, eprovider;

type
  TGG1080S0 = class(TForm)
    bbt_1090: TBitBtn;
    BitBtn2: TBitBtn;
    bbt_Cancel: TBitBtn;
    bbt_Exit: TBitBtn;
    bbt_Query: TBitBtn;
    dtp_f: TDateTimePicker;
    dtp_t: TDateTimePicker;
    DBGrid1: TDBGrid;
    ed_req_dept: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    EP_1080: TEnteraProvider;
    CDSET_1080: TClientDataSet;
    DS_1080: TDataSource;
    CDSET_1080EQUIP_MGTNO: TStringField;
    CDSET_1080REP_REQ_PSN: TStringField;
    CDSET_1080REP_REQ_DTETM: TStringField;
    CDSET_1080REQ_CTNT: TStringField;
    CDSET_1080MODEL_NM: TStringField;
    CDSET_1080ASSET_OPER_DEPT: TStringField;
    CDSET_1080ACPT_DTE: TStringField;
    CDSET_1080REQ_NO: TStringField;
    CDSET_1080lineno: TStringField;
    CDSET_1080NM: TStringField;
    CDSET_1080DEPT_NM: TStringField;
    DBLuCbo: TDBLookupComboBox;
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_1090Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ed_req_deptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_QueryClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure ed_req_deptKeyPress(Sender: TObject; var Key: Char);
    procedure DBLuCboClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1080S0: TGG1080S0;

implementation

uses  GGDMT, GG1090T;

{$R *.DFM}

procedure TGG1080S0.bbt_ExitClick(Sender: TObject);
begin
  GG1080S0.Close;
end;

procedure TGG1080S0.bbt_1090Click(Sender: TObject);
begin
  if GG1090S0 = nil then
  begin
    GG1090S0 := TGG1090S0.Create(Application);
    GG1090S0.Show;
  end
  else
  begin
    GG1090S0.WindowState := wsNormal;
    GG1090S0.Show;
  end;
end;

procedure TGG1080S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1080S0 := nil;
  Action := caFree;
end;

procedure TGG1080S0.FormShow(Sender: TObject);
begin
  dtp_f.Date := Date;
  dtp_t.Date := Date;
  //with GGDMS, CDSet_USE do
  //begin
  //  if not(Active) then Open;
  //end;
end;

procedure TGG1080S0.ed_req_deptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {if key = VK_RETURN then
  begin
  if ed_req_dept.Text = '' then exit;

  with GGDMS do
    begin
      CDSET_DEPT.Active := False;
      EP_DEPT.SelectRPC.Params.ParamByName('I_DEPTCD').value := ed_req_dept.Text;
      CDSET_DEPT.Active := True;
      st_req_deptnm.Caption := CDSET_DEPT.FieldByName('DEPT_NM').AsString;
    end;

  end;}
end;

procedure TGG1080S0.bbt_QueryClick(Sender: TObject);
var i : integer;
begin
  if ed_req_dept.Text = '' then
  begin
  MessageDlg('의뢰부서를 입력하세요.!!', mtWarning, [mbOK],0);
  exit;
  end;

//  ShowWait(1);
  Application.ProcessMessages;

  with CDSET_1080 do
    begin
      Active := False;
      EP_1080.SelectRPC.Params.ParamByName('I_REQDEPT').value := ed_req_dept.Text;
      EP_1080.SelectRPC.Params.ParamByName('I_REQDTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
      EP_1080.SelectRPC.Params.ParamByName('I_REQDTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
      EP_1080.SelectRPC.Params.ParamByName('I_MGTDEPT').value := s_DeptCd;
      Active := True;
      IndexFieldNames := 'REP_REQ_DTETM'; // 일자
      if RecordCount < 1 then
      begin
//        HideWait;
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;

    // 순번매기기
    i := 0;
    First;
    while not EOF do
      begin
      Edit;
      INC(i);
      FieldByName('lineno').Value := inttostr(i);
      Next;
      end;
    end;
//  HideWait;
end;



procedure TGG1080S0.BitBtn2Click(Sender: TObject);
begin
  if not(CDSet_1080.Active) then exit;
  if CDSet_1080.RecordCount < 1 then exit;

  if CDSet_1080.State in [dsEdit, dsInsert] then CDSet_1080.Post;
  with CDSet_1080 do
  begin
    Edit;
{    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      ShowMessage('저장중 에러가 발생했습니다.');
      UndoLastChange(True);
      Exit;
    end;}
    showmessage('저장되었습니다 !');
  end;
end;



procedure TGG1080S0.bbt_CancelClick(Sender: TObject);
begin
  if not(CDSet_1080.Active) then exit;
  if CDSet_1080.RecordCount < 1 then exit;
   //(dbgrid1.Fields[0].Text = '') then exit;
  // 만약에 접수일자가 존재하면 삭제못하도록

  //if dbgrid1.Columns.Items[6].Field.AsString <> '' then
  //begin
  //MessageDlg( '수리를 의뢰한 장비가 접수가 되어서 삭제할 수 없습니다.',mtWarning,[mbOK],0 );
  //exit;
  //end;

  if CDSET_1080.FieldByName('ACPT_DTE').asstring <> '' then
  begin
  showmessage('이미 접수가 되었습니다.');
  exit;
  end;

  if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    CDSET_1080.Delete;
{    rc := CDSET_1080.ApplyUpdates(0);
    if rc <> 0 then
    begin
      ShowMessage('삭제중 에러가 발생했습니다.');
      CDSET_1080.UndoLastChange(True);
      Exit;
    end;}
    ShowMessage('삭제되었습니다.')
  end;
end;

procedure TGG1080S0.ed_req_deptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if TEdit(Sender) = ed_req_dept then
    begin
      DBLUCbo.KeyValue := ed_req_dept.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

procedure TGG1080S0.DBLuCboClick(Sender: TObject);
begin
  ed_req_dept.Text := DBLuCbo.KeyValue;
end;

end.
