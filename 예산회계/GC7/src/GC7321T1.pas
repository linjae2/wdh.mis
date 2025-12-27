//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7321S1 - 연말고정자산 내용년수별집계명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7321T1;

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
   TGC7321S1 = class(TForm)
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
      QRLabel5 : TQRLabel;
      QRLabel21 : TQRLabel;
      QRLabel10 : TQRLabel;
      QRLabel9 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRLabel6 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel14 : TQRLabel;
      DetailBand1 : TQRBand;
      QRDBText4 : TQRDBText;
      QRDBText6 : TQRDBText;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      QRDBText9 : TQRDBText;
      QRDBText13 : TQRDBText;
      QRDBText14 : TQRDBText;
      QRBand1 : TQRBand;
      QRLabel20 : TQRLabel;
      QRBand2 : TQRBand;
      QRLabel23 : TQRLabel;
      QRExpr3 : TQRExpr;
      QRExpr6 : TQRExpr;
      QRExpr8 : TQRExpr;
      QRExpr10 : TQRExpr;
      QRExpr12 : TQRExpr;
      QRExpr14 : TQRExpr;
      QRBand3 : TQRBand;
      QRLabel26 : TQRLabel;
      QRExpr2 : TQRExpr;
      QRExpr5 : TQRExpr;
      QRExpr7 : TQRExpr;
      QRExpr9 : TQRExpr;
      QRExpr11 : TQRExpr;
      QRExpr13 : TQRExpr;
      QRGroup1 : TQRGroup;
      QRDBText2 : TQRDBText;
      QRLabel11 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel18 : TQRLabel;
      QRDBText1 : TQRDBText;
      CDSet : TADOQuery;
      CDSetENDUYR : TIntegerField;
      CDSetACCT_CD : TStringField;
      CDSetACQ_PRC : TFloatField;
      CDSetPRE_DPRC_SUM : TFloatField;
      CDSetDSUM : TFloatField;
      CDSetCa_Sumdprc : TFloatField;
      CDSetCa_remain : TFloatField;
      CDSetcMGTNO : TIntegerField;
      CDSetACCT_NM : TStringField;
      procedure CDSetCalcFields(DataSet : TDataSet);
      procedure QRLabel16Print(sender : TObject; var Value : string);
      procedure QRLabel11Print(sender : TObject; var Value : string);
      procedure QRLabel18Print(sender : TObject; var Value : string);
      procedure QRLabel1Print(sender : TObject; var Value : string);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7321S1 : TGC7321S1;

implementation

uses GC7321T,
   GC7DMT;

{$R *.DFM}

procedure TGC7321S1.CDSetCalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      {기말상각비 }
      FieldByName('Ca_Sumdprc').Value := FieldByName('PRE_DPRC_SUM').AsFloat
         + FieldByName('DSUM').AsFloat;

      {미상각잔액 }
      FieldByName('Ca_remain').Value := FieldByName('ACQ_PRC').Value
         - FieldByName('Ca_Sumdprc').Value;
   end;
end;

procedure TGC7321S1.QRLabel16Print(sender : TObject; var Value : string);
begin
   Value := GC7321S.ed_year.Text + '년';
end;

procedure TGC7321S1.QRLabel11Print(sender : TObject; var Value : string);
begin
   case GC7321S.rg1.ItemIndex of
      0 : Value := '현재총보유자산';
      1 : Value := '취득일자별 총보유자산 :' + DateToStr(GC7321S.dtp_f.Date) + ' ~ ' + DateToStr(GC7321S.Dtp_t.date);
      2 :
         begin
            case GC7321S.rg2.ItemIndex of
               0 : Value := '1994. 12. 31 이전 취득분 중 감가상각완료되지 않은 자산';
               1 : Value := '1994. 12. 31 이전 취득한 모든자산';
               2 : Value := '1994. 12. 31 이전 취득분 중 '; // + GC7321S.ed_endyear.Text + '감가상각완료된 자산';
            end;
         end;
   end;
end;

procedure TGC7321S1.QRLabel18Print(sender : TObject; var Value : string);
begin
   if GC7321S.DBLCBoxCUFA.Text = '' then
      Value := '전  체'
   else
      Value := GC7321S.DBLCBoxCUFA.Text;
end;

procedure TGC7321S1.QRLabel1Print(sender : TObject; var Value : string);
begin
   {Case GC7321S.rg1.ItemIndex of
     0 : Value := '연말 고정자산 내용년수별 집계명세';
     1 : Value := '연말 고정자산 내용년수별 집계명세';
     2 : begin
           Case  GC7321S.rg1.ItemIndex of
             0 : Value := '연말 고정자산 내용년수별 집계명세';
             1 : Value := '연말 고정자산 내용년수별 집계명세';
             2 : Value := GC7321S.ed_endyear.Text + '년도 만료분 내용년수별 집계명세';
           end;
         end;
   end;}
end;

procedure TGC7321S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7321S1 := nil;
end;

end.
