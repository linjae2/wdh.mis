unit GB1340B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, ExtCtrls, StdCtrls ;

type
  TGB1340R = class(TForm)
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
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape10: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape11: TQRShape;
    qrlb_giho: TQRLabel;
    DetailBand1: TQRBand;
    QRShape21: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape32: TQRShape;
    QRLabel9: TQRLabel;
    QRShape9: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Careinsno: TQRDBText;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRLabel12: TQRLabel;
    QRShape36: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape29: TQRShape;
    qrdbtx_Fnm: TQRDBText;
    qrdbtx_LuRelNm: TQRDBText;
    qrdbtx_Fssn: TQRDBText;
    SummaryBand1: TQRBand;
    QRLabel16: TQRLabel;
    qrlb_Sysdate: TQRLabel;
    QRShape33: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape30: TQRShape;
    QRDBText4: TQRDBText;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRLabel15: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    nCount,nCnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1340R: TGB1340R;

implementation

uses mUtils, GB1340T, GBDMT;

{$R *.DFM}

procedure TGB1340R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
(*
  qrlb_CostUntNm.Caption   := GB1340S.CDSet1LuCstUntNm.Value;
  qrlb_JobNm.Caption       := GB1340S.CDSet1Lu_JobNm.Value;
  qrlb_Id.Caption          := GB1340S.CDSet1ID.Value;
  qrlb_WkNm.Caption        := GB1340S.CDSet1NM.Value;
  qrlb_WkSsn.Caption       := GB1340S.CDSet1SSN.DisplayText;
  qrlb_WkCareInsNo.Caption := GB1340S.CDSet1CAREINS_NO.Value;

  if (nCnt >= nCount) then
  begin
{    qrlb_Emp_Rel.Caption := GB9500S.CDSet2.FieldByName('EMP_REL').AsString;
    qrlb_Nm.Caption      := GB9500S.CDSet2.FieldByName('NM').AsString;
    qrlb_Ssn.Caption     := GB9500S.CDSet2SSN.DisplayText;
    qrlb_Inst_No.Caption := GB9500S.CDSet2.FieldByName('INST_NO').AsString;
    qrlb_Careins_No.Caption:= GB9500S.CDSet2.FieldByName('CAREINS_NO').AsString;
}
    qrlb_Emp_Rel.Caption := GB1340S.CDSet2EMP_REL.Value;
    qrlb_Nm.Caption      := GB1340S.CDSet2NM.Value;
    qrlb_Ssn.Caption     := GB1340S.CDSet2SSN.DisplayText;
    qrlb_Inst_No.Caption := GB1340S.CDSet2INST_NO.Value;
    qrlb_Careins_No.Caption:= GB1340S.CDSet2CAREINS_NO.Value;
    inc(nCount);
    GB1340S.CDSet2.Next;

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
*)


end;

procedure TGB1340R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGB1340R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  if GB1340S.CDSet2.RecordCount > 0 Then
  begin
    QuickRep1.DataSet := GB1340S.CDSet2;
    DetailBand1.Enabled := True;
  end
  else
  begin
    QuickRep1.DataSet := GB1340S.CDSet1;
    DetailBand1.Enabled := False;
//    SummaryBand1.Enabled := False;
  end;

(*  nCount := 1;
  nCnt := GB1340S.CDSet2.RecordCount;
  GB1340S.CDSet2.First;*)
end;

procedure TGB1340R.SummaryBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  qrlb_Sysdate.Caption := Copy(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'],1,4) + '-' +
                          Copy(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'],5,2) + '-' +
                          Copy(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'],7,2);   ;
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB1340R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  while Not QuickRep1.DataSet.Eof do
  begin
    if Length(GB1340S.CDSet2LOSE_DT.Value) = 8 then
      QuickRep1.DataSet.Next
    else
      {자격취득일이 없는 사람은 안나오게 1999.10.13 김성철 begin}
      if Length(Trim(GB1340S.CDSet2GAIN_DT.Value)) = 0 then
         QuickRep1.DataSet.Next
      else   
      {자격취득일이 없는 사람은 안나오게 1999.10.13 김성철 end}
      Break;
  end;

//  if QuickRep1.DataSet.Eof = True Then
  if QuickRep1.DataSet.Eof  Then
  begin
    DetailBand1.Enabled := False;
  end;
end;

end.
