unit GB3503B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGB3503R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel4: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRBand1: TQRBand;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText8: TQRDBText;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    nRow,nCol : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3503R: TGB3503R;

implementation

uses GB3500T;

{$R *.DFM}

procedure TGB3503R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
var
  nTot : Double;
begin
(*  if nRow <= 39 then
  begin
    repeat
      nTot := GB3500S.arr_Data[0,nRow,0]+GB3500S.arr_Data[0,nRow,1]+
              GB3500S.arr_Data[0,nRow,2]+GB3500S.arr_Data[0,nRow,3]+
              GB3500S.arr_Data[0,nRow,4]+GB3500S.arr_Data[0,nRow,5];

      if nTot <> 0 Then
      begin
        qrl_Title.Caption := GB3500S.arr_Name[nRow+1];
        qrl_1_1.Caption := FormatFloat('#,##0-',GB3500S.arr_Data[0,nRow,0]);
        qrl_2_1.Caption := FormatFloat('#,##0-',GB3500S.arr_Data[0,nRow,1]);
        qrl_3_1.Caption := FormatFloat('#,##0-',GB3500S.arr_Data[0,nRow,2]);
        qrl_4_1.Caption := FormatFloat('#,##0-',GB3500S.arr_Data[0,nRow,3]);
        qrl_5_1.Caption := FormatFloat('#,##0-',GB3500S.arr_Data[0,nRow,4]);
        qrl_6_1.Caption := FormatFloat('#,##0-',GB3500S.arr_Data[0,nRow,5]);

        qrl_1_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,0]);
        qrl_2_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,1]);
        qrl_3_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,2]);
        qrl_4_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,3]);
        qrl_5_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,4]);
        qrl_6_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,5]);

        qrl_tot.Caption := FormatFloat('#,##0-',nTot);
        qrl_cnt_tot.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,0]+GB3500S.arr_Data[1,nRow,1]+
                                                  GB3500S.arr_Data[1,nRow,2]+GB3500S.arr_Data[1,nRow,3]+
                                                  GB3500S.arr_Data[1,nRow,4]+GB3500S.arr_Data[1,nRow,5]);
      end;

      inc(nRow);
    until (nTot <> 0) or (nRow = 41);

    if nRow <= 40 Then
       MoreData := True
    else
       MoreData := False;
  end
  else
  begin
    MoreData := False;
  end;
*)  
end;

procedure TGB3503R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  nRow := 0;
  nCol := 0;
end;

procedure TGB3503R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
