unit GA8665B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, ADODB;

type
  TGA8665R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabelYr: TQRLabel;
    QRLabelWorkAt: TQRLabel;
    QRLabelDte: TQRLabel;
    ColumnHeaderBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRSysData4: TQRSysData;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRLabelJung: TQRLabel;
    QRLabelBu: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape18: TQRShape;
    SummaryBand1: TQRBand;
    QRShape19: TQRShape;
    QRShape21: TQRShape;
    QRShape20: TQRShape;
    QRShape22: TQRShape;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRSysData3: TQRSysData;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1LuPOSRK: TStringField;
    CDSet1LuDEPT_CD: TStringField;
    CDSet1ROOM: TStringField;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1EXAM_SPVR_ID: TStringField;
    CDSet1EXM_DTE: TStringField;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1SPVR_CLS: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet2LuPOSRK: TStringField;
    CDSet2LuDEPT_CD: TStringField;
    CDSet2ROOM: TStringField;
    CDSet2YR: TStringField;
    CDSet2EXP_WORKAT: TBCDField;
    CDSet2EXAM_SPVR_ID: TStringField;
    CDSet2EXM_DTE: TStringField;
    CDSet2NM: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2SPVR_CLS: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QuickRep1BeforePrint(Sender: TQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8665R: TGA8665R;

implementation

{$R *.DFM}

procedure TGA8665R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8665R := nil;
   Action := caFree;
end;

procedure TGA8665R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  if QuickRep1.DataSet = CDSet2 then     //부감독의 레코드수가 많을 경우
  begin
    //정감독(CDSet1)의 Cursor가 다음 레코드를 가르치도록 한다.
    CDSet1.Next;
    //만약 마지막 레코드이면 다음에 빈 레코드를 추가하여 빈란이 프린트되게 한다.
    if CDSet1.EOF then CDSet1.Append;
  end
  else                                   //정감독의 레코드수가 많을 경우
  begin
    //부감독(CDSet2)의 Cursor가 다음 레코드를 가르치도록 한다.
    CDSet2.Next;
    //만약 마지막 레코드이면 다음에 빈 레코드를 추가하여 빈란이 프린트되게 한다.
    if CDSet2.EOF then CDSet2.Append;
  end
end;

procedure TGA8665R.QuickRep1BeforePrint(Sender: TQuickRep;
  var PrintReport: Boolean);
begin
  if QuickRep1.DataSet = CDSet2 then     //부감독의 레코드수가 많을 경우
  begin
  //프린트하기 전, Cursor의 위치를 reset한다.
  CDSet1.First;
  end
  else                                   //정감독의 레코드수가 많을 경우
  begin
  //부감독(CDSet2)의 Cursor가 다음 레코드를 가르치도록 한다.
  CDSet2.First;
  end
end;

end.
