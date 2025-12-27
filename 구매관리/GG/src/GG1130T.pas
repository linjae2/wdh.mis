unit GG1130T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGrids, ExtCtrls, StdCtrls, Buttons, DBCtrls, Db,
  DBClient, Provider, EntProv, DBSumLst, endbclient, eprovider, ADODB;

type
  TGG1130S0 = class(TForm)
    bbt_Query1: TBitBtn;
    bbt_Exit1: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    bbt_Query2: TBitBtn;
    bbt_Exit2: TBitBtn;
    dtp_f: TDateTimePicker;
    dtp_t: TDateTimePicker;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    DBGrid3: TDBGrid;
    st_mgtno: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    PageControl1: TPageControl;
    PageControl2: TPageControl;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    st_cnt1: TStaticText;
    st_cnt2: TStaticText;
    st_cnt3: TStaticText;
    st_incnt: TStaticText;
    st_outcnt: TStaticText;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    sbt_1030: TSpeedButton;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    EP_1130: TEnteraProvider;
    CDSET_1130_backup: TClientDataSet;
    DS_1130: TDataSource;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    DBText10: TDBText;
    dbrg_equipgrd: TDBRadioGroup;
    EP_ACC: TEnteraProvider;
    CDSET_ACC_backup: TClientDataSet;
    DS_ACC: TDataSource;
    CDSET_ACC_backuplineno: TStringField;
    CDSET_ACC_backupSEQNO: TFloatField;
    CDSET_ACC_backupMODEL_NM: TStringField;
    CDSET_ACC_backupACQ_DTE: TStringField;
    CDSET_ACC_backupVENDOR_CD: TStringField;
    EP_REP: TEnteraProvider;
    CDSET_REP_backup: TClientDataSet;
    DS_REP: TDataSource;
    CDSET_REP_backuplineno: TStringField;
    CDSET_REP_backupEQUIP_MGTNO: TStringField;
    CDSET_REP_backupREP_REQ_DTETM: TStringField;
    CDSET_REP_backupREP_STR_DTE: TStringField;
    CDSET_REP_backupREP_END_DTE: TStringField;
    CDSET_REP_backupDOWN_DTNU: TIntegerField;
    CDSET_REP_backupDSOR_TPCD: TStringField;
    CDSET_REP_backupAFTER_RK: TStringField;
    CDSET_REP_backupDETAIL: TStringField;
    CDSET_REP_backupOUTREP_NUM: TIntegerField;
    CDSET_REP_backupOUTREP_TIM: TIntegerField;
    CDSET_REP_backupWRK_CTNT: TStringField;
    CDSET_REP_backupREP_WKMA_1: TStringField;
    CDSET_REP_backupREP_WKMA_2: TStringField;
    CDSET_REP_backupREP_WKMA_3: TStringField;
    CDSET_REP_backupREP_IN_MONY: TFloatField;
    CDSET_REP_backupOUT_CST: TFloatField;
    CDSET_REP_backupREQ_NO: TStringField;
    CDSET_1130_backupEQUIP_MGTNO: TStringField;
    CDSET_1130_backupMODEL_NM: TStringField;
    CDSET_1130_backupASSET_OPER_DEPT: TStringField;
    CDSET_1130_backupDEPT_NM: TStringField;
    CDSET_1130_backupVENDOR_CD: TStringField;
    CDSET_1130_backupVENDOR_NM: TStringField;
    CDSET_1130_backupMAKER_CD: TStringField;
    CDSET_1130_backupMAKER_NM: TStringField;
    CDSET_1130_backupSERIAL_NO: TStringField;
    CDSET_1130_backupSET_END_DTE: TStringField;
    CDSET_1130_backupEQUIP_GRD: TStringField;
    CDSET_1130_backupSRV_MANU: TIntegerField;
    CDSET_1130_backupOPR_MANU: TIntegerField;
    CDSET_1130_backupREP_FREQ: TIntegerField;
    CDSET_1130_backupREP_TOT_MONY: TFloatField;
    Label41: TLabel;
    DBSumList1: TDBSumList;
    EP_2: TEnteraProvider;
    CDSET_2_backup: TClientDataSet;
    EP_3: TEnteraProvider;
    CDSET_3_backup: TClientDataSet;
    CDSET_2_backupcnt_inmony: TIntegerField;
    CDSET_3_backupcnt_outmony: TIntegerField;
    EP_1: TEnteraProvider;
    CDSET_1_backup: TClientDataSet;
    DS_1: TDataSource;
    CDSET_1130: TADOQuery;
    CDSET_1130EQUIP_MGTNO: TStringField;
    CDSET_1130MODEL_NM: TStringField;
    CDSET_1130ASSET_OPER_DEPT: TStringField;
    CDSET_1130DEPT_NM: TStringField;
    CDSET_1130VENDOR_CD: TStringField;
    CDSET_1130VENDOR_NM: TStringField;
    CDSET_1130MAKER_CD: TStringField;
    CDSET_1130MAKER_NM: TStringField;
    CDSET_1130SERIAL_NO: TStringField;
    CDSET_1130SET_END_DTE: TStringField;
    CDSET_1130EQUIP_GRD: TStringField;
    CDSET_1130SRV_MANU: TIntegerField;
    CDSET_1130OPR_MANU: TIntegerField;
    CDSET_1130REP_FREQ: TIntegerField;
    CDSET_1130REP_TOT_MONY: TFloatField;
    CDSET_1: TADOQuery;
    CDSET_2: TADOQuery;
    CDSET_3: TADOQuery;
    CDSET_2cnt_inmony: TIntegerField;
    CDSET_3cnt_outmony: TIntegerField;
    CDSET_REP: TADOQuery;
    CDSET_ACC: TADOQuery;
    CDSET_ACCSEQNO: TFloatField;
    CDSET_ACCMODEL_NM: TStringField;
    CDSET_ACCACQ_DTE: TStringField;
    CDSET_ACCVENDOR_CD: TStringField;
    CDSET_REPEQUIP_MGTNO: TStringField;
    CDSET_REPREP_REQ_DTETM: TStringField;
    CDSET_REPREP_STR_DTE: TStringField;
    CDSET_REPREP_END_DTE: TStringField;
    CDSET_REPDOWN_DTNU: TIntegerField;
    CDSET_REPDSOR_TPCD: TStringField;
    CDSET_REPAFTER_RK: TStringField;
    CDSET_REPDETAIL: TStringField;
    CDSET_REPOUTREP_NUM: TIntegerField;
    CDSET_REPOUTREP_TIM: TIntegerField;
    CDSET_REPWRK_CTNT: TStringField;
    CDSET_REPREP_WKMA_1: TStringField;
    CDSET_REPREP_WKMA_2: TStringField;
    CDSET_REPREP_WKMA_3: TStringField;
    CDSET_REPREP_IN_MONY: TFloatField;
    CDSET_REPOUT_CST: TFloatField;
    CDSET_REPREQ_NO: TStringField;
    CDSET_REPline_no: TStringField;
    CDSET_ACCline_no: TStringField;
    procedure bbt_Exit1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure sbt_1030Click(Sender: TObject);
    procedure bbt_Query1Click(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure st_mgtnoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_Query2Click(Sender: TObject);
    procedure DBSumList1SumListChanged(Sender: TObject);
  private
    { Private declarations }
  public
    procedure repairthistory;
    { Public declarations }
  end;

var
  GG1130S0: TGG1130S0;

implementation

uses GG1140T, GG1150T, GG1030T, GGDMT, Gewait;

{$R *.DFM}

procedure TGG1130S0.repairthistory;
begin


end;

procedure TGG1130S0.bbt_Exit1Click(Sender: TObject);
begin
  GG1130S0.Close;
end;

procedure TGG1130S0.BitBtn3Click(Sender: TObject);
begin
  if not(CDSet_REP.Active) then exit;
  if CDSet_REP.RecordCount < 1 then exit;

  if GG1140S0 = nil then
    GG1140S0 := TGG1140S0.Create(Application)
  else
    GG1140S0.WindowState := wsNormal;

  GG1140S0.DBMemo1.DataSource := DS_REP;
  GG1140S0.DBMemo2.DataSource := DS_REP;
  GG1140S0.DBText1.DataSource := DS_REP;
  GG1140S0.DBText2.DataSource := DS_REP;
  GG1140S0.DBText3.DataSource := DS_REP;
  GG1140S0.DBText4.DataSource := DS_REP;
  GG1140S0.DBText5.DataSource := DS_REP;
  GG1140S0.DBText6.DataSource := DS_REP;
  GG1140S0.DBText7.DataSource := DS_REP;

end;

procedure TGG1130S0.BitBtn4Click(Sender: TObject);
begin
  if not(CDSet_REP.Active) then exit;
  if CDSet_REP.RecordCount < 1 then exit;

  if GG1150S0 = nil then
  begin
    GG1150S0 := TGG1150S0.Create(Application);
    GG1150S0.Show;
  end
  else
  begin
    GG1150S0.WindowState := wsNormal;
    GG1150S0.Show;
  end;
end;

procedure TGG1130S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1130S0 := nil;
  Action := caFree;
end;

procedure TGG1130S0.FormShow(Sender: TObject);
begin
  dtp_f.Date := Date;
  dtp_t.Date := Date;
end;

procedure TGG1130S0.sbt_1030Click(Sender: TObject);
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

procedure TGG1130S0.bbt_Query1Click(Sender: TObject);
var
i : integer;
begin
  if Trim(st_mgtno.Text) = '' then begin
  	Showmessage('장비번호를 입력하세요');
	  exit;
  end;
  
  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_1130  do
  begin
    Active := False;
    with CDSet_1130.Parameters do
    begin
      ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
      ParamByName('I_MGTDEPT').value     := s_DeptCd;
    end;
    Active := True;

    if RecordCount < 1 then
      begin
        MessageDlg('부서 : ' + s_DeptCd + '의 등록된 장비번호가 아닙니다.!!!', mtInformation, [mbOK],0);
        CDSet_REP.Active := False;
        CDSet_1130.Active := False;
        HideWait();
        exit;
      end;
  end;

  with CDSet_REP  do
  begin
    Active := False;
    CDSet_REP.Parameters.ParamByName('I_EQUIP_MGTNO').value := st_mgtno.Text;
    Active := True;

    i := 0;
        First;
        while not EOF do
          begin
          Edit;
          INC(i);
          FieldByName('line_no').Value := inttostr(i);
          Next;
          end;
  end;




  with CDSet_ACC  do
  begin
    Active := False;
    CDSet_ACC.Parameters.ParamByName('I_MGTNO').value := st_mgtno.Text;;
    Active := True;

    i := 0;
    First;
    while not EOF do
    begin
    Edit;
    INC(i);
    FieldByName('line_no').Value := inttostr(i);
    Next;
    end;
  end;

  HideWait();

end;

procedure TGG1130S0.PageControl2Change(Sender: TObject);
VAR
i : integer;
begin

  if PageControl2.ActivePage = Tabsheet3  then
    begin
    repairthistory;
    end
  else if PageControl2.ActivePage = Tabsheet4 then
    {begin
      if not(CDSet_1130.Active) then Exit;
      with CDSet_ACC  do
      begin
        Active := False;
        EP_ACC.SelectRPC.Params.ParamByName('I_MGTNO').value := st_mgtno.Text;;
        Active := True;

        i := 0;
        First;
        while not EOF do
          begin
          Edit;
          INC(i);
          FieldByName('line_no').Value := inttostr(i);
          Next;
          end;
      end;
    end}
end;

procedure TGG1130S0.st_mgtnoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key = VK_RETURN then bbt_Query1Click(Sender);

end;

procedure TGG1130S0.bbt_Query2Click(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  CDSet_1.Active := False;
  with CDSet_1.Parameters do
  begin
    ParamByName('I_ACPT_DTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
    ParamByName('I_ACPT_DTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
    ParamByName('II_ACPT_DTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
    ParamByName('II_ACPT_DTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
  end;
  CDSet_1.Active := True;

  CDSet_2.Active := False;
  with CDSet_2.Parameters do
  begin
    ParamByName('I_ACPT_DTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
    ParamByName('I_ACPT_DTE_T').value := formatdatetime('yyyymmdd',dtp_t.Date);
  end;
  CDSet_2.Active := True;
  st_incnt.Caption := inttostr(CDSet_2.FieldByName('cnt_inmony').Asinteger);


  CDSet_3.Active := False;
  with CDSet_3.Parameters do
  begin
    ParamByName('I_ACPT_DTE_F').value := formatdatetime('yyyymmdd',dtp_f.Date);
    ParamByName('I_ACPT_DTE_T').value     := formatdatetime('yyyymmdd',dtp_t.Date);
  end;
  CDSet_3.Active := True;
  st_outcnt.Caption := inttostr(CDSet_3.FieldByName('cnt_outmony').Asinteger);

  HideWait();

end;


procedure TGG1130S0.DBSumList1SumListChanged(Sender: TObject);
begin
  if not(CDSET_1.Active) then Exit;
  begin
  st_cnt1.Caption := floattostr(DBSumList1.SumCollection.items[0].SumValue);
  st_cnt3.Caption := floattostr(DBSumList1.SumCollection.items[1].SumValue);
  st_cnt2.Caption := floattostr(DBSumList1.SumCollection.items[0].SumValue - DBSumList1.SumCollection.items[1].SumValue);
  end;
end;

end.
