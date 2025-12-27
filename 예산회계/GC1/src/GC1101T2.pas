unit GC1101T2;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   ComCtrls, ExtCtrls, Grids   , DBGrids  , Buttons ,
   Mask    , DBCtrls , Db      , DBClient , GC1000T ,
   Qrctrls , GIFImage, jpeg    , QuickRpt ;

type
   TGC1101S2 = class(TForm)
      QuickRep1: TQuickRep;
      SBand1: TQRBand;
      ChildBand2: TQRChildBand;
      QRSubDetail1: TQRSubDetail;
      QRShape35: TQRShape;
      QRShape34: TQRShape;
      QRDBText3: TQRDBText;
      QRDBText2: TQRDBText;
      QRShape46: TQRShape;
      QRDBText1: TQRDBText;
      QRShape47: TQRShape;
      QRDBText4: TQRDBText;
      QRBand1: TQRBand;
      qrs_Total: TQRShape;
      qrl_Total: TQRLabel;
      qrs_Dtotal: TQRShape;
      qrs_Ctotal: TQRShape;
      qrl_Dtotal: TQRExpr;
      qrl_Ctotal: TQRExpr;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRLabel11: TQRLabel;
      PAGE: TQRLabel;
      SummaryBand1: TQRBand;
      QRLSheetNo: TQRLabel;
      DBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel29: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRLabel13: TQRLabel;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText7: TQRDBText;
      QRL_VendorNm: TQRLabel;
      QRShp: TQRShape;
      QRLabel3: TQRLabel;
      QRShape9: TQRShape;
      QRDBText9: TQRDBText;
      QRShape41: TQRShape;
      QRLabel24: TQRLabel;
      QRShape45: TQRShape;
      QRLabel25: TQRLabel;
      QRShape44: TQRShape;
      QRShape5: TQRShape;
      QRLabel22: TQRLabel;
      QRLgejng: TQRLabel;
      QRShape6: TQRShape;
      QRLabel9: TQRLabel;
      QRShape10: TQRShape;
      QRDBText12: TQRDBText;
      QRDBText14: TQRDBText;
      QRL_Title: TQRLabel;
      ChildBand1: TQRChildBand;
      QRS_SubTot: TQRShape;
      QRS_CTot: TQRShape;
      QRS_DTot: TQRShape;
      qrl_SubTot: TQRLabel;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRNo: TQRLabel;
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
    qrlbl_PreConfirm: TQRLabel;
    QRImage3: TQRImage;
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrl_DtotalPrint(sender: TObject; var Value: string);
      procedure qrl_CtotalPrint(sender: TObject; var Value: string);
      procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure SummaryBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRLSheetNoPrint(sender: TObject; var Value: string);
      procedure QRLcom_4Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRSubDetail1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure ChildBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRNoPrint(sender: TObject; var Value: string);
      procedure QRL_TitlePrint(sender: TObject; var Value: string);
      procedure QRDBText2Print(sender: TObject; var Value: string);
      procedure QRDBText12Print(sender: TObject; var Value: string);
      procedure qrl_AttachDocsPrint(sender: TObject; var Value: string);
   private
      { Private declarations }
      D_Mony, C_Mony: Currency;
      D_Mony1, C_Mony1: Currency;
      fPAGE: Integer;
      fSheetNo: string;
      fCheckNo: string;
      fNo: Integer;
      procedure ControlEnabled(bTF: Boolean);
   public
      { Public declarations }
   end;

var
   GC1101S2: TGC1101S2;

implementation

uses GC1101T, GCCommon,   GCCMNDMT;

{$R *.DFM}

procedure TGC1101S2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   D_Mony  := 0;
   C_Mony  := 0;
   D_Mony1 := 0;
   C_Mony1 := 0;
   ChildBand1.Height := 0;
end;

// 타이틀 출력
procedure TGC1101S2.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   wSlpCd: string;
   wCnt: Integer;
   i: Integer;
   wName: array[1..6] of string;
begin
   if (DBand1.Height < 365) then
      Exit;

   // 관리부장결재체크
   //wCheck := GC1101S.chk_Bujang.Checked;
   wSlpCd := GC1101S.CDSet1.FieldByName('SLP_CD').AsString;
   wCnt := 0;

   // 상호
   GC1101S.DBLCBoxVC.KeyValue := QRSubDetail1.DataSet.FieldByName('VENDOR').AsString;
   QRL_VendorNm.Caption       := GC1101S.DBLCBoxVC.Text + '(' +
                                 QRSubDetail1.DataSet.FieldByName('VENDOR').AsString + ')';
   // 타이틀 출력
   if GC1101S.CDSet1.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
   begin
      if (GC1101S.CDSet3.FieldByName('SLP_CD').AsString = '2') then
         QRL_Title.Caption := '전도금지출결의서'
      else
         QRL_Title.Caption := '전도금정산서';
      GC1101S.CDSet1.First;
   end
   else
      QRL_Title.Caption := GC1101S.CDSet3.FieldByName('c_TITLE').AsString;

   // 수입/지출/대체에 따른 결재라인 생성
   wCnt := 4;
   wName[1] := '원장';
   wName[2] := '과장';
   wName[3] := '팀장';
   wName[4] := '팀원';

   for i := 0 to ComponentCount - 1 do
   begin
      // PageHeader만 처리한다.
      if Components[i].GetParentComponent <> TQRBand(DBand1) then
         Continue;

      // 결재라인
      if (TQRPrintable(Components[i]).Tag > wCnt + 20) then
         TQRPrintable(Components[i]).Enabled := False
      else
      begin
         TQRPrintable(Components[i]).Enabled := True;
         if (TQRPrintable(Components[i]).Tag > 20) then
         begin
            if Components[i].ClassName = 'TQRLabel' then
               TQRLabel(Components[i]).Caption := wName[TQRLabel(Components[i]).Tag - 20];
           {자동지출전표 출력시 결재자가 관리부장인경우
            전결문자를 결재란에 출력한다.
            if SameText(wName[TQRLabel(Components[i]).Tag - 20], '관리부장') and
            (SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '1')
            or SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '2')
            or SameText(GC1101S.CDSet3.FieldByName('SLP_CD').AsString, '3')) and
               not qrlbl_PreConfirm.Enabled then
            begin
               qrlbl_PreConfirm.Enabled := True;
               qrlbl_PreConfirm.Left := TQRLabel(Components[i]).Left;
            end;}

            (*------------------------------------------------------------------
             수입(1),대체(3),자동수입(4),자동대체(6) 결의 => 과장(전결)
             지출(2),자동지출(5),예금(7)             결의 => 관리부장(전결)
            ------------------------------------------------------------------*)
            {if SameText(wName[TQRLabel(Components[i]).Tag - 20], '과장') and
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
            else if SameText(wName[TQRLabel(Components[i]).Tag - 20], '관리부장') and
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
             end;}
         end;
      end
   end;

   QuickRep1.ReportTitle := QRL_Title.Caption;

end;

procedure TGC1101S2.qrl_DtotalPrint(sender: TObject; var Value: string);
begin
   Value  := Format('%m', [D_Mony]);
   D_Mony := 0;
end;

// 대변합계금액
procedure TGC1101S2.qrl_CtotalPrint(sender: TObject; var Value: string);
begin
   Value  := Format('%m', [C_Mony]);
   C_Mony := 0;
end;

// 페이지 출력

procedure TGC1101S2.ChildBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   Inc(fPAGE);
   PAGE.Caption := '- ' + IntToStr(fPAGE) + ' -';
end;

// 타이틀을 처리한다.
procedure TGC1101S2.ControlEnabled(bTF: Boolean);
const
   nDiff: Integer = 168;
var
   i, nPos: Integer;
begin
   if bTF then
   begin
      nPos := nDiff;
   end
   else
   begin
      nPos := nDiff * -1;
   end;

   for i := 0 to (ComponentCount - 1) do
   begin
      if (TQRPrintable(Components[i]).Tag = 0) then
         Continue;

      if (TQRPrintable(Components[i]).Tag >= 20) then
      begin
         TQRPrintable(Components[i]).Enabled := bTF;
      end
      else
      begin
         if (nPos > 0) or (TQRPrintable(Components[i]).Top > 190) then
            TQRPrintable(Components[i]).Top := TQRPrintable(Components[i]).Top + nPos;
      end;
   end;
end;

// 타이틀을 출력후 처리
procedure TGC1101S2.DBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if (DBand1.Height > 300) then  fPAGE := 0;

   DBand1.Height := 195;
   ControlEnabled(False);
   fSheetNo := GC1101S.CDSet3.FieldByName('c_SheetNo').AsString;
   fCheckNo := GC1101S.CDSet1.FieldByName('CHECK_NO').AsString;
end;

// 데이타 가져오기
procedure TGC1101S2.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   MoreData := not (GC1101S.CDSet3.EOF);
   if not MoreData then
      HideWait;
end;

// SummaryData 가져오기
procedure TGC1101S2.SummaryBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   GC1101S.CDSet3.First;
end;

// 전표번호
procedure TGC1101S2.QRLSheetNoPrint(sender: TObject; var Value: string);
begin
   Value := fSheetNo;
end;

// 수표번호
procedure TGC1101S2.QRLcom_4Print(sender: TObject; var Value: string);
begin
   Value := fCheckNo;
end;

// 차변 소계금액 출력
procedure TGC1101S2.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value   := Format('%m', [D_Mony1]);
   D_Mony1 := 0;
end;

// 대변 소계금액 출력
procedure TGC1101S2.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value   := Format('%m', [C_Mony1]);
   C_Mony1 := 0;
end;

// 디테일 데이타를 출력한 후 <소계부분>을 처리.
procedure TGC1101S2.QRSubDetail1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
    // 첫장인 경우
   if fPAGE = 0 then
   begin
      if (GC1101S.CDSet1.FieldByName('CaRowNo').AsInteger) = 19 then
      begin
         if (GC1101S.CDSet1.FieldByName('CaRowNo').AsInteger) <>
            (GC1101S.CDSet1.RecordCount) then
            ChildBand1.Height := 26;
      end;
   end
      // 첫장이 아닌 경우
   else
   begin
      // 레코드 건수가 28건인 경우
      if (((GC1101S.CDSet1.FieldByName('CaRowNo').AsInteger) - 19) mod 28) = 0 then
      begin
         ChildBand1.Height := 26;
         if (GC1101S.CDSet1.FieldByName('CaRowNo').AsInteger) = (GC1101S.CDSet1.RecordCount) then
            ChildBand1.Height := 26;
      end
         // 마지막 데이타인 경우
      else
         if (GC1101S.CDSet1.FieldByName('CaRowNo').AsInteger) = (GC1101S.CDSet1.RecordCount) then
         ChildBand1.Height := 26
      else
         ChildBand1.Height := 0;
   end;

 {  // 첫장인 경우
   if fPAGE = 0 then
   begin
      if (GC1101S.CDSet1.FieldByName('ROWNO').AsInteger) = 19 then
      begin
         if (GC1101S.CDSet1.FieldByName('ROWNO').AsInteger) <>
            (GC1101S.CDSet1.RecordCount) then
            ChildBand1.Height := 26;
      end;
   end
      // 첫장이 아닌 경우
   else
   begin
      // 레코드 건수가 28건인 경우
      if (((GC1101S.CDSet1.FieldByName('ROWNO').AsInteger) - 19) mod 28) = 0 then
      begin
         ChildBand1.Height := 26;
         if (GC1101S.CDSet1.FieldByName('ROWNO').AsInteger) = (GC1101S.CDSet1.RecordCount) then
            ChildBand1.Height := 26;
      end
         // 마지막 데이타인 경우
      else
         if (GC1101S.CDSet1.FieldByName('ROWNO').AsInteger) = (GC1101S.CDSet1.RecordCount) then
         ChildBand1.Height := 26
      else
         ChildBand1.Height := 0;
   end;
 }
end;

// 소계출력후 처리
procedure TGC1101S2.ChildBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
    if ChildBand1.Height = 26 then
   begin
      // 자료를 아직 다 출력하지 않은 경우나, 그룹이 틀려진 경우에는 페이지를 넘긴다.
      if (GC1101S.CDSet1.FieldByName('CaRowNo').AsInteger) <>
         (GC1101S.CDSet1.RecordCount) then
         QuickRep1.NewPage;
   end;

 {  if ChildBand1.Height = 26 then
   begin
      // 자료를 아직 다 출력하지 않은 경우나, 그룹이 틀려진 경우에는 페이지를 넘긴다.
      if (GC1101S.CDSet1.FieldByName('ROWNO').AsInteger) <>
         (GC1101S.CDSet1.RecordCount) then
         QuickRep1.NewPage;
   end;
 }
end;

// 합계출려후에는 페이지를 넘긴다.

procedure TGC1101S2.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   C_Mony  := 0;
   D_Mony  := 0;
   C_Mony1 := 0;
   D_Mony1 := 0;
   ChildBand1.Height := 0;
   DBand1.Height     := 365;

   // SummaryData를 Next하고 타이틀을 뿌리고 페이지를 넘긴다.
   GC1101S.CDSet3.Next;
   // 타이틀 모두 나오기
   ControlEnabled(True);

   if not (GC1101S.CDSet3.EOF) then
      QuickRep1.NewPage;
end;

procedure TGC1101S2.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   D_Mony  := D_Mony + GC1101S.CDSet1.FieldByName('d_mony').AsFloat;
   D_Mony1 := D_Mony1 + GC1101S.CDSet1.FieldByName('d_mony').AsFloat;

   C_Mony  := C_Mony + GC1101S.CDSet1.FieldByName('c_mony').AsFloat;
   C_Mony1 := C_Mony1 + GC1101S.CDSet1.FieldByName('c_mony').AsFloat;
end;

procedure TGC1101S2.QRNoPrint(sender: TObject; var Value: string);
begin
   Inc(fNo);
   Value := IntToStr(fNo);
end;

procedure TGC1101S2.QRL_TitlePrint(sender: TObject; var Value: string);
begin
   fNO := 0;
end;

procedure TGC1101S2.QRDBText2Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
   Value := Copy(Value, 1, 33);
end;

procedure TGC1101S2.QRDBText12Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
   Value := Copy(Value, 1, 17);
end;

procedure TGC1101S2.qrl_AttachDocsPrint(sender: TObject;
   var Value: string);
var
   ls_SlipNo: string;
begin
   ls_SlipNo := GC1101S.CDSet3.FieldByName('c_SheetNo').AsString;

   Value := GCCmnDMS.getAttachDocInfo('1', ls_SlipNo);
end;

end.
