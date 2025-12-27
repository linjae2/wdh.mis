unit GG1260T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, DBClient, Provider, EntProv,
  DBCtrls, endbclient, eprovider;

type
  TGG1260S0 = class(TForm)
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
    Label17: TLabel;
    Panel1: TPanel;
    Label18: TLabel;
    dtp_backdte: TDateTimePicker;
    Label7: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    st_backusr: TStaticText;
    Label16: TLabel;
    EP_1260: TEnteraProvider;
    CDSET_1260: TClientDataSet;
    DS_1260: TDataSource;
    CDSET_1260EQUIP_MGTNO: TStringField;
    CDSET_1260REQ_DTE: TStringField;
    CDSET_1260REQ_DEPT: TStringField;
    CDSET_1260REQ_PSN: TStringField;
    CDSET_1260RSN: TStringField;
    CDSET_1260LND_EXP_DTE: TStringField;
    CDSET_1260BACK_SCHDTE: TStringField;
    CDSET_1260MODEL_NM: TStringField;
    CDSET_1260SZ: TStringField;
    CDSET_1260LND_DTE: TStringField;
    CDSET_1260RECVID: TStringField;
    CDSET_1260LND_USR: TStringField;
    CDSET_1260BACK_DTE: TStringField;
    CDSET_1260BACK_EQUIP_STS: TStringField;
    CDSET_1260REMK: TStringField;
    CDSET_1260BACK_REG_USR: TStringField;
    CDSET_1260EDIT_ID: TStringField;
    CDSET_1260LND_RSN: TStringField;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    DBText10: TDBText;
    DBText11: TDBText;
    DBText12: TDBText;
    Memo1: TMemo;
    rg_sts: TRadioGroup;
    CDSET_1260DEPT_NM: TStringField;
    DBText14: TDBText;
    st_req_psn: TStaticText;
    st_recvid: TStaticText;
    st_lnd_usr: TStaticText;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_SaveClick(Sender: TObject);
    procedure dtp_backdteKeyPress(Sender: TObject; var Key: Char);
    procedure FormPaint(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1260S0: TGG1260S0;

implementation
uses GGDMT, GG1230T;
{$R *.DFM}

procedure TGG1260S0.bbt_ExitClick(Sender: TObject);
begin
  GG1260S0.Close;
end;

procedure TGG1260S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin

  

  GG1260S0 := nil;
  Action := caFree;
end;

procedure TGG1260S0.bbt_SaveClick(Sender: TObject);
var
EQUIP_MGTNO, REQ_DTE, REQ_DEPT, BACK_DTE, BACK_EQUIP_STS, REMK, BACK_REG_USR, CURR_EQUIP_LND : string;
begin
  EQUIP_MGTNO    := DBText5.Field.Text;
  REQ_DTE        := DBText1.Field.Text; //DateToStr2(strtodate(st_reqdte.Caption));
  REQ_DEPT       := DBText3.Field.Text; //st_reqdept.Caption;
  BACK_DTE       :=  formatdatetime('yyyymmdd',dtp_backdte.Date);
  if rg_sts.ItemIndex = 0 then BACK_EQUIP_STS := '0'
                          else BACK_EQUIP_STS := '1';
  REMK           := Memo1.Text;
  BACK_REG_USR   := st_backusr.Caption;
  CURR_EQUIP_LND := 'N';


//  rv := gga_t_01_009(EQUIP_MGTNO, REQ_DTE, REQ_DEPT, BACK_DTE, BACK_EQUIP_STS, REMK, BACK_REG_USR, CURR_EQUIP_LND);

//  RpcCallNoError(Upd, rv, 'gga_t_01_009', RpcErrorMsg);

{  if rv = 0 then
     MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
  else
    begin
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      GG1230S0.CDSET_1230.Edit;
      GG1230S0.CDSET_1230.FieldByName('BACK_DTE').Value := DateToStr2(dtp_backdte.Date);
      //GG1230S0.CDSET_1230.ApplyUpdates(0);
      //GG1230S0.CDSET_1230.Refresh;
    end;}
  {with CDSet_1260 do
  begin
    if State in [dsEdit] then Post;
    Edit;
    FieldByName('EQUIP_MGTNO').value := st_equip_mgtno.Caption;
    FieldByName('REQ_DTE').value     := st_reqdte.Caption;
    FieldByName('REQ_DEPT').value    := st_reqdept.Caption;
    FieldByName('BACK_DTE').value    := formatdatetime('yyyymmdd',dtp_backdte.Date);
    if rg_sts.ItemIndex = 0 then
    FieldByName('BACK_EQUIP_STS').value := '0'
    else
    FieldByName('BACK_EQUIP_STS').value := '1';
    FieldByName('REMK').value           := Memo1.Text;
    FieldByName('BACK_REG_USR').value   := st_backusr.Caption;


    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      showmessage('저장하지 못했습니다 !');
      UndoLastChange(True);
      Exit;
    end;
    showmessage('저장되었습니다 !');
  end;}
end;

procedure TGG1260S0.dtp_backdteKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;

procedure TGG1260S0.FormPaint(Sender: TObject);
begin
  //st_req_psn.Caption   := GetPsNm(DBText2.Field.Text);
  //st_recvid.Caption    :=  GetPsNm(DBText10.Field.Text);
  //st_lnd_usr.Caption   := GetPsNm(DBText11.Field.Text);
end;



end.
