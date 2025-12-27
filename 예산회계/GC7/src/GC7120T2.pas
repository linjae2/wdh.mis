unit GC7120T2;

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
   Qrctrls,
   StdCtrls,
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGC7120S2 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      PG2 : TQRBand;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRLabel19 : TQRLabel;
      QRShape19 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape23 : TQRShape;
      QRLabel24 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRLabel29 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRLabel37 : TQRLabel;
      QRLabel38 : TQRLabel;
      QRLabel39 : TQRLabel;
      QRShape24 : TQRShape;
      QRLabel40 : TQRLabel;
      QRDBText7 : TQRDBText;
      QRLabel41 : TQRLabel;
      QRLabel42 : TQRLabel;
      QRLabel43 : TQRLabel;
      QRDBText8 : TQRDBText;
      QRLabel2 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      pg2_f : TQRBand;
      QRDBText6 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRGroup1 : TQRGroup;
      QRGroup1_F : TQRBand;
      QRGroup2 : TQRGroup;
      QRGroup2_F : TQRBand;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACCT_CD : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1OLD_COST_UNT : TStringField;
      CDSET1NEW_COST_UNT : TStringField;
      CDSET1OLD_DEPT_CD : TStringField;
      CDSET1NEW_DEPT_CD : TStringField;
      CDSET1REGDTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1NEW_POS : TStringField;
      CDSET1lu_old_cost_nm : TStringField;
      CDSET1lu_new_cost_nm : TStringField;
      CDSET1lu_new_dept_nm : TStringField;
      CDSET1lu_cost_unt_nm : TStringField;
      QRDBText12 : TQRDBText;
      QRDBText13 : TQRDBText;
      CDSET1MV_DTE : TStringField;
      CDSET1MV_REASON : TStringField;
      CDSET1COST_UNT : TStringField;
      QRDBText14 : TQRDBText;
      QRLabel1 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRShape34 : TQRShape;
      QRShape35 : TQRShape;
      QRShape36 : TQRShape;
      QRShape37 : TQRShape;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      QRSysData1 : TQRSysData;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure PG2_FAfterPrint(Sender : TQRCustomBand; BandPrinted : Boolean);
      procedure QRLabel3Print(sender : TObject; var Value : string);
      procedure QRDBText6Print(sender : TObject; var Value : string);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup1_FAfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2_FAfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRGroup1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QuickRep1AfterPrint(Sender : TObject);

   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7120S2 : TGC7120S2;

implementation

uses GC7DMT,
   GC7121TR;

{$R *.DFM}

procedure TGC7120S2.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7120S2 := nil;
end;

procedure TGC7120S2.PG2_FAfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   pg2_f.Enabled := False;
end;

procedure TGC7120S2.QRLabel3Print(sender : TObject; var Value : string);
begin
   Value := DateToStr(Date);
end;

procedure TGC7120S2.QRDBText6Print(sender : TObject; var Value : string);
begin
   if CDSet1.FieldByName('new_cost_unt').Value = CDSet1.FieldByName('new_dept_cd').Value then
      Value := '';
end;

procedure TGC7120S2.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := False;
   PG2.Enabled := False;
   pg2_f.Enabled := True;
end;

procedure TGC7120S2.QRGroup1_FAfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := True;
   QRGroup2.ForceNewPage := False;
end;

procedure TGC7120S2.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup1.ForceNewPage := False;
end;

procedure TGC7120S2.QRGroup2_FAfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7120S2.QRGroup2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   PG2.Enabled := True;
end;

procedure TGC7120S2.QRGroup1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   PG2.Enabled := True;
end;

procedure TGC7120S2.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   QRGroup1.ForceNewPage := False;
   QRGroup2.ForceNewPage := True;
   PG2.Enabled := True;
   pg2_f.Enabled := True;
end;

procedure TGC7120S2.QuickRep1AfterPrint(Sender : TObject);
begin
   QRGroup1.ForceNewPage := False;
   QRGroup2.ForceNewPage := True;
   PG2.Enabled := True;
   pg2_f.Enabled := True;
end;

end.
