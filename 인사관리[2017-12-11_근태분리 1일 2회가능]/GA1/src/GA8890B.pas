unit GA8890B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient, GA5400T, ADODB;

type
  TGA8890R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel2: TQRLabel;
    PageFooterBand1: TQRBand;
    QRShape19: TQRShape;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRlbl_dept: TQRLabel;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRLabel11: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRLabel55: TQRLabel;
    QRShape58: TQRShape;
    QRShape4: TQRShape;
    QRShape17: TQRShape;
    QRLabel12: TQRLabel;
    QRShape18: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape11: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape27: TQRShape;
    QRShape41: TQRShape;
    QRShape43: TQRShape;
    QRLabel19: TQRLabel;
    QRShape14: TQRShape;
    QRShape16: TQRShape;
    QRShape34: TQRShape;
    QRShape45: TQRShape;
    QRDBText6: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel35: TQRLabel;
    QRShp_6: TQRShape;
    QRLbl_6: TQRLabel;
    QRShp_5: TQRShape;
    QRShp_4: TQRShape;
    QRShp_3: TQRShape;
    QRShp_2: TQRShape;
    QRShp_1: TQRShape;
    QRShp_7: TQRShape;
    QRlbl_1: TQRLabel;
    QRlbl_2: TQRLabel;
    QRlbl_3: TQRLabel;
    QRlbl_4: TQRLabel;
    QRlbl_5: TQRLabel;
    QRMemo1: TQRMemo;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape6: TQRShape;
    QRDBText9: TQRDBText;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape15: TQRShape;
    QRDBText14: TQRDBText;
    CDSet1: TADOQuery;
    DataSource1: TDataSource;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1DTE: TStringField;
    CDSet1REAPP_CLS: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1OT: TBCDField;
    CDSet1HOLI: TBCDField;
    CDSet1NGT: TBCDField;
    CDSet1NNGT: TBCDField;
    CDSet1TVAC: TBCDField;
    CDSet1OT_NM: TStringField;
    CDSet1OT_AMT: TStringField;
    CDSet1OT_WORKAT: TStringField;
    CDSet1OT_STM: TStringField;
    CDSet1HOLI_STM: TStringField;
    CDSet1NGT_STM: TStringField;
    CDSet1OT_ETM: TStringField;
    CDSet1HOLI_ETM: TStringField;
    CDSet1NGT_ETM: TStringField;
    CDSet1REM: TStringField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1IN_FLAG: TStringField;
    CDSet1N_EVENING: TBCDField;
    CDSet1N_NIGTH: TBCDField;
    CDSet1N_BB: TBCDField;
    CDSet1N_CC: TBCDField;
    CDSet1N_CARRYOVER: TBCDField;
    QRLabel6: TQRLabel;
    QRShape9: TQRShape;
    QRDBText10: TQRDBText;
    CDSet1BB_STRING: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1StartPage(Sender: TCustomQuickRep);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel7Print(sender: TObject; var Value: String);
  private
    Cnt, Page : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8890R: TGA8890R;

implementation

uses GADMCOT, mUtils;

{$R *.DFM}

procedure TGA8890R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8890R := nil;
   Action := caFree;
end;

procedure TGA8890R.CDSet1CalcFields(DataSet: TDataSet);
begin
(*
  if (Length(CDSet1.FieldByName('HOLI_STM').AsString) > 0) and
     (Length(CDSet1.FieldByName('HOLI_ETM').AsString) > 0) then
  begin
    CDSet1.FieldByName('HOLI_CNT').AsString := '1';
  end;

  if (Length(CDSet1.FieldByName('NGT_STM').AsString) > 0) and
     (Length(CDSet1.FieldByName('NGT_ETM').AsString) > 0) then
  begin
    CDSet1.FieldByName('NGT_CNT').AsString := '1';
  end;
*)
end;

procedure TGA8890R.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
   i : Integer;
begin
  if QuickRep1.PageNumber = 1 then begin
    for i := 0 to (ComponentCount - 1) do
    begin
      if (Components[i] is TQRLabel)and (TQRLabel(Components[i]).Tag = 2) then
         TQRLabel(Components[i]).Enabled := True;
      if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 2) then
         TQRShape(Components[i]).Enabled := True;
    end;

    QRLabel20.Top := 92;
    QRlbl_dept.Top := 92;
    QRShape45.Top := 112;
    QRBand1.Height := 114;
  end
  else if QuickRep1.PageNumber > 1 then begin
    for i := 0 to (ComponentCount - 1) do
    begin
      if (Components[i] is TQRLabel)and (TQRLabel(Components[i]).Tag = 2) then
         TQRLabel(Components[i]).Enabled := False;
      if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 2) then
         TQRShape(Components[i]).Enabled := False;
    end;
    
    QRLabel20.Top := 42;
    QRlbl_dept.Top := 42;
    QRShape45.top := 62;
    QRBand1.Height := 64;
    QRLabel1.Left := 363;
  end;
end;

procedure TGA8890R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
begin
{
  if not CDSet1.Eof then
  begin
    Cnt := Cnt + 1;
    CDSet1.Next;
    MoreData := True;
  end
  else
  begin
    if Page = 1 then
    begin
      if Cnt < 10 then
      begin
        MoreData := True;
        QRDBText1.Enabled := False;
        QRDBText2.Enabled := False;
        QRDBText3.Enabled := False;
        QRDBText4.Enabled := False;
        QRDBText5.Enabled := False;
        QRDBText6.Enabled := False;
        QRDBText7.Enabled := False;
        QRDBText8.Enabled := False;
        QRDBText10.Enabled := False;
        QRDBText11.Enabled := False;
        QRDBText12.Enabled := False;
        QRDBText13.Enabled := False;
        QRLabel2.Enabled := False;
        QRLabel6.Enabled := False;
        QRLabel7.Enabled := False;
        Cnt := Cnt+1;
      end
      else
        MoreData := False;
    end
    else
    begin
      if Cnt < 10 then
      begin
        MoreData := True;
        QRDBText1.Enabled := False;
        QRDBText2.Enabled := False;
        QRDBText3.Enabled := False;
        QRDBText4.Enabled := False;
        QRDBText5.Enabled := False;
        QRDBText6.Enabled := False;
        QRDBText7.Enabled := False;
        QRDBText8.Enabled := False;
        QRDBText10.Enabled := False;
        QRDBText11.Enabled := False;
        QRDBText12.Enabled := False;
        QRDBText13.Enabled := False;
        QRLabel2.Enabled := False;
        QRLabel6.Enabled := False;
        QRLabel7.Enabled := False;
        Cnt := Cnt+1;
      end
      else
        MoreData := False;
    end;
  end;
}
end;

procedure TGA8890R.QuickRep1StartPage(Sender: TCustomQuickRep);
begin
  if not CDSet1.Eof then
    Cnt := 0;
  Page := Page+1;
end;

procedure TGA8890R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
  i : Integer;
begin
//   PageFooterBand1.Height := 132;
   Cnt := 0;
   Page := 0;

{   for i := 0 to GA5400S.Memo1.Lines.Count-1 do
     QRMemo1.Lines.Add(GA5400S.Memo1.Lines[i]);
   QRLabel4.Caption := GA5400S.Edit1.Text;
   QRLabel5.Caption := GA5400S.Edit2.Text;
}   
end;

procedure TGA8890R.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//  PageFooterBand1.Height := 0;
  //PageFooterBand1.Size.Height := 0;
//  PageFooterBand1.Enabled := False;
end;

procedure TGA8890R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
(*
   Case CDSet1.FieldByName('N_BB').AsInteger of
      1 : QRLabel7.Caption :=  '시 간 외 근 무';
      2 : QRLabel7.Caption :=  '휴 일 근 무';
      3 : QRLabel7.Caption :=  '야 간 근 무';
      4 : QRLabel7.Caption :=  '통 상 야 근';
      5 : QRLabel7.Caption :=  '명 절 근 무';
      6 : QRLabel7.Caption :=  '야 간 가 산 일(간호부)';
   end;
*)
end;

procedure TGA8890R.QRLabel7Print(sender: TObject; var Value: String);
begin
(*
   Case CDSet1.FieldByName('N_BB').AsInteger of
      1 : Value :=  '시 간 외 근 무';
      2 : Value :=  '휴 일 근 무';
      3 : Value :=  '야 간 근 무';
      4 : Value :=  '통 상 야 근';
      5 : Value :=  '명 절 근 무';
      6 : Value :=  '야 간 가 산 일(간호부)';
      else
          Value :=  '';
   end;
*)
end;

end.
{
var
   i : Integer;
begin
  if Page = 2 then
  begin
    //PageFooterBand1.BandType := rbPageFooter;//rbOverlay;
    PageFooterBand1.Height := 0;
    PageFooterBand1.Size.Height := 0;
    PageFooterBand1.Enabled := False;
  end;


  if QuickRep1.PageNumber = 1 then begin
    for i := 0 to (ComponentCount - 1) do
    begin
      if (Components[i] is TQRLabel)and (TQRLabel(Components[i]).Tag = 3) then
         TQRLabel(Components[i]).Enabled := True;
      if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 3) then
         TQRShape(Components[i]).Enabled := True;
    end;
  end
  else if QuickRep1.PageNumber > 1 then begin
      for i := 0 to (ComponentCount - 1) do
    begin
      if (Components[i] is TQRLabel)and (TQRLabel(Components[i]).Tag = 3) then
         TQRLabel(Components[i]).Enabled := False;
      if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 3) then
         TQRShape(Components[i]).Enabled := False;
    end;
  end;
end;
}

