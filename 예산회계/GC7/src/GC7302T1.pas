//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7302S1 - 고정자산 부서별 감소현황 레포트 )
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7302T1;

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
   Db,
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   ADODB;

type
   TGC7302S1 = class(TForm)
      QuickRep1 : TQuickRep;
      PageHeaderBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRShape1 : TQRShape;
      QRLabel1 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRSysData2 : TQRSysData;
      QRSysData3 : TQRSysData;
      QRLabel12 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel22 : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText4 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText1 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel20 : TQRLabel;
      QRBand2 : TQRBand;
      QRLabel23 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRGroup2 : TQRGroup;
      QRBand3 : TQRBand;
      QRLabel26 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRBand4 : TQRBand;
      QRLabel25 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRLabel13 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRDBText5 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRLabel29 : TQRLabel;
      QRLabel30 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRDBText15 : TQRDBText;
      QRDBText16 : TQRDBText;
      QRLabel31 : TQRLabel;
      QRDBText17 : TQRDBText;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      CDSET1 : TADOQuery;
      CDSET1B_ASSET_OPER_DEPT : TStringField;
      CDSET1B_INS_MGTNO : TStringField;
      CDSET1C_DEPT_NM : TStringField;
      CDSET1A_MGTNO : TStringField;
      CDSET1A_SEQNO : TStringField;
      CDSET1A_MODEL_NM : TStringField;
      CDSET1A_SZ : TStringField;
      CDSET1B_ENDUYR : TStringField;
      CDSET1B_ACCT_CD : TStringField;
      CDSET1E_ACCT_NM : TStringField;
      CDSET1A_ASSET_ACQ_CD : TStringField;
      CDSET1A_ACQ_DTE : TStringField;
      CDSET1A_ACQ_PRC : TFloatField;
      CDSET1A_DEAL_DTE : TStringField;
      CDSET1A_DEAL_MONY : TFloatField;
      CDSET1A_DEAL_CTNT_CD : TStringField;
      CDSET1D_CODNAME : TStringField;
      CDSET1B_ASSET_FRCT_CD : TStringField;
      CDSET1Ca_asset_oper_dept : TStringField;
      CDSET1Ca_dept_nm : TStringField;
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure QRLabel16Print(sender : TObject; var Value : string);
      procedure QRLabel19Print(sender : TObject; var Value : string);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure CDSET1_1CalcFields(DataSet : TDataSet);
      procedure DetailBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRBand4BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand3BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand4AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRBand3AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
   private
      { Private declarations }
      cDept, cAcct, cSum : double;
   public
      { Public declarations }
   end;

var
   GC7302S1 : TGC7302S1;
   sAsset_oper_dept : string;
implementation

uses GC7302T,
   GC7DMT;

{$R *.DFM}

procedure TGC7302S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   Value := GC7302S.DBLCBoxCUFA.Text;
end;

procedure TGC7302S1.QRLabel16Print(sender : TObject; var Value : string);
begin
   Value := DateToStr(GC7302S.dtp_f.Date);
end;

procedure TGC7302S1.QRLabel19Print(sender : TObject; var Value : string);
begin
   Value := DateToStr(GC7302S.dtp_t.Date);
end;

procedure TGC7302S1.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := False;
end;

procedure TGC7302S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7302S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7302S1 := nil;
end;

procedure TGC7302S1.CDSET1_1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      if (RecNo = 1) or (sAsset_oper_dept <> FieldByName('b_asset_oper_dept').Value) then
      begin
         sAsset_oper_dept := FieldByName('b_asset_oper_dept').AsString;
         FieldByName('Ca_asset_oper_dept').Value := FieldByName('b_asset_oper_dept').Value;
         FieldByName('Ca_dept_nm').Value := FieldByName('c_dept_nm').Value;
      end;
   end;
end;

procedure TGC7302S1.DetailBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   if CDSet1.FieldByName('A_SEQNO').Value <> 1 then
      QRLabel32.Caption := '(' + CDSet1.FieldByName('A_SEQNO').Value + ')'
   else
   begin
      QRLabel32.Caption := '';
      cDept := cDept + 1;
      cAcct := cAcct + 1;
      cSum := cSum + 1;
   end;
end;

procedure TGC7302S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   cDept := 0;
   cAcct := 0;
   cSum := 0;
end;

procedure TGC7302S1.QRBand4BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel33.Caption := FormatFloat('#,##0', cDept);

end;

procedure TGC7302S1.QRBand3BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel34.Caption := FormatFloat('#,##0', cAcct);

end;

procedure TGC7302S1.QRBand2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel35.Caption := FormatFloat('#,##0', cSum);
end;

procedure TGC7302S1.QRBand4AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   cDept := 0;
end;

procedure TGC7302S1.QRBand3AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   cAcct := 0;
end;

end.
