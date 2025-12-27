unit GC1101T22;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   ComCtrls, ExtCtrls, Grids   , DBGrids  , Buttons ,
   Mask    , DBCtrls , Db      , DBClient , GC1000T ,
   Qrctrls , GIFImage, jpeg    , QuickRpt ;

type
  TGC1101S22 = class(TForm)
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
    QRShape10: TQRShape;
    QRDBText6: TQRDBText;
    QRSysData1: TQRSysData;
    SBand1: TQRBand;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel11: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRDBText9: TQRDBText;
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
    ChildBand2: TQRChildBand;
    PAGE: TQRLabel;
    QRImage3: TQRImage;
    QRBand1: TQRBand;
    qrs_total: TQRShape;
    qrl_total: TQRLabel;
    qrs_Dtotal: TQRShape;
    qrs_Ctotal: TQRShape;
    QRl_DrSum: TQRLabel;
    QRl_CrSum: TQRLabel;
    qrl_AttachDocs: TQRLabel;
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
    QRLabel10: TQRLabel;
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
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel2: TQRLabel;
    QRl_SheetNo: TQRLabel;
    qrl_Hospi: TQRLabel;
    QRl_Dept: TQRLabel;
    QRl_Mony: TQRLabel;
    QRl_Title: TQRLabel;
    QRl_VendorNm: TQRLabel;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure ChildBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRExpr3Print(sender: TObject; var Value: String);
    procedure QRExpr4Print(sender: TObject; var Value: String);
    procedure qrl_AttachDocsPrint(sender: TObject; var Value: String);
    procedure ChildBand3BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
     D_Mony, C_Mony: Currency;
  public
    { Public declarations }
      FSlipNo : String;
      fLIST, fAList: TStringList;

  end;

var
  GC1101S22: TGC1101S22;


implementation

uses  GCCMNDMT,   GCCommon, GC1101T;

{$R *.dfm}

procedure TGC1101S22.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
   SCreen.Cursor := crDefault;
   ChildBand1.Height := 0;
   D_Mony := 0;
   C_Mony := 0;

end;

procedure TGC1101S22.ChildBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   if ChildBand1.Height = 26 then begin
      // 자료를 아직 다 출력하지 않은 경우에는 페이지를 넘긴다.
      if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
         QuickRep1.NewPage;
   end;
end;

procedure TGC1101S22.ChildBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC1101S22.DBand1AfterPrint(Sender: TQRCustomBand;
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

procedure TGC1101S22.DBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   D_Mony := D_Mony + GC1101S.CDSet1.FieldByName('D_MONY').AsFloat;
   C_Mony := C_Mony + GC1101S.CDSet1.FieldByName('C_MONY').AsFloat;

end;

procedure TGC1101S22.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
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
procedure TGC1101S22.QRExpr3Print(sender: TObject; var Value: String);
begin
   // Summary에 있는 소계를 합계로 출력할 경우에는 대변합계금액을 그대로 출력
   Value := Format('%m', [D_Mony]);
   D_Mony := 0;

end;

procedure TGC1101S22.QRExpr4Print(sender: TObject; var Value: String);
begin
   // Summary에 있는 소계를 합계로 출력할 경우에는 대변합계금액을 그대로 출력
   Value := Format('%m', [C_Mony]);
   C_Mony := 0;

end;

procedure TGC1101S22.qrl_AttachDocsPrint(sender: TObject;
  var Value: String);
var
   ls_SlipNo: string;
begin
   ls_SlipNo := GC1101S.CDSet3.FieldByName('c_SheetNo').AsString;
   Value     := GCCmnDMS.getAttachDocInfo('1', ls_SlipNo);
end;


procedure TGC1101S22.ChildBand3BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
   wFisDte: string;
begin
          if GC1101S.CDSet3.FieldByName('SLP_CD').AsString = '2' then
            QRL_Dept.Caption := '원무과'
         else
            QRL_Dept.Caption := GC1101S.CDSet3.FieldByName('LuDEPT_CD').AsString;

         QRl_SheetNo.Caption := GC1101S.CDSet3.FieldByName('c_SheetNo').AsString;
         QRL_Name.Caption    := GC1101S.CDSet3.FieldByName('PRESI').AsString;
         QRL_DrSum.Caption   := GC1101S.PnlD_MONY.Caption;
         QRL_CrSum.Caption   := GC1101S.PnlC_MONY.Caption;
         QRl_VendorNm.Caption:= GC1101S.DBLCBoxVC.Text + '(' + GC1101S.DBEdit1.Text + ')';
         //작성년월일,적요
         if GC1101S.CDSet3.FieldByName('SLP_CD').AsString = '1' then
            wFisDte := GC1101S.CDSet1.FieldByName('FIS_DTE').AsString
         else
            wFisDte := GC1101S.CDSet1.FieldByName('REGDTE').AsString;

         wFisDte := StringReplace(wFisDte, '-', '', [rfReplaceAll]);

         QRL_DTE.Caption := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-'
            + Copy(wFisDte, 7, 2);
         QRL_TITLE.Caption := GC1101S.CDSet3.FieldByName('TITLE').AsString;

         FSlipNo := GC1101S.CDSet3.FieldByName('c_SheetNo').AsString;

         //금액
         QRL_Mony.Caption :=GC1101S.CDSet3.FieldByName('c_MONEY').AsString;// '金' + To_KorNumber(fD_SUM) + '원정' + '(' +
                            //  pnlD_MONY.Caption + ')';

end;

end.
