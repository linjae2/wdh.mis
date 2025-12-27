unit GG1240T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, DBClient, Provider, EntProv,
  endbclient, eprovider;

type
  TGG1240S0 = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    ed_req_dept: TEdit;
    ed_req_ps: TEdit;
    ed_mgtno: TEdit;
    ed_lndrsn: TEdit;
    ed_rsn: TEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    st_req_deptnm: TStaticText;
    st_req_psnm: TStaticText;
    st_modelnm: TStaticText;
    st_sz: TStaticText;
    dtp_lndexp_dte: TDateTimePicker;
    dtp_back_schdte: TDateTimePicker;
    Label4: TLabel;
    sbt_1030: TSpeedButton;
    EP_BASE: TEnteraProvider;
    CDSET_BASE: TClientDataSet;
    DS_BASE: TDataSource;
    EP_1240: TEnteraProvider;
    CDSET_1240: TClientDataSet;
    CDSET_1240MGTNO: TStringField;
    CDSET_1240MODEL_NM: TStringField;
    CDSET_1240SZ: TStringField;
    CDSET_1240MGTDEPT: TStringField;
    DS_1240: TDataSource;
    EP_LND: TEnteraProvider;
    CDSET_LND: TClientDataSet;
    DS_LND: TDataSource;
    Label7: TLabel;
    st_req_dte: TStaticText;
    CDSet_Cloned1: TClientDataSet;
    EP_OUT: TEnteraProvider;
    CDSET_OUT: TClientDataSet;
    DS_OUT: TDataSource;
    CDSET_LNDEQUIP_MGTNO: TStringField;
    CDSET_LNDREQ_DTE: TStringField;
    CDSET_LNDREQ_DEPT: TStringField;
    CDSET_LNDREQ_PSN: TStringField;
    CDSET_LNDRSN: TStringField;
    CDSET_LNDLND_EXP_DTE: TStringField;
    CDSET_LNDBACK_SCHDTE: TStringField;
    CDSET_LNDLND_RSN: TMemoField;
    st_dept: TStaticText;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure sbt_1030Click(Sender: TObject);
    procedure ed_req_deptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_req_psKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_mgtnoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_SaveClick(Sender: TObject);
    procedure CDSET_LNDNewRecord(DataSet: TDataSet);
    procedure ed_mgtnoKeyPress(Sender: TObject; var Key: Char);
  private
    function IsCdDup : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1240S0: TGG1240S0;

implementation

uses GG1030T, GGDMT, GG1230T;

{$R *.DFM}


function TGG1240S0.IsCdDup : Boolean;
var
  MGTNO, DTE, DEPT : String;
begin
  Result := False;
  with CDSet_LND do
  begin
    MGTNO := ed_mgtno.Text;
    DTE   := st_req_dte.Caption;
    DEPT  := ed_req_dept.Text;
    CDSet_Cloned1.CloneCursor(CDSet_LND, False);
{    if CDSet_LND.Locate('EQUIP_MGTNO;REQ_DTE;REQ_DEPT',VarArrayOf([MGTNO,DTE,DEPT]) ,[]) then
    begin
      MessageDlg('대출의뢰내역이 이미 등록되었습니다.', mtInformation, [mbOK],0);
      Cancel;
      Result := True;
      Exit;
    end
    else Result := False;}
  end;
end;


procedure TGG1240S0.bbt_ExitClick(Sender: TObject);
begin
  GG1240S0.Close;
end;

procedure TGG1240S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  
  GG1240S0 := nil;
  Action := caFree;
end;

procedure TGG1240S0.FormShow(Sender: TObject);
begin
  dtp_lndexp_dte.Date := Date;
  dtp_back_schdte.Date := Date;
  ed_req_dept.SetFocus;
end;

procedure TGG1240S0.sbt_1030Click(Sender: TObject);
begin
  if GG1030S0 = nil then
  begin
    GG1030S0 := TGG1030S0.Create(Application);
    GG1030S0.Show;
  end
  else
  begin
    GG1030S0.WindowState := wsNormal;
    GG1030S0.Show;
  end;
end;

procedure TGG1240S0.ed_req_deptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
//  st_req_deptnm.Caption := GetDeptNm(ed_req_dept.Text);
end;

procedure TGG1240S0.ed_req_psKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
//  st_req_psnm.Caption := GetPsNm(ed_req_ps.Text);
end;


procedure TGG1240S0.ed_mgtnoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
  begin
  if ed_mgtno.Text = '' then exit;
  st_req_dte.Caption := '19991203';
 { // 장비번호가 장비기본정보 테이블에 등록되었는지 여부
  with CDSET_BASE do
    begin
      Active := False;
      EP_BASE.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := ed_mgtno.Text;
      Active := True;
      if RecordCount < 1 then
      begin
        MessageDlg('장비기본정보테이블에 등록되지 않은 자료입니다.!!', mtInformation, [mbOK],0);
        st_modelnm.Caption := '';
        st_sz.Caption := '';
        ed_rsn.Text := '';
        ed_lndrsn.Text := '';
        dtp_lndexp_dte.Date := date;
        dtp_back_schdte.Date := date;
        st_req_dte.Caption := '';
        st_dept.Caption := '';
        //ed_mgtno.SelectAll;
        ed_mgtno.SetFocus;
        exit;
      end;
    end;

  // 맞는 자료인지 체크 (장비번호가 의뢰부서에 속하고 BE, HIT의 장비인지 )

  with CDSET_1240 do
    begin
      Active := False;
      EP_1240.SelectRPC.Params.ParamByName('I_MGTNO').value := ed_mgtno.Text;
      EP_1240.SelectRPC.Params.ParamByName('I_USEDEPT').value := ed_req_dept.Text;
      Active := True;
      if RecordCount < 1 then
      begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        st_modelnm.Caption := '';
        st_sz.Caption := '';
        ed_rsn.Text := '';
        ed_lndrsn.Text := '';
        dtp_lndexp_dte.Date := date;
        dtp_back_schdte.Date := date;
        st_req_dte.Caption := '';
        st_dept.Caption := '';
        ed_mgtno.SetFocus;
        exit;
      end;
      st_req_dte.Caption := formatdatetime('yyyymmdd',Date);
      st_dept.Caption := FieldByName('MGTDEPT').AsString;
      st_modelnm.Caption := FieldByName('MODEL_NM').AsString;
      st_sz.Caption := FieldByName('SZ').AsString;
    end; }
  end;
end;


procedure TGG1240S0.bbt_SaveClick(Sender: TObject);
begin
  if ed_req_dept.Text = '' then
  begin
    MessageDlg('의뢰부서 입력하세요.!!', mtWarning, [mbOK],0);
    ed_req_dept.SetFocus;
    exit;
  end;

  if ed_req_ps.Text = '' then
  begin
    MessageDlg('의뢰자를 입력하세요.!!', mtWarning, [mbOK],0);
    ed_req_ps.SetFocus;
    exit;
  end;

  if (ed_mgtno.Text = '') or (st_req_dte.Caption = '') then
  begin
    MessageDlg('장비번호를 입력하고 enter키를 누르세요.!', mtWarning, [mbOK],0);
    ed_mgtno.SetFocus;
    exit;
  end;


  if CDSET_LND.Active = false then CDSET_LND.Active := True;


  ///장비번호가 대출일이 있고 반납일이 없을때 대출중임을 표시
  CDSET_OUT.Active := False;
  EP_OUT.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := ed_mgtno.Text;
  CDSET_OUT.Active := True;
  if CDSET_OUT.FieldByName('CURR_EQUIP_LND').value = 'Y' then
    begin
    MessageDlg('대출중인 장비입니다.!!', mtInformation, [mbOK],0);
    exit;
    end;


  //if IsCdDup then exit; // 오늘날자에 장비대출의뢰여부


  // 대출의뢰등록
  if CDSET_LND.State in [dsEdit, dsInsert] then CDSET_LND.Post;
  with CDSET_LND do
  begin
    Append;
    FieldByName('REQ_PSN').value     := ed_req_ps.Text; //의뢰자
    FieldByName('RSN').value         := ed_rsn.Text;    // 연락처
    FieldByName('LND_EXP_DTE').value := formatdatetime('yyyymmdd',dtp_lndexp_dte.Date); // 대출희망일자
    FieldByName('BACK_SCHDTE').value := formatdatetime('yyyymmdd',dtp_back_schdte.Date);  //반납예정일자
    FieldByName('LND_RSN').value     := ed_lndrsn.Text;         //대출사유

{    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      ShowMessage('저장중 에러가 발생했습니다.');
      UndoLastChange(True);
      Exit;
    end;}
    showmessage('저장되었습니다 !');
    ///GG1230에ROW를 INSERT
  end;
end;


procedure TGG1240S0.CDSET_LNDNewRecord(DataSet: TDataSet);
begin
  CDSET_LND.FieldByName('EQUIP_MGTNO').value := ed_mgtno.Text; //장비관리번호
  CDSET_LND.FieldByName('REQ_DTE').value := st_req_dte.Caption; //의뢰일자
  CDSET_LND.FieldByName('REQ_DEPT').value := ed_req_dept.Text; //의뢰부서
end;
procedure TGG1240S0.ed_mgtnoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;

end.
