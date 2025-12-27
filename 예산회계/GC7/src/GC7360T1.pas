unit GC7360T1;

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
   Provider,
   ADODB;

type
   TGC7360S1 = class(TForm)
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1MODEL_NM : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TBCDField;
      CDSet1SACQ_PRC : TBCDField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ACCT_NM : TStringField;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1ENDUYR : TIntegerField;
      CDSet1HOSPI : TStringField;
      CDSet1CODANME : TStringField;
      CDSet1PRE_DPRC_SUM : TBCDField;
      CDSet1YR_DPRC_SUM : TBCDField;
      QuickRep1 : TQuickRep;
      CHBand1 : TQRBand;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel21 : TQRLabel;
      DBand1 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText13 : TQRDBText;
      SBand1 : TQRBand;
      QRLabel14 : TQRLabel;
      QRExpr8 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRLabel23 : TQRLabel;
      QRLabel24 : TQRLabel;
      TBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel1 : TQRLabel;
      QRLabel2 : TQRLabel;
      QRLACCT : TQRLabel;
      QRLYR : TQRLabel;
      QRLabel15 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel19 : TQRLabel;
      QRLabel20 : TQRLabel;
      QRDBText11 : TQRDBText;
      QRDBText12 : TQRDBText;
      QRLabel3 : TQRLabel;
      QRGroup1 : TQRGroup;
      QRBand1 : TQRBand;
      QRLabel16 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr4 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRLabel22 : TQRLabel;
      QRLabel18 : TQRLabel;
      CDSet1ca_sum : TFloatField;
      CDSet1ca_remain : TFloatField;
      CDSet1Ca_mgtno : TStringField;
      CDSet1Ca_operdept : TStringField;
      CDSet1Ca_codanme : TStringField;
      CDSet1ca_enduyr : TStringField;
      CDSet1REMAIN_MM : TIntegerField;
      procedure CDSet12CalcFields(DataSet : TDataSet);
      procedure QRLACCTPrint(sender : TObject; var Value : string);
      procedure QRLYRPrint(sender : TObject; var Value : string);
      procedure QRGroup1AfterPrint(Sender : TQRCustomBand;
         BandPrinted : Boolean);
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
      procedure CDSet1CalcFields(DataSet : TDataSet);
   private
      sMgtno : string;
      cAccMgt : double;
      cALLMgt : double;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7360S1 : TGC7360S1;

implementation

uses GC7360T,
   GC7DMT;

{$R *.DFM}

procedure TGC7360S1.CDSet12CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('ca_sum').Value := FieldByName('PRE_DPRC_SUM').Value + FieldByName('yr_dprc_sum').Value;
      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').Value;
   end;
end;

procedure TGC7360S1.QRLACCTPrint(sender : TObject; var Value : string);
begin
   if GC7360S.DBLCBoxCUFA.Text = '' then
      Value := '전  체'
   else
      Value := GC7360S.DBLCBoxCUFA.Text;
end;

procedure TGC7360S1.QRLYRPrint(sender : TObject; var Value : string);
begin
   if GC7360S.rg1.ItemIndex = 2 then
      Value := GC7360S.ed_acqdte.Text + '년'
   else
      Value := GC7360S.ed_year.Text + '년';
end;

procedure TGC7360S1.QRGroup1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   //QRGroup1.ForceNewPage := False;
end;

procedure TGC7360S1.DBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   //QRGroup1.ForceNewPage := True;
   if CDSet1.FieldByName('seqno').Value = 1 then
   begin
      cAccMgt := cAccMgt + 1;
      cALLMgt := cALLMgt + 1;
   end;
end;

procedure TGC7360S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   //QRGroup1.ForceNewPage := False;
   QRGroup1.height := 0;
   sMgtno := '';
   cAccMgt := 0;
   cALLMgt := 0;
end;

procedure TGC7360S1.QRBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel22.Caption := FormatFloat('#,##0', cAccMgt);
end;

procedure TGC7360S1.QRBand1AfterPrint(Sender : TQRCustomBand;
   BandPrinted : Boolean);
begin
   cAccMgt := 0;
end;

procedure TGC7360S1.SBand1BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   QRLabel23.Caption := FormatFloat('#,##0', cALLMgt);
end;

procedure TGC7360S1.CDSet1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('ca_sum').Value := FieldByName('PRE_DPRC_SUM').Value + FieldByName('yr_dprc_sum').Value;
      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').Value;

      //대표값
      if (RecNo = 1) or (sMgtno <> FieldByName('MGTNO').AsString) then
      begin
         sMgtno := FieldByName('MGTNO').AsString;

         FieldByName('Ca_mgtno').Value := FieldByName('MGTNO').Value;
         FieldByName('Ca_operdept').Value := FieldByName('ASSET_OPER_DEPT').Value;
         FieldByName('Ca_codanme').Value := FieldByName('CODANME').Value;
         FieldByName('Ca_enduyr').Value := FieldByName('ENDUYR').Value;
         if FieldByName('REMAIN_MM').AsInteger > 0 then
            FieldByName('Ca_enduyr').Value := FieldByName('Ca_enduyr').Value +
               ' (' + IntToStr(FieldByName('ENDUYR').AsInteger) + ')';

      end;

      {if FieldByName('seqno').Value = 1 then
      begin
        cAccMgt := cAccMgt + 1;
        cALLMgt := cALLMgt + 1;
      end;}
   end;
end;

end.
