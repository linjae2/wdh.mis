unit GBG1101B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls ;

type
  TGBG1101R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRLabel2: TQRLabel;
    QRShape6: TQRShape;
    QRLabel3: TQRLabel;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRLabel4: TQRLabel;
    QRShape9: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape10: TQRShape;
    QRLabel9: TQRLabel;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape28: TQRShape;
    QRShape11: TQRShape;
    qrlb_CostUntNm: TQRLabel;
    QRBand1: TQRBand;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape20: TQRShape;
    QRShape30: TQRShape;
    QRShape29: TQRShape;
    QRShape18: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    qrlb_JobNm: TQRLabel;
    qrlb_Id: TQRLabel;
    qrlb_WkNm: TQRLabel;
    qrlb_WkSsn: TQRLabel;
    qrlb_WkCareInsNo: TQRLabel;
    DetailBand1: TQRBand;
    qrlb_Emp_Rel: TQRLabel;
    QRShape21: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    qrlb_Nm: TQRLabel;
    qrlb_Ssn: TQRLabel;
    qrlb_Inst_No: TQRLabel;
    qrlb_Careins_No: TQRLabel;
    QRShape36: TQRShape;
    SummaryBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRLabel16: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRShape33: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    nCount,nCnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GBG1101R: TGBG1101R;

implementation

uses mUtils, GBDMT, GBG1100T;

{$R *.DFM}

procedure TGBG1101R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
  qrlb_CostUntNm.Caption   := GBG1100S.CDSet1Lu_CostUntNm.Value;
  qrlb_JobNm.Caption       := GBG1100S.CDSet1Lu_JobNm.Value;
  qrlb_Id.Caption          := GBG1100S.CDSet1ID.Value;
  qrlb_WkNm.Caption        := GBG1100S.CDSet1NM.Value;
  qrlb_WkSsn.Caption       := GBG1100S.CDSet1SSN.DisplayText;
  qrlb_WkCareInsNo.Caption := GBG1100S.CDSet1CAREINS_NO.Value;

  if (nCnt >= nCount) then
  begin
    qrlb_Emp_Rel.Caption := GBG1100S.CDSet2EMP_REL.Value;
    qrlb_Nm.Caption      := GBG1100S.CDSet2NM.Value;
    qrlb_Ssn.Caption     := GBG1100S.CDSet2SSN.DisplayText;
    qrlb_Inst_No.Caption := GBG1100S.CDSet2INST_NO.Value;
    qrlb_Careins_No.Caption:= GBG1100S.CDSet2CAREINS_NO.Value;
    inc(nCount);
    GBG1100S.CDSet2.Next;

    MoreData := True;
  end
  else
  begin
    if (nCount < 6)then
    //if (nCnt < 5) and (nCount < 6)then
    begin
     qrlb_Emp_Rel.Caption    := '';
     qrlb_Nm.Caption         := '';
     qrlb_Ssn.Caption        := '';
     qrlb_Inst_No.Caption    := '';
     qrlb_Careins_No.Caption := '';

     inc(nCount);
     MoreData := True;
    end
    else
    begin
     MoreData := False;
    end;
  end;
end;

procedure TGBG1101R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGBG1101R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  nCount := 1;
  nCnt := GBG1100S.CDSet2.RecordCount;
  GBG1100S.CDSet2.First;
end;

procedure TGBG1101R.SummaryBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var s_Cur : String;
begin
  GBDMS.CDSet_Sysdate.Active := True;
  s_Cur := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  GBDMS.CDSet_Sysdate.Active := False;

  qrlb_Sysdate.Caption := InsertBar(s_Cur);
end;

end.
