unit GC5330T3;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  ExtCtrls, QuickRpt, Qrctrls, Db,   EntProv, Provider, eprovider;

type
  TGC5330S3 = class(TForm)
    QuickRep1: TQuickRep;
    TBand1: TQRBand;
    QRLabel1: TQRLabel;
    SBand1: TQRBand;
    DBand1: TQRBand;
    CHBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRDBText2: TQRDBText;
    qrdb_ModelNm: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel12: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel13: TQRLabel;
    QRExpr2: TQRExpr;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRSysData2: TQRSysData;
    QRLabel2: TQRLabel;
    qrlbl_term: TQRLabel;
    PageFooterBand1: TQRBand;
    QRSysData1: TQRSysData;
    CDSet1: TClientDataSet;
    qrlbl_OperDept: TQRLabel;
    QRLabel6: TQRLabel;
    EP_1: TEnteraProvider;
    CDSet1MGTNO: TStringField;
    CDSet1ACQ_DTE: TStringField;
    CDSet1ASSET_OPER_DEPT: TStringField;
    CDSet1ASSET_USE_DEPT: TStringField;
    CDSet1MODEL_NM: TStringField;
    CDSet1SZ: TStringField;
    CDSet1UNT: TStringField;
    CDSet1ACQ_PRC: TFloatField;
    CDSet1ASSET_ACQ_CD: TStringField;
    CDSet1ASSET_ACQ_NM: TStringField;
    CDSet1ASSET_FRCT_CD: TStringField;
    CDSet1ASSET_FRCT_NM: TStringField;
    CDSet1FIS_YR: TStringField;
    CDSet1COST_UNT: TStringField;
    CDSet1REASON: TMemoField;
    CDSet1COMMENTS: TStringField;
    CDSet1BUD_AGRE_NO: TStringField;
    CDSet1BUD_DTE: TStringField;
    CDSet1ASSET_OPER_NM: TStringField;
    CDSet1ASSET_USE_NM: TStringField;
    CDSet1PURPOSE: TMemoField;
    CDSet1CONT_CD: TStringField;
    CDSet1LuCONT_CD: TStringField;
    QRShape4: TQRShape;
    QRLabel10: TQRLabel;
    QRShape9: TQRShape;
    QRDBText1: TQRDBText;
    CDSet1HOSPI: TStringField;
    CDSet1LuHOSPI: TStringField;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel15: TQRLabel;
    QRDBText3: TQRDBText;
    QRGroup2: TQRGroup;
    QRBand2: TQRBand;
    QRDBText4: TQRDBText;
    QRLabel16: TQRLabel;
    QRExpr5: TQRExpr;
    QRLabel17: TQRLabel;
    QRExpr6: TQRExpr;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    qrlbl_UseDept: TQRLabel;
    ChildBand1: TQRChildBand;
    qrlbl_Bud: TQRLabel;
    QRLabel22: TQRLabel;
    QRShape8: TQRShape;
    QRLabel11: TQRLabel;
    QRDBText9: TQRDBText;
    CDSet1MAKER_NM: TStringField;
    QRShape13: TQRShape;
    QRShape18: TQRShape;
    qrsp_deptline: TQRShape;
    QRShape10: TQRShape;
    procedure QRExpr2Print(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC5330S3: TGC5330S3;

implementation

uses GCCMNDMT;


{$R *.DFM}

procedure TGC5330S3.QRExpr2Print(sender: TObject; var Value: String);
begin
  Value := FloatToStrF(QRExpr2.Value.dblResult,ffCurrency,15,0);
end;

procedure TGC5330S3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGC5330S3.DBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Li_Idx : Integer;
begin
  try
    qrlbl_UseDept.Caption  := '';
    qrlbl_OperDept.Caption := CDSet1.FieldByName('ASSET_OPER_DEPT').AsString + ' ' +
                              CDSet1.FieldByName('ASSET_OPER_NM').AsString ;

    if CDSet1.FieldByName('ASSET_OPER_DEPT').AsString <> CDSet1.FieldByName('ASSET_USE_DEPT').AsString then
    begin
       qrlbl_UseDept.Caption := CDSet1.FieldByName('ASSET_USE_DEPT').AsString + ' ' +
                                CDSet1.FieldByName('ASSET_USE_NM').AsString ;
    end;

    if CDSet1.FieldByName('FIS_YR').AsString = '' then Exit;
    qrsp_deptline.Enabled := (CDSet1.FieldByName('PURPOSE').AsString = '')
 (* 예산신청내역을 보여주었으나, 200-01-19일 장현수씨 요구 용도만 보여주게 고침 *)
{    if (CDSet1.FieldByName('REASON').AsString  = '') and
       (CDSet1.FieldByName('PURPOSE').AsString = '') and
       (CDSet1.FieldByName('COMMENTS').AsString = '') then Exit;


    if CDSet1.FieldByName('PURPOSE').AsString <> '' then
      qrlbl_Bud.Caption := qrlbl_Bud.Caption +
                          CDSet1.FieldByName('PURPOSE').AsString + chr(13) ;


    qrlbl_Bud.Height  := Round(GC5330S3.Canvas.TextWidth(qrlbl_Bud.Caption) / 24);  }

  finally
{    qrdb_ModelNm.Height   := qrlbl_Bud.Height;
    qrlbl_OperDept.Height := qrlbl_Bud.Height;
    DBand1.Height         := qrlbl_Bud.Height + 10;
    for Li_Idx := 0 to GC5330S3.ComponentCount - 1 do
    begin
      if TQRShape(GC5330S3.Components[Li_Idx]).Parent = DBand1 then
         TQRShape(GC5330S3.Components[Li_Idx]).Height := DBand1.Height;
    end;  }
  end;


end;

procedure TGC5330S3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  QRGroup1.Height := 0;
  QRGroup2.Height := 0;  
end;

procedure TGC5330S3.ChildBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  Li_Idx : Integer;
begin
  qrlbl_Bud.Caption      := '';
  PrintBand :=  (CDSet1.FieldByName('PURPOSE').AsString <> '');
  if Not (PrintBand) then Exit;

  if CDSet1.FieldByName('PURPOSE').AsString <> '' then
     qrlbl_Bud.Caption := CDSet1.FieldByName('PURPOSE').AsString + chr(13) ;

  qrlbl_Bud.Height  := Round(GC5330S3.Canvas.TextWidth(qrlbl_Bud.Caption) / 60);
  ChildBand1.Height := qrlbl_Bud.Height + 10;

  for Li_Idx := 0 to GC5330S3.ComponentCount - 1 do
  begin
    if TQRShape(GC5330S3.Components[Li_Idx]).Parent = ChildBand1 then
       TQRShape(GC5330S3.Components[Li_Idx]).Height := ChildBand1.Height;
  end;
end;

end.
