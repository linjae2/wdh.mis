//--------------------------------------------------------------------------------//
//  Form Id     : GE5502R0
//  Description : 재고 출력관리 사용부서 물품불출명세출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5502B0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
     Qrctrls, QuickRpt, ExtCtrls, ADODB;

type
     TGE5502R0 = class (TForm)
          CDSetOut: TADOQuery;
          CDSetOutOutNum: TStringField;
          CDSetOutA_TOUT_CLS: TStringField;
          CDSetOutA_DEPT_CD: TStringField;
          CDSetOutA_YR: TStringField;
          CDSetOutA_SEQ: TIntegerField;
          CDSetOutB_TOUT_DTE: TStringField;
          CDSetOutB_RECE_DEPT_CD: TStringField;
          CDSetOutA_ASSET_CLS: TStringField;
          CDSetOutA_MTR_CD: TStringField;
          CDSetOutA_MTR_SUBCD: TStringField;
          CDSetOutC_MTR_NM_KOR: TStringField;
          CDSetOutC_SZ: TStringField;
          CDSetOutC_UNT: TStringField;
          CDSetOutA_QTY: TBCDField;
          CDSetOutD_DEPT_NM: TStringField;
          QuickRep1: TQuickRep;
          PageHeaderBand1: TQRBand;
          QRShape1: TQRShape;
          QRLabel1: TQRLabel;
          QRLabel3: TQRLabel;
          QRLabel4: TQRLabel;
          QRLabel2: TQRLabel;
          QRLabel7: TQRLabel;
          QRLabel8: TQRLabel;
          QRSysData2: TQRSysData;
          QRSysData3: TQRSysData;
          QRLabel9: TQRLabel;
          QRLabel10: TQRLabel;
          QRLabel11: TQRLabel;
          QRLabel12: TQRLabel;
          QRLabel5: TQRLabel;
          QRLabel21: TQRLabel;
          QRLabel13: TQRLabel;
          QRLabel14: TQRLabel;
          QRLabel16: TQRLabel;
          QRLabel6: TQRLabel;
          QRLabel15: TQRLabel;
          DetailBand1: TQRBand;
          QRDBText5: TQRDBText;
          QRDBText6: TQRDBText;
          QRDBText7: TQRDBText;
          QRDBText8: TQRDBText;
          QRDBText9: TQRDBText;
          QRDBText10: TQRDBText;
          SummaryBand1: TQRBand;
          QRLabel20: TQRLabel;
          QRGroup1: TQRGroup;
          QRDBText1: TQRDBText;
          QRDBText2: TQRDBText;
          QRDBText3: TQRDBText;
          QRDBText4: TQRDBText;
          QRBand1: TQRBand;
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5502R0: TGE5502R0;

implementation

uses
     DBT0;

{$R *.DFM}

end.
