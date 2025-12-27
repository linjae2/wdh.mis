//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7150S - 고정자산변동현황조회(운영부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7150T1;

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
   TGC7150S1 = class(TForm)
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRBand2 : TQRBand;
      QRBand3 : TQRBand;
      QRBand4 : TQRBand;
      QRLabel1 : TQRLabel;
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
      QRLabel12 : TQRLabel;
      QRBand5 : TQRBand;
      QRGroup1 : TQRGroup;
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
      QRDBText12 : TQRDBText;
      QRSysData1 : TQRSysData;
      QRSysData2 : TQRSysData;
      QRLabel13 : TQRLabel;
      QRLabel14 : TQRLabel;
      QRShape2 : TQRShape;
      QRLabel16 : TQRLabel;
      QRLabel15 : TQRLabel;
      QRDBText1 : TQRDBText;
      QRLabel17 : TQRLabel;
      CDSET_1 : TADOQuery;
      CDSET_1mgtno : TStringField;
      CDSET_1model_nm : TStringField;
      CDSET_1sz : TStringField;
      CDSET_1enduyr : TIntegerField;
      CDSET_1asset_oper_dept : TStringField;
      CDSET_1acq_dte : TStringField;
      CDSET_1acq_prc : TFloatField;
      CDSET_1mv_dte : TStringField;
      CDSET_1old_cost_unt : TStringField;
      CDSET_1new_cost_unt : TStringField;
      CDSET_1chk : TStringField;
      CDSET_1seqno : TIntegerField;
      CDSET_1acct_cd : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure QRLabel17Print(sender : TObject; var Value : string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7150S1 : TGC7150S1;

implementation

uses GC7DMT,
   GC7150T;

{$R *.DFM}

procedure TGC7150S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7150S1 := nil;
end;

procedure TGC7150S1.QRLabel17Print(sender : TObject; var Value : string);
begin
   if GC7150S.ed_dept.Text = '' then
      Value := '전체'
   else
      Value := GC7150S.DBLCBoxCUFA.Text;
end;

end.
