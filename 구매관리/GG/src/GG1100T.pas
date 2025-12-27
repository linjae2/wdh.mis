unit GG1100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, Db, DBClient,
  Provider, EntProv, endbclient, eprovider, ADODB;

type
  TGG1100S0 = class(TForm)
    bbt_Query: TBitBtn;
    bbt_1110: TBitBtn;
    bbt_Exit: TBitBtn;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Label42: TLabel;
    Label44: TLabel;
    dtp_f: TDateTimePicker;
    dtp_t: TDateTimePicker;
    EP_1100: TEnteraProvider;
    DS_1100: TDataSource;
    Timer1: TTimer;
    Panel2: TPanel;
    EP_TIME: TEnteraProvider;
    CDSET_TIME: TClientDataSet;
    Panel3: TPanel;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    CDSET_1100: TADOQuery;
    CDSET_1100CODEGUBN: TStringField;
    CDSET_1100CCD: TStringField;
    CDSET_1100CODNAME: TStringField;
    CDSET_1100flag: TStringField;
    function  SelectSystemInfo:integer;
    procedure bbt_1110Click(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
  private
    //function  SelectSystemInfo:Boolean;
    procedure autoquery;
    { Private declarations }
  public

    { Public declarations }
  end;

var
  GG1100S0: TGG1100S0;
  g_Interval : integer;
implementation

uses GG1110T, GGDMT,GG1100B0;

{$R *.DFM}

function  TGG1100S0.SelectSystemInfo:integer;
var
sTim : integer;
begin
  Result     := 0;
{  CDSET_TIME.Active := False;
  EP_TIME.SelectRPC.Params.ParamByName('I_CODEGUBN').value := '143';
  EP_TIME.SelectRPC.Params.ParamByName('I_CCD').value := '01';
  CDSET_TIME.Active := True;
  sTim := strtoint(CDSET_TIME.FieldByName('CODNAME').asstring);
  g_Interval := sTim * 60 * 1000;  // 자동검색간격 분}
  Result := g_Interval;
end;

procedure TGG1100S0.autoquery;
var
i : integer;
begin
//  with CDSET_1100 do
//    begin
//      Active := False;
{      EP_1100.SelectRPC.Params.ParamByName('I_REQDTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
      EP_1100.SelectRPC.Params.ParamByName('I_REQDTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
      EP_1100.SelectRPC.Params.ParamByName('I_MGTDEPT').value  := s_DeptCd;}
//      Active := True;

 //     IndexFieldNames := 'ACPT_DTE;REQ_DEPT'; // 접수일자 의뢰부서

      {if (FieldByName('asset_oper_dept').Value = 'NU') or
         (FieldByName('asset_oper_dept').Value = 'PNU') then
      cdset_1100lu_operdept_nm.KeyFields := 'ASSET_USE_DEPT'
      else
      cdset_1100lu_operdept_nm.KeyFields := 'ASSET_OPER_DEPT';}




    {  if RecordCount < 1 then
      begin
        panel2.Caption := '신규수리요청: 0 건';
        exit;
      end
      else
      begin
      panel2.Caption := '신규수리요청: ' + inttostr(recordcount) + ' 건';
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
      }
//  end;
end;


procedure TGG1100S0.bbt_1110Click(Sender: TObject);
begin
  if not(CDSet_1100.Active) then exit;
  if CDSet_1100.RecordCount < 1 then exit;

  if GG1110S0 = nil then
  begin
    GG1110S0 := TGG1110S0.Create(Application);
    with CDSET_1100 do
    begin
    GG1110S0.st_req_dtetm.Caption   := FieldByName('REP_REQ_DTETM').asstring;   //의뢰일
    GG1110S0.st_req_psn.Caption     := FieldByName('REP_REQ_PSN').asstring;     //의뢰자
    GG1110S0.st_req_dept.Caption    := FieldByName('ASSET_OPER_DEPT').asstring; //의뢰부서
    GG1110S0.st_req_no.Caption      := FieldByName('REQ_NO').asstring;          //의뢰번호
    GG1110S0.st_equip_mgtno.Caption := FieldByName('EQUIP_MGTNO').asstring;     //장비번호
    GG1110S0.st_rsn.Caption         := FieldByName('RSN').asstring;             //연락처
    GG1110S0.st_modelnm.Caption     := FieldByName('MODEL_NM').asstring;        //장비명
    GG1110S0.st_sz.Caption          := FieldByName('SZ').asstring;              //규격
    GG1110S0.st_req_ctnt.Caption    := FieldByName('REQ_CTNT').asstring;        //의뢰내역
    GG1110S0.st_remk.Caption        := FieldByName('REMK').asstring;            //특기사항
    begin
      if FieldByName('ACPT_DTE').asstring <> '' then
//      GG1110S0.dtp_acptdte.Date := StrToDate2(FieldByName('ACPT_DTE').asstring)
      else
      GG1110S0.dtp_acptdte.Date := Date;
    end;
    GG1110S0.ed_rep_did.Text := FieldByName('REP_DID').asstring;
 //   GG1110S0.st_req_psnm.Caption := GetPsNm(GG1110S0.ed_rep_did.Text);
    GG1110S0.Show;
  end;
  end
  else
  begin
    GG1110S0.WindowState := wsNormal;
    with CDSET_1100 do
    begin
    GG1110S0.st_req_dtetm.Caption   := FieldByName('REP_REQ_DTETM').asstring;   //의뢰일
    GG1110S0.st_req_psn.Caption     := FieldByName('REP_REQ_PSN').asstring;     //의뢰자
    GG1110S0.st_req_dept.Caption    := FieldByName('ASSET_OPER_DEPT').asstring; //의뢰부서
    GG1110S0.st_req_no.Caption      := FieldByName('REQ_NO').asstring;          //의뢰번호
    GG1110S0.st_equip_mgtno.Caption := FieldByName('EQUIP_MGTNO').asstring;     //장비번호
    GG1110S0.st_rsn.Caption         := FieldByName('RSN').asstring;             //연락처
    GG1110S0.st_modelnm.Caption     := FieldByName('MODEL_NM').asstring;        //장비명
    GG1110S0.st_sz.Caption          := FieldByName('SZ').asstring;              //규격
    GG1110S0.st_req_ctnt.Caption    := FieldByName('REQ_CTNT').asstring;        //의뢰내역
    GG1110S0.st_remk.Caption        := FieldByName('REMK').asstring;            //특기사항
    begin
      if FieldByName('ACPT_DTE').asstring <> '' then
//      GG1110S0.dtp_acptdte.Date := StrToDate2(FieldByName('ACPT_DTE').asstring)
      else
      GG1110S0.dtp_acptdte.Date := Date;
    end;
    GG1110S0.ed_rep_did.Text := FieldByName('REP_DID').asstring;
    end;
    GG1110S0.Show;
  end;
end;



procedure TGG1100S0.bbt_ExitClick(Sender: TObject);
begin
  GG1100S0.Close;
end;



procedure TGG1100S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1100S0 := nil;
  Action := caFree;
end;



procedure TGG1100S0.FormShow(Sender: TObject);
begin
  dtp_f.Date := Date;
  dtp_t.Date := Date;
  g_Interval := SelectSystemInfo;
  autoquery;
  Timer1.Interval := g_Interval;
end;



procedure TGG1100S0.bbt_QueryClick(Sender: TObject);
var i : integer;
begin
//  ShowWait(1);
  Application.ProcessMessages;
  with CDSET_1100 do
    begin
      Active := False;
{      EP_1100.SelectRPC.Params.ParamByName('I_REQDTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
      EP_1100.SelectRPC.Params.ParamByName('I_REQDTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
      EP_1100.SelectRPC.Params.ParamByName('I_MGTDEPT').value  := s_DeptCd;
      Active := True;
 }
  //    IndexFieldNames := 'ACPT_DTE;REQ_DEPT'; // 접수일자 의뢰부서

      {if (FieldByName('asset_oper_dept').Value = 'NU') or
         (FieldByName('asset_oper_dept').Value = 'PNU') then
      cdset_1100lu_operdept_nm.KeyFields := 'ASSET_USE_DEPT'
      else
      cdset_1100lu_operdept_nm.KeyFields := 'ASSET_OPER_DEPT'; }


      if RecordCount < 1 then
      begin
//        HideWait;
        panel2.Caption := '신규수리요청: 0 건';
        exit;
      end
      else
      begin
      panel2.Caption := '신규수리요청: ' + inttostr(recordcount) + ' 건';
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



procedure TGG1100S0.Timer1Timer(Sender: TObject);
VAR
sREQ_NO : string;
i : integer;
begin
  //showmessage('타이머작동');
  if CDSET_1100.Active = True then
  begin
    if CDSET_1100.recordcount <> 0 then
    sREQ_NO := CDSET_1100.FieldByName('REQ_NO').Value;
  end;

  autoquery;

  if CDSET_1100.Active = True then
  begin
    if CDSET_1100.recordcount <> 0 then
    CDSET_1100.Locate('REQ_NO', sREQ_NO, []);
  end;
end;



procedure TGG1100S0.bbt_PreviewClick(Sender: TObject);
begin

  if (CDSET_1100.Active = False) or (CDSET_1100.RecordCount < 1) then
  begin
  showmessage('자료가 없습니다.');
  exit;
  end;

//  GG1100R0 := TGG1100R0.Create(Application);

//  GG1100R0.CDSET_1100.Data := CDSET_1100.Data;
//  GG1100R0.CDSet_1100.IndexFieldNames := 'ACPT_DTE;REQ_DEPT'; // 접수일자 의뢰부서

    if TBitBtn(Sender).Name = 'bbt_Preview' then
      GG1100R0.QuickRep1.Preview
    else
      GG1100R0.QuickRep1.Print;

    GG1100R0.Close;
end;

end.
