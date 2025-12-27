//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7400S2- 고정자산총괄대장출력(A4))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7400T2;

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
   ADODB;

type
   TGC7400S2 = class(TForm)
      QuickRep1 : TQuickRep;
      ColumnHeaderBand1 : TQRBand;
      DetailBand1 : TQRBand;
      TBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRDBText15 : TQRDBText;
      QRDBText16 : TQRDBText;
      QRDBText17 : TQRDBText;
      QRDBText18 : TQRDBText;
      QRDBText19 : TQRDBText;
      QRDBText20 : TQRDBText;
      QRDBText21 : TQRDBText;
      QRDBText22 : TQRDBText;
      QRDBText23 : TQRDBText;
      QRSysData1 : TQRSysData;
      QRGroup1 : TQRGroup;
      QRGroup2 : TQRGroup;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRLabel28 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRBand3 : TQRBand;
      QRLabel30 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRLabel31 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRDBText11 : TQRDBText;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRShape2 : TQRShape;
      QRBand4 : TQRBand;
      QRLabel2 : TQRLabel;
      QRDBText26 : TQRDBText;
      lu_use_nm : TQRDBText;
      lu_acct_nm : TQRDBText;
      QRLabel3 : TQRLabel;
      QRLabel29 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRDBText24 : TQRDBText;
      QRDBText27 : TQRDBText;
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1ASSET_SENTA_DEPT : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1POS_CD : TStringField;
      CDSet1ENDUYR : TIntegerField;
      CDSet1INS_MGTNO : TStringField;
      CDSet1INS_FROM : TStringField;
      CDSet1INS_TO : TStringField;
      CDSet1INS_MONY : TFloatField;
      CDSet1DUTYFREE_EDTE : TStringField;
      CDSet1FLOAN_NO : TStringField;
      CDSet1IMP_NO : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1VENDOR_CD : TStringField;
      CDSet1ASSET_ACQ_CD : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1MAKER_CD : TStringField;
      CDSet1SERIAL_NO : TStringField;
      CDSet1DEAL_DTE : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ca_mgtno : TStringField;
      CDSet1lu_senta_nm : TStringField;
      CDSet1lu_oper_nm : TStringField;
      CDSet1lu_use_nm : TStringField;
      CDSet1lu_acct_nm : TStringField;
      CDSet1lu_vendor_nm : TStringField;
      CDSet1ca_frct_cd : TStringField;
      QRDBText28 : TQRDBText;
      QRDBText29 : TQRDBText;
      QRDBText30 : TQRDBText;
      QRDBText31 : TQRDBText;
      procedure QRBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure DetailBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      sMgtno : string;
      s_acct_cd : string;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7400S2 : TGC7400S2;

implementation

uses GC7400T,
   GC7DMT;

{$R *.DFM}

procedure TGC7400S2.QRBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRExpr2.Reset;
end;

procedure TGC7400S2.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7400S2.CDSet1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      if (RecNo = 1) or (sMgtno <> FieldByName('mgtno').AsString) then
      begin
         sMgtno := FieldByName('mgtno').AsString;
         FieldByName('Ca_mgtno').Value := FieldByName('mgtno').Value;
         FieldByName('ca_frct_cd').Value := FieldByName('asset_frct_cd').Value;
      end;
   end;
end;

procedure TGC7400S2.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   sMgtno := '';                                  //2004-08-04
   QRGroup1.Height := 0;
   QRGroup2.Height := 0;
   QRGroup2.ForceNewPage := False;

end;

procedure TGC7400S2.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7400S2.QRGroup2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('acct_cd').AsString <> s_acct_cd then
      QRGroup2.ForceNewPage := False;

   s_acct_cd := CDSet1.FieldByName('acct_cd').AsString;
end;

procedure TGC7400S2.DetailBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('ACQ_DTE').AsString = '' then
      CDSet1.FieldByName('ACQ_DTE').EditMask := ''
   else
      CDSet1.FieldByName('ACQ_DTE').EditMask := '9999-99-99;0;_';
   if CDSet1.FieldByName('DEAL_DTE').AsString = '' then
      CDSet1.FieldByName('DEAL_DTE').EditMask := ''
   else
      CDSet1.FieldByName('DEAL_DTE').EditMask := '9999-99-99;0;_';
   if CDSet1.FieldByName('INS_FROM').AsString = '' then
      CDSet1.FieldByName('INS_FROM').EditMask := ''
   else
      CDSet1.FieldByName('INS_FROM').EditMask := '9999-99-99;0;_';
   if CDSet1.FieldByName('INS_TO').AsString = '' then
      CDSet1.FieldByName('INS_TO').EditMask := ''
   else
      CDSet1.FieldByName('INS_TO').EditMask := '9999-99-99;0;_';
   if CDSet1.FieldByName('DUTYFREE_EDTE').AsString = '' then
      CDSet1.FieldByName('DUTYFREE_EDTE').EditMask := ''
   else
      CDSet1.FieldByName('DUTYFREE_EDTE').EditMask := '9999-99-99;0;_';
end;

end.
