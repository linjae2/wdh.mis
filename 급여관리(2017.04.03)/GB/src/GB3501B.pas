unit GB3501B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, GB3500T;

type
  TGB3501R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel3: TQRLabel;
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
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRLabel31: TQRLabel;
    QRBand1: TQRBand;
    QRLabel28: TQRLabel;
    QRLabel32: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    QRDBText37: TQRDBText;
    QRDBText38: TQRDBText;
    QRDBText39: TQRDBText;
    QRDBText40: TQRDBText;
    QRDBText41: TQRDBText;
    QRDBText42: TQRDBText;
    QRDBText43: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRShape4: TQRShape;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    nRow,nCol : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3501R: TGB3501R;

implementation

{$R *.DFM}

procedure TGB3501R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
var
  nTot1, nTot2 : Double;
begin
(*
 if nRow <= 42 then
 begin
   repeat
     {일반 합계}
     nTot1 := 0;
     nTot2 := 0;     
     nTot1 := GB3500S.arr_Data[0,nRow,0] + GB3500S.arr_Data[0,nRow,1] +
              GB3500S.arr_Data[0,nRow,2] + GB3500S.arr_Data[0,nRow,3] +
              GB3500S.arr_Data[0,nRow,4] + GB3500S.arr_Data[0,nRow,5] +
              GB3500S.arr_Data[0,nRow,6] + GB3500S.arr_Data[0,nRow,7] +
              GB3500S.arr_Data[0,nRow,8] + GB3500S.arr_Data[0,nRow,10] +
              GB3500S.arr_Data[0,nRow,11] + GB3500S.arr_Data[0,nRow,12] +
              GB3500S.arr_Data[0,nRow,13] + GB3500S.arr_Data[0,nRow,14] +
              GB3500S.arr_Data[0,nRow,15] + GB3500S.arr_Data[0,nRow,16] +
              GB3500S.arr_Data[0,nRow,17] + GB3500S.arr_Data[0,nRow,18] +
              GB3500S.arr_Data[0,nRow,19] + GB3500S.arr_Data[0,nRow,21] +
              GB3500S.arr_Data[0,nRow,22] + GB3500S.arr_Data[0,nRow,23];
     {촉탁 합계}
     nTot2 := GB3500S.arr_Data[0,nRow,4] + GB3500S.arr_Data[0,nRow,5] +
              GB3500S.arr_Data[0,nRow,10] + GB3500S.arr_Data[0,nRow,11] +
              GB3500S.arr_Data[0,nRow,15] + GB3500S.arr_Data[0,nRow,16] +
              GB3500S.arr_Data[0,nRow,21] + GB3500S.arr_Data[0,nRow,22];

      //if (nTot1 <> 0) or (nTot2 <> 0) Then
      begin
        qrl_Title.Caption := GB3500S.arr_Name[nRow + 1];
        qrl_1_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,0]);
        qrl_2_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,1]);
        qrl_3_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,2]);
        qrl_4_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,3]);
        qrl_5_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,4]);
        qrl_6_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,5]);
        qrl_1_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,6]);
        qrl_2_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,7]);
        qrl_3_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,8]);
        { Blank }
        qrl_5_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,10]);
        qrl_6_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,11]);
        qrl_1_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,12]);
        qrl_2_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,13]);
        qrl_3_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,14]);
        qrl_4_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,15]);
        qrl_5_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,16]);
        qrl_6_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,17]);
        qrl_1_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,18]);
        qrl_2_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,19]);
        { Blank }
        qrl_4_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,21]);
        qrl_5_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,22]);
        qrl_6_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,23]);

        qrl_1_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,0]);
        qrl_2_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,1]);
        qrl_3_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,2]);
        qrl_4_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,3]);
        qrl_5_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,4]);
        qrl_6_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,5]);
        qrl_1_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,6]);
        qrl_2_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,7]);
        qrl_3_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,8]);
        { Blank }
        qrl_5_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,10]);
        qrl_6_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,11]);
        qrl_1_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,12]);
        qrl_2_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,13]);
        qrl_3_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,14]);
        qrl_4_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,15]);
        qrl_5_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,16]);
        qrl_6_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,17]);
        qrl_1_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,18]);
        qrl_2_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,19]);
        { Blank }
        qrl_4_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,21]);
        qrl_5_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,22]);
        qrl_6_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,23]);

        {일반 합계, 인원수 출력}
        qrl_tot.Caption := FormatFloat('#,##0 -',nTot1);
        qrl_cnt_tot.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,0] + GB3500S.arr_Data[1,nRow,1] +
                                                  GB3500S.arr_Data[1,nRow,2] + GB3500S.arr_Data[1,nRow,3] +
                                                  GB3500S.arr_Data[1,nRow,4] + GB3500S.arr_Data[1,nRow,5] +
                                                  GB3500S.arr_Data[1,nRow,6] + GB3500S.arr_Data[1,nRow,7] +
                                                  GB3500S.arr_Data[1,nRow,8] + GB3500S.arr_Data[1,nRow,10] +
                                                  GB3500S.arr_Data[1,nRow,11] + GB3500S.arr_Data[1,nRow,12] +
                                                  GB3500S.arr_Data[1,nRow,13] + GB3500S.arr_Data[1,nRow,14] +
                                                  GB3500S.arr_Data[1,nRow,15] + GB3500S.arr_Data[1,nRow,16] +
                                                  GB3500S.arr_Data[1,nRow,17] + GB3500S.arr_Data[1,nRow,18] +
                                                  GB3500S.arr_Data[1,nRow,19] + GB3500S.arr_Data[1,nRow,21] +
                                                  GB3500S.arr_Data[1,nRow,22] + GB3500S.arr_Data[1,nRow,23]);
        {촉탁 합계, 인원수 출력}
        qrl_ch_tot.Caption := FormatFloat('#,##0 -',nTot2);
        qrl_ch_cnt_tot.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,4] + GB3500S.arr_Data[1,nRow,5] +
                                                     GB3500S.arr_Data[1,nRow,10] + GB3500S.arr_Data[1,nRow,11] +
                                                     GB3500S.arr_Data[1,nRow,15] + GB3500S.arr_Data[1,nRow,16] +
                                                     GB3500S.arr_Data[1,nRow,21] + GB3500S.arr_Data[1,nRow,22]);
      end;

      inc(nRow);
    until (nTot1 <> 0) or (nTot2 <> 0) or (nRow = 44);

    if nRow <= 43 Then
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

procedure TGB3501R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  nRow := 0;
  nCol := 0;
end;

procedure TGB3501R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGB3501R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
  nTot1, nTot2 : Double;
begin
(*
 if nRow <= 42 then
 begin
     {일반 합계}
     nTot1 := 0;
     nTot2 := 0;
     nTot1 := GB3500S.arr_Data[0,nRow,0] + GB3500S.arr_Data[0,nRow,1] +
              GB3500S.arr_Data[0,nRow,2] + GB3500S.arr_Data[0,nRow,3] +
              GB3500S.arr_Data[0,nRow,4] + GB3500S.arr_Data[0,nRow,5] +
              GB3500S.arr_Data[0,nRow,6] + GB3500S.arr_Data[0,nRow,7] +
              GB3500S.arr_Data[0,nRow,8] + GB3500S.arr_Data[0,nRow,10] +
              GB3500S.arr_Data[0,nRow,11] + GB3500S.arr_Data[0,nRow,12] +
              GB3500S.arr_Data[0,nRow,13] + GB3500S.arr_Data[0,nRow,14] +
              GB3500S.arr_Data[0,nRow,15] + GB3500S.arr_Data[0,nRow,16] +
              GB3500S.arr_Data[0,nRow,17] + GB3500S.arr_Data[0,nRow,18] +
              GB3500S.arr_Data[0,nRow,19] + GB3500S.arr_Data[0,nRow,21] +
              GB3500S.arr_Data[0,nRow,22] + GB3500S.arr_Data[0,nRow,23];
     {촉탁 합계}
     nTot2 := GB3500S.arr_Data[0,nRow,4] + GB3500S.arr_Data[0,nRow,5] +
              GB3500S.arr_Data[0,nRow,10] + GB3500S.arr_Data[0,nRow,11] +
              GB3500S.arr_Data[0,nRow,15] + GB3500S.arr_Data[0,nRow,16] +
              GB3500S.arr_Data[0,nRow,21] + GB3500S.arr_Data[0,nRow,22];

      //if ((nTot1 <> 0) or (nTot2 <> 0)) Then
      begin
        qrl_Title.Caption := GB3500S.arr_Name[nRow + 1];
        qrl_1_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,0]);
        qrl_2_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,1]);
        qrl_3_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,2]);
        qrl_4_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,3]);
        qrl_5_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,4]);
        qrl_6_1.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,5]);
        qrl_1_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,6]);
        qrl_2_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,7]);
        qrl_3_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,8]);
        { Blank }
        qrl_5_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,10]);
        qrl_6_2.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,11]);
        qrl_1_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,12]);
        qrl_2_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,13]);
        qrl_3_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,14]);
        qrl_4_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,15]);
        qrl_5_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,16]);
        qrl_6_3.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,17]);
        qrl_1_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,18]);
        qrl_2_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,19]);
        { Blank }
        qrl_4_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,21]);
        qrl_5_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,22]);
        qrl_6_4.Caption := FormatFloat('#,##0 -',GB3500S.arr_Data[0,nRow,23]);

        qrl_1_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,0]);
        qrl_2_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,1]);
        qrl_3_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,2]);
        qrl_4_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,3]);
        qrl_5_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,4]);
        qrl_6_1_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,5]);
        qrl_1_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,6]);
        qrl_2_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,7]);
        qrl_3_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,8]);
        { Blank }
        qrl_5_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,10]);
        qrl_6_2_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,11]);
        qrl_1_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,12]);
        qrl_2_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,13]);
        qrl_3_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,14]);
        qrl_4_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,15]);
        qrl_5_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,16]);
        qrl_6_3_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,17]);
        qrl_1_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,18]);
        qrl_2_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,19]);
        { Blank }
        qrl_4_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,21]);
        qrl_5_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,22]);
        qrl_6_4_cnt.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,23]);

        {일반 합계, 인원수 출력}
        qrl_tot.Caption := FormatFloat('#,##0 -',nTot1);
        qrl_cnt_tot.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,0] + GB3500S.arr_Data[1,nRow,1] +
                                                  GB3500S.arr_Data[1,nRow,2] + GB3500S.arr_Data[1,nRow,3] +
                                                  GB3500S.arr_Data[1,nRow,4] + GB3500S.arr_Data[1,nRow,5] +
                                                  GB3500S.arr_Data[1,nRow,6] + GB3500S.arr_Data[1,nRow,7] +
                                                  GB3500S.arr_Data[1,nRow,8] + GB3500S.arr_Data[1,nRow,10] +
                                                  GB3500S.arr_Data[1,nRow,11] + GB3500S.arr_Data[1,nRow,12] +
                                                  GB3500S.arr_Data[1,nRow,13] + GB3500S.arr_Data[1,nRow,14] +
                                                  GB3500S.arr_Data[1,nRow,15] + GB3500S.arr_Data[1,nRow,16] +
                                                  GB3500S.arr_Data[1,nRow,17] + GB3500S.arr_Data[1,nRow,18] +
                                                  GB3500S.arr_Data[1,nRow,19] + GB3500S.arr_Data[1,nRow,21] +
                                                  GB3500S.arr_Data[1,nRow,22] + GB3500S.arr_Data[1,nRow,23]);
        {촉탁 합계, 인원수 출력}
        qrl_ch_tot.Caption := FormatFloat('#,##0 -',nTot2);
        qrl_ch_cnt_tot.Caption := FormatFloat('###0',GB3500S.arr_Data[1,nRow,4] + GB3500S.arr_Data[1,nRow,5] +
                                                     GB3500S.arr_Data[1,nRow,10] + GB3500S.arr_Data[1,nRow,11] +
                                                     GB3500S.arr_Data[1,nRow,15] + GB3500S.arr_Data[1,nRow,16] +
                                                     GB3500S.arr_Data[1,nRow,21] + GB3500S.arr_Data[1,nRow,22]);
      end;
      INC(nRow);
  end;
*)  
end;

end.
