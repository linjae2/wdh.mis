unit GG1230T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, DBClient,
  Provider, EntProv, DBCtrls, endbclient, eprovider;

type
  TGG1230S0 = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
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
    st_req_deptnm: TStaticText;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    EP_1230: TEnteraProvider;
    CDSET_1230: TClientDataSet;
    DS_1230: TDataSource;
    CDSET_1230lineno: TStringField;
    CDSET_1230EQUIP_MGTNO: TStringField;
    CDSET_1230REQ_DTE: TStringField;
    CDSET_1230REQ_DEPT: TStringField;
    CDSET_1230DEPT_NM: TStringField;
    CDSET_1230REQ_PSN: TStringField;
    CDSET_1230NM: TStringField;
    CDSET_1230RSN: TStringField;
    CDSET_1230LND_EXP_DTE: TStringField;
    CDSET_1230BACK_SCHDTE: TStringField;
    CDSET_1230LND_RSN: TStringField;
    CDSET_1230LND_DTE: TStringField;
    CDSET_1230RECVID: TStringField;
    CDSET_1230LND_USR: TStringField;
    CDSET_1230BACK_DTE: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_req_deptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1230S0: TGG1230S0;

implementation

uses  GG1240T, GG1250T, GG1260T, GGDMT;
{$R *.DFM}

procedure TGG1230S0.bbt_ExitClick(Sender: TObject);
begin
  GG1230S0.Close;
end;

procedure TGG1230S0.BitBtn1Click(Sender: TObject);
begin
  if GG1240S0 = nil then
  begin
    GG1240S0 := TGG1240S0.Create(Application);
    GG1240S0.Show;
  end
  else
  begin
    GG1240S0.WindowState := wsNormal;
    GG1240S0.Show;
  end;
end;

procedure TGG1230S0.BitBtn4Click(Sender: TObject);
begin
  if not(CDSet_1230.Active) then exit;
  if CDSet_1230.RecordCount < 1 then exit;

  if GG1250S0 = nil then
  GG1250S0 := TGG1250S0.Create(Application)
  else
  GG1250S0.WindowState := wsNormal;


  with GG1250S0 do
    begin
      CDSET_1250.Active := False;
      EP_1250.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := CDSET_1230.FieldByName('EQUIP_MGTNO').asstring;     //장비번호
      EP_1250.SelectRPC.Params.ParamByName('I_REQ_DTE').value     := CDSET_1230.FieldByName('REQ_DTE').asstring;   //의뢰일
      EP_1250.SelectRPC.Params.ParamByName('I_REQ_DEPT').value    := CDSET_1230.FieldByName('REQ_DEPT').asstring; //의뢰부서
      CDSET_1250.Active := True;

//      st_reqdte.Caption      := StrToDate3(CDSET_1250.FieldByName('REQ_DTE').asstring);   //의뢰일
      st_reqpsn.Caption      := CDSET_1250.FieldByName('NM').asstring;     //의뢰자
      st_reqdept.Caption     := CDSET_1250.FieldByName('REQ_DEPT').asstring; //의뢰부서
      st_reqdeptnm.Caption   := CDSET_1250.FieldByName('DEPT_NM').asstring; //의뢰부서명
      st_rsn.Caption         := CDSET_1250.FieldByName('RSN').asstring;          //연락처
      st_equip_mgtno.Caption := CDSET_1250.FieldByName('EQUIP_MGTNO').asstring;     //장비번호
      st_modelnm.Caption     := CDSET_1250.FieldByName('MODEL_NM').asstring;        //장비명
      st_sz.Caption          := CDSET_1250.FieldByName('SZ').asstring;              //규격
      st_lndrsn.Caption      := CDSET_1250.FieldByName('LND_RSN').asstring;        //대출사유
//
      begin
      if CDSET_1250.FieldByName('LND_DTE').asstring <> '' then
//      dtp_lnddte.Date := StrToDate2(CDSET_1250.FieldByName('LND_DTE').asstring)
      else
      dtp_lnddte.Date := Date;

      end;
      ed_lndusr.Text := CDSET_1250.FieldByName('LND_USR').asstring; //수령자
//      st_lndusrnm.Caption   := GetPsNm(ed_lndusr.Text);
      ed_recvid.Text := CDSET_1250.FieldByName('RECVID').asstring; //대출자
//      st_recvidnm.Caption   := GetPsNm(ed_recvid.Text);
    end;
  GG1250S0.Show;
end;


procedure TGG1230S0.BitBtn5Click(Sender: TObject);
begin
  if not(CDSet_1230.Active) then exit;
  if CDSet_1230.RecordCount < 1 then exit;

  if GG1260S0 = nil then
  GG1260S0 := TGG1260S0.Create(Application)
  else
  GG1260S0.WindowState := wsNormal;

  with GG1260S0 do
    begin
      CDSET_1260.Active := False;
      EP_1260.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO').value := CDSET_1230.FieldByName('EQUIP_MGTNO').asstring;     //장비번호
      EP_1260.SelectRPC.Params.ParamByName('I_REQ_DTE').value     := CDSET_1230.FieldByName('REQ_DTE').asstring;   //의뢰일
      EP_1260.SelectRPC.Params.ParamByName('I_REQ_DEPT').value    := CDSET_1230.FieldByName('REQ_DEPT').asstring; //의뢰부서
      CDSET_1260.Active := True;

      //st_reqdte.Caption     := StrToDate3(CDSET_1260.FieldByName('REQ_DTE').asstring);   //의뢰일
      //st_reqpsn.Caption      := CDSET_1260.FieldByName('REQ_PSN').asstring;     //의뢰자
      //st_reqdept.Caption     := CDSET_1260.FieldByName('REQ_DEPT').asstring; //의뢰부서
      //st_rsn.Caption         := CDSET_1260.FieldByName('RSN').asstring;          //연락처
      //st_equip_mgtno.Caption := CDSET_1260.FieldByName('EQUIP_MGTNO').asstring;     //장비번호
      //st_modelnm.Caption     := CDSET_1260.FieldByName('MODEL_NM').asstring;        //장비명
      //st_sz.Caption          := CDSET_1260.FieldByName('SZ').asstring;              //규격
      //st_lndrsn.Caption      := CDSET_1260.FieldByName('LND_RSN').asstring;        //대출사유
      //st_lnddte.Caption      := CDSET_1260.FieldByName('LND_DTE').asstring;
      //st_lndusr.Caption      := CDSET_1260.FieldByName('RECVID').asstring;
      //st_recvid.Caption      := CDSET_1260.FieldByName('LND_USR').asstring;
      //st_back_schdte.Caption := CDSET_1260.FieldByName('BACK_SCHDTE').asstring;

      begin
      if CDSET_1260.FieldByName('BACK_DTE').asstring <> '' then
//      dtp_backdte.Date := StrToDate2(CDSET_1260.FieldByName('BACK_DTE').asstring)
      else
      dtp_backdte.Date := Date;
      end;

      if CDSET_1260.FieldByName('back_equip_sts').asstring = '1' then rg_sts.itemindex := 1
                                                                 else rg_sts.itemindex := 0;

      memo1.Text := CDSET_1260.FieldByName('REMK').asstring;
      st_backusr.Caption := s_UserId; //CDSET_1260.FieldByName('BACK_REG_USR').asstring;
    end;
  GG1260S0.Show;
end;


procedure TGG1230S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1230S0 := nil;
  Action := caFree;
end;



procedure TGG1230S0.FormShow(Sender: TObject);
begin
  Dtp_f.Date := Date;
  Dtp_t.Date := Date;
end;


procedure TGG1230S0.bbt_QueryClick(Sender: TObject);
var i : integer;
begin
  if ed_req_dept.Text = '' then
  begin
  MessageDlg('의뢰부서를 입력하세요.!!', mtWarning, [mbOK],0);
  exit;
  end;

//  ShowWait(1);
  Application.ProcessMessages;
  with CDSET_1230 do
    begin
      Active := False;
      EP_1230.SelectRPC.Params.ParamByName('I_REQDEPT').value := ed_req_dept.Text;
      EP_1230.SelectRPC.Params.ParamByName('I_REQDTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
      EP_1230.SelectRPC.Params.ParamByName('I_REQDTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
      EP_1230.SelectRPC.Params.ParamByName('I_MGTDEPT').value := s_DeptCd;
      Active := True;
      IndexFieldNames := 'LND_DTE'; // 일자
      if RecordCount < 1 then
      begin
//        HideWait;
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;

    // 순번매기기
//      i := 0;
      DisableControls;
      First;
      while not EOF do
      begin
        Edit;
//        inc(i);
        FieldByName('lineno').Value := RecNo;//inttostr(i);
        Next;
      end;
      EnableControls;
    end;
//  HideWait;
end;



procedure TGG1230S0.ed_req_deptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    begin
//    ed_req_dept.Text      := UpperCase(ed_req_dept.Text);
//    st_req_deptnm.Caption := GetDeptNm(ed_req_dept.Text);
    end;
end;


procedure TGG1230S0.BitBtn2Click(Sender: TObject);
begin
  if not(CDSet_1230.Active) then exit;
  if CDSet_1230.RecordCount < 1 then exit;

  if CDSet_1230.State in [dsEdit, dsInsert] then CDSet_1230.Post;
  with CDSet_1230 do
  begin
    Edit;
//    rc := ApplyUpdates(0);
{    if rc <> 0 then
    begin
      ShowMessage('저장중 에러가 발생했습니다.');
      UndoLastChange(True);
      Exit;
    end;}
    showmessage('저장되었습니다 !');
  end;
end;

procedure TGG1230S0.BitBtn3Click(Sender: TObject);
begin
  if not(CDSet_1230.Active) then exit;
  if CDSet_1230.RecordCount < 1 then exit;

  if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    CDSET_1230.Delete;
{    rc := CDSET_1230.ApplyUpdates(0);
    if rc <> 0 then
    begin
      ShowMessage('삭제중 에러가 발생했습니다.');
      CDSET_1230.UndoLastChange(True);
      Exit;
    end;}
    ShowMessage('삭제되었습니다.')
  end;
end;

end.
