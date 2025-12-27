unit GC7110T2;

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
   TGC7110S2 = class(TForm)
      QuickRep1 : TQuickRep;
      DetailBand1 : TQRBand;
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
      QRGroup1 : TQRGroup;
      QRBand2 : TQRBand;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1UNT : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1QTY : TStringField;
      CDSET1ACQ_PRC : TBCDField;
      CDSET1DEAL_MONY : TBCDField;
      CDSET1PRE_DPRC_SUM : TBCDField;
      CDSET1DPRC01 : TBCDField;
      CDSET1DPRC02 : TBCDField;
      CDSET1DPRC03 : TBCDField;
      CDSET1DPRC04 : TBCDField;
      CDSET1DPRC05 : TBCDField;
      CDSET1DPRC06 : TBCDField;
      CDSET1DPRC07 : TBCDField;
      CDSET1DPRC08 : TBCDField;
      CDSET1DPRC09 : TBCDField;
      CDSET1DPRC10 : TBCDField;
      CDSET1DPRC11 : TBCDField;
      CDSET1DPRC12 : TBCDField;
      CDSET1REMAIN : TIntegerField;
      CDSET1SSUM : TIntegerField;
      CDSET1BENEFIT : TIntegerField;
      CDSET1COST_UNT : TStringField;
      CDSET1DEPT_NM : TStringField;
      CDSET1ca_remain : TFloatField;
      CDSET1ca_ssum : TFloatField;
      CDSET1DEAL_REQ_DTE : TStringField;
      CDSET1REASON : TStringField;
      CDSET1DEAL_DTE : TStringField;
      CDSET1DEAL_SLPNO : TStringField;
      CDSET1JUNK_NO : TStringField;
      QRSysData1 : TQRSysData;
      QRGroup2 : TQRGroup;
      QRLabel1 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel30 : TQRLabel;
      QRLabel31 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRDBText11 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRShape1 : TQRShape;
      QRShape33 : TQRShape;
      QRShape34 : TQRShape;
      QRShape35 : TQRShape;
      QRShape36 : TQRShape;
      QRShape37 : TQRShape;
      QRShape38 : TQRShape;
      QRShape39 : TQRShape;
      QRShape40 : TQRShape;
      QRShape41 : TQRShape;
      QRShape42 : TQRShape;
      QRLabel40 : TQRLabel;
      QRLabel41 : TQRLabel;
      QRLabel42 : TQRLabel;
      QRLabel43 : TQRLabel;
      QRLabel44 : TQRLabel;
      QRLabel51 : TQRLabel;
      QRDBText16 : TQRDBText;
      QRLabel39 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRDBText17 : TQRDBText;
      QRDBText18 : TQRDBText;
      QRShape12 : TQRShape;
      QRShape13 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRShape14 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape2 : TQRShape;
      QRShape19 : TQRShape;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      QRShape7 : TQRShape;
      QRShape8 : TQRShape;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRLabel20 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel22 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel23 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRBand3 : TQRBand;
      QRBand1 : TQRBand;
      QRLabel4 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRLabel6 : TQRLabel;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRLabel7 : TQRLabel;
      QRExpr6 : TQRExpr;
      QRLabel8 : TQRLabel;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      PG1_f : TQRBand;
      QRLabel28 : TQRLabel;
      z : TQRShape;
      QRShape5 : TQRShape;
      QRShape43 : TQRShape;
      QRShape44 : TQRShape;
      QRShape45 : TQRShape;
      QRShape46 : TQRShape;
      QRShape47 : TQRShape;
      QRLabel29 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRShape52 : TQRShape;
      QRShape53 : TQRShape;
      QRLabel37 : TQRLabel;
      QRShape54 : TQRShape;
      QRLabel38 : TQRLabel;
      QRLabel48 : TQRLabel;
      QRLabel49 : TQRLabel;
      QRLabel50 : TQRLabel;
      QRDBText12 : TQRDBText;
      QRDBText15 : TQRDBText;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure PG1_FAfterPrint(Sender : TQRCustomBand; BandPrinted : Boolean);
      procedure REGDTEPrint(sender : TObject; var Value : string);
      procedure QRLabel30Print(sender : TObject; var Value : string);
      procedure FormDestroy(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7110S2 : TGC7110S2;

implementation
uses GC7111TR,
   GC7DMT,
   GC7110TO;

{$R *.DFM}

procedure TGC7110S2.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7110S2.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   PG1_f.Enabled := True;
end;

procedure TGC7110S2.QRGroup1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
var
   i, j, idx : Integer;
begin
   pg1_f.Enabled := True;

   with self.QRGroup1 do
   begin
      for i := 0 to ControlCount - 1 do
      begin

         // 인계부서
         case TQRPrintable(Controls[i]).Tag of
            1..5 :
               begin
                  if (TQRPrintable(Controls[i]).Tag > GC7111SR.FFList.Count) then
                     TQRPrintable(Controls[i]).Enabled := False
                  else
                  begin
                     TQRPrintable(Controls[i]).Enabled := True;

                     if Controls[i].ClassType = TQRLabel then
                     begin
                        idx := {GC7121SR.FFList.Count - }(TQRPrintable(Controls[i]).Tag - 1);
                        TQRLabel(Controls[i]).Caption := GC7111SR.FFList.Strings[idx];

                        if Length(TQRLabel(Controls[i]).Caption) < 9 then
                           if TQRLabel(Controls[i]).Top = TQRLabel(Controls[i]).HelpContext then
                              TQRLabel(Controls[i]).Top := TQRLabel(Controls[i]).Top + 8;
                     end;
                  end;
               end;
         end;                                     // case

      end;                                        // for

      QRShape38.Enabled := GC7111SR.FFList.Count > 0;
      QRLabel51.Enabled := GC7111SR.FFList.Count > 0;

   end;

end;

procedure TGC7110S2.PG1_FAfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   pg1_f.Enabled := False;
end;

procedure TGC7110S2.REGDTEPrint(sender : TObject; var Value : string);
begin
   Value := DateToStr(Date);
end;

procedure TGC7110S2.QRLabel30Print(sender : TObject; var Value : string);
begin
   Value := GC7111SR.ed_dept.Text + '-' + GC7111SR.st_deptnm.Caption;
end;

procedure TGC7110S2.FormDestroy(Sender : TObject);
begin
   GC7110S2 := nil;
end;

end.
