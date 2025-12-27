//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7120S11 - 이동보고서출력(관리부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7120T11;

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
   TGC7120S11 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRLabel2 : TQRLabel;
      QRLabel12 : TQRLabel;
      QRLabel13 : TQRLabel;
      QRLabel17 : TQRLabel;
      QRLabel16 : TQRLabel;
      QRBand2 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText3 : TQRDBText;
      PG2_F : TQRBand;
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
      QRDBText4 : TQRDBText;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1OLD_COST_UNT : TStringField;
      CDSET1NEW_COST_UNT : TStringField;
      CDSET1DEPT_NM : TStringField;
      CDSET1OLD_DEPT_NM : TStringField;
      QRDBText5 : TQRDBText;
      CDSET1MV_DTE : TStringField;
      CDSET1MV_REASON : TStringField;
      QRDBText12 : TQRDBText;
      QRLabel3 : TQRLabel;
      QRDBText14 : TQRDBText;
      QRLabel1 : TQRLabel;
      QRShape34 : TQRShape;
      QRShape35 : TQRShape;
      QRShape36 : TQRShape;
      QRShape37 : TQRShape;
      QRShape1 : TQRShape;
      QRShape2 : TQRShape;
      QRShape3 : TQRShape;
      QRShape4 : TQRShape;
      CDSET1ACQ_PRC : TBCDField;
      QRDBText6 : TQRDBText;
      QRSysData1 : TQRSysData;
      QRBand3 : TQRBand;
      QRGroup2 : TQRGroup;
      CDSET1REGDTE : TStringField;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel3Print(sender : TObject; var Value : string);
      procedure QRLabel4Print(sender : TObject; var Value : string);
    procedure PG2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
      //// 2007-07-10(+)
      procedure SetTitle(sTitleList: TStringList);
      //////////////////////
   end;

var
   GC7120S11 : TGC7120S11;

implementation
uses GC7120TR,
   GC7DMT;
{$R *.DFM}

procedure TGC7120S11.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7120S11 := nil;
end;

procedure TGC7120S11.QRLabel3Print(sender : TObject; var Value : string);
begin
   if GC7120SR.rg1.Itemindex = 0 then
      Value := DateToStr(GC7120SR.dtp1.Date)
   else
      Value := DateToStr(GC7120SR.dtp2.Date);
end;

procedure TGC7120S11.QRLabel4Print(sender : TObject; var Value : string);
begin
   if GC7120SR.rg1.Itemindex = 0 then
      Value := GC7120SR.DBLCBoxCU1.Text
   else
      Value := GC7120SR.DBLCBoxCU3.Text
end;

procedure TGC7120S11.PG2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
end;

//// 2007-07-10(+)
procedure TGC7120S11.SetTitle(sTitleList: TStringList);
const
   RWidth = 65;     /// 결재박스 사이즈
   TotCnt = 5;       // 결재라인최대갯수
var
   i: Integer;

   Box_h: array[0..4] of TQRShape;      //(QRShape23, QRShape22, QRShape18, QRShape17, QRShape16);
   Box_c: array[0..4] of TQRShape;      //(QRShape21, QRShape20, QRShape15, QRShape14, QRShape13);
   Box_l: array[0..4] of TQRLabel;      //(QRLabel28, QRLabel27, QRLabel26, QRLabel25, QRLabel24);
begin
   Box_h[0] := QRShape23;
   Box_h[1] := QRShape22;
   Box_h[2] := QRShape18;
   Box_h[3] := QRShape17;
   Box_h[4] := QRShape16;

   Box_c[0] := QRShape21;
   Box_c[1] := QRShape20;
   Box_c[2] := QRShape15;
   Box_c[3] := QRShape14;
   Box_c[4] := QRShape13;

   Box_l[0] := QRLabel28;
   Box_l[1] := QRLabel27;
   Box_l[2] := QRLabel26;
   Box_l[3] := QRLabel25;
   Box_l[4] := QRLabel24;

   QRShape19.Enabled := sTitleList.Count > 0;    // 자산관리부서
   QRLabel29.Enabled := sTitleList.Count > 0;
   QRShape24.Enabled := sTitleList.Count > 0;
   QRLabel40.Enabled := (sTitleList.Count > 2);    // 자신이동을(승인 확인 지시)함

   if sTitleList.Count <= 0 then exit;

   for i:=0 to sTitleList.Count-1 do
   begin
      TQRShape(Box_h[i]).Enabled := True;
      TQRShape(Box_c[i]).Enabled := True;

      TQRLabel(Box_l[sTitleList.Count -1 - i]).Enabled := True;
      TQRLabel(Box_l[sTitleList.Count -1 - i]).Caption := sTitleList.Strings[i];
   end;
   QRShape19.Left := TQRShape(Box_h[sTitleList.Count - 1]).Left - QRShape19.Width + 1;
   QRLabel29.Left := QRShape19.Left + 6;
   QRShape24.Left := TQRShape(Box_h[sTitleList.Count - 1]).Left;
   QRShape24.Width := (RWidth -1) * sTitleList.Count;
   if STitleList.Count <= 2 then QRShape24.Width := QRShape24.Width + 1;
   QRLabel40.Left := QRShape24.Left + 2;
   QRLabel40.Width := QRShape24.Width - 4;
end;
//////////////////////


end.
