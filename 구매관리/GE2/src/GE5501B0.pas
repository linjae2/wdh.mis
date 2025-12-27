//--------------------------------------------------------------------------------//
//  Form Id     : GE5501S0
//  Description : 재고 출력관리 사용부서 물품입고명세출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5501B0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
     Qrctrls, QuickRpt, ExtCtrls,
     ADODB;

type
     TGE5501R0 = class (TForm)
          CDSetIn: TADOQuery;
          CDSetInInNum: TStringField;
          CDSetInA_PUTIN_CLS: TStringField;
          CDSetInA_DEPT_CD: TStringField;
          CDSetInA_YR: TStringField;
          CDSetInA_SEQ: TIntegerField;
          CDSetInB_PUTIN_DTE: TStringField;
          CDSetInB_SEND_DEPT_CD: TStringField;
          CDSetInE_DEPT_NM: TStringField;
          CDSetInA_ASSET_CLS: TStringField;
          CDSetInA_MTR_CD: TStringField;
          CDSetInA_MTR_SUBCD: TStringField;
          CDSetInC_MTR_NM_KOR: TStringField;
          CDSetInC_SZ: TStringField;
          CDSetInC_UNT: TStringField;
          CDSetInA_QTY: TBCDField;
          CDSetInC_MAKER_CD: TStringField;
          CDSetInD_MAKER_NM: TStringField;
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
          QRLabel13: TQRLabel;
          QRLabel14: TQRLabel;
          QRLabel16: TQRLabel;
          QRLabel5: TQRLabel;
          QRLabel21: TQRLabel;
          QRLabel6: TQRLabel;
          QRLabel15: TQRLabel;
          DetailBand1: TQRBand;
          QRDBText5: TQRDBText;
          QRDBText6: TQRDBText;
          QRDBText7: TQRDBText;
          QRDBText8: TQRDBText;
          QRDBText9: TQRDBText;
          QRDBText10: TQRDBText;
          QRDBText2: TQRDBText;
          SummaryBand1: TQRBand;
          QRLabel20: TQRLabel;
          QRGroup1: TQRGroup;
          QRDBText1: TQRDBText;
          QRDBText3: TQRDBText;
          QRDBText4: TQRDBText;
          QRDBText14: TQRDBText;
          QRBand1: TQRBand;
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5501R0: TGE5501R0;

implementation

uses
     DBT0;

{$R *.DFM}

end.
