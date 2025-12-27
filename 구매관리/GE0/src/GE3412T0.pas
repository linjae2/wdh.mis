{==============================================================================
   화일이름 : GE31050.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 외자 입찰예정 물품 품의서 등록(2)
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3412T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
     DBCGrids, Grids, DBGrids, Mask, DBCtrls,
  StdCtrls, Numedit, Spin, Buttons, ExtCtrls ;

type
  TGE3412S0 = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn4: TBitBtn;
    bbtPrint: TBitBtn;
    bbtPreview: TBitBtn;
    Panel2: TPanel;
    Label9: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label10: TLabel;
    stxType: TStaticText;
    sedYear: TSpinEdit;
    stxAsset: TStaticText;
    edtStart: TNumEdit;
    edtEnd: TNumEdit;
    bbtSearch: TBitBtn;
    DBGrid1: TDBGrid;
    Splitter1: TSplitter;
    DBCtrlGrid1: TDBCtrlGrid;
    stxDept: TStaticText;
    Label1: TLabel;
    EP1: TEnteraProvider;
    EP2: TEnteraProvider;
    CDSet1: TClientDataSet;
    CDSet2: TClientDataSet;
    dsr1: TDataSource;
    dsr2: TDataSource;
    CDSet1BID_CLS: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet1calNum: TStringField;
    CDSet2A_BID_CLS: TStringField;
    CDSet2A_DEPT_CD: TStringField;
    CDSet2A_YR: TStringField;
    CDSet2A_SEQ: TIntegerField;
    CDSet2A_WRK_DTE: TStringField;
    CDSet2A_TOT_MONY: TFloatField;
    CDSet2B_SEQ_NO: TIntegerField;
    CDSet2B_BID_GRP: TStringField;
    CDSet2B_ASSET_CLS: TStringField;
    CDSet2B_MTR_CD: TStringField;
    CDSet2B_MTR_SUBCD: TStringField;
    CDSet2B_ESTI_VAL_1: TFloatField;
    CDSet2B_ESTI_VAL_2: TFloatField;
    CDSet2B_ESTI_VAL_3: TFloatField;
    CDSet2B_ESTI_VAL_4: TFloatField;
    CDSet2B_ESTI_VAL_5: TFloatField;
    CDSet2B_BEF_PRC: TFloatField;
    CDSet2B_SER_PRC: TFloatField;
    CDSet2B_MONY: TFloatField;
    CDSet2B_QTY: TFloatField;
    CDSet2B_END_YN: TStringField;
    CDSet2C_MTR_NM_KOR: TStringField;
    CDSet2C_ACCT_CD: TStringField;
    CDSet2C_SZ: TStringField;
    CDSet2C_UNT: TStringField;
    CDSet2lupAcctNM: TStringField;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label2: TLabel;
    DBEdit3: TDBEdit;
    Label3: TLabel;
    DBEdit4: TDBEdit;
    Label4: TLabel;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label6: TLabel;
    DBEdit7: TDBEdit;
    Label7: TLabel;
    DBEdit8: TDBEdit;
    Label12: TLabel;
    DBEdit9: TDBEdit;
    Label13: TLabel;
    DBEdit10: TDBEdit;
    Label14: TLabel;
    DBEdit11: TDBEdit;
    Label17: TLabel;
    DBEdit12: TDBEdit;
    Label18: TLabel;
    DBEdit13: TDBEdit;
    Label19: TLabel;
    DBEdit14: TDBEdit;
    Label20: TLabel;
    DBEdit15: TDBEdit;
    Label21: TLabel;
    DBEdit16: TDBEdit;
    Label22: TLabel;
    DBEdit17: TDBEdit;
    Label23: TLabel;
    DBEdit18: TDBEdit;
    Label24: TLabel;
    DBEdit19: TDBEdit;
    CDSet2B_BUD_AGRE_MONY: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtPreviewClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure dsr2DataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3412S0: TGE3412S0;

implementation

uses
   DBT3, GE3517B0;

{$R *.DFM}

procedure TGE3412S0.FormCreate(Sender: TObject);
begin
   with CDSet2 do begin
      MasterSource    := dsr1;
      MasterFields    := 'BID_CLS;DEPT_CD;YR;SEQ';
      IndexFieldNames := 'A_BID_CLS;A_DEPT_CD;A_YR;A_SEQ';
   end;
end;

procedure TGE3412S0.FormActivate(Sender: TObject);
begin
   DM3.CDGcc.Open;
end;

procedure TGE3412S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   ge3412S0 := nil;
end;

procedure TGE3412S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE3412S0.bbtPreviewClick(Sender: TObject);
begin
   GE3517R0 := TGE3517R0.Create(Application);
   GE3517R0.QRLabel26.Caption := '입찰번호 : ' + CDSet1.FieldByName('calNum').AsString;
   if (TBitBtn(Sender).Name = 'bbtPreview') then GE3517R0.QuickRep1.Preview
                                            else GE3517R0.QuickRep1.Print;
   GE3517R0.Free;
end;

procedure TGE3412S0.bbtSearchClick(Sender: TObject);
var
   bData : Boolean;
begin
   with EP1.SelectRPC.Params do begin
      ParamByName('I_BID_CLS').Value := stxType.Caption;
      ParamByName('I_DEPT_CD').Value := '11111';
      ParamByName('I_YR').Value      := IntToStr(sedYear.Value);
      ParamByName('I_SEQ_F').Value   := edtStart.Text;
      ParamByName('I_SEQ_T').Value   := edtEnd.Text;
   end;

   if CDSet1.Active then
       CDSet1.Refresh
   else begin
       CDSet1.Open;
       CDSet2.Open;
   end;

   bData := (CDSet1.RecordCount > 0);
   bbtPrint.Enabled   := bData;
   bbtPreview.Enabled := bData;
end;

procedure TGE3412S0.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSet1 do
      FieldByName('calNum').AsString := FieldByName('BID_CLS').AsString +
                                        FieldByName('DEPT_CD').AsString +
                                        FieldByName('YR').AsString +
                                        FieldByName('SEQ').AsString;
end;

procedure TGE3412S0.dsr2DataChange(Sender: TObject; Field: TField);
begin
   if (CDSet2.RecordCount <= 0) then Exit;

   case CDSet2.FieldByName('B_ASSET_CLS').AsInteger of
      1 : stxAsset.Caption := '재고자산';
      2 : stxAsset.Caption := '고정자산';
      3 : stxAsset.Caption := '부외자산';
      4 : stxAsset.Caption := '직접자산';
      else
          stxAsset.Caption := '';
   end;
end;

end.
