unit GE4505B0;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
   quickrpt, ExtCtrls, Db,
   ADODB;

type
   TGE4505R0 = class(TForm)
      DS_Card: TDataSource;
      CDSet_Card: TADOQuery;
      CDSet_BeforeQty: TADOQuery;
      CDSet_CardDTE: TStringField;
      CDSet_CardMONTH: TStringField;
      CDSet_CardASSET_CLS: TStringField;
      CDSet_CardMTR_CD: TStringField;
      CDSet_CardMTR_SUBCD: TStringField;
      CDSet_CardMTR_NM_KOR: TStringField;
      CDSet_CardMTR_NM_ENG2: TStringField;
      CDSet_CardSZ: TStringField;
      CDSet_CardUNT: TStringField;
      CDSet_CardLST_PRC: TFloatField;
      CDSet_CardAVE_PRC: TFloatField;
      CDSet_CardSOME_STCK: TFloatField;
      CDSet_CardPROT_STCK: TFloatField;
      CDSet_CardPUTIN_SUM_QTY: TFloatField;
      CDSet_CardPUTIN_MONY: TFloatField;
      CDSet_CardTOUT_SUM_QTY: TFloatField;
      CDSet_CardOUT_MONY: TFloatField;
      CDSet_CardCURR_STCK_QTY: TFloatField;
      CDSet_CardCURR_STCK_MONY: TFloatField;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape2: TQRShape;
      QRLabel1: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData3: TQRSysData;
      QRLabel17: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel11: TQRLabel;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRDBText16: TQRDBText;
      QRLabel20: TQRLabel;
      QRLabel30: TQRLabel;
      QRBand1: TQRBand;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRGroup1: TQRGroup;
      QRLabel13: TQRLabel;
      QRDBText17: TQRDBText;
      QRLabel31: TQRLabel;
      QRDBText20: TQRDBText;
      QRBand2: TQRBand;
      QRLabel12: TQRLabel;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRDBText19: TQRDBText;
      QRGroup2: TQRGroup;
      QRBand3: TQRBand;
      QRLabel3: TQRLabel;
      QRDBText1: TQRDBText;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRDBText18: TQRDBText;
    CDSet_CardBF_STCK_QTY: TBCDField;
    CDSet_CardBF_STCK_MONY: TBCDField;
    QRShape1: TQRShape;
    QRLabel16: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel29: TQRLabel;
    QRExpr5: TQRExpr;
      procedure DS_CardDataChange(Sender: TObject; Field: TField);
      procedure QRLabel20Print(sender: TObject; var Value: string);
      procedure QRLabel30Print(sender: TObject; var Value: string);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4505R0: TGE4505R0;

implementation

uses DBT1, GE4505T1, DBT0;

{$R *.DFM}

procedure TGE4505R0.DS_CardDataChange(Sender: TObject; Field: TField);
//var temp :String;
begin
(*   //	temp := FormatDateTime('yyyy-mm-',GE4505S1.DTP1.Date)+'01';
   with CDSet_BeforeQty do
   begin
      Close;
      Sql.BeginUpdate;
      Sql.Clear;
      Sql.Add('SELECT  A.B_M_STCK_QTY CURR_STCK_QTY,                    ');
      Sql.Add('        ROUND((A.B_M_STCK_QTY*B.AVE_PRC),0) MONY         ');
      Sql.Add(' FROM GEMTSTDT A, GEMAVPRT B                           ');
      Sql.Add('Where A.ASSET_CLS = B.ASSET_CLS                        ');
      Sql.Add('AND   A.MTR_CD    = B.MTR_CD                           ');
      Sql.Add('AND   A.MTR_SUBCD = B.MTR_SUBCD                        ');
      Sql.Add('and   B.OCC_DTE   = A.DTE                              ');
      Sql.Add('AND   A.ASSET_CLS = ''' + CDSet_Card.FieldByName('ASSET_CLS').AsString + '''  ');
      Sql.Add('AND   A.MTR_CD    = ''' + CDSet_Card.FieldByName('MTR_CD').AsString + '''     ');
      Sql.Add('AND   A.MTR_SUBCD = ''' + CDSet_Card.FieldByName('MTR_SUBCD').AsString + '''  ');
      Sql.Add('AND   A.DTE       = (Select MAX(AA.DTE)                ');
      Sql.Add('                      From  GEMTSTDT AA                ');
      Sql.Add('                     Where  AA.ASSET_CLS = A.ASSET_CLS ');
      Sql.Add('                      And   AA.MTR_CD    = A.MTR_CD    ');
      Sql.Add('                      And   AA.MTR_SUBCD = A.MTR_SUBCD ');
      Sql.Add('                      And   AA.DTE  <= ''' + FormatDateTime('yyyy-mm-', GE4505S1.DTP1.Date) +
         '''||''01'' )    ');
      Sql.EndUpdate;
      Open;
   end;
*)   
end;

procedure TGE4505R0.QRLabel20Print(sender: TObject; var Value: string);
begin
   Value := GE4505S1.Combx_MgtDept.Text + '  ' + GE4505S1.stx_MgtDeptNm.Caption;
end;

procedure TGE4505R0.QRLabel30Print(sender: TObject; var Value: string);
begin
   Value := DateToStr(GE4505S1.DTP1.Date) + ' ~ ' + DateToStr(GE4505S1.DTP2.Date)
end;

end.

