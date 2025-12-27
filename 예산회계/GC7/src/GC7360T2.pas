//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7360S2 - 연말고정자산 감가상각명세(A4))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7360T2;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   ADODB;

type
   TGC7360S2 = class(TForm)
      QuickRep1 : TQuickRep;
      DBand1 : TQRBand;
      SBand1 : TQRBand;
      TBand1 : TQRBand;
      QRLabel1 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRLACCT : TQRLabel;
      QRLYR : TQRLabel;
      QRLabel14 : TQRLabel;
      QRDBText2 : TQRDBText;
      QRShape2 : TQRShape;
      QRLabel15 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel19 : TQRLabel;
      QRLabel20 : TQRLabel;
      QRDBText11 : TQRDBText;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRDBText12 : TQRDBText;
      QRLabel23 : TQRLabel;
      QRLabel24 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRLabel26 : TQRLabel;
      QRBand1 : TQRBand;
      QRLabel16 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRLabel22 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRDBText15 : TQRDBText;
      QRLabel21 : TQRLabel;
      QRLabel33 : TQRLabel;
      QRLabel34 : TQRLabel;
      QRLabel35 : TQRLabel;
      QRLabel36 : TQRLabel;
      QRLabel37 : TQRLabel;
      QRLabel38 : TQRLabel;
      QRLabel39 : TQRLabel;
      QRLabel40 : TQRLabel;
      QRLabel41 : TQRLabel;
      QRShape1 : TQRShape;
      QRShape3 : TQRShape;
      QRDBText16 : TQRDBText;
      QRDBText18 : TQRDBText;
      QRLabel5 : TQRLabel;
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD : TStringField;
      CDSet1ACCT_NM : TStringField;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1CODANME : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ENDUYR : TIntegerField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1PRE_DPRC_SUM : TFloatField;
      CDSet1YR_DPRC_SUM : TFloatField;
      CDSet1ca_sum : TFloatField;
      CDSet1ca_remain : TFloatField;
      CDSet1sACQ_PRC : TFloatField;
      CDSet1Ca_mgtno : TStringField;
      CDSet1Ca_operdept : TStringField;
      CDSet1Ca_codanme : TStringField;
      CDSet1ca_enduyr : TStringField;
      CDSet1REMAIN_MM : TIntegerField;
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure QRLACCTPrint(sender : TObject; var Value : string);
      procedure QRLYRPrint(sender : TObject; var Value : string);
      procedure DBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
      procedure QRBand1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
      procedure SBand1BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      sMgtno : string;
      cAccMgt : double;
      cALLMgt : double;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7360S2 : TGC7360S2;

implementation

uses GC7360T,
   GC7DMT;

{$R *.DFM}

procedure TGC7360S2.CDSet1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('ca_sum').Value := FieldByName('PRE_DPRC_SUM').Value + FieldByName('yr_dprc_sum').Value;
      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').Value;

      //대표값
      if (RecNo = 1) or (sMgtno <> FieldByName('mgtno').AsString) then
      begin
         sMgtno := FieldByName('mgtno').AsString;

         FieldByName('Ca_mgtno').Value := FieldByName('mgtno').Value;
         FieldByName('Ca_operdept').Value := FieldByName('asset_oper_dept').Value;
         FieldByName('Ca_codanme').Value := FieldByName('codanme').Value;
         FieldByName('Ca_enduyr').Value := FieldByName('enduyr').Value;
         if FieldByName('REMAIN_MM').AsInteger > 0 then
            FieldByName('Ca_enduyr').Value := FieldByName('Ca_enduyr').Value +
               ' (' + IntToStr(FieldByName('REMAIN_MM').AsInteger) + ')';

      end;

   end;
end;

procedure TGC7360S2.QRLACCTPrint(sender : TObject; var Value : string);
begin
   if GC7360S.DBLCBoxCUFA.Text = '' then
      Value := '전  체'
   else
      Value := GC7360S.DBLCBoxCUFA.Text;
end;

procedure TGC7360S2.QRLYRPrint(sender : TObject; var Value : string);
begin
   if GC7360S.rg1.ItemIndex = 2 then
      Value := GC7360S.ed_acqdte.Text + '년'
   else
      Value := GC7360S.ed_year.Text + '년';
end;

procedure TGC7360S2.DBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin

   if CDSet1.FieldByName('seqno').Value = 1 then
   begin
      cAccMgt := cAccMgt + 1;
      cALLMgt := cALLMgt + 1;
   end;
end;

procedure TGC7360S2.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   QRGroup1.height := 0;
   cAccMgt := 0;
   cALLMgt := 0;
   sMgtno := '';

end;

procedure TGC7360S2.QRBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin

   QRLabel22.Caption := FormatFloat('#,##0', cAccMgt);

end;

procedure TGC7360S2.QRBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   cAccMgt := 0;
end;

procedure TGC7360S2.SBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel23.Caption := FormatFloat('#,##0', cALLMgt);
end;

end.
