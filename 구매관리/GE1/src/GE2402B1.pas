//--------------------------------------------------------------------------------//
//  Form Id     : GE2401R1
//  Description : 단가계약 구매 요구관리 구매요구서 출력(약제부 papersize = A3)
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 24
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2402B1;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls, Dialogs,
   quickrpt, ExtCtrls, DB, ADODB;

type
   TGE2402R1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      TitleBand1: TQRBand;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel14: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      SummaryBand1: TQRBand;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRLabel7: TQRLabel;
      QRExpr4: TQRExpr;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      QRLabel11: TQRLabel;
      QRGroup3: TQRGroup;
      QRBand3: TQRBand;
      QRLabel12: TQRLabel;
      QRDBText10: TQRDBText;
      QRLabel31: TQRLabel;
      QRDBText11: TQRDBText;
      QRExpr5: TQRExpr;
      QRLabel30: TQRLabel;
      QRExpr1: TQRExpr;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRBand4: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel29: TQRLabel;
      QRSysData3: TQRSysData;
      QRSysData1: TQRSysData;
      QRLabel4: TQRLabel;
      QRLabel41: TQRLabel;
      QRLabel42: TQRLabel;
      QRLabel43: TQRLabel;
      QRLabel44: TQRLabel;
      QRSysData2: TQRSysData;
      QRSysData4: TQRSysData;
      QRDBText13: TQRDBText;
      QRDBText21: TQRDBText;
      QRDBText22: TQRDBText;
      CDSet_2402: TADOQuery;
      CDSet_2402A_BUY_CLS: TStringField;
      CDSet_2402A_DEPT_CD: TStringField;
      CDSet_2402A_YR: TStringField;
      CDSet_2402A_SEQ: TIntegerField;
      CDSet_2402A_DTE: TStringField;
      CDSet_2402A_TOT_MONY: TBCDField;
      CDSet_2402A_MTR_CNT: TIntegerField;
      CDSet_2402A_BUY_REQ_RSN: TStringField;
      CDSet_2402C_DEPT_NM: TStringField;
      CDSet_2402B_ASSET_CLS: TStringField;
      CDSet_2402B_MTR_CD: TStringField;
      CDSet_2402B_MTR_SUBCD: TStringField;
      CDSet_2402B_REQ_DTE: TStringField;
      CDSet_2402B_REQ_QTY: TBCDField;
      CDSet_2402B_MAYB_PRC: TBCDField;
      CDSet_2402B_MONY: TBCDField;
      CDSet_2402D_MTR_NM_KOR: TStringField;
      CDSet_2402D_MTR_NM_ENG2: TStringField;
      CDSet_2402D_SZ: TStringField;
      CDSet_2402D_UNT: TStringField;
      CDSet_2402D_ACCT_CD: TStringField;
      CDSet_2402D_INS_CLS: TStringField;
      CDSet_2402D_INP_LIST_CD: TStringField;
      CDSet_2402E_MAKER_NM: TStringField;
      CDSet_2402Maker1: TStringField;
      CDSet_2402Maker2: TStringField;
      CDSet_2402Maker3: TStringField;
      CDSet_2402Maker4: TStringField;
      CDSet_2402Maker5: TStringField;
      CDSet_2402CaInsClsNm: TStringField;
      CDSet_2402CaInpListCdNm: TStringField;
      CDSet_2402CaDmdNo: TStringField;
      QRDBText15: TQRDBText;
      QRDBText16: TQRDBText;
      QRDBText23: TQRDBText;
      CDSet_2402CaReqNO: TStringField;
      QRDBText14: TQRDBText;
      QRShape5: TQRShape;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel45: TQRLabel;
      QRLabel46: TQRLabel;
      QRDBText12: TQRDBText;
      QRDBText17: TQRDBText;
      QRDBText19: TQRDBText;
      QRBand5: TQRBand;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel47: TQRLabel;
      QRLabel48: TQRLabel;
      QRLabel49: TQRLabel;
      QRLabel50: TQRLabel;
      QRLabel51: TQRLabel;
      QRLabel52: TQRLabel;
      QRLabel53: TQRLabel;
      QRSysData5: TQRSysData;
      QRSysData6: TQRSysData;
      QRLabel63: TQRLabel;
      QRDBText1: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText18: TQRDBText;
      QRDBText20: TQRDBText;
      QRDBText24: TQRDBText;
      QRDBText25: TQRDBText;
      QRShape8: TQRShape;
      QRShape10: TQRShape;
      qrM_Box4: TQRShape;
      QRShape12: TQRShape;
      qrM_Box3: TQRShape;
      QRShape14: TQRShape;
      qrM_Box1: TQRShape;
      QRLabel54: TQRLabel;
      QRLabel55: TQRLabel;
      QRLabel56: TQRLabel;
      QRLabel57: TQRLabel;
      qrM_Title_Box: TQRShape;
      qrM_Title_2: TQRLabel;
      qrM_Title_3: TQRLabel;
      qrM_Title_4: TQRLabel;
      QRShape25: TQRShape;
      qrM_Box2: TQRShape;
      QRLabel62: TQRLabel;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRLabel15: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel34: TQRLabel;
      QRLabel35: TQRLabel;
      QRShape4: TQRShape;
      QRLabel37: TQRLabel;
      QRLabel38: TQRLabel;
      QRLabel39: TQRLabel;
      QRLabel40: TQRLabel;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      QRLabel36: TQRLabel;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel16: TQRLabel;
      qrM_Title_1: TQRLabel;
      QRShape9: TQRShape;
      QRShape11: TQRShape;
      QRLabel58: TQRLabel;
    qrM_Box5: TQRShape;
    QRLabel59: TQRLabel;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRLabel60: TQRLabel;
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand4AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure CDSet_2402CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
      bView: Boolean;
   public
      { Public declarations }
   end;

var
   GE2402R1: TGE2402R1;

implementation

uses
   DBT1, GeFunc;

{$R *.DFM}

procedure TGE2402R1.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   {

      QRLabel6.Caption  := '요구번호: ' + CDSet_2402.FieldByName('A_BUY_CLS').AsString + '-'
                                        + CDSet_2402.FieldByName('A_DEPT_CD').AsString + '-'
                                        + CDSet_2402.FieldByName('A_YR').AsString + '-'
                                        + CDSet_2402.FieldByName('A_SEQ').AsString;
      QRLabel45.Caption  := '요구번호: ' + CDSet_2402.FieldByName('A_BUY_CLS').AsString + '-'
                                        + CDSet_2402.FieldByName('A_DEPT_CD').AsStriㅈng + '-'
                                        + CDSet_2402.FieldByName('A_YR').AsString + '-'
                                        + CDSet_2402.FieldByName('A_SEQ').AsString;
      QRLabel24.Caption  := '계정과목: ' + CDSet_2402.FieldByName('D_ACCT_CD').AsString;
      QRLabel46.Caption  := '계정과목: ' + CDSet_2402.FieldByName('D_ACCT_CD').AsString;
      QRLabel8.Caption  := '구매이유: ' + CDSet_2402.FieldByName('A_BUY_REQ_RSN').AsString;
      QRLabel10.Caption := '발    신: ' + CDSet_2402.FieldByName('C_DEPT_NM').AsString;
      QRLabel9.Caption  := '요구일자: ' + CDSet_2402.FieldByName('A_DTE').AsString;
      QRLabel25.Caption := '보험구분: ' + CDSet_2402.FieldByName('CaInsClsNm').AsString;
      QRLabel47.Caption := '보험구분: ' + CDSet_2402.FieldByName('CaInsClsNm').AsString;
      QRLabel29.Caption := '취득구분: ' + CDSet_2402.FieldByName('CaInpListCdNm').AsString;
      QRLabel48.Caption := '취득구분: ' + CDSet_2402.FieldByName('CaInpListCdNm').AsString;
    }
end;

procedure TGE2402R1.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   bView := (QuickRep1.RecordNumber <> QuickRep1.RecordCount);
end;

procedure TGE2402R1.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //   QRLabel15.Enabled := bView;
   QRExpr2.Enabled := bView;
   //   QRExpr9.Enabled   := bView;
end;

procedure TGE2402R1.QRGroup1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr2.Reset;
end;

procedure TGE2402R1.QRBand4AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   PageHeaderBand1.Enabled := True; // (을) 다음장부터 찍힘...
end;

procedure TGE2402R1.FormCreate(Sender: TObject);
begin
   PageHeaderBand1.Enabled := False;
end;

procedure TGE2402R1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
var
   i: Integer;
begin
   PageHeaderBand1.Enabled := False;
   //ShowMessage(IntToStr(st_ApprovalA.Count));
   try
      for i := 0 to ComponentCount - 1 do
      begin
         // 사용부서 결재라인
         if Components[i].GetParentComponent <> QRBand4 then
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

      if GetDept(s_UserId) = '21DA' then // 공인숙선생 요청 2007-05-22 (단가계약구매요구시 총무과로 수신부서가 설정되어야 한다.)
      begin
          QRLabel23.Caption := '수    신: 총무과';
          QRLabel5.Caption  := '수    신: 총무과';
      end;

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
            if Components[i].GetParentComponent <> QRBand4 then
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

procedure TGE2402R1.CDSet_2402CalcFields(DataSet: TDataSet);
begin
   with CDSet_2402 do
   begin
      if FieldByName('D_INS_CLS').AsString = 'Y' then
         FieldByName('CaInsClsNm').AsString := '보험'
      else if FieldByName('D_INS_CLS').AsString = 'N' then
         FieldByName('CaInsClsNm').AsString := '비보험';

      if FieldByName('D_INP_LIST_CD').AsString = 'Y' then
         FieldByName('CaInpListCdNm').AsString := '국외'
      else if FieldByName('D_INP_LIST_CD').AsString = 'N' then
         FieldByName('CaInpListCdNm').AsString := '국내';

      FieldByName('CaReqNO').AsString := CDSet_2402.FieldByName('A_BUY_CLS').AsString + '-'
         + CDSet_2402.FieldByName('A_DEPT_CD').AsString + '-'
         + CDSet_2402.FieldByName('A_YR').AsString + '-'
         + CDSet_2402.FieldByName('A_SEQ').AsString;
   end;
end;

end.

