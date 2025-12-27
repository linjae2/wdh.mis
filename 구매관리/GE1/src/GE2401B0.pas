unit GE2401B0;

interface

uses
   Windows , Messages, SysUtils, Classes, Graphics,
   Controls, Forms   , Dialogs , Qrctrls, QuickRpt,
   ExtCtrls, DBSumLst, Db      , ADODB;

type
   TGE2401R0 = class(TForm)
      CDSet_Buy: TADOQuery;
      CDSet_BuyA_BUY_CLS: TStringField;
      CDSet_BuyA_DEPT_CD: TStringField;
      CDSet_BuyA_YR: TStringField;
      CDSet_BuyA_SEQ: TIntegerField;
      CDSet_BuyA_DTE: TStringField;
      CDSet_BuyA_TOT_MONY: TBCDField;
      CDSet_BuyA_MTR_CNT: TIntegerField;
      CDSet_BuyA_BUY_REQ_RSN: TStringField;
      CDSet_BuyA_BUD_AGRE_NO: TStringField;
      CDSet_BuyC_ACCT_CD: TStringField;
      CDSet_BuyB_MAYB_PRC: TBCDField;
      CDSet_BuyB_MONY: TBCDField;
      CDSet_BuyB_REQ_DTE: TStringField;
      CDSet_BuyB_CASE_UNT: TStringField;
      CDSet_BuyB_REQ_QTY: TBCDField;
      CDSet_BuyCONV_QTY: TBCDField;
      CDSet_BuyC_ASSET_CLS: TStringField;
      CDSet_BuyC_MTR_CD: TStringField;
      CDSet_BuyC_MTR_SUBCD: TStringField;
      CDSet_BuyC_MTR_NM_KOR: TStringField;
      CDSet_BuyC_SZ: TStringField;
      CDSet_BuyC_UNT: TStringField;
      CDSet_BuyA_HOSPI: TStringField;
      CDSet_BuyA_BUD_SEQNO: TIntegerField;
      CDSet_BuyBUD_ACCT_MP: TStringField;
      CDSet_BuyBuyReqNO: TStringField;
      CDSet_BuyLuDeptNm: TStringField;
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      QRSysData3: TQRSysData;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRShape44: TQRShape;
      QRShape45: TQRShape;
      QRShape46: TQRShape;
      QRShape47: TQRShape;
      QRShape48: TQRShape;
      QRShape49: TQRShape;
      QRShape50: TQRShape;
      QRShape51: TQRShape;
      QRShape52: TQRShape;
      TitleBand1: TQRBand;
      QRLabel28: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel36: TQRLabel;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRShape38: TQRShape;
      QRShape39: TQRShape;
      QRShape40: TQRShape;
      QRShape41: TQRShape;
      QRShape42: TQRShape;
      QRShape43: TQRShape;
      SummaryBand1: TQRBand;
      QRLabel34: TQRLabel;
      QRLabel35: TQRLabel;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape34: TQRShape;
      QRLabel39: TQRLabel;
      QRLabel42: TQRLabel;
      QRLabel43: TQRLabel;
      QRShape28: TQRShape;
      QRLabel37: TQRLabel;
      QRLabel38: TQRLabel;
      QRLabel40: TQRLabel;
      QRLabel41: TQRLabel;
      QRDBText13: TQRDBText;
      QRBand1: TQRBand;
      QRLabel44: TQRLabel;
      CDSet_BuyMGT_DEPT: TStringField;
      QRLabel1: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel4: TQRLabel;
      QRSysData2: TQRSysData;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRLabel16: TQRLabel;
      QRShape16: TQRShape;
      qrM_Box5: TQRShape;
      QRShape18: TQRShape;
      qrM_Box4: TQRShape;
      QRShape20: TQRShape;
      qrM_Box3: TQRShape;
      QRShape22: TQRShape;
      qrM_Box2: TQRShape;
      QRShape26: TQRShape;
      qrM_Box1: TQRShape;
      QRLabel19: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel24: TQRLabel;
      qrdbU_REQ_DTE: TQRDBText;
      qrdbU_DEPT_NM: TQRDBText;
      QRDBText15: TQRDBText;
      QRLabel3: TQRLabel;
      QRLabel45: TQRLabel;
      QRShape1: TQRShape;
      qrU_BOX: TQRShape;
      qrM_BOX: TQRShape;
      qrM_BuyReqNo: TQRLabel;
      qrM_Req_Dte: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel14: TQRLabel;
      qrM_Title_Box: TQRShape;
      qrM_Title_1: TQRLabel;
      qrM_Title_2: TQRLabel;
      CDSet_BuyUSE_DEPT: TStringField;
      CDSet_BuyUSE_REQ_DTE: TStringField;
      TQRLabel10: TQRLabel;
      QRMemo1: TQRMemo;
      QRShape2: TQRShape;
      qrU_BuyReqNo: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape15: TQRShape;
    QRShape17: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QRLabel40Print(sender: TObject; var Value: string);
      procedure PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure SummaryBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRDBText6Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure SummaryBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }

   public
      { Public declarations }
          // 페이지 총 수를 받아 놓을 변수를 만든다.
      nTotPage, Send_Dept_Gubn: string;
      fUList, fMList: TStringList;
   end;

var
   GE2401R0: TGE2401R0;

implementation

uses GE2101T0, DBT1,   DBT0,   GegValue, uGE2201S1, GE2107T0;

{$R *.DFM}

procedure TGE2401R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE2401R0.QRLabel40Print(sender: TObject; var Value: string);
begin
   Value := CDSet_Buy.FieldByName('A_TOT_MONY').AsString;
end;

procedure TGE2401R0.PageHeaderBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRBand1.Enabled := True;                       // (을) 다음장부터 찍힘...
end;

procedure TGE2401R0.SummaryBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   SummaryBand1.Enabled := False;
end;

procedure TGE2401R0.QRDBText6Print(sender: TObject; var Value: string);
begin
   if CDSet_Buy.FieldByName('CONV_QTY').AsFloat >= 2 then
      Value := CDSet_Buy.FieldByName('B_CASE_UNT').AsString
   else
      Value := CDSet_Buy.FieldByName('C_UNT').AsString
end;

procedure TGE2401R0.QuickRep1BeforePrint(Sender: TCustomQuickRep; var PrintReport: Boolean);
var
   i, j: Integer;
begin
   QRBand1.Enabled      := False;
   SummaryBand1.Enabled := True;
   QRBand1.Enabled      := False;

   fMList := TStringList.Create;
   { DONE : 2008-11-21 업무지원팀 김중구씨요청으로 수정 }
   fMList.Add('팀원');
   fMList.Add('팀장');
   if (CDSet_Buy.FieldByName('MGT_DEPT').AsString = gsBE) then
   begin
      fMList.Add('과장');
      fMList.Add('원장');
   end
   else
   begin
      fMList.Add('과장');
      fMList.Add('부장');
      fMList.Add('원장');
   end;

   if fUList = nil then
   begin
      fUList := TStringList.Create;
      //fUlist := fMList;  //이전소스
      //2016.02.01 물품납품 지시에서 출력하는 경우 사용부서 결재라인  예외처리 -s
      //if (GE2201S1 <> NIL) then

      if (GE2101S0 <> NIL) and  (CDSet_Buy.FieldByName('MGT_DEPT').AsString = gsDG) then
      begin
          // if MessageDlg('구매요구번호 : ' + GE2201S1.tmp_no + '의 결재선을 진료부장으로 하시겠습니까?(단장인 경우 ''No''선택)',
          if MessageDlg('구매요구번호 : ' + CDSet_Buy.FieldByName('BuyReqNO').AsString + '의 결재선을 진료처장으로 하시겠습니까?(단장인 경우 ''No''선택)',    //2025.01.15 부장 -> 처장 원무팀 이하늘선생님 요청
                            mtConfirmation, [mbYes, mbNo], 0) = mrYes then
           begin
                fUList.Add('팀 원');
                fUList.Add('팀 장');
                fUList.Add('진료처장');   //2025.01.15 부장 -> 처장 원무팀 이하늘선생님 요청
                fUList.Add('원 장');
           end
           else
           begin
                fUList.Add('팀 원');
                fUList.Add('팀 장');
                fUList.Add('단 장');
                fUList.Add('진료처장');       //2025.01.15 부장 -> 처장 원무팀 이하늘선생님 요청
                fUList.Add('원 장');
           end;

      end
      else if (GE2107S0 <> NIL) and  (CDSet_Buy.FieldByName('MGT_DEPT').AsString = gsDG) then
      begin
          // if MessageDlg('구매요구번호 : ' + GE2201S1.tmp_no + '의 결재선을 진료부장으로 하시겠습니까?(단장인 경우 ''No''선택)',
          if MessageDlg('구매요구번호 : ' + CDSet_Buy.FieldByName('BuyReqNO').AsString + '의 결재선을 진료처장으로 하시겠습니까?(단장인 경우 ''No''선택)',     //2025.01.15 부장 -> 처장 원무팀 이하늘선생님 요청
                            mtConfirmation, [mbYes, mbNo], 0) = mrYes then
           begin
                fUList.Add('팀 원');
                fUList.Add('팀 장');
                fUList.Add('진료처장');      //2025.01.15 부장 -> 처장 원무팀 이하늘선생님 요청
                fUList.Add('원 장');
           end
           else
           begin
                fUList.Add('팀 원');
                fUList.Add('팀 장');
                fUList.Add('단 장');
                fUList.Add('진료처장'); //2025.01.15 부장 -> 처장 원무팀 이하늘선생님 요청
                fUList.Add('원 장');
           end;

      end
      //2016.02.01 물품납품 지시에서 출력하는 경우 사용부서 결재라인  예외처리 -e
      else
      begin
           fUlist := fMList;
      end;
   end;

   qrM_BuyReqNo.Caption := '접수(요구)번호:';
   qrU_BuyReqNo.Caption := '';                    //신청부서 구매요구번호
   qrM_Req_Dte.Caption  := '접수(요구)일자:';

   (*관리부서용 출력일경우만.*)
   if CDSet_Buy.FieldByName('A_DEPT_CD').AsString = CDSet_Buy.FieldByName('MGT_DEPT').AsString then
   begin
      qrM_BuyReqNo.Caption := qrM_BuyReqNo.Caption + CDSet_Buy.FieldByName('BuyReqNO').AsString;
      qrM_Req_Dte.Caption := qrM_Req_Dte.Caption + CDSet_Buy.FieldByName('B_REQ_DTE').AsString;
   end
   else
   begin
      qrU_BuyReqNo.Caption := CDSet_Buy.FieldByName('BuyReqNO').AsString; //신청부서 구매요구번호
   end;

   for i := 0 to ComponentCount - 1 do
   begin
      // 사용부서 결재라인
      try
         if Components[i].GetParentComponent <> PageHeaderBand1 then
            Continue;

         if (TQRPrintable(Components[i]).Tag < 7) then
         begin
            if (TQRPrintable(Components[i]).Tag > fUList.Count) then
               TQRPrintable(Components[i]).Enabled := False
            else
            begin
               //showmessage(Send_Dept_Gubn + '없음 뽕이다');
               //if Send_Dept_Gubn = 'G' then Continue;
               TQRPrintable(Components[i]).Enabled := True;

               if (TQRPrintable(Components[i]).Tag > 0) and
                  (TQRPrintable(Components[i]).Tag < 7) then
               begin
                  if TObject(Components[i]).ClassType = TQRLabel then
                  begin
                     //TQRLabel(Components[i]).Caption:= fUList.Strings[fUList.Count - ( TQRPrintable(Components[i]).Tag-1) -1];
                     TQRLabel(Components[i]).Caption := fUList.Strings[(TQRPrintable(Components[i]).Tag - 1)];

                     // 결재라인 위치 중간으로...
                     if Length(TQRLabel(Components[i]).Caption) > 8 then
                     begin
                        TQRLabel(Components[i]).Top := 112;
                        TQRLabel(Components[i]).Height := 27;
                     end
                     else
                     begin
                        TQRLabel(Components[i]).Top := 118;
                        TQRLabel(Components[i]).Height := 13;
                     end;
                  end;
               end;
            end;
         end;

         // 관리부서 결재라인
         if (TQRPrintable(Components[i]).Tag > 10) then
         begin
            if (TQRPrintable(Components[i]).Tag > (fMList.Count + 10)) then
               TQRPrintable(Components[i]).Enabled := False
            else
            begin
               TQRPrintable(Components[i]).Enabled := True;
               if (TQRPrintable(Components[i]).Tag > 10) and
                  (TQRPrintable(Components[i]).Tag <= 15) then
               begin
                  if TObject(Components[i]).ClassType = TQRLabel then
                  begin
                     TQRLabel(Components[i]).Caption := fMList.Strings[fMList.Count - (TQRPrintable(Components[i]).Tag - 1 - 10) - 1];

                     // 결재라인 위치 중간으로...
                     if Length(TQRLabel(Components[i]).Caption) > 8 then
                     begin
                        TQRLabel(Components[i]).Top := 112;
                        TQRLabel(Components[i]).Height := 26;
                     end
                     else
                     begin
                        TQRLabel(Components[i]).Top := 118;
                        TQRLabel(Components[i]).Height := 13;
                     end;
                  end;
               end;
            end;
         end;

         qrU_BOX.Width := fUList.Count * 69 - (fUList.Count - 1);

         //               qrM_Title_Box.Left := 663 + (qrM_Box1.Width * (5 - fMList.Count));

         if qrM_Box5.Enabled then
            qrM_Title_Box.Left := qrM_Box5.Left - qrM_Title_Box.Width + 1
         else
            if qrM_Box4.Enabled then
            qrM_Title_Box.Left := qrM_Box4.Left - qrM_Title_Box.Width + 1
         else
            if qrM_Box3.Enabled then
            qrM_Title_Box.Left := qrM_Box3.Left - qrM_Title_Box.Width + 1
         else
            if qrM_Box2.Enabled then
            qrM_Title_Box.Left := qrM_Box2.Left - qrM_Title_Box.Width + 1
         else
            if qrM_Box1.Enabled then
            qrM_Title_Box.Left := qrM_Box1.Left - qrM_Title_Box.Width + 1;

         qrM_BOX.Left := qrM_Title_Box.Left + qrM_Title_Box.width - 1; //705 + (qrM_Box1.Width * (5 - fMList.Count));

         qrM_BOX.Width := PageHeaderBand1.Width - qrM_BOX.Left; //fMList.Count * 69 - (fMList.Count - 1);

         QRShape2.BringToFront;

         qrM_Title_1.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
         qrM_Title_2.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));

         qrM_BuyReqNo.Left := qrM_BOX.Left + 5;   // 712 + (qrM_Box1.Width * (5 - fMList.Count));
         qrM_Req_Dte.Left := qrM_BOX.Left + 5;    // 712 + (qrM_Box1.Width * (5 - fMList.Count));
      except
         Showmessage(IntToStr(i) + TObject(Components[i]).ClassName);
      end;
   end;

end;

procedure TGE2401R0.SummaryBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   QRMemo1.Lines.Text := CDSet_Buy.FIeldByName('A_BUY_REQ_RSN').AsString;
end;

end.

