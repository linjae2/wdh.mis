unit GE1107B1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls, Dialogs,
  QuickRpt, ExtCtrls, dbclient;

type
  TGE1107R1 = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRShape25: TQRShape;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRSysData6: TQRSysData;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRL2: TQRLabel;
    QRL1: TQRLabel;
    QRSysData7: TQRSysData;
    QRDBText1: TQRDBText;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRShape4: TQRShape;
    QRShape16: TQRShape;
    QRShape8: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape3: TQRShape;
    QRShape6: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape12: TQRShape;
    QRShape15: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText3: TQRDBText;
    SummaryBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape21: TQRShape;
    QRShape26: TQRShape;
    qrM_Box4: TQRShape;
    QRShape27: TQRShape;
    qrM_Box3: TQRShape;
    QRShape28: TQRShape;
    qrM_Box1: TQRShape;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    qrM_Title_Box: TQRShape;
    qrM_Title_2: TQRLabel;
    qrM_Title_3: TQRLabel;
    qrM_Title_4: TQRLabel;
    QRShape29: TQRShape;
    qrM_Box2: TQRShape;
    QRLabel62: TQRLabel;
    qrM_Title_1: TQRLabel;
    qrM_Box5: TQRShape;
    procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure QRBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRSysData7Print(sender: TObject; var Value: String);
    procedure QRL1Print(sender: TObject; var Value: String);
    procedure QRL2Print(sender: TObject; var Value: String);
    procedure SummaryBand2AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRDBT2Print(sender: TObject; var Value: String);
    procedure QRLabel1Print(sender: TObject; var Value: String);
    procedure QRLabel2Print(sender: TObject; var Value: String);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
    sTotPage : String;
    procedure EnableQuick(bTF : Boolean);
  public
    { Public declarations }
  end;

var
  GE1107R1: TGE1107R1;

implementation

uses
//   DBT3, GE4102T0, GeFunc, GE4107T0, DBT1;
   DBT3, GeFunc, GE4107T0, DBT1;

{$R *.DFM}

procedure TGE1107R1.FormCreate(Sender: TObject);
var
   newDataSet : TClientDataSet;
   i : Integer;
begin
// 2021.03.10, 1페이지로 충분히 출력될수 있는데, 2페이지로 나오는 현상 때문에...수정 (정은)
   QRGroup1.Height := 0;
   QRBand2.Height := 0;
   QuickRep1.Prepare;
   sTotPage := IntToStr(QuickRep1.Printer.PageCount);
// 2021.03.10, 1페이지로 충분히 출력될수 있는데, 2페이지로 나오는 현상 때문에...수정 (정은)

{
   newDataSet := TClientDataSet.Create(Self);

   QRGroup1.Height := 0;
   QRBand2.Height := 0;
   QuickRep1.Prepare;
   sTotPage := IntToStr(QuickRep1.Printer.PageCount);
   if GE4102S0 <> nil then
   begin
     newDataSet := GE4102S0.CDSet_ReqSelect;
     QuickRep1.DataSet := newDataSet;
      for i := 0 to (GE4102S0.ComponentCount - 1) do
         if (GE4102S0.Components[i] is TQRDBText) then
            TQRDBText(GE4102S0.Components[i]).DataSet := newDataSet;

     QRGroup1.Expression := 'GE4102S0.CDSet_ReqSelect.SUB_DOC_NO';
   end
   else if GE4107S0 <> nil then
   begin
     newDataSet := GE4107S0.CDSet_ExtraOut;
      for i := 0 to (GE4107S0.ComponentCount - 1) do
         if (GE4107S0.Components[i] is TQRDBText) then
            TQRDBText(GE4107S0.Components[i]).DataSet := newDataSet;
     QuickRep1.DataSet := newDataSet;
     QRGroup1.Expression := 'GE4107S0.CDSet_ExtraOut.RECE_DEPT_CD';
   end;
  newDataSet := nil;
  newDataSet.Free;
 }
   {청구번호}

//   if (GE4102S0 <> nil) then
 //  begin
  //   QRLabel1.Enabled := True; {청구번호}
 //    QRLabel2.Enabled := True; {청구일자}
//  end
//   else begin
//     QRLabel1.Enabled := False; {청구번호}
//     QRLabel2.Enabled := False; {청구일자}
 //  end;


end;

procedure TGE1107R1.EnableQuick(bTF : Boolean);
var
   i : Integer;
begin
   for i := 0 to (ComponentCount - 1) do begin
      if (Components[i] is TQRLabel) then begin
         if (TQRLabel(Components[i]).Tag = 1) then TQRLabel(Components[i]).Enabled := bTF;
         if (TQRLabel(Components[i]).Tag = 2) then TQRLabel(Components[i]).Enabled := not(bTF);
      end else if (Components[i] is TQRDBText) then begin
         if (TQRDBText(Components[i]).Tag = 1) then TQRDBText(Components[i]).Enabled := bTF;
         if (TQRDBText(Components[i]).Tag = 2) then TQRDBText(Components[i]).Enabled := not(bTF);
      end else if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 1) then
         TQRShape(Components[i]).Enabled := bTF;
   end;
end;

procedure TGE1107R1.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//   PageHeaderBand1.Height := 70;
//   EnableQuick(False);
end;

procedure TGE1107R1.QRBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   PageHeaderBand1.Height := 150;
//   2021.03.10 좌측 상단 결재라인 랜덤으로 출력되는 현상 출력되지 않도록 처리 (정은)   
//   EnableQuick(True);
   QRExpr1.Reset;
end;

procedure TGE1107R1.QRSysData7Print(sender: TObject; var Value: String);
begin
//   Value := sTotPage + '/' + Value;
end;

procedure TGE1107R1.QRL1Print(sender: TObject; var Value: String);
begin
{
  if (GE4102S0 <> nil) then
    Value := GE4102S0.stx_ReceDeptNm2.Caption
  else  if (GE4107S0 <> nil) then
    Value := GE4107S0.stx_ReceDeptNm.Caption
 }
end;

procedure TGE1107R1.QRL2Print(sender: TObject; var Value: String);
begin
{  if (GE4102S0 <> nil) then
    Value := GE4102S0.stx_OutDept.Caption
  else if (GE4107S0 <> nil) then
    Value := GE4107S0.stx_OutDept.Caption;
    }
end;

procedure TGE1107R1.SummaryBand2AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
//   QRLabel6.Enabled := False;
//   QRDBT8.Enabled := False;
end;

procedure TGE1107R1.QRDBT2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then
     Value := '';

end;

procedure TGE1107R1.QRLabel1Print(sender: TObject; var Value: String);
begin
{  if (GE4102S0 <> nil) then
    Value := '청 구 번호 : '+ 'E'+ '-'
                            + GE4102S0.stx_ReqDept.Caption+ '-'
                            + GE4102S0.stx_ReqYr.Caption +'-'
                            + GE4102S0.stx_ReqSeq.Caption;
 }
end;

procedure TGE1107R1.QRLabel2Print(sender: TObject; var Value: String);
begin
//  Value := GE4102S0.sDmdDte;
end;

procedure TGE1107R1.QuickRep1BeforePrint(Sender: TCustomQuickRep; var PrintReport: Boolean);
var
   i: Integer;
begin
   PageHeaderBand1.Enabled := True;
   //ShowMessage(IntToStr(st_ApprovalA.Count));
   try
      for i := 0 to ComponentCount - 1 do
      begin
         // 사용부서 결재라인
         if Components[i].GetParentComponent <> PageHeaderBand1 then
            Continue;

         if (TQRPrintable(Components[i]).Tag > 10) and
            (TQRPrintable(Components[i]).Tag <= 15) then
         begin
            if (TQRPrintable(Components[i]).Tag > st_ApprovalA.Count + 10) then
               TQRPrintable(Components[i]).Enabled := False
            else
            begin
               TQRPrintable(Components[i]).Enabled := True;

               if (TQRPrintable(Components[i]).Tag > 10) and
                  (TQRPrintable(Components[i]).Tag <= 15) then
               begin
                  if TObject(Components[i]).ClassType = TQRLabel then
                  begin
                     TQRLabel(Components[i]).Caption :=
                        st_ApprovalA.Strings[st_ApprovalA.Count - (TQRPrintable(Components[i]).Tag - 1 - 10) - 1];
                  end;
               end;
            end;
         end;
      end;
{
      if GetDept(s_UserId) = '21DA' then // 공인숙선생 요청 2007-05-22 (단가계약구매요구시 총무과로 수신부서가 설정되어야 한다.)
      begin
          QRLabel23.Caption := '수    신: 총무과';
          QRLabel5.Caption  := '수    신: 총무과';
      end;
}
      if qrM_Box5.Enabled then
         qrM_Title_Box.Left := qrM_Box5.Left - qrM_Title_Box.Width + 1
      else if qrM_Box4.Enabled then
         qrM_Title_Box.Left := qrM_Box4.Left - qrM_Title_Box.Width + 1
      else if qrM_Box3.Enabled then
         qrM_Title_Box.Left := qrM_Box3.Left - qrM_Title_Box.Width + 1
      else if qrM_Box2.Enabled then
         qrM_Title_Box.Left := qrM_Box2.Left - qrM_Title_Box.Width + 1
      else if qrM_Box1.Enabled then
         qrM_Title_Box.Left := qrM_Box1.Left - qrM_Title_Box.Width + 1;

      qrM_Title_1.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
      qrM_Title_2.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
      qrM_Title_3.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
      qrM_Title_4.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));

      if st_ApprovalB.Count > 0 then
      begin
         for i := 0 to ComponentCount - 1 do
         begin
            // 사용부서 결재라인
            if Components[i].GetParentComponent <> PageHeaderBand1 then
               Continue;
            if (TQRPrintable(Components[i]).Tag = 20) then
            begin
               TQRPrintable(Components[i]).Enabled := True;
               if (TQRPrintable(Components[i]).Tag = 20) then
               begin
                  if TObject(Components[i]).ClassType = TQRLabel then
                  begin
                     TQRLabel(Components[i]).Caption := st_ApprovalB.Strings[0];
                  end;
               end;
            end;
         end;
      end;
   except
      Showmessage(IntToStr(i) + TQRLabel(Components[i]).Caption);
      //Showmessage(IntToStr(i) + TObject(Components[i]).ClassName);
   end;
end;

end.
