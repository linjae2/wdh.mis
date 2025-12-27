unit GB6300B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls;

type
  TGB6300R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    DetailBand1: TQRBand;
    QRLabel36: TQRLabel;
    QRShape2: TQRShape;
    QRLabel37: TQRLabel;
    qrlb_Y: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    qrlb_JT: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel39: TQRLabel;
    QRShape4: TQRShape;
    qrl_Title: TQRLabel;
    qrl_1_1: TQRLabel;
    qrl_1_1_cnt: TQRLabel;
    qrl_2_1: TQRLabel;
    qrl_2_2: TQRLabel;
    qrl_2_1_cnt: TQRLabel;
    qrl_2_2_cnt: TQRLabel;
    qrl_3_1: TQRLabel;
    qrl_3_2: TQRLabel;
    qrl_3_1_cnt: TQRLabel;
    qrl_3_2_cnt: TQRLabel;
    qrl_4_1: TQRLabel;
    qrl_4_1_cnt: TQRLabel;
    qrl_5_1: TQRLabel;
    qrl_5_2: TQRLabel;
    qrl_5_1_cnt: TQRLabel;
    qrl_5_2_cnt: TQRLabel;
    qrl_6_1: TQRLabel;
    qrl_6_2: TQRLabel;
    qrl_6_1_cnt: TQRLabel;
    qrl_6_2_cnt: TQRLabel;
    qrl_7_1: TQRLabel;
    qrl_7_2: TQRLabel;
    qrl_7_1_cnt: TQRLabel;
    qrl_7_2_cnt: TQRLabel;
    qrl_4_2: TQRLabel;
    qrl_4_2_cnt: TQRLabel;
    ChildBand1: TQRChildBand;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    qrl_Title2: TQRLabel;
    qrl_1_1_tot: TQRLabel;
    qrl_1_1_cnt_tot: TQRLabel;
    qrl_2_1_tot: TQRLabel;
    qrl_2_2_tot: TQRLabel;
    qrl_2_1_cnt_tot: TQRLabel;
    qrl_2_2_cnt_tot: TQRLabel;
    qrl_3_1_tot: TQRLabel;
    qrl_3_2_tot: TQRLabel;
    qrl_3_1_cnt_tot: TQRLabel;
    qrl_3_2_cnt_tot: TQRLabel;
    qrl_4_1_tot: TQRLabel;
    qrl_4_1_cnt_tot: TQRLabel;
    qrl_5_1_tot: TQRLabel;
    qrl_5_2_tot: TQRLabel;
    qrl_5_1_cnt_tot: TQRLabel;
    qrl_5_2_cnt_tot: TQRLabel;
    qrl_6_1_tot: TQRLabel;
    qrl_6_2_tot: TQRLabel;
    qrl_6_1_cnt_tot: TQRLabel;
    qrl_6_2_cnt_tot: TQRLabel;
    qrl_7_1_tot: TQRLabel;
    qrl_7_2_tot: TQRLabel;
    qrl_7_1_cnt_tot: TQRLabel;
    qrl_7_2_cnt_tot: TQRLabel;
    qrl_4_2_tot: TQRLabel;
    qrl_4_2_cnt_tot: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure ChildBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    arr_Tot : Array[0..1,0..13] of Real;
    nChk, nGB, nRow, nCol : Byte;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6300R: TGB6300R;

implementation

uses GB6300T;

{$R *.DFM}

procedure TGB6300R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB6300R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  nChk := 0;
  nGB  := 1;
  nRow := 0;
  nCol := 0;

  ChildBand1.Height := 0;
end;

procedure TGB6300R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
var
  i : Byte;
begin
  if (nGB <= 2) and (nRow <= 42) then
  begin
    if nRow <= 10 Then
    begin
      for i := 0 to 1 do
      begin
        GB6300S.arr_Data[nGB,i,nRow,2]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,3]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,4]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,5]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,6]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,7]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,8]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,9]  := 0;
        GB6300S.arr_Data[nGB,i,nRow,10] := 0;
        GB6300S.arr_Data[nGB,i,nRow,11] := 0;
        GB6300S.arr_Data[nGB,i,nRow,12] := 0;
      end;
    end;

    qrl_Title.Caption := GB6300S.arr_Name[nRow+1];
    qrl_1_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,0]);
    qrl_2_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,1]);
    qrl_3_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,2]);
    qrl_4_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,3]);
    qrl_5_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,4]);
    qrl_6_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,5]);
    qrl_7_1.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,6]);
    qrl_2_2.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,7]);
    qrl_3_2.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,8]);
    qrl_4_2.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,9]);
    qrl_5_2.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,10]);
    qrl_6_2.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,11]);
    qrl_7_2.Caption := FormatFloat('#,##0 -',GB6300S.arr_Data[nGB,0,nRow,12]);

    qrl_1_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,0]);
    qrl_2_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,1]);
    qrl_3_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,2]);
    qrl_4_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,3]);
    qrl_5_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,4]);
    qrl_6_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,5]);
    qrl_7_1_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,6]);
    qrl_2_2_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,7]);
    qrl_3_2_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,8]);
    qrl_4_2_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,9]);
    qrl_5_2_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,10]);
    qrl_6_2_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,11]);
    qrl_7_2_cnt.Caption := FormatFloat('###0',GB6300S.arr_Data[nGB,1,nRow,12]);

    // 금액 및 인원수 누적
    for i := 0 to 12 do
    begin
      arr_Tot[0,i] := arr_Tot[0,i] + GB6300S.arr_Data[nGB,0,nRow,i];
      arr_Tot[1,i] := arr_Tot[1,i] + GB6300S.arr_Data[nGB,1,nRow,i];
    end;

    // 합계
    if nRow in [10, 27, 32] Then
    begin
      ChildBand1.Height := 33;

      case nRow of
        10 : qrl_Title2.Caption := '급  여  총  계';
        27 : qrl_Title2.Caption := '제 수 당 총 계';
        32 : qrl_Title2.Caption := '복 리 후 생 계';
      end;

      qrl_1_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,0]);
      qrl_2_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,1]);

      qrl_1_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,0]);
      qrl_2_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,1]);

      if nRow <> 10 Then
      begin
        qrl_3_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,2]);
        qrl_4_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,3]);
        qrl_5_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,4]);
        qrl_6_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,5]);
        qrl_7_1_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,6]);
        qrl_2_2_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,7]);
        qrl_3_2_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,8]);
        qrl_4_2_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,9]);
        qrl_5_2_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,10]);
        qrl_6_2_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,11]);
        qrl_7_2_tot.Caption := FormatFloat('#,##0 -',arr_Tot[0,12]);

        qrl_3_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,2]);
        qrl_4_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,3]);
        qrl_5_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,4]);
        qrl_6_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,5]);
        qrl_7_1_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,6]);
        qrl_2_2_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,7]);
        qrl_3_2_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,8]);
        qrl_4_2_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,9]);
        qrl_5_2_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,10]);
        qrl_6_2_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,11]);
        qrl_7_2_cnt_tot.Caption := FormatFloat('###0',arr_Tot[1,12]);
      end;

      for i := 0 to 12 do
      begin
        arr_Tot[0,i] := 0;
        arr_Tot[1,i] := 0;
      end;
    end;

    inc(nRow);

   MoreData := True;
  end
  else
    MoreData := False;
end;

procedure TGB6300R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if nGB = 1 Then
    qrlb_JT.Caption := '(재직자)'
  else
    qrlb_JT.Caption := '(퇴직자)';
end;

procedure TGB6300R.ChildBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  ChildBand1.Height := 0;

  if (nGB = 1) and (nRow = 43) Then
  begin
    inc(nGB);
    nRow := 0;
    nCol := 0;
    QuickRep1.NewPage;
  end;
end;

end.
