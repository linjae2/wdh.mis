//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7110S3- 처분예정자산(전체)- 계정별)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7110T3;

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
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGC7110S3 = class(TForm)
      QuickRep1 : TQuickRep;
      DetailBand1 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel28 : TQRLabel;
      z : TQRShape;
      QRShape42 : TQRShape;
      QRShape43 : TQRShape;
      QRShape44 : TQRShape;
      QRShape45 : TQRShape;
      QRShape46 : TQRShape;
      QRShape47 : TQRShape;
      QRShape48 : TQRShape;
      QRShape50 : TQRShape;
      QRLabel29 : TQRLabel;
      QRLabel32 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRShape52 : TQRShape;
      QRShape53 : TQRShape;
      QRLabel37 : TQRLabel;
      QRShape54 : TQRShape;
      QRLabel38 : TQRLabel;
      QRLabel39 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRBand2 : TQRBand;
      QRLabel40 : TQRLabel;
      QRExpr1 : TQRExpr;
      QRExpr2 : TQRExpr;
      QRExpr3 : TQRExpr;
      QRLabel42 : TQRLabel;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRGroup2 : TQRGroup;
      QRLabel43 : TQRLabel;
      QRDBText16 : TQRDBText;
      QRDBText17 : TQRDBText;
      QRLabel30 : TQRLabel;
      QRLabel1 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel9 : TQRLabel;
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
      QRShape23 : TQRShape;
      QRShape19 : TQRShape;
      QRShape25 : TQRShape;
      QRShape26 : TQRShape;
      QRShape27 : TQRShape;
      QRShape24 : TQRShape;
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
      QRBand3 : TQRBand;
      QRLabel31 : TQRLabel;
      QRLabel41 : TQRLabel;
      QRExpr6 : TQRExpr;
      QRLabel44 : TQRLabel;
      QRExpr7 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      CDS : TADOQuery;
      CDSMGTNO : TStringField;
      CDSACCT_CD : TStringField;
      CDSACCT_NM : TStringField;
      CDSMODEL_NM : TStringField;
      CDSSZ : TStringField;
      CDSUNT : TStringField;
      CDSACQ_DTE : TStringField;
      CDSACQ_PRC : TFloatField;
      CDSASSET_OPER_DEPT : TStringField;
      CDSDEPT_NM : TStringField;
      CDSENDUYR : TStringField;
      CDSDEAL_DTE : TStringField;
      CDSDEAL_MONY : TFloatField;
      CDSPRE_DPRC_SUM : TFloatField;
      CDSDPRC01 : TFloatField;
      CDSDPRC02 : TFloatField;
      CDSDPRC03 : TFloatField;
      CDSDPRC04 : TFloatField;
      CDSDPRC05 : TFloatField;
      CDSDPRC06 : TFloatField;
      CDSDPRC07 : TFloatField;
      CDSDPRC08 : TFloatField;
      CDSDPRC09 : TFloatField;
      CDSDPRC10 : TFloatField;
      CDSDPRC11 : TFloatField;
      CDSDPRC12 : TFloatField;
      CDSQTY : TFloatField;
      CDSBENEFIT : TFloatField;
      CDSSSUM : TFloatField;
      CDSREMAIN : TFloatField;
      CDSca_remain : TFloatField;
      CDSca_ssum : TFloatField;
      CDSca_benefit : TFloatField;
      QRLabel48 : TQRLabel;
      QRLabel49 : TQRLabel;
      QRLabel50 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRDBText18 : TQRDBText;
      CDSJUNK_NO : TStringField;
      CDSREASON : TStringField;
      QRDBText13 : TQRDBText;
      QRLabel8 : TQRLabel;
      QRDBText11 : TQRDBText;
      QRDBText15 : TQRDBText;
      QRLabel51 : TQRLabel;
      CDSDEAL_RQ_DTE : TStringField;
      QRDBText19 : TQRDBText;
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
      QRShape2 : TQRShape;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel52 : TQRLabel;
      ChildBand1 : TQRChildBand;
      QRSysData1 : TQRSysData;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRBand2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QRGroup2AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure CDSCalcFields(DataSet : TDataSet);
      procedure FormDestroy(Sender : TObject);
      procedure DetailBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRGroup1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      { Private declarations }
      FREASON : string;
   public
      { Public declarations }
   end;

var
   GC7110S3 : TGC7110S3;

implementation

uses GC7110TR,
   GC7DMT;

{$R *.DFM}

procedure TGC7110S3.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;

end;

procedure TGC7110S3.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRBand1.Enabled := True;
   QRGroup2.ForceNewPage := False;
end;

procedure TGC7110S3.QRBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRBand1.Enabled := False;
end;

procedure TGC7110S3.QRBand2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := True;
end;

procedure TGC7110S3.QRGroup2AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   QRGroup2.ForceNewPage := False;
end;

procedure TGC7110S3.CDSCalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      //a      := StrToInt(Copy(FormatDateTime('YYYYMMDD', Date), 5, 2));
      if Trim(FieldByName('DEAL_DTE').AsString) <> '' then
         a := StrToInt(Copy(FieldByName('DEAL_DTE').AsString, 5, 2))
      else
         a := 0;
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      if Trim(FieldByName('DEAL_DTE').AsString) <> '' then
         for i := 1 to a do
         begin
            bsum := bsum + arrValue[i];
         end
      else
         bsum := 0;

      FieldByName('ca_ssum').Value := bsum;
      FieldByName('ca_remain').Value := acqprc - bsum;
      // 처분손익 = 처분금액 - 잔존가액
      FieldByName('ca_benefit').Value := FieldByName('DEAL_MONY').AsFloat - (acqprc - bsum);
      FieldByName('SSUM').Value := bsum;
      FieldByName('REMAIN').Value := acqprc - bsum;
      FieldByName('BENEFIT').Value := FieldByName('DEAL_MONY').AsFloat - (acqprc - bsum);

      //MessageDlgTimer(FieldByName('SSUM').AsString );
      //MessageDlgTimer(FieldByName('REMAIN').AsString);
      //MessageDlgTimer(FieldByName('BENEFIT').AsString);
   end;
end;

procedure TGC7110S3.FormDestroy(Sender : TObject);
begin
   GC7110S3 := nil;
end;

procedure TGC7110S3.DetailBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   FREASON := self.QuickRep1.DataSet.FieldByName('REASON').AsString;
end;

procedure TGC7110S3.QRBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   self.QRLabel52.Caption := FREASON;
end;

procedure TGC7110S3.QRGroup1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
var
   i, j, idx : Integer;
begin
   with self.QRGroup1 do
   begin
      for i := 0 to ControlCount - 1 do
      begin

         // 인계부서
         case TQRPrintable(Controls[i]).Tag of
            1..5 :
               begin
                  if (TQRPrintable(Controls[i]).Tag > GC7110SR.FFList.Count) then
                     TQRPrintable(Controls[i]).Enabled := False
                  else
                  begin
                     TQRPrintable(Controls[i]).Enabled := True;

                     if Controls[i].ClassType = TQRLabel then
                     begin
                        idx := {GC7121SR.FFList.Count - }(TQRPrintable(Controls[i]).Tag - 1);
                        TQRLabel(Controls[i]).Caption := GC7110SR.FFList.Strings[idx];

                        if Length(TQRLabel(Controls[i]).Caption) < 9 then
                           if TQRLabel(Controls[i]).Top = TQRLabel(Controls[i]).HelpContext then
                              TQRLabel(Controls[i]).Top := TQRLabel(Controls[i]).Top + 8;
                     end;
                  end;
               end;
         end;                                     // case

      end;                                        // for

      QRShape38.Enabled := GC7110SR.FFList.Count > 0;
      QRLabel7.Enabled := GC7110SR.FFList.Count > 0;

   end;                                           //with

end;

end.
