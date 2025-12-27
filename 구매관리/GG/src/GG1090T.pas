unit GG1090T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, DBClient, Provider, EntProv,
  DBCtrls, endbclient, eprovider;

type
  TGG1090S0 = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    ed_req_dept: TEdit;
    ed_req_ps: TEdit;
    ed_mgtno: TEdit;
    ed_req_ctnt: TEdit;
    ed_remk: TEdit;
    ed_rsn: TEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    st_req_psnm: TStaticText;
    st_modelnm: TStaticText;
    st_sz: TStaticText;
    st_req_dte: TStaticText;
    st_req_reqno: TStaticText;
    StaticText9: TStaticText;
    Label4: TLabel;
    sbt_1030: TSpeedButton;
    EP_1090: TEnteraProvider;
    CDSET_1090: TClientDataSet;
    DS_1090: TDataSource;
    EP_REP: TEnteraProvider;
    CDSET_REP: TClientDataSet;
    DS_REP: TDataSource;
    CDSet_Cloned: TClientDataSet;
    EP_REQNO: TEnteraProvider;
    CDSET_REQNO: TClientDataSet;
    DS_REQNO: TDataSource;
    CDSET_REQNOEQUIP_MGTNO: TStringField;
    CDSET_REQNOREQ_NO: TStringField;
    EP_BASE: TEnteraProvider;
    CDSET_BASE: TClientDataSet;
    DS_BASE: TDataSource;
    st_dept: TStaticText;
    DBLuCbo: TDBLookupComboBox;
    BBtSAVE: TBitBtn;
    CDSET_REPEQUIP_MGTNO: TStringField;
    CDSET_REPREQ_NO: TStringField;
    CDSET_REPREP_REQ_DTETM: TStringField;
    CDSET_REPREQ_DEPT: TStringField;
    CDSET_REPREQ_CTNT: TStringField;
    CDSET_REPREP_REQ_PSN: TStringField;
    CDSET_REPRSN: TStringField;
    CDSET_REPREMK: TStringField;
    CDSET_REPACPT_DTE: TStringField;
    EP_1090_01: TEnteraProvider;
    CDSET_1090_01: TClientDataSet;
    CDSET_1090_01MGTNO: TStringField;
    CDSET_1090_01ASSET_OPER_DEPT: TStringField;
    CDSET_1090_01ASSET_USE_DEPT: TStringField;
    CDSET_REPREP_DID: TStringField;
    EP_U: TEnteraProvider;
    CDSET_U: TClientDataSet;
    CDSET_1090MGTNO: TStringField;
    CDSET_1090MODEL_NM: TStringField;
    CDSET_1090SZ: TStringField;
    CDSET_1090MGTDEPT: TStringField;
    EP1: TEnteraProvider;
    CDSET1: TClientDataSet;
    CDSET_UMGTNO: TStringField;
    CDSET_UMODEL_NM: TStringField;
    CDSET_USZ: TStringField;
    CDSET_UMGTDEPT: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbt_1030Click(Sender: TObject);
    procedure ed_req_deptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_mgtnoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_req_psKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSET_REPNewRecord(DataSet: TDataSet);
    procedure ed_req_deptKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure DBLuCboClick(Sender: TObject);
    procedure BBtSAVEClick(Sender: TObject);
  private
    function IsCdDup : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1090S0: TGG1090S0;

implementation

uses GG1030T, GGDMT;

{$R *.DFM}

function TGG1090S0.IsCdDup : Boolean;
var
  MGTNO, REQNO : String;
begin
  Result := False;
  with CDSet_REP do
  begin
    MGTNO := ed_mgtno.Text;
    REQNO := st_req_reqno.Caption;
    CDSet_Cloned.CloneCursor(CDSet_REP, False);
{    if CDSet_REP.Locate('EQUIP_MGTNO;REQ_NO',VarArrayOf([MGTNO, REQNO]) ,[]) then
    begin
      ShowMessage('수리의뢰일 이미 등록되었습니다.');
      Cancel;
      Result := True;
      exit;
    end
    else Result := False;}
  end;
end;


procedure TGG1090S0.bbt_ExitClick(Sender: TObject);
begin
  GG1090S0.Close;
end;

procedure TGG1090S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1090S0 := nil;
  Action := caFree;
end;

procedure TGG1090S0.sbt_1030Click(Sender: TObject);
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

procedure TGG1090S0.ed_req_deptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //if key = VK_RETURN then
  //st_req_deptnm.Caption := GetDeptNm(ed_req_dept.Text);
end;

procedure TGG1090S0.ed_mgtnoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
sdept, incno : string;
begin
  if key = Vk_Return then
  begin
  if ed_mgtno.Text = '' then exit;

  // 장비번호가 장비기본정보 테이블에 등록되었는지 여부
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
        ed_req_ctnt.Text := '';
        ed_remk.Text := '';
        ed_rsn.Text := '';
        st_req_dte.Caption := '';
        st_req_reqno.Caption := '';
        st_dept.Caption := '';
        ed_mgtno.SelectAll;
        ed_mgtno.Setfocus;
        exit;
      end;
    end;

  ///////////////////////////// 장비의 의뢰부서가 (NU, PNU)인지 확인, 참이면
  CDSET_1090_01.Active := False;
  EP_1090_01.SelectRPC.Params.ParamByName('I_MGTNO').value := ed_mgtno.Text;
  CDSET_1090_01.Active := True;
  if (CDSET_1090_01.FieldByName('ASSET_OPER_DEPT').AsString = 'NU') or
     (CDSET_1090_01.FieldByName('ASSET_OPER_DEPT').AsString = 'PNU') then
  begin

      CDSET_U.Active := False;
      EP_U.SelectRPC.Params.ParamByName('I_MGTNO').value := ed_mgtno.Text;
      EP_U.SelectRPC.Params.ParamByName('I_USE_DEPT').value := ed_req_dept.Text;
      CDSET_U.Active := True;

      if CDSET_U.RecordCount < 1 then
      begin
        // 장비번호와 의뢰부서가 match되지 않을때 (부서를 잘못 입력시)==> 장비의 부서를 알려준다.
        begin
        //CDSET_1090_01.Active := False;
        //EP_1090_01.SelectRPC.Params.ParamByName('I_MGTNO').value := ed_mgtno.Text;
        //CDSET_1090_01.Active := True;
        MessageDlg('사용부서' + CDSET_1090_01.FieldByName('ASSET_USE_DEPT').AsString + '의 장비번호입니다.!!', mtInformation, [mbOK],0);
        end;
        st_modelnm.Caption := '';
        st_sz.Caption := '';
        ed_req_ctnt.Text := '';
        ed_remk.Text := '';
        ed_rsn.Text := '';
        st_req_dte.Caption := '';
        st_req_reqno.Caption := '';
        st_dept.Caption := '';
        ed_mgtno.SelectAll;
        ed_mgtno.Setfocus;
        exit;
      end;

      st_dept.Caption := CDSET_U.FieldByName('MGTDEPT').AsString;
      begin
      if CDSET_U.FieldByName('MGTDEPT').AsString = 'HIT' then
      sdept := 'CC'

      else
      sdept := CDSET_U.FieldByName('MGTDEPT').AsString;
      end;
      st_modelnm.Caption := CDSET_U.FieldByName('MODEL_NM').AsString;
      st_sz.Caption := CDSET_U.FieldByName('SZ').AsString;

  ////////////////////////////NU, PNU
  end
  else


  //////////////////////////////////////////////////////////////////////////
  // 맞는 자료인지 체크 (장비번호가 의뢰부서에 속하고 BE, HIT의 장비인지 )
  //with CDSET_1090 do
  begin
      CDSET_1090.Active := False;
      EP_1090.SelectRPC.Params.ParamByName('I_MGTNO').value := ed_mgtno.Text;
      EP_1090.SelectRPC.Params.ParamByName('I_OPER_DEPT').value := ed_req_dept.Text;
      CDSET_1090.Active := True;

      if CDSET_1090.RecordCount < 1 then
      begin
        // 장비번호와 의뢰부서가 match되지 않을때 (부서를 잘못 입력시)==> 장비의 부서를 알려준다.
        begin

        //CDSET_1090_01.Active := False;
        //EP_1090_01.SelectRPC.Params.ParamByName('I_MGTNO').value := ed_mgtno.Text;
        //CDSET_1090_01.Active := True;
        MessageDlg('운영부서' + CDSET_1090_01.FieldByName('ASSET_OPER_DEPT').AsString + '의 장비번호입니다.!!', mtInformation, [mbOK],0);
        end;
        st_modelnm.Caption := '';
        st_sz.Caption := '';
        ed_req_ctnt.Text := '';
        ed_remk.Text := '';
        ed_rsn.Text := '';
        st_req_dte.Caption := '';
        st_req_reqno.Caption := '';
        st_dept.Caption := '';
        ed_mgtno.SelectAll;
        ed_mgtno.Setfocus;
        exit;
      end;

      st_dept.Caption := CDSET_1090.FieldByName('MGTDEPT').AsString;
      begin
      if CDSET_1090.FieldByName('MGTDEPT').AsString = 'HIT' then
      sdept := 'CC'

      else
      sdept := CDSET_1090.FieldByName('MGTDEPT').AsString;
      end;
      st_modelnm.Caption := CDSET_1090.FieldByName('MODEL_NM').AsString;
      st_sz.Caption := CDSET_1090.FieldByName('SZ').AsString;
  end;
  ///////////////////////////////////////////////////////////////////


  // 의뢰일자(오늘) 의뢰번호(자동생성)
  st_req_dte.Caption := datetostr(date);
  with CDSET_REQNO do
    begin
      Active := False;
      EP_REQNO.SelectRPC.Params.ParamByName('I_REQNO').value := sdept + copy(datetostr(date),1,4) + '%';
      Active := True;
      IndexFieldNames := 'REQ_NO';

      if RecordCount < 1 then
      begin
      st_req_reqno.Caption := sdept + copy(datetostr(date),1,4) + '0001';
      end
      else
      begin
      Last;
      incno := formatfloat('0000', strtoint(copy(FieldByName('REQ_NO').AsString,7,10)) + 1);
      st_req_reqno.Caption := sdept + copy(datetostr(date),1,4) + incno;
      end;
    end;
  end;

end;

procedure TGG1090S0.ed_req_psKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
//  st_req_psnm.Caption := GetPsNm(ed_req_ps.Text);
end;

procedure TGG1090S0.CDSET_REPNewRecord(DataSet: TDataSet);
begin
  CDSET_REP.FieldByName('EQUIP_MGTNO').value := ed_mgtno.Text;   //장비관리번호
  CDSET_REP.FieldByName('REQ_NO').value := st_req_reqno.Caption; //수리의뢰번호
end;

procedure TGG1090S0.ed_req_deptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if TEdit(Sender) = ed_req_dept then
    begin
      DBLUCbo.KeyValue := ed_req_dept.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;

  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;

procedure TGG1090S0.FormShow(Sender: TObject);
begin
  //ed_req_dept.SetFocus;
 { with GGDMS, CDSet_USE do
  begin
    //combx_UseDept.Clear;
    if not(Active) then Open;
    //First;
    //while not EOF do
    //begin
    //  combx_UseDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 사용부서코드
    //  Next;
    //end;
  end;}

end;

procedure TGG1090S0.DBLuCboClick(Sender: TObject);
begin
  ed_req_dept.Text := DBLuCbo.KeyValue;
end;

procedure TGG1090S0.BBtSAVEClick(Sender: TObject);
var
sDeptCd : string;
begin
  if  (ed_req_dept.Text = '') or (ed_req_ps.Text = '') then
  begin
    MessageDlg('의뢰부서, 의뢰자를 입력하세요.!!', mtWarning, [mbOK],0);
    exit;
  end;

  if (ed_mgtno.Text = '') or (st_req_reqno.Caption = '') then
  begin
    MessageDlg('장비번호를 입력하고 enter키를 누르세요.!', mtWarning, [mbOK],0);
    exit;
  end;

  if CDSET_REP.Active = false then CDSET_REP.Active := True;
  if IsCdDup then exit;

   // 수리의뢰등록
  if CDSET_REP.State in [dsEdit, dsInsert] then CDSET_REP.Post;
  with CDSET_REP do
  begin
    Append;
    FieldByName('REP_REQ_DTETM').value := formatdatetime('yyyymmdd',strtodate(st_req_dte.Caption));  //수뢰의뢰일시

    //만약에 userid의 부서가 BE이면접수일자 저장
    CDSET1.Active := False;
    EP1.SelectRPC.Params.ParamByName('I_ID').value := ed_req_ps.Text;
    CDSET1.Active := True;
    sDeptCd := CDSET1.FieldByName('DEPT_CD').AsString;

    if (sDeptCd = 'BE') or (sDeptCd = 'HIT')  then
    begin
    FieldByName('acpt_dte').value := formatdatetime('yyyymmdd',strtodate(st_req_dte.Caption));//수리접수일
    FieldByName('rep_did').value := ed_req_ps.Text;  // 수리담당자
    end
    else
    begin
    FieldByName('acpt_dte').value := '';
    FieldByName('rep_did').value := '';
    end;

    FieldByName('REQ_DEPT').value      := ed_req_dept.Text;    // 수뢰의뢰부서
    FieldByName('REQ_CTNT').value      := ed_req_ctnt.Text;    // 수리의뢰내역
    FieldByName('REP_REQ_PSN').value   := ed_req_ps.Text;      //수리의뢰자
    FieldByName('RSN').value           := ed_rsn.Text;         //원내연락처
    FieldByName('REMK').value          := ed_remk.Text;        //특기사항

{    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      ShowMessage('저장중 에러가 발생했습니다.');
      UndoLastChange(True);
      Exit;
    end;
    showmessage('저장되었습니다 !');}
  end;


end;

end.
