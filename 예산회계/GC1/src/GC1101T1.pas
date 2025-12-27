unit GC1101T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ExtCtrls,
   quickrpt,
   Qrctrls,
   Db,
   DBClient, GIFImage, jpeg;

type
   TGC1101S1 = class(TForm)
      QuickRep1: TQuickRep;
      DBand1: TQRBand;
      QRShape35: TQRShape;
      QRShape34: TQRShape;
      QRDBText3: TQRDBText;
      QRDBText2: TQRDBText;
      QRShape46: TQRShape;
      QRDBText1: TQRDBText;
      QRShape47: TQRShape;
      QRDBText4: TQRDBText;
      SBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      PHeader: TQRLabel;
      ChildBand2: TQRChildBand;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel11: TQRLabel;
      QRl_SheetNo: TQRLabel;
      QRShape10: TQRShape;
      QRDBText6: TQRDBText;
      QRDBText9: TQRDBText;
      QRBand1: TQRBand;
      qrs_total: TQRShape;
      qrl_total: TQRLabel;
      qrs_Dtotal: TQRShape;
      qrs_Ctotal: TQRShape;
      QRl_DrSum: TQRLabel;
      QRl_CrSum: TQRLabel;
      ChildBand1: TQRChildBand;
      QRS_SubTot: TQRShape;
      QRS_CTot: TQRShape;
      QRS_DTot: TQRShape;
      qrl_SubTot: TQRLabel;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      ChildBand3: TQRChildBand;
      QRLabel1: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRl_VendorNm: TQRLabel;
      QRLabel10: TQRLabel;
      QRl_Dept: TQRLabel;
      QRl_Mony: TQRLabel;
      QRl_Title: TQRLabel;
      QRl_Name: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRLabel13: TQRLabel;
      QRL_Dte: TQRLabel;
      QRShape41: TQRShape;
      QRLabel24: TQRLabel;
      QRShape45: TQRShape;
      QRLabel25: TQRLabel;
      QRShape44: TQRShape;
      QRShape5: TQRShape;
      QRLabel22: TQRLabel;
      QRLgejng: TQRLabel;
      QRLabel3: TQRLabel;
      qrl_Hospi: TQRLabel;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRLabel9: TQRLabel;
      QRSysData1: TQRSysData;
      PAGE: TQRLabel;
      qrl_AttachDocs: TQRLabel;
    QRB_4: TQRShape;
    QRB_3: TQRShape;
    QRB_2: TQRShape;
    QRB_1: TQRShape;
    QRS_4: TQRShape;
    QRS_3: TQRShape;
    QRS_2: TQRShape;
    QRS_1: TQRShape;
    Qrl_4: TQRLabel;
    Qrl_3: TQRLabel;
    Qrl_2: TQRLabel;
    Qrl_1: TQRLabel;
    QRB_5: TQRShape;
    QRS_5: TQRShape;
    Qrl_5: TQRLabel;
    QRB_6: TQRShape;
    QRS_6: TQRShape;
    Qrl_6: TQRLabel;
    qrlbl_PreConfirm: TQRLabel;
    QRImage3: TQRImage;
      procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure ChildBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRDBText2Print(sender: TObject; var Value: string);
      procedure QRDBText6Print(sender: TObject; var Value: string);
      procedure qrl_AttachDocsPrint(sender: TObject; var Value: string);
   private
      D_Mony, C_Mony: Currency;
   public
      { Public declarations }
      FSlipNo : String;
      fLIST, fAList: TStringList;
   end;

var
   GC1101S1: TGC1101S1;

implementation

uses
   GCCMNDMT,
   GCCommon,
   GC1101T;

{$R *.DFM}

// 소계를 0롤 한다.

procedure TGC1101S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   SCreen.Cursor := crDefault;
   ChildBand1.Height := 0;
   D_Mony := 0;
   C_Mony := 0;
end;

// 타이틀을 찍기 전의 처리

procedure TGC1101S1.ChildBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

// TITLE

procedure TGC1101S1.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   wSlpCd: string;
   wCnt: Integer;
   i: Integer;
   wName: array[1..6] of string;
begin
   // 관리부장결재체크
   //  wCheck := GC1101S.chk_Bujang.Checked;
   //  wSlpCd := GC1101S.CDSet1.FieldByName('SLP_CD').AsString;
   wSlpCd := Self.QuickRep1.DataSet.FieldByName('SLP_CD').AsString;

   wCnt := 0;

   wName[1] := '원장';
   wName[2] := '과장';

   // 수입/지출/대체에 따른 결재라인 생성
  {if (wSlpCd = '1') or (PHeader.Caption = '전도금정산서') then begin
      wCnt := 5;
      wName[3] := '과장';
      wName[4] := '계장';
      wName[5] := '작성자';
   end
   else if wSlpCd = '3' then begin
      wCnt := 5;
      wName[3] := '과장';
      wName[4] := '계장';
      wName[5] := '계';
   end
   else begin
      wCnt := 5;
      wName[3] := '과장';
      wName[4] := '계장';
      wName[5] := '작성자';
   end;}

   wCnt := 4;
   //wName[3] := '과장';
   wName[3] := '팀장';
   wName[4] := '팀원';

   for i := 0 to ComponentCount - 1 do begin
      // PageHeader만 처리한다.
      if Components[i].GetParentComponent <> TQRBand(PageHeaderBand1) then
         Continue;

      // 결재라인
      if (TQRPrintable(Components[i]).Tag > wCnt) then
         TQRPrintable(Components[i]).Enabled := False
      else begin
         if (TQRPrintable(Components[i]).Tag > 0) then begin
            TQRPrintable(Components[i]).Enabled := True;

            if Components[i].ClassName = 'TQRLabel' then
               TQRLabel(Components[i]).Caption := wName[TQRLabel(Components[i]).Tag];
            // 자동지출전표 출력시 결재자가 관리부장인경우
            // 전결문자를 결재란에 출력한다.
           //if SameText(wName[TQRLabel(Components[i]).Tag], '관리부장') and
           if SameText(wName[TQRLabel(Components[i]).Tag], '과장') and           
            (SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '1')
            or SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '2')
            or SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '3')) and
               not qrlbl_PreConfirm.Enabled then
            begin
               qrlbl_PreConfirm.Enabled := True;
               qrlbl_PreConfirm.Left := TQRLabel(Components[i]).Left;
            end;

            (*------------------------------------------------------------------
             수입(1),대체(3),자동수입(4),자동대체(6) 결의 => 과장(전결)
             지출(2),자동지출(5),예금(7)             결의 => 관리부장(전결)
            ------------------------------------------------------------------*)
            {
            if SameText(wName[TQRLabel(Components[i]).Tag], '과장') and
               (
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '1') or
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '3') or
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '4') or
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '6')
               )
               and not qrlbl_PreConfirm.Enabled then
            begin
               qrlbl_PreConfirm.Enabled := True;
               qrlbl_PreConfirm.Left := TQRLabel(Components[i]).Left;
               QRImage3.Enabled := True;
               qrlbl_PreConfirm2.Enabled := True;
            end
            else if SameText(wName[TQRLabel(Components[i]).Tag], '관리부장') and
               (
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '2') or
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '5') or
               SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '7')
               )
               and not qrlbl_PreConfirm.Enabled then
             begin
               qrlbl_PreConfirm.Enabled := True;
               qrlbl_PreConfirm.Left := TQRLabel(Components[i]).Left;
               QRImage3.Enabled := False;
               qrlbl_PreConfirm2.Enabled := False;
             end;
            }
         end;
      end
   end;

   // 첫번째 페이지에만 타이틀을 출력한다.
   if QuickRep1.PageNumber = 1 then
      PageHeaderBand1.Height := 184
   else
      PageHeaderBand1.Height := 0;
end;

// 대변소계금액

procedure TGC1101S1.QRExpr2Print(sender: TObject; var Value: string);
begin
   // Summary에 있는 소계를 합계로 출력할 경우에는 대변합계금액을 그대로 출력
   Value := Format('%m', [C_Mony]);
   C_Mony := 0;
end;

// 소계출력 처리

procedure TGC1101S1.DBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   // 첫장인 경우
   if QuickRep1.PageNumber = 1 then begin
      if QuickRep1.RecordNumber = 19 then begin
         if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
            ChildBand1.Height := 26;
      end;
   end
      // 첫장이 아닌 경우
   else begin
      // 레코드 건수가 28건인 경우
      if ((QuickRep1.RecordNumber - 19) mod 28) = 0 then begin
         ChildBand1.Height := 26;
         if QuickRep1.RecordNumber = QuickRep1.RecordCount then
            ChildBand1.Height := 26;
      end
         // 마지막 데이타인 경우
      else if QuickRep1.RecordNumber = QuickRep1.RecordCount then
         ChildBand1.Height := 26
      else
         ChildBand1.Height := 0;
   end;
end;

// 디테일 데이타를 출력한 후 <소계부분>을 처리.

procedure TGC1101S1.ChildBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if ChildBand1.Height = 26 then begin
      // 자료를 아직 다 출력하지 않은 경우에는 페이지를 넘긴다.
      if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
         QuickRep1.NewPage;
   end;
end;

procedure TGC1101S1.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   D_Mony := D_Mony + GC1101S.CDSet1.FieldByName('D_MONY').AsFloat;
   C_Mony := C_Mony + GC1101S.CDSet1.FieldByName('C_MONY').AsFloat;
end;

procedure TGC1101S1.QRExpr3Print(sender: TObject; var Value: string);
begin
   // Summary에 있는 소계를 합계로 출력할 경우에는 대변합계금액을 그대로 출력
   Value := Format('%m', [D_Mony]);
   D_Mony := 0;
end;

procedure TGC1101S1.QRDBText2Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
//   Value := Copy(Value, 1, 33);
//2015.06.15
   Value := Copy(Value, 1, 36);
end;

procedure TGC1101S1.QRDBText6Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
   Value := Copy(Value, 1, 17);
end;

procedure TGC1101S1.qrl_AttachDocsPrint(sender: TObject;
   var Value: string);
begin
   Value := GCCmnDMS.getAttachDocInfo('1', FSlipNo);
end;

end.

