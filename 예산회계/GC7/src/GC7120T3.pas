unit GC7120T3;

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
   TGC7120S3 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      PG2 : TQRBand;
      QRLabel19 : TQRLabel;
      QRShape19 : TQRShape;
      QRLabel29 : TQRLabel;
      QRLabel43 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText5 : TQRDBText;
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
      CDSET1COST_UNT : TStringField;
      CDSET1lu_cost_unt_nm : TStringField;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      QRShape5 : TQRShape;
      QRShape6 : TQRShape;
      QRShape7 : TQRShape;
      QRShape8 : TQRShape;
      QRShape9 : TQRShape;
      QRShape10 : TQRShape;
      QRShape11 : TQRShape;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRShape29 : TQRShape;
      QRLabel20 : TQRLabel;
      QRShape34 : TQRShape;
      QRShape35 : TQRShape;
      QRShape36 : TQRShape;
      QRShape37 : TQRShape;
      QRShape38 : TQRShape;
      QRShape39 : TQRShape;
      QRShape40 : TQRShape;
      QRShape41 : TQRShape;
      QRDBText4 : TQRDBText;
      QRLabel1 : TQRLabel;
      QRDBText6 : TQRDBText;
      CDSET1MV_DTE : TStringField;
      CDSET1MV_REASON : TStringField;
      QRLabel3 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRLabel22 : TQRLabel;
      QRDBText7 : TQRDBText;
      QRLabel23 : TQRLabel;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRLabel30 : TQRLabel;
      QRLabel31 : TQRLabel;
      QRShape13 : TQRShape;
      QRShape14 : TQRShape;
      QRShape15 : TQRShape;
      QRShape16 : TQRShape;
      QRShape17 : TQRShape;
      QRShape18 : TQRShape;
      QRShape20 : TQRShape;
      QRShape21 : TQRShape;
      QRShape22 : TQRShape;
      QRShape23 : TQRShape;
      QRLabel24 : TQRLabel;
      QRLabel25 : TQRLabel;
      QRLabel26 : TQRLabel;
      QRLabel27 : TQRLabel;
      QRLabel28 : TQRLabel;
      QRShape12 : TQRShape;
      QRShape24 : TQRShape;
      QRShape25 : TQRShape;
      QRShape26 : TQRShape;
      QRShape27 : TQRShape;
      QRShape28 : TQRShape;
      QRShape30 : TQRShape;
      QRShape31 : TQRShape;
      QRShape32 : TQRShape;
      QRShape33 : TQRShape;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel18 : TQRLabel;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure PG2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);

   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7120S3 : TGC7120S3;

implementation

uses GC7DMT,
   GC7121TR;

{$R *.DFM}

procedure TGC7120S3.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7120S3 := nil;
end;

procedure TGC7120S3.PG2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
var
   i, j, idx : Integer;
begin
   with PG2 do
   begin
      for i := 0 to ControlCount - 1 do
      begin

         // 인계부서
         case TQRPrintable(Controls[i]).Tag of
            1..5 :
               begin
                  if (TQRPrintable(Controls[i]).Tag > GC7121SR.FFList.Count) then
                     TQRPrintable(Controls[i]).Enabled := False
                  else
                  begin
                     TQRPrintable(Controls[i]).Enabled := True;

                     if Controls[i].ClassType = TQRLabel then
                     begin
                        idx := {GC7121SR.FFList.Count - }(TQRPrintable(Controls[i]).Tag - 1);
                        TQRLabel(Controls[i]).Caption := GC7121SR.FFList.Strings[idx];

                        if Length(TQRLabel(Controls[i]).Caption) < 9 then
                           if TQRLabel(Controls[i]).Top = TQRLabel(Controls[i]).HelpContext then
                              TQRLabel(Controls[i]).Top := TQRLabel(Controls[i]).Top + 8;
                     end;
                  end;
               end;
            11..15 :
               begin
                  if ((TQRPrintable(Controls[i]).Tag - 10) > GC7121SR.FTList.Count) then
                     TQRPrintable(Controls[i]).Enabled := False
                  else
                  begin
                     TQRPrintable(Controls[i]).Enabled := True;

                     if QRShape29.Left > (TQRPrintable(Controls[i]).Left - QRShape29.Width) then
                     begin
                        QRShape29.Left := (TQRPrintable(Controls[i]).Left - QRShape29.Width) + 1;
                        QRLabel20.Left := QRShape29.Left + 5;
                     end;

                     if Controls[i].ClassType = TQRLabel then
                     begin
                        idx := GC7121SR.FTList.Count - (TQRPrintable(Controls[i]).Tag - 10);
                        TQRLabel(Controls[i]).Caption := GC7121SR.FTList.Strings[idx];

                        if Length(TQRLabel(Controls[i]).Caption) < 9 then
                           if TQRLabel(Controls[i]).Top = TQRLabel(Controls[i]).HelpContext then
                              TQRLabel(Controls[i]).Top := TQRLabel(Controls[i]).Top + 8;
                     end;
                  end;
               end;
            21..25 :
               begin
                  if ((TQRPrintable(Controls[i]).Tag - 20) > GC7121SR.FMList.Count) then
                     TQRPrintable(Controls[i]).Enabled := False
                  else
                  begin
                     TQRPrintable(Controls[i]).Enabled := True;

                     if QRShape19.Left > (TQRPrintable(Controls[i]).Left - QRShape19.Width) then
                     begin
                        QRShape19.Left := (TQRPrintable(Controls[i]).Left - QRShape19.Width) + 1;
                        QRLabel29.Left := QRShape19.Left + 5;
                     end;

                     if Controls[i].ClassType = TQRLabel then
                     begin
                        idx := GC7121SR.FMList.Count - (TQRPrintable(Controls[i]).Tag - 20);
                        TQRLabel(Controls[i]).Caption := GC7121SR.FMList.Strings[idx];

                        if Length(TQRLabel(Controls[i]).Caption) < 9 then
                           if TQRLabel(Controls[i]).Top = TQRLabel(Controls[i]).HelpContext then
                              TQRLabel(Controls[i]).Top := TQRLabel(Controls[i]).Top + 8;
                     end;
                  end;
               end;

         end;                                     // case

      end;                                        // for

      QRShape7.Enabled := GC7121SR.FFList.Count > 0;
      QRLabel9.Enabled := GC7121SR.FFList.Count > 0;

      QRShape29.Enabled := GC7121SR.FTList.Count > 0;
      QRLabel20.Enabled := GC7121SR.FTList.Count > 0;

      QRShape19.Enabled := GC7121SR.FMList.Count > 0;
      QRLabel29.Enabled := GC7121SR.FMList.Count > 0;

   end;                                           //with

end;

end.
