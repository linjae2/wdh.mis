//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7160S1 - 주요고정자산명세출력)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7160T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   Db,
   StdCtrls,
   ADODB;

type
   TGC7160S1 = class(TForm)
      QuickRep1 : TQuickRep;
      PageHeaderBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRSysData3 : TQRSysData;
      QRLabel11 : TQRLabel;
      qrlbl_ACQ_DTE : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText4 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText1 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel20 : TQRLabel;
      QRDBText11 : TQRDBText;
      QRGroup_HOSPI : TQRGroup;
      QRDBText24 : TQRDBText;
      QRFooter_hospi : TQRBand;
      QRLabel10 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRDBText25 : TQRDBText;
      QRGroup_asset_kbn : TQRGroup;
      QRDBText23 : TQRDBText;
      QRGFooter_Asset_kbn : TQRBand;
      QRDBText17 : TQRDBText;
      qrlbl_KBN : TQRLabel;
      QRLabel23 : TQRLabel;
      qrex_KBN_Cnt : TQRExpr;
      QRExpr8 : TQRExpr;
      QRGroup_acct_cd : TQRGroup;
      QRDBText22 : TQRDBText;
      QRGFooter_ACCT : TQRBand;
      qrlbl_ACCT : TQRLabel;
      QRLabel15 : TQRLabel;
      QRExpr2 : TQRExpr;
      qrex_ACCT_Cnt : TQRExpr;
      QRDBText16 : TQRDBText;
      QRGroup_oper : TQRGroup;
      QRDBText5 : TQRDBText;
      QRDBText21 : TQRDBText;
      QRGFooter_Oper : TQRBand;
      qrlbl_OPER : TQRLabel;
      QRExpr1 : TQRExpr;
      QRLabel13 : TQRLabel;
      qrex_OPER_Cnt : TQRExpr;
      QRDBText14 : TQRDBText;
      QRGFooter_Use : TQRBand;
      QRDBText19 : TQRDBText;
      qrlbl_USE : TQRLabel;
      QRLabel27 : TQRLabel;
      qrex_USE_Cnt : TQRExpr;
      QRGroup_adte : TQRGroup;
      QRDBText9 : TQRDBText;
      QRGFooter_Adte : TQRBand;
      qrlbl_ADTE : TQRLabel;
      QRLabel17 : TQRLabel;
      qrex_ADTE_Cnt : TQRExpr;
      QRExpr6 : TQRExpr;
      QRDBText15 : TQRDBText;
      CDSet1 : TADOQuery;
      CDSet1ca_ASSET_KBN : TStringField;
      CDSet1lu_Hospi : TStringField;
      CDSet1lu_opernm : TStringField;
      CDSet1lu_usenm : TStringField;
      CDSet1ASSET_KBN : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ADTE : TStringField;
      CDSet1ACQ_PRC : TBCDField;
      CDSet1ENDUYR : TIntegerField;
      CDSet1REMAIN_MM : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1ASSET_ACQ_CD : TStringField;
      QRLabel16 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRExpr5 : TQRExpr;
      CDSet1DPRC : TBCDField;
      CDSet1PRE_DPRC_SUM : TBCDField;
      QRExpr7 : TQRExpr;
      QRExpr9 : TQRExpr;
      ChildBand1 : TQRChildBand;
      QRLabel12 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRLabel1 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRExpr15 : TQRExpr;
      QRExpr16 : TQRExpr;
      QRExpr17 : TQRExpr;
      QRExpr18 : TQRExpr;
      QRExpr19 : TQRExpr;
      QRExpr20 : TQRExpr;
      QRExpr21 : TQRExpr;
      QRExpr22 : TQRExpr;
      QRExpr23 : TQRExpr;
      QRExpr24 : TQRExpr;
      QRExpr25 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr26 : TQRExpr;
      QRExpr27 : TQRExpr;
      QRExpr28 : TQRExpr;
      QRDBText2 : TQRDBText;
      CDSet1MED_ACCOUNT_YN : TStringField;
      QRLabel29 : TQRLabel;
      QRlbl_medaccount : TQRLabel;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure QRDBText7Print(sender : TObject; var Value : string);
      procedure CDSet1CalcFields(DataSet : TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7160S1 : TGC7160S1;

implementation

uses GC7160T;

{$R *.DFM}

procedure TGC7160S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7160S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   value := GC7160S.DBLCBoxCUFA.Text;
end;

procedure TGC7160S1.QRDBText7Print(sender : TObject; var Value : string);
begin
   Value := Copy(Value, 1, 4) + '-' + Copy(Value, 5, 2) + '-' + Copy(Value, 7, 2);
end;

procedure TGC7160S1.CDSet1CalcFields(DataSet : TDataSet);
begin
   if CDSet1.FieldByName('ASSET_KBN').AsString = '1' then
      CDset1.FieldByName('ca_ASSET_KBN').AsString := '자체'
   else
      CDset1.FieldByName('ca_ASSET_KBN').AsString := '국유';
end;

end.
