unit GG1250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, DBClient, Provider, EntProv,
  endbclient, eprovider;

type
  TGG1250S0 = class(TForm)
    bbt_Save: TBitBtn;
    bbt_Exit: TBitBtn;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    Panel1: TPanel;
    st_reqdte: TStaticText;
    st_reqdept: TStaticText;
    st_modelnm: TStaticText;
    st_equip_mgtno: TStaticText;
    st_lndrsn: TStaticText;
    st_rsn: TStaticText;
    st_reqpsn: TStaticText;
    st_sz: TStaticText;
    Label7: TLabel;
    dtp_lnddte: TDateTimePicker;
    Label11: TLabel;
    ed_recvid: TEdit;
    st_recvidnm: TStaticText;
    Label3: TLabel;
    ed_lndusr: TEdit;
    st_lndusrnm: TStaticText;
    EP_1250: TEnteraProvider;
    CDSET_1250: TClientDataSet;
    DS_1250: TDataSource;
    st_reqdeptnm: TStaticText;
    CDSET_1250EQUIP_MGTNO: TStringField;
    CDSET_1250REQ_DTE: TStringField;
    CDSET_1250REQ_DEPT: TStringField;
    CDSET_1250DEPT_NM: TStringField;
    CDSET_1250REQ_PSN: TStringField;
    CDSET_1250NM: TStringField;
    CDSET_1250RSN: TStringField;
    CDSET_1250LND_EXP_DTE: TStringField;
    CDSET_1250BACK_SCHDTE: TStringField;
    CDSET_1250LND_RSN: TStringField;
    CDSET_1250MODEL_NM: TStringField;
    CDSET_1250SZ: TStringField;
    CDSET_1250LND_DTE: TStringField;
    CDSET_1250RECVID: TStringField;
    CDSET_1250LND_USR: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_SaveClick(Sender: TObject);
    procedure ed_lndusrKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_recvidKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_lndusrKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1250S0: TGG1250S0;

implementation
uses GGDMT, GG1230T;


{$R *.DFM}

procedure TGG1250S0.bbt_ExitClick(Sender: TObject);
begin
  GG1250S0.Close;
end;

procedure TGG1250S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1250S0 := nil;
  Action := caFree;
end;

procedure TGG1250S0.bbt_SaveClick(Sender: TObject);
var
EQUIP_MGTNO, REQ_DTE, REQ_DEPT, LND_DTE, RECVID, LND_USR, CURR_EQUIP_LND : string;
begin
  if ed_lndusr.Text = '' then
  begin
  MessageDlg( '대출자를 입력하세요.',mtWarning,[mbOK],0 );
  ed_lndusr.SetFocus;
  exit;
  end;

  if ed_recvid.Text = '' then
  begin
  MessageDlg( '수령자를 입력하세요.',mtWarning,[mbOK],0 );
  ed_recvid.SetFocus;
  exit;
  end;

  //TP

 // if not(CDSet_1250.Active) then Exit;
 // with CDSet_1250 do
 // begin
 //   First;
 //   Edit;
 //   Post;
    EQUIP_MGTNO    := st_equip_mgtno.Caption;
//    REQ_DTE        := DateToStr2(strtodate(st_reqdte.Caption));
    REQ_DEPT       := st_reqdept.Caption;
    LND_DTE        := formatdatetime('yyyymmdd',dtp_lnddte.Date);
    RECVID         := ed_recvid.Text;
    LND_USR        := ed_lndusr.Text;
    CURR_EQUIP_LND := 'Y';
  //end;

//  rv := gga_t_01_008(EQUIP_MGTNO, REQ_DTE, REQ_DEPT, LND_DTE, RECVID, LND_USR, CURR_EQUIP_LND);

//  RpcCallNoError(Upd, rv, 'gga_t_01_008', RpcErrorMsg);

{  if rv = 0 then
     MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
  else
    begin
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      GG1230S0.CDSET_1230.Edit;
      GG1230S0.CDSET_1230.FieldByName('LND_DTE').Value := DateToStr2(dtp_lnddte.Date);
    //GG1230S0.CDSET_1230.ApplyUpdates(0);
    //GG1230S0.CDSET_1230.Refresh;

    end;
 }
  {///DA  gga_upd_GGRPRENT1250
  with CDSet_1250 do
  begin
    if State in [dsEdit] then Post;
    Edit;
    FieldByName('EQUIP_MGTNO').value := st_equip_mgtno.Caption;
    FieldByName('REQ_DTE').value := st_reqdte.Caption;
    FieldByName('REQ_DEPT').value := st_reqdept.Caption;
    FieldByName('LND_DTE').value := formatdatetime('yyyymmdd',dtp_lnddte.Date);
    FieldByName('LND_USR').value := ed_lndusr.Text;
    FieldByName('RECVID').value := ed_recvid.Text;
    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      showmessage('저장하지 못했습니다 !');
      UndoLastChange(True);
      Exit;
    end;
    showmessage('저장되었습니다 !');
  end;
  ///DA}
end;


procedure TGG1250S0.ed_lndusrKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
//  st_lndusrnm.Caption := GetPsNm(ed_lndusr.Text);
end;

procedure TGG1250S0.ed_recvidKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
//  st_recvidnm.Caption := GetPsNm(ed_recvid.Text);
end;

procedure TGG1250S0.ed_lndusrKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;

end.
