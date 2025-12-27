unit GB5460T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ComCtrls, StdCtrls, AdvCombo, ColCombo, Buttons, ExtCtrls,
   ImgList, NumEdit, Gauges, Grids, BaseGrid, AdvGrid, GradRoundBtn,
   sButtonControl, sCustomButton, DB, ADODB;

type
   TGB5460S = class(TForm)
      StatusBar1: TStatusBar;
      Panel5: TPanel;
      Image1: TImage;
      Label2: TLabel;
      Panel1: TPanel;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      ImageList1: TImageList;
      Panel2: TPanel;
      Panel3: TPanel;
      sg_Grid: TAdvStringGrid;
      Label7: TLabel;
      Image4: TImage;
      Gauge1: TGauge;
      Panel4: TPanel;
      ne_11: TNumEdit;
      ne_12: TNumEdit;
      ne_13: TNumEdit;
      ne_14: TNumEdit;
      ne_15: TNumEdit;
      Label5: TLabel;
      Image3: TImage;
      ne_10: TNumEdit;
      Label6: TLabel;
      Image2: TImage;
      Label1: TLabel;
      cb_gubuns: TColumnComboBox;
      Label4: TLabel;
      cb_deptcd: TColumnComboBox;
      sBitBtn1: TsBitBtn;
      sBitBtn2: TsBitBtn;
      sBitBtn4: TsBitBtn;
      Label8: TLabel;
      Label9: TLabel;
      ed_id: TEdit;
      ed_name: TEdit;
      ListBox1: TListBox;
      Memo1: TMemo;
      dtp_Adj_Dt: TDateTimePicker;
      sBitBtn3: TsBitBtn;
    GroupBox1: TGroupBox;
    chkadjmtyear: TCheckBox;
    chknextYear: TCheckBox;
    dtp_Adj_Dt1: TDateTimePicker;
    fQuery: TADOQuery;
    dtp_DT2: TDateTimePicker;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure sg_GridGetAlignment(Sender: TObject; ARow,
         ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbt_Update1Click(Sender: TObject);
      procedure sBitBtn4Click(Sender: TObject);
      procedure sBitBtn1Click(Sender: TObject);
      procedure ed_idKeyPress(Sender: TObject; var Key: Char);
      procedure sBitBtn2Click(Sender: TObject);
      procedure sg_GridDblClickCell(Sender: TObject; ARow, ACol: Integer);
      procedure sBitBtn3Click(Sender: TObject);
    procedure sg_GridClickSort(Sender: TObject; ACol: Integer);

   private
      iRow: LongInt;

      sv_deptcd, ws_deptcd, ws_jobtype,
         ws_gocode, ws_taxtyp,
         ws_medcod, ws_percod,
         ws_regtyp, ws_Deptnm: string;

      // 사업장 정보 //
      ws_sLzipcd, ws_sLaddr1,
         ws_sLaddr2, ws_sSaupno,
         ws_sComnme, ws_sComown,
         ws_sCompno, ws_sComadr,
         ws_sTaxnos, ws_sTaxnme: string;

      wf_medamt, wf_peramt,
         wf_goyamt, wf_taxamt,
         wf_nonamt, wf_susamt,
         wf_jumamt, wf_payamt,
         wf_sanamt, wf_caramt,
         wf_jikamt, wf_jiramt,
         wf_eduamt, wf_Incded,
         wf_totamt, wf_rinamt,
         wf_basded, wf_spuamt,
         wf_byang1, wf_byang2,
         wf_oldded, wf_hndded,
         wf_womded, wf_chlded,
         wf_sosded, wf_tded01,
         wf_supcnt, wf_womcnt,
         wf_tded02, wf_tded03: Real;

      wf_insded, wf_medlmt,
         wf_medded, wf_eduded,
         wf_husded, wf_gided1,
         wf_gided2, wf_gided3,
         wf_gided4, wf_giblmt,
         wf_pyjded, wf_perded,
         wf_hhtaxd, wf_carded,
         wf_gcards, wf_rrincs,
         wf_stdamt, wf_outtax,
         wf_inctax, wf_redtax,
         wf_restax, wf_Trdtax,
         wf_Trstax, wf_Rrdtax,
         wf_Rrstax, wf_medtot: Real;

      // 전근무지소득 변수 //
      wf_sPaytot, wf_sBontot,
         wf_sApptot, wf_sNotax1,
         wf_sNotax2, wf_sNotax3,
         wf_sInsded, wf_sPertot,
         wf_sRedtax, wf_sRestax,
         wf_sNontax: Real;

      // 정산기초자료 변수 //
      ws_sSptype, ws_sJongyn,
         ws_sWotype, ws_sRestyp: string;

      wr_sByang1, wr_sByang2,
         wr_sOldnum, wr_sHndnum,
         wr_sChilds, wr_sMedins,
         wr_sGoyamt, wr_sHndamt,
         wr_sEtcins, wr_sMedamt,
         wr_sOldmed, wr_sHmedin,
         wr_sEdamt1, wr_sEdamt2,
         wr_sHsaves, wr_sHrepay,
         wr_sHusamt, wr_sHusija,
         wr_sHgum24, wr_sHgum45,
         wr_sGibup1, wr_sGibup2,
         wr_sGibup3, wr_sGibup4,
         wr_sPeramt, wr_sComamt,
         wr_sVended, wr_sLstamt,
         wr_sForinc, wr_sFortax,
         wr_sSodgam, wr_sJodgam,
         wr_sRedtax, wr_sWsajus,
         wr_sDcards, wr_sGcards,
         wr_sGycamt: Real;

      procedure sg_Grid_Clear_Pro;
      procedure ErrorMsgBox_Show;
      function GridRowCount_Return: Integer;

      { Private declarations }
   public
      { Public declarations }
   end;

var
   GB5460S: TGB5460S;

implementation

uses gbyradjt_cls, gbyradjt_p_01_2005, gbyradjt_p_01_2008, mUtils, comfunc, GB1112T, GBDMT, GASPLHT,
   GB54401T, SERPMSGU;       //SERPMSGU,

{$R *.dfm}

procedure TGB5460S.ErrorMsgBox_Show;
begin
   SERPMSGF := TSERPMSGF.Create(Application);
   SERPMSGF.ShowModal;
end;

procedure TGB5460S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5460S := nil;
   Action := caFree;
end;

procedure TGB5460S.FormShow(Sender: TObject);
var
   II, iResult: LongInt;
   aDept_cd, aDept_nm: Variant;
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
   dtp_Adj_Dt1.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
   dtp_DT2.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString) ;


   GBDMS.CDSet_Sysdate.Active := False;
   // 정산구분 //
   cb_gubuns.ComboItems.Clear;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('0');
      Strings.Add('전체');
   end;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('1');
      Strings.Add('일반직');
   end;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('2');
      Strings.Add('전공의');
   end;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('3');
      Strings.Add('교수직(임상및 촉탁교수제외)');
   end;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('4');
      Strings.Add('단시간');
   end;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('5');
      Strings.Add('단시간II');
   end;
///2010.02.21 촉탁및 임상 분리를 위해 -start
  with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('6');
      Strings.Add('임상교수 및 촉탁교수');
   end;
///2010.02.21 촉탁및 임상 분리를 위해 -end
   cb_gubuns.ItemIndex := 0;
   // 부서코드 //
   iResult := Select_DeptCode_Return(aDept_cd, aDept_nm);
   if iResult > 0 then
   begin
      cb_deptcd.ComboItems.Clear;
      with cb_deptcd.ComboItems.Add do
      begin
         Strings.Add('999');
         Strings.Add('전체부서');
      end;
      for II := 0 to iResult - 1 do
      begin
         with cb_deptcd.ComboItems.Add do
         begin
            Strings.Add(aDept_cd[II]);
            Strings.Add(aDept_nm[II]);
         end;
      end;
      cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(0, '999');

      PageControl1.ActivePageIndex := 0;
   end;
end;

procedure TGB5460S.sg_Grid_Clear_Pro;
var
   I, II: Integer;
begin
   with sg_Grid do
   begin
      for I := 0 to ColCount - 1 do
      begin
         for II := 1 to RowCount - 1 do
         begin
            Cells[I, II] := '';
         end;
      end;
      RowCount := 2;
      ColCount := 11;
      FixedCols := 0;
      FixedRows := 1;
   end;

   ne_10.Value := 0;
   ne_11.Value := 0;
   ne_12.Value := 0;
   ne_13.Value := 0;
   ne_14.Value := 0;
   ne_15.Value := 0;
end;

procedure TGB5460S.sg_GridGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   with sg_Grid do
   begin
      if (ARow = 0) then
         HAlign := taCenter
      else
      begin
         HAlign := taLeftJustify;
         if ACol in [0, 2, 5] then
            HAlign := taCenter;
         if ACol in [6, 7, 8, 9, 10] then
            HAlign := taRightJustify;
      end;
   end;
end;

procedure TGB5460S.sg_GridDrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
var
   clPrevColor: TColor;
begin
   if ARow = 0 then
      Exit;

   if sg_Grid.Cells[11, ARow] = '--' then
   begin
      clPrevColor := TDrawGrid(Sender).Canvas.Pen.Color;
      TDrawGrid(Sender).Canvas.Pen.Color := clSilver;
      TDrawGrid(Sender).Canvas.MoveTo(Rect.Left, Rect.Bottom - 1);
      TDrawGrid(Sender).Canvas.LineTo(Rect.Right, Rect.Bottom - 1);
      TDrawGrid(Sender).Canvas.Pen.Color := clPrevColor;
   end;
end;

procedure TGB5460S.bbt_Update1Click(Sender: TObject);
var
   II, KK, JJ: Integer;
begin
   if MessageBox(0, '연말정산 작업을 하시겠습니까?',
      '연말정산', MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL) = IDNO then
   begin
      Statusbar1.SimpleText := '▶ 연말정산 작업이 취소 되었습니다 ...';
      Screen.Cursor := crDefault;
      Exit;
   end;

   if cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 0] = '2' then
   begin
      Statusbar1.SimpleText := '▶ 퇴직정산 및 퇴직금 계산 화면에서 작업 하세요...';
      Screen.Cursor := crDefault;
      Exit;
   end;

   Screen.Cursor := crHourGlass;
   Statusbar1.SimpleText := '';
   Statusbar1.Update;
   (*
        // 정산자료삭제 //
        PDSS500T := HPDSS500T.Create;
        iRowNum  := PDSS500T.PDSS500T_D1(pub_Locate,
                                         cb_year.Text,
                                         cb_gubuns.ColumnItems[cb_gubuns.ItemIndex,0]);
        if iRowNum < 0 Then begin
           PDSS500T.Free; pub_tables := ' PDSS500T DELETE ERROR';
           Statusbar1.SimpleText := '▶ 정산자료 삭제중에 에러입니다...';
           Screen.Cursor := crDefault;
           ErrorMsgBox_Show;
           Exit;
        end;
        PDSS500T.Free;

        // 인사기본사항 검색 //
        PDSS110T := HPDSS110T.Create;
        iRowNum  := PDSS110T.PDSS110T_L4(pub_Locate);
        if iRowNum <= 0 then begin
           PDSS110T.Free;
           Statusbar1.SimpleText := '▶ 인사기본사항에 자료가 없습니다...';
           Screen.Cursor := crDefault;
           Exit;
        end;

        KK := 0; Gauge1.MaxValue := iRowNum;
        for II := 0 to iRowNum - 1 do begin
            if PDSS110T.sStatus[II] <> 'CC' Then begin
               wf_medamt := 0; wf_peramt := 0;
               wf_goyamt := 0; wf_taxamt := 0;
               wf_nonamt := 0; wf_susamt := 0;
               wf_jumamt := 0; wf_payamt := 0;
               wf_sanamt := 0; wf_caramt := 0;
               wf_jikamt := 0; wf_jiramt := 0;
               wf_eduamt := 0;

               // 전근무지소득 변수 //
               wf_sPaytot := 0; wf_sBontot := 0;
               wf_sApptot := 0; wf_sNotax1 := 0;
               wf_sNotax2 := 0; wf_sNotax3 := 0;
               wf_sInsded := 0; wf_sPertot := 0;
               wf_sRedtax := 0; wf_sRestax := 0;
               wf_sNontax := 0;

               // 정산기초자료 변수 //
               wr_sByang1 := 0; wr_sByang2 := 0;
               wr_sOldnum := 0; wr_sHndnum := 0;
               wr_sChilds := 0; wr_sMedins := 0;
               wr_sGoyamt := 0; wr_sHndamt := 0;
               wr_sEtcins := 0; wr_sMedamt := 0;
               wr_sOldmed := 0; wr_sHmedin := 0;
               wr_sEdamt1 := 0; wr_sEdamt2 := 0;
               wr_sHsaves := 0; wr_sHrepay := 0;
               wr_sHusamt := 0; wr_sHusija := 0;
               wr_sHgum24 := 0; wr_sHgum45 := 0;
               wr_sGibup1 := 0; wr_sGibup2 := 0;
               wr_sGibup3 := 0; wr_sGibup4 := 0;
               wr_sPeramt := 0; wr_sComamt := 0;
               wr_sVended := 0; wr_sLstamt := 0;
               wr_sForinc := 0; wr_sFortax := 0;
               wr_sSodgam := 0; wr_sJodgam := 0;
               wr_sRedtax := 0; wr_sWsajus := 0;
               wr_sDcards := 0; wr_sGcards := 0;
               wr_sGycamt := 0;

               // 년간 급여내역 검색 //
               PDSS320T := HPDSS320T.Create;
               iResult  := PDSS320T.PDSS320T_L8(pub_Locate,
                                                cb_year.Text,
                                                PDSS110T.sSempno[II]);
               if iResult > 0 then begin
                  for JJ := 0 to iResult - 1 do begin
                      // 의료보험료 //
                      if ws_medcod = PDSS320T.sPaycod[JJ] Then
                         wf_medamt := wf_medamt + StrToFloat(PDSS320T.sPayamt[JJ]);

                      // 국민연금 //
                      if ws_percod = PDSS320T.sPaycod[JJ] Then
                         wf_peramt := wf_peramt + StrToFloat(PDSS320T.sPayamt[JJ]);

                      // 고용보험료 //
                      if ws_gocode = PDSS320T.sPaycod[JJ] Then
                         wf_goyamt := wf_goyamt + StrToFloat(PDSS320T.sPayamt[JJ]);

                      // 납부갑근세 금액 //
                      if PDSS320T.sPaycod[JJ] = 'T01' Then
                         wf_susamt := wf_susamt + StrToFloat(PDSS320T.sPayamt[JJ]);

                      // 납부주민세 금액 //
                      if PDSS320T.sPaycod[JJ] = 'T02' Then
                         wf_jumamt := wf_jumamt + StrToFloat(PDSS320T.sPayamt[JJ]);

                      if PDSS320T.sProtyp[JJ] = 'S' Then begin
                         // 과세금액 및 비과세 금액 //
                         if PDSS320T.sTaxtyp[JJ] = 'Y' Then
                            wf_taxamt := wf_taxamt + StrToFloat(PDSS320T.sPayamt[JJ])
                         else
                            wf_nonamt := wf_nonamt + StrToFloat(PDSS320T.sPayamt[JJ]);

                         // 급여총액 및 상여 금액 //
                         if Copy(PDSS320T.sPgubun[JJ],1,1) = '1' Then
                            wf_payamt := wf_payamt + StrToFloat(PDSS320T.sPayamt[JJ])
                         else
                            wf_sanamt := wf_sanamt + StrToFloat(PDSS320T.sPayamt[JJ]);
                      end;
                  end;
               end;
               PDSS320T.Free;

               // 신용카드 사용액 //
               PDSS450T := HPDSS450T.Create;
               iResult  := PDSS450T.PDSS450T_S1(pub_Locate,
                                                cb_year.Text,
                                                PDSS110T.sSempno[II]);
               if iResult > 0 then begin
                  wf_caramt := StrToFloat(PDSS450T.sSusamt) -
                               StrToFloat(PDSS450T.sComamt) -
                               StrToFloat(PDSS450T.sSdamt1) +
                               StrToFloat(PDSS450T.sBspamt) -
                               StrToFloat(PDSS450T.sBdamt1) +
                               StrToFloat(PDSS450T.sFaamt1) -
                               StrToFloat(PDSS450T.sFbamt1) +
                               StrToFloat(PDSS450T.sFaamt2) -
                               StrToFloat(PDSS450T.sFbamt2) +
                               StrToFloat(PDSS450T.sFaamt3) -
                               StrToFloat(PDSS450T.sFbamt3) +
                               StrToFloat(PDSS450T.sFaamt4) -
                               StrToFloat(PDSS450T.sFbamt4);
                  wf_jikamt := StrToFloat(PDSS450T.sSjkamt) -
                               StrToFloat(PDSS450T.sSdamt2) +
                               StrToFloat(PDSS450T.sBjkamt) -
                               StrToFloat(PDSS450T.sBdamt2) +
                               StrToFloat(PDSS450T.sFcamt1) -
                               StrToFloat(PDSS450T.sFdamt1) +
                               StrToFloat(PDSS450T.sFcamt2) -
                               StrToFloat(PDSS450T.sFdamt2) +
                               StrToFloat(PDSS450T.sFcamt3) -
                               StrToFloat(PDSS450T.sFdamt3) +
                               StrToFloat(PDSS450T.sFcamt4) -
                               StrToFloat(PDSS450T.sFdamt4);
                  wf_jiramt := StrToFloat(PDSS450T.sSjiamt) +
                               StrToFloat(PDSS450T.sBjiamt) +
                               StrToFloat(PDSS450T.sFeamt1) +
                               StrToFloat(PDSS450T.sFeamt2) +
                               StrToFloat(PDSS450T.sFeamt3) +
                               StrToFloat(PDSS450T.sFeamt4);
               end;
               PDSS450T.Free;

               // 본인 이외의 교육비 //
               PDSS460T := HPDSS460T.Create;
               iResult  := PDSS460T.PDSS460T_S2(pub_Locate,
                                                cb_year.Text,
                                                PDSS110T.sSempno[II]);
               if iResult > 0 then
                  wf_eduamt := StrToFloat(PDSS460T.sEduamt) +
                               StrToFloat(PDSS460T.sAddedu);
               PDSS460T.Free;
               // 정산기초자료 생성 //
               iCount   := 0;
               PDSS420T := HPDSS420T.Create;
               iResult  := PDSS420T.PDSS420T_S1(pub_Locate,
                                                cb_year.Text,
                                                PDSS110T.sSempno[II]);
               iCount   := iResult;
               PDSS420T.Free;

               if iCount > 0 then begin
                  PDSS420T := HPDSS420T.Create;
                  iResult  := PDSS420T.PDSS420T_U2(pub_Locate,
                                                   cb_year.Text,
                                                   PDSS110T.sSempno[II],
                                                   FloatToStr(wf_medamt),
                                                   FloatToStr(wf_goyamt),
                                                   FloatToStr(wf_eduamt),
                                                   FloatToStr(wf_peramt),
                                                   FloatToStr(wf_caramt),
                                                   FloatToStr(wf_jiramt),
                                                   FloatToStr(wf_jikamt),
                                                   FormatDateTime('YYYYMMDD HHMMSS',Now));
                  end
               else begin
                  PDSS420T := HPDSS420T.Create;
                  iResult  := PDSS420T.PDSS420T_I1(pub_Locate,
                                                   cb_year.Text,
                                                   PDSS110T.sSempno[II],
                                                   PDSS110T.sDeptcd[II],
                                                   'N',
                                                   'N',
                                                   'N',
                                                   '1',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   FloatToStr(wf_medamt),
                                                   FloatToStr(wf_goyamt),
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   FloatToStr(wf_eduamt),
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   FloatToStr(wf_peramt),
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   '0',
                                                   FloatToStr(wf_caramt),
                                                   FloatToStr(wf_jiramt),
                                                   FloatToStr(wf_jikamt),
                                                   FormatDateTime('YYYYMMDD HHMMSS',Now));
               end;

               if iResult < 0 then begin
                  PDSS420T.Free; pub_tables := ' PDSS420T INSERT & UPDATE ERROR';
                  StatusBar1.SimpleText := '▶ 자료 저장 에러입니다...(PDSS420T INSERT & UPDATE)';
                  ErrorMsgBox_Show;
                  Exit;
               end;
               PDSS420T.Free;

               // 내국인 외국인 구분 //
               ws_regtyp  := '1';
               if PDSS110T.sRegtyp[II] = '3' Then
                  ws_regtyp := '2';

               // 부서명칭 //
               ws_Deptnm := '';
               COMM050T := HCOMM050T.Create;
               iRowNo   := COMM050T.COMM050T_S1('P10', PDSS110T.sDeptcd[II]);
               if iRowNo > 0 Then
                  ws_Deptnm := COMM050T.sKrname;
               COMM050T.Free;

               // 전근무지소득 검색 //
               PDSS430T := HPDSS430T.Create;
               iResult  := PDSS430T.PDSS430T_S1(pub_Locate,
                                                cb_year.Text,
                                                'C',
                                                PDSS110T.sSempno[II]);
               if iResult > 0 then begin
                  wf_sPaytot := StrToFloat(PDSS430T.sPaytot);
                  wf_sBontot := StrToFloat(PDSS430T.sBontot);
                  wf_sApptot := StrToFloat(PDSS430T.sApptot);
                  wf_sNotax1 := StrToFloat(PDSS430T.sNotax1);
                  wf_sNotax2 := StrToFloat(PDSS430T.sNotax2);
                  wf_sNotax3 := StrToFloat(PDSS430T.sNotax3);
                  wf_sInsded := StrToFloat(PDSS430T.sInsded);
                  wf_sPertot := StrToFloat(PDSS430T.sPertot);
                  wf_sRedtax := StrToFloat(PDSS430T.sRedtax);
                  wf_sRestax := StrToFloat(PDSS430T.sRestax);
                  wf_sNontax := StrToFloat(PDSS430T.sNontax);
               end;
               PDSS430T.Free;

               // 정산기초자료검색 //
               ws_sRestyp := '1'; ws_sJongyn := 'N';
               ws_sSptype := 'N'; ws_sWotype := 'N';
               PDSS420T := HPDSS420T.Create;
               iResult  := PDSS420T.PDSS420T_S1(pub_Locate,
                                                cb_year.Text,
                                                PDSS110T.sSempno[II]);
               if iResult > 0 Then begin
                  ws_sRestyp := PDSS420T.sRstype;                  { 거주구분(1:거주,2:비거주) }
                  ws_sJongyn := PDSS420T.sJongyn;                  { 종전근무지 }
                  ws_sSptype := PDSS420T.sSptype;                  { 배우자유무 }
                  ws_sWotype := PDSS420T.sWotype;                  { 부녀자세대주 }
                  wr_sByang1 := StrToFloat(PDSS420T.sByang1);      { 부양가족(20세이하) }
                  wr_sByang2 := StrToFloat(PDSS420T.sByang2);      { 부양가족(60세이상) }
                  wr_sOldnum := StrToFloat(PDSS420T.sOldnum);      { 경로우대자수 }
                  wr_sHndnum := StrToFloat(PDSS420T.sHndnum);      { 장애인수 }
                  wr_sChilds := StrToFloat(PDSS420T.sChilds);      { 양육자녀수 }
                  wr_sMedins := StrToFloat(PDSS420T.sMedins);      { 의료보험료 }
                  wr_sGoyamt := StrToFloat(PDSS420T.sGoyamt);      { 고용보험료 }
                  wr_sHndamt := StrToFloat(PDSS420T.sHndamt);      { 장애인전용보험료 }
                  wr_sEtcins := StrToFloat(PDSS420T.sEtcins);      { 기타보장성보험 }
                  wr_sMedamt := StrToFloat(PDSS420T.sMedamt);      { 일반의료비 }
                  wr_sOldmed := StrToFloat(PDSS420T.sOldmed);      { 경로의료비 }
                  wr_sHmedin := StrToFloat(PDSS420T.sHmedin);      { 장애의료비 }
                  wr_sEdamt1 := StrToFloat(PDSS420T.sEdamt1);      { 본인교육비 }
                  wr_sEdamt2 := StrToFloat(PDSS420T.sEdamt2);      { 가족교육비 }
                  wr_sHsaves := StrToFloat(PDSS420T.sHsaves);      { 주택자금불입액 }
                  wr_sHrepay := StrToFloat(PDSS420T.sHrepay);      { 주택차입원리상환액 }
                  wr_sHusamt := StrToFloat(PDSS420T.sHusamt);      { 주택차입금이자액 }
                  wr_sHusija := StrToFloat(PDSS420T.sHusija);      { 장기주택저당차입이자지급액 }
                  wr_sHgum24 := StrToFloat(PDSS420T.sHgum24);      { 주택청약금(240만원한도) }
                  wr_sHgum45 := StrToFloat(PDSS420T.sHgum45);      { 주택청약금(450만원한도) }
                  wr_sGibup1 := StrToFloat(PDSS420T.sGibup1);      { 법정기부금 }
                  wr_sGibup2 := StrToFloat(PDSS420T.sGibup2);      { 지정기부금 }
                  wr_sGibup3 := StrToFloat(PDSS420T.sGibup3);      { 지정사립기부금 }
                  wr_sGibup4 := StrToFloat(PDSS420T.sGibup4);      { 특례기부금 }
                  wr_sPeramt := StrToFloat(PDSS420T.sPeramt);      { 개인연금 }
                  wr_sComamt := StrToFloat(PDSS420T.sComamt);      { 국민연금 }
                  wr_sVended := StrToFloat(PDSS420T.sVended);      { 창업투자조합출자금 }
                  wr_sLstamt := StrToFloat(PDSS420T.sLstamt);      { 장기증권세액공제액(7%) }
                  wr_sForinc := StrToFloat(PDSS420T.sForinc);      { 국외원천소득금액 }
                  wr_sFortax := StrToFloat(PDSS420T.sFortax);      { 외국납부세액 }
                  wr_sSodgam := StrToFloat(PDSS420T.sSodgam);      { 소득세법감면세액 }
                  wr_sJodgam := StrToFloat(PDSS420T.sJodgam);      { 조감법감면세액 }
                  wr_sRedtax := StrToFloat(PDSS420T.sRedtax);      { 감면세액 }
                  wr_sWsajus := StrToFloat(PDSS420T.sWsajus);      { 우리사주출자금 }
                  wr_sDcards := StrToFloat(PDSS420T.sDcards);      { 본인카드사용액 }
                  wr_sGcards := StrToFloat(PDSS420T.sGcards);      { 지로납부액 }
                  wr_sGycamt := StrToFloat(PDSS420T.sGycamt);      { 직불카드사용액 }
               end;
               PDSS420T.Free;

               // 2003년도 연말정산 기준 //
               wf_Incded := 0; wf_rinamt := 0; wf_basded := 0;
               wf_Spuamt := 0; wf_byang1 := 0; wf_byang2 := 0;
               wf_oldded := 0; wf_hndded := 0; wf_womded := 0;
               wf_chlded := 0; wf_sosded := 0; wf_tded01 := 0;
               wf_supcnt := 0; wf_womcnt := 0; wf_tded02 := 0;

               // 배우자 및 부녀자 세대주 구분 //
               if ws_sSptype = 'Y' Then wf_supcnt := 1;
               if ws_sWotype = 'Y' Then wf_womcnt := 1;

               // 급여 및 상여 총액 (전근무지포함) //
               wf_totamt := wf_payamt  + wf_sanamt - wf_nonamt +
                            wf_sPaytot + wf_sBontot;

               // 근로소득공제 및 인적공제 처리 //
               for JJ := 0 to iRow - 1 do begin
                   // 근로소득공제금액 산정(A010)
                   if Taxcod_Array[JJ] = 'A010' Then begin
                      // 500만원 이하 전액공제 //
                      if (0                <= wf_totamt) and
                         (Stdamt_Array[JJ] >= wf_totamt) Then
                          wf_Incded := wf_totamt;

                      // 500만원 초과 1500만원 이하 //
                      if (Stdamt_Array[JJ] <  wf_totamt) and
                         (Appat1_Array[JJ] >= wf_totamt) Then
                          wf_Incded := (wf_totamt - Stdamt_Array[JJ]) *
                                       (Stdrat_Array[JJ] / 100      ) +
                                        5000000;

                      // 1500만원 초과 3000만원 이하 //
                      if (Appat1_Array[JJ] <  wf_totamt) and
                         (Appat2_Array[JJ] >= wf_totamt) Then
                          wf_Incded := (wf_totamt - Appat1_Array[JJ]) *
                                       (Taxrt1_Array[JJ] / 100      ) +
                                        9750000;

                      // 3000만원 초과 4500만원 이하 //
                      if (Appat2_Array[JJ] <  wf_totamt) and
                         (Appat3_Array[JJ] >= wf_totamt) Then
                          wf_Incded := (wf_totamt - Appat2_Array[JJ]) *
                                       (Taxrt2_Array[JJ] / 100      ) +
                                       12000000;

                      // 4500만원 초과 //
                      if (Appat3_Array[JJ] <  wf_totamt) Then
                          wf_Incded := (wf_totamt - Appat3_Array[JJ]) *
                                       (Taxrt3_Array[JJ] / 100      ) +
                                       13500000;
                   end;

                   // 본인공제금액 (A020) //
                   if Taxcod_Array[JJ] = 'A020' Then
                      wf_basded := Appat1_Array[JJ];

                   // 배우자공제금액 (A030) //
                   if (Taxcod_Array[JJ] = 'A030') and
                      (ws_sSptype       = 'Y'   ) Then
                       wf_Spuamt := Appat1_Array[JJ];

                   // 부양가족 공제금액 (A040) //
                   if Taxcod_Array[JJ] = 'A040' Then begin
                      wf_byang1 := wr_sByang1 * Appat1_Array[JJ];
                      wf_byang2 := wr_sByang2 * Appat1_Array[JJ];
                   end;

                   // 경로우대공제금액 (A050) //
                   if Taxcod_Array[JJ] = 'A050' Then
                      wf_oldded := wr_sOldnum * Appat1_Array[JJ];

                   // 장애인 공제금액 (A060) //
                   if Taxcod_Array[JJ] = 'A060' Then
                      wf_hndded := wr_sHndnum * Appat1_Array[JJ];

                   // 부녀자 세대주 공제금액 (A070) //
                   if (Taxcod_Array[JJ] = 'A070') and
                      (ws_sWotype       = 'Y'   ) Then
                       wf_womded := Appat1_Array[JJ];

                   // 양육자녀수 공제금액 (A080) //
                   if Taxcod_Array[JJ] = 'A080' Then
                      wf_chlded := wr_sChilds * Appat1_Array[JJ];

                   // 소수공제 및 추가공제 (A090) -> 본인제외하고 //
                   if Taxcod_Array[JJ] = 'A090' Then begin
                      if (wr_sChilds + wr_sHndnum + wr_sOldnum +
                          wr_sByang1 + wr_sByang2 + wf_supcnt  + wf_womcnt) = 0 Then
                          wf_sosded := Appat1_Array[JJ];
                      if (wr_sChilds + wr_sHndnum + wr_sOldnum +
                          wr_sByang1 + wr_sByang2 + wf_supcnt  + wf_womcnt) = 1 Then
                          wf_sosded := Lmtamt_Array[JJ];
                   end;
               end;

               // 과세대상근로소득금액 //
               wf_rinamt := wf_totamt - wf_Incded;
               if wf_rinamt < 0 Then
                  wf_rinamt := 0;

               // 인적공제 합계 처리 //
               wf_tded01 := wf_basded + wf_Spuamt + wf_byang1 + wf_byang2 +
                            wf_oldded + wf_hndded + wf_womded + wf_chlded +
                            wf_sosded;

               // 특별공제 처리 //
               wf_insded := 0; wf_medlmt := 0; wf_medded := 0;
               wf_eduded := 0; wf_husded := 0; wf_gided1 := 0;
               wf_gided2 := 0; wf_gided3 := 0; wf_gided4 := 0;
               wf_giblmt := 0; wf_pyjded := 0; wf_perded := 0;
               wf_hhtaxd := 0; wf_carded := 0; wf_gcards := 0;
               wf_rrincs := 0; wf_stdamt := 0; wf_outtax := 0;
               wf_inctax := 0; wf_tded03 := 0; wf_redtax := 0;
               wf_restax := 0; wf_Trdtax := 0; wf_Trstax := 0;
               wf_Rrdtax := 0; wf_Rrstax := 0; wf_medtot := 0;
               wf_medtot := wr_sMedamt + wr_sOldmed + wr_sHmedin;

               for JJ := 0 to iRow - 1 do begin
                  // 기타보장성 보험료 (B010) //
                  if Taxcod_Array[JJ] = 'B010' Then begin
                     if wr_sEtcins > Lmtamt_Array[JJ] Then
                        wf_insded := wf_insded + Lmtamt_Array[JJ]
                     else
                        wf_insded := wf_insded + wr_sEtcins;
                  end;

                  // 장애인보장성 보험료 (B015) //
                  if Taxcod_Array[JJ] = 'B015' Then begin
                     if wr_sHndamt > Lmtamt_Array[JJ] Then
                        wf_insded := wf_insded + Lmtamt_Array[JJ]
                     else
                        wf_insded := wf_insded + wr_sEtcins;
                  end;

                  // 의료비공제 (B020) //
                  if Taxcod_Array[JJ] = 'B020' Then begin
                     wf_medlmt := Lmtamt_Array[JJ];
                     if wf_medtot > 0 Then begin
                        wf_medded := wf_totamt * (Stdrat_Array[JJ] / 100);
                        if (wf_medtot - wf_medded) > Lmtamt_Array[JJ] Then
                            wf_medded := Lmtamt_Array[JJ]
                        else if (wf_medtot - wf_medded) <= 0 Then
                                 wf_medded := 0
                             else if (wr_sMedamt - wf_medded) <= 0 Then
                                      wf_medded := wr_sOldmed + wr_sHmedin
                                  else
                                      wf_medded := (wr_sMedamt - wf_medded) +
                                                    wr_sOldmed + wr_sHmedin;
                     end;
                  end;

                  // 교육비공제 (B030) //
                  if Taxcod_Array[JJ] = 'B030' Then
                     wf_eduded := wr_sEdamt1 +wr_sEdamt2;

                  // 주택자금공제 (B040) //
                  if Taxcod_Array[JJ] = 'B040' Then begin
                     if (wr_sHsaves + wr_sHrepay) > 0 Then begin
                        wf_husded := wf_totamt * (Stdrat_Array[JJ] / 100);
                        if (wr_sHsaves + wr_sHrepay - wf_husded) > Lmtamt_Array[JJ] Then
                            wf_husded := Lmtamt_Array[JJ]
                        else if (wr_sHsaves + wr_sHrepay - wf_husded) <= 0 Then
                                 wf_husded := 0
                             else
                                 wf_husded := (wr_sHsaves + wr_sHrepay - wf_husded);
                     end;
                  end;

                  // 기부금공제 (B050) //
                  if Taxcod_Array[JJ] = 'B050' Then begin
                     wf_giblmt := wf_totamt * (Stdrat_Array[JJ] / 100);
                     if wr_sGibup1 > 0 Then begin
                        wf_gided1 := wf_totamt * (Stdrat_Array[JJ] / 100);
                        if wr_sGibup1 < wf_gided1 Then
                           wf_gided1 := wr_sGibup1;
                     end;
                     if wr_sGibup2 > 0 Then begin
                        wf_gided2 := wf_totamt * (Stdrat_Array[JJ] / 100);
                        if wr_sGibup2 < wf_gided2 Then
                           wf_gided2 := wr_sGibup2;
                     end;
                     if wr_sGibup3 > 0 Then begin
                        wf_gided3 := wf_totamt * (Stdrat_Array[JJ] / 100);
                        if wr_sGibup3 < wf_gided3 Then
                           wf_gided3 := wr_sGibup3;
                     end;
                     if wr_sGibup4 > 0 Then begin
                        wf_gided4 := wf_totamt * (Stdrat_Array[JJ] / 100);
                        if wr_sGibup4 < wf_gided4 Then
                           wf_gided4 := wr_sGibup4;
                     end;
                  end;
               end;

               // 특별공제 합계 //
               wf_tded02 := wf_insded + wf_medded + wf_eduded + wf_husded +
                            wf_gided1 + wf_gided2 + wf_gided3 + wf_gided4;

               // 표준공제 (B059) //
               for JJ := 0 to iRow - 1 do begin
                   if Taxcod_Array[JJ] = 'B059' Then begin
                      if (wf_tded01 + wf_tded02) < Stdamt_Array[JJ] Then
                          wf_pyjded := Stdamt_Array[JJ];
                   end;
               end;

               // 기타소득공제 //
               for JJ := 0 to iRow - 1 do begin
                   // 연금보험료공제 (B060) //
                   if Taxcod_Array[JJ] = 'B060' Then begin
                      wf_perded := wf_totamt * (Stdrat_Array[JJ] / 100);
                      if wr_sComamt < wf_perded Then
                         wf_perded := wr_sComamt;
                   end;

                   // 개인연금보험료공제 (B061) //
                   if Taxcod_Array[JJ] = 'B061' Then begin
                      wf_hhtaxd := wf_totamt * (Stdrat_Array[JJ] / 100);
                      if (wr_sPeramt - wf_hhtaxd) < Stdamt_Array[JJ] Then
                          wf_hhtaxd := Stdamt_Array[JJ]
                      else if (wr_sPeramt - wf_hhtaxd) <= 0 Then
                               wf_hhtaxd := 0
                           else
                               wf_hhtaxd := wr_sPeramt - wf_hhtaxd;
                   end;

                   // 신용카드공제 (B090) //
                   if Taxcod_Array[JJ] = 'B090' Then begin
                      wf_gcards := Stdamt_Array[JJ];
                      wf_carded := wf_totamt * (Stdrat_Array[JJ] / 100);
                      if (wr_sDcards + wr_sGcards + wr_sGycamt) < Stdamt_Array[JJ] Then
                          wf_carded := Stdamt_Array[JJ]
                      else if (wr_sDcards + wr_sGcards + wr_sGycamt - wf_carded) <= 0 Then
                               wf_carded := 0
                           else
                               wf_carded := wr_sDcards + wr_sGcards + wr_sGycamt - wf_carded;
                   end;
               end;

               // 차감소득공제금액 //
               wf_rrincs := wf_rinamt - wf_tded01 - wf_tded02 - wf_perded;

               // 종합소득과세표준 //
               wf_stdamt := wf_rrincs - wf_pyjded - wf_hhtaxd - wf_carded;

               // 과세표준 검색 및 산출세액 산정 //
               PDSS041T := HPDSS041T.Create;
               iRowNum  := PDSS041T.PDSS041T_S2(cb_year.Text,
                                                'Y',
                                                FloatToStr(wf_stdamt));
               if iRowNum > 0 Then
                  wf_outtax := (wf_payamt + wf_sanamt- wf_nonamt) *
                               (StrToFloat(PDSS041T.sTaxrat) / 100) -
                                StrToFloat(PDSS041T.sNujamt);
               PDSS041T.Free;

               // 근로소득 및 결정세액 //
               if wf_outtax > 0 Then begin
                  for JJ := 0 to iRow - 1 do begin
                      // 근로소득공제 (C010) //
                      if Taxcod_Array[JJ] = 'C010' Then begin
                         // 50만원 이하 전액공제 //
                         if (0                <= wf_outtax) and
                            (Stdamt_Array[JJ] >= wf_outtax) Then
                             wf_inctax := wf_outtax * (Stdrat_Array[JJ] / 100)
                         else
                             wf_inctax := wf_outtax * (Taxrt1_Array[JJ] / 100);

                         wf_inctax := wf_outtax - wf_inctax;

                         if wf_inctax > Lmtamt_Array[JJ] Then
                            wf_inctax := Lmtamt_Array[JJ];
                      end;
                  end;

                  // 결정세액 // wf_jumamt
                  wf_redtax := wf_outtax - wf_inctax;
                  wf_restax := (wf_outtax - wf_inctax) * 0.1;

                  // 차감환급세액 //
                  if (wf_sRedtax + wf_susamt) > wf_redtax Then begin
                      wf_Rrdtax := (wf_sRedtax + wf_susamt) - wf_redtax;
                      wf_Rrstax := wf_Rrdtax * 0.1;
                      if wf_Rrdtax < 0 Then begin
                         wf_Rrdtax := wf_sRedtax + wf_susamt;
                         wf_Rrstax := wf_sRestax + wf_jumamt;
                      end;
                      end
                  else begin
                     // 차감징수세액 //
                      wf_Trdtax := wf_redtax - (wf_sRedtax + wf_susamt);
                      wf_Trstax := wf_Trdtax * 0.1;
                  end;
               end;

               // 세액합계 //
               wf_tded03 := wf_tded03 + wf_inctax;

               // 정산자료생성 //
               PDSS500T := HPDSS500T.Create;
               iResult  := PDSS500T.PDSS500T_I1(pub_Locate,
                                                cb_year.Text,
                                                cb_gubuns.ColumnItems[cb_gubuns.ItemIndex,0],
                                                PDSS110T.sSempno[II],
                                                PDSS110T.sDeptcd[II],
                                                PDSS110T.sResnos[II],
                                                PDSS110T.sKrname[II],
                                                PDSS110T.sJikgub[II],
                                                PDSS110T.sHobong[II],
                                                ws_Deptnm,
                                                PDSS110T.sMangbn[II],
                                                '',
                                                '',
                                                PDSS110T.sZipcod[II],
                                                PDSS110T.sAddrs1[II],
                                                PDSS110T.sAddrs2[II],
                                                ws_sLzipcd,
                                                ws_sLaddr1,
                                                ws_sLaddr2,
                                                ws_sSaupno,
                                                ws_sComnme,
                                                ws_sComown,
                                                ws_sCompno,
                                                ws_sComadr,
                                                ws_sTaxnos,
                                                ws_sTaxnme,
                                                ws_sRestyp,
                                                ws_regtyp,
                                                cb_year.Text + '0101',
                                                cb_year.Text + '1231',
                                                ws_sJongyn,
                                                PDSS110T.sInpdat[II],
                                                FloatToStr(wf_totamt),                 // 근로소득수입금액';
                                                FloatToStr(wf_payamt - wf_nonamt),     // 급여총액';
                                                FloatToStr(wf_sanamt),                 // 상여총액';
                                                '0',                                   // 인정급여총액';
                                                '0',                                   // 인정상여총액';
                                                FloatToStr(wf_nonamt),                 // 총액미포함수당';
                                                FloatToStr(wf_Incded),                 // 근로소득공제';
                                                FloatToStr(wf_rinamt),                 // 근로소득금액';
                                                FloatToStr(wf_basded),                 // 본인인공제';
                                                ws_sSptype,                            // 배우자유무';
                                                FloatToStr(wf_spuamt),                 // 배우자공제';
                                                FloatToStr(wr_sByang1),                // 부양가족수(20세이하)';
                                                FloatToStr(wr_sByang2),                // 부양가족수(60세이하)';
                                                FloatToStr(wf_byang1 + wf_byang2),     // 부양가족공제';
                                                FloatToStr(wr_sOldnum),                // 경로우대자수';
                                                FloatToStr(wf_oldded),                 // 경로우대공제';
                                                FloatToStr(wr_sHndnum),                // 장애자수';
                                                FloatToStr(wf_hndded),                 // 장애자공제';
                                                ws_sWotype,                            // 부녀자세대주';
                                                FloatToStr(wf_womded),                 // 부녀자세대공제';
                                                FloatToStr(wr_sChilds),                // 양육자녀수';
                                                FloatToStr(wf_chlded),                 // 양육자녀공제';
                                                FloatToStr(wf_sosded),                 // 소수공제추가공제';
                                                FloatToStr(wf_tded01),                 // 인적공제합계';
                                                FloatToStr(wr_sEtcins),                // 보장성보험료계';
                                                FloatToStr(wr_sHndamt),                // 장애인전용보정성보험';
                                                FloatToStr(wf_insded),                 // 보험료공제';
                                                FloatToStr(wr_sGoyamt),                // 고용보험료';
                                                FloatToStr(wr_sMedins),                // 의료보험료';
                                                FloatToStr(wr_sMedamt),                // 일반의료비';
                                                FloatToStr(wr_sOldmed),                // 경로의료비';
                                                FloatToStr(wr_sHmedin),                // 장애재활의료비';
                                                FloatToStr(wf_medded),                 // 의료비공제';
                                                FloatToStr(wf_medlmt),                 // 의료비한도액';
                                                FloatToStr(wr_sEdamt1),                // 본인교육비';
                                                FloatToStr(wr_sEdamt2),                // 가족교육비';
                                                FloatToStr(wf_eduded),                 // 교육비공제';
                                                FloatToStr(wr_sHsaves),                // 주택자금저축불입액';
                                                FloatToStr(wr_sHrepay),                // 주택차입금원리금상환액';
                                                FloatToStr(wf_husded),                 // 주택자금공제';
                                                FloatToStr(wr_sGibup1),                // 법정기부금';
                                                FloatToStr(wr_sGibup2),                // 지정기부금';
                                                FloatToStr(wr_sGibup3),                // 지정사립기부금';
                                                FloatToStr(wr_sGibup4),                // 특례기부금';
                                                FloatToStr(wf_gided1),                 // 법정기부금공제';
                                                FloatToStr(wf_gided2),                 // 지정기부금공제';
                                                FloatToStr(wf_gided3),                 // 지정사립기부금공제';
                                                FloatToStr(wf_gided4),                 // 특례기부금공제';
                                                FloatToStr(wf_giblmt),                 // 지정기부금한도액';
                                                FloatToStr(wf_tded02),                 // 특별공제합계';
                                                FloatToStr(wf_pyjded),                 // 표준공제';
                                                FloatToStr(wf_rrincs),                 // 차감소득공제';
                                                FloatToStr(wr_sComamt+wr_sPeramt),     // 연금보험료';
                                                FloatToStr(wf_perded),                 // 연금보험료공제';
                                                '0',                                   // 현장기술인력공제';
                                                FloatToStr(wr_sVended),                // 창업투자조함금액';
                                                '0',                                   // 창업투자소득공제';
                          FloatToStr(wr_sDcards+wr_sGcards+wr_sGycamt),                // 신용카드사용액';
                                                FloatToStr(wf_gcards),                 // 신용카드한도액';
                                                FloatToStr(wf_carded),                 // 신용카드공제';
                                                FloatToStr(wf_stdamt),                 // 과세표준금액';
                                                FloatToStr(wf_outtax),                 // 산출세액';
                                                FloatToStr(wf_inctax),                 // 근로소득세액공제';
                                                '0',                                   // 재형저축금';
                                                '0',                                   // 재형저축세액공제';
                                                FloatToStr(wr_sHusamt),                // 주택차입금이자액';
                                                '0',                                   // 주택자금차입금이자공제';
                                                FloatToStr(wr_sHgum24 + wr_sLstamt),   // 근로자주식저축납입금';
                                                '0',                                   // 근로자주식저축납입공제';
                                                FloatToStr(wr_sForinc),                // 국외원천소득금액';
                                                FloatToStr(wr_sFortax),                // 외국납부세액';
                                                '0',                                   // 외국납부세액공제';
                                                FloatToStr(wr_sSodgam),                // 소득세감면세액';
                                                FloatToStr(wr_sJodgam),                // 조감법감면세액';
                                                FloatToStr(wr_sRedtax),                // 감면세액';
                                                FloatToStr(wf_tded03),                 // 세액공제합계';
                                                FloatToStr(wf_redtax),                 // 결정소득세';
                                                FloatToStr(wf_restax),                 // 결정주민세';
                                                '0',                                   // 결정농특세';
                                                FloatToStr(wf_sRedtax),                // 전근무지소득세';
                                                FloatToStr(wf_sRestax),                // 전근무지주민세';
                                                FloatToStr(wf_sNontax),                // 전근무지농특세';
                                                FloatToStr(wf_susamt),                 // 현징수소득세';
                                                FloatToStr(wf_jumamt),                 // 현징수주민세';
                                                '0',                                   // 현징수농특세';
                                                FloatToStr(wf_Trdtax),                 // 차감징수소득세';
                                                FloatToStr(wf_Trstax),                 // 차감징수주민세';
                                                '0',                                   // 차감징수농특세';
                                                FloatToStr(wf_Rrdtax),                 // 차감환급소득세';
                                                FloatToStr(wf_Rrstax),                 // 차감환급주민세';
                                                '0',                                   // 차감환급농특세';
                                                FloatToStr(wf_sNotax1),                // 시급제비과세(연장/야간)전근무지포함';
                                                FloatToStr(wf_nonamt + wf_sNotax3),    // 기타비과세전근무지포함';
                                                '0',                                   // 해외근로자비과세';
                                                FloatToStr(wf_sPaytot),                // 전근무지급여';
                                                FloatToStr(wf_sBontot),                // 전근무지상여';
                                                FloatToStr(wf_sApptot),                // 전근무지인정상여';
                                                '0',                                   // 최근급여총액';
                                                '0',                                   // 재정산고용보험공제액';
                                                '0',                                   // 재정산재형기금공제액';
                                                FormatDateTime('YYYYMMDD HHMMSS',Now));
               if iResult < 0 then begin
                  PDSS500T.Free; pub_tables := ' PDSS500T INSERT ERROR';
                  StatusBar1.SimpleText := '▶ 자료 저장 에러입니다...(PDSS500T INSERT)';
                  ErrorMsgBox_Show;
                  Exit;
               end;
               PDSS500T.Free;

               Inc(KK);
            end;
            Gauge1.Progress := II;
        end;
        PDSS110T.Free;
        Gauge1.Progress := 0;
   *)
   Statusbar1.SimpleText := '▶ ' + IntToStr(KK) + ' 건이 생성 되었습니다...[정산정산작업]';
   Screen.Cursor := crDefault;
end;

procedure TGB5460S.sBitBtn4Click(Sender: TObject);
begin
   Close;
end;

function TGB5460S.GridRowCount_Return: Integer;
var
   iResult, nRow: Integer;
begin
   iResult := 0;
   for nRow := 1 to sg_Grid.RowCount - 1 do
   begin
      if Trim(sg_Grid.Cells[1, nRow]) <> '' then
         INC(iResult);
   end;
   Result := iResult;
end;

procedure TGB5460S.sBitBtn1Click(Sender: TObject);
var
   II, KK, JJ, iResult: Integer;
   s_id,s_s,s_f: string;
   wf_rdtax1, wf_rdtax2: Real;
   a_id, a_nm, a_deptnm, a_jobtypenm, a_Posrk_nm, a_Pystep: Variant;
   a_pytsum, a_bns, a_netincom, a_gatax_c, a_res_tax: Variant;
begin
 s_s:= DateToStr2(dtp_DT2.Date);
 s_f:=IntToStr(StrToInt(Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4))-1) ;
//현시점과 연말정산 일자가 같거나 현시점과 작년12월인 연말정산 자료는 정산가능함
 if  ( Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4) =  Copy(Trim(DateToStr2(dtp_Adj_Dt.Date)), 1, 4))
        or ( IntToStr(StrToInt(Copy(Trim(DateToStr2(dtp_DT2.Date)), 1, 4))-1)+'12' =
             Copy(Trim(DateToStr2(dtp_Adj_Dt.Date)), 1, 6 ) )  then

    begin
    sBitBtn2.Enabled :=true ;
    end
 else
    begin
    if  (GetUserIP = '172.22.1.6') or (s_Userid ='D0020') then
     begin
     sBitBtn2.Enabled :=true ;
     end
    else
     begin
     sBitBtn2.Enabled :=false ;
     showmessage('연말 정산기간이 지났습니다!');
     end;
    end ;

//조회하는 현 시점을 기준으로 현재 연도와 직전년의 12월31일자 자료만 정산 되도록한다.


   Screen.Cursor := crHourGlass;
   Statusbar1.SimpleText := '';
   Statusbar1.Update;
   Gauge1.Progress := 0;

   sg_Grid_Clear_Pro;

   s_id := Trim(ed_id.Text);
   ws_deptcd := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0] + '%';
   if ws_deptcd = '999%' then
      ws_deptcd := '';
   ws_jobtype := cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 0];
   if ws_jobtype = '0' then
      ws_jobtype := '';

   iResult := Select_gbyradjt_Person_List(
      DateToStr2(dtp_Adj_Dt.Date),
{//2010.02.05   2008년 연말정산까지 사용본 연도가 아닌날짜  -신정선선생님확인
  //    Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4),
}
      ws_deptcd,
      ws_jobtype,
      s_id,
      a_id,
      a_nm,
      a_deptnm,
      a_jobtypenm,
      a_Posrk_nm,
      a_Pystep,
      a_pytsum,
      a_bns,
      a_netincom,
      a_gatax_c,
      a_res_tax);

   if iResult <= 0 then
   begin
      sg_Grid.Cells[11, 1] := '--';
      StatusBar1.SimpleText := '▶ 조회할 자료가 없습니다...';
      Screen.Cursor := crDefault;
      Exit;
   end;

   ne_10.Value := StrToFloat(IntToStr(iResult));
   sg_Grid.RowCount := iResult + 1;
   if iResult > 0 then
   begin
      sg_Grid.BeginUpdate;
      KK := 1;
      JJ := 0;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := iResult - 1;
      for II := 0 to iResult - 1 do
      begin
         with sg_Grid do
         begin
            Cells[00, KK] := IntToStr(II + 1);
            Cells[01, KK] := a_deptnm[II];
            Cells[02, KK] := a_id[II];
            Cells[03, KK] := a_nm[II];
            Cells[04, KK] := a_jobtypenm[II];
            Cells[05, KK] := a_posrk_nm[II] + '/' + a_pystep[II];
            Cells[06, KK] := FormatFloat('###,##0', a_pytsum[II]);
            Cells[07, KK] := FormatFloat('###,##0', a_bns[II]);
            Cells[08, KK] := FormatFloat('###,##0', a_netincom[II]);
            Cells[09, KK] := FormatFloat('###,##0', a_gatax_c[II]);
            Cells[10, KK] := FormatFloat('###,##0', a_res_tax[II]);
            Inc(KK);
            Gauge1.Progress := Gauge1.Progress + 1;
         end;
      end;
      sg_Grid.EndUpdate;
   end;
   ne_11.Value := sg_Grid.ColumnSum(6, 1, sg_Grid.RowCount - 1);
   ne_12.Value := sg_Grid.ColumnSum(7, 1, sg_Grid.RowCount - 1);
   ne_13.Value := sg_Grid.ColumnSum(8, 1, sg_Grid.RowCount - 1);
   ne_14.Value := sg_Grid.ColumnSum(9, 1, sg_Grid.RowCount - 1);
   ne_15.Value := sg_Grid.ColumnSum(10, 1, sg_Grid.RowCount - 1);

   Statusbar1.SimpleText := '▶ 정산자료가 조회 되었습니다...';
   Gauge1.Progress := 0;
   Screen.Cursor := crDefault;
end;

procedure TGB5460S.ed_idKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Trim(ed_id.Text) = '' then
         exit;
      try
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GAINSAMT ');
            Sql.Add(' WHERE (NM LIKE ' + '''' + Trim(ed_id.Text) + '%'' ');
            Sql.Add('   OR   ID LIKE ' + '''' + Trim(ed_id.Text) + '%'') ');
            Open;
         end;
      finally
      end;

      if GB1112S.CDSetnm.IsEmpty then
      begin
         ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
            '인사마스터에 없습니다 !');
         GB1112S.Free;
         Exit;
      end;
      if GB1112S.CDSetnm.RecordCount = 1 then
      begin
         ed_id.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         ed_name.Text := GB1112S.CDSetnmNM.Value;
      end
      else
      begin
         //동명이인이 있을 경우 화면을 띄운다
         if GB1112S.ShowModal = mrOk then
         begin
            ed_id.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
            ed_name.Text := GB1112S.CDSetnmNM.Value;
         end;
      end;
      GB1112S.Free;
      sBitBtn1Click(nil);
   end;
end;

procedure TGB5460S.sBitBtn2Click(Sender: TObject);
var
   ITEM_LIST: TStringList;
   nRow, rc: integer;
   iadj_cls, iadj_dt, iid_wk,icheck1,icheck2: string;
   Cnt: Integer;
   gJobtype, ROW_CNT: string;
begin
   ITEM_LIST := TStringList.Create;
   {처리대상 직종 판단-mUtils.pas}
   gJobtype := cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 0];
   if gJobtype = '0' then
      gJobtype := '';

   Cnt := 0;

   icheck1 := '0';
   icheck2 := '0';
   if chkadjmtyear.Checked then   icheck1 := '1';
   if chknextYear.Checked then    icheck2 := '1';

   ITEM_LIST.Clear;
   ListBox1.Items.Clear;
   if Trim(sg_Grid.Cells[2, 1]) = '' then
      Exit;
   for nRow := 1 to sg_Grid.RowCount - 1 do
   begin
      ITEM_LIST.Add(Trim(sg_Grid.Cells[2, nRow]));
      Inc(Cnt);
   end;

   ROW_CNT := IntToStr(Cnt);

   iadj_dt := DateToStr2(dtp_Adj_Dt.Date);
   iid_wk := s_UserId; //작업자 개인번호 등록 요!!!!!

   if MessageDlg(iadj_dt + ' ' + cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 1] +
      '조건으로 ' + #13 +
      '전체 근로소득 정산을 계산하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      GASPLHS := TGASPLHS.Create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 정산 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      ListBox1.Clear;
  ///2009.11.02    if Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4) < '2010' then 별의없다고 해서 그냥 년도를 늘렸음-김군한테확인
      if Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4) < '2030' then
      begin
          rc := gby_calc01_proc_2005(
             iadj_dt,
             gJobtype,
             ROW_CNT, // 처리할 개인번호 갯수
             ITEM_LIST, // 처리할 개인번호 배열
             iid_wk,
             icheck1,  //정산연도 효도휴가비 적용
             icheck2,  //정산연도 효도휴가비 적용
             Gauge1);
      end
      else
      begin
          rc := gby_calc01_proc_2008(
             iadj_dt,
             gJobtype,
             ROW_CNT, // 처리할 개인번호 갯수
             ITEM_LIST, // 처리할 개인번호 배열
             iid_wk,
             icheck1,  //정산연도 효도휴가비 적용
             icheck2,  //정산연도 효도휴가비 적용
             Gauge1);
      end;

   finally
      GASPLHS.Hide;
      GASPLHS.Free;
      Gauge1.Progress := 0;
      ITEM_LIST.Destroy;
   end;
   if rc <> 0 then
      ShowMessage('근로소득 정산이 NO 완료되었습니다.')
   else
      showmessage('근로소득 정산이 완료되었습니다.');
end;

procedure TGB5460S.sg_GridDblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB54401S = nil then
      begin
         GB54401S := TGB54401S.Create(Application);
         GB54401S.ed_Id.Text := Trim(sg_Grid.Cells[2, sg_Grid.Row]);
         GB54401S.dtp_Adj_Dt.Date := dtp_Adj_Dt.Date;
         GB54401S.bbt_QueryClick(nil);
         GB54401S.Show;
      end
      else
      begin
         GB54401S.WindowState := wsNormal;
         GB54401S.ed_Id.Text := Trim(sg_Grid.Cells[2, sg_Grid.Row]);
         GB54401S.dtp_Adj_Dt.Date := dtp_Adj_Dt.Date;
         GB54401S.bbt_QueryClick(nil);
         GB54401S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB5460S.sBitBtn3Click(Sender: TObject);
var
   nRow: Integer;
begin
   if sg_Grid.RowCount > 1 then
   begin
      sg_Grid.RemoveRows(sg_Grid.Row, 1);
      for nRow := 1 to sg_Grid.RowCount - 1 do
      begin
         sg_Grid.Cells[0, nRow] := IntToStr(nRow);
      end;
      ne_10.Value := sg_Grid.RowCount - 1;
      ne_11.Value := sg_Grid.ColumnSum(6, 1, sg_Grid.RowCount - 1);
      ne_12.Value := sg_Grid.ColumnSum(7, 1, sg_Grid.RowCount - 1);
      ne_13.Value := sg_Grid.ColumnSum(8, 1, sg_Grid.RowCount - 1);
      ne_14.Value := sg_Grid.ColumnSum(9, 1, sg_Grid.RowCount - 1);
      ne_15.Value := sg_Grid.ColumnSum(10, 1, sg_Grid.RowCount - 1);
   end;
end;

procedure TGB5460S.sg_GridClickSort(Sender: TObject; ACol: Integer);
var
  nRow : Integer;
begin
  for nRow := 1 to sg_Grid.RowCount - 1 do
  begin
    sg_Grid.Cells[0,nRow] := IntToStr(nRow);
  end;
end;


end.

