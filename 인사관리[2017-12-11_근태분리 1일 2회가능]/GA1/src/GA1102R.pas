unit GA1102R;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, QuickRpt, QRCtrls, Grids, DB, ADODB;

type
   TGA1102B = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      DetailBand1: TQRBand;
      QRShape3: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      GA1102B_CDSet1: TADOQuery;
      QRDBText10: TQRDBText;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel1: TQRLabel;
      GA1102B_CDSet1ID: TStringField;
      GA1102B_CDSet1SEQ: TIntegerField;
      GA1102B_CDSet1DTE: TStringField;
      GA1102B_CDSet1CLS_CD: TStringField;
      GA1102B_CDSet1JOBTYPE_CD: TStringField;
      GA1102B_CDSet1POSRK_CD: TStringField;
      GA1102B_CDSet1DUTY_CD: TStringField;
      GA1102B_CDSet1PYSTEP: TStringField;
      GA1102B_CDSet1BLN_CD: TStringField;
      GA1102B_CDSet1WKAT_CD: TStringField;
      GA1102B_CDSet1CTNT: TStringField;
      GA1102B_CDSet1EDTE: TStringField;
      GA1102B_CDSet1JOB_CD: TStringField;
      GA1102B_CDSet1EDIT_DTE: TStringField;
      GA1102B_CDSet1EDIT_ID: TStringField;
      qrs_bar1: TQRShape;
      QRLabel3: TQRLabel;
      QRShape8: TQRShape;
      QRLabel5: TQRLabel;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      qrs_bar2: TQRShape;
      qrs_bar3: TQRShape;
      qrs_bar4: TQRShape;
      qrs_bar5: TQRShape;
      qrs_bar6: TQRShape;
      qrs_bar7: TQRShape;
      qrs_bar8: TQRShape;
      GA1102B_CDSet1Lu_CLS_CD: TStringField;
      GA1102B_CDSet1Lu_JOBTYPE_CD: TStringField;
      GA1102B_CDSet1Lu_POSRK_CD: TStringField;
      GA1102B_CDSet1Lu_DUTY_CD: TStringField;
      GA1102B_CDSet1Lu_BLN_CD: TStringField;
      GA1102B_CDSet1Lu_WKAT_CD: TStringField;
      GA1102B_CDSet1Lu_JOB_CD: TStringField;
      QRLabel8: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
   private
    { Private declarations }
      nCount, nCnt: Integer;
   public
    { Public declarations }
   end;


var
   GA1102B: TGA1102B;

implementation

{$R *.dfm}

uses GA1100T, GADMCOT, mutils;

procedure TGA1102B.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   nCount := 1;
   nCnt := GA1102B_CDSet1.RecordCount;
   GA1102B_CDSet1.First;
end;

procedure TGA1102B.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   if (nCnt >= nCount) then
   begin
      QRLabel14.Caption := InsertBar(GA1102B_CDSet1.FieldByName('DTE').AsString);
      QRLabel15.Caption := InsertBar(GA1102B_CDSet1.FieldByName('EDTE').AsString);
      QRLabel16.Caption := GA1102B_CDSet1.FieldByName('Lu_JOBTYPE_CD').AsString;
      QRLabel17.Caption := GA1102B_CDSet1.FieldByName('CTNT').AsString;
      QRLabel18.Caption := GA1102B_CDSet1.FieldByName('Lu_JOB_CD').AsString;
      QRLabel19.Caption := GA1102B_CDSet1.FieldByName('Lu_POSRK_CD').AsString;
      QRLabel20.Caption := GA1102B_CDSet1.FieldByName('PYSTEP').AsString;

      if ((GA1102B_CDSet1.FieldByName('JOBTYPE_CD').AsString = '21') or
         (GA1102B_CDSet1.FieldByName('JOBTYPE_CD').AsString = '22') or
         (GA1102B_CDSet1.FieldByName('JOBTYPE_CD').AsString = '23')) then
         QRLabel13.Caption := ''
      else
      begin
         if Trim(GA1102B_CDSet1.FieldByName('JOBTYPE_CD').AsString) <> '' then
            QRLabel13.Caption := '¿øÀå'
         else
            QRLabel13.Caption := '';
      end;
      inc(nCount);
      GA1102B_CDSet1.Next;

      MoreData := True;
   end
   else
   begin
      if (nCount < 25) then
      begin
         QRLabel14.Caption := '';
         QRLabel15.Caption := '';
         QRLabel16.Caption := '';
         QRLabel17.Caption := '';
         QRLabel18.Caption := '';
         QRLabel19.Caption := '';
         QRLabel20.Caption := '';
         QRLabel13.Caption := '';
         inc(nCount);
         MoreData := True;
      end
      else
      begin
         MoreData := False;
      end;
   end;

end;

end.

