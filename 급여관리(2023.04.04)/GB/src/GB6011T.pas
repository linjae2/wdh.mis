unit GB6011T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   ComCtrls,
   StdCtrls,
   AdvCombo,
   ColCombo,
   Buttons,
   ExtCtrls,
   ImgList,
   NumEdit,
   Gauges,
   Grids,
   BaseGrid,
   AdvGrid,
   GradRoundBtn,
   //sButtonControl, sCustomButton,
   DB,
   ADODB,
   Menus,
   //AdvGridExcel,
   Math, sButtonControl, sCustomButton, AdvObj; //, sBitBtn;

const
   TVAC_BASE_MN = 400000;                         //* 효도휴가비의 기준금액 = 400,000원    */
   TVAC_BASE_MN4 = 300000;                        //* 효도휴가비의 기준금액 = 400,000원    */

type
   TGB6011S = class(TForm)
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
      CQuery: TADOQuery;
      sBitBtn6: TsBitBtn;
      Svdlg_File: TSaveDialog;
      DQuery: TADOQuery;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      sBitBtn7: TsBitBtn;
      sBitBtn8: TsBitBtn;
      AllDelete: TCheckBox;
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
      procedure sBitBtn3Click(Sender: TObject);
      procedure sg_GridClickSort(Sender: TObject; ACol: Integer);
      procedure sBitBtn2Click(Sender: TObject);
      procedure sBitBtn6Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure sBitBtn7Click(Sender: TObject);
      procedure sg_GridCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure sg_GridGetDisplText(Sender: TObject; ACol, ARow: Integer;
         var Value: string);

   private
      iRow: LongInt;

      n_PytSum, n_bns_sum: Double;
      n_RET_LAW, n_RET_LAW2: Double;              //퇴직요율
      s_HALF_DATE: string;
      {
            nDWork_TMonth := 0; //단수총개월수
            nDWork_Month := 0; //단수월수
            nDWork_Year := 0; //단수년수

            nNWork_TMonth := 0; //누진총개월수
            nNWork_Month := 0; //누진월수
            nNWork_Year := 0; //누진연수

            nTWork_TMonth := 0; //총근로개월수
            nTWork_Month := 0; //근로월수
            nTWork_Year := 0; //근로연수
      }
      nDWork_TMonth: Integer;
      nDWork_Month: Integer;
      nDWork_Year: Integer;

      nNWork_TMonth: Integer;
      nNWork_Month: Integer;
      nNWork_Year: Integer;

      nTWork_TMonth: Integer;
      nTWork_Month: Integer;
      nTWork_Year: Integer;

      nSWork_TMonth: Integer;
      nSWork_Month: Integer;
      nSWork_Year: Integer;

      procedure GridTitlle_Setting;
      procedure sg_Grid_Clear_Pro;
      function GridRowCount_Return: Integer;
      function Select_DetailData_Pytsum(sid, adjmt_dt: string): Integer;
      function Select_DetailData_Bnssum(sid, sYear: string): Integer;
      function Max_Pydt(sid, sYear: string): string; ///급여 최종일자
      function Average_Bnssum(sid, sYear: string): double;
      function Average_Bnssum1(sid, adjmt_dt: string): double;
      //        function Average_Bnssum_Calc(sid, sjobtype, adjmt_dt: string): double; //상여계산..
      function Average_Bnssum_Calc(sid, sjobtype, adjmt_dt: string): double; //상여계산..
      function Average_pytsum(sid, adjmt_dt: string): double;
      function Average_pytsum1(sid, sjobtype, adjmt_dt: string): double;
      function MaxDatail_YYYYMM(sid, adjmt_dt: string): string;
      procedure CDDataSet_GB6011R_Procedure(ID, ADJMT: string);
      procedure CDDataSet_GB6011R_CDSet1_Open_Procedure(ID, ADJMT: string);
      procedure fn_get_in_ret(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
      procedure fn_get_ret_Calc(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
      function Get_Retlwt(nWork_Year: string): Double;
      procedure Get_Retlwt_Calc(nWork_Year, nWork_Month: string);
      function Insert_gbbremnct(
         aID: string;
         aADJMT_DT: string;
         aJOBTYPE_CD: string;
         aNM: string;
         aSSN: string;
         aJOBTYPE1_CD: string;
         aPOSRK_CD: string;
         aCOST_UNT_CD: string;
         aPYSTEP: string;
         aIN_HOSPI_DT: string;
         aRET_DT: string;
         aMID_RET_DT: string;
         aMID_RET_DT2: string;
         aACCU_RET_M1_YR: string;
         aACCU_RET_M1_MON: string;
         aACCU_RET_M2_YR: string;
         aACCU_RET_M2_MON: string;
         aACCU_RET_M3_YR: string;
         aACCU_RET_M3_MON: string;
         aACCU_MON: string): integer;             ///급여 최종일자
      function Select_gainsamt_Person_List(
         ws_id: string;
         ws_deptcd: string;
         ws_jobtype: string;
         var aid: Variant;
         var anm: Variant;
         var assn: Variant;
         var adept_nm: Variant;
         var ajobtype_nm: Variant;
         var aposrk_nm: Variant;
         var apy_step: Variant;
         var a_indte: Variant;
         var a_retdte: Variant;
         var a_Work: Variant;
         var a_med1: Variant;
         var a_med2: Variant): Integer;
      function Select_gbremnmt_List(
         ws_id: string;
         ws_deptcd: string;
         ws_jobtype: string;
         var aid: Variant;
         var anm: Variant;
         var assn: Variant;
         var adept_nm: Variant;
         var ajobtype_nm: Variant;
         var aposrk_nm: Variant;
         var apy_step: Variant;
         var a_indte: Variant;
         var a_retdte: Variant;
         var a_Work: Variant;
         var a_acc_m1_yr: Variant;
         var a_acc_m1_mon: Variant;
         var a_acc_m2_yr: Variant;
         var a_acc_m2_mon: Variant;
         var a_acc_m3_yr: Variant;
         var a_acc_m3_mon: Variant;
         var acc_mon: Variant;
         var apay_sum: Variant;
         var abns_sum: Variant;
         var amed1: Variant;
         var amed2: Variant): Integer;

      { Private declarations }
   public
      { Public declarations }
   end;

var
   GB6011S: TGB6011S;

implementation

uses mUtils,
   comfunc,
   GBDMT,
   GASPLHT,
   GB1112T,
   GB6011B
, DebugPrint, uLoggerConst, uLogger;

{$R *.dfm}

procedure TGB6011S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB6011S := nil;
   Action := caFree;
end;

procedure TGB6011S.FormShow(Sender: TObject);
var
   II, iResult: LongInt;
   aDept_cd, aDept_nm: Variant;
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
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
      Strings.Add('교수직');
   end;
   with cb_gubuns.ComboItems.Add do
   begin
      Strings.Add('4');
      Strings.Add('단시간');
   end;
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
   GridTitlle_Setting;
end;

procedure TGB6011S.GridTitlle_Setting;
begin
   with sg_Grid do
   begin
      RowCount := 5;
      ColCount := 35;
      FixedCols := 3;
      FixedRows := 2;

      sg_Grid.MergeCells(0, 0, 1, 2);
      sg_Grid.MergeCells(1, 0, 1, 2);
      sg_Grid.MergeCells(2, 0, 1, 2);
      sg_Grid.MergeCells(3, 0, 1, 2);
      sg_Grid.MergeCells(4, 0, 1, 2);
      sg_Grid.MergeCells(5, 0, 1, 2);
      sg_Grid.MergeCells(6, 0, 1, 2);
      sg_Grid.MergeCells(7, 0, 1, 2);
      sg_Grid.MergeCells(8, 0, 1, 2);
      sg_Grid.MergeCells(9, 0, 1, 2);

      sg_Grid.MergeCells(13, 0, 1, 2);
      sg_Grid.MergeCells(14, 0, 1, 2);

      sg_Grid.MergeCells(15, 0, 1, 2);
      //sg_Grid.MergeCells(16, 0, 1, 2);
      //sg_Grid.MergeCells(17, 0, 1, 2);

      sg_Grid.MergeCells(18, 0, 1, 2);
      sg_Grid.MergeCells(19, 0, 1, 2);
      sg_Grid.MergeCells(25, 0, 1, 2);
      sg_Grid.MergeCells(26, 0, 1, 2);
      //sg_Grid.MergeCells(32, 0, 1, 2);
      sg_Grid.MergeCells(33, 0, 1, 2);
      sg_Grid.MergeCells(34, 0, 1, 2);

      sg_Grid.Cells[0, 0] := '순번';
      sg_Grid.Cells[1, 0] := '개인번호';
      sg_Grid.Cells[2, 0] := '성명';
      sg_Grid.Cells[3, 0] := '소속';
      sg_Grid.Cells[4, 0] := '직종';
      sg_Grid.Cells[5, 0] := '직급';
      sg_Grid.Cells[6, 0] := '호봉';
      sg_Grid.Cells[7, 0] := '입사일자';
      sg_Grid.Cells[8, 0] := '중간정산1';
      sg_Grid.Cells[9, 0] := '중간정산2';
      sg_Grid.Cells[10, 0] := '퇴 직 금';
      sg_Grid.Cells[10, 1] := '적용일자';
      sg_Grid.Cells[11, 0] := '휴직';
      sg_Grid.Cells[11, 1] := '기간';
      sg_Grid.Cells[12, 0] := '근무';
      sg_Grid.Cells[12, 1] := '년수';

      sg_Grid.Cells[13, 0] := '평균 급여';
      sg_Grid.Cells[14, 0] := '평균 상여';

      sg_Grid.Cells[15, 0] := '평균 임금';

      sg_Grid.Cells[16, 0] := '근속년';
      sg_Grid.Cells[16, 1] := '(단수)';

      sg_Grid.Cells[17, 0] := '근속월';
      sg_Grid.Cells[17, 1] := '(단수)';

      //sg_Grid.Cells[16, 0] := '단  수';
      //sg_Grid.Cells[16, 1] := '반올림';

      //sg_Grid.Cells[16, 0] := '연  산';
      sg_Grid.Cells[18, 0] := '단수월';

      sg_Grid.Cells[19, 0] := '단수퇴직금액';
      sg_Grid.Cells[20, 0] := '근속년';
      sg_Grid.Cells[20, 1] := '(누진)';
      sg_Grid.Cells[21, 0] := '근속월';
      sg_Grid.Cells[21, 1] := '(누진)';
      sg_Grid.Cells[22, 0] := '년누';
      sg_Grid.Cells[22, 1] := '진율';
      sg_Grid.Cells[23, 0] := '월누';
      sg_Grid.Cells[23, 1] := '진율';
      sg_Grid.Cells[24, 0] := '누  진';
      sg_Grid.Cells[24, 1] := '개월수';
      sg_Grid.Cells[25, 0] := '누진퇴직금액';
      sg_Grid.Cells[26, 0] := '퇴직급합계';
      sg_Grid.Cells[27, 0] := '수  당';
      sg_Grid.Cells[27, 1] := '적용일';
      sg_Grid.Cells[28, 0] := '휴직';
      sg_Grid.Cells[28, 1] := '기간';
      sg_Grid.Cells[29, 0] := '수당근';
      sg_Grid.Cells[29, 1] := '속년수';
      sg_Grid.Cells[30, 0] := '수당근';
      sg_Grid.Cells[30, 1] := '속월수';
      sg_Grid.Cells[31, 0] := '수  당';
      sg_Grid.Cells[31, 1] := '개월수';
      sg_Grid.Cells[32, 0] := '퇴직수당';
      sg_Grid.Cells[32, 1] := '계산금';
      sg_Grid.Cells[33, 0] := '퇴직수당';
      sg_Grid.Cells[34, 0] := '퇴직충당금';
   end;

   AutoSizeGridSync(sg_grid);

end;

procedure TGB6011S.sg_Grid_Clear_Pro;
var
   I, II: Integer;
begin
   with sg_Grid do
   begin
      for I := 0 to ColCount - 1 do
      begin
         for II := 2 to RowCount - 1 do
         begin
            Cells[I, II] := '';
         end;
      end;
      RowCount := 3;
   end;
end;

procedure TGB6011S.sg_GridGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   with sg_Grid do
   begin
      case ACol of
         13, 14, 15, 19, 25, 26, 32, 33, 34: HAlign := taRightJustify;
      else
         HAlign := taCenter;
      end;
   end;
end;

procedure TGB6011S.sg_GridDrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
var
   clPrevColor: TColor;
begin
   if (ARow <= 1) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
   {
      if sg_Grid.Cells[11, ARow] = '--' then
      begin
         clPrevColor := TDrawGrid(Sender).Canvas.Pen.Color;
         TDrawGrid(Sender).Canvas.Pen.Color := clSilver;
         TDrawGrid(Sender).Canvas.MoveTo(Rect.Left, Rect.Bottom - 1);
         TDrawGrid(Sender).Canvas.LineTo(Rect.Right, Rect.Bottom - 1);
         TDrawGrid(Sender).Canvas.Pen.Color := clPrevColor;
      end;
   }
end;

procedure TGB6011S.bbt_Update1Click(Sender: TObject);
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
   Statusbar1.SimpleText := '▶ ' + IntToStr(KK) + ' 건이 생성 되었습니다...[정산정산작업]';
   Screen.Cursor := crDefault;
end;

procedure TGB6011S.sBitBtn4Click(Sender: TObject);
begin
   Close;
end;

function TGB6011S.GridRowCount_Return: Integer;
var
   iResult, nRow: Integer;
begin
   iResult := 0;
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      if Trim(sg_Grid.Cells[1, nRow]) <> '' then
         INC(iResult);
   end;
   Result := iResult;
end;

procedure TGB6011S.sBitBtn1Click(Sender: TObject);
var
   II, KK, JJ, LL, iResult: Integer;
   s_id, ws_jobtype, ws_deptcd, ws_Date: string;
   n_Temp01, n_Temp02, n_Temp03, n_Temp04, n_Temp05: Double;
   a_id, a_nm, a_ssn, a_deptnm, a_jobtypenm, a_Posrk_nm, a_Pystep: Variant;
   a_indte, a_retdte, a_WorkYear, a_med1, a_med2: Variant;
begin
   try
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

      iResult := Select_gainsamt_Person_List(
         s_id,
         ws_deptcd,
         ws_jobtype,
         a_id,
         a_nm,
         a_ssn,
         a_deptnm,
         a_jobtypenm,
         a_Posrk_nm,
         a_Pystep,
         a_indte,
         a_retdte,
         a_WorkYear,
         a_med1,
         a_med2);

      if iResult <= 0 then
      begin
         sg_Grid.Cells[11, 1] := '--';
         StatusBar1.SimpleText := '▶ 조회할 자료가 없습니다...';
         Screen.Cursor := crDefault;
         Exit;
      end;
      ws_date := DateToStr2(dtp_Adj_Dt.DateTime);
      ne_10.Value := StrToFloat(IntToStr(iResult));
      sg_Grid.RowCount := iResult + 2;
      if iResult > 0 then
      begin
         //sg_Grid.BeginUpdate;
         KK := 2;
         JJ := 0;
         Gauge1.Progress := 0;
         Gauge1.MaxValue := iResult - 1;
         for II := 0 to iResult - 1 do
         begin
            with sg_Grid do
            begin
               n_PytSum := 0;
               n_bns_sum := 0;
               n_Temp01 := 0;
               n_Temp02 := 0;
               Cells[00, KK] := IntToStr(II + 1);
               Cells[01, KK] := a_id[II];         //개인번호
               Cells[02, KK] := a_nm[II];         //성명
               Cells[03, KK] := a_deptnm[II];     //소속
               Cells[04, KK] := a_jobtypenm[II];  //직종
               Cells[05, KK] := a_posrk_nm[II];   //직급
               Cells[06, KK] := a_pystep[II];     //호봉
               Cells[07, KK] := InsertBar(a_indte[II]); //입사일자
               Cells[08, KK] := InsertBar(a_med1[II]); //중간정산
               Cells[09, KK] := InsertBar(a_med2[II]); //중간정산
               if Trim(a_med1[II]) <> '' then
               begin
                  if Trim(a_med2[II]) <> '' then
                     Cells[10, KK] := InsertBar(Get_Wrok_Day(a_med2[II]))
                  else
                     Cells[10, KK] := InsertBar(Get_Wrok_Day(a_med1[II]));
               end
               else
                  if Trim(a_med2[II]) <> '' then
                  Cells[10, KK] := InsertBar(Get_Wrok_Day(a_med2[II]))
               else
                  Cells[10, KK] := InsertBar(a_indte[II]); //입사일자

               //fn_get_in_ret(
               fn_get_ret_Calc(
                  Copy(a_jobtypenm[II], 1, 2),
                  a_indte[II],
                  a_med1[II],
                  a_med2[II],
                  DateToStr2(dtp_Adj_Dt.Date));

               {  nDWork_TMonth := 0; //단수총개월수
                  nDWork_Month := 0; //단수월수
                  nDWork_Year := 0; //단수년수

                  nNWork_TMonth := 0; //누진총개월수
                  nNWork_Month := 0; //누진월수
                  nNWork_Year := 0; //누진연수

                  nTWork_TMonth := 0; //총근로개월수
                  nTWork_Month := 0; //근로월수
                  nTWork_Year := 0; //근로연수
               }
               n_PytSum := Average_pytsum1(a_id[II], Copy(a_jobtypenm[II], 1, 2), DateToStr2(dtp_Adj_Dt.Date));
               n_bns_sum := Average_Bnssum_Calc(a_id[II], Copy(a_jobtypenm[II], 1, 2), DateToStr2(dtp_Adj_Dt.Date));

               Cells[11, KK] := '0';              //'휴직기간';
               Cells[12, KK] := FormatFloat('###,##0', nTWork_Year) + '년' + FormatFloat('###,##0', nTWork_Month) + '월'; //'근무년수';

               Cells[13, KK] := FloatToStr(n_PytSum); //'평균 임금';
               Cells[14, KK] := FloatToStr(n_bns_sum); //'근속년(단수)';

               Cells[15, KK] := FloatToStr(n_PytSum + n_bns_sum); //'평균 임금';
               Cells[16, KK] := FloatToStr(nDWork_Year); //'근속년(단수)';
               Cells[17, KK] := FloatToStr(nDWork_Month); //'근속월(단수)';
               if (nDWork_Year > 0) and (nDWork_Month > 5) then
                  nDWork_TMonth := (nDWork_Year + 1) * 12
               else
                  nDWork_TMonth := (nDWork_Year * 12) + nDWork_Month;
               Cells[18, KK] := FloatToStr(nDWork_TMonth); //단수총월수

               n_Temp01 := 0;
//               n_Temp01 := Trunc(((n_PytSum + n_bns_sum) * nDWork_TMonth) / 12);
               n_Temp01 := RoundTo(((n_PytSum + n_bns_sum) * nDWork_TMonth) / 12, 1);
               Cells[19, KK] := FloatToStr(n_Temp01); //'단수퇴직금액';

               //누진 계산
               Cells[20, KK] := FloatToStr(nNWork_Year); //누진년수
               Cells[21, KK] := FloatToStr(nNWork_Month); //누진월수

               //n_Temp02 := 0;
               //n_Temp02 := Get_Retlwt(IntToStr(nNWork_Year));

               Get_Retlwt_Calc(IntToStr(nNWork_Year), IntToStr(nNWork_Month)); // 누진율 계산(년, 월)

               Cells[22, KK] := FloatToStr(n_RET_LAW); //년누진율
               Cells[23, KK] := FloatToStr(RoundTo(nNWork_Month / 12 * n_RET_LAW2, -2));
               //;                                  //월누진율
               Cells[24, KK] := FloatToStr(nNWork_TMonth); //누진개월수

               n_Temp02 := 0;
               n_Temp02 := n_PytSum + n_bns_sum;

               n_Temp03 := 0;
               if Copy(a_jobtypenm[II], 1, 2) <> '61' then
               begin
                  n_Temp03 := RoundTo((n_Temp02 * n_RET_LAW) + Trunc(n_Temp02 * nNWork_Month / 12 * n_RET_LAW2), 1);
               end;
               //누진퇴직금액 = 평균임금 * 퇴직요율 + (평균임금 * 누진월 / 12 * 요율차이)
               Cells[25, KK] := FloatToStr(RoundTo(n_Temp03, 1)); //누진퇴직금액
               Cells[26, KK] := FloatToStr(n_Temp01 + n_Temp03); //퇴직급합계

               n_Temp05 := 0;

               if Copy(a_jobtypenm[II], 1, 2) <> '61' then
               begin
                  Cells[27, KK] := Cells[7, KK];  //적용일자
                  Cells[29, KK] := FloatToStr(nTWork_Year); //수당근속년수
                  Cells[30, KK] := FloatToStr(nTWork_Month); //수당근속월수
                  Cells[31, KK] := FloatToStr(nTWork_TMonth); //총개월수

                  n_Temp04 := 0;
                  n_Temp04 := Trunc(((n_PytSum + n_bns_sum) * nTWork_TMonth) / 12);

                  n_Temp05 := 0;
                  {
                  if (nTWork_Year > 0) and (nTWork_Year < 5) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.1, 1);
                  end
                  else
                     if (nTWork_Year >= 5) and (nTWork_Year < 10) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.35, 1);
                  end
                  else
                     if (nTWork_Year >= 10) and (nTWork_Year < 15) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.45, 1);
                  end
                  else
                     if (nTWork_Year >= 15) and (nTWork_Year < 20) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.5, 1);
                  end
                  else
                     if (nTWork_Year >= 20) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.6, 1);
                  end;
                  }
                  if (nSWork_Year > 0) and (nSWork_Year < 5) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.1, 1);
                  end
                  else
                     if (nSWork_Year >= 5) and (nSWork_Year < 10) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.35, 1);
                  end
                  else
                     if (nSWork_Year >= 10) and (nSWork_Year < 15) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.45, 1);
                  end
                  else
                     if (nSWork_Year >= 15) and (nSWork_Year < 20) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.5, 1);
                  end
                  else
                     if (nSWork_Year >= 20) then
                  begin
                     n_Temp05 := RoundTo(n_Temp04 * 0.6, 1);
                  end;
               end;
               Cells[32, KK] := FloatToStr(n_Temp05); //퇴직수당 계산금
               Cells[33, KK] := FloatToStr(RoundTo(n_Temp05 * 0.9, 1)); //퇴직수당
               Cells[34, KK] := FloatToStr(n_Temp01 + n_Temp03 + n_Temp05); //퇴직충당금

               Inc(KK);
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Application.ProcessMessages;
            sg_Grid.Refresh;
         end;
      end;
      Statusbar1.SimpleText := '▶ 정산자료가 조회 되었습니다...';
      Gauge1.Progress := 0;
   finally
      Screen.Cursor := crDefault;
      AutoSizeGridSync(sg_grid);
      //sg_grid.ColWidths[33] := 0;
   end;
end;

procedure TGB6011S.ed_idKeyPress(Sender: TObject; var Key: Char);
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

procedure TGB6011S.sBitBtn3Click(Sender: TObject);
var
   nRow: Integer;
begin
   if sg_Grid.RowCount > 2 then
   begin
      with DQuery do
      begin
         SQL.Clear;
         Sql.Add(' DELETE FROM   GBREMNMT ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
         Sql.Add('   AND ID = ' + QuotedStr(sg_Grid.Cells[2, sg_Grid.Row]) + ' ');
         ExecSql;
         SQL.Clear;
         Sql.Add(' DELETE FROM   GBREMNDT ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
         Sql.Add('   AND ID = ' + QuotedStr(sg_Grid.Cells[2, sg_Grid.Row]) + ' ');
         ExecSql;
      end;
      sg_Grid.RemoveRows(sg_Grid.Row, 1);
      for nRow := 2 to sg_Grid.RowCount - 1 do
      begin
         sg_Grid.Cells[0, nRow] := IntToStr(nRow);
      end;
      ne_10.Value := sg_Grid.RowCount - 2;
      //ne_13.Value := sg_Grid.ColumnSum(8, 1, sg_Grid.RowCount - 1);
      //ne_14.Value := sg_Grid.ColumnSum(9, 1, sg_Grid.RowCount - 1);
      //ne_15.Value := sg_Grid.ColumnSum(10, 1, sg_Grid.RowCount - 1);
   end;
end;

procedure TGB6011S.sg_GridClickSort(Sender: TObject; ACol: Integer);
var
   nRow: Integer;
begin
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
   end;
end;

function TGB6011S.Select_gainsamt_Person_List(
   ws_id: string;
   ws_deptcd: string;
   ws_jobtype: string;
   var aid: Variant;
   var anm: Variant;
   var assn: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant;
   var apy_step: Variant;
   var a_indte: Variant;
   var a_retdte: Variant;
   var a_Work: Variant;
   var a_med1: Variant;
   var a_med2: Variant): Integer;
var
   iResult: Integer;
   s_Date: string;
begin
   iResult := 0;
   s_Date := '';
   s_Date := DateToStr2(dtp_Adj_Dt.DateTime);
   with CQuery do
   begin
      Sql.BeginUpdate;
      Sql.Clear;
      Sql.Add('SELECT A.ID,A.NM,A.SSN,B.DEPT_NAME,A.JOBTYPE_CD||''/''||B.JOBTYPE_NAME JOBTYPE_NAME,B.POSRK_NAME,A.PYSTEP,A.IN_DTE,A.RET_DTE, ');
      Sql.Add('       (DATEDIFF(MM,CONVERT(DATETIME,A.IN_DTE),CONVERT(DATETIME,ISNULL(RTRIM(A.RET_DTE),' + QuotedStr(s_Date) + '))) + 1) WORKYR,RET_M_NY,RET_M_NY2 ');
      Sql.Add(' FROM  GAINSAMT A, GAINSAMT_VIEW B, GBSALBCT C');
      Sql.Add('WHERE 1 = 1 ');
      Sql.Add(' AND A.ID = B.ID ');
      Sql.Add(' AND A.ID = C.ID ');
      Sql.Add(' AND (RTRIM(A.RET_DTE) IS NULL OR A.RET_DTE = ' + QuotedStr(s_Date) + ') ');
      Sql.Add(' AND A.JOBTYPE_CD NOT IN (''20'',''21'',''93'',''94'') ');
      if Trim(ws_id) <> '' then
         Sql.Add(' AND A.ID = ' + QuotedStr(ws_id) + ' ');
      if Trim(ws_jobtype) <> '' then
         Sql.Add(' AND C.JOBTYPE1_CD = ' + QuotedStr(ws_jobtype) + ' ');
      if Trim(ws_deptcd) <> '' then
         Sql.Add(' AND A.DEPT_CD LIKE ' + QuotedStr(ws_deptcd) + ' ');
      Sql.Add('AND (DATEDIFF(MM, CONVERT(DATE, A.IN_DTE), CONVERT(DATE, ' + QuotedStr(s_Date) + ')) + 1) >= 12 ');
      Sql.Add('ORDER BY A.IN_DTE ,A.ID ');
      Sql.EndUpdate;
      mEMO1.Text := sQL.Text;
      Open;
      if RecordCount > 0 then
      begin
         iResult := RecordCount;
         Value_Insert(CQuery, 0, aid);
         Value_Insert(CQuery, 1, anm);
         Value_Insert(CQuery, 2, assn);
         Value_Insert(CQuery, 3, adept_nm);
         Value_Insert(CQuery, 4, ajobtype_nm);
         Value_Insert(CQuery, 5, aposrk_nm);
         Value_Insert(CQuery, 6, apy_step);
         Value_Insert(CQuery, 7, a_indte);
         Value_Insert(CQuery, 8, a_retdte);
         Value_Insert(CQuery, 9, a_Work);
         Value_Insert(CQuery, 10, a_med1);
         Value_Insert(CQuery, 11, a_med2);
      end;
   end;
   Result := iResult;
end;

function TGB6011S.Select_gbremnmt_List(
   ws_id: string;
   ws_deptcd: string;
   ws_jobtype: string;
   var aid: Variant;
   var anm: Variant;
   var assn: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant;
   var apy_step: Variant;
   var a_indte: Variant;
   var a_retdte: Variant;
   var a_Work: Variant;
   var a_acc_m1_yr: Variant;
   var a_acc_m1_mon: Variant;
   var a_acc_m2_yr: Variant;
   var a_acc_m2_mon: Variant;
   var a_acc_m3_yr: Variant;
   var a_acc_m3_mon: Variant;
   var acc_mon: Variant;
   var apay_sum: Variant;
   var abns_sum: Variant;
   var amed1: Variant;
   var amed2: Variant): Integer;

var
   iResult: Integer;
   s_Date: string;
begin
   iResult := 0;
   s_Date := '';
   s_Date := DateToStr2(dtp_Adj_Dt.DateTime);
   with CQuery do
   begin
      sQL.BeginUpdate;
      Sql.Clear;
      Sql.Add('SELECT A.ID,A.NM,A.SSN,B.DEPT_NAME,B.JOBTYPE_NAME,B.POSRK_NAME,A.PYSTEP,A.IN_HOSPI_DT,A.RET_DT, ');
      Sql.Add('       (DATEDIFF(MM,CONVERT(DATETIME,A.IN_HOSPI_DT),CONVERT(DATETIME,' + QuotedStr(s_Date) +
         ')) + 1) WORKYR,    ');
      Sql.Add(' ACCU_RET_M1_YR ,ACCU_RET_M1_MON,ACCU_RET_M2_YR,ACCU_RET_M2_MON,ACCU_RET_M3_YR     ,  ');
      Sql.Add(' ACCU_RET_M3_MON,ACCU_MON,MID_RET_DT,MID_RET_DT2 FROM  GBREMNMT A, GAINSAMT_VIEW B');
      Sql.Add('WHERE 1 = 1 ');
      Sql.Add(' AND A.ID = B.ID ');
      if Trim(s_Date) <> '' then
         Sql.Add(' AND A.ADJMT_DT = ' + QuotedStr(s_Date) + ' ');
      if Trim(ws_id) <> '' then
         Sql.Add(' AND A.ID = ' + QuotedStr(ws_id) + ' ');
      if Trim(ws_jobtype) <> '' then
         Sql.Add(' AND A.JOBTYPE1_CD = ' + QuotedStr(ws_jobtype) + ' ');
      if Trim(ws_deptcd) <> '' then
         Sql.Add(' AND A.COST_UNT_CD LIKE ' + QuotedStr(ws_deptcd) + ' ');
      Sql.EndUpdate;
      Open;
      if RecordCount > 0 then
      begin
         iResult := RecordCount;
         Value_Insert(CQuery, 0, aid);
         Value_Insert(CQuery, 1, anm);
         Value_Insert(CQuery, 2, assn);
         Value_Insert(CQuery, 3, adept_nm);
         Value_Insert(CQuery, 4, ajobtype_nm);
         Value_Insert(CQuery, 5, aposrk_nm);
         Value_Insert(CQuery, 6, apy_step);
         Value_Insert(CQuery, 7, a_indte);
         Value_Insert(CQuery, 8, a_retdte);
         Value_Insert(CQuery, 9, a_Work);

         Value_Insert(CQuery, 10, a_acc_m1_yr);
         Value_Insert(CQuery, 11, a_acc_m1_mon);
         Value_Insert(CQuery, 12, a_acc_m2_yr);
         Value_Insert(CQuery, 13, a_acc_m2_mon);
         Value_Insert(CQuery, 14, a_acc_m3_yr);
         Value_Insert(CQuery, 15, a_acc_m3_mon);
         Value_Insert(CQuery, 16, acc_mon);
         Value_Insert(CQuery, 17, amed1);
         Value_Insert(CQuery, 18, amed2);
      end;
   end;
   Result := iResult;
end;

procedure TGB6011S.sBitBtn2Click(Sender: TObject);
var
   nRow, nRc: integer;
   aid: string;
begin
   Gauge1.Progress := 0;
   Gauge1.MaxValue := sg_Grid.RowCount - 2;

   begin_work(DQuery);
   if AllDelete.Checked = True then
   begin
      with DQuery do
      begin
         Sql.BeginUpdate;
         SQL.Clear;
         Sql.Add(' DELETE FROM   GBREMNRT ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
         Sql.EndUpdate;
         ExecSql;
         Sql.BeginUpdate;
         SQL.Clear;
         Sql.Add(' DELETE FROM   GBREMNDT ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
         Sql.EndUpdate;
         ExecSql;
      end;
   end;

   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      n_PytSum := 0;
      n_bns_sum := 0;
      if (Trim(sg_Grid.Cells[2, nRow]) <> '') then
      begin
         //평균임금 계산
         with CQuery do
         begin
            Sql.Clear;
            Sql.Add('SELECT ID,RET_M_NY,RET_M_NY2,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,POSRK_CD,COST_UNT_CD,NEW_PYSTEP,IN_HOSPI_DT,RET_DT,ADDR FROM GBSALBCT ');
            Sql.Add(' WHERE ID = ' + QuotedStr(Trim(sg_Grid.Cells[1, nRow])) + ' ');
            Open;
            aid := Fields[0].AsString;
         end;
         if CQuery.RecordCount > 0 then
         begin
            try
               with DQuery do
               begin
                  if AllDelete.Checked = False then
                  begin
                     DQuery.SQL.Clear;
                     DQuery.Sql.Add(' DELETE FROM   GBREMNRT ');
                     DQuery.Sql.Add(' WHERE 1 = 1 ');
                     DQuery.Sql.Add('   AND ID = ' + QuotedStr(Trim(aID)) + ' ');
                     DQuery.Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
                     ExecSql;
                  end;
                  DQuery.Sql.BeginUpdate;
                  DQuery.SQL.Clear;
                  DQuery.Sql.Add('  INSERT INTO  GBREMNRT (   ');
                  DQuery.Sql.Add('                 ID            ');
                  DQuery.Sql.Add('            ,    ADJMT_DT      ');
                  DQuery.Sql.Add('            ,    RET_DT        ');
                  DQuery.Sql.Add('            ,    MID1_RET_DT   ');
                  DQuery.Sql.Add('            ,    MID2_RET_DT   ');
                  DQuery.Sql.Add('            ,    JOBTYPE_CD    ');
                  DQuery.Sql.Add('            ,    NM            ');
                  DQuery.Sql.Add('            ,    SSN           ');
                  DQuery.Sql.Add('            ,    JOBTYPE1_CD   ');
                  DQuery.Sql.Add('            ,    POSRK_CD      ');
                  DQuery.Sql.Add('            ,    COST_UNT_CD   ');
                  DQuery.Sql.Add('            ,    PYSTEP        ');
                  DQuery.Sql.Add('            ,    IN_HOSPI_DT   ');
                  DQuery.Sql.Add('            ,    PHONE         ');
                  DQuery.Sql.Add('            ,    ADDR          ');
                  DQuery.Sql.Add('            ,    APRET_DT      ');
                  DQuery.Sql.Add('            ,    LAY_FDTE      ');
                  DQuery.Sql.Add('            ,    LAY_TDTE      ');
                  DQuery.Sql.Add('            ,    WORK_MONTH    ');
                  DQuery.Sql.Add('            ,    TPAY_SUM      ');
                  DQuery.Sql.Add('            ,    TBNS_SUM      ');
                  DQuery.Sql.Add('            ,    AVER_TPAY     ');
                  DQuery.Sql.Add('            ,    DRET_MONTH    ');
                  DQuery.Sql.Add('            ,    DRET_UPMON    ');
                  DQuery.Sql.Add('            ,    DRET_DALW     ');
                  DQuery.Sql.Add('            ,    NRET_MONTH    ');
                  DQuery.Sql.Add('            ,    NRET_YAVR     ');
                  DQuery.Sql.Add('            ,    NRET_MAVR     ');
                  DQuery.Sql.Add('            ,    NRET_NALW     ');
                  DQuery.Sql.Add('            ,    ALOW_DTE      ');
                  DQuery.Sql.Add('            ,    ALOW_MONTH    ');
                  DQuery.Sql.Add('            ,    ALOW_CALW     ');
                  DQuery.Sql.Add('            ,    ALOW_SALW     ');
                  DQuery.Sql.Add('            ,    RET_ALW       ');
                  DQuery.Sql.Add('            ,    GATAX         ');
                  DQuery.Sql.Add('            ,    RES_TAX       ');
                  DQuery.Sql.Add('            ,    MRET_ALW      ');
                  DQuery.Sql.Add('            ,    EDIT_DT       ');
                  DQuery.Sql.Add('            ,    EDIT_ID       ');
                  DQuery.Sql.Add('          )  VALUES (          ');
                  DQuery.Sql.Add('                 :tad_ID            ');
                  DQuery.Sql.Add('            ,    :tad_ADJMT_DT      ');
                  DQuery.Sql.Add('            ,    :tad_RET_DT        ');
                  DQuery.Sql.Add('            ,    :tad_MID1_RET_DT   ');
                  DQuery.Sql.Add('            ,    :tad_MID2_RET_DT   ');
                  DQuery.Sql.Add('            ,    :tad_JOBTYPE_CD    ');
                  DQuery.Sql.Add('            ,    :tad_NM            ');
                  DQuery.Sql.Add('            ,    :tad_SSN           ');
                  DQuery.Sql.Add('            ,    :tad_JOBTYPE1_CD   ');
                  DQuery.Sql.Add('            ,    :tad_POSRK_CD      ');
                  DQuery.Sql.Add('            ,    :tad_COST_UNT_CD   ');
                  DQuery.Sql.Add('            ,    :tad_PYSTEP        ');
                  DQuery.Sql.Add('            ,    :tad_IN_HOSPI_DT   ');
                  DQuery.Sql.Add('            ,    :tad_PHONE         ');
                  DQuery.Sql.Add('            ,    :tad_ADDR          ');
                  DQuery.Sql.Add('            ,    :tad_APRET_DT      ');
                  DQuery.Sql.Add('            ,    :tad_LAY_FDTE      ');
                  DQuery.Sql.Add('            ,    :tad_LAY_TDTE      ');
                  DQuery.Sql.Add('            ,    :tad_WORK_MONTH    ');
                  DQuery.Sql.Add('            ,    :tad_TPAY_SUM      ');
                  DQuery.Sql.Add('            ,    :tad_TBNS_SUM      ');
                  DQuery.Sql.Add('            ,    :tad_AVER_TPAY     ');
                  DQuery.Sql.Add('            ,    :tad_DRET_MONTH    ');
                  DQuery.Sql.Add('            ,    :tad_DRET_UPMON    ');
                  DQuery.Sql.Add('            ,    :tad_DRET_DALW     ');
                  DQuery.Sql.Add('            ,    :tad_NRET_MONTH    ');
                  DQuery.Sql.Add('            ,    :tad_NRET_YAVR     ');
                  DQuery.Sql.Add('            ,    :tad_NRET_MAVR     ');
                  DQuery.Sql.Add('            ,    :tad_NRET_NALW     ');
                  DQuery.Sql.Add('            ,    :tad_ALOW_DTE      ');
                  DQuery.Sql.Add('            ,    :tad_ALOW_MONTH    ');
                  DQuery.Sql.Add('            ,    :tad_ALOW_CALW     ');
                  DQuery.Sql.Add('            ,    :tad_ALOW_SALW     ');
                  DQuery.Sql.Add('            ,    :tad_RET_ALW       ');
                  DQuery.Sql.Add('            ,    :tad_GATAX         ');
                  DQuery.Sql.Add('            ,    :tad_RES_TAX       ');
                  DQuery.Sql.Add('            ,    :tad_MRET_ALW      ');
                  DQuery.Sql.Add('            ,    CONVERT(CHAR(8),GETDATE(),112)       ');
                  DQuery.Sql.Add('            ,    :tad_EDIT_ID       ');
                  DQuery.Sql.Add('          )   ');
                  DQuery.Sql.EndUpdate;
                  Memo1.Text := DQuery.SQL.Text;
                  DQuery.Parameters.ParamByName('tad_ID').Value := CQuery.FieldByName('ID').AsString;
                  DQuery.Parameters.ParamByName('tad_ADJMT_DT').Value := DateToStr2(dtp_Adj_Dt.Date);
                  DQuery.Parameters.ParamByName('tad_RET_DT').Value := CQuery.FieldByName('RET_DT').AsString;
                  DQuery.Parameters.ParamByName('tad_MID1_RET_DT').Value := CQuery.FieldByName('RET_M_NY').AsString;
                  DQuery.Parameters.ParamByName('tad_MID2_RET_DT').Value := CQuery.FieldByName('RET_M_NY2').AsString;
                  DQuery.Parameters.ParamByName('tad_JOBTYPE_CD').Value := CQuery.FieldByName('JOBTYPE_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_NM').Value := CQuery.FieldByName('NM').AsString;
                  DQuery.Parameters.ParamByName('tad_SSN').Value := CQuery.FieldByName('SSN').AsString;
                  DQuery.Parameters.ParamByName('tad_JOBTYPE1_CD').Value := CQuery.FieldByName('JOBTYPE1_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_POSRK_CD').Value := CQuery.FieldByName('POSRK_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_COST_UNT_CD').Value := CQuery.FieldByName('COST_UNT_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_PYSTEP').Value := CQuery.FieldByName('NEW_PYSTEP').AsString;
                  DQuery.Parameters.ParamByName('tad_IN_HOSPI_DT').Value := CQuery.FieldByName('IN_HOSPI_DT').AsString;
                  DQuery.Parameters.ParamByName('tad_PHONE').Value := '';
                  DQuery.Parameters.ParamByName('tad_ADDR').Value := CQuery.FieldByName('ADDR').AsString;
                  with sg_Grid do
                  begin
                     DQuery.Parameters.ParamByName('tad_APRET_DT').Value := DeleteBar(Cells[10, nRow]);
                     DQuery.Parameters.ParamByName('tad_LAY_FDTE').Value := '';
                     DQuery.Parameters.ParamByName('tad_LAY_TDTE').Value := '';
                     DQuery.Parameters.ParamByName('tad_WORK_MONTH').Value := (StrToInt(Cells[16, nRow]) * 12) + StrToInt(Cells[17, nRow]);
                     DQuery.Parameters.ParamByName('tad_TPAY_SUM').Value := StrToFloat(DeleteComma(Cells[13, nRow]));
                     DQuery.Parameters.ParamByName('tad_TBNS_SUM').Value := StrToFloat(DeleteComma(Cells[14, nRow]));
                     DQuery.Parameters.ParamByName('tad_AVER_TPAY').Value := StrToFloat(DeleteComma(Cells[15, nRow]));
                     DQuery.Parameters.ParamByName('tad_DRET_MONTH').Value := (StrToInt(Cells[16, nRow]) * 12) + StrToInt(Cells[17, nRow]);
                     DQuery.Parameters.ParamByName('tad_DRET_UPMON').Value := StrToFloat(DeleteComma(Cells[18, nRow]));
                     DQuery.Parameters.ParamByName('tad_DRET_DALW').Value := StrToFloat(DeleteComma(Cells[19, nRow]));
                     DQuery.Parameters.ParamByName('tad_NRET_MONTH').Value := StrToFloat(DeleteComma(Cells[24, nRow]));
                     DQuery.Parameters.ParamByName('tad_NRET_YAVR').Value := StrToFloat(DeleteComma(Cells[22, nRow]));
                     DQuery.Parameters.ParamByName('tad_NRET_MAVR').Value := StrToFloat(DeleteComma(Cells[23, nRow]));
                     DQuery.Parameters.ParamByName('tad_NRET_NALW').Value := StrToFloat(DeleteComma(Cells[25, nRow]));
                     DQuery.Parameters.ParamByName('tad_ALOW_DTE').Value := DeleteBar(Cells[7, nRow]);
                     DQuery.Parameters.ParamByName('tad_ALOW_MONTH').Value := StrToFloat(DeleteComma(Cells[31, nRow])); // 수당 개월수
                     DQuery.Parameters.ParamByName('tad_ALOW_CALW').Value := StrToFloat(DeleteComma(Cells[32, nRow])); //
                     DQuery.Parameters.ParamByName('tad_ALOW_SALW').Value := StrToFloat(DeleteComma(Cells[33, nRow]));
                     DQuery.Parameters.ParamByName('tad_RET_ALW').Value := StrToFloat(DeleteComma(Cells[34, nRow])); // 퇴직수당
                     DQuery.Parameters.ParamByName('tad_GATAX').Value := 0;
                     DQuery.Parameters.ParamByName('tad_RES_TAX').Value := 0;
                     DQuery.Parameters.ParamByName('tad_MRET_ALW').Value := 0;
                  end;
                  DQuery.Parameters.ParamByName('tad_EDIT_ID').Value := s_UserId;

                  DQuery.ExecSql;
               end;
            except on E: Exception do
               begin
                  rollback_work(DQuery);
                  ShowMessage(' 충당금 정산 기초 자료 생성에 오류가 발생하였습니다. ');
                  Exit;
               end;
            end;
         end;
         nRc := Select_DetailData_Pytsum(aid, DateToStr2(dtp_Adj_Dt.Date));
         if nRc >= 0 then
         begin
            nRc := Select_DetailData_Bnssum(aid, DateToStr2(dtp_Adj_Dt.Date));
         end;
         if nRc < 0 then
         begin
            rollback_work(DQuery);
            ShowMessage(' 충당금 정산 기초 자료 생성에 오류가 발생하였습니다. ');
            Exit;
         end;
      end;
      Gauge1.Progress := Gauge1.Progress + 1;
      Application.ProcessMessages;
   end;
   commit_work(DQuery);
   ShowMessage('자료 생성을 완료하였습니다. ');
end;

function TGB6011S.Select_DetailData_Pytsum(sid, adjmt_dt: string): Integer;
var
   iResult, ntemp: Integer;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
begin
   iResult := 0;
   sbf_pydt := '';
   sMaxpy_dt := '';
   sMaxpy_dt := Max_Pydt(sid, adjmt_dt);
   try
      if sMaxpy_dt <> '' then
      begin
         sbf_pydt := Copy(getBeForeMonth('-2', sMaxpy_dt), 1, 6) + '01';
         //1. 기본급여,제수당을 구한다.
         with CQuery do
         begin
            if AllDelete.Checked = False then
            begin
               Sql.Clear;
               Sql.Add(' DELETE FROM   GBREMNDT ');
               Sql.Add(' WHERE 1 = 1 ');
               Sql.Add('   AND ID = ' + QuotedStr(Trim(sid)) + ' ');
               Sql.Add('   AND ADJMT_DT = ' + QuotedStr(adjmt_dt) + ' ');
               ExecSql;
            end;

            Sql.BeginUpdate;
            Sql.Clear;

            Sql.Add('SELECT A.PY_YM_1 PY_YM, A.IN_HOSPI_DT_1 IN_HOSPI_DT,                       ');
            Sql.Add('(A.tmo_PY_T_SUM_1 	+ 	isnull(B.tmo_PY_T_SUM_2		, 0)) tmo_PY_T_SUM	,     ');
            Sql.Add('(A.tmo_PYMT_HUND_1 	+ 	isnull(B.tmo_PYMT_HUND_2	, 0)) tmo_PYMT_HUND	,   ');
            Sql.Add('(A.tmo_PYMT_BON_1 	+ 	isnull(B.tmo_PYMT_BON_2		, 0)) tmo_PYMT_BON	,     ');
            Sql.Add('(A.tmo_DUTY_ALW_1 	+ 	isnull(B.tmo_DUTY_ALW_2		, 0)) tmo_DUTY_ALW	,     ');
            Sql.Add('(A.tmo_JOB_ALW_1 	+ 	isnull(B.tmo_JOB_ALW_2		, 0)) tmo_JOB_ALW	,       ');
            Sql.Add('(A.tmo_TRT_ALW_1 	+ 	isnull(B.tmo_TRT_ALW_2		, 0)) tmo_TRT_ALW	,       ');
            Sql.Add('(A.tmo_PRTRT_ALW_1 	+ 	isnull(B.tmo_PRTRT_ALW_2	, 0)) tmo_PRTRT_ALW	,   ');
            Sql.Add('(A.tmo_TECH_ALW_1 	+ 	isnull(B.tmo_TECH_ALW_2		, 0)) tmo_TECH_ALW	,     ');
            Sql.Add('(A.tmo_PROF_RSRCH_1 	+ 	isnull(B.tmo_PROF_RSRCH_2	, 0)) tmo_PROF_RSRCH	, ');
            Sql.Add('(A.tmo_SPEC_ALW_1 	+ 	isnull(B.tmo_SPEC_ALW_2		, 0)) tmo_SPEC_ALW	,     ');
            Sql.Add('(A.tmo_FXMN_ALW_1 	+ 	isnull(B.tmo_FXMN_ALW_2		, 0)) tmo_FXMN_ALW	,     ');
            Sql.Add('(A.tmo_LTERM_ALW_1 	+ 	isnull(B.tmo_LTERM_ALW_2	, 0)) tmo_LTERM_ALW	,   ');
            Sql.Add('(A.tmo_LVSPRT_ALW_1 	+ 	isnull(B.tmo_LVSPRT_ALW_2	, 0)) tmo_LVSPRT_ALW	, ');
            Sql.Add('(A.tmo_MEAL_SPRT_M_1  	+ 	isnull(B.tmo_MEAL_SPRT_M_2	, 0)) tmo_MEAL_SPRT_M	, ');
            Sql.Add('(A.tmo_TRAF_SPRT_M_1 	+	isnull(B.tmo_TRAF_SPRT_M_2	, 0)) tmo_TRAF_SPRT_M	,   ');
            Sql.Add('(A.tmo_FAMLY_ALW_1 	+ 	isnull(B.tmo_FAMLY_ALW_2	, 0)) tmo_FAMLY_ALW     ,   ');
            Sql.Add('(A.tmo_DNGR_ALW_1  	+ 	isnull(B.tmo_DNGR_ALW_2		, 0)) tmo_DNGR_ALW      ,   ');
            Sql.Add('(A.tmo_OTHER_PY1_1 	+ 	isnull(B.tmo_OTHER_PY1_2	, 0)) tmo_OTHER_PY1    	,   ');
            Sql.Add('(A.tmo_OTHER_PY2_1 	+ 	isnull(B.tmo_OTHER_PY2_2	, 0)) tmo_OTHER_PY2    	,   ');
            Sql.Add('(A.tmo_TEEN_FEE_1  	+ 	isnull(B.tmo_TEEN_FEE_2		, 0)) tmo_TEEN_FEE    	,   ');
            Sql.Add('(A.tmo_UNIV_SPRT_1  	+ 	isnull(B.tmo_UNIV_SPRT_2	, 0)) tmo_UNIV_SPRT   	,   ');
            Sql.Add('(A.tmo_PRMT_ALW_1  	+ 	isnull(B.tmo_PRMT_ALW_2		, 0)) tmo_PRMT_ALW    	,   ');
            Sql.Add('(A.tmo_HOLI_ALW_1 	+ 	isnull(B.tmo_HOLI_ALW_2		, 0)) tmo_HOLI_ALW     	,     ');
            Sql.Add('(A.tmo_OT_ALW_1 	+ 	isnull(B.tmo_OT_ALW_2		, 0)) tmo_OT_ALW       	,         ');
            Sql.Add('(A.tmo_NGT_ALW_1 	+ 	isnull(B.tmo_NGT_ALW_2		, 0)) tmo_NGT_ALW      	,     ');
            Sql.Add('(A.tmo_NNGT_ALW_1  	+ 	isnull(B.tmo_NNGT_ALW_2		, 0)) tmo_NNGT_ALW    	,   ');
            Sql.Add('(A.tmo_BNS_1   		+ 	isnull(B.tmo_BNS_2		, 0)) tmo_BNS        	,           ');
            Sql.Add('(A.tmo_SPC_BNS_1  	+ 	isnull(B.tmo_SPC_BNS_2		, 0)) tmo_SPC_BNS     	,     ');
            Sql.Add('(A.tmo_PTRAIN_MN_1  	+ 	isnull(B.tmo_PTRAIN_MN_2	, 0)) tmo_PTRAIN_MN   	,   ');
            Sql.Add('(A.tmo_ATT_ALW_1  	+ 	isnull(B.tmo_ATT_ALW_2		, 0)) tmo_ATT_ALW     	,     ');
            Sql.Add('(A.tmo_INCNTIV_1  	+ 	isnull(B.tmo_INCNTIV_2		, 0)) tmo_INCNTIV     	,     ');
            Sql.Add('(A.tmo_NOREST_ALW_1 	+ 	isnull(B.tmo_NOREST_ALW_2	, 0)) tmo_NOREST_ALW   	,   ');
            Sql.Add('(A.tmo_TVAC_BON_1   	+ 	isnull(B.tmo_TVAC_BON_2		, 0)) tmo_TVAC_BON   	,     ');
            Sql.Add('(A.tmo_RSRCH_ALW_1  	+ 	isnull(B.tmo_RSRCH_ALW_2	, 0)) tmo_RSRCH_ALW   	,   ');
            Sql.Add('(A.tmo_NT_TEACH_S_1  	+ 	isnull(B.tmo_NT_TEACH_S_2	, 0)) tmo_NT_TEACH_S  	, ');
            Sql.Add('(A.tmo_FX_EDU_S_1 	+ 	isnull(B.tmo_FX_EDU_S_2		, 0)) tmo_FX_EDU_S    	,     ');
            Sql.Add('(A.tmo_DWOO_ALW_1  	+ 	isnull(B.tmo_DWOO_ALW_2		, 0)) tmo_DWOO_ALW    	,   ');
            Sql.Add('(A.tmo_AUDT_ALW_1  	+ 	isnull(B.tmo_AUDT_ALW_2		, 0)) tmo_AUDT_ALW    	,   ');
            Sql.Add('(A.tmo_TEXT_RSRCH_1 	+ 	isnull(B.tmo_TEXT_RSRCH_2	, 0)) tmo_TEXT_RSRCH   	,   ');
            Sql.Add('(A.tmo_MNTR_ALW_1  	+ 	isnull(B.tmo_MNTR_ALW_2		, 0)) tmo_MNTR_ALW    	,   ');
            Sql.Add('(A.tmo_SP_P_ALW_1  	+	isnull(B.tmo_SP_P_ALW_2		, 0)) tmo_SP_P_ALW        ,   ');
            Sql.Add('(A.tmo_OTH2_ALW_1  	+	isnull(B.tmo_OTH2_ALW_2 	, 0)) tmo_OTH2_ALW       ,   ');
            Sql.Add('(A.tmo_OTH_D_MN1_1  	+	isnull(B.tmo_OTH_D_MN1_2 		, 0)) tmo_OTH_D_MN1       , ');
            Sql.Add('(A.tmo_OTH_D_MN2_1  	+	isnull(B.tmo_OTH_D_MN2_2 		, 0)) tmo_OTH_D_MN2       , ');
            Sql.Add('(A.tmo_COO_TRT_ALW_1  	+	isnull(B.tmo_COO_TRT_ALW_2 	, 0)) tmo_COO_TRT_ALW   , ');
            Sql.Add('(A.tmo_TVAC_WKALW_1  	+	isnull(B.tmo_TVAC_WKALW_2 	, 0)) tmo_TVAC_WKALW     FROM    ');

            Sql.Add('( SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,              ');
            Sql.Add('              SUM(PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */    ');
            Sql.Add('              SUM(PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */    ');
            Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉     2 */    ');
            Sql.Add('                         (PTM_PTMPY + PTM_OTPY) ELSE                                ');
            Sql.Add('                         PYMT_BON END)     tmo_PYMT_BON_1      ,                      ');
            Sql.Add('              SUM(DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/       ');
            Sql.Add('              SUM(JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/       ');
            Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/       ');
            Sql.Add('                         0 ELSE                                                     ');
            Sql.Add('                         TRT_ALW END)      tmo_TRT_ALW_1       ,                      ');
            Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/   ');
            Sql.Add('                         0 ELSE                                                     ');
            Sql.Add('                         PRTRT_ALW END)    tmo_PRTRT_ALW_1     ,                      ');
            Sql.Add('              SUM(TECH_ALW)     tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)*/    ');
            Sql.Add('              SUM(PROF_RSRCH)              tmo_PROF_RSRCH_1    ,   /*기술수당(교수직연구비)*/  ');
            Sql.Add('              SUM(SEC_ALW + SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW_1      ,   /*비서수당+대우수당+별정수당*/     ');
            Sql.Add('              SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/  ');
            Sql.Add('              SUM(LTERM_ALW)               tmo_LTERM_ALW_1     ,   /*장기근속수당*/   ');
            Sql.Add('              SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/   ');
            Sql.Add('              SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/     ');
            Sql.Add('              SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1  ,   /*교통보조비*/     ');
            Sql.Add('              SUM(FAMLY_ALW)               tmo_FAMLY_ALW_1     ,   /*가족수당*/       ');
            Sql.Add('              SUM(DNGR_ALW)                tmo_DNGR_ALW_1      ,   /*위험수당*/       ');
            Sql.Add('              SUM(OTHER_PY1)               tmo_OTHER_PY1_1     ,   /*기타지급1*/      ');
            Sql.Add('              SUM(OTHER_PY2)               tmo_OTHER_PY2_1     ,   /*기타지급2*/      ');
            Sql.Add('              SUM(TEEN_FEE)                tmo_TEEN_FEE_1      ,   /*중고학자금*/     ');
            Sql.Add('              SUM(UNIV_SPRT)               tmo_UNIV_SPRT_1     ,   /*대학학비보조*/   ');
            Sql.Add('              SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW_1      ,   /*업무보조비+별정업무보조*/ ');
            Sql.Add('              SUM(HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당*/   ');
            Sql.Add('              SUM(OT_ALW)                  tmo_OT_ALW_1        ,   /*시간외수당*/     ');
            Sql.Add('              SUM(NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야근수당*/       ');
            Sql.Add('              SUM(NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야근수당*/   ');
            Sql.Add('              SUM(BNS)                     tmo_BNS_1           ,   /*상여금*/         ');
            Sql.Add('              SUM(SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/     ');
            Sql.Add('              SUM(PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*체력단련비*/     ');
            Sql.Add('              SUM(ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/       ');
            Sql.Add('              SUM(INCNTIV)                 tmo_INCNTIV_1       ,   /*성과급*/         ');
            Sql.Add('              SUM(NOREST_ALW)              tmo_NOREST_ALW_1    ,   /*연월차수당*/     ');
            Sql.Add('              SUM(TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비*/     ');
            Sql.Add('              SUM(RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/     ');
            Sql.Add('              SUM(NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*국고교원보조*/   ');
            Sql.Add('              SUM(FX_EDU_S)                tmo_FX_EDU_S_1      ,   /*정액교육지원비*/ ');
            Sql.Add('              SUM(DWOO_ALW)                tmo_DWOO_ALW_1      ,   /*대우수당*/       ');
            Sql.Add('              SUM(AUDT_ALW)                tmo_AUDT_ALW_1      ,                      ');
            Sql.Add('              SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH_1    ,   /*교재연구비*/     ');
            Sql.Add('              SUM(MNTR_ALW)                tmo_MNTR_ALW_1      ,   /*보건*/           ');
            Sql.Add('              SUM(SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/   ');
            //                Sql.Add('              SUM(SP_C_ALW)                tmo_SP_C_ALW      ,   /*업무지원비*/     ');
            Sql.Add('              CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                            ');
            Sql.Add('                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN SUM(OTH2_ALW)/3 ELSE SUM(OTH2_ALW) END) ');
            Sql.Add('              ELSE SUM(OTH2_ALW)  END   tmo_OTH2_ALW_1      ,   /*보건*/              ');
            Sql.Add('              SUM(OTH_D_MN1)               tmo_OTH_D_MN1_1     ,   /*생휴*/           ');
            Sql.Add('              SUM(OTH_D_MN2)               tmo_OTH_D_MN2_1     ,   /*생휴*/           ');
            Sql.Add('              SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*교재연구비*/     ');
            Sql.Add('              SUM(TVAC_WKALW)              tmo_TVAC_WKALW_1        /*명절근무수당*/   ');
            Sql.Add('        FROM GBMOSALT                                                               ');
            Sql.Add('       WHERE 1 = 1 ');
            Sql.Add('         AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '');
            Sql.Add('         AND ID = ' + QuotedStr(sid) + '');
            Sql.Add('         AND PY_CD = ''1'' ');
            Sql.Add('       GROUP BY SUBSTRING(PY_DT,1,6),IN_HOSPI_DT                                   ) A,');
            Sql.Add('(  SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_2 ,IN_HOSPI_DT IN_HOSPI_DT_2,                            ');
            Sql.Add('              SUM(PY_T_SUM)                tmo_PY_T_SUM_2      ,   /*급여총액 0 */    ');
            Sql.Add('              SUM(PYMT_HUND)               tmo_PYMT_HUND_2     ,   /*본봉100% 1 */    ');
            Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉     2 */    ');
            Sql.Add('                         (PTM_PTMPY + PTM_OTPY) ELSE                                ');
            Sql.Add('                         PYMT_BON END)     tmo_PYMT_BON_2      ,                      ');
            Sql.Add('              SUM(DUTY_ALW)                tmo_DUTY_ALW_2      ,   /*직책수당*/       ');
            Sql.Add('              SUM(JOB_ALW)                 tmo_JOB_ALW_2       ,   /*직무수당*/       ');
            Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/       ');
            Sql.Add('                         0 ELSE                                                     ');
            Sql.Add('                         TRT_ALW END)      tmo_TRT_ALW_2       ,                      ');
            Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/   ');
            Sql.Add('                         0 ELSE                                                     ');
            Sql.Add('                         PRTRT_ALW END)    tmo_PRTRT_ALW_2     ,                      ');
            Sql.Add('              SUM(TECH_ALW)     tmo_TECH_ALW_2      ,   /*기술수당(교수직연구비)*/    ');
            Sql.Add('              SUM(PROF_RSRCH)              tmo_PROF_RSRCH_2    ,   /*기술수당(교수직연구비)*/  ');
            Sql.Add('              SUM(SEC_ALW + SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW_2      ,   /*비서수당+대우수당+별정수당*/     ');
            Sql.Add('              SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_2      ,   /*정액수당(교수직치과성과급)*/  ');
            Sql.Add('              SUM(LTERM_ALW)               tmo_LTERM_ALW_2     ,   /*장기근속수당*/   ');
            Sql.Add('              SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW_2    ,   /*가계보조수당*/   ');
            Sql.Add('              SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M_2   ,   /*급식보조비*/     ');
            Sql.Add('              SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M_2   ,   /*교통보조비*/     ');
            Sql.Add('              SUM(FAMLY_ALW)               tmo_FAMLY_ALW_2     ,   /*가족수당*/       ');
            Sql.Add('              SUM(DNGR_ALW)                tmo_DNGR_ALW_2      ,   /*위험수당*/       ');
            Sql.Add('              SUM(OTHER_PY1)               tmo_OTHER_PY1_2     ,   /*기타지급1*/      ');
            Sql.Add('              SUM(OTHER_PY2)               tmo_OTHER_PY2_2     ,   /*기타지급2*/      ');
            Sql.Add('              SUM(TEEN_FEE)                tmo_TEEN_FEE_2      ,   /*중고학자금*/     ');
            Sql.Add('              SUM(UNIV_SPRT)               tmo_UNIV_SPRT_2     ,   /*대학학비보조*/   ');
            Sql.Add('              SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW_2      ,   /*업무보조비+별정업무보조*/ ');
            Sql.Add('              SUM(HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_2      ,   /*휴일근무수당*/   ');
            Sql.Add('              SUM(OT_ALW)                  tmo_OT_ALW_2        ,   /*시간외수당*/     ');
            Sql.Add('              SUM(NGT_ALW)                 tmo_NGT_ALW_2       ,   /*야근수당*/       ');
            Sql.Add('              SUM(NNGT_ALW)                tmo_NNGT_ALW_2      ,   /*통상야근수당*/   ');
            Sql.Add('              SUM(BNS)                     tmo_BNS_2           ,   /*상여금*/         ');
            Sql.Add('              SUM(SPC_BNS)                 tmo_SPC_BNS_2       ,   /*특별상여금*/     ');
            Sql.Add('              SUM(PTRAIN_MN)               tmo_PTRAIN_MN_2     ,   /*체력단련비*/     ');
            Sql.Add('              SUM(ATT_ALW)                 tmo_ATT_ALW_2       ,   /*정근수당*/       ');
            Sql.Add('              SUM(INCNTIV)                 tmo_INCNTIV_2       ,   /*성과급*/         ');
            Sql.Add('              SUM(NOREST_ALW)              tmo_NOREST_ALW_2    ,   /*연월차수당*/     ');
            Sql.Add('              SUM(TVAC_BON)                tmo_TVAC_BON_2      ,   /*명절휴가비*/     ');
            Sql.Add('              SUM(RSRCH_ALW)               tmo_RSRCH_ALW_2     ,   /*연구보조비*/     ');
            Sql.Add('              SUM(NT_TEACH_S)              tmo_NT_TEACH_S_2    ,   /*국고교원보조*/   ');
            Sql.Add('              SUM(FX_EDU_S)                tmo_FX_EDU_S_2      ,   /*정액교육지원비*/ ');
            Sql.Add('              SUM(DWOO_ALW)                tmo_DWOO_ALW_2      ,   /*대우수당*/       ');
            Sql.Add('              SUM(AUDT_ALW)                tmo_AUDT_ALW_2      ,                      ');
            Sql.Add('              SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH_2    ,   /*교재연구비*/     ');
            Sql.Add('              SUM(MNTR_ALW)                tmo_MNTR_ALW_2      ,   /*보건*/           ');
            Sql.Add('              SUM(SP_P_ALW)                tmo_SP_P_ALW_2      ,   /*업무연구수당*/   ');
            //                Sql.Add('              SUM(SP_C_ALW)                tmo_SP_C_ALW      ,   /*업무지원비*/     ');
            Sql.Add('              CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                            ');
            Sql.Add('                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN SUM(OTH2_ALW)/3 ELSE SUM(OTH2_ALW) END) ');
            Sql.Add('              ELSE SUM(OTH2_ALW)  END   tmo_OTH2_ALW_2      ,   /*보건*/              ');
            Sql.Add('              SUM(OTH_D_MN1)               tmo_OTH_D_MN1_2     ,   /*생휴*/           ');
            Sql.Add('              SUM(OTH_D_MN2)               tmo_OTH_D_MN2_2     ,   /*생휴*/           ');
            Sql.Add('              SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW_2   ,   /*교재연구비*/     ');
            Sql.Add('              SUM(TVAC_WKALW)              tmo_TVAC_WKALW_2        /*명절근무수당*/   ');
            Sql.Add('        FROM GBCAMOSALT                                                               ');
            Sql.Add('       WHERE 1 = 1 ');
            Sql.Add('         AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '');
            Sql.Add('         AND ID = ' + QuotedStr(sid) + '');
            Sql.Add('         AND PY_CD = ''1'' ');
            Sql.Add('       GROUP BY SUBSTRING(PY_DT,1,6),IN_HOSPI_DT                                   ) B ');
            Sql.Add('WHERE A.PY_YM_1 *= B.PY_YM_2                                                           ');
            Sql.EndUpdate;
            Memo1.Text := Sql.Text;
            LogWrite(TraceValue, 'SQL', 'Select_DetailData_Pytsum' + CRLF + SQLDebug(CQuery));
            Open;
            if RecordCount > 0 then
            begin
               First;
               while not Eof do
               begin
                  with DQuery do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add(' INSERT INTO GBREMNDT (ID,ADJMT_DT,PY_YM,BASIC_PY,DUTY_ALW,JOB_ALW, ');
                     Sql.Add('          TECH_ALW,LTERM_ALW,MNTR_ALW,AUDT_ALW,NNGT_ALW,COO_TRT_ALW,OTH2_ALW, ');
                     Sql.Add('          DWOO_ALW,SPEC_ALW,DNGR_ALW,TRAF_SPRT_M,TRT_ALW,PRTRT_ALW,MEAL_SPRT_M, ');
                     Sql.Add('          LVSPRT_ALW,FXMN_ALW,HOLI_ALW,OT_ALW,NGT_ALW,OTH_D_MN2,PROF_RSRCH,RSRCH_ALW,EDIT_DT,EDIT_ID,SP_P_ALW)');
                     Sql.Add(' VALUES (:ID,:ADJMT_DT,:PY_YM,:BASIC_PY,:DUTY_ALW,:JOB_ALW, ');
                     Sql.Add('          :TECH_ALW,:LTERM_ALW,:MNTR_ALW,:AUDT_ALW,:NNGT_ALW,:COO_TRT_ALW,:OTH2_ALW, ');
                     Sql.Add('          :DWOO_ALW,:SPEC_ALW,:DNGR_ALW,:TRAF_SPRT_M,:TRT_ALW,:PRTRT_ALW,:MEAL_SPRT_M, ');
                     Sql.Add('          :LVSPRT_ALW,:FXMN_ALW,:HOLI_ALW,:OT_ALW,:NGT_ALW,:OTH_D_MN2,:PROF_RSRCH,:RSRCH_ALW,:EDIT_DT,:EDIT_ID,:SP_P_ALW) ');
                     Sql.EndUpdate;
                     Parameters.ParamByName('ID').Value := sid;
                     Parameters.ParamByName('ADJMT_DT').Value := DateToStr2(dtp_Adj_Dt.Date);
                     Parameters.ParamByName('PY_YM').Value := CQuery.FieldByName('PY_YM').AsString;
                     Parameters.ParamByName('BASIC_PY').Value := CQuery.FieldByName('tmo_PYMT_BON').AsInteger;
                     Parameters.ParamByName('DUTY_ALW').Value := CQuery.FieldByName('tmo_DUTY_ALW').AsInteger;
                     Parameters.ParamByName('JOB_ALW').Value := CQuery.FieldByName('tmo_JOB_ALW').AsInteger;
                     Parameters.ParamByName('TECH_ALW').Value := CQuery.FieldByName('tmo_TECH_ALW').AsInteger;
                     Parameters.ParamByName('LTERM_ALW').Value := CQuery.FieldByName('tmo_LTERM_ALW').AsInteger;
                     Parameters.ParamByName('SPEC_ALW').Value := CQuery.FieldByName('tmo_SPEC_ALW').AsInteger;
                     Parameters.ParamByName('DNGR_ALW').Value := CQuery.FieldByName('tmo_DNGR_ALW').AsInteger;
                     Parameters.ParamByName('TRAF_SPRT_M').Value := CQuery.FieldByName('tmo_TRAF_SPRT_M').AsInteger;
                     Parameters.ParamByName('TRT_ALW').Value := CQuery.FieldByName('tmo_TRT_ALW').AsInteger;
                     Parameters.ParamByName('PRTRT_ALW').Value := CQuery.FieldByName('tmo_PRTRT_ALW').AsInteger;
                     Parameters.ParamByName('MEAL_SPRT_M').Value := CQuery.FieldByName('tmo_MEAL_SPRT_M').AsInteger;
                     Parameters.ParamByName('LVSPRT_ALW').Value := CQuery.FieldByName('tmo_LVSPRT_ALW').AsInteger;
                     Parameters.ParamByName('FXMN_ALW').Value := CQuery.FieldByName('tmo_FXMN_ALW').AsInteger;
                     Parameters.ParamByName('HOLI_ALW').Value := CQuery.FieldByName('tmo_HOLI_ALW').AsInteger;
                     Parameters.ParamByName('OT_ALW').Value := CQuery.FieldByName('tmo_OT_ALW').AsInteger;
                     Parameters.ParamByName('NGT_ALW').Value := CQuery.FieldByName('tmo_NGT_ALW').AsInteger;
                     Parameters.ParamByName('MNTR_ALW').Value := CQuery.FieldByName('tmo_MNTR_ALW').AsInteger;
                     Parameters.ParamByName('AUDT_ALW').Value := CQuery.FieldByName('tmo_AUDT_ALW').AsInteger;
                     Parameters.ParamByName('NNGT_ALW').Value := CQuery.FieldByName('tmo_NNGT_ALW').AsInteger;
                     Parameters.ParamByName('COO_TRT_ALW').Value := CQuery.FieldByName('tmo_COO_TRT_ALW').AsInteger;
                     Parameters.ParamByName('OTH2_ALW').Value := CQuery.FieldByName('tmo_OTH2_ALW').AsInteger;
                     //                            Parameters.ParamByName('OTH2_ALW').Value := CQuery.FieldByName('tmo_OTH2_ALW').AsInteger;
                     Parameters.ParamByName('DWOO_ALW').Value := CQuery.FieldByName('tmo_DWOO_ALW').AsInteger;
                     Parameters.ParamByName('PROF_RSRCH').Value := CQuery.FieldByName('tmo_PROF_RSRCH').AsInteger;
                     Parameters.ParamByName('OTH_D_MN2').Value := CQuery.FieldByName('tmo_OTH_D_MN2').AsInteger;
                     Parameters.ParamByName('RSRCH_ALW').Value := CQuery.FieldByName('tmo_RSRCH_ALW').AsInteger;
                     Parameters.ParamByName('EDIT_DT').Value := DateToStr2(NOW);
                     Parameters.ParamByName('EDIT_ID').Value := s_UserId;
                     Parameters.ParamByName('SP_P_ALW').Value := CQuery.FieldByName('tmo_SP_P_ALW').AsInteger;
                     //                            Parameters.ParamByName('SP_C_ALW').Value := CQuery.FieldByName('tmo_SP_C_ALW').AsInteger;
                     ExecSql;
                  end;
                  Next;
               end;
            end;
         end;
      end;
   except on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   Result := iResult;
end;

function TGB6011S.Average_Bnssum(sid, sYear: string): double;
var
   iResult, nTemp01, nTemp02: Double;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
begin
   iResult := 0;
   sbf_pydt := '';
   //2. 상여금,연차수당을 구한다.
   sMaxpy_dt := Max_Pydt(sid, sYear);
   if sMaxpy_dt <> '' then
   begin
      sMaxpy_dt := Copy(sMaxpy_dt, 1, 4) + '%';
      sNextYear := '';
      sNextYear := IntToStr(StrToInt(Copy(sMaxpy_dt, 1, 4)) + 1) + '%';
      with CQuery do
      begin
         Sql.Clear;
         Sql.Add('  SELECT CONVERT(NUMERIC,ROUND((SUM(tmo_BNS) / 12),-1),0) FROM ( ');
         // 상여,특별상여,가계지원,정근,대민지원,연차,보전
         Sql.Add('  SELECT  SUM(BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + OTH1_ALW + TVAC_BON)   tmo_BNS  FROM GBMOSALT  ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('    AND PY_DT LIKE ' + QuotedStr(sMaxpy_dt) + '');
         Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) <= 0              ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
         Sql.Add('  UNION ALL ');
         Sql.Add('  SELECT  SUM(NOREST_ALW + NPEN_DCSN)   tmo_BNS  FROM GBMOSALT  ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('    AND PY_DT LIKE ' + QuotedStr(sNextYear) + '');
         Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) > 0               ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
         Sql.Add('  ) A  ');
         Open;
         nTemp02 := 0;
         if RecordCount > 0 then
         begin
            iResult := Fields[0].AsFloat;
         end;
      end;
   end;
   Result := iResult;
end;

function TGB6011S.Average_Bnssum1(sid, adjmt_dt: string): double;
var
   iResult, nTemp01, nTemp02: Double;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
begin
   iResult := 0;
   sbf_pydt := '';
   with CQuery do
   begin
      Sql.Clear;
      // 상여,특별상여,가계지원,정근,대민지원,연차,보전
      Sql.Add('  SELECT  SUM(BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + OTH1_ALW + TVAC_BON + NOREST_ALW + NPEN_DCSN + SP_C_ALW)  / 12   tmo_BNS  FROM GBREMNDT  ');
      Sql.Add('  WHERE 1 = 1 ');
      Sql.Add('    AND ADJMT_DT LIKE ' + QuotedStr(adjmt_dt) + '');
      Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
      Open;
      if RecordCount > 0 then
      begin
         iResult := Fields[0].AsFloat;
      end;
   end;
   Result := iResult;
end;

function TGB6011S.Average_Bnssum_Calc(sid, sjobtype, adjmt_dt: string): double;
{
var
    iResult, nTemp01, nTemp02, nTemp03, nTemp04: Double;
    sMaxpy_dt, sbf_pydt, sNextYear, ws_jobtype: string;
begin
    iResult := 0;
    nTemp01 := 0;
    nTemp02 := 0;
    nTemp03 := 0;
    nTemp04 := 0;
    ws_jobtype := sjobtype;
    if ws_jobtype = '0' then
        ws_jobtype := '';

    sbf_pydt := '';
    with CQuery do
    begin
        Sql.Clear;
        // 상여 = (본봉 + 직책수당) * 350%
        // 상여 = (본봉) * 250%
        Sql.Add('  SELECT   SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN            ');
        Sql.Add('                   (PTM_PTMPY + PTM_OTPY) ELSE             ');
        Sql.Add('                   PYMT_BON END)     tmo_PYMT_BON      ,   ');
        Sql.Add('           SUM(DUTY_ALW)             tmo_DUTY_ALW          ');
        Sql.Add('   FROM GBMOSALT                                           ');
        Sql.Add('  WHERE PY_DT LIKE ''' + Copy(adjmt_dt, 1, 6) + '%'' ');
        Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
        Open;
        if RecordCount > 0 then
        begin
            //상여금 합계
            nTemp01 := Trunc((Fields[0].AsFloat + Fields[1].AsFloat) * 3.5);
            //가계지원비 합계
            nTemp02 := Trunc(Fields[0].AsFloat * 2.5);
            //효도휴가비 + 대민지원비 합계
            nTemp03 := Trunc(Fields[0].AsFloat * 0.5) + TVAC_BASE_MN + fn_get_pynmmt('E6', '02');
        end;
        //연월차
        Sql.Clear;
        Sql.Add('  SELECT  SUM(NOREST_ALW + NPEN_DCSN)   tmo_NOREST_ALW  FROM GBMOSALT  ');
        Sql.Add('  WHERE PY_DT LIKE ''' + Copy(adjmt_dt, 1, 4) + '%'' ');
        Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
        Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) > 0               ');
        Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
        Open;
        nTemp04 := Fields[0].AsFloat;

        if ws_jobtype <> '61' then
            iResult := Trunc((nTemp01 + nTemp02 + nTemp03 + nTemp04) / 12)
        else
            iResult := Trunc(TVAC_BASE_MN4 / 12); //단시간은 정해졌나벼..
    end;
    Result := iResult;
end;
}
var
   nTemp01, nTemp02: Double;
   iResult: Integer;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
   AQuery: TADOQuery;
   BQuery: TADOQuery;
begin
   iResult := 0;
   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GBDMS.ADOConnection1;
   AQuery.LockType := ltBatchOptimistic;
   BQuery := TADOQuery.Create(Application);
   BQuery.Connection := GBDMS.ADOConnection1;
   BQuery.LockType := ltBatchOptimistic;

   sbf_pydt := '';
   sMaxpy_dt := Max_Pydt(sid, adjmt_dt);
   if sMaxpy_dt <> '' then
   begin
      sMaxpy_dt := Copy(sMaxpy_dt, 1, 4) + '%';
      sNextYear := '';
      sNextYear := IntToStr(StrToInt(Copy(sMaxpy_dt, 1, 4)) + 1) + '%';
      with AQuery do
      begin
         Sql.Clear;
         // 상여,특별상여,가계지원,정근,대민지원,연차,보전
         Sql.Add('  SELECT CONVERT(NUMERIC,ROUND(((BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + OTH1_ALW + TVAC_BON + NOREST_ALW + NPEN_DCSN + SP_C_ALW) / 12),0),0) FROM ( ');
         Sql.Add('  SELECT  SUM(BNS) BNS, SUM(SPC_BNS) SPC_BNS,SUM(PTRAIN_MN) PTRAIN_MN, SUM(ATT_ALW) ATT_ALW  ');
         Sql.Add('         ,SUM(OTH1_ALW) OTH1_ALW,SUM(TVAC_BON) TVAC_BON,SUM(NOREST_ALW) NOREST_ALW,SUM(NPEN_DCSN) NPEN_DCSN,SUM(SP_C_ALW) SP_C_ALW FROM (  ');
         Sql.Add('  SELECT  SUM(BNS) BNS, SUM(SPC_BNS) SPC_BNS,SUM(PTRAIN_MN) PTRAIN_MN, SUM(ATT_ALW) ATT_ALW  ');
         Sql.Add('         ,SUM(OTH1_ALW) OTH1_ALW,SUM(TVAC_BON) TVAC_BON,SUM(NOREST_ALW) NOREST_ALW,SUM(NPEN_DCSN) NPEN_DCSN,SUM(SP_C_ALW) SP_C_ALW FROM GBMOSALT  ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('    AND PY_DT LIKE ' + QuotedStr(sMaxpy_dt) + '');
         Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) <= 0              ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
         Sql.Add('  UNION ALL ');
         Sql.Add('  SELECT  SUM(BNS) BNS, SUM(SPC_BNS) SPC_BNS,SUM(PTRAIN_MN) PTRAIN_MN, SUM(ATT_ALW) ATT_ALW  ');
         Sql.Add('         ,SUM(OTH1_ALW) OTH1_ALW,SUM(TVAC_BON) TVAC_BON,SUM(NOREST_ALW) NOREST_ALW,SUM(NPEN_DCSN) NPEN_DCSN,SUM(SP_C_ALW) SP_C_ALW FROM GBMOSALT  ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('    AND PY_DT LIKE ' + QuotedStr(sNextYear) + '');
         Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) > 0               ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
         Sql.Add('  ) A ) B ');
         Memo1.Text := Sql.Text;
         Open;
         if RecordCount > 0 then
         begin
            sMaxpy_dt := '';
            sMaxpy_dt := MaxDatail_YYYYMM(sid, DateToStr2(dtp_Adj_Dt.DateTime));
            nTemp01 := Fields[0].AsFloat;
//            iResult := Trunc((nTemp01) / 12)
            iResult := Trunc(nTemp01);
         end;
      end;
   end;
   AQuery.Destroy;
   BQuery.Destroy;
   Result := iResult;
end;

function TGB6011S.Average_pytsum(sid, adjmt_dt: string): double;
var
   iResult, nTemp01, nTemp02: Double;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
begin
   iResult := 0;
   sbf_pydt := '';
   with CQuery do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  SUM(MNTR_ALW + BASIC_PY + DNGR_ALW + TRT_ALW + SPEC_ALW +  ');
      Sql.Add('          LTERM_ALW + OT_ALW + HOLI_ALW + NGT_ALW + NNGT_ALW + COO_TRT_ALW + DUTY_ALW +  ');
      Sql.Add('          TECH_ALW + LVSPRT_ALW + DWOO_ALW + AUDT_ALW + OTH2_ALW - OTH_D_MN2 + MEAL_SPRT_M +  ');
      Sql.Add('          TRAF_SPRT_M + PRTRT_ALW + SP_P_ALW)  / 3   tmo_PYTSUM  FROM GBREMNDT  ');
      Sql.Add('  WHERE 1 = 1 ');
      Sql.Add('    AND ADJMT_DT LIKE ' + QuotedStr(adjmt_dt) + '');
      Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
      Open;
      if RecordCount > 0 then
      begin
         iResult := Fields[0].AsFloat;
      end;
   end;
   Result := iResult;
end;

function TGB6011S.Average_pytsum1(sid, sjobtype, adjmt_dt: string): double;
var
   iResult, nTemp01, nTemp02: Double;
   sMaxpy_dt, sbf_pydt, sNextYear, ws_jobtype: string;
begin
   iResult := 0;
   sbf_pydt := '';
   sbf_pydt := '';
   sMaxpy_dt := '';
   sMaxpy_dt := Max_Pydt(sid, adjmt_dt);
   ws_jobtype := sjobtype;
   if ws_jobtype = '0' then
      ws_jobtype := '';

   //기본급+위험+장기근속+직책+기술+출납+가계보조+대우+별정+감사+보건수당+급식보조+교통보조  ==> 정산월 합계
   //(시간외+통상야근+휴일수당+야간가산금) => 직전 3개월치 / 3
   if sMaxpy_dt <> '' then
   begin
      {
          if ws_jobtype <> '61' then
              sbf_pydt := Copy(getBeForeMonth('-2', sMaxpy_dt), 1, 6) + '01'
          else
              sbf_pydt := sMaxpy_dt;
          with CQuery do
          begin
              Sql.BeginUpdate;
              Sql.Clear;
              Sql.Add('  SELECT  SUM(tmo_PYMT_BON    + tmo_DUTY_ALW    + tmo_SPEC_ALW    + tmo_FXMN_ALW    + tmo_LTERM_ALW   ');
              Sql.Add('            + tmo_LVSPRT_ALW  + tmo_MEAL_SPRT_M + tmo_TRAF_SPRT_M + tmo_DNGR_ALW    + tmo_DWOO_ALW    ');
              Sql.Add('            + tmo_AUDT_ALW    + tmo_MNTR_ALW    + tmo_OTH2_ALW    + tmo_TECH_ALW)      tmo_BASETSUM   ,   ');
              if ws_jobtype <> '61' then
                  Sql.Add('  CONVERT(NUMERIC,ROUND((SUM(tmo_HOLI_ALW  + tmo_OT_ALW    + tmo_NGT_ALW   + tmo_NNGT_ALW  + tmo_COO_TRT_ALW) / 3),-1),0)   tmo_OTTSUM  FROM (  ')
              else
                  Sql.Add('  SUM(tmo_HOLI_ALW  + tmo_OT_ALW    + tmo_NGT_ALW   + tmo_NNGT_ALW  + tmo_COO_TRT_ALW)   tmo_OTTSUM  FROM (  ');
              Sql.Add('  SELECT      SUBSTRING(PY_DT,1,6)  PY_YM , ');
              Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉     2 */    ');
              Sql.Add('                         (PTM_PTMPY + PTM_OTPY) ELSE                         ');
              Sql.Add('                         PYMT_BON END)     tmo_PYMT_BON      ,              ');
              Sql.Add('              SUM(DUTY_ALW + SP_C_ALW)     tmo_DUTY_ALW      ,   /*직책수당+별정직책*/  ');
              Sql.Add('              SUM(SEC_ALW + SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW      ,   /*별정수당+별정전문직*/     ');
              Sql.Add('              SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW      ,   /*정액수당(교수직치과성과급)*/  ');
              Sql.Add('              SUM(LTERM_ALW)               tmo_LTERM_ALW     ,   /*장기근속수당*/   ');
              Sql.Add('              SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW    ,   /*가계보조수당*/   ');
              Sql.Add('              SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M   ,   /*급식보조비*/     ');
              Sql.Add('              SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M   ,   /*교통보조비*/     ');
              Sql.Add('              SUM(DNGR_ALW)                tmo_DNGR_ALW      ,   /*위험수당*/       ');
              Sql.Add('              SUM(TECH_ALW)                tmo_TECH_ALW      ,   /*기술수당(교수직연구비)*/  ');
              Sql.Add('              SUM(DWOO_ALW)                tmo_DWOO_ALW      ,   /*대우수당*/       ');
              Sql.Add('              SUM(AUDT_ALW)                tmo_AUDT_ALW      ,   /*감사수당*/       ');
              Sql.Add('              SUM(MNTR_ALW)                tmo_MNTR_ALW      ,   /*보건*/     ');
              Sql.Add('              SUM(OTH2_ALW)                tmo_OTH2_ALW      ,   /*보건*/     ');
              Sql.Add('              0                            tmo_HOLI_ALW      ,   /*휴일근무수당*/   ');
              Sql.Add('              0                            tmo_OT_ALW        ,   /*시간외수당*/     ');
              Sql.Add('              0                            tmo_NGT_ALW       ,   /*야근수당*/       ');
              Sql.Add('              0                            tmo_NNGT_ALW      ,   /*통상야근수당*/    ');
              Sql.Add('              0                            tmo_COO_TRT_ALW       /*야간가산*/     ');
              Sql.Add('        FROM GBMOSALT                                                               ');
              Sql.Add('  WHERE  PY_DT LIKE ''' + Copy(sMaxpy_dt, 1, 6) + '%'' '); //해당월이전 최종일자에 대한 급여 항목 조회...
              //Sql.Add('  WHERE  PY_DT LIKE ''' + Copy(adjmt_dt, 1, 6) + '%'' ');
              Sql.Add('  AND ID = ' + QuotedStr(sid) + '  ');
              Sql.Add('  AND PY_CD = ''1'' ');
              Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,6)                                         ');
              Sql.Add('  UNION ALL                                                                         ');
              Sql.Add('  SELECT      SUBSTRING(PY_DT,1,4)         PY_YM ,                                        ');
              Sql.Add('              0                            tmo_PYMT_BON      ,              ');
              Sql.Add('              0                            tmo_DUTY_ALW      ,   /*직책수당+별정직책*/  ');
              Sql.Add('              0                            tmo_SPEC_ALW      ,   /*별정수당+별정전문직*/     ');
              Sql.Add('              0                            tmo_FXMN_ALW      ,   /*정액수당(교수직치과성과급)*/  ');
              Sql.Add('              0                            tmo_LTERM_ALW     ,   /*장기근속수당*/   ');
              Sql.Add('              0                            tmo_LVSPRT_ALW    ,   /*가계보조수당*/   ');
              Sql.Add('              0                            tmo_MEAL_SPRT_M   ,   /*급식보조비*/     ');
              Sql.Add('              0                            tmo_TRAF_SPRT_M   ,   /*교통보조비*/     ');
              Sql.Add('              0                            tmo_DNGR_ALW      ,   /*위험수당*/       ');
              Sql.Add('              0                            tmo_TECH_ALW      ,   /*기술수당(교수직연구비)*/  ');
              Sql.Add('              0                            tmo_DWOO_ALW      ,   /*대우수당*/       ');
              Sql.Add('              0                            tmo_AUDT_ALW      ,   /*감사수당*/       ');
              Sql.Add('              0                            tmo_MNTR_ALW      ,   /*보건*/     ');
              Sql.Add('              0                            tmo_OTH2_ALW      ,   /*보건*/     ');
              Sql.Add('              SUM(HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW      ,   /*휴일근무수당*/   ');
              Sql.Add('              SUM(OT_ALW)                  tmo_OT_ALW        ,   /*시간외수당*/     ');
              Sql.Add('              SUM(NGT_ALW)                 tmo_NGT_ALW       ,   /*야근수당*/       ');
              Sql.Add('              SUM(NNGT_ALW)                tmo_NNGT_ALW      ,   /*통상야근수당*/   ');
              Sql.Add('              SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW       /*야간가산*/     ');
              Sql.Add('        FROM GBMOSALT                                                   ');
              Sql.Add('  WHERE 1 = 1 ');
              Sql.Add('  AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '');
              Sql.Add('  AND ID = ' + QuotedStr(sid) + '  ');
              Sql.Add('  AND PY_CD = ''1'' ');
              Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4),IN_HOSPI_DT ');
              Sql.Add('  ) A ');
  }
      if ws_jobtype <> '61' then
      begin
          sbf_pydt := Copy(getBeForeMonth('-2', sMaxpy_dt), 1, 6) + '01';
      end
      else if (ws_jobtype = '61') and (Copy(sMaxpy_dt, 5, 2) = '12') then
      begin
          sbf_pydt := Copy(getBeForeMonth('-1', sMaxpy_dt), 1, 6) + '01';
          sMaxpy_dt := IntToStr(StrToInt(Copy(sMaxpy_dt, 1, 4)) + 1) + '0131';
      end
      else if (ws_jobtype = '61') and (Copy(sMaxpy_dt, 5, 2) <> '12') then
      begin
          sbf_pydt := Copy(getBeForeMonth('-1', sMaxpy_dt), 1, 6) + '01';
          sMaxpy_dt := Copy(sMaxpy_dt, 1, 4) + IntToStr(StrToInt(Copy(sMaxpy_dt, 5, 2)) + 1) + '31';
      end;

      //sbf_pydt := Copy(getBeForeMonth('-2', sMaxpy_dt), 1, 6) + '01';
{  // 2007-12-28 임금 총액 산정 시 모두 소급 차액분을 더해준다.
      with CQuery do
      begin
         Sql.BeginUpdate;
         Sql.Clear;
         Sql.Add('  SELECT  CONVERT(NUMERIC,ROUND((SUM(tmo_MNTR_ALW + tmo_PYMT_BON + tmo_DNGR_ALW + tmo_TRT_ALW + tmo_SPEC_ALW +  ');
         Sql.Add('          tmo_LTERM_ALW + tmo_OT_ALW + tmo_HOLI_ALW + tmo_NGT_ALW + tmo_NNGT_ALW + tmo_COO_TRT_ALW + tmo_DUTY_ALW +  ');
         Sql.Add('          tmo_TECH_ALW + tmo_LVSPRT_ALW + tmo_DWOO_ALW + tmo_AUDT_ALW + tmo_OTH2_ALW - tmo_OTH_D_MN2 + tmo_MEAL_SPRT_M +  ');
         Sql.Add('          tmo_TRAF_SPRT_M + tmo_PRTRT_ALW + tmo_SP_P_ALW)  / 3),0),0)   tmo_PYTSUM  FROM (  ');
         Sql.Add('  SELECT      SUBSTRING(PY_DT,1,6)  PY_YM ,IN_HOSPI_DT, ');
         Sql.Add('              SUM(PY_T_SUM)                tmo_PY_T_SUM      ,   /*급여총액 0 */    ');
         Sql.Add('              SUM(PYMT_HUND)               tmo_PYMT_HUND     ,   /*본봉100% 1 */    ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉     2 */    ');
         Sql.Add('                         (PTM_PTMPY + PTM_OTPY) ELSE                         ');
         Sql.Add('                         PYMT_BON END)     tmo_PYMT_BON      ,              ');
         Sql.Add('              SUM(DUTY_ALW)                tmo_DUTY_ALW      ,   /*직책수당*/  ');
         Sql.Add('              SUM(JOB_ALW)                 tmo_JOB_ALW       ,   /*직무수당*/    ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/    ');
         Sql.Add('                  0 ELSE  TRT_ALW END )    tmo_TRT_ALW       ,                   ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/');
         Sql.Add('                  0 ELSE  PRTRT_ALW END)   tmo_PRTRT_ALW     ,                   ');
         Sql.Add('              SUM(TECH_ALW)                tmo_TECH_ALW      ,   /*기술수당(교수직연구비)*/  ');
         Sql.Add('              SUM(PROF_RSRCH)              tmo_PROF_RSRCH    ,   /*기술수당(교수직연구비)*/  ');
         Sql.Add('              SUM(SEC_ALW + SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW      ,   /*비서수당+별정수당+별정전문직*/     ');
         Sql.Add('              SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW      ,   /*정액수당(교수직치과성과급)*/  ');
         Sql.Add('              SUM(LTERM_ALW)               tmo_LTERM_ALW     ,   /*장기근속수당*/   ');
         Sql.Add('              SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW    ,   /*가계보조수당*/   ');
         Sql.Add('              SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M   ,   /*급식보조비*/     ');
         Sql.Add('              SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M   ,   /*교통보조비*/     ');
         Sql.Add('              SUM(FAMLY_ALW)               tmo_FAMLY_ALW     ,   /*가족수당*/       ');
         Sql.Add('              SUM(DNGR_ALW)                tmo_DNGR_ALW      ,   /*위험수당*/       ');
         Sql.Add('              SUM(OTHER_PY1)               tmo_OTHER_PY1     ,   /*기타지급1*/      ');
         Sql.Add('              SUM(OTHER_PY2)               tmo_OTHER_PY2     ,   /*기타지급2*/      ');
         Sql.Add('              SUM(TEEN_FEE)                tmo_TEEN_FEE      ,   /*중고학자금*/     ');
         Sql.Add('              SUM(UNIV_SPRT)               tmo_UNIV_SPRT     ,   /*대학학비보조*/   ');
         Sql.Add('              SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW      ,   /*업무보조비+별정업무보조*/ ');
         Sql.Add('              SUM(HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW      ,   /*휴일근무수당*/   ');
         Sql.Add('              SUM(OT_ALW)                  tmo_OT_ALW        ,   /*시간외수당*/     ');
         Sql.Add('              SUM(NGT_ALW)                 tmo_NGT_ALW       ,   /*야근수당*/       ');
         Sql.Add('              SUM(NNGT_ALW)                tmo_NNGT_ALW      ,   /*통상야근수당*/   ');
         Sql.Add('              SUM(BNS)                     tmo_BNS           ,   /*상여금*/         ');
         Sql.Add('              SUM(SPC_BNS)                 tmo_SPC_BNS       ,   /*특별상여금*/     ');
         Sql.Add('              SUM(PTRAIN_MN)               tmo_PTRAIN_MN     ,   /*체력단련비*/     ');
         Sql.Add('              SUM(ATT_ALW)                 tmo_ATT_ALW       ,   /*정근수당*/       ');
         Sql.Add('              SUM(INCNTIV)                 tmo_INCNTIV       ,   /*성과급*/         ');
         Sql.Add('              SUM(NOREST_ALW)              tmo_NOREST_ALW    ,   /*연월차수당*/     ');
         Sql.Add('              SUM(TVAC_BON)                tmo_TVAC_BON      ,   /*명절휴가비*/     ');
         Sql.Add('              SUM(RSRCH_ALW)               tmo_RSRCH_ALW     ,   /*연구보조비*/     ');
         Sql.Add('              SUM(NT_TEACH_S)              tmo_NT_TEACH_S    ,   /*국고교원보조*/   ');
         Sql.Add('              SUM(FX_EDU_S)                tmo_FX_EDU_S      ,   /*정액교육지원비*/ ');
         Sql.Add('              SUM(DWOO_ALW)                tmo_DWOO_ALW      ,   /*대우수당*/       ');
         Sql.Add('              SUM(AUDT_ALW)                tmo_AUDT_ALW      ,                       ');
         Sql.Add('              SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH    ,   /*교재연구비*/     ');
         Sql.Add('              SUM(MNTR_ALW)                tmo_MNTR_ALW      ,   /*보건*/     ');
         Sql.Add('              SUM(SP_P_ALW)                tmo_SP_P_ALW      ,   /*업무연구수당*/   ');
         Sql.Add('              CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN   ');
         Sql.Add('                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN SUM(OTH2_ALW)/3 ELSE SUM(OTH2_ALW) END) ');
         Sql.Add('              ELSE SUM(OTH2_ALW)  END   tmo_OTH2_ALW      ,   /*보건*/     ');
         Sql.Add('              SUM(OTH_D_MN1)               tmo_OTH_D_MN1     ,   /*생휴*/     ');
         Sql.Add('              SUM(OTH_D_MN2)               tmo_OTH_D_MN2     ,   /*생휴*/     ');
         Sql.Add('              SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW   ,   /*교재연구비*/     ');
         Sql.Add('              SUM(TVAC_WKALW)              tmo_TVAC_WKALW        /*명절근무수당*/   ');
         Sql.Add('        FROM GBMOSALT                                                   ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('  AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '');
         Sql.Add('  AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('  AND PY_CD = ''1'' ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,6),IN_HOSPI_DT ');
         Sql.Add('  ) A ');
}
      with CQuery do
      begin
         Sql.BeginUpdate;
         Sql.Clear;
            Sql.Add('SELECT  CONVERT(NUMERIC,ROUND(( SUM(     ');
//            Sql.Add('A.tmo_PY_T_SUM_1 	  + 	isnull(B.tmo_PY_T_SUM_2		, 0)   + ');
//            Sql.Add('A.tmo_PYMT_HUND_1 	+ 	isnull(B.tmo_PYMT_HUND_2	, 0)   + ');
            Sql.Add('A.tmo_PYMT_BON_1 	  + 	isnull(B.tmo_PYMT_BON_2		, 0)   + ');
            Sql.Add('A.tmo_DUTY_ALW_1 	  + 	isnull(B.tmo_DUTY_ALW_2		, 0)   + ');
//            Sql.Add('A.tmo_JOB_ALW_1 	  + 	isnull(B.tmo_JOB_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_TRT_ALW_1 	  + 	isnull(B.tmo_TRT_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_PRTRT_ALW_1 	+ 	isnull(B.tmo_PRTRT_ALW_2	, 0)   + ');
            Sql.Add('A.tmo_TECH_ALW_1 	  + 	isnull(B.tmo_TECH_ALW_2		, 0)   + ');
//            Sql.Add('A.tmo_PROF_RSRCH_1 	+ 	isnull(B.tmo_PROF_RSRCH_2	, 0)   + ');
            Sql.Add('A.tmo_SPEC_ALW_1 	  + 	isnull(B.tmo_SPEC_ALW_2		, 0)   + ');
//            Sql.Add('A.tmo_FXMN_ALW_1 	  + 	isnull(B.tmo_FXMN_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_LTERM_ALW_1 	+ 	isnull(B.tmo_LTERM_ALW_2	, 0)   + ');
            Sql.Add('A.tmo_LVSPRT_ALW_1 	+ 	isnull(B.tmo_LVSPRT_ALW_2	, 0)   + ');
            Sql.Add('A.tmo_MEAL_SPRT_M_1 + 	isnull(B.tmo_MEAL_SPRT_M_2, 0)   + ');
            Sql.Add('A.tmo_TRAF_SPRT_M_1 +	  isnull(B.tmo_TRAF_SPRT_M_2, 0)   + ');
//            Sql.Add('A.tmo_FAMLY_ALW_1 	+ 	isnull(B.tmo_FAMLY_ALW_2	, 0)   + ');
            Sql.Add('A.tmo_DNGR_ALW_1  	+ 	isnull(B.tmo_DNGR_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_OTHER_PY1_1 	+ 	isnull(B.tmo_OTHER_PY1_2	, 0)   + ');
//            Sql.Add('A.tmo_OTHER_PY2_1 	+ 	isnull(B.tmo_OTHER_PY2_2	, 0)   + ');
//            Sql.Add('A.tmo_TEEN_FEE_1  	+ 	isnull(B.tmo_TEEN_FEE_2		, 0)   + ');
//            Sql.Add('A.tmo_UNIV_SPRT_1  	+ 	isnull(B.tmo_UNIV_SPRT_2	, 0)   + ');
//            Sql.Add('A.tmo_PRMT_ALW_1  	+ 	isnull(B.tmo_PRMT_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_HOLI_ALW_1 	  + 	isnull(B.tmo_HOLI_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_OT_ALW_1 	    + 	isnull(B.tmo_OT_ALW_2		  , 0)   + ');
            Sql.Add('A.tmo_NGT_ALW_1 	  + 	isnull(B.tmo_NGT_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_NNGT_ALW_1  	+ 	isnull(B.tmo_NNGT_ALW_2		, 0)   + ');
//            Sql.Add('A.tmo_BNS_1   		  + 	isnull(B.tmo_BNS_2		    , 0)   + ');
//            Sql.Add('A.tmo_SPC_BNS_1  	  + 	isnull(B.tmo_SPC_BNS_2		, 0)   + ');
//            Sql.Add('A.tmo_PTRAIN_MN_1  	+ 	isnull(B.tmo_PTRAIN_MN_2	, 0)   + ');
//            Sql.Add('A.tmo_ATT_ALW_1  	  + 	isnull(B.tmo_ATT_ALW_2		, 0)   + ');
//            Sql.Add('A.tmo_INCNTIV_1  	  +  	isnull(B.tmo_INCNTIV_2		, 0)   + ');
//            Sql.Add('A.tmo_NOREST_ALW_1 	+ 	isnull(B.tmo_NOREST_ALW_2	, 0)   + ');
//            Sql.Add('A.tmo_TVAC_BON_1   	+ 	isnull(B.tmo_TVAC_BON_2		, 0)   + ');
//            Sql.Add('A.tmo_RSRCH_ALW_1  	+ 	isnull(B.tmo_RSRCH_ALW_2	, 0)   + ');
//            Sql.Add('A.tmo_NT_TEACH_S_1  + 	isnull(B.tmo_NT_TEACH_S_2	, 0)   + ');
//            Sql.Add('A.tmo_FX_EDU_S_1 	  + 	isnull(B.tmo_FX_EDU_S_2		, 0)   + ');
            Sql.Add('A.tmo_DWOO_ALW_1  	+ 	isnull(B.tmo_DWOO_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_AUDT_ALW_1  	+ 	isnull(B.tmo_AUDT_ALW_2		, 0)   + ');
//            Sql.Add('A.tmo_TEXT_RSRCH_1 	+ 	isnull(B.tmo_TEXT_RSRCH_2	, 0)   + ');
            Sql.Add('A.tmo_MNTR_ALW_1  	+ 	isnull(B.tmo_MNTR_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_SP_P_ALW_1  	+	  isnull(B.tmo_SP_P_ALW_2		, 0)   + ');
            Sql.Add('A.tmo_OTH2_ALW_1  	+ 	isnull(B.tmo_OTH2_ALW_2 	, 0)   + ');
            Sql.Add('A.tmo_OTH_D_MN1_1  	+	  isnull(B.tmo_OTH_D_MN1_2 	, 0)   - ');
            Sql.Add('A.tmo_OTH_D_MN2_1  	-	  isnull(B.tmo_OTH_D_MN2_2 	, 0)   + ');
            Sql.Add('A.tmo_COO_TRT_ALW_1 +	  isnull(B.tmo_COO_TRT_ALW_2, 0)) / 3),0),0)  tmo_PYTSUM FROM    ');
//            Sql.Add('A.tmo_TVAC_WKALW_1  +	  isnull(B.tmo_TVAC_WKALW_2 , 0)) / 3),0),0)  tmo_PYTSUM FROM    ');
         Sql.Add('( SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,              ');
         Sql.Add('              SUM(PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */    ');
         Sql.Add('              SUM(PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */    ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉     2 */    ');
         Sql.Add('                         (PTM_PTMPY + PTM_OTPY) ELSE                                ');
         Sql.Add('                         PYMT_BON END)     tmo_PYMT_BON_1      ,                      ');
         Sql.Add('              SUM(DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/       ');
         Sql.Add('              SUM(JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/       ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/       ');
         Sql.Add('                         0 ELSE                                                     ');
         Sql.Add('                         TRT_ALW END)      tmo_TRT_ALW_1       ,                      ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/   ');
         Sql.Add('                         0 ELSE                                                     ');
         Sql.Add('                         PRTRT_ALW END)    tmo_PRTRT_ALW_1     ,                      ');
         Sql.Add('              SUM(TECH_ALW)     tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)*/    ');
         Sql.Add('              SUM(PROF_RSRCH)              tmo_PROF_RSRCH_1    ,   /*기술수당(교수직연구비)*/  ');
         Sql.Add('              SUM(SEC_ALW + SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW_1      ,   /*비서수당+대우수당+별정수당*/     ');
         Sql.Add('              SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/  ');
         Sql.Add('              SUM(LTERM_ALW)               tmo_LTERM_ALW_1     ,   /*장기근속수당*/   ');
         Sql.Add('              SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/   ');
         Sql.Add('              SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/     ');
         Sql.Add('              SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1  ,   /*교통보조비*/     ');
         Sql.Add('              SUM(FAMLY_ALW)               tmo_FAMLY_ALW_1     ,   /*가족수당*/       ');
         Sql.Add('              SUM(DNGR_ALW)                tmo_DNGR_ALW_1      ,   /*위험수당*/       ');
         Sql.Add('              SUM(OTHER_PY1)               tmo_OTHER_PY1_1     ,   /*기타지급1*/      ');
         Sql.Add('              SUM(OTHER_PY2)               tmo_OTHER_PY2_1     ,   /*기타지급2*/      ');
         Sql.Add('              SUM(TEEN_FEE)                tmo_TEEN_FEE_1      ,   /*중고학자금*/     ');
         Sql.Add('              SUM(UNIV_SPRT)               tmo_UNIV_SPRT_1     ,   /*대학학비보조*/   ');
         Sql.Add('              SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW_1      ,   /*업무보조비+별정업무보조*/ ');
         Sql.Add('              SUM(HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당*/   ');
         Sql.Add('              SUM(OT_ALW)                  tmo_OT_ALW_1        ,   /*시간외수당*/     ');
         Sql.Add('              SUM(NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야근수당*/       ');
         Sql.Add('              SUM(NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야근수당*/   ');
         Sql.Add('              SUM(BNS)                     tmo_BNS_1           ,   /*상여금*/         ');
         Sql.Add('              SUM(SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/     ');
         Sql.Add('              SUM(PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*체력단련비*/     ');
         Sql.Add('              SUM(ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/       ');
         Sql.Add('              SUM(INCNTIV)                 tmo_INCNTIV_1       ,   /*성과급*/         ');
         Sql.Add('              SUM(NOREST_ALW)              tmo_NOREST_ALW_1    ,   /*연월차수당*/     ');
         Sql.Add('              SUM(TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비*/     ');
         Sql.Add('              SUM(RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/     ');
         Sql.Add('              SUM(NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*국고교원보조*/   ');
         Sql.Add('              SUM(FX_EDU_S)                tmo_FX_EDU_S_1      ,   /*정액교육지원비*/ ');
         Sql.Add('              SUM(DWOO_ALW)                tmo_DWOO_ALW_1      ,   /*대우수당*/       ');
         Sql.Add('              SUM(AUDT_ALW)                tmo_AUDT_ALW_1      ,                      ');
         Sql.Add('              SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH_1    ,   /*교재연구비*/     ');
         Sql.Add('              SUM(MNTR_ALW)                tmo_MNTR_ALW_1      ,   /*보건*/           ');
         Sql.Add('              SUM(SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/   ');
         //                Sql.Add('              SUM(SP_C_ALW)                tmo_SP_C_ALW      ,   /*업무지원비*/     ');
         Sql.Add('              CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                            ');
         Sql.Add('                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN SUM(OTH2_ALW)/3 ELSE SUM(OTH2_ALW) END) ');
         Sql.Add('              ELSE SUM(OTH2_ALW)  END   tmo_OTH2_ALW_1      ,   /*보건*/              ');
         Sql.Add('              SUM(OTH_D_MN1)               tmo_OTH_D_MN1_1     ,   /*생휴*/           ');
         Sql.Add('              SUM(OTH_D_MN2)               tmo_OTH_D_MN2_1     ,   /*생휴*/           ');
         Sql.Add('              SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*교재연구비*/     ');
         Sql.Add('              SUM(TVAC_WKALW)              tmo_TVAC_WKALW_1        /*명절근무수당*/   ');
         Sql.Add('        FROM GBMOSALT                                                               ');
         Sql.Add('       WHERE 1 = 1 ');
         Sql.Add('         AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '');
         Sql.Add('         AND ID = ' + QuotedStr(sid) + '');
         Sql.Add('         AND PY_CD = ''1'' ');
         Sql.Add('       GROUP BY SUBSTRING(PY_DT,1,6),IN_HOSPI_DT                                   ) A,');
         Sql.Add('(  SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_2 ,IN_HOSPI_DT IN_HOSPI_DT_2,                            ');
         Sql.Add('              SUM(PY_T_SUM)                tmo_PY_T_SUM_2      ,   /*급여총액 0 */    ');
         Sql.Add('              SUM(PYMT_HUND)               tmo_PYMT_HUND_2     ,   /*본봉100% 1 */    ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉     2 */    ');
         Sql.Add('                         (PTM_PTMPY + PTM_OTPY) ELSE                                ');
         Sql.Add('                         PYMT_BON END)     tmo_PYMT_BON_2      ,                      ');
         Sql.Add('              SUM(DUTY_ALW)                tmo_DUTY_ALW_2      ,   /*직책수당*/       ');
         Sql.Add('              SUM(JOB_ALW)                 tmo_JOB_ALW_2       ,   /*직무수당*/       ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/       ');
         Sql.Add('                         0 ELSE                                                     ');
         Sql.Add('                         TRT_ALW END)      tmo_TRT_ALW_2       ,                      ');
         Sql.Add('              SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/   ');
         Sql.Add('                         0 ELSE                                                     ');
         Sql.Add('                         PRTRT_ALW END)    tmo_PRTRT_ALW_2     ,                      ');
         Sql.Add('              SUM(TECH_ALW)     tmo_TECH_ALW_2      ,   /*기술수당(교수직연구비)*/    ');
         Sql.Add('              SUM(PROF_RSRCH)              tmo_PROF_RSRCH_2    ,   /*기술수당(교수직연구비)*/  ');
         Sql.Add('              SUM(SEC_ALW + SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW_2      ,   /*비서수당+대우수당+별정수당*/     ');
         Sql.Add('              SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_2      ,   /*정액수당(교수직치과성과급)*/  ');
         Sql.Add('              SUM(LTERM_ALW)               tmo_LTERM_ALW_2     ,   /*장기근속수당*/   ');
         Sql.Add('              SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW_2    ,   /*가계보조수당*/   ');
         Sql.Add('              SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M_2   ,   /*급식보조비*/     ');
         Sql.Add('              SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M_2   ,   /*교통보조비*/     ');
         Sql.Add('              SUM(FAMLY_ALW)               tmo_FAMLY_ALW_2     ,   /*가족수당*/       ');
         Sql.Add('              SUM(DNGR_ALW)                tmo_DNGR_ALW_2      ,   /*위험수당*/       ');
         Sql.Add('              SUM(OTHER_PY1)               tmo_OTHER_PY1_2     ,   /*기타지급1*/      ');
         Sql.Add('              SUM(OTHER_PY2)               tmo_OTHER_PY2_2     ,   /*기타지급2*/      ');
         Sql.Add('              SUM(TEEN_FEE)                tmo_TEEN_FEE_2      ,   /*중고학자금*/     ');
         Sql.Add('              SUM(UNIV_SPRT)               tmo_UNIV_SPRT_2     ,   /*대학학비보조*/   ');
         Sql.Add('              SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW_2      ,   /*업무보조비+별정업무보조*/ ');
         Sql.Add('              SUM(HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_2      ,   /*휴일근무수당*/   ');
         Sql.Add('              SUM(OT_ALW)                  tmo_OT_ALW_2        ,   /*시간외수당*/     ');
         Sql.Add('              SUM(NGT_ALW)                 tmo_NGT_ALW_2       ,   /*야근수당*/       ');
         Sql.Add('              SUM(NNGT_ALW)                tmo_NNGT_ALW_2      ,   /*통상야근수당*/   ');
         Sql.Add('              SUM(BNS)                     tmo_BNS_2           ,   /*상여금*/         ');
         Sql.Add('              SUM(SPC_BNS)                 tmo_SPC_BNS_2       ,   /*특별상여금*/     ');
         Sql.Add('              SUM(PTRAIN_MN)               tmo_PTRAIN_MN_2     ,   /*체력단련비*/     ');
         Sql.Add('              SUM(ATT_ALW)                 tmo_ATT_ALW_2       ,   /*정근수당*/       ');
         Sql.Add('              SUM(INCNTIV)                 tmo_INCNTIV_2       ,   /*성과급*/         ');
         Sql.Add('              SUM(NOREST_ALW)              tmo_NOREST_ALW_2    ,   /*연월차수당*/     ');
         Sql.Add('              SUM(TVAC_BON)                tmo_TVAC_BON_2      ,   /*명절휴가비*/     ');
         Sql.Add('              SUM(RSRCH_ALW)               tmo_RSRCH_ALW_2     ,   /*연구보조비*/     ');
         Sql.Add('              SUM(NT_TEACH_S)              tmo_NT_TEACH_S_2    ,   /*국고교원보조*/   ');
         Sql.Add('              SUM(FX_EDU_S)                tmo_FX_EDU_S_2      ,   /*정액교육지원비*/ ');
         Sql.Add('              SUM(DWOO_ALW)                tmo_DWOO_ALW_2      ,   /*대우수당*/       ');
         Sql.Add('              SUM(AUDT_ALW)                tmo_AUDT_ALW_2      ,                      ');
         Sql.Add('              SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH_2    ,   /*교재연구비*/     ');
         Sql.Add('              SUM(MNTR_ALW)                tmo_MNTR_ALW_2      ,   /*보건*/           ');
         Sql.Add('              SUM(SP_P_ALW)                tmo_SP_P_ALW_2      ,   /*업무연구수당*/   ');
         //                Sql.Add('              SUM(SP_C_ALW)                tmo_SP_C_ALW      ,   /*업무지원비*/     ');
         Sql.Add('              CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                            ');
         Sql.Add('                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN SUM(OTH2_ALW)/3 ELSE SUM(OTH2_ALW) END) ');
         Sql.Add('              ELSE SUM(OTH2_ALW)  END   tmo_OTH2_ALW_2      ,   /*보건*/              ');
         Sql.Add('              SUM(OTH_D_MN1)               tmo_OTH_D_MN1_2     ,   /*생휴*/           ');
         Sql.Add('              SUM(OTH_D_MN2)               tmo_OTH_D_MN2_2     ,   /*생휴*/           ');
         Sql.Add('              SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW_2   ,   /*교재연구비*/     ');
         Sql.Add('              SUM(TVAC_WKALW)              tmo_TVAC_WKALW_2        /*명절근무수당*/   ');
         Sql.Add('        FROM GBCAMOSALT                                                               ');
         Sql.Add('       WHERE 1 = 1 ');
         Sql.Add('         AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '');
         Sql.Add('         AND ID = ' + QuotedStr(sid) + '');
         Sql.Add('         AND PY_CD = ''1'' ');
         Sql.Add('       GROUP BY SUBSTRING(PY_DT,1,6),IN_HOSPI_DT                                   ) B ');
         Sql.Add('WHERE A.PY_YM_1 *= B.PY_YM_2                                                           ');

         Sql.EndUpdate;
         Open;
         if RecordCount > 0 then
         begin
            //                iResult := Trunc(Fields[0].AsFloat + Fields[1].AsFloat);
            iResult := Trunc(Fields[0].AsFloat);
         end;
      end;
      Result := iResult;
   end;
end;

function TGB6011S.Max_Pydt(sid, sYear: string): string; ///급여 최종일자
var
   AQuery: TADOQuery;
   s_Year, iResult: string;
begin
   iResult := '';
   s_Year := Copy(sYear, 1, 6) + '%';
   //s_Year := Copy(sYear, 1, 4) + '%';
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT MAX(PY_DT)  FROM  GBMOSALT ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND ID = ' + QuotedStr(sid) + ' ');
         Sql.Add(' AND PY_DT LIKE ' + QuotedStr(s_Year) + ' ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := Fields[0].AsString;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := '';
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

procedure TGB6011S.sBitBtn6Click(Sender: TObject);
var
   s_FileName: string;
begin
   if sg_Grid.RowCount > 2 then
   begin
      Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
      Svdlg_File.Filter := 'XLS files (*.xls)|*.xls';
      Svdlg_File.FilterIndex := 1;

      if Svdlg_File.Execute then
      begin
         s_FileName := Svdlg_File.FileName;
         //AdvGridExcelIO1.XLSExport(s_FileName + '.xls');
         sg_Grid.SaveToXLS(s_FileName + '.xls');
         MessageDlg('PC저장을 완료하였습니다.', mtInformation, [mbOK], 0);
      end;
   end;
end;

//충당금 정산 상세 정보의 Max 값 가져오기...

function TGB6011S.MaxDatail_YYYYMM(sid, adjmt_dt: string): string;
var
   AQuery: TADOQuery;
   s_Year: string;
   iResult: string;
begin
   iResult := '199912';
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT MAX(PY_YM) FROM   GBREMNDT ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ID = ' + QuotedStr(Trim(sid)) + ' ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(adjmt_dt) + ' ');
         Open;
         iResult := Fields[0].AsString;
      end;
   except on E: Exception do
      begin
         iResult := '199912';
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function TGB6011S.Insert_gbbremnct(
   aID: string;
   aADJMT_DT: string;
   aJOBTYPE_CD: string;
   aNM: string;
   aSSN: string;
   aJOBTYPE1_CD: string;
   aPOSRK_CD: string;
   aCOST_UNT_CD: string;
   aPYSTEP: string;
   aIN_HOSPI_DT: string;
   aRET_DT: string;
   aMID_RET_DT: string;
   aMID_RET_DT2: string;
   aACCU_RET_M1_YR: string;
   aACCU_RET_M1_MON: string;
   aACCU_RET_M2_YR: string;
   aACCU_RET_M2_MON: string;
   aACCU_RET_M3_YR: string;
   aACCU_RET_M3_MON: string;
   aACCU_MON: string): integer;                   ///급여 최종일자
var
   AQuery: TADOQuery;
   s_Year: string;
   iResult: integer;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         if AllDelete.Checked = False then
         begin
            SQL.Clear;
            Sql.Add(' DELETE FROM   GBREMNMT ');
            Sql.Add(' WHERE 1 = 1 ');
            Sql.Add('   AND ID = ' + QuotedStr(Trim(aID)) + ' ');
            Sql.Add('   AND ADJMT_DT = ' + QuotedStr(aADJMT_DT) + ' ');
            ExecSql;
         end;
         SQL.Clear;
         Sql.Add('  INSERT INTO  GBREMNMT (                                       ');
         Sql.Add('                  ID            ,     /* 개인번호           */  ');
         Sql.Add('                  ADJMT_DT           ,  ');
         Sql.Add('                  JOBTYPE_CD         ,  ');
         Sql.Add('                  NM                 ,  ');
         Sql.Add('                  SSN                ,  ');
         Sql.Add('                  JOBTYPE1_CD        ,  ');
         Sql.Add('                  POSRK_CD           ,  ');
         Sql.Add('                  COST_UNT_CD        ,  ');
         Sql.Add('                  PYSTEP             ,  ');
         Sql.Add('                  IN_HOSPI_DT        ,  ');
         Sql.Add('                  RET_DT             ,  ');
         Sql.Add('                  MID_RET_DT         ,  ');
         Sql.Add('                  MID_RET_DT2        ,  ');
         Sql.Add('                  ACCU_RET_M1_YR     ,  ');
         Sql.Add('                  ACCU_RET_M1_MON    ,  ');
         Sql.Add('                  ACCU_RET_M2_YR     ,  ');
         Sql.Add('                  ACCU_RET_M2_MON    ,  ');
         Sql.Add('                  ACCU_RET_M3_YR     ,  ');
         Sql.Add('                  ACCU_RET_M3_MON    ,  ');
         Sql.Add('                  ACCU_MON           ,  ');

         Sql.Add('                  EDIT_DT       ,     /* 수정일             */  ');
         Sql.Add('                  EDIT_ID    )        /* 수정자             */  ');
         Sql.Add('           VALUES  (                                            ');
         Sql.Add('                  ' + '''' + Trim(aID) + '''  ,     /* 개인번호          */ ');
         Sql.Add('                  ' + '''' + Trim(aADJMT_DT) + '''             ,     /* 퇴직일자          */ ');
         Sql.Add('                  ' + '''' + Trim(aJOBTYPE_CD) + ''' ,     /* 직종코드          */ ');
         Sql.Add('                  ' + '''' + Trim(aNM) + ''' ,     /* 성명              */ ');
         Sql.Add('                  ' + '''' + Trim(aSSN) + ''' ,     /* 주민등록번호      */ ');
         Sql.Add('                  ' + '''' + Trim(aJOBTYPE1_CD) + ''' ,     /* 직종구분          */ ');
         Sql.Add('                  ' + '''' + Trim(aPOSRK_CD) + ''' ,     /* 직급코드          */ ');
         Sql.Add('                  ' + '''' + Trim(aCOST_UNT_CD) + ''' ,     /* 책임회계단위코드  */ ');
         Sql.Add('                  ' + '''' + Trim(aPYSTEP) + ''' ,     /* 호봉              */ ');
         Sql.Add('                  ' + '''' + Trim(aIN_HOSPI_DT) + ''' ,     /* 입사일자          */ ');
         Sql.Add('                  ' + '''' + Trim(aRET_DT) + ''' ,     /* 입사일자          */ ');
         Sql.Add('                  ' + '''' + Trim(aMID_RET_DT) + ''' ,     /* 입사일자          */ ');
         Sql.Add('                  ' + '''' + Trim(aMID_RET_DT2) + ''' ,     /* 입사일자          */ ');
         Sql.Add('                  ' + Trim(aACCU_RET_M1_YR) + ' ,      ');
         Sql.Add('                  ' + Trim(aACCU_RET_M1_MON) + ' ,      ');
         Sql.Add('                  ' + Trim(aACCU_RET_M2_YR) + ' ,      ');
         Sql.Add('                  ' + Trim(aACCU_RET_M2_MON) + ' ,      ');
         Sql.Add('                  ' + Trim(aACCU_RET_M3_YR) + ' ,      ');
         Sql.Add('                  ' + Trim(aACCU_RET_M3_MON) + ' ,      ');
         Sql.Add('                  ' + Trim(aACCU_MON) + ' ,             ');
         Sql.Add('                  CONVERT(CHAR(8),GETDATE(),112),     /* 수정일     */ ');
         Sql.Add('                  ' + '''' + Trim(s_UserId) + ''' )                  /* 수정자            */ ');
         ExecSql
      end;
   except on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function TGB6011S.Select_DetailData_Bnssum(sid, sYear: string): Integer;
var
   nTemp01, nTemp02: Double;
   iResult: Integer;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
   AQuery: TADOQuery;
   BQuery: TADOQuery;
begin
   iResult := 0;
   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GBDMS.ADOConnection1;
   AQuery.LockType := ltBatchOptimistic;
   BQuery := TADOQuery.Create(Application);
   BQuery.Connection := GBDMS.ADOConnection1;
   BQuery.LockType := ltBatchOptimistic;

   sbf_pydt := '';
   sMaxpy_dt := Max_Pydt(sid, sYear);
   if sMaxpy_dt <> '' then
   begin
      sMaxpy_dt := Copy(sMaxpy_dt, 1, 4) + '%';
      sNextYear := '';
      sNextYear := IntToStr(StrToInt(Copy(sMaxpy_dt, 1, 4)) + 1) + '%';
      with AQuery do
      begin
         Sql.Clear;
         // 상여,특별상여,가계지원,정근,대민지원,연차,보전

         Sql.Add('  SELECT  SUM(BNS) BNS, SUM(SPC_BNS) SPC_BNS,SUM(PTRAIN_MN) PTRAIN_MN, SUM(ATT_ALW) ATT_ALW  ');
         Sql.Add('         ,SUM(OTH1_ALW) OTH1_ALW,SUM(TVAC_BON) TVAC_BON,SUM(NOREST_ALW) NOREST_ALW,SUM(NPEN_DCSN) NPEN_DCSN,SUM(SP_C_ALW) SP_C_ALW FROM (  ');
         Sql.Add('  SELECT  SUM(BNS) BNS, SUM(SPC_BNS) SPC_BNS,SUM(PTRAIN_MN) PTRAIN_MN, SUM(ATT_ALW) ATT_ALW  ');
         Sql.Add('         ,SUM(OTH1_ALW) OTH1_ALW,SUM(TVAC_BON) TVAC_BON,SUM(NOREST_ALW) NOREST_ALW,SUM(NPEN_DCSN) NPEN_DCSN,SUM(SP_C_ALW) SP_C_ALW FROM GBMOSALT  ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('    AND PY_DT LIKE ' + QuotedStr(sMaxpy_dt) + '');
         Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) <= 0              ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
         Sql.Add('  UNION ALL ');
         Sql.Add('  SELECT  SUM(BNS) BNS, SUM(SPC_BNS) SPC_BNS,SUM(PTRAIN_MN) PTRAIN_MN, SUM(ATT_ALW) ATT_ALW  ');
         Sql.Add('         ,SUM(OTH1_ALW) OTH1_ALW,SUM(TVAC_BON) TVAC_BON,SUM(NOREST_ALW) NOREST_ALW,SUM(NPEN_DCSN) NPEN_DCSN,SUM(SP_C_ALW) SP_C_ALW FROM GBMOSALT  ');
         Sql.Add('  WHERE 1 = 1 ');
         Sql.Add('    AND PY_DT LIKE ' + QuotedStr(sNextYear) + '');
         Sql.Add('    AND ID = ' + QuotedStr(sid) + '  ');
         Sql.Add('    AND (NOREST_ALW + NPEN_DCSN) > 0               ');
         Sql.Add('  GROUP BY SUBSTRING(PY_DT,1,4)      ');
         Sql.Add('  ) A  ');
         Memo1.Text := Sql.Text;
         LogWrite(TraceValue, 'SQL', 'Select_DetailData_Pytsum' + CRLF + SQLDebug(AQuery));
         Open;
         if RecordCount > 0 then
         begin
            sMaxpy_dt := '';
            sMaxpy_dt := MaxDatail_YYYYMM(sid, DateToStr2(dtp_Adj_Dt.DateTime));
            try
               with BQuery do
               begin
                  Sql.Clear;
                  Sql.Add('UPDATE GBREMNDT SET');
                  Sql.Add('   BNS          = :BNS   ');
                  Sql.Add('  ,NOREST_ALW   = :NOREST_ALW ');
                  Sql.Add('  ,SPC_BNS      = :SPC_BNS    ');
                  Sql.Add('  ,PTRAIN_MN    = :PTRAIN_MN  ');
                  Sql.Add('  ,ATT_ALW      = :ATT_ALW    ');
                  Sql.Add('  ,TVAC_BON     = :TVAC_BON   ');
                  //Sql.Add('  ,FX_EDU_S     = :FX_EDU_S   ');
                  Sql.Add('  ,NPEN_DCSN    = :NPEN_DCSN  ');
                  Sql.Add('  ,OTH1_ALW     = :OTH1_ALW   ');
                  //Sql.Add('  ,TEXT_RSRCH   = :TEXT_RSRCH ');
                  //Sql.Add('  ,NT_TEACH_S   = :NT_TEACH_S ');
                  //Sql.Add('  ,LDR_ALW      = :LDR_ALW    ');
                  Sql.Add('  ,SP_C_ALW     = :SP_C_ALW   ');
                  Sql.Add('WHERE ID = ' + QuotedStr(sid) + ' ');
                  Sql.Add('  AND ADJMT_DT = ' + Quotedstr(DateToStr2(dtp_Adj_Dt.DateTime)) + ' ');
                  Sql.Add('  AND PY_YM = ' + Quotedstr(sMaxpy_dt) + ' ');
                  Parameters.ParamByName('BNS').Value := AQuery.FieldByName('BNS').AsInteger;
                  Parameters.ParamByName('NOREST_ALW').Value := AQuery.FieldByName('NOREST_ALW').AsInteger;
                  Parameters.ParamByName('SPC_BNS').Value := AQuery.FieldByName('SPC_BNS').AsInteger;
                  Parameters.ParamByName('PTRAIN_MN').Value := AQuery.FieldByName('PTRAIN_MN').AsInteger;
                  Parameters.ParamByName('ATT_ALW').Value := AQuery.FieldByName('ATT_ALW').AsInteger;
                  Parameters.ParamByName('TVAC_BON').Value := AQuery.FieldByName('TVAC_BON').AsInteger;
                  //Parameters.ParamByName('FX_EDU_S'  ).Value := AQuery.FieldByName('FX_EDU_S'  ).AsVariant;
                  Parameters.ParamByName('NPEN_DCSN').Value := AQuery.FieldByName('NPEN_DCSN').AsInteger;
                  Parameters.ParamByName('OTH1_ALW').Value := AQuery.FieldByName('OTH1_ALW').AsInteger;
                  Parameters.ParamByName('SP_C_ALW').Value := AQuery.FieldByName('SP_C_ALW').AsInteger;
                  //Parameters.ParamByName('TEXT_RSRCH').Value := AQuery.FieldByName('TEXT_RSRCH').AsVariant;
                  //Parameters.ParamByName('NT_TEACH_S').Value := AQuery.FieldByName('NT_TEACH_S').AsVariant;
                  //Parameters.ParamByName('LDR_ALW'   ).Value := AQuery.FieldByName('LDR_ALW'   ).AsVariant;
                  ExecSql;
               end;
            except on E: Exception do
               begin
                  iResult := -1;
               end;
            end;
         end;
      end;
   end;
   AQuery.Destroy;
   BQuery.Destroy;
   Result := iResult;
end;

procedure TGB6011S.N1Click(Sender: TObject);
begin
   GB6011R := TGB6011R.Create(Application);
   GB6011R.QuickRep1.PreviewInitialState := wsMaximized;
   (*#+----------------------------------------------------------------------------+
   #|      RPC Name        : gba_sel_GBRETIRT6220                                |
   #|      Description     : 퇴직내역테이블을 조회한다.                          |
   #|                        퇴직금 산출내역서 레포트에서 필요                   |
   #|      Relational Table: GBRETIRT, GBRETMIT, GBRETDTT, GBYRADJT              |
   #+----------------------------------------------------------------------------+*)
   if TPopupMenu(Sender).Name = 'N1' then         // 미리보기 버튼 클릭...
      CDDataSet_GB6011R_Procedure(sg_Grid.Cells[1, sg_Grid.Row], DateToStr2(dtp_Adj_Dt.DateTime))
   else
      CDDataSet_GB6011R_Procedure('', DateToStr2(dtp_Adj_Dt.DateTime));

   //CDDataSet_GB6011R_Procedure(sg_Grid.Cells[2, sg_Grid.Row], DateToStr2(dtp_Adj_Dt.DateTime));
   if DQuery.RecordCount < 1 then
   begin
      ShowMessage('자료가 없습니다.');
      GB6011R.Close;
      Exit;
   end;
   if TPopupMenu(Sender).Name = 'N1' then         // 미리보기 버튼 클릭...
      CDDataSet_GB6011R_CDSet1_Open_Procedure(sg_Grid.Cells[1, sg_Grid.Row], DateToStr2(dtp_Adj_Dt.DateTime))
   else
      CDDataSet_GB6011R_CDSet1_Open_Procedure('', DateToStr2(dtp_Adj_Dt.DateTime));

   //CDDataSet_GB6011R_CDSet1_Open_Procedure(sg_Grid.Cells[2, sg_Grid.Row], DateToStr2(dtp_Adj_Dt.DateTime));
   {system-date를 가져와서 레포트에 찍는 루틴}
   GBDMS.CDSet_Sysdate.Active := True;
   //GB6011R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 '
   //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 '
   //                              + GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';
   GBDMS.CDSet_Sysdate.Active := False;
   GB6011R.QuickRep1.Preview;
   GB6011R.Close;
end;

procedure TGB6011S.CDDataSet_GB6011R_CDSet1_Open_Procedure(ID, ADJMT: string);
begin
   with GB6011R do
   begin
      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add('SELECT A.*,B.NM,B.SSN,PYSTEP,COST_UNT_NAME,JOBTYPE_NAME,POSRK_NAME FROM GBREMNDT A ,GBREMNRT B,GAINSAMT_VIEW C');
         //Sql.Add('   WHERE  A.ID = ' + '''' + Trim(ID) + ''' ');
         Sql.Add('   WHERE  1 = 1  ');
         Sql.Add('     AND  A.ADJMT_DT = ' + '''' + Trim(ADJMT) + ''' ');
         if Trim(ID) <> '' then
            Sql.Add('     AND  A.ID = ' + '''' + Trim(ID) + ''' ');
         Sql.Add('     AND  A.ID = B.ID  ');
         Sql.Add('     AND  A.ID = C.ID  ');
         Sql.Add('     AND  A.ADJMT_DT = B.ADJMT_DT ');
         Sql.Add(' ORDER BY A.ID,A.PY_YM DESC  ');
         Open;
      end;
   end;
end;

procedure TGB6011S.CDDataSet_GB6011R_Procedure(ID, ADJMT: string);
begin
   with DQuery do
   begin
      Sql.Clear;
      Sql.Add('SELECT A.*,COST_UNT_NAME,JOBTYPE_NAME,POSRK_NAME FROM GBREMNRT   A,GAINSAMT_VIEW B');
      Sql.Add('   WHERE  1 = 1  ');
      if Trim(ID) <> '' then
         Sql.Add('     AND  A.ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('    AND  A.ID = B.ID ');
      Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT) + ''' ');
      Open;
   end;
end;

procedure TGB6011S.sBitBtn7Click(Sender: TObject);
var
   II, KK, JJ, LL, iResult: Integer;
   s_id, ws_jobtype, ws_deptcd, ws_Date: string;
   n_Temp01, n_Temp02: Double;

begin
   try
      Screen.Cursor := crHourGlass;
      Statusbar1.SimpleText := '';
      Statusbar1.Update;
      Gauge1.Progress := 0;

      sg_Grid_Clear_Pro;

      ws_Date := DateToStr2(dtp_Adj_Dt.Date);
      s_id := Trim(ed_id.Text);
      ws_deptcd := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0] + '%';
      if ws_deptcd = '999%' then
         ws_deptcd := '';
      ws_jobtype := cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 0];
      if ws_jobtype = '0' then
         ws_jobtype := '';

      with CQuery do
      begin
         sQL.BeginUpdate;
         Sql.Clear;
         Sql.Add('SELECT A.*,DEPT_NAME,POSRK_NAME,JOBTYPE_NAME FROM  GBREMNRT A, GAINSAMT_VIEW B');
         Sql.Add('WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = B.ID ');
         if Trim(ws_Date) <> '' then
            Sql.Add(' AND A.ADJMT_DT = ' + QuotedStr(ws_Date) + ' ');
         if Trim(s_id) <> '' then
            Sql.Add(' AND A.ID = ' + QuotedStr(s_id) + ' ');
         if Trim(ws_jobtype) <> '' then
            Sql.Add(' AND A.JOBTYPE1_CD = ' + QuotedStr(ws_jobtype) + ' ');
         if Trim(ws_deptcd) <> '' then
            Sql.Add(' AND A.COST_UNT_CD LIKE ' + QuotedStr(ws_deptcd) + ' ');
         Sql.EndUpdate;
         Open;
         if RecordCount < 0 then
         begin
            sg_Grid.Cells[11, 1] := '--';
            StatusBar1.SimpleText := '▶ 조회할 자료가 없습니다...';
            Screen.Cursor := crDefault;
            Exit;
         end
         else
         begin
            KK := 2;
            II := 1;
            JJ := 0;
            Gauge1.Progress := 0;
            Gauge1.MaxValue := RecordCount;
            First;
            while not Eof do
            begin
               with sg_Grid do
               begin
                  n_PytSum := 0;
                  n_bns_sum := 0;
                  Cells[00, KK] := IntToStr(II);
                  Cells[01, KK] := FieldByName('ID').AsString; //개인번호
                  Cells[02, KK] := FieldByName('NM').AsString; //성명
                  Cells[03, KK] := FieldByName('DEPT_NAME').AsString; //소속
                  Cells[04, KK] := FieldByName('JOBTYPE_CD').AsString + '/' + FieldByName('JOBTYPE_NAME').AsString; //직종
                  Cells[05, KK] := FieldByName('POSRK_NAME').AsString; //직급
                  Cells[06, KK] := FieldByName('PYSTEP').AsString; //호봉
                  Cells[07, KK] := InsertBar(FieldByName('IN_HOSPI_DT').AsString); //입사일자
                  Cells[08, KK] := InsertBar(FieldByName('MID1_RET_DT').AsString); //중간정산 1
                  Cells[09, KK] := InsertBar(FieldByName('MID2_RET_DT').AsString); //중간정산 2
                  Cells[10, KK] := InsertBar(FieldByName('APRET_DT').AsString); // 퇴직금 적용일자
                  Cells[11, KK] := '0';           //'휴직기간';
                  Cells[12, KK] := IntToStr(Trunc(FieldByName('ALOW_MONTH').AsInteger / 12)) + '년' + IntToStr(Trunc(FieldByName('ALOW_MONTH').AsInteger mod 12)) + '월';
                  // 근무년수

                  Cells[13, KK] := FieldByName('TPAY_SUM').AsString; //'평균 임금';
                  Cells[14, KK] := FieldByName('TBNS_SUM').AsString; //'평균 임금';

                  Cells[15, KK] := FieldByName('AVER_TPAY').AsString; //'평균 임금';
                  Cells[16, KK] := FloatToStr(Trunc(FieldByName('WORK_MONTH').AsInteger / 12)); //'근속년(단수)';
                  Cells[17, KK] := FloatToStr(Trunc(FieldByName('WORK_MONTH').AsInteger mod 12)); //'근속월(단수)';
                  Cells[18, KK] := FloatToStr(FieldByName('DRET_UPMON').AsFloat); // 총 단수개월수 '단수반올림';
                  Cells[19, KK] := FloatToStr(FieldByName('DRET_DALW').AsFloat); //  단수 퇴직금액 '단수퇴직금액';
                  Cells[20, KK] := FloatToStr(Trunc(FieldByName('NRET_MONTH').AsInteger / 12)); // 근속년(누진)
                  Cells[21, KK] := FloatToStr(Trunc(FieldByName('NRET_MONTH').AsInteger mod 12)); // 근속월(누진)
                  Cells[22, KK] := FloatToStr(FieldByName('NRET_YAVR').AsFloat); // 년 누진율
                  Cells[23, KK] := FloatToStr(FieldByName('NRET_MAVR').AsFloat); // 월 누진율
                  Cells[24, KK] := FloatToStr(FieldByName('NRET_MONTH').AsFloat); // 총 누진개월수
                  Cells[25, KK] := FloatToStr(CQuery.FieldByName('NRET_NALW').AsFloat); // 누진퇴직금액
                  Cells[26, KK] := FloatToStr(CQuery.FieldByName('DRET_DALW').AsFloat + FieldByName('NRET_NALW').AsFloat); // 퇴직금합계

                  Cells[27, KK] := InsertBar(FieldByName('ALOW_DTE').AsString); // 수당 적용일
                  Cells[29, KK] := FloatToStr(Trunc(FieldByName('ALOW_MONTH').AsInteger / 12)); // 수당근속년수
                  Cells[30, KK] := FloatToStr(Trunc(FieldByName('ALOW_MONTH').AsInteger mod 12)); // 수당근속월수
                  Cells[31, KK] := FloatToStr(FieldByName('ALOW_MONTH').AsInteger); // 수당개월수
                  Cells[32, KK] := FloatToStr(FieldByName('ALOW_CALW').AsFloat);
                  Cells[33, KK] := FloatToStr(FieldByName('ALOW_SALW').AsFloat);
                  Cells[34, KK] := FloatToStr(FieldByName('RET_ALW').AsFloat);
                  sg_Grid.Refresh;
               end;
               Inc(II);
               Inc(KK);
               Gauge1.Progress := Gauge1.Progress + 1;
               sg_Grid.RowCount := KK;
               Next;
            end;
         end;
         Statusbar1.SimpleText := '▶ 정산자료가 조회 되었습니다...';
         Gauge1.Progress := 0;
      end;
   finally
      AutoSizeGridSync(sg_grid);
      sg_Grid.ColWidths[33] := 0;
      Screen.Cursor := crDefault;
   end;

end;

///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/

procedure TGB6011S.fn_get_in_ret(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
var
   Start_Date: string;
   T_Work_Month, Temp_Month: Integer;
   PG_Date1, PG_Date2: string;
   PG_SDate1, PG_SDate2: string;                  //정산시작일자
   nTempDate: string;
   Half_Date: string;
begin
   PG_Date1 := '';
   PG_Date2 := '';
   s_HALF_DATE := '';
   PG_SDate1 := '';                               {퇴직금정산시작일자}
   PG_SDate2 := '';                               {퇴직수당정산시작일자}

   nDWork_TMonth := 0;                            //단수총개월수
   nDWork_Month := 0;                             //단수월수
   nDWork_Year := 0;                              //단수년수

   nNWork_TMonth := 0;                            //누진총개월수
   nNWork_Month := 0;                             //누진월수
   nNWork_Year := 0;                              //누진연수

   nTWork_TMonth := 0;                            //총근로개월수
   nTWork_Month := 0;                             //근로월수
   nTWork_Year := 0;                              //근로연수

   Half_Date := '';                               {누진기초일자}

   //단수/누진기준일자...
   if (Trim(JOBTYPE_CD) = '23') then              ///임상교수
      Half_Date := '19951231'
   else
      Half_Date := '20010831';

   //--------------------------------------------------------------
   // 1. 퇴직급여 먼저 계산하자.....
   //--------------------------------------------------------------
   ///------------------------------------------
   // 단수적용월수 산정 기준일자 계산
   ///------------------------------------------
   if Half_Date > IN_HOSPI_DT then
      PG_SDate1 := Half_Date
   else
      PG_SDate1 := IN_HOSPI_DT;

   if (Trim(MID_RET_DT2) <> '') then
   begin
      nTempDate := MID_RET_DT2;
   end
   else
      if Trim(MID_RET_DT) <> '' then
   begin
      nTempDate := MID_RET_DT;
   end;

   //단수적용 총 개월수
   if nTempDate <> '' then
   begin
      if nTempDate > PG_SDate1 then
         PG_SDate1 := nTempDate;
      T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);
   end
   else
      T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);

   if Copy(PG_SDate1, 7, 2) < Copy(ADJMT_DT, 7, 2) then
      T_Work_Month := T_Work_Month + 1;

   nDWork_TMonth := T_Work_Month;                 //단수총개월수
   nDWork_Month := Trunc(T_Work_Month mod 12);    //단수월수
   nDWork_Year := Trunc(T_Work_Month / 12);       //단수년수

   ///------------------------------------------
   // 누진적용월수 산정 기준일자 계산
   ///------------------------------------------

   if (nTempDate <> '20010831') and
      (nTempDate <> '20021231') and
      (nTempDate <> '20031231') then
   begin
      T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, Half_Date);
      if Copy(IN_HOSPI_DT, 7, 2) < Copy(Half_Date, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nNWork_TMonth := T_Work_Month;              //누진총개월수
      nNWork_Month := Trunc(T_Work_Month mod 12); //누진월수
      nNWork_Year := Trunc(T_Work_Month / 12);    //누진년수
   end;
   ///------------------------------------------
   // 근속년수 산정 기준일자 계산
   ///------------------------------------------
   T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
   if Copy(IN_HOSPI_DT, 7, 2) < Copy(ADJMT_DT, 7, 2) then
      T_Work_Month := T_Work_Month + 1;

   nTWork_TMonth := T_Work_Month;                 //누진총개월수
   nTWork_Month := Trunc(T_Work_Month mod 12);    //누진월수
   nTWork_Year := Trunc(T_Work_Month / 12);       //누진년수

   if nDWork_TMonth < 0 then
      nDWork_TMonth := 0;                         //단수총개월수
   if nDWork_Month < 0 then
      nDWork_Month := 0;                          //단수월수
   if nDWork_Year < 0 then
      nDWork_Year := 0;                           //단수년수

   if nNWork_TMonth < 0 then
      nNWork_TMonth := 0;                         //누진총개월수
   if nNWork_Month < 0 then
      nNWork_Month := 0;                          //누진월수
   if nNWork_Year < 0 then
      nNWork_Year := 0;                           //누진연수

   if nTWork_TMonth < 0 then
      nTWork_TMonth := 0;                         //총근로개월수
   if nTWork_Month < 0 then
      nTWork_Month := 0;                          //근로월수
   if nTWork_Year < 0 then
      nTWork_Year := 0;                           //근로연수
end;

///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/

procedure TGB6011S.fn_get_ret_Calc(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
var
   Base_Date: string;
   T_Work_Month, Temp_Month: Integer;
   PG_Date1, PG_Date2: string;
   PG_SDate1, PG_SDate2: string;                  //정산시작일자
   nTempDate: string;
   Half_Date: string;
begin
   PG_Date1 := '';
   PG_Date2 := '';
   s_HALF_DATE := '';
   PG_SDate1 := '';                               {퇴직금정산시작일자}
   PG_SDate2 := '';                               {퇴직수당정산시작일자}

   nDWork_TMonth := 0;                            //단수총개월수
   nDWork_Month := 0;                             //단수월수
   nDWork_Year := 0;                              //단수년수

   nNWork_TMonth := 0;                            //누진총개월수
   nNWork_Month := 0;                             //누진월수
   nNWork_Year := 0;                              //누진연수

   nTWork_TMonth := 0;                            //총근로개월수
   nTWork_Month := 0;                             //근로월수
   nTWork_Year := 0;                              //근로연수

   nSWork_TMonth := 0;
   nSWork_Month := 0;
   nSWork_Year := 0;

   Half_Date := '';                               {누진기초일자}

   //단수/누진기준일자...
   if (Trim(JOBTYPE_CD) = '23') then              ///임상교수
      Half_Date := '19951231'
   else
      Half_Date := '20010831';

   // 중간정산일자 확인... 퇴직급여기산일 계산...
   Base_Date := IN_HOSPI_DT;

   nSWork_TMonth := Get_Wrok_Month(Base_Date, ADJMT_DT);
   if Copy(Base_Date, 7, 2) < Copy(ADJMT_DT, 7, 2) then
      nSWork_TMonth := nSWork_TMonth + 1;

   // 2007-01-11 인사계장(최진호) 요청 : 퇴직수당에 대한 요율은 중간정산자라 하더라도 중간정산일 기준이 아닌 총 입사일부터 근무년수를 계산한다.
   // 딴소리 하기 없기.
   nSWork_TMonth := nSWork_TMonth;              //근무총 개월수
   nSWork_Month := Trunc(nSWork_TMonth mod 12); //근무총 월수
   nSWork_Year := Trunc(nSWork_TMonth / 12);    //근무총 년수

   if (Trim(MID_RET_DT) <> '') or (Trim(MID_RET_DT2) <> '') then
   begin
      if Trim(MID_RET_DT) < Trim(MID_RET_DT2) then
         Base_Date := MID_RET_DT2
      else
         Base_Date := MID_RET_DT;
   end;
   Base_Date := get_NextDay(Base_Date, '+1');
   // 기산일이 누진기준일자 이전인지 확인..
   if Base_Date < Half_Date then
   begin
      //1차 누진 구한다. 2차 누진기준일자부터 현재까지 단수계산.
      //1차 누진 계산..
      T_Work_Month := Get_Wrok_Month(Base_Date, Half_Date);
      if Copy(Base_Date, 7, 2) <= Copy(Half_Date, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nNWork_TMonth := T_Work_Month;              //누진총개월수
      nNWork_Month := Trunc(T_Work_Month mod 12); //누진월수
      nNWork_Year := Trunc(T_Work_Month / 12);    //누진년수

      ///------------------------------------------
      // 근속년수 산정 기준일자 계산
      ///------------------------------------------
      T_Work_Month := Get_Wrok_Month(Base_Date, ADJMT_DT);
      if Copy(Base_Date, 7, 2) <= Copy(ADJMT_DT, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nTWork_TMonth := T_Work_Month;              //근무총개월수
      nTWork_Month := Trunc(T_Work_Month mod 12); //근무총월수
      nTWork_Year := Trunc(T_Work_Month / 12);    //근무년수

      Base_Date := get_NextDay(Half_Date, '+1');

      T_Work_Month := Get_Wrok_Month(Base_Date, ADJMT_DT);
      if Copy(Base_Date, 7, 2) < Copy(ADJMT_DT, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nDWork_TMonth := T_Work_Month;              //단수총개월수
      nDWork_Month := Trunc(T_Work_Month mod 12); //단수월수
      nDWork_Year := Trunc(T_Work_Month / 12);    //단수년수
   end
   else
   begin
      //누진은 없고, 기준일자부터 현재까지 단수계산.
      T_Work_Month := Get_Wrok_Month(Base_Date, ADJMT_DT);
      if Copy(Base_Date, 7, 2) <= Copy(ADJMT_DT, 7, 2) then
      begin
         T_Work_Month := T_Work_Month + 1;
      end;

      nDWork_TMonth := T_Work_Month;              //단수총개월수
      nDWork_Month := Trunc(T_Work_Month mod 12); //단수월수
      nDWork_Year := Trunc(T_Work_Month / 12);    //단수년수

      ///------------------------------------------
      // 근속년수 산정 기준일자 계산
      ///------------------------------------------
      T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
      if Copy(IN_HOSPI_DT, 7, 2) <= Copy(ADJMT_DT, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nTWork_TMonth := T_Work_Month;              //누진총개월수
      nTWork_Month := Trunc(T_Work_Month mod 12); //근무총월수
      nTWork_Year := Trunc(T_Work_Month / 12);    //근무년수
   end;

   {
      //--------------------------------------------------------------
      // 1. 퇴직급여 먼저 계산하자.....
      //--------------------------------------------------------------
      ///------------------------------------------
      // 단수적용월수 산정 기준일자 계산
      ///------------------------------------------
       if Half_Date > IN_HOSPI_DT then
           PG_SDate1 := Half_Date
       else
           PG_SDate1 := IN_HOSPI_DT;

       if (Trim(MID_RET_DT2) <> '') then
       begin
           nTempDate := MID_RET_DT2;
       end
       else if Trim(MID_RET_DT) <> '' then
       begin
           nTempDate := MID_RET_DT;
       end;

      //단수적용 총 개월수
       if nTempDate <> '' then
       begin
           if nTempDate > PG_SDate1 then
               PG_SDate1 := nTempDate;
           T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);
       end
       else
           T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);

       if Copy(PG_SDate1, 7, 2) < Copy(ADJMT_DT, 7, 2) then
           T_Work_Month := T_Work_Month + 1;

       nDWork_TMonth := T_Work_Month; //단수총개월수
       nDWork_Month := Trunc(T_Work_Month mod 12); //단수월수
       nDWork_Year := Trunc(T_Work_Month / 12); //단수년수

      ///------------------------------------------
      // 누진적용월수 산정 기준일자 계산
      ///------------------------------------------

       if (nTempDate <> '20010831') and
           (nTempDate <> '20021231') and
           (nTempDate <> '20031231') then
       begin
           T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, Half_Date);
           if Copy(IN_HOSPI_DT, 7, 2) < Copy(Half_Date, 7, 2) then
               T_Work_Month := T_Work_Month + 1;

           nNWork_TMonth := T_Work_Month; //누진총개월수
           nNWork_Month := Trunc(T_Work_Month mod 12); //누진월수
           nNWork_Year := Trunc(T_Work_Month / 12); //누진년수
       end;

      ///------------------------------------------
      // 근속년수 산정 기준일자 계산
      ///------------------------------------------
       T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
       if Copy(IN_HOSPI_DT, 7, 2) < Copy(ADJMT_DT, 7, 2) then
           T_Work_Month := T_Work_Month + 1;

       nTWork_TMonth := T_Work_Month; //누진총개월수
       nTWork_Month := Trunc(T_Work_Month mod 12); //누진월수
       nTWork_Year := Trunc(T_Work_Month / 12); //누진년수
   }
   if nDWork_TMonth < 0 then
      nDWork_TMonth := 0;                         //단수총개월수
   if nDWork_Month < 0 then
      nDWork_Month := 0;                          //단수월수
   if nDWork_Year < 0 then
      nDWork_Year := 0;                           //단수년수

   if nNWork_TMonth < 0 then
      nNWork_TMonth := 0;                         //누진총개월수
   if nNWork_Month < 0 then
      nNWork_Month := 0;                          //누진월수
   if nNWork_Year < 0 then
      nNWork_Year := 0;                           //누진연수

   if nTWork_TMonth < 0 then
      nTWork_TMonth := 0;                         //총근로개월수
   if nTWork_Month < 0 then
      nTWork_Month := 0;                          //근로월수
   if nTWork_Year < 0 then
      nTWork_Year := 0;                           //근로연수
end;

function TGB6011S.Get_Retlwt(nWork_Year: string): Double;
var
   iResult: Double;
   nTemp: string;
begin
   iResult := 0;
   nTemp := IntToStr(StrToInt(nWork_Year) + 1);

   with DQuery do
   begin
      ///* 누적년수에 해당하는 퇴직요율 가져오기 */
      Sql.Clear;
      Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR, /* 근속년수        */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW, /* 요율차이        */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW, /* 퇴직금요율      */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nTemp) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR2, /* 근속년수   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nTemp) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW2, /* 요율차이   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nTemp) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW2  /* 퇴직금요율 Next */  ');
      Sql.Add('   FROM  GBRETLWT                      ');
      Sql.Add(' WHERE  SERV_YR = ' + (nWork_Year) + '           ');
      Sql.Add('    OR  SERV_YR = ' + (nTemp) + '           ');
      Open;
      iResult := FieldByName('trw_RET_LAW').AsFloat;
   end;
   Result := iResult;
end;

procedure TGB6011S.Get_Retlwt_Calc(nWork_Year, nWork_Month: string);
begin
   n_RET_LAW := 0;
   n_RET_LAW2 := 0;

   if nWork_Year = '0' then
      nWork_Month := '1';

   with DQuery do
   begin
      ///* 누적년수에 해당하는 퇴직요율 가져오기 */
      Sql.Clear;
      Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR, /* 근속년수        */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW, /* 요율차이        */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW, /* 퇴직금요율      */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Month) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR2, /* 근속년수   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Month) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW2, /* 요율차이   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Month) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW2  /* 퇴직금요율 Next */  ');
      Sql.Add('   FROM  GBRETLWT                      ');
      Sql.Add(' WHERE  SERV_YR = ' + (nWork_Year) + '           ');
      Sql.Add('    OR  SERV_YR = ' + (nWork_Month) + '           ');
      Open;
      if nWork_Year = '0' then
      begin
         n_RET_LAW := FieldByName('trw_RET_LAW').AsFloat;
         n_RET_LAW2 := FieldByName('trw_RET_LAW2').AsFloat;
      end
      else
      begin
         n_RET_LAW := FieldByName('trw_RET_LAW').AsFloat;
         n_RET_LAW2 := FieldByName('trw_DIFF_LAW').AsFloat;
      end;
   end;
end;

procedure TGB6011S.sg_GridCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
var
   nTemp1, nTemp2, nTemp3, nTemp4: Double;
begin
   if ARow > 1 then
   begin
      {        sg_Grid.Cells[14, 0] := '근속년';
              sg_Grid.Cells[14, 1] := '(단수)';

              sg_Grid.Cells[15, 0] := '근속월';
              sg_Grid.Cells[15, 1] := '(단수)';
              sg_Grid.Cells[16, 1] := '단수월';

              sg_Grid.Cells[17, 0] := '단수퇴직금액';
              sg_Grid.Cells[18, 0] := '근속년';
              sg_Grid.Cells[18, 1] := '(누진)';
              sg_Grid.Cells[19, 0] := '근속월';
              sg_Grid.Cells[19, 1] := '(누진)';
              sg_Grid.Cells[20, 0] := '년누';
              sg_Grid.Cells[20, 1] := '진율';
              sg_Grid.Cells[21, 0] := '월누';
              sg_Grid.Cells[21, 1] := '진율';
              sg_Grid.Cells[22, 0] := '누  진';
              sg_Grid.Cells[22, 1] := '개월수';
              sg_Grid.Cells[23, 0] := '누진퇴직금액';
              sg_Grid.Cells[24, 0] := '퇴직급합계';
              sg_Grid.Cells[25, 0] := '수  당';
              sg_Grid.Cells[25, 1] := '적용일';
              sg_Grid.Cells[26, 0] := '휴직';
              sg_Grid.Cells[26, 1] := '기간';
              sg_Grid.Cells[27, 0] := '수당근';
              sg_Grid.Cells[27, 1] := '속년수';
              sg_Grid.Cells[28, 0] := '수당근';
              sg_Grid.Cells[28, 1] := '속월수';
              sg_Grid.Cells[29, 0] := '수  당';
              sg_Grid.Cells[29, 1] := '개월수'; }
      case ACol of
         16, 17, 18, 20, 21, 29, 30, 31:
            begin                                 ///단수계산
               nTemp2 := 0;
               if (StrToIntDef(DeleteComma(sg_Grid.Cells[16, ARow]), 0) > 0) and (StrToIntDef(DeleteComma(sg_Grid.Cells[17, ARow]), 0) > 5) then
                  nTemp2 := (StrToIntDef(DeleteComma(sg_Grid.Cells[16, ARow]), 0) + 1) * 12
               else
                  nTemp2 := (StrToIntDef(DeleteComma(sg_Grid.Cells[16, ARow]), 0) * 12) + StrToIntDef(DeleteComma(sg_Grid.Cells[17, ARow]), 0);
               sg_Grid.Cells[18, ARow] := FloatToStr(nTemp2);
               sg_Grid.Cells[19, ARow] := FloatToStr(StrToIntDef(DeleteComma(sg_Grid.Cells[18, ARow]), 0) * (StrToFloatDef(DeleteComma(sg_Grid.Cells[15, ARow]), 0) / 12));

               //Get_Retlwt_Calc(DeleteComma(sg_Grid.Cells[20, ARow]), DeleteComma(sg_Grid.Cells[21, ARow])); //누진월수

               //sg_Grid.Cells[22, ARow] := FloatToStr(n_RET_LAW); //년누진율
               //sg_Grid.Cells[23, ARow] := FloatToStr(n_RET_LAW2); ; //월누진율
               n_RET_LAW := StrToFloatDef(DeleteComma(sg_Grid.Cells[22, ARow]), 0);
               n_RET_LAW2 := StrToFloatDef(DeleteComma(sg_Grid.Cells[23, ARow]), 0);

               nTemp2 := StrToIntDef(DeleteComma(sg_Grid.Cells[20, ARow]), 0) * 12 + StrToIntDef(DeleteComma(sg_Grid.Cells[21, ARow]), 0);

               sg_Grid.Cells[24, ARow] := FloatToStr(nTemp2); //누진개월수

               nTemp2 := 0;
               nTemp2 := StrToFloatDef(DeleteComma(sg_Grid.Cells[15, ARow]), 0); //평균임금

               nTemp3 := 0;
               nTemp3 := Trunc((nTemp2 * n_RET_LAW) + Trunc(nTemp2 * StrToIntDef(DeleteComma(sg_Grid.Cells[21, ARow]), 0) / 12 * n_RET_LAW2));
               //누진퇴직금액 = 평균임금 * 퇴직요율 + (평균임금 * 누진월 / 12 * 요율차이)
               sg_Grid.Cells[25, ARow] := FloatToStr(nTemp3); //누진퇴직금액

               sg_Grid.Cells[26, ARow] := FloatToStr(StrToIntDef(DeleteComma(sg_Grid.Cells[19, ARow]), 0) + StrToFloatDef(DeleteComma(sg_Grid.Cells[25, ARow]), 0));

               sg_Grid.Cells[31, ARow] := FloatToStr((StrToIntDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) * 12) + StrToIntDef(DeleteComma(sg_Grid.Cells[30, ARow]), 0));

               nTemp1 := 0;
               nTemp1 := Trunc((StrToFloatDef(DeleteComma(sg_Grid.Cells[15, ARow]), 0) * StrToIntDef(DeleteComma(sg_Grid.Cells[31, ARow]), 0)) / 12);

               nTemp2 := 0;
               if (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) > 0) and (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) < 5) then
               begin
                  nTemp2 := Trunc(nTemp1 * 0.1);
               end
               else
                  if (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) >= 5) and (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) < 10) then
               begin
                  nTemp2 := Trunc(nTemp1 * 0.35);
               end
               else
                  if (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) >= 10) and (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) < 15) then
               begin
                  nTemp2 := Trunc(nTemp1 * 0.45);
               end
               else
                  if (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) >= 15) and (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) < 20) then
               begin
                  nTemp2 := Trunc(nTemp1 * 0.5);
               end
               else
                  if (StrToFloatDef(DeleteComma(sg_Grid.Cells[29, ARow]), 0) >= 20) then
               begin
                  nTemp2 := Trunc(nTemp1 * 0.6);
               end;
               sg_Grid.Cells[32, ARow] := FloatToStr(nTemp2);
               sg_Grid.Cells[33, ARow] := FloatToStr(Trunc(nTemp2 * 0.9));
               sg_Grid.Cells[34, ARow] := FloatToStr(StrToFloatDef(DeleteComma(sg_Grid.Cells[26, ARow]), 0) + nTemp2);
            end;
      end;
      sg_Grid.Refresh;
   end;
end;

procedure TGB6011S.sg_GridGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
begin
   if ARow > 1 then
   begin
      case ACol of
         13, 14, 15, 16, 17, 18, 19, 20, 21, 24, 25, 26, 28, 29, 30, 31, 32, 33, 34: Value := FormatFloat('###,##0', StrToFloatDef(Value, 0));
      end;
   end;
end;

end.

