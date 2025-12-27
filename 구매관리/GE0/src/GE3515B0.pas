unit GE3515B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db,      
    ADODB;

type
  TGE3515R0 = class(TForm)
    CDS_T: TADOQuery;
    CDS_TBID_NO: TStringField;
    CDS_TA_BID_CLS: TStringField;
    CDS_TA_DEPT_CD: TStringField;
    CDS_TA_YR: TStringField;
    CDS_TA_SEQ: TIntegerField;
    CDS_TA_WRK_DTE: TStringField;
    CDS_TA_TOT_MONY: TFloatField;
    CDS_TB_SEQ_NO: TIntegerField;
    CDS_TB_ACCT_CD: TStringField;
    CDS_TB_BID_CLS_CD: TStringField;
    CDS_TW_BID_CLS_NM: TStringField;
    CDS_TB_BID_GRP_CD: TStringField;
    CDS_TMTR_NO: TStringField;
    CDS_TB_ASSET_CLS: TStringField;
    CDS_TB_MTR_CD: TStringField;
    CDS_TB_MTR_SUBCD: TStringField;
    CDS_TB_MAKER_CD_1: TStringField;
    CDS_TB_INS_M1: TFloatField;
    CDS_TB_MAKER_CD_2: TStringField;
    CDS_TB_INS_M2: TFloatField;
    CDS_TB_MAKER_CD_3: TStringField;
    CDS_TB_INS_M3: TFloatField;
    CDS_TB_MAKER_CD_4: TStringField;
    CDS_TB_INS_M4: TFloatField;
    CDS_TB_MAKER_CD_5: TStringField;
    CDS_TB_INS_M5: TFloatField;
    CDS_TB_INS_MONY: TFloatField;
    CDS_TB_INS_BO: TFloatField;
    CDS_TB_INS_PER: TFloatField;
    CDS_TB_INS_S_MONY: TFloatField;
    CDS_TB_BEF_PRC: TFloatField;
    CDS_TB_SER_PRC: TFloatField;
    CDS_TB_SER_RAT: TFloatField;
    CDS_TB_QTY: TFloatField;
    CDS_TB_MONY: TFloatField;
    CDS_TB_END_YN: TStringField;
    CDS_TC_MTR_NM_KOR: TStringField;
    CDS_TC_SZ: TStringField;
    CDS_TC_UNT: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRL_T1: TQRLabel;
    QRL_T2: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel26: TQRLabel;
    QRDBText8: TQRDBText;
    TitleBand1: TQRBand;
    QRShape4: TQRShape;
    QRShape3: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape11: TQRShape;
    QRShape10: TQRShape;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRLabel10: TQRLabel;
    QRShape9: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRL_1: TQRLabel;
    QRShape17: TQRShape;
    QRLabel24: TQRLabel;
    QRShape19: TQRShape;
    QRLabel25: TQRLabel;
    QRL_2: TQRLabel;
    QRL_3: TQRLabel;
    QRL_4: TQRLabel;
    QRL_5: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRShape12: TQRShape;
    QRGroup1: TQRGroup;
    QRLabel17: TQRLabel;
    QRDBText21: TQRDBText;
    QRBand2: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel27: TQRLabel;
    QRBand3: TQRBand;
    QRLabel3: TQRLabel;
    QRExpr2: TQRExpr;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    stxType, stxDept, sedYear, edtNum : String;
    { Public declarations }
  end;

var
  GE3515R0: TGE3515R0;

implementation

uses GE3411T0, GE3511T0, GE3105T0, DBT0;

{$R *.DFM}

procedure TGE3515R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_T.Active := False;
end;

procedure TGE3515R0.FormCreate(Sender: TObject);
begin
{
   CDS_T.Active := False;
   with EP_T.SelectRPC.Params do begin
      ParamByName('I_BID_CLS').Value := stxType;
      ParamByName('I_DEPT_CD').Value := stxDept;
      ParamByName('I_YR').Value      := sedYear;
      ParamByName('I_SEQ').Value     := edtNum;
   end;
   CDS_T.Active := True;
   }
end;

end.
