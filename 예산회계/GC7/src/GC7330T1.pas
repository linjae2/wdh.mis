//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7330S - 고정자산변동현황조회(관리부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7330T1;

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
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   Db,
   ADODB;

type
   TGC7330S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRShape2 : TQRShape;
      QRLabel1 : TQRLabel;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRBand2 : TQRBand;
      QRLabel2 : TQRLabel;
      QRLabel3 : TQRLabel;
      QRLabel4 : TQRLabel;
      QRLabel5 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel7 : TQRLabel;
      QRLabel8 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel11 : TQRLabel;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      QRDBText5 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText10 : TQRDBText;
      QRDBText11 : TQRDBText;
      QRBand5 : TQRBand;
      QRGroup1 : TQRGroup;
      QRLabel15 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRLabel17 : TQRLabel;
      QRDBText12 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRLabel12 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRLabel19 : TQRLabel;
      QRDBText15 : TQRDBText;
      QRDBText16 : TQRDBText;
      QRLabel_FRCT : TQRLabel;
      QRLabel20 : TQRLabel;
      QRDBText17 : TQRDBText;
      QRLabel21 : TQRLabel;
      CDSet1 : TADOQuery;
      ADOQuery1 : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      StringField3 : TStringField;
      IntegerField1 : TIntegerField;
      StringField4 : TStringField;
      StringField5 : TStringField;
      StringField6 : TStringField;
      IntegerField2 : TIntegerField;
      StringField7 : TStringField;
      FloatField1 : TFloatField;
      StringField8 : TStringField;
      StringField9 : TStringField;
      StringField10 : TStringField;
      StringField11 : TStringField;
      StringField12 : TStringField;
      StringField13 : TStringField;
      StringField14 : TStringField;
      CDSet1asset_oper_dept : TStringField;
      CDSet1lu_oper_nm : TStringField;
      CDSet1mgtno : TStringField;
      CDSet1seqno : TIntegerField;
      CDSet1acct_cd : TStringField;
      CDSet1model_nm : TStringField;
      CDSet1sz : TStringField;
      CDSet1enduyr : TIntegerField;
      CDSet1acq_dte : TStringField;
      CDSet1acq_prc : TFloatField;
      CDSet1mv_dte : TStringField;
      CDSet1old_cost_unt : TStringField;
      CDSet1lu_old_cost_nm : TStringField;
      CDSet1new_cost_unt : TStringField;
      CDSet1lu_new_cost_nm : TStringField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1lu_frct_nm : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel17Print(sender : TObject; var Value : string);
      procedure QuickRep1BeforePrint(Sender : TCustomQuickRep;
         var PrintReport : Boolean);
      procedure QRLabel18Print(sender : TObject; var Value : string);
      procedure QRLabel_FRCTPrint(sender : TObject; var Value : string);
      procedure QRLabel21Print(sender : TObject; var Value : string);
      procedure FormShow(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7330S1 : TGC7330S1;

implementation

uses GC7330T,
   GC7DMT;

{$R *.DFM}

procedure TGC7330S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7330S1 := nil;
end;

procedure TGC7330S1.QRLabel17Print(sender : TObject; var Value : string);
begin
   Value := GC7330S.DBLCBoxCUFA.Text;
end;

procedure TGC7330S1.QuickRep1BeforePrint(Sender : TCustomQuickRep;
   var PrintReport : Boolean);
begin
   if GC7330S.rg1.ItemIndex = 1 then
   begin
      QRGroup1.Enabled := false;
      QRGroup1.FooterBand.Enabled := false;
      QRLabel1.Caption := '관리번호별 이동현황';
   end
   else
   begin
      QRLabel1.Caption := '부서별 이동현황';
   end;

end;

procedure TGC7330S1.QRLabel18Print(sender : TObject; var Value : string);
begin
   Value := datetostr(GC7330S.DTP1.Date) + '~' + datetostr(GC7330S.DTP2.Date);
end;

procedure TGC7330S1.QRLabel_FRCTPrint(sender : TObject; var Value : string);
begin
   if (GC7330S.ed_frct_f.Text = '') and (GC7330S.ed_frct_t.Text = '') then
      Value := ''
   else
      Value := '자산분류 : ' + GC7330S.ed_frct_f.Text + '~' + GC7330S.ed_frct_t.Text;
end;

procedure TGC7330S1.QRLabel21Print(sender : TObject; var Value : string);
begin
   if (GC7330S.cbo_acct_f.Text = '') and (GC7330S.cbo_acct_t.Text = '') then
      Value := ''
   else
      Value := '계정 : ' + GC7330S.cbo_acct_f.Text + '~' + GC7330S.cbo_acct_t.Text;
end;

procedure TGC7330S1.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;
   // lookup 필드설정
   GC7DMS.pc_CDSet_pro('119', GC7DMS.CDSet19);

end;

end.
