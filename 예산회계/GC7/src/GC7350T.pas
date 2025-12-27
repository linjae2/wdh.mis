unit GC7350T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, ExtCtrls, DBCtrls, Db, 
    Buttons, Mask, DBGrids;

type
  TGC7350S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label6: TLabel;
    DBLLBoxAC: TDBLookupListBox;
    EP7350_1: TEnteraProvider;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    BitBtnPri: TBitBtn;
    BitBtnEnd: TBitBtn;
    CDSet1MGTNO: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1MODEL_NM: TStringField;
    CDSet1ACQ_PRC: TFloatField;
    CDSet1DEAL_DTE: TStringField;
    CDSet1DEAL_MONY: TFloatField;
    CDSet1DEAL_CTNT_CD: TStringField;
    CDSet1REMAINDER: TFloatField;
    CDSet1PRE_DPRC_SUM: TFloatField;
    CDSet1YR_DPRC_SUM: TFloatField;
    CDSet1CaDPRC_SUM: TFloatField;
    CDSet1CaPL: TFloatField;
    CDSet1SEQNO: TIntegerField;
    DBGrid2: TDBGrid;
    CDSet1YEARS: TStringField;
    MEdit1: TMaskEdit;
    DBLCBoxCUFA: TDBLookupComboBox;
    BitBtnSel: TBitBtn;
    CDSet1LuDCC: TStringField;
    procedure Button3Click(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure BitBtnEndClick(Sender: TObject);
    procedure BitBtnPriClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC7350S: TGC7350S;

implementation

uses GC7DMT, GCCMNDMT, mUtils, GC7350T1, GC7000T;//GC7350T1,

{$R *.DFM}

procedure TGC7350S.Button3Click(Sender: TObject);
begin
  Close;
end;

procedure TGC7350S.BitBtnSelClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  CDSet1.DisableControls;

  CDSet1.Active := False;
  with EP7350_1 do
  begin
    SelectRPC.Params.ParamByName('iCOST_UNT').Value := DBLCBoxCUFA.KeyValue;
    SelectRPC.Params.ParamByName('iFIS_MONTH').Value := MEdit1.Text;
  end;
  try
    CDSet1.Active := True;
  finally
    CDSet1.EnableControls;
    Screen.Cursor := crDefault;
  end;
  GC7000S.StatusBar1.Panels[1].Text := '총 ' +
     IntToStr(CDSet1.RecordCount) +'건의 자료가 조회되었습니다';
end;

procedure TGC7350S.FormShow(Sender: TObject);
var
   iYear,iMonth,iDay: word;
begin
  DTP1.Date := Date;
  DTP2.Date := Date;

  DecodeDate(Now, iYear, iMonth, iDay);
  MEdit1.Text := Copy(DateToStr2(Date),1,6) ;//년도세팅
end;


procedure TGC7350S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('CaDPRC_SUM').Value :=
      FieldByName('PRE_DPRC_SUM').Value + FieldByName('YR_DPRC_SUM').Value;
    FieldByName('CaPL').Value :=
      FieldByName('DEAL_MONY').Value - FieldByName('ACQ_PRC').Value
      + FieldByName('PRE_DPRC_SUM').Value + FieldByName('YR_DPRC_SUM').Value;
  end;
end;

procedure TGC7350S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

procedure TGC7350S.BitBtnPriClick(Sender: TObject);
begin
  Application.CreateForm(TGC7350S1,GC7350S1);
  with GC7350S1 do
  begin
    QRLYR.Caption := MEdit1.Text;
    QRLDEPT.Caption := DBLCBoxCUFA.Text;
    QuickRep1.Preview;
  end;
end;


procedure TGC7350S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action:= caFree;
end;


procedure TGC7350S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

end.
