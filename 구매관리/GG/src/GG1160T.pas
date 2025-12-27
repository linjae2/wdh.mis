unit GG1160T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, DBClient,
  Provider, EntProv, DBSumLst, endbclient, eprovider, ADODB;

type
  TGG1160S0 = class(TForm)
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    dtp_f: TDateTimePicker;
    dtp_t: TDateTimePicker;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    PageControl1: TPageControl;
    Panel1: TPanel;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel2: TPanel;
    bbt_1140: TBitBtn;
    Panel3: TPanel;
    pn_Equip_Mgtno: TPanel;
    Panel4: TPanel;
    pnl_count: TPanel;
    Panel6: TPanel;
    pnl_summony: TPanel;
    EP_1160: TEnteraProvider;
    CDSET_1160_backup: TClientDataSet;
    DS_1160: TDataSource;
    CDSET_1160_backupREP_END_DTE: TStringField;
    CDSET_1160_backupEQUIP_MGTNO: TStringField;
    CDSET_1160_backupMODEL_NM: TStringField;
    CDSET_1160_backupASSET_OPER_DEPT: TStringField;
    CDSET_1160_backupDEPT_NM: TStringField;
    CDSET_1160_backupWRK_CTNT: TStringField;
    CDSET_1160_backupSUMMONY: TFloatField;
    CDSET_1160_backupREP_IN_MONY: TFloatField;
    CDSET_1160_backupOUT_CST: TFloatField;
    CDSET_1160_backupOUTREP_NUM: TIntegerField;
    CDSET_1160_backupOUTREP_TIM: TIntegerField;
    CDSET_1160_backupREP_WKMA_1: TStringField;
    CDSET_1160_backupREP_WKMA_2: TStringField;
    CDSET_1160_backupREP_WKMA_3: TStringField;
    CDSET_1160_backupDETAIL: TStringField;
    CDSET_1160_backupYN: TStringField;
    EP_1160_01: TEnteraProvider;
    CDSET_1160_01_1: TClientDataSet;
    DS_1160_01: TDataSource;
    DBSumList1: TDBSumList;
    CDSET_1160_01_1A_EQUIP_MGTNO: TStringField;
    CDSET_1160_01_1A_CHK_DTE: TStringField;
    CDSET_1160_01_1B_ASSET_USE_DEPT: TStringField;
    CDSET_1160_01_1C_MODEL_NM: TStringField;
    CDSET_1160_01_1D_DEPT_NM: TStringField;
    CDSET_1160: TADOQuery;
    CDSET_1160REP_END_DTE: TStringField;
    CDSET_1160EQUIP_MGTNO: TStringField;
    CDSET_1160MODEL_NM: TStringField;
    CDSET_1160ASSET_OPER_DEPT: TStringField;
    CDSET_1160DEPT_NM: TStringField;
    CDSET_1160WRK_CTNT: TStringField;
    CDSET_1160SUMMONY: TFloatField;
    CDSET_1160REP_IN_MONY: TFloatField;
    CDSET_1160OUT_CST: TFloatField;
    CDSET_1160OUTREP_NUM: TIntegerField;
    CDSET_1160OUTREP_TIM: TIntegerField;
    CDSET_1160REP_WKMA_1: TStringField;
    CDSET_1160REP_WKMA_2: TStringField;
    CDSET_1160REP_WKMA_3: TStringField;
    CDSET_1160DETAIL: TStringField;
    CDSET_1160YN: TStringField;
    CDSET_1160_01: TADOQuery;
    CDSET_1160_01A_EQUIP_MGTNO: TStringField;
    CDSET_1160_01A_CHK_DTE: TStringField;
    CDSET_1160_01B_ASSET_USE_DEPT: TStringField;
    CDSET_1160_01C_MODEL_NM: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_1140Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSET_1160_backupCalcFields(DataSet: TDataSet);
    procedure PageControl1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1160S0: TGG1160S0;

implementation

uses GG1140T, GGDMT, Gewait;

{$R *.DFM}

procedure TGG1160S0.bbt_ExitClick(Sender: TObject);
begin
  GG1160S0.Close;
end;

procedure TGG1160S0.bbt_1140Click(Sender: TObject);
var
j : integer;
begin
  if not(CDSet_1160.Active) then exit;
  if CDSet_1160.RecordCount < 1 then exit;

  if GG1140S0 = nil then
  begin
    GG1140S0 := TGG1140S0.Create(Application);
    GG1140S0.Show;
  end
  else
  begin
    GG1140S0.WindowState := wsNormal;
    GG1140S0.Show;
  end;

  //with GG1140S0 do
  //begin
  //  if (Components[j] is TDBMemo) then (Components[j] as TDBMemo).DataSource = DS_1160
  //  if (Components[j] is TDBText) then (Components[j] as TDBText).DataSource = DS_1160
  //end;

  GG1140S0.DBMemo1.DataSource := DS_1160;
  GG1140S0.DBMemo2.DataSource := DS_1160;
  GG1140S0.DBText1.DataSource := DS_1160;
  GG1140S0.DBText2.DataSource := DS_1160;
  GG1140S0.DBText3.DataSource := DS_1160;
  GG1140S0.DBText4.DataSource := DS_1160;
  GG1140S0.DBText5.DataSource := DS_1160;
  GG1140S0.DBText6.DataSource := GG1160S0.DS_1160;
  GG1140S0.DBText7.DataSource := GG1160S0.DS_1160;
end;


procedure TGG1160S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1160S0 := nil;
  Action := caFree;
end;



procedure TGG1160S0.FormShow(Sender: TObject);
begin
  dtp_f.Date := Date;
  dtp_t.Date := Date;
end;


procedure TGG1160S0.bbt_QueryClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;
  
  if PageControl1.ActivePage = Tabsheet1  then //관리항목
    begin
    CDSET_1160.Active := False;
    CDSET_1160.Parameters.ParamByName('REP_END_DTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
    CDSET_1160.Parameters.ParamByName('REP_END_DTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
    CDSET_1160.Parameters.ParamByName('I_MGTDEPT').value := s_DeptCd;
    CDSET_1160.Active := True;
    pnl_summony.Caption := formatfloat('#,##0', DBSumList1.SumCollection.items[0].SumValue);
    pnl_count.Caption := formatfloat('#,##0', CDSET_1160.RecordCount);
    if CDSET_1160.RecordCount < 1 then
    MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
    end
  else
    begin
    CDSET_1160_01.Active := False;       
    CDSET_1160_01.Parameters.ParamByName('I_CHK_DTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
    CDSET_1160_01.Parameters.ParamByName('I_CHK_DTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
    CDSET_1160_01.Active := True;
    pn_Equip_Mgtno.Caption := formatfloat('#,##0', CDSET_1160_01.RecordCount);
    if CDSET_1160_01.RecordCount < 1 then
    MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
    end;
  HideWait();
end;

procedure TGG1160S0.CDSET_1160_backupCalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    if FieldByName('OUT_CST').AsFloat <> 0 then
    FieldByName('YN').value    := 'Y';
  end;
end;

procedure TGG1160S0.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePage = Tabsheet1  then //수리완료
    Label1.Caption := '수리완료현황'
  else if PageControl1.ActivePage = Tabsheet2 then  //예방정비작업
    Label1.Caption := '예방점검현황'
end;

end.
