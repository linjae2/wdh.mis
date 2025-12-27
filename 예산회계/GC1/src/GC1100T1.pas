unit GC1100T1;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, ExtCtrls,
   quickrpt, Qrctrls , Db      , DBClient , GIFImage,
   jpeg;

type
   TGC1100S1 = class(TForm)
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
      ChildBand2: TQRChildBand;
      QRShape10: TQRShape;
      QRDBText12: TQRDBText;
      QRBand1: TQRBand;
      qrs_total: TQRShape;
      qrl_total: TQRLabel;
      qrs_Dtotal: TQRShape;
      qrs_Ctotal: TQRShape;
      QRl_DrSum: TQRLabel;
      QRl_CrSum: TQRLabel;
      PageHeaderBand1: TQRBand;
      PHeader: TQRLabel;
      QRDBText9: TQRDBText;
      ChildBand1: TQRChildBand;
      QRShape41: TQRShape;
      QRShape45: TQRShape;
      QRShape44: TQRShape;
      QRShape5: TQRShape;
      QRShape9: TQRShape;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel22: TQRLabel;
      QRLgejng: TQRLabel;
      QRLabel9: TQRLabel;
      ChildBand4: TQRChildBand;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRL_tot: TQRLabel;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel11: TQRLabel;
      QRl_SheetNo: TQRLabel;
      PAGE: TQRLabel;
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
      QRSysData1: TQRSysData;
      qrlbl_PreConfirm: TQRLabel;
      qrl_AttachDocs: TQRLabel;
    qrlbl_PreConfirm2: TQRLabel;
    QRImage3: TQRImage;
    QRLabel3: TQRLabel;
    QRL_Hospi: TQRLabel;
    QRLabel1: TQRLabel;
    QRl_Dept: TQRLabel;
    QRLabel7: TQRLabel;
    QRl_Mony: TQRLabel;
    QRLabel5: TQRLabel;
    QRl_Title: TQRLabel;
    QRLabel8: TQRLabel;
    QRl_VendorNm: TQRLabel;
    QRLabel13: TQRLabel;
    QRL_Dte: TQRLabel;
    QRLabel10: TQRLabel;
    QRl_Name: TQRLabel;
    QRLabel29: TQRLabel;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape1: TQRShape;
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr1Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRDBText3Print(sender: TObject; var Value: string);
      procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure ChildBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText2Print(sender: TObject; var Value: string);
      procedure QRDBText12Print(sender: TObject; var Value: string);
      procedure qrl_AttachDocsPrint(sender: TObject; var Value: string);
   private
      D_Mony, C_Mony: Currency;
   public
      { Public declarations }
      fLIST, fAList: TStringList;
   end;

var
   GC1100S1: TGC1100S1;

implementation

uses GC1100T, GCCMNDMT, GCCommon;

{$R *.DFM}

// 소계를 0롤 한다.

procedure TGC1100S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   SCreen.Cursor     := crDefault;
   ChildBand4.Height := 0;
   D_Mony := 0;
   C_Mony := 0;
end;

// 타이틀을 찍기 전의 처리
procedure TGC1100S1.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   wSlpCd: string;
   wCnt: Integer;
   i: Integer;
   wName: array[1..4] of string;
begin
   // 관리부장결재체크
 //  wCheck := GC1100S.chk_Bujang.Checked;
   wSlpCd := GC1100S.CDSet1.FieldByName('SLP_CD').AsString;
   //wCnt := 0;


   wCnt := 4;
   wName[1] := '원장';
   wName[2] := '과장';
   wName[3] := '팀장';
   wName[4] := '팀원';

   for i := 0 to ComponentCount - 1 do
   begin
      // PageHeader만 처리한다.
      if Components[i].GetParentComponent <> TQRBand(PageHeaderBand1) then
         Continue;

      // 결재라인
      if (TQRPrintable(Components[i]).Tag > wCnt) then
         TQRPrintable(Components[i]).Enabled := False
      else
      begin
         if (TQRPrintable(Components[i]).Tag > 0) then
         begin
            TQRPrintable(Components[i]).Enabled := True;

            if Components[i].ClassName = 'TQRLabel' then
               TQRLabel(Components[i]).Caption := wName[TQRLabel(Components[i]).Tag];

            // 자동지출전표 출력시 결재자가 관리부장인경우
            // 전결문자를 결재란에 출력한다.
            if SameText(wName[TQRLabel(Components[i]).Tag], '과장') and
              (SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '1')
            or SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '2')
            or SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '3')
            or SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '4')
            or SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '5')
            or SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '6')
            or SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '7')) then
            //   not qrlbl_PreConfirm.Enabled then
            begin
               qrlbl_PreConfirm.Enabled := True;
               qrlbl_PreConfirm.Left    := TQRLabel(Components[i]).Left;
            end;

            (*------------------------------------------------------------------
             수입(1),대체(3),자동수입(4),자동대체(6) 결의 => 과장(전결)
             지출(2),자동지출(5),예금(7)             결의 => 관리부장(전결)
            ------------------------------------------------------------------*)
            {
            if SameText(wName[TQRLabel(Components[i]).Tag], '과장') and
               (
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '1') or
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '3') or
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '4') or
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '6')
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
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '2') or
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '5') or
               SameText(GC1100S.CDSet3.FieldByName('SLP_CD').AsString, '7')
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
      PageHeaderBand1.Height :=184 // 327//
   else
      PageHeaderBand1.Height := 0;
end;

// 차변 소계금액

procedure TGC1100S1.QRExpr1Print(sender: TObject; var Value: string);
begin
   Value  := Format('%m', [D_Mony]);
   D_Mony := 0;
end;

// 대변소계금액
procedure TGC1100S1.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value  := Format('%m', [C_Mony]);
   C_Mony := 0;
end;

// 차변금액계산
procedure TGC1100S1.QRDBText3Print(sender: TObject; var Value: string);
begin
   { 2001-12-27이창남 삭제  Detail Before Print로 이동
     D_Mony  := D_Mony  + StrToCurr(GetNumber(Value));  }
end;

procedure TGC1100S1.ChildBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

// 소계출력 처리
procedure TGC1100S1.ChildBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if ChildBand4.Height = 26 then
   begin
      // 자료를 아직 다 출력하지 않은 경우에는 페이지를 넘긴다.
      if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
         QuickRep1.NewPage;
   end;
end;

// 디테일 데이타를 출력한 후 <소계부분>을 처리.
procedure TGC1100S1.DBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   // 첫장인 경우
   if QuickRep1.PageNumber = 1 then
   begin
      if QuickRep1.RecordNumber = 19 then
      begin
         if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
            ChildBand4.Height := 26;
      end;
   end
      // 첫장이 아닌 경우
   else
   begin
      // 레코드 건수가 28건인 경우
      if ((QuickRep1.RecordNumber - 19) mod 28) = 0 then
      begin
         ChildBand4.Height := 26;
         if QuickRep1.RecordNumber = QuickRep1.RecordCount then
            ChildBand4.Height := 26;
      end
         // 마지막 데이타인 경우
      else
         if QuickRep1.RecordNumber = QuickRep1.RecordCount then
         ChildBand4.Height := 26
      else
         ChildBand4.Height := 0;
   end;
end;

procedure TGC1100S1.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   D_Mony := D_Mony + GC1100S.CDSet1.FieldByName('D_MONY').AsFloat;
   C_Mony := C_Mony + GC1100S.CDSet1.FieldByName('C_MONY').AsFloat;
end;

procedure TGC1100S1.QRDBText2Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
   Value := Copy(Value, 1, 33);
//   Value := Copy(Value, 1, 32);
end;

procedure TGC1100S1.QRDBText12Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
//   Value := Copy(Value, 1, 17);
//2015.06.15
   Value := Copy(Value, 1, 16);
end;

procedure TGC1100S1.qrl_AttachDocsPrint(sender: TObject;
   var Value: string);
var
   ls_SlipNo: string;
begin
   ls_SlipNo := GC1100S.CDSet3.FieldByName('c_SheetNo').AsString;
   Value     := GCCmnDMS.getAttachDocInfo('1', ls_SlipNo);
end;

end.
