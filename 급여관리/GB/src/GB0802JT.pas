unit GB0802JT;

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
   sButtonControl,
   sCustomButton,
   DB,
   ADODB,
   Menus,
   Math, AdvObj;

const
   TVAC_BASE_MN = 400000;                         //* 효도휴가비의 기준금액 = 400,000원    */
   TVAC_BASE_MN4 = 300000;                        //* 효도휴가비의 기준금액 = 400,000원    */

type
   TGB0802JS = class(TForm)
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
    AQuery: TADOQuery;
    sBitBtn5: TsBitBtn;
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
    procedure cb_gubunsChange(Sender: TObject);
    procedure sBitBtn5Click(Sender: TObject);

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

      //2010.03.16-단수제,누진제 기간 -start
      nD_FDTE :string; //단수제 적용기간시작
      nD_TDTE :string;  //단수제 적용기간 끝
      nN_FDTE :string; //누진제 적용기간시작
      nN_TDTE :string;  //누진제 적용기간 끝
       //2010.03.16-단수제,누진제 기간 -end

      procedure GridTitlle_Setting;
      procedure sg_Grid_Clear_Pro;
      function GridRowCount_Return: Integer;
      function Select_DetailData_Pytsum(sid, adjmt_dt: string): Integer;
      function Select_DetailData_Bnssum(sid, adjmt_dt: string): Integer;
      //세금계산
      function fn_cal_tax(sid, adjmt_dt: string): Integer;
      function fn_ret_taxrate(s_year : string;amt: Integer): Integer;
      //2010.04.27 급여발생 정상 최종일자 -start
      function Max_Pydt_S(sid, sYear: string): string;
      //2010.04.27 급여발생 정상 최종일자 -end
      function Max_Pydt(sid, sYear: string): string; ///급여 맥스일자
      function Average_Bnssum(sid, sYear: string): double;
      function Average_Bnssum1(sid, adjmt_dt: string): double;
      //        function Average_Bnssum_Calc(sid, sjobtype, adjmt_dt: string): double; //상여계산..
      function Average_Bnssum_Calc(sid, sjobtype, adjmt_dt: string): double; //상여계산..

      function fn_rest_gign(sid: string)  : Integer ;

      function Average_pytsum(sid, adjmt_dt: string): double;
      function Average_pytsum1(sid, sjobtype, adjmt_dt: string): double;
      function MaxDatail_YYYYMM(sid, adjmt_dt: string): string;
      procedure CDDataSet_GB0802PS_CDSet1_Open_Procedure(ID, ADJMT: string);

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
      nnSWork_Year: Integer;
   end;

var
   GB0802JS: TGB0802JS;

implementation

uses DateUtils, mUtils,
   comfunc,
   GBDMT,
   GASPLHT,
   GB1112T,
   GB6011B, GB6011JB, GB6011JT, GB0802PU
, DebugPrint, uLoggerConst, uLogger;

{$R *.dfm}

procedure TGB0802JS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB6011JS := nil;
   Action := caFree;
end;

procedure TGB0802JS.FormShow(Sender: TObject);
var
   II, iResult: LongInt;
   aDept_cd, aDept_nm: Variant;
   sysdate: TDateTime;
begin
    GBDMS.CDSet_Sysdate.Active := True;
    sysdate := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
    dtp_Adj_Dt.Date :=  EncodeDate(YearOf(sysdate - 200), 12, 31);//StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
    GBDMS.CDSet_Sysdate.Active := False;

   // 정산구분 //                          x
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

procedure TGB0802JS.GridTitlle_Setting;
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
      sg_Grid.Cells[26, 0] := '퇴직금합계';
      sg_Grid.Cells[27, 0] := '수  당';
      sg_Grid.Cells[27, 1] := '적용일';
      sg_Grid.Cells[28, 0] := '휴직';
      sg_Grid.Cells[28, 1] := '퇴직금';
      sg_Grid.Cells[29, 0] := '수당근';
      sg_Grid.Cells[29, 1] := '속년수';
      sg_Grid.Cells[30, 0] := '수당근';
      sg_Grid.Cells[30, 1] := '속월수';
      sg_Grid.Cells[31, 0] := '수  당';
      sg_Grid.Cells[31, 1] := '개월수';
      sg_Grid.Cells[32, 0] := '퇴직수당';
      sg_Grid.Cells[32, 1] := '계산금';
      sg_Grid.Cells[33, 0] := '퇴직금';
      sg_Grid.Cells[34, 0] := '퇴직금총계';//'퇴직충당금';
   end;

   AutoSizeGridSync(sg_grid);

end;

procedure TGB0802JS.sg_Grid_Clear_Pro;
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

procedure TGB0802JS.sg_GridGetAlignment(Sender: TObject; ARow,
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

procedure TGB0802JS.sg_GridDrawCell(Sender: TObject; ACol,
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

procedure TGB0802JS.bbt_Update1Click(Sender: TObject);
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

procedure TGB0802JS.sBitBtn4Click(Sender: TObject);
begin
   Close;
end;

function TGB0802JS.GridRowCount_Return: Integer;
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
procedure TGB0802JS.sBitBtn1Click(Sender: TObject);
var
   II, KK, JJ, LL, iResult: Integer;
   s_id, ws_jobtype, ws_deptcd, ws_Date: string;
   n_Temp01, n_Temp02, n_Temp03, n_Temp04, n_Temp05,n_Temp06,nAver_pay: Double;
   a_id,  a_jobtypenm,   a_indte,a_med1, a_med2: string;
   a_retdte, a_WorkYear : Variant;
   n_rest_gi :Integer ;
begin
   try
      Screen.Cursor := crHourGlass;
      Statusbar1.SimpleText := '';
      Statusbar1.Update;
      Gauge1.Progress := 0;
      ws_date := DateToStr2(dtp_Adj_Dt.DateTime);
      ne_10.Value := StrToFloat(IntToStr(iResult));
      sg_Grid.RowCount := sg_Grid.RowCount ;
      iResult := sg_Grid.RowCount -2;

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
                Cells[00, KK]:= IntToStr(II + 1);
                 a_id              := Cells[01, KK] ;   //개인번호
                 a_jobtypenm       := Cells[04, KK] ;   //직종
                 a_indte           := Cells[35, KK] ;  //입사일자
                 a_med1            := Cells[36, KK] ;  //중간정산
                 a_med2            := Cells[37, KK] ;  //중간정산

               if Trim(a_med1) <> '' then
               begin
                  if Trim(a_med2) <> '' then
                     Cells[10, KK] := InsertBar(Get_Wrok_Day(a_med2))
                  else
                     Cells[10, KK] := InsertBar(Get_Wrok_Day(a_med1));
               end
               else
                  if Trim(a_med2) <> '' then
                  Cells[10, KK] := InsertBar(Get_Wrok_Day(a_med2))
               else
                  Cells[10, KK] := InsertBar(a_indte); //입사일자

               fn_get_ret_Calc(
                  Copy(a_jobtypenm, 1, 2),
                  a_indte,
                  a_med1,
                  a_med2,
                  DateToStr2(dtp_Adj_Dt.Date));

//급여산출 기준 일자  정리
//1.기본급여는 휴직기간에 유의해서 마지막 급여일을 구하고 그로부터 3개월이전 값을 기준으로 조회해온다  (2010.02,2010.01,2009.12)
//2.상여는 기본급여에서 구한 마지막 급여일로부터 12개월(일년치 )를 구한다
//3.연월차는 퇴직전 마지막 연월차를 구해오는데 이때 퇴직전에 연월차 발생이없으면
/// 퇴직월에 들어가는 퇴직연월차를 합산해준다.

               n_PytSum := Average_pytsum1(a_id, Copy(a_jobtypenm, 1, 2), DateToStr2(dtp_Adj_Dt.Date));
               n_bns_sum := Average_Bnssum_Calc(a_id, Copy(a_jobtypenm, 1, 2), DateToStr2(dtp_Adj_Dt.Date));

               n_rest_gi  :=0;
               n_rest_gi  :=fn_rest_gign( a_id);
                Cells[11, KK] := IntToStr(n_rest_gi) + '월';//'휴직기간';

              // Cells[11, KK] := '0';              //'휴직기간';

               Cells[12, KK] := FormatFloat('###,##0', nTWork_Year) + '년' + FormatFloat('###,##0', nTWork_Month) + '월'; //'근무년수';

               Cells[13, KK] := FloatToStr(n_PytSum); //'평균급여(기본급)'
               //2010.03.11 평균상여 =12개월동안 발생한 상여의 총액
               Cells[14, KK] := FloatToStr(n_bns_sum ); //평균상여

               //2010.03.11  평균임금 = (평균급여 + 평균상여 )/ 3 = ( Cells[13, KK]+ Cells[14, KK]) /3
               ////          평균임금 = (평균급여 +  (상여총액(FloatToStr(n_bns_sum))을 구해서 일년에 4번발생함으로 나누기 4))/3
               Cells[15, KK] := FloatToStr(RoundTo((n_PytSum + (n_bns_sum / 4))/3, -2) ); //'평균 임금';

               nAver_pay := (RoundTo((n_PytSum + (n_bns_sum / 4))/3, -2) );  //'평균 임금';


               Cells[16, KK] := FloatToStr(nDWork_Year); //'근속년(단수)';
               Cells[17, KK] := FloatToStr(nDWork_Month); //'근속월(단수)';
            //2010.06.14까지 사용본
               if (nDWork_Year > 0) and (nDWork_Month > 5) then
                  nDWork_TMonth := (nDWork_Year + 1) * 12
               else
                  nDWork_TMonth := (nDWork_Year * 12) + nDWork_Month;
            //2010.06.14까지 사용본



               Cells[18, KK] := FloatToStr(nDWork_TMonth); //단수총월수

               n_Temp01 := 0;
               //2010.03.11 단수퇴직금 = 평균임금 * (근속개월/12)
               n_Temp01 := RoundTo( ((n_PytSum + (n_bns_sum / 4))/3)  *   (nDWork_TMonth/12) , 1);
               Cells[19, KK] := FloatToStr(n_Temp01); //'단수퇴직금액';

               //누진 계산
               Cells[20, KK] := FloatToStr(nNWork_Year); //누진년수
               Cells[21, KK] := FloatToStr(nNWork_Month); //누진월수

               //2010.08.11  근속년을 private으로 선언하기 위해..내역생성할때 못갖구가서 -start
               nnSWork_Year := nSWork_Year ;
               //2010.08.11  근속년을 private으로 선언하기 위해..내역생성할때 못갖구가서 -end

               Get_Retlwt_Calc(IntToStr(nNWork_Year), IntToStr(nNWork_Month)); // 누진율 계산(년, 월)
               //2010.08.11 1년미만자 요율은 1로 강제셋팅 -start
                If  nNWork_Year = 0 then
                  begin
                   n_RET_LAW2 := 1;
                  end;

               Cells[22, KK] := FloatToStr(n_RET_LAW); //년누진율
               Cells[23, KK] := FloatToStr(n_RET_LAW2) ;//2010.06.14 FloatToStr(RoundTo(nNWork_Month / 12 * n_RET_LAW2, -2));
               //;                                  //월누진율
               Cells[24, KK] := FloatToStr(nNWork_TMonth); //누진개월수

               n_Temp02 := 0;
               n_Temp02 := RoundTo( ((n_PytSum + (n_bns_sum / 4))/3)  , 1);//2010.06.14 사용본 //n_PytSum + n_bns_sum;

               n_Temp03 := 0;
               if Copy(a_jobtypenm, 1, 2) <> '61' then
               begin
                  n_Temp03 := RoundTo((n_Temp02 * n_RET_LAW) + Trunc(n_Temp02 * (nNWork_Month / 12) * n_RET_LAW2), 1);
               end;
               //누진퇴직금액 = 평균임금 * 퇴직요율 + (평균임금 * 누진월 / 12 * 요율차이)
               Cells[25, KK] := FloatToStr(RoundTo(n_Temp03, 1)); //누진퇴직금액
               Cells[26, KK] := FloatToStr(n_Temp01 + n_Temp03); //퇴직금합계

               n_Temp05 := 0;


               if Copy(a_jobtypenm, 1, 2) <> '61' then
               begin
                  Cells[27, KK] := Cells[7, KK];  //적용일자
                  Cells[29, KK] := FloatToStr(nTWork_Year); //수당근속년수
                  Cells[30, KK] := FloatToStr(nTWork_Month); //수당근속월수
                  Cells[31, KK] := FloatToStr(nTWork_TMonth); //총개월수

                  n_Temp04 := 0;
              //2010.04.21 퇴직수당 = 평균임금 X 근속개월 X 요율
              //////근속개월 =근속개월 -(육아휴직을 제외한 휴직개월)
              ///근속기간 nTWork_TMonth - 휴직기간
                  n_Temp04 := (nAver_pay * ((nTWork_TMonth-n_rest_gi )/12));

                  n_Temp05 := 0;
             ///2010.04.21 nSWork_Year 재직년수(휴직기간과 상관없이 근무한 기간 전부로 산정 -신쌤확인
                  if (nSWork_Year >= 0) and (nSWork_Year < 5) then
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

               Cells[32, KK] := FloatToStr(n_Temp05); //퇴직수당

               //2010.04.27 휴직퇴직금= 평균임금 * (근속개월/12)
               n_Temp06 := 0;
               n_Temp06 := RoundTo( ((n_PytSum + (n_bns_sum / 4))/3)  *   (n_rest_gi /12) , 1);
               Cells[28, KK] := FloatToStr(n_Temp06);//휴직퇴직금

               Cells[33, KK] := FloatToStr(n_Temp01-n_Temp06+n_Temp03) ;//퇴직금(단수퇴직금-휴직퇴직금+누진퇴직금+)
               Cells[34, KK] := FloatToStr(n_Temp01-n_Temp06 + n_Temp03 + n_Temp05); //퇴직급총계 =단수퇴직금-휴직퇴지금+누진퇴직금+퇴직수당

               Inc(KK);
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Application.ProcessMessages;
            sg_Grid.Refresh;
         end;
      end;
      Statusbar1.SimpleText := '▶ 퇴직충당금이 정산되었습니다...';
      Gauge1.Progress := 0;
   finally
      Screen.Cursor := crDefault;
      AutoSizeGridSync(sg_grid);
      //sg_grid.ColWidths[33] := 0;
   end;
end;
{//2011.01.18
procedure TGB0802JS.sBitBtn1Click(Sender: TObject);
var
   II, KK, JJ, LL, iResult: Integer;
   s_id, ws_jobtype, ws_deptcd, ws_Date: string;
   n_Temp01, n_Temp02, n_Temp03, n_Temp04, n_Temp05,n_Temp06,nAver_pay: Double;
   a_id, a_nm, a_ssn, a_deptnm, a_jobtypenm, a_Posrk_nm, a_Pystep: Variant;
   a_indte, a_retdte, a_WorkYear, a_med1, a_med2: Variant;
   n_rest_gi :Integer ;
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

               fn_get_ret_Calc(
                  Copy(a_jobtypenm[II], 1, 2),
                  a_indte[II],
                  a_med1[II],
                  a_med2[II],
                  DateToStr2(dtp_Adj_Dt.Date));

//급여산출 기준 일자  정리
//1.기본급여는 휴직기간에 유의해서 마지막 급여일을 구하고 그로부터 3개월이전 값을 기준으로 조회해온다  (2010.02,2010.01,2009.12)
//2.상여는 기본급여에서 구한 마지막 급여일로부터 12개월(일년치 )를 구한다
//3.연월차는 퇴직전 마지막 연월차를 구해오는데 이때 퇴직전에 연월차 발생이없으면
/// 퇴직월에 들어가는 퇴직연월차를 합산해준다.

               n_PytSum := Average_pytsum1(a_id[II], Copy(a_jobtypenm[II], 1, 2), DateToStr2(dtp_Adj_Dt.Date));
               n_bns_sum := Average_Bnssum_Calc(a_id[II], Copy(a_jobtypenm[II], 1, 2), DateToStr2(dtp_Adj_Dt.Date));

               n_rest_gi  :=0;
               n_rest_gi  :=fn_rest_gign( a_id[II]);
                Cells[11, KK] := IntToStr(n_rest_gi) + '월';//'휴직기간';

              // Cells[11, KK] := '0';              //'휴직기간';

               Cells[12, KK] := FormatFloat('###,##0', nTWork_Year) + '년' + FormatFloat('###,##0', nTWork_Month) + '월'; //'근무년수';

               Cells[13, KK] := FloatToStr(n_PytSum); //'평균급여(기본급)'
               //2010.03.11 평균상여 =12개월동안 발생한 상여의 총액
               Cells[14, KK] := FloatToStr(n_bns_sum ); //평균상여

               //2010.03.11  평균임금 = (평균급여 + 평균상여 )/ 3 = ( Cells[13, KK]+ Cells[14, KK]) /3
               ////          평균임금 = (평균급여 +  (상여총액(FloatToStr(n_bns_sum))을 구해서 일년에 4번발생함으로 나누기 4))/3
               Cells[15, KK] := FloatToStr(RoundTo((n_PytSum + (n_bns_sum / 4))/3, -2) ); //'평균 임금';

               nAver_pay := (RoundTo((n_PytSum + (n_bns_sum / 4))/3, -2) );  //'평균 임금';


               Cells[16, KK] := FloatToStr(nDWork_Year); //'근속년(단수)';
               Cells[17, KK] := FloatToStr(nDWork_Month); //'근속월(단수)';
            //2010.06.14까지 사용본
               if (nDWork_Year > 0) and (nDWork_Month > 5) then
                  nDWork_TMonth := (nDWork_Year + 1) * 12
               else
                  nDWork_TMonth := (nDWork_Year * 12) + nDWork_Month;
            //2010.06.14까지 사용본



               Cells[18, KK] := FloatToStr(nDWork_TMonth); //단수총월수

               n_Temp01 := 0;
               //2010.03.11 단수퇴직금 = 평균임금 * (근속개월/12)
               n_Temp01 := RoundTo( ((n_PytSum + (n_bns_sum / 4))/3)  *   (nDWork_TMonth/12) , 1);
               Cells[19, KK] := FloatToStr(n_Temp01); //'단수퇴직금액';

               //누진 계산
               Cells[20, KK] := FloatToStr(nNWork_Year); //누진년수
               Cells[21, KK] := FloatToStr(nNWork_Month); //누진월수

               //2010.08.11  근속년을 private으로 선언하기 위해..내역생성할때 못갖구가서 -start
               nnSWork_Year := nSWork_Year ;
               //2010.08.11  근속년을 private으로 선언하기 위해..내역생성할때 못갖구가서 -end

               Get_Retlwt_Calc(IntToStr(nNWork_Year), IntToStr(nNWork_Month)); // 누진율 계산(년, 월)
               //2010.08.11 1년미만자 요율은 1로 강제셋팅 -start
                If  nNWork_Year = 0 then
                  begin
                   n_RET_LAW2 := 1;
                  end;

               Cells[22, KK] := FloatToStr(n_RET_LAW); //년누진율
               Cells[23, KK] := FloatToStr(n_RET_LAW2) ;//2010.06.14 FloatToStr(RoundTo(nNWork_Month / 12 * n_RET_LAW2, -2));
               //;                                  //월누진율
               Cells[24, KK] := FloatToStr(nNWork_TMonth); //누진개월수

               n_Temp02 := 0;
               n_Temp02 := RoundTo( ((n_PytSum + (n_bns_sum / 4))/3)  , 1);//2010.06.14 사용본 //n_PytSum + n_bns_sum;

               n_Temp03 := 0;
               if Copy(a_jobtypenm[II], 1, 2) <> '61' then
               begin
                  n_Temp03 := RoundTo((n_Temp02 * n_RET_LAW) + Trunc(n_Temp02 * (nNWork_Month / 12) * n_RET_LAW2), 1);
               end;
               //누진퇴직금액 = 평균임금 * 퇴직요율 + (평균임금 * 누진월 / 12 * 요율차이)
               Cells[25, KK] := FloatToStr(RoundTo(n_Temp03, 1)); //누진퇴직금액
               Cells[26, KK] := FloatToStr(n_Temp01 + n_Temp03); //퇴직금합계

               n_Temp05 := 0;


               if Copy(a_jobtypenm[II], 1, 2) <> '61' then
               begin
                  Cells[27, KK] := Cells[7, KK];  //적용일자
                  Cells[29, KK] := FloatToStr(nTWork_Year); //수당근속년수
                  Cells[30, KK] := FloatToStr(nTWork_Month); //수당근속월수
                  Cells[31, KK] := FloatToStr(nTWork_TMonth); //총개월수

                  n_Temp04 := 0;
              //2010.04.21 퇴직수당 = 평균임금 X 근속개월 X 요율
              //////근속개월 =근속개월 -(육아휴직을 제외한 휴직개월)
              ///근속기간 nTWork_TMonth - 휴직기간
                  n_Temp04 := (nAver_pay * ((nTWork_TMonth-n_rest_gi )/12));

                  n_Temp05 := 0;
             ///2010.04.21 nSWork_Year 재직년수(휴직기간과 상관없이 근무한 기간 전부로 산정 -신쌤확인
                  if (nSWork_Year >= 0) and (nSWork_Year < 5) then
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

               Cells[32, KK] := FloatToStr(n_Temp05); //퇴직수당

               //2010.04.27 휴직퇴직금= 평균임금 * (근속개월/12)
               n_Temp06 := 0;
               n_Temp06 := RoundTo( ((n_PytSum + (n_bns_sum / 4))/3)  *   (n_rest_gi /12) , 1);
               Cells[28, KK] := FloatToStr(n_Temp06);//휴직퇴직금

               Cells[33, KK] := FloatToStr(n_Temp01-n_Temp06+n_Temp03) ;//퇴직금(단수퇴직금-휴직퇴직금+누진퇴직금+)
               Cells[34, KK] := FloatToStr(n_Temp01-n_Temp06 + n_Temp03 + n_Temp05); //퇴직급총계 =단수퇴직금-휴직퇴지금+누진퇴직금+퇴직수당

               Inc(KK);
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Application.ProcessMessages;
            sg_Grid.Refresh;
         end;
      end;
      Statusbar1.SimpleText := '▶ 퇴직충당금이 정산되었습니다...';
      Gauge1.Progress := 0;
   finally
      Screen.Cursor := crDefault;
      AutoSizeGridSync(sg_grid);
      //sg_grid.ColWidths[33] := 0;
   end;
end;
//2011.01.18}
procedure TGB0802JS.ed_idKeyPress(Sender: TObject; var Key: Char);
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
      sBitBtn5Click(nil);
   end;
end;

procedure TGB0802JS.sBitBtn3Click(Sender: TObject);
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

procedure TGB0802JS.sg_GridClickSort(Sender: TObject; ACol: Integer);
var
   nRow: Integer;
begin
   for nRow := 2 to sg_Grid.RowCount - 1 do
   begin
      sg_Grid.Cells[0, nRow] := IntToStr(nRow - 1);
   end;
end;

function TGB0802JS.Select_gainsamt_Person_List(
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
//퇴직충당금은 1년 미만인 사람도 포함해서 생성된다.(신쌤)
//조회하는 날짜에 재직중인 사람들은 다 포함하여 생성
      Sql.Add('SELECT A.ID,A.NM,A.SSN,B.DEPT_NAME,A.JOBTYPE_CD||''/''||B.JOBTYPE_NAME JOBTYPE_NAME,A.POSRK_CD||''/''||B.POSRK_NAME,A.PYSTEP,A.IN_DTE,A.RET_DTE, ');
      Sql.Add('       (DATEDIFF(MM,CONVERT(DATETIME,A.IN_DTE),CONVERT(DATETIME,' + QuotedStr(s_Date) + ')) + 1) WORKYR,                ');
      Sql.Add('         case    when  isnull(RET_M_NY,''19000101'') <> D.ADJMT_DT then  D.ADJMT_DT                                                              ');
      Sql.Add('                else  RET_M_NY  end RET_M_NY ,                                                                                                   ');
      Sql.Add('       RET_M_NY2                                                                                                                                 ');
      Sql.Add(' FROM  GAINSAMT A, GAINSAMT_VIEW B, GBSALBCT C ,                                                                                                 ');
      //Sql.Add(' (select ID, max(ADJMT_DT)  ADJMT_DT   from  GBMIDRETIDT group by ID ) D                                                                         ');
      //Sql.Add(' (select ID, max(ADJMT_DT)  ADJMT_DT   from  GBRETMIT group by ID ) D                                                                         ');
      Sql.Add(' (select ID, max(MID_RET_DT)  ADJMT_DT   from  GBRETMIT group by ID ) D                                                                         ');
      Sql.Add('WHERE 1 = 1                                                                                                                                      ');
      Sql.Add(' AND A.ID = B.ID                                                                                                                                 ');
      Sql.Add(' AND A.ID = C.ID                                                                                                                                 ');
      Sql.Add(' AND A.ID *= D.ID                                                                                                                                ');
//겸직교수,기초교수제외
      Sql.Add(' and A.JOBTYPE_CD not in (''20'',''21'')                                                                                                         ');
      Sql.Add(' AND A.IN_DTE <=  ' + QuotedStr(s_Date) + '                                                                                                      ');
      Sql.Add(' AND (A.RET_DTE >= ' + QuotedStr(s_Date) + ' OR RTRIM(A.RET_DTE) IS NULL)                                                                        ');
//2011.01.18 단시간 원은 퇴직금 계산하지 않는다.-start
      Sql.Add(' AND C.JOBTYPE1_CD <> ''4''                                                                                                                        ');
//2011.01.18 단시간 원은 퇴직금 계산하지 않는다.-end
      if Trim(ws_id) <> '' then
         Sql.Add(' AND A.ID = ' + QuotedStr(ws_id) + '                                                                                                          ');
      if Trim(ws_jobtype) <> '' then
         Sql.Add(' AND C.JOBTYPE1_CD = ' + QuotedStr(ws_jobtype) + '                                                                                            ');
      if Trim(ws_deptcd) <> '' then
         Sql.Add(' AND A.DEPT_CD LIKE ' + QuotedStr(ws_deptcd) + '                                                                                              ');
      Sql.EndUpdate;
      mEMO1.Text := sQL.Text;
      LogWrite(TraceValue, 'SQL', 'Select_DetailData_Pytsum' + CRLF + SQLDebug(CQuery));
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

function TGB0802JS.Select_gbremnmt_List(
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

procedure TGB0802JS.sBitBtn2Click(Sender: TObject);
var
   nRow, nRc,n_rest_gi: integer;
   aid: string;
begin
   Gauge1.Progress := 0;
   Gauge1.MaxValue := sg_Grid.RowCount - 2;
   //대상자 선정을 먼저하고 나중에 생성하면 총급여가 달라질수 있음
   //총급여는 메인화면 그리드에 있는 것을 갖고 오기때문에 그럴수 있음...
   //그래서 저장할때 한번더 눌러준다...꾸욱...2011.01.18-start
   sBitBtn1Click(sender);
   //end


   begin_work(DQuery);
   if AllDelete.Checked = True then
   begin
      with DQuery do
      begin
         Sql.BeginUpdate;
         SQL.Clear;
         Sql.Add(' DELETE FROM   GBREMNRT_RES ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
         Sql.EndUpdate;
         ExecSql;
         Sql.BeginUpdate;
         SQL.Clear;
         Sql.Add(' DELETE FROM   GBREMNDT_RES ');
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
            Sql.Add('SELECT a.ID,a.RET_M_NY,a.RET_M_NY2,a.JOBTYPE_CD,a.NM,a.SSN,a.JOBTYPE1_CD,a.POSRK_CD,a.COST_UNT_CD,a.NEW_PYSTEP,a.IN_HOSPI_DT,a.RET_DT,(c.ZIPNM+b.ADDR) ADDR');
            Sql.Add(' FROM GBSALBCT a, GAINSAMT b ,GAZIPNOT c');
            Sql.Add(' WHERE a.ID = ' + QuotedStr(Trim(sg_Grid.Cells[1, nRow])) + ' ');
            Sql.Add(' and   a.ID =b.ID ');
            Sql.Add(' and   b.ADDR_ZIP *=c.ZIPCODE');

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
                     DQuery.Sql.Add(' DELETE FROM   GBREMNRT_RES ');
                     DQuery.Sql.Add(' WHERE 1 = 1 ');
                     DQuery.Sql.Add('   AND ID = ' + QuotedStr(Trim(aID)) + ' ');
                     DQuery.Sql.Add('   AND ADJMT_DT = ' + QuotedStr(DateToStr2(dtp_Adj_Dt.Date)) + ' ');
                     ExecSql;
                  end;

                  DQuery.Sql.BeginUpdate;
                  DQuery.SQL.Clear;
                  DQuery.Sql.Add('  INSERT INTO  GBREMNRT_RES (   ');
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

                  DQuery.Sql.Add('            ,    D_FDTE        ');
                  DQuery.Sql.Add('            ,    D_TDTE        ');
                  DQuery.Sql.Add('            ,    N_FDTE        ');
                  DQuery.Sql.Add('            ,    N_TDTE        ');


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

                  DQuery.Sql.Add('            ,    :tad_nD_FDTE      ');
                  DQuery.Sql.Add('            ,    :tad_nD_TDTE      ');
                  DQuery.Sql.Add('            ,    :tad_nN_FDTE      ');
                  DQuery.Sql.Add('            ,    :tad_nN_TDTE      ');

                  DQuery.Sql.Add('          )   ');
                  DQuery.Sql.EndUpdate;
                  Memo1.Text := DQuery.SQL.Text;
                  DQuery.Parameters.ParamByName('tad_ID').Value          := CQuery.FieldByName('ID').AsString;
                  DQuery.Parameters.ParamByName('tad_ADJMT_DT').Value    := DateToStr2(dtp_Adj_Dt.Date);
                  DQuery.Parameters.ParamByName('tad_RET_DT').Value      := CQuery.FieldByName('RET_DT').AsString;
                  DQuery.Parameters.ParamByName('tad_MID1_RET_DT').Value := CQuery.FieldByName('RET_M_NY').AsString;
                  DQuery.Parameters.ParamByName('tad_MID2_RET_DT').Value := CQuery.FieldByName('RET_M_NY2').AsString;
                  DQuery.Parameters.ParamByName('tad_JOBTYPE_CD').Value  := CQuery.FieldByName('JOBTYPE_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_NM').Value          := CQuery.FieldByName('NM').AsString;
                  DQuery.Parameters.ParamByName('tad_SSN').Value         := CQuery.FieldByName('SSN').AsString;
                  DQuery.Parameters.ParamByName('tad_JOBTYPE1_CD').Value := CQuery.FieldByName('JOBTYPE1_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_POSRK_CD').Value    := CQuery.FieldByName('POSRK_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_COST_UNT_CD').Value := CQuery.FieldByName('COST_UNT_CD').AsString;
                  DQuery.Parameters.ParamByName('tad_PYSTEP').Value      := CQuery.FieldByName('NEW_PYSTEP').AsString;
                  DQuery.Parameters.ParamByName('tad_IN_HOSPI_DT').Value := CQuery.FieldByName('IN_HOSPI_DT').AsString;
                  DQuery.Parameters.ParamByName('tad_PHONE').Value       := '';
                  DQuery.Parameters.ParamByName('tad_ADDR').Value        := CQuery.FieldByName('ADDR').AsString;
                ///2010.03.16단수및 누진기간 구하기
                               fn_get_ret_Calc(
                                               CQuery.FieldByName('JOBTYPE_CD').AsString,
                                               CQuery.FieldByName('IN_HOSPI_DT').AsString,
                                               CQuery.FieldByName('RET_M_NY').AsString,
                                               CQuery.FieldByName('RET_M_NY2').AsString,
                                               CQuery.FieldByName('RET_DT').AsString);

                DQuery.Parameters.ParamByName('tad_nD_FDTE').Value       := nD_FDTE ;
                DQuery.Parameters.ParamByName('tad_nD_TDTE').Value       := nD_TDTE ;
                DQuery.Parameters.ParamByName('tad_nN_FDTE').Value       := nN_FDTE ;
                DQuery.Parameters.ParamByName('tad_nN_TDTE').Value       := nN_TDTE ;


                  with sg_Grid do
                  begin
                   n_rest_gi :=StrToInt(trim(StringReplace(Cells[11,nRow], '월', '', [rfReplaceAll ])));

                     DQuery.Parameters.ParamByName('tad_APRET_DT').Value   := DeleteBar(Cells[10, nRow]);
                     DQuery.Parameters.ParamByName('tad_LAY_FDTE').Value   := '';
                     DQuery.Parameters.ParamByName('tad_LAY_TDTE').Value   := '';
                     DQuery.Parameters.ParamByName('tad_WORK_MONTH').Value := StrToFloat(DeleteComma(Cells[31, nRow])); //(StrToInt(Cells[16, nRow]) * 12) + StrToInt(Cells[17, nRow]); //근속기간
                     DQuery.Parameters.ParamByName('tad_TPAY_SUM').Value   := StrToFloat(DeleteComma(Cells[13, nRow]));  //평균급여
                     DQuery.Parameters.ParamByName('tad_TBNS_SUM').Value   := StrToFloat(DeleteComma(Cells[14, nRow]));  //상여
                     DQuery.Parameters.ParamByName('tad_AVER_TPAY').Value  := StrToFloat(DeleteComma(Cells[15, nRow]));
                     DQuery.Parameters.ParamByName('tad_DRET_MONTH').Value := (StrToInt(Cells[16, nRow]) * 12) + StrToInt(Cells[17, nRow]);
                     DQuery.Parameters.ParamByName('tad_DRET_UPMON').Value := n_rest_gi;  //휴직기간
                     DQuery.Parameters.ParamByName('tad_DRET_DALW').Value  := StrToFloat(DeleteComma(Cells[19, nRow])); //단수퇴직금
                     DQuery.Parameters.ParamByName('tad_NRET_MONTH').Value := StrToFloat(DeleteComma(Cells[24, nRow])); //단수기간
                     DQuery.Parameters.ParamByName('tad_NRET_YAVR').Value  := StrToFloat(DeleteComma(Cells[22, nRow]));
                     DQuery.Parameters.ParamByName('tad_NRET_MAVR').Value  := StrToFloat(DeleteComma(Cells[23, nRow]));
                     DQuery.Parameters.ParamByName('tad_NRET_NALW').Value  := StrToFloat(DeleteComma(Cells[25, nRow]));
                     DQuery.Parameters.ParamByName('tad_ALOW_DTE').Value   := DeleteBar(Cells[7, nRow]);
                     DQuery.Parameters.ParamByName('tad_ALOW_MONTH').Value := StrToFloat(DeleteComma(Cells[31, nRow])); //수당 개월수
                     DQuery.Parameters.ParamByName('tad_ALOW_SALW').Value  := StrToFloat(DeleteComma(Cells[32, nRow])); //퇴직수당
                     DQuery.Parameters.ParamByName('tad_ALOW_CALW').Value  := StrToFloat(DeleteComma(Cells[33, nRow])); //퇴직금(단수퇴직금-휴직퇴직금)
                     DQuery.Parameters.ParamByName('tad_RET_ALW').Value    := StrToFloat(DeleteComma(Cells[34, nRow])); //퇴직금총계
                     DQuery.Parameters.ParamByName('tad_GATAX').Value      := 0;
                     DQuery.Parameters.ParamByName('tad_RES_TAX').Value    := 0;
                     if Cells[28, nRow] ='' then
                         DQuery.Parameters.ParamByName('tad_MRET_ALW').Value   := 0
                     else
                          DQuery.Parameters.ParamByName('tad_MRET_ALW').Value   :=StrToFloat(DeleteComma(Cells[28, nRow]));   //휴직기간 퇴직금
                  end;
                  DQuery.Parameters.ParamByName('tad_EDIT_ID').Value       := s_UserId;

                  DQuery.ExecSql;
               end;
            except on E: Exception do
               begin
                  rollback_work(DQuery);
                  ShowMessage(' 퇴직충당금정산 기초 자료 생성에 오류가 발생하였습니다. ');
                  Exit;
               end;
            end;
         end;
//급여산출 기준 일자  정리
//1.기본급여는 휴직기간에 유의해서 마지막 급여일을 구하고 그로부터 3개월이전 값을 기준으로 조회해온다  (2010.02,2010.01,2009.12)
//2.상여는 기본급여에서 구한 마지막 급여일로부터 12개월(일년치 )를 구한다
//3.연월차는 퇴직전 마지막 연월차를 구해오는데 이때 퇴직전에 연월차 발생이없으면
/// 퇴직월에 들어가는 퇴직연월차를 합산해준다.
      //1.기본급여내역 생성
         nRc := Select_DetailData_Pytsum(aid, DateToStr2(dtp_Adj_Dt.Date));

      //2.상여내역 생성
         if nRc >= 0 then
         begin
            nRc := Select_DetailData_Bnssum(aid, DateToStr2(dtp_Adj_Dt.Date));
         end;

         if nRc < 0 then
         begin
            rollback_work(DQuery);
            ShowMessage(' 퇴직정산 자료 생성에 오류가 발생하였습니다. ');
            Exit;
         end;
      //3.세금계산
         if nRc >= 0 then
         begin
            nRc := fn_cal_tax(aid, DateToStr2(dtp_Adj_Dt.Date));
         end;


      end;

      Gauge1.Progress := Gauge1.Progress + 1;
      Application.ProcessMessages;
   end;
   commit_work(DQuery);
   ShowMessage('자료 생성을 완료하였습니다. ');
end;

//1.기본급여생성-start
function TGB0802JS.Select_DetailData_Pytsum(sid, adjmt_dt: string): Integer;
var
   iResult, ntemp: Integer;
   sMaxpy_dt, sbf_pydt, sNextYear: string;
   sbf_pydt_ts,sbf_pydt_te ,sbf_pydt_me ,cls,FDT,TDT,smid_pydt,SQLString : string;
   SQLString1 :String ;
begin
   iResult := 0;
   sbf_pydt := '';
   sMaxpy_dt := '';
  //시간외성 수당을 구하기 위해..-start
   sbf_pydt_ts  :='';
   sbf_pydt_te  :='';
   //시간외성 수당을 구하기 위해..-end
   SQLString :='';
   SQLString1 :='';

///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -start
    with AQuery do
    begin
       Sql.Clear;
       Sql.Add(' /*산전휴가나 그밖의 휴직이 있는경우 산전휴가일자와 휴직시작일자를 비교하여 큰것의 값을 가져돈다*/          ');
       Sql.Add('select ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1                                                 ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_CLS                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_CLS                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1                                                                                ');
       Sql.Add('              else null  end ) cls,                                                                         ');
       Sql.Add('      ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and           ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_FDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_FDT                                                                            ');
       Sql.Add('             else null  end ) FDT,                                                                          ');
       Sql.Add('       ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_TDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_TDT                                                                            ');
       Sql.Add('             else null  end ) TDT                                                                           ');
//       Sql.Add(',ID,NM,SSN,JOBTYPE1_CD,JOBTYPE_CD,POSRK_CD,COST_UNT_CD,NEW_PYSTEP,IN_HOSPI_DT,RET_DT,RET_M_NY,RET_M_NY2,ADDR ');
       Sql.Add('from GBSALBCT                                                                                               ');
       Sql.Add('where 1=1                                                                                                   ');
       Sql.Add('and ID =' + QuotedStr(Trim(sid)) + '                                                                        ');
//2010.08.11 급여기본에 퇴직일자가 안들어간다.예상치니까..--;;)
//       Sql.Add('and   isnull(RET_DT,''99999999'') = ' + QuotedStr(adjmt_dt) + '                                             ');
     Open;
    cls := Fields[0].AsString;
    FDT := Fields[1].AsString;
    TDT := Fields[2].AsString;
   end;
///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -end


   //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -start
    sMaxpy_dt := Max_Pydt_S(sid, adjmt_dt);
   //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -end

    //퇴직일자보다 마지막 급여일이 작으면 그냥두고
    //퇴직일자보다 마지막 급여일이 크면 산출된 급여일에서 한달을 뺴준다.
    // 2010.02.28이면 마지막 급여일이 2010.02.17이니까 그냥 두고
    // 2010.03.12이면 마지막 급여일이 2010.03.17이 되니까 2010.02.17을 구해준다.
  if   adjmt_dt > sMaxpy_dt then
       sMaxpy_dt :=sMaxpy_dt
  else
       sMaxpy_dt :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt));



   try
      if sMaxpy_dt <> '' then
      begin
         sbf_pydt := Copy(getBeForeMonth('-2', sMaxpy_dt), 1, 6) + '01';

         ///2010.03.22 2.휴직자들 휴직일자 산출을 위해서 -start
        //휴직종료일이 퇴직전3개월시작일보다 크거나 같고 산전휴직이면
        //60일을 기준으로 금액을 산출..60일이전달까지 정상급여 발생 신정선쌤확인 60일되는일자보다 작은급여일 중에 제일큰값

        //ex )2009.09.21~2009.12.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.10, 2010.01, 2010.02
        if (copy(TDT,1,6) =  copy(sbf_pydt,1,6)) and (cls = '0214')  then
           begin
           sbf_pydt := Copy(getBeForeMonth('1', sbf_pydt), 1, 6) + '01';  //2010.01
           sMaxpy_dt:= sMaxpy_dt;                                         //2010.02
           smid_pydt:=get_NextDay(FDT, '59'); //중간일자를 구한다
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));      //2009.10
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))    ';

          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
          SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sbf_pydt_me) + ' ))   ';
           end
         //ex )2009.10.21~2010.01.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.10, 2009.11, 2010.02
         else if (copy(TDT,1,6) >  copy(sbf_pydt,1,6)) and (cls = '0214') and (copy(TDT,1,6) <  copy(sMaxpy_dt,1,6)) then
           begin
           sMaxpy_dt:= sMaxpy_dt;                                          //2010.02
           smid_pydt:=get_NextDay(FDT, '59'); //중간일자를 구한다
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));      //2009.11
           sbf_pydt := Copy(getBeForeMonth('-1', smid_pydt), 1, 6) + '01'; //2009.10
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(smid_pydt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sMaxpy_dt) + ' ))    ';

          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_me) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sbf_pydt_te) + ' ))   ';
           end
         //ex )2009.11.21~2010.02.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.08, 2009.09, 2009.10
         else if (copy(TDT,1,6) =  copy(sMaxpy_dt,1,6)) and (cls = '0214')  then
           begin
           smid_pydt:=get_NextDay(FDT, '59'); //중간일자를 구한다
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));
           sbf_pydt := Copy(getBeForeMonth('-2', smid_pydt), 1, 6) + '01';
           sMaxpy_dt:= smid_pydt;
           SQLString :='AND (PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(smid_pydt) + ')    ';
           //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND (PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_me) + ')    ';
           end

         ///2010.03.22 2.휴직자들 휴직일자 산출을 위해서 -start
        //휴직종료일이 퇴직전3개월시작일보다 크거나 같고 산전휴직아니면

         //ex )2009.09.21~2009.12.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.8, 2010.01, 2010.02
         else if (copy(TDT,1,6) =  copy(sbf_pydt,1,6)) and (cls <> '0214')  then
           begin
           sbf_pydt := Copy(getBeForeMonth('1', sbf_pydt), 1, 6) + '01';   //2010.01
           sMaxpy_dt:= sMaxpy_dt;                                          //2010.02
           smid_pydt:= Copy(getBeForeMonth('-1', FDT), 1, 6) + '01';
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));     //2009.8
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))    ';

          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
          SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sbf_pydt_me) + ' ))   ';

           end
         //ex )2009.10.21~2010.01.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
         //구해와야하는 월..2009.08, 2009.09, 2010.02
         else if (copy(TDT,1,6) >  copy(sbf_pydt,1,6)) and (cls <> '0214') and (copy(TDT,1,6) <  copy(sMaxpy_dt,1,6)) then
           begin
           smid_pydt := sMaxpy_dt;//Copy(getBeForeMonth('2', sbf_pydt), 1, 6) + '01';  //2010.02
           sbf_pydt := Max_Pydt(sid, FDT);                                             //2009.08
           sMaxpy_dt:= Copy(getBeForeMonth('2', FDT), 1, 6) + '01';                    //2009.09
           sMaxpy_dt:=Max_Pydt(sid, sMaxpy_dt);
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))    ';
          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))   ';
           end
         //ex )2009.11.21~2010.02.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
         else if (copy(TDT,1,6) =  copy(sMaxpy_dt,1,6)) and (cls <> '0214')  then
           begin
           sbf_pydt := Copy(getBeForeMonth('-3', FDT), 1, 6) + '01';
           sMaxpy_dt:=Max_Pydt(sid, getBeForeMonth('-1', FDT));

           SQLString :='AND (PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    ';
          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND (PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    ';
           end
         else
            begin
             sbf_pydt :=sbf_pydt;
             sMaxpy_dt :=sMaxpy_dt;
             SQLString :='AND (PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    ';
//2011.03.18 D7064 한수연 수당성을 구해오는데 max값을 구하니 2011.01.25갖고 와서  17일에 발생한 수당이 누락되어
//시작하는 날(sbf_pydt_ts )은 년월을 갖고와서 일에 '01'을 붙이고
//끝난는 날(sbf_pydt_te)은 년월을 갖고와서 일에 마지막 날을 붙이도록 수정
           //시간외성 수당을 구하기 위해..-start
           sbf_pydt_ts  := copy(Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt)),1,6) +'01' ;
           //변수 두번쓰기 귀찮아서 그냥 일단 끝나는날에 값을 갖구온다.kcMonthDays에 넣어주기위해
           sbf_pydt_te  :=   Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt)) ;
           IF   sbf_pydt_te <> ''    then
           begin
           sbf_pydt_te :=  copy(sbf_pydt_te,1,6)+
                         IntToStr(kcMonthDays(StrToInt(Copy(sbf_pydt_te, 5,2 )),StrToInt(Copy(sbf_pydt_te, 1, 4)))) ;
           end;
//2011.03.18 D7064 한수연 수당성을 구해오는데 max값을 구하니 2011.01.25갖고 와서  17일에 발생한 수당이 누락되어
//시작하는 날(sbf_pydt_ts )은 년월을 갖고와서 일에 '01'을 붙이고
//끝난는 날(sbf_pydt_te)은 년월을 갖고와서 일에 마지막 날을 붙이도록 수정
//시간외성 수당을 구하기 위해..-end


{//2011.03.18까지 사용본 -start
           //시간외성 수당을 구하기 위해..-start
            sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt));
            sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
           //시간외성 수당을 구하기 위해..-end   26인이유..마지막월을 구하기 귀찮아서..2월일경우대비 급여일보다 크기만하면됨
//2011.03.18까지 사용본 -end}
            //2010.01.04 다음달 급여내역이 없는경우 퇴직인경우
            //             2010.12.31 퇴직이면 담달 급여 2011.01은 급여내역이 없으므로 그것을 감안하도록  추가 -start
            IF   sbf_pydt_te = ''    then
              sbf_pydt_te :=  sMaxpy_dt
            ELSE
              sbf_pydt_te :=sbf_pydt_te;
            //             2010.12.31 퇴직이면 담달 급여 2011.01은 급여내역이 없으므로 그것을 감안하도록  추가 -end

            SQLString1 := 'AND PY_DT >=  ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ' ';
            end;


         //1. 기본급여,제수당을 구한다.
         with CQuery do
         begin
            if AllDelete.Checked = False then
            begin
               Sql.Clear;
               Sql.Add(' DELETE FROM   GBREMNDT_RES                         ');
               Sql.Add(' WHERE 1 = 1                                    ');
               Sql.Add('   AND ID = ' + QuotedStr(Trim(sid)) + '        ');
               Sql.Add('   AND ADJMT_DT = ' + QuotedStr(adjmt_dt) + '   ');
               ExecSql;
            end;

            Sql.BeginUpdate;
            Sql.Clear;

//급여산출 기준 일자  정리
//1.기본급여는 휴직기간에 유의해서 마지막 급여일을 구하고 그로부터 3개월이전 값을 기준으로 조회해온다  (2010.02,2010.01,2009.12)
//2.상여는 기본급여에서 구한 마지막 급여일로부터 12개월(일년치 )를 구한다
//3.연월차는 퇴직전 마지막 연월차를 구해오는데 이때 퇴직전에 연월차 발생이없으면
/// 퇴직월에 들어가는 퇴직연월차를 합산해준다.


  //2010.08.09  -start
  //1.1년미만자 처리를 위해 구분한다...
  //2.기본금: 가장 최근달(급여에 손해를 보지않는범위)의 급여를 기준으로 곱하기 * 3 함  임의생성
  //(기본급여,위험수당,진료수당,장기근속,직책수당,기술+출납,가계보조,대우+별정,감사수당,보건수당,
  // 급식보조,교통보조,선택진료,업무연구 수당만 더한다)
  //3.상여금: 정률곱하기(연월차수당,연월차보전은 잡지않기로 결정 -2010-08-06 14:00확인)
  // 일반상여,가계지원비,특별상여,정근수당 더함 ( 일반상여 :(기본급+직책수당) *2.5 ,가계지원비 : 기본급 * 2.5 ,특별상여   : 기본급 )


   IF   nnSWork_Year = -1 THEN //*1년미만*/
    BEGIN
               Sql.Add('            SELECT  A.ID,B.RET_DT ,SUBSTRING(PY_YM_1,1,6)  PY_YM,                                                         ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('            sum(tmo_PYMT_BON_1 ) tmo_PYMT_BON ,        /*기본급(본봉) */                                                  ');
               Sql.Add('            sum(tmo_DNGR_ALW_1 ) tmo_DNGR_ALW ,        /*위험수당*/                                                       ');
               Sql.Add('            sum(tmo_TRT_ALW_1  ) tmo_TRT_ALW  ,        /*진료수당*/                                                       ');
               Sql.Add('            sum(tmo_LTERM_ALW_1) tmo_LTERM_ALW,        /*장기근속수당*/                                                   ');
               Sql.Add('            0                     tmo_OT_ALW   ,        /*시간외수당*/                                                     ');
               Sql.Add('                        /*report 2번째줄 세로로*/                                                                         ');
               Sql.Add('            0                    tmo_HOLI_ALW    ,    /*휴일근무수당+명절근무수당*/                                     ');
               Sql.Add('            0                    tmo_NGT_ALW     ,    /*야간근무*/                                                      ');
               Sql.Add('            0                    tmo_NNGT_ALW    ,    /*통상야간*/                                                      ');
               Sql.Add('            0                    tmo_COO_TRT_ALW ,    /*야간가산*/                                                      ');
               Sql.Add('            sum(tmo_DUTY_ALW_1   ) tmo_DUTY_AL ,       /*직책수당*/                                                       ');
               Sql.Add('                        /*report 3번째줄 세로로*/                                                                         ');
               Sql.Add('            sum(tmo_TECH_ALW_1  )   tmo_TECH_ALW   ,  /*기술수당(교수직연구비)+출납수당*/                                 ');
               Sql.Add('            sum(tmo_LVSPRT_ALW_1)   tmo_LVSPRT_ALW ,  /*가계보조수당*/                                                    ');
               Sql.Add('            sum(tmo_SPEC_ALW_1  )   tmo_SPEC_ALW   ,  /*비서수당+별정수당+별정전문직수당+대우수당*/                       ');
               Sql.Add('            sum(tmo_AUDT_ALW_1  )   tmo_AUDT_ALW   ,  /*감사수당*/                                                        ');
               Sql.Add('            sum(tmo_OTH2_ALW_1  )   tmo_OTH2_ALW   ,  /*보건수당*/                                                        ');
               Sql.Add('                         /*report 4번째줄 세로로*/                                                                        ');
               Sql.Add('            0                    tmo_OTH_D_MN2  ,       /*생휴*/                                                        ');
               Sql.Add('            sum(tmo_MEAL_SPRT_M_1) tmo_MEAL_SPRT_M,       /*급식보조비*/                                                  ');
               Sql.Add('            sum(tmo_TRAF_SPRT_M_1) tmo_TRAF_SPRT_M,       /*교통보조비*/                                                  ');
               Sql.Add('            sum(tmo_PRTRT_ALW_1  ) tmo_PRTRT_ALW  ,       /*선택진료수당*/                                                ');
               Sql.Add('            0                    tmo_RSRCH_ALW  ,       /*연구보조비*/                                                  ');
               Sql.Add('                         /*report 5번째줄 세로로*/                                                                        ');
               Sql.Add('                                                            /*국고교원*/                                                  ');
               Sql.Add('             0                     tmo_NT_TEACH_S,        /*봉급조정*/                                                  ');
               Sql.Add('             sum(tmo_SP_P_ALW_1   )  tmo_SP_P_ALW  ,        /*업무연구수당*/                                              ');
               Sql.Add('             0                      tmo_UNFEE_MN        /*토요진료수당*/                                                 ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('from                                                                                                                      ');
               Sql.Add('(                                                                                                                         ');
               Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                    ');
               Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                               ');
               Sql.Add('/*첫번째달*/                                                                               ');
               Sql.Add('SELECT     ID, SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                                 ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)            tmo_LVSPRT_ALW_1    ,   /*가계보조수당 + 가족수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                         /*비서수당+별정수당+별정전문직수당+대우수당*/                                                    ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0) tmo_OTH2_ALW_1         ,   /*보건수당 + 장애인진료수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                         0                          tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                            /*국고교원*/                                  ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBMOSALT                                                                                          ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('SELECT    ID,   SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                                ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                        /*비서수당+별정수당+별정전문직수당+대우수당*/                                                     ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                               /*국고교원*/                               ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBCAMOSALT                                                                                        ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('/*두번째달*/                                                                               ');
               Sql.Add('SELECT     ID,                                                                                                            ');
               Sql.Add('        substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                         ');
               Sql.Add('        +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,             ');
               Sql.Add('               IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                         /*비서수당+별정수당+별정전문직수당+대우수당*/                                                    ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                         0                          tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                            /*국고교원*/                                  ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBMOSALT                                                                                          ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('SELECT     ID,                                                                                                            ');
               Sql.Add('        substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                         ');
               Sql.Add('        +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,             ');
               Sql.Add('               IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                        /*비서수당+별정수당+별정전문직수당+대우수당*/                                                     ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                               /*국고교원*/                               ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBCAMOSALT                                                                                        ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('/*세번째달*/                                                                               ');
               Sql.Add('SELECT     ID,                                                                                                            ');
               Sql.Add('        substring((convert(varchar(10), DATEADD(MM,-2,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                         ');
               Sql.Add('        +substring((convert(varchar(10), DATEADD(MM,-2,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,             ');
               Sql.Add('               IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                         /*비서수당+별정수당+별정전문직수당+대우수당*/                                                    ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                         0                          tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                            /*국고교원*/                                  ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBMOSALT                                                                                          ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('SELECT     ID,                                                                                                            ');
               Sql.Add('        substring((convert(varchar(10), DATEADD(MM,-2,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                         ');
               Sql.Add('        +substring((convert(varchar(10), DATEADD(MM,-2,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,             ');
               Sql.Add('               IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                        /*비서수당+별정수당+별정전문직수당+대우수당*/                                                     ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                               /*국고교원*/                               ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBCAMOSALT                                                                                        ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add(') A   , GBSALBCT  B                                                                                                       ');
               Sql.Add('where   A.ID =B.ID                                                                                                        ');
               Sql.Add('group by  A.ID,B.RET_DT,SUBSTRING(PY_YM_1,1,6) ,IN_HOSPI_DT_1                                                             ');

{  //2010.08.11 수당성은 어차피 더하지 않기때문에 뺀다..혹시 쓸지모르니까 막아만 둔다..이러니까 쿼리가 길어지지--;;
               Sql.Add(' union all                                                                                                                ');
               Sql.Add('SELECT     ID,                                                                                                            ');
               Sql.Add('        substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                         ');
               Sql.Add('        +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,             ');
               Sql.Add('                                  IN_HOSPI_DT IN_HOSPI_DT_1,                                                              ');
               Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
               Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
               Sql.Add('                                  /*평균임금구하기*/                                                                      ');
               Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
               Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
               Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
               Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
               Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
               Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
               Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
               Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
               Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
               Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
               Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
               Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
               Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
               Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
               Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
               Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
               Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
               Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
               Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
               Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
               Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
               Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
               Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
               Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
               Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
               Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
               Sql.Add('                                                                                     /*국고교원*/                         ');
               Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
               Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
               Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
               Sql.Add('                            FROM GBMOSALT                                                                                 ');
               Sql.Add('                            WHERE 1 = 1                                                                                   ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sbf_pydt_te) + '                                                  ');
               Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
               Sql.Add('                              AND PY_CD = ''1''                                                                           ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('     SELECT     ID,                                                                                                       ');
               Sql.Add('      substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                           ');
               Sql.Add('                     +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,');
               Sql.Add('                                 IN_HOSPI_DT IN_HOSPI_DT_1,                                                               ');
               Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
               Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
               Sql.Add('                                  /*평균임금구하기*/                                                                      ');
               Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
               Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
               Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
               Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
               Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
               Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
               Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
               Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
               Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
               Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
               Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
               Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
               Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
               Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
               Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
               Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
               Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
               Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
               Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
               Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
               Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
               Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
               Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
               Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
               Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
               Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
               Sql.Add('                                                                                     /*국고교원*/                         ');
               Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
               Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
               Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
               Sql.Add('                     FROM GBCAMOSALT                                                                                      ');
               Sql.Add('                            WHERE 1 = 1                                                                                   ');
               Sql.Add('                              AND PY_DT = ' + QuotedStr(sbf_pydt_te) + '                                                  ');
               Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
               Sql.Add('                              AND PY_CD = ''1''                                                                           ');
               Sql.Add(') A   , GBSALBCT  B                                                                                                       ');
               Sql.Add('where   A.ID =B.ID                                                                                                        ');
               Sql.Add('group by  A.ID,B.RET_DT,SUBSTRING(PY_YM_1,1,6) ,IN_HOSPI_DT_1                                                             ');
//2010.08.11 수당성은 어차피 더하지 않기때문에 뺀다..혹시 쓸지모르니까 막아만 둔다..이러니까 쿼리가 길어지지--;;}

   END
  ELSE
   BEGIN
               Sql.Add('            SELECT  A.ID,B.RET_DT ,SUBSTRING(PY_YM_1,1,6)  PY_YM,                                                         ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('            sum(tmo_PYMT_BON_1 ) tmo_PYMT_BON ,        /*기본급(본봉) */                                                  ');
               Sql.Add('            sum(tmo_DNGR_ALW_1 ) tmo_DNGR_ALW ,        /*위험수당*/                                                       ');
               Sql.Add('            sum(tmo_TRT_ALW_1  ) tmo_TRT_ALW  ,        /*진료수당*/                                                       ');
               Sql.Add('            sum(tmo_LTERM_ALW_1) tmo_LTERM_ALW,        /*장기근속수당*/                                                   ');
               Sql.Add('            sum(tmo_OT_ALW_1   ) tmo_OT_ALW   ,        /*시간외수당*/                                                     ');
               Sql.Add('                        /*report 2번째줄 세로로*/                                                                         ');
               Sql.Add('            sum(tmo_HOLI_ALW_1   ) tmo_HOLI_ALW    ,    /*휴일근무수당+명절근무수당*/                                     ');
               Sql.Add('            sum(tmo_NGT_ALW_1    ) tmo_NGT_ALW     ,    /*야간근무*/                                                      ');
               Sql.Add('            sum(tmo_NNGT_ALW_1   ) tmo_NNGT_ALW    ,    /*통상야간*/                                                      ');
               Sql.Add('            sum(tmo_COO_TRT_ALW_1) tmo_COO_TRT_ALW ,    /*야간가산*/                                                      ');
               Sql.Add('            sum(tmo_DUTY_ALW_1   ) tmo_DUTY_AL ,       /*직책수당*/                                                       ');
               Sql.Add('                        /*report 3번째줄 세로로*/                                                                         ');
               Sql.Add('            sum(tmo_TECH_ALW_1  )   tmo_TECH_ALW   ,  /*기술수당(교수직연구비)+출납수당*/                                 ');
               Sql.Add('            sum(tmo_LVSPRT_ALW_1)   tmo_LVSPRT_ALW ,  /*가계보조수당*/                                                    ');
               Sql.Add('            sum(tmo_SPEC_ALW_1  )   tmo_SPEC_ALW   ,  /*비서수당+별정수당+별정전문직수당+대우수당*/                       ');
               Sql.Add('            sum(tmo_AUDT_ALW_1  )   tmo_AUDT_ALW   ,  /*감사수당*/                                                        ');
               Sql.Add('            sum(tmo_OTH2_ALW_1  )   tmo_OTH2_ALW   ,  /*보건수당*/                                                        ');
               Sql.Add('                         /*report 4번째줄 세로로*/                                                                        ');
               Sql.Add('            sum(tmo_OTH_D_MN1_1  ) tmo_OTH_D_MN2  ,       /*생휴*/                                                        ');
               Sql.Add('            sum(tmo_MEAL_SPRT_M_1) tmo_MEAL_SPRT_M,       /*급식보조비*/                                                  ');
               Sql.Add('            sum(tmo_TRAF_SPRT_M_1) tmo_TRAF_SPRT_M,       /*교통보조비*/                                                  ');
               Sql.Add('            sum(tmo_PRTRT_ALW_1  ) tmo_PRTRT_ALW  ,       /*선택진료수당*/                                                ');
               Sql.Add('            sum(tmo_RSRCH_ALW_1  ) tmo_RSRCH_ALW  ,       /*연구보조비*/                                                  ');
               Sql.Add('                         /*report 5번째줄 세로로*/                                                                        ');
               Sql.Add('                                                            /*국고교원*/                                                  ');
               Sql.Add('             sum(tmo_NT_TEACH_S_1 )  tmo_NT_TEACH_S,        /*봉급조정*/                                                  ');
               Sql.Add('             sum(tmo_SP_P_ALW_1   )  tmo_SP_P_ALW  ,        /*업무연구수당*/                                              ');
               Sql.Add('             sum(tmo_UNFEE_MN_1   )  tmo_UNFEE_MN        /*토요진료수당*/                                                 ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('from                                                                                                                      ');
               Sql.Add('(                                                                                                                         ');
               Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                    ');
               Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                               ');
               Sql.Add('SELECT     ID, SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                                 ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
               Sql.Add('                          0            tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          0            tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          0            tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end
{//2011.03.18까지 사용본-start
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
//2011.03.18까지 사용본-end}
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)             tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                         /*비서수당+별정수당+별정전문직수당+대우수당*/                                                    ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                         0                          tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                            /*국고교원*/                                  ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBMOSALT                                                                                          ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
//               Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '                   ');
               SQL.Add( SQLString );
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('SELECT    ID,   SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                                ');
               Sql.Add('                          (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                               ');
               Sql.Add('                          (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                               ');
               Sql.Add('                         /*평균임금구하기*/                                                                               ');
               Sql.Add('                         /*report 1번째줄 세로로*/                                                                        ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                               ');
               Sql.Add('                                     (PTM_PTMPY + PTM_OTPY) ELSE                                                          ');
               Sql.Add('                                     PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                         ');
               Sql.Add('                          (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                                    ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                     0 ELSE                                                                               ');
               Sql.Add('                                     TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                                 ');
               Sql.Add('                          (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                                ');
               Sql.Add('                          0                         tmo_OT_ALW_1        , /*시간외수당*/                                  ');
               Sql.Add('                          /*report 2번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/                 ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
               Sql.Add('                          0             tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          0             tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          0             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end
{//2011.03.18까지 사용본-start
               Sql.Add('                          (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                                  ');
               Sql.Add('                          (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                                  ');
               Sql.Add('                          (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                                  ');
//2011.03.18까지 사용본-end}
               Sql.Add('                          (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                                  ');
               Sql.Add('                         /*report 3번째줄 세로로*/                                                                        ');
               Sql.Add('                          (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/           ');
               Sql.Add('                          IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                              ');
               Sql.Add('                          (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                              ');
               Sql.Add('                        /*비서수당+별정수당+별정전문직수당+대우수당*/                                                     ');
               Sql.Add('                          (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                                  ');
               Sql.Add('                          CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                                      ');
               Sql.Add('                              (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)         ');
               Sql.Add('                          ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                                  ');
               Sql.Add('                          /*report 4번째줄 세로로*/                                                                       ');
               Sql.Add('                          0                         tmo_OTH_D_MN1_1     ,   /*생휴*/                                      ');
               Sql.Add('                          (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                                ');
               Sql.Add('                          (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                                ');
               Sql.Add('                          (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                               ');
               Sql.Add('                                    0 ELSE                                                                                ');
               Sql.Add('                                     PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                              ');
               Sql.Add('                          (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                                ');
               Sql.Add('                          /*report 5번째줄 세로로*/                                                                       ');
               Sql.Add('                                                                               /*국고교원*/                               ');
               Sql.Add('                          (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                                  ');
               Sql.Add('                          (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                              ');
               Sql.Add('                          0                         tmo_UNFEE_MN_1          /*토요진료수당*/                              ');
               Sql.Add('                   FROM GBCAMOSALT                                                                                        ');
               Sql.Add('                   WHERE 1 = 1                                                                                            ');
//               Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '                   ');
               SQL.Add( SQLString );
               Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                      ');
               Sql.Add('                     AND PY_CD = ''1''                                                                                    ');
               Sql.Add('                                                                                                                          ');
               Sql.Add('                                                                                                                          ');
               Sql.Add(' union all                                                                                                                ');
               Sql.Add('SELECT     ID, SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                                 ');
               //Sql.Add('SELECT     ID,                                                                                                            ');
               //Sql.Add('        substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                         ');
               //Sql.Add('        +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,             ');
               //Sql.Add('                                  IN_HOSPI_DT IN_HOSPI_DT_1,                                                              ');
               Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
               Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
               Sql.Add('                                  /*평균임금구하기*/                                                                      ');
               Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
               Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
               Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
               Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
               Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
               Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
               Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
               Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
               Sql.Add('                                 (NGT_ALW)                            tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
               Sql.Add('                                 (NNGT_ALW)                           tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
               Sql.Add('                                 (COO_TRT_ALW)                        tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end
{//2011.03.18까지 사용본-start
               Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
               Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
               Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18까지 사용본-end}
               Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
               Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
               Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
               Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
               Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
               Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
               Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
               Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
               Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
               Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
               Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
               Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
               Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
               Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
               Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
               Sql.Add('                                                                                     /*국고교원*/                         ');
               Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
               Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
               Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
               Sql.Add('                            FROM GBMOSALT                                                                                 ');
               Sql.Add('                            WHERE 1 = 1                                                                                   ');
//               Sql.Add('                              AND PY_DT >=  ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + '    ');
               SQL.Add( SQLString );
               //SQL.Add( SQLString1 );

               Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
               Sql.Add('                              AND PY_CD = ''1''                                                                           ');
               Sql.Add('union all                                                                                                                 ');
               Sql.Add('     SELECT     ID,                                                                                                       ');
               Sql.Add('      substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)                           ');
               Sql.Add('                     +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,');
               Sql.Add('                                 IN_HOSPI_DT IN_HOSPI_DT_1,                                                               ');
               Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
               Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
               Sql.Add('                                  /*평균임금구하기*/                                                                      ');
               Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
               Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
               Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
               Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
               Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
               Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
               Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
               Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
               Sql.Add('                                 (NGT_ALW)                            tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
               Sql.Add('                                 (NNGT_ALW)                           tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
               Sql.Add('                                 (COO_TRT_ALW)                        tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end
{//2011.03.18까지 사용본-start
               Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
               Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
               Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18까지 사용본-end}
               Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
               Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
               Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
               Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
               Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
               Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
               Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
               Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
               Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
               Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
               Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
               Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
               Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
               Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
               Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
               Sql.Add('                                                                                     /*국고교원*/                         ');
               Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
               Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
               Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
               Sql.Add('                     FROM GBCAMOSALT                                                                                      ');
               Sql.Add('                            WHERE 1 = 1                                                                                   ');
               Sql.Add('                              AND PY_DT >=  ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + '    ');
               Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
               Sql.Add('                              AND PY_CD = ''1''                                                                           ');
               Sql.Add(') A   , GBSALBCT  B                                                                                                       ');
               Sql.Add('where   A.ID =B.ID                                                                                                        ');
               Sql.Add('group by  A.ID,B.RET_DT,SUBSTRING(PY_YM_1,1,6) ,IN_HOSPI_DT_1                                                             ');
   END;

            Sql.EndUpdate;
            Memo1.Text := Sql.Text;
            LogWrite(TraceValue, 'TGB0802JS', 'Select_DetailData_Pytsum' + CRLF + SQLDebug(CQuery));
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
                     Sql.Add(' INSERT INTO GBREMNDT_RES (ID,ADJMT_DT,PY_YM,                                                   ');
                     Sql.Add('                                BASIC_PY,   /*기본급(본봉) */                               ');
                     Sql.Add('                                DNGR_ALW,   /*위험수당*/                                    ');
                     Sql.Add('                                TRT_ALW,    /*진료수당*/                                    ');
                     Sql.Add('                                LTERM_ALW,   /*장기근속수당*/                               ');
                     Sql.Add('                                OT_ALW,      /*시간외수당*/                                 ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                                HOLI_ALW,    /*휴일근무수당+명절근무수당*/                  ');
                     Sql.Add('                                NGT_ALW,     /*야간근무*/                                   ');
                     Sql.Add('                                NNGT_ALW,    /*통상야간*/                                   ');
                     Sql.Add('                                COO_TRT_ALW, /*야간가산*/                                   ');
                     Sql.Add('                                DUTY_ALW,    /*직책수당*/                                   ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                                TECH_ALW,     /*기술수당(교수직연구비)+출납수당*/           ');
                     Sql.Add('                                LVSPRT_ALW,   /*가계보조수당*/                              ');
                     Sql.Add('                                SPEC_ALW,     /*비서수당+별정수당+별정전문직수당+대우수당*/ ');
                     Sql.Add('                                AUDT_ALW,     /*감사수당*/                                  ');
                     Sql.Add('                                OTH2_ALW,     /*보건수당*/                                  ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                                OTH_D_MN2,    /*생휴*/                                      ');
                     Sql.Add('                                MEAL_SPRT_M,  /*급식보조비*/                                ');
                     Sql.Add('                                TRAF_SPRT_M,  /*교통보조비*/                                ');
                     Sql.Add('                                PRTRT_ALW,    /*선택진료수당*/                              ');
                     Sql.Add('                                RSRCH_ALW,    /*연구보조비*/                                ');
                     Sql.Add('                                              /*국고교원*/                                  ');
                     Sql.Add('                                NT_TEACH_S,   /*봉급조정*/                                  ');
                     Sql.Add('                                SP_P_ALW,     /*업무연구수당*/                              ');
                     Sql.Add('                                UNFEE_MN ,      /*토요진료수당*/                            ');
                     Sql.Add('                                EDIT_DT,                                                    ');
                     Sql.Add('                                EDIT_ID                                                     ');
                     Sql.Add('                                )                                                           ');
                     Sql.Add(' VALUES                   (:ID,:ADJMT_DT,:PY_YM,                                            ');
                     Sql.Add('                           :BASIC_PY,                                                       ');
                     Sql.Add('                           :DNGR_ALW,                                                       ');
                     Sql.Add('                           :TRT_ALW,                                                        ');
                     Sql.Add('                           :LTERM_ALW,                                                      ');
                     Sql.Add('                           :OT_ALW,                                                         ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                           :HOLI_ALW,                                                       ');
                     Sql.Add('                           :NGT_ALW,                                                        ');
                     Sql.Add('                           :NNGT_ALW,                                                       ');
                     Sql.Add('                           :COO_TRT_ALW,                                                    ');
                     Sql.Add('                           :DUTY_ALW,                                                       ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                           :TECH_ALW,                                                       ');
                     Sql.Add('                           :LVSPRT_ALW,                                                     ');
                     Sql.Add('                           :SPEC_ALW,                                                       ');
                     Sql.Add('                           :AUDT_ALW,                                                       ');
                     Sql.Add('                           :OTH2_ALW,                                                       ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                           :OTH_D_MN2,                                                      ');
                     Sql.Add('                           :MEAL_SPRT_M,                                                    ');
                     Sql.Add('                           :TRAF_SPRT_M,                                                    ');
                     Sql.Add('                           :PRTRT_ALW,                                                      ');
                     Sql.Add('                           :RSRCH_ALW,                                                      ');
                     Sql.Add('                                                                                            ');
                     Sql.Add('                           :NT_TEACH_S,                                                     ');
                     Sql.Add('                           :SP_P_ALW,                                                       ');
                     Sql.Add('                           :UNFEE_MN ,                                                      ');
                     Sql.Add('                           :EDIT_DT,                                                        ');
                     Sql.Add('                           :EDIT_ID )                                                       ');
                     Sql.EndUpdate;
                     Parameters.ParamByName('ID').Value := sid;
                     Parameters.ParamByName('ADJMT_DT').Value    := DateToStr2(dtp_Adj_Dt.Date);
                     Parameters.ParamByName('PY_YM').Value       := CQuery.FieldByName('PY_YM').Asstring;

                     Parameters.ParamByName('BASIC_PY').Value    := CQuery.FieldByName('tmo_PYMT_BON').AsInteger;
                     Parameters.ParamByName('DNGR_ALW').Value    := CQuery.FieldByName('tmo_DNGR_ALW').AsInteger;
                     Parameters.ParamByName('TRT_ALW').Value     := CQuery.FieldByName('tmo_TRT_ALW').AsInteger;
                     Parameters.ParamByName('LTERM_ALW').Value   := CQuery.FieldByName('tmo_LTERM_ALW').AsInteger;
                     Parameters.ParamByName('OT_ALW').Value      := CQuery.FieldByName('tmo_OT_ALW').AsInteger;

                     Parameters.ParamByName('HOLI_ALW').Value    := CQuery.FieldByName('tmo_HOLI_ALW').AsInteger;
                     Parameters.ParamByName('NGT_ALW').Value     := CQuery.FieldByName('tmo_NGT_ALW').AsInteger;
                     Parameters.ParamByName('NNGT_ALW').Value    := CQuery.FieldByName('tmo_NNGT_ALW').AsInteger;
                     Parameters.ParamByName('COO_TRT_ALW').Value := CQuery.FieldByName('tmo_COO_TRT_ALW').AsInteger;
                     Parameters.ParamByName('DUTY_ALW').Value    := CQuery.FieldByName('tmo_DUTY_AL').AsInteger;

                     Parameters.ParamByName('TECH_ALW').Value    :=CQuery.FieldByName('tmo_TECH_ALW').AsInteger;
                     Parameters.ParamByName('LVSPRT_ALW').Value  :=CQuery.FieldByName('tmo_LVSPRT_ALW').AsInteger;
                     Parameters.ParamByName('SPEC_ALW').Value    :=CQuery.FieldByName('tmo_SPEC_ALW').AsInteger;
                     Parameters.ParamByName('AUDT_ALW').Value    :=CQuery.FieldByName('tmo_AUDT_ALW').AsInteger;
                     Parameters.ParamByName('OTH2_ALW').Value    :=CQuery.FieldByName('tmo_OTH2_ALW').AsInteger;

                     Parameters.ParamByName('OTH_D_MN2').Value   :=CQuery.FieldByName('tmo_OTH_D_MN2').AsInteger;
                     Parameters.ParamByName('MEAL_SPRT_M').Value :=CQuery.FieldByName('tmo_MEAL_SPRT_M').AsInteger;
                     Parameters.ParamByName('TRAF_SPRT_M').Value :=CQuery.FieldByName('tmo_TRAF_SPRT_M').AsInteger;
                     Parameters.ParamByName('PRTRT_ALW').Value   :=CQuery.FieldByName('tmo_PRTRT_ALW').AsInteger;
                     Parameters.ParamByName('RSRCH_ALW').Value   :=CQuery.FieldByName('tmo_RSRCH_ALW').AsInteger;

                     Parameters.ParamByName('NT_TEACH_S').Value :=CQuery.FieldByName('tmo_NT_TEACH_S').AsInteger;
                     Parameters.ParamByName('SP_P_ALW').Value   :=CQuery.FieldByName('tmo_SP_P_ALW').AsInteger;
                     Parameters.ParamByName('UNFEE_MN').Value   :=CQuery.FieldByName('tmo_UNFEE_MN').AsInteger;
                     Parameters.ParamByName('EDIT_DT').Value    :=DateToStr2(NOW);
                     Parameters.ParamByName('EDIT_ID').Value    :=s_UserId;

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
//1.기본급여생성-end

function TGB0802JS.Average_Bnssum(sid, sYear: string): double;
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
         Sql.Add('  SELECT  SUM(BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + OTH1_ALW + IsNull(TVAC_BON, 0) + IsNull(STVAC_BON, 0))   tmo_BNS  FROM GBMOSALT  ');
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

function TGB0802JS.Average_Bnssum1(sid, adjmt_dt: string): double;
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
      Sql.Add('  SELECT  SUM(BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + OTH1_ALW + IsNull(TVAC_BON, 0) + IsNull(STVAC_BON, 0) + NOREST_ALW + NPEN_DCSN + SP_C_ALW)  / 12   tmo_BNS  FROM GBREMNDT  ');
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

function TGB0802JS.Average_Bnssum_Calc(sid, sjobtype, adjmt_dt: string): double;
var
   nTemp01, nTemp02: Double;
   iResult: Integer;
   sMaxpy_dt, sbf_pydt, sNextYear,cls,FDT,TDT,smid_pydt,sMaxpy_dt_yon,sbf_pydt_yon: string;
   sbf_dd, TDT_dd,FDT_dd : string;
   AQuery: TADOQuery;
begin
   iResult := 0;
   sbf_pydt := '';
   sMaxpy_dt := '';
   //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -start
    sMaxpy_dt := Max_Pydt_S(sid, adjmt_dt);
   //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -end


///연월차용 기간..기간이몇갠지 모르겠다..--;;-start
  //* 연월차를 급여기준으로 최종급여값인   Max_Pydt_S(sid, adjmt_dt) 이용하면
  //  퇴직한 해에 연월차가 발생했어도 잘못하면 그직전해의 연월차금액을 가져올수있다
  //-예를들어 D5009김은영 2010.03.05퇴직인데
  //  Max_Pydt_S에서 구하면 2009.09이 최종 급여일임으로 2009.01의 연월차금액인  2,565,200원을 갖고오나
  // 실제로  2010.01에 발생한  1,727,570원이 발생하여야 함으로   Max_Pydt함수이용함.


   sMaxpy_dt_yon := Max_Pydt(sid, adjmt_dt);
    if adjmt_dt > sMaxpy_dt_yon then
    sMaxpy_dt_yon :=sMaxpy_dt_yon
   else
    sMaxpy_dt_yon :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt_yon));

   if sMaxpy_dt_yon <> '' then
     sbf_pydt_yon := Copy(getBeForeMonth('-11', sMaxpy_dt_yon), 1, 6) + '01';

///연월차용 기간..기간이몇갠지 모르겠다..--;;-end




    //기본급+위험+장기근속+직책+기술+출납+가계보조+대우+별정+감사+보건수당+급식보조+교통보조  ==> 정산월 합계
   //(시간외+통상야근+휴일수당+야간가산금) => 직전 3개월치 / 3
  ///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -start
    with CQuery do
    begin
       Sql.Clear;
       Sql.Add(' /*산전휴가나 그밖의 휴직이 있는경우 산전휴가일자와 휴직시작일자를 비교하여 큰것의 값을 가져돈다*/          ');
       Sql.Add('select ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1                                                 ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_CLS                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_CLS                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1                                                                                ');
       Sql.Add('              else null  end ) cls,                                                                         ');
       Sql.Add('      ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and           ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_FDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_FDT                                                                            ');
       Sql.Add('             else null  end ) FDT,                                                                          ');
       Sql.Add('       ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_TDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_TDT                                                                            ');
       Sql.Add('             else null  end ) TDT                                                                           ');
       Sql.Add('from GBSALBCT                                                                                               ');
       Sql.Add('where 1=1                                                                                                   ');
       Sql.Add('and ID =' + QuotedStr(Trim(sid)) + '                                                                        ');
//2010.08.11 급여기본에 퇴직일자가 안들어간다.예상치니까..--;;)
//       Sql.Add('and   isnull(RET_DT,''99999999'') = ' + QuotedStr(adjmt_dt) + '                                             ');
     Open;
    cls := Fields[0].AsString;
    FDT := Fields[1].AsString;
    TDT := Fields[2].AsString;
   end;
///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -end


    //퇴직일자보다 마지막 급여일이 작으면 그냥두고
    //퇴직일자보다 마지막 급여일이 크면 산출된 급여일에서 한달을 뺴준다.
    // 2010.02.28이면 마지막 급여일이 2010.02.17이니까 그냥 두고
    // 2010.03.12이면 마지막 급여일이 2010.03.17이 되니까 2010.02.17을 구해준다.
 if adjmt_dt > sMaxpy_dt then
    sMaxpy_dt :=sMaxpy_dt
 else
    sMaxpy_dt :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt));
 //상여만..연월차빼고..휴직이 있으면 휴직시작전 급여일을 기준으로 산정
   if (copy(TDT,1,6) =  copy(sMaxpy_dt,1,6)) and (cls <> '0214')  then
       sMaxpy_dt:=Max_Pydt(sid, getBeForeMonth('-1', FDT))
   else
       sMaxpy_dt :=sMaxpy_dt ;

   //2010.03.11  2.상여의 경우 시작일을 마지막 급여일포함 12개월전  포함이기때문에 11을빼야함
   if sMaxpy_dt <> '' then
     sbf_pydt := Copy(getBeForeMonth('-11', sMaxpy_dt), 1, 6) + '01';

   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GBDMS.ADOConnection1;

    sbf_dd := Copy(sbf_pydt, 1, 6)  ;
    TDT_dd := Copy(TDT, 1, 6)  ;
    FDT_dd := Copy(FDT, 1, 6)  ;
  //2010.08.09  -start
  //1.1년미만자 처리를 위해 구분한다...
  //2.기본금: 가장 최근달(급여에 손해를 보지않는범위)의 급여를 기준으로 곱하기 * 3 함
  //(기본급여,위험수당,진료수당,장기근속,직책수당,기술+출납,가계보조,대우+별정,감사수당,보건수당,
  // 급식보조,교통보조,선택진료,업무연구 수당만 더한다)
  //3.상여금: 정률곱하기(연월차수당,연월차보전은 잡지않기로 결정 -2010-08-06 14:00확인)
  // 일반상여,가계지원비,특별상여,정근수당 더함 ( 일반상여 :(기본급+직책수당) *2.5 ,가계지원비 : 기본급 * 2.5 ,특별상여   : 기본급 )

   with AQuery do
      begin
        Sql.Clear;

   IF  nSWork_Year = -1 THEN
     BEGIN
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-start
        Sql.Add('SELECT    sum(tmo_PYTSUM),max(PY_YM_1)                                                                                                                                           ');
        Sql.Add('from  (                                                                                                                                             ');
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-end
        Sql.Add('SELECT                                                                                                                                               ');
        Sql.Add('             /*상여관련 정리-start*/                                                                                                                 ');
        Sql.Add('             /*report 6 번째줄 세로로*/                                                                                                              ');
        Sql.Add('             /*레지던트 및,인턴및 전임의의 경우 본봉의 합을 구해서 12개월로 나누고 2.5 곱한다 group by 가 안먹어서 --;;*/                            ');
        Sql.Add('     CONVERT(NUMERIC,ROUND(((max(tmo_PYMT_BON_1) * 2.5)/*일반상여*/                                                                                                             ');
        Sql.Add('                     +    max(tmo_PYMT_BON_1)     /*특별상여금*/                                                                                                        ');
        Sql.Add('        +     sum(tmo_ATT_ALW_1    )             /*정근수당*/                                                                                        ');
//        Sql.Add('        +     sum(tmo_NPEN_DCSN_1  )             /*연월차수당*/                                                                                      ');
//        Sql.Add('        +     sum(tmo_NOREST_ALW_1 )             /* 보전수당*/                                                                                       ');
        Sql.Add('         +    (max(tmo_PYMT_BON_1) * 2.5)           /*가계지원비*/                                                                                           ');
{        Sql.Add('        +     sum(tmo_TVAC_BON_1  )              /*명절휴가비,효도 휴가비*/                                                                          ');
        Sql.Add('        +     sum(tmoOTH1_ALW     )              /*대민지원비*/                                                                                      ');
        Sql.Add('        +     sum(tmoSP_C_ALW     )              /*업무지원비(휴가비)*/                                                                              ');
        Sql.Add('             /*report 8 번째줄 세로로*/                                                                                                              ');
        Sql.Add('        +     sum(tmo_FXMN_ALW_1   )             /*정액수당(교수직치과성과급)*/                                                                      ');
        Sql.Add('        +     sum(tmo_JOB_ALW_1    )             /*직무수당*/                                                                                        ');
        Sql.Add('                                                 /*교재연구비*/                                                                                      ');
        Sql.Add('        +     sum(tmo_FX_EDU_S_1   )                                                                                                                 ');
}        Sql.Add('                                   ), 0),0)  tmo_PYTSUM     /*상여관련 정리-end*/                                                                    ');
        Sql.Add('       ,SUBSTRING(max(PY_YM_1),1,6) PY_YM_1 , IN_HOSPI_DT_1                                                                                          ');
        Sql.Add('from                                                                                                                                                 ');
        Sql.Add('(                                                                                                                                                    ');
        Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                                               ');
        Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                                                          ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         (TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT  = ' + QuotedStr(sMaxpy_dt) + '                                                                                   ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT  = ' + QuotedStr(sMaxpy_dt) + '                                                                                   ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         (TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT  = ' + QuotedStr(sMaxpy_dt_yon) + '                                                                                   ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                   ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT  = ' + QuotedStr(sMaxpy_dt) + '                                                                                   ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add(') A                                                                                                                                                  ');
        Sql.Add('group by   IN_HOSPI_DT_1                                                                                                                             ');
        Sql.Add(') X                                                                                                                                                  ');
  END
 ELSE
  BEGIN
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-start
        Sql.Add('SELECT    sum(tmo_PYTSUM),max(PY_YM_1)                                                                                                                                           ');
        Sql.Add('from  (                                                                                                                                             ');
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-end
        Sql.Add('SELECT                                                                                                                                               ');
        Sql.Add('             /*상여관련 정리-start*/                                                                                                                 ');
        Sql.Add('             /*report 6 번째줄 세로로*/                                                                                                              ');
        Sql.Add('             /*레지던트 및,인턴및 전임의의 경우 본봉의 합을 구해서 12개월로 나누고 2.5 곱한다 group by 가 안먹어서 --;;*/                            ');
        Sql.Add('     CONVERT(NUMERIC,ROUND((                                                                                                                         ');
{//2010.06.16까지 사용본-start
        Sql.Add('           case  when ((POSRK_CD >= ''22'') and  (POSRK_CD <= ''29'')) or ( POSRK_CD in (''15'',''151'',''152'',''153''))                           ');
        Sql.Add('           then (sum(tmo_PYMT_BON_1)/12 * 2.5)                                                                                                       ');
        Sql.Add('                   else  sum(tmo_BNS_1) end     /*일반상여금*/                                                                                       ');
//2010.06.16까지 사용본-end}
        Sql.Add('           case  when ((max(POSRK_CD) >= ''22'') and  (max(POSRK_CD) <= ''29'')) or ( max(POSRK_CD) in (''15'',''151'',''152'',''153''))                            ');
        Sql.Add('                 then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(TDT_dd) + '                                                                           ');
        Sql.Add('                 then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(FDT_dd) + '                                                                           ');
        Sql.Add('                 then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 else  sum(tmo_BNS_1) end     /*일반상여금*/                                                                                         ');
{//2010.06.16까지 사용본-start
        Sql.Add('        +     sum(tmo_SPC_BNS_1    )             /*특별상여금*/                                                                                      ');
//2010.06.16까지 사용본-end}
        Sql.Add('       + case   when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(TDT_dd) + '                                                                           ');
        Sql.Add('                then    max(tmo_PYMT_BON_1)                                                                                                         ');
        Sql.Add('                when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(FDT_dd) + '                                                                           ');
        Sql.Add('                then    max(tmo_PYMT_BON_1)                                                                                                         ');
        Sql.Add('                 else  sum(tmo_SPC_BNS_1) end     /*특별상여금*/                                                                                    ');
        Sql.Add('        +     sum(tmo_ATT_ALW_1    )             /*정근수당*/                                                                                        ');
        Sql.Add('        +     sum(tmo_NPEN_DCSN_1  )             /*연월차수당*/                                                                                      ');
        Sql.Add('        +     sum(tmo_NOREST_ALW_1 )             /* 보전수당*/                                                                                       ');
        Sql.Add('            /*report 7 번째줄 세로로*/                                                                                                               ');
{//2010.06.16까지 사용본-start
        Sql.Add('        +     sum(tmo_PTRAIN_MN_1 )              /*가계지원비*/                                                                                      ');
//2010.06.16까지 사용본-end}
        Sql.Add('       + case   when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(TDT_dd) + '                                                                           ');
        Sql.Add('                then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(FDT_dd) + '                                                                           ');
        Sql.Add('                then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 else  sum(tmo_PTRAIN_MN_1) end      /*가계지원비*/                                                                                  ');

        Sql.Add('        +     sum(tmo_TVAC_BON_1  )              /*명절휴가비,효도 휴가비*/                                                                          ');
        Sql.Add('        +     sum(tmoOTH1_ALW     )              /*대민지원비*/                                                                                      ');
        Sql.Add('        +     sum(tmoSP_C_ALW     )              /*업무지원비(휴가비)*/                                                                              ');
        Sql.Add('             /*report 8 번째줄 세로로*/                                                                                                              ');
        Sql.Add('        +     sum(tmo_FXMN_ALW_1   )             /*정액수당(교수직치과성과급)*/                                                                      ');
        Sql.Add('        +     sum(tmo_JOB_ALW_1    )             /*직무수당*/                                                                                        ');
        Sql.Add('                                                 /*교재연구비*/                                                                                      ');
        Sql.Add('        +     sum(tmo_FX_EDU_S_1   )                                                                                                                 ');
        Sql.Add('                                   ), 0),0)  tmo_PYTSUM     /*상여관련 정리-end*/                                                                    ');
        Sql.Add('       ,SUBSTRING(max(PY_YM_1),1,6) PY_YM_1 , IN_HOSPI_DT_1                                                                                          ');
        Sql.Add('from                                                                                                                                                 ');
        Sql.Add('(                                                                                                                                                    ');
        Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                                               ');
        Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                                                          ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         (TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '                                              ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt_yon) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt_yon) + '                                      ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         (TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '                                              ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt_yon) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt_yon) + '                                      ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add(') A                                                                                                                                                  ');
        Sql.Add('group by   IN_HOSPI_DT_1                                                                                                                   ');
        Sql.Add(') X                                                                                                                                                  ');
  END;

//         Memo1.Text := Sql.Text;
         Open;
         if RecordCount > 0 then
         begin
            nTemp01 := Fields[0].AsFloat;
            iResult := Trunc(nTemp01);
         end;
      end;
       Result := iResult;

   AQuery.Destroy;

end;

function TGB0802JS.Average_pytsum(sid, adjmt_dt: string): double;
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

function TGB0802JS.Average_pytsum1(sid, sjobtype, adjmt_dt: string): double;
var
   iResult, nTemp01, nTemp02: Double;
   sMaxpy_dt, sbf_pydt, sNextYear, ws_jobtype: string;
   sbf_pydt_ts,sbf_pydt_te ,sbf_pydt_me ,cls,FDT,TDT,smid_pydt,SQLString : string;
   SQLString1 :String ;
begin
   iResult := 0;
   sbf_pydt := '';
   sbf_pydt := '';
   sMaxpy_dt := '';
  //시간외성 수당을 구하기 위해..-start
   sbf_pydt_ts  :='';
   sbf_pydt_te  :='';
   //시간외성 수당을 구하기 위해..-end
   SQLString :='';
   SQLString1 :='';

   ws_jobtype := sjobtype;
   if ws_jobtype = '0' then
      ws_jobtype := '';

   //기본급+위험+장기근속+직책+기술+출납+가계보조+대우+별정+감사+보건수당+급식보조+교통보조  ==> 정산월 합계
   //(시간외+통상야근+휴일수당+야간가산금) => 직전 3개월치 / 3
  ///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -start
    with AQuery do
    begin
       Sql.Clear;
       Sql.Add(' /*산전휴가나 그밖의 휴직이 있는경우 산전휴가일자와 휴직시작일자를 비교하여 큰것의 값을 가져온다*/          ');
       Sql.Add('select ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1                                                 ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_CLS                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_CLS                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1                                                                                ');
       Sql.Add('              else null  end ) cls,                                                                         ');
       Sql.Add('      ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and           ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_FDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_FDT                                                                            ');
       Sql.Add('             else null  end ) FDT,                                                                          ');
       Sql.Add('       ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_TDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_TDT                                                                            ');
       Sql.Add('             else null  end ) TDT                                                                           ');
//       Sql.Add(',ID,NM,SSN,JOBTYPE1_CD,JOBTYPE_CD,POSRK_CD,COST_UNT_CD,NEW_PYSTEP,IN_HOSPI_DT,RET_DT,RET_M_NY,RET_M_NY2,ADDR ');
       Sql.Add('from GBSALBCT                                                                                               ');
       Sql.Add('where 1=1                                                                                                   ');
       Sql.Add('and ID =' + QuotedStr(Trim(sid)) + '                                                                        ');
//2010.08.11 급여기본에 퇴직일자가 안들어간다.예상치니까..--;;)
//       Sql.Add('and   isnull(RET_DT,''99999999'') = ' + QuotedStr(adjmt_dt) + '                                             ');
     Open;
    cls := Fields[0].AsString;
    FDT := Fields[1].AsString;
    TDT := Fields[2].AsString;
   end;
///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -end

    //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -start
    sMaxpy_dt := Max_Pydt_S(sid, adjmt_dt);
    //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -end


    //퇴직일자보다 마지막 급여일이 작으면 그냥두고
    //퇴직일자보다 마지막 급여일이 크면 산출된 급여일에서 한달을 뺴준다.
    // 2010.02.28이면 마지막 급여일이 2010.02.17이니까 그냥 두고
    // 2010.03.12이면 마지막 급여일이 2010.03.17이 되니까 2010.02.17을 구해준다.
    if   adjmt_dt > sMaxpy_dt then
       sMaxpy_dt :=sMaxpy_dt
    else
       sMaxpy_dt :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt));

    if sMaxpy_dt <> '' then
      begin
         sbf_pydt := Copy(getBeForeMonth('-2', sMaxpy_dt), 1, 6) + '01';

         ///2010.03.22 2.휴직자들 휴직일자 산출을 위해서 -start
        //휴직종료일이 퇴직전3개월시작일보다 크거나 같고 산전휴직이면
        //60일을 기준으로 금액을 산출..60일이전달까지 정상급여 발생 신정선쌤확인 60일되는일자보다 작은급여일 중에 제일큰값

        //ex )2009.09.21~2009.12.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.10, 2010.01, 2010.02
        if (copy(TDT,1,6) =  copy(sbf_pydt,1,6)) and (cls = '0214')  then
           begin
           sbf_pydt := Copy(getBeForeMonth('1', sbf_pydt), 1, 6) + '01';  //2010.01
           sMaxpy_dt:= sMaxpy_dt;                                         //2010.02
           smid_pydt:=get_NextDay(FDT, '59'); //중간일자를 구한다
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));      //2009.10
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))    ';

          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
          SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sbf_pydt_me) + ' ))   ';
           end
         //ex )2009.10.21~2010.01.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.10, 2009.11, 2010.02
         else if (copy(TDT,1,6) >  copy(sbf_pydt,1,6)) and (cls = '0214') and (copy(TDT,1,6) <  copy(sMaxpy_dt,1,6)) then
           begin
           sMaxpy_dt:= sMaxpy_dt;                                          //2010.02
           smid_pydt:=get_NextDay(FDT, '59'); //중간일자를 구한다
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));      //2009.11
           sbf_pydt := Copy(getBeForeMonth('-1', smid_pydt), 1, 6) + '01'; //2009.10
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(smid_pydt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sMaxpy_dt) + ' ))    ';

          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_me) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sbf_pydt_te) + ' ))   ';
           end
         //ex )2009.11.21~2010.02.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.08, 2009.09, 2009.10
         else if (copy(TDT,1,6) =  copy(sMaxpy_dt,1,6)) and (cls = '0214')  then
           begin
           smid_pydt:=get_NextDay(FDT, '59'); //중간일자를 구한다
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));
           sbf_pydt := Copy(getBeForeMonth('-2', smid_pydt), 1, 6) + '01';
           sMaxpy_dt:= smid_pydt;
           SQLString :='AND (PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(smid_pydt) + ')    ';
           //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND (PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_me) + ')    ';
           end

         ///2010.03.22 2.휴직자들 휴직일자 산출을 위해서 -start
        //휴직종료일이 퇴직전3개월시작일보다 크거나 같고 산전휴직아니면

         //ex )2009.09.21~2009.12.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
        //구해와야하는 월..2009.8, 2010.01, 2010.02
         else if (copy(TDT,1,6) =  copy(sbf_pydt,1,6)) and (cls <> '0214')  then
           begin
           sbf_pydt := Copy(getBeForeMonth('1', sbf_pydt), 1, 6) + '01';   //2010.01
           sMaxpy_dt:= sMaxpy_dt;                                          //2010.02
           smid_pydt:= Copy(getBeForeMonth('-1', FDT), 1, 6) + '01';
           smid_pydt:=Max_Pydt(sid, getBeForeMonth('-1', smid_pydt));     //2009.8
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))    ';

          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
          SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    '+
                       'or (PY_DT = ' + QuotedStr(sbf_pydt_me) + ' ))   ';

           end
         //ex )2009.10.21~2010.01.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
         //구해와야하는 월..2009.08, 2009.09, 2010.02
         else if (copy(TDT,1,6) >  copy(sbf_pydt,1,6)) and (cls <> '0214') and (copy(TDT,1,6) <  copy(sMaxpy_dt,1,6)) then
           begin
           smid_pydt := sMaxpy_dt;//Copy(getBeForeMonth('2', sbf_pydt), 1, 6) + '01';  //2010.02
           sbf_pydt := Max_Pydt(sid, FDT);                                             //2009.08
           sMaxpy_dt:= Copy(getBeForeMonth('2', FDT), 1, 6) + '01';                    //2009.09
           sMaxpy_dt:=Max_Pydt(sid, sMaxpy_dt);
           SQLString :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))    ';
          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND ((PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    '+
                       'or (PY_DT = ' + QuotedStr(smid_pydt) + ' ))   ';
           end
         //ex )2009.11.21~2010.02.21  퇴직이  2010.02.28   (2009.12.01~2010.02.28)
         else if (copy(TDT,1,6) =  copy(sMaxpy_dt,1,6)) and (cls <> '0214')  then
           begin
           sbf_pydt := Copy(getBeForeMonth('-3', FDT), 1, 6) + '01';
           sMaxpy_dt:=Max_Pydt(sid, getBeForeMonth('-1', FDT));

           SQLString :='AND (PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    ';
          //시간외성 수당을 구하기 위해..-start
          sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('1', sbf_pydt));
          sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
          sbf_pydt_me  :=Max_Pydt(sid, getBeForeMonth('1', smid_pydt));
         //시간외성 수당을 구하기 위해..-end
           SQLString1 :='AND (PY_DT >= ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ')    ';
           end
         else
            begin
             sbf_pydt :=sbf_pydt;
             sMaxpy_dt :=sMaxpy_dt;
             SQLString :='AND (PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + ')    ';
//2011.03.18 D7064 한수연 수당성을 구해오는데 max값을 구하니 2011.01.25갖고 와서  17일에 발생한 수당이 누락되어
//시작하는 날(sbf_pydt_ts )은 년월을 갖고와서 일에 '01'을 붙이고
//끝난는 날(sbf_pydt_te)은 년월을 갖고와서 일에 마지막 날을 붙이도록 수정
           //시간외성 수당을 구하기 위해..-start
           sbf_pydt_ts  := copy(Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt)),1,6) +'01' ;
           //변수 두번쓰기 귀찮아서 그냥 일단 끝나는날에 값을 갖구온다.kcMonthDays에 넣어주기위해
           sbf_pydt_te  :=   Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt)) ;
           IF   sbf_pydt_te <> ''    then
           begin
           sbf_pydt_te :=  copy(sbf_pydt_te,1,6)+
                         IntToStr(kcMonthDays(StrToInt(Copy(sbf_pydt_te, 5,2 )),StrToInt(Copy(sbf_pydt_te, 1, 4)))) ;
           end;
//2011.03.18 D7064 한수연 수당성을 구해오는데 max값을 구하니 2011.01.25갖고 와서  17일에 발생한 수당이 누락되어
//시작하는 날(sbf_pydt_ts )은 년월을 갖고와서 일에 '01'을 붙이고
//끝난는 날(sbf_pydt_te)은 년월을 갖고와서 일에 마지막 날을 붙이도록 수정
//시간외성 수당을 구하기 위해..-end

{//2011.03.18 까지 사용본 -start
           //시간외성 수당을 구하기 위해..-start
            sbf_pydt_ts  :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt));
            sbf_pydt_te  :=Max_Pydt(sid, getBeForeMonth('1', sMaxpy_dt));
//2011.03.18 까지 사용본 -end}

           //시간외성 수당을 구하기 위해..-end   26인이유..마지막월을 구하기 귀찮아서..2월일경우대비 급여일보다 크기만하면됨
            //2010.01.04 다음달 급여내역이 없는경우 퇴직인경우
            //             2010.12.31 퇴직이면 담달 급여 2011.01은 급여내역이 없으므로 그것을 감안하도록  추가 -start
            IF   sbf_pydt_te = ''    then
              sbf_pydt_te :=  sMaxpy_dt
            ELSE
              sbf_pydt_te :=sbf_pydt_te;
            //             2010.12.31 퇴직이면 담달 급여 2011.01은 급여내역이 없으므로 그것을 감안하도록  추가 -end

            SQLString1 := 'AND PY_DT >=  ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + ' ';
            end;

  //2010.08.09  -start
  //1.1년미만자 처리를 위해 구분한다...
  //2.기본금: 가장 최근달(급여에 손해를 보지않는범위)의 급여를 기준으로 곱하기 * 3 함
  //(기본급여,위험수당,진료수당,장기근속,직책수당,기술+출납,가계보조,대우+별정,감사수당,보건수당,
  // 급식보조,교통보조,선택진료,업무연구 수당만 더한다)
  //3.상여금: 정률곱하기(연월차수당,연월차보전은 잡지않기로 결정 -2010-08-06 14:00확인)
  // 일반상여,가계지원비,특별상여,정근수당 더함 ( 일반상여 :(기본급+직책수당) *2.5 ,가계지원비 : 기본급 * 2.5 ,특별상여   : 기본급 )
  with CQuery do
   begin
   Sql.BeginUpdate;
   Sql.Clear;


  IF   nSWork_Year = -1 THEN
   BEGIN
         Sql.Add('SELECT       CONVERT(NUMERIC,ROUND((                                                                                     ');
         Sql.Add('                      /*평균임금구하기*/                                                                                 ');
         Sql.Add('                         /*report 1번째줄 세로로*/                                                                       ');
         Sql.Add('     +       sum(tmo_PYMT_BON_1 )*3       /*기본급(본봉)     2 */                                                        ');
         Sql.Add('     +       sum(tmo_DNGR_ALW_1 )*3       /*위험수당*/                                                                   ');
         Sql.Add('     +       sum(tmo_TRT_ALW_1  )*3       /*진료수당*/                                                                   ');
         Sql.Add('     +       sum(tmo_LTERM_ALW_1)*3       /*장기근속수당*/                                                               ');
{
         Sql.Add('     +       sum(tmo_OT_ALW_1   )*3       /*시간외수당*/                                                                 ');
         Sql.Add('                         /*report 2번째줄 세로로*/                                                                       ');
         Sql.Add('     +       sum(tmo_HOLI_ALW_1   )*3       /*휴일근무수당+명절근무수당*/                                                ');
         Sql.Add('     +       sum(tmo_NGT_ALW_1    )*3       /*야간근무*/                                                                 ');
         Sql.Add('     +       sum(tmo_NNGT_ALW_1   )*3       /*통상야간*/                                                                 ');
         Sql.Add('     +       sum(tmo_COO_TRT_ALW_1)*3       /*야간가산*/                                                                 ');
}
         Sql.Add('     +       sum(tmo_DUTY_ALW_1   )*3       /*직책수당*/                                                                 ');
         Sql.Add('                         /*report 3번째줄 세로로*/                                                                       ');
         Sql.Add('     +       sum(tmo_TECH_ALW_1  )*3        /*기술수당(교수직연구비)+출납수당*/                                          ');
         Sql.Add('     +       sum(tmo_LVSPRT_ALW_1)*3        /*가계보조수당*/                                                             ');
         Sql.Add('     +       sum(tmo_SPEC_ALW_1  )*3        /*비서수당+별정수당+별정전문직수당+대우수당*/                                ');
         Sql.Add('     +       sum(tmo_AUDT_ALW_1  )*3        /*감사수당*/                                                                 ');
         Sql.Add('     +       sum(tmo_OTH2_ALW_1  )*3        /*보건수당*/                                                                 ');
         Sql.Add('                          /*report 4번째줄 세로로*/                                                                      ');
//         Sql.Add('     -       sum(tmo_OTH_D_MN1_1  )*3        /*생휴*/                                                                    ');
         Sql.Add('     +       sum(tmo_MEAL_SPRT_M_1)*3        /*급식보조비*/                                                              ');
         Sql.Add('     +       sum(tmo_TRAF_SPRT_M_1)*3        /*교통보조비*/                                                              ');
         Sql.Add('     +       sum(tmo_PRTRT_ALW_1  )*3        /*선택진료수당*/                                                            ');
//         Sql.Add('     +       sum(tmo_RSRCH_ALW_1  )*3        /*연구보조비*/                                                              ');
         Sql.Add('                          /*report 5번째줄 세로로*/                                                                      ');
         Sql.Add('                                                                               /*국고교원*/                              ');
//         Sql.Add('     +        sum(tmo_NT_TEACH_S_1 )*3         /*봉급조정*/                                                              ');
         Sql.Add('     +        sum(tmo_SP_P_ALW_1   )*3         /*업무연구수당*/                                                          ');
//         Sql.Add('     +        sum(tmo_UNFEE_MN_1   )*3          /*토요진료수당*/                                                         ');
         Sql.Add('                                                        ), 0),0)  tmo_PYTSUM                                             ');
         Sql.Add('from                                                                                                                     ');
         Sql.Add('(                                                                                                                        ');
         Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                   ');
         Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                              ');
         Sql.Add('         SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                          ');
         Sql.Add('                                   (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                     ');
         Sql.Add('                                   (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                     ');
         Sql.Add('                                  /*평균임금구하기*/                                                                     ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                              ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                     ');
         Sql.Add('                                              (PTM_PTMPY + PTM_OTPY) ELSE                                                ');
         Sql.Add('                                              PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */               ');
         Sql.Add('                                   (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                          ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                              0 ELSE                                                                     ');
         Sql.Add('                                              TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                       ');
         Sql.Add('                                   (LTERM_ALW)                 tmo_LTERM_ALW_1     , /*장기근속수당*/                    ');
         Sql.Add('                                   0                          tmo_OT_ALW_1        , /*시간외수당*/                       ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/       ');
         Sql.Add('                                   (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                        ');
         Sql.Add('                                   (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                        ');
         Sql.Add('                                   (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                        ');
         Sql.Add('                                   (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                        ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                              ');
         Sql.Add('                                   (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/ ');
         Sql.Add('                                   IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                    ');
         Sql.Add('                                   (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                    ');
         Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                          ');
         Sql.Add('                                   (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                        ');
         Sql.Add('                                   CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                            ');
         Sql.Add('                                     (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END) ');
         Sql.Add('                                   ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                        ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                         tmo_OTH_D_MN1_1     ,   /*생휴*/                            ');
         Sql.Add('                                   (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                      ');
         Sql.Add('                                   (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                      ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                             0 ELSE                                                                      ');
         Sql.Add('                                              PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                    ');
         Sql.Add('                                   (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                      ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                             ');
         Sql.Add('                                                                                     /*국고교원*/                        ');
         Sql.Add('                                   (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                        ');
         Sql.Add('                                   (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                    ');
         Sql.Add('                                  0                          tmo_UNFEE_MN_1          /*토요진료수당*/                    ');
         Sql.Add('                            FROM GBMOSALT                                                                                ');
         Sql.Add('                            WHERE 1 = 1                                                                                  ');
         Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                            ');
         Sql.Add('                              AND PY_CD = ''1''                                                                          ');
         Sql.Add('                                                                                                                         ');
         Sql.Add('         union all                                                                                                       ');
         Sql.Add('         SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                          ');
         Sql.Add('                                   (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                     ');
         Sql.Add('                                   (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                     ');
         Sql.Add('                                  /*평균임금구하기*/                                                                     ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                              ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                     ');
         Sql.Add('                                              (PTM_PTMPY + PTM_OTPY) ELSE                                                ');
         Sql.Add('                                              PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */               ');
         Sql.Add('                                   (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                          ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                              0 ELSE                                                                     ');
         Sql.Add('                                              TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                       ');
         Sql.Add('                                   (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                      ');
         Sql.Add('                                   0                         tmo_OT_ALW_1        , /*시간외수당*/                        ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/       ');
         Sql.Add('                                   (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                        ');
         Sql.Add('                                   (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                        ');
         Sql.Add('                                   (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                        ');
         Sql.Add('                                   (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                        ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                              ');
         Sql.Add('                                   (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/ ');
         Sql.Add('                                   IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                    ');
         Sql.Add('                                   (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                    ');
         Sql.Add('                                 /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
         Sql.Add('                                   (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                        ');
         Sql.Add('                                   CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                            ');
         Sql.Add('                                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)     ');
         Sql.Add('                                   ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                        ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                              tmo_OTH_D_MN1_1     ,   /*생휴*/                       ');
         Sql.Add('                                   (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                      ');
         Sql.Add('                                   (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                      ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                             0 ELSE                                                                      ');
         Sql.Add('                                              PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                    ');
         Sql.Add('                                   (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                      ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                             ');
         Sql.Add('                                                                                        /*국고교원*/                     ');
         Sql.Add('                                   (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                        ');
         Sql.Add('                                   (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                    ');
         Sql.Add('                                    0                        tmo_UNFEE_MN_1          /*토요진료수당*/                    ');
         Sql.Add('                            FROM GBCAMOSALT                                                                              ');
         Sql.Add('                            WHERE 1 = 1                                                                                  ');
         Sql.Add('                              AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                  ');
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                            ');
         Sql.Add('                              AND PY_CD = ''1''                                                                          ');
         Sql.Add('         union all                                                                                                       ');
         Sql.Add('      /*수당성 금액은 익월에 지급됨으로 익월값을 구해서 해당월에 밀어넣어준다.*/                                                                                                    ');
         Sql.Add('                SELECT   substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)       ');
         Sql.Add('                    +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 , ');
         Sql.Add('                                  IN_HOSPI_DT IN_HOSPI_DT_1,                                                              ');
         Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
         Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
         Sql.Add('                                  /*평균임금구하기*/                                                                      ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
         Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
         Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
         Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
         Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
         Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
         Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
         Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
         Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
         Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
         Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
         Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
         Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
         Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
         Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
         Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
         Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
         Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
         Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
         Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
         Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
         Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
         Sql.Add('                                                                                     /*국고교원*/                         ');
         Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
         Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
         Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
         Sql.Add('                            FROM GBMOSALT                                                                                 ');
         Sql.Add('                            WHERE 1 = 1                                                                                   ');
         Sql.Add('                              AND PY_DT = ' + QuotedStr(sbf_pydt_te) + '                                                  ');
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
         Sql.Add('                              AND PY_CD = ''1''                                                                           ');
         Sql.Add('         union all                                                                                                        ');
         Sql.Add('                SELECT substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)          ');
         Sql.Add('                     +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,');
         Sql.Add('                                 IN_HOSPI_DT IN_HOSPI_DT_1,                                                               ');
         Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
         Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
         Sql.Add('                                  /*평균임금구하기*/                                                                      ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
         Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
         Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
         Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
         Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
         Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
         Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
         Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
         Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
         Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
         Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
         Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
         Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
         Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
         Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
         Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
         Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
         Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
         Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
         Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
         Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
         Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
         Sql.Add('                                                                                     /*국고교원*/                         ');
         Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
         Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
         Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
         Sql.Add('                     FROM GBCAMOSALT                                                                                      ');
         Sql.Add('                            WHERE 1 = 1                                                                                   ');
         Sql.Add('                              AND PY_DT = ' + QuotedStr(sbf_pydt_te) + '                                                  ');
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
         Sql.Add('                              AND PY_CD = ''1''                                                                           ');
         Sql.Add('          ) A                                                                                                             ');
         Sql.Add('          group by  IN_HOSPI_DT_1                                                                                         ');
   END
  ELSE
   BEGIN
  /////2010.03.11  1.기본급의 경우 퇴직월 포함 3개월의 급여를 산출한다. -start
         Sql.Add('SELECT       CONVERT(NUMERIC,ROUND((                                                                                     ');
         Sql.Add('                      /*평균임금구하기*/                                                                                 ');
         Sql.Add('                         /*report 1번째줄 세로로*/                                                                       ');
         Sql.Add('     +       sum(tmo_PYMT_BON_1 )       /*기본급(본봉)     2 */                                                          ');
         Sql.Add('     +       sum(tmo_DNGR_ALW_1 )       /*위험수당*/                                                                     ');
         Sql.Add('     +       sum(tmo_TRT_ALW_1  )       /*진료수당*/                                                                     ');
         Sql.Add('     +       sum(tmo_LTERM_ALW_1)       /*장기근속수당*/                                                                 ');
         Sql.Add('     +       sum(tmo_OT_ALW_1   )       /*시간외수당*/                                                                   ');
         Sql.Add('                         /*report 2번째줄 세로로*/                                                                       ');
         Sql.Add('     +       sum(tmo_HOLI_ALW_1   )       /*휴일근무수당+명절근무수당*/                                                  ');
         Sql.Add('     +       sum(tmo_NGT_ALW_1    )       /*야간근무*/                                                                   ');
         Sql.Add('     +       sum(tmo_NNGT_ALW_1   )       /*통상야간*/                                                                   ');
         Sql.Add('     +       sum(tmo_COO_TRT_ALW_1)       /*야간가산*/                                                                   ');
         Sql.Add('     +       sum(tmo_DUTY_ALW_1   )       /*직책수당*/                                                                   ');
         Sql.Add('                         /*report 3번째줄 세로로*/                                                                       ');
         Sql.Add('     +       sum(tmo_TECH_ALW_1  )        /*기술수당(교수직연구비)+출납수당*/                                            ');
         Sql.Add('     +       sum(tmo_LVSPRT_ALW_1)        /*가계보조수당*/                                                               ');
         Sql.Add('     +       sum(tmo_SPEC_ALW_1  )        /*비서수당+별정수당+별정전문직수당+대우수당*/                                  ');
         Sql.Add('     +       sum(tmo_AUDT_ALW_1  )        /*감사수당*/                                                                   ');
         Sql.Add('     +       sum(tmo_OTH2_ALW_1  )        /*보건수당*/                                                                   ');
         Sql.Add('                          /*report 4번째줄 세로로*/                                                                      ');
         Sql.Add('     -       sum(tmo_OTH_D_MN1_1  )        /*생휴*/                                                                      ');
         Sql.Add('     +       sum(tmo_MEAL_SPRT_M_1)        /*급식보조비*/                                                                ');
         Sql.Add('     +       sum(tmo_TRAF_SPRT_M_1)        /*교통보조비*/                                                                ');
         Sql.Add('     +       sum(tmo_PRTRT_ALW_1  )        /*선택진료수당*/                                                              ');
         Sql.Add('     +       sum(tmo_RSRCH_ALW_1  )        /*연구보조비*/                                                                ');
         Sql.Add('                          /*report 5번째줄 세로로*/                                                                      ');
         Sql.Add('                                                                               /*국고교원*/                              ');
         Sql.Add('     +        sum(tmo_NT_TEACH_S_1 )         /*봉급조정*/                                                                ');
         Sql.Add('     +        sum(tmo_SP_P_ALW_1   )         /*업무연구수당*/                                                            ');
         Sql.Add('     +        sum(tmo_UNFEE_MN_1   )          /*토요진료수당*/                                                           ');
         Sql.Add('                                                        ), 0),0)  tmo_PYTSUM                                             ');
         Sql.Add('from                                                                                                                     ');
         Sql.Add('(                                                                                                                        ');
         Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                   ');
         Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                              ');
         Sql.Add('         SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                          ');
         Sql.Add('                                   (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                     ');
         Sql.Add('                                   (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                     ');
         Sql.Add('                                  /*평균임금구하기*/                                                                     ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                              ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                     ');
         Sql.Add('                                              (PTM_PTMPY + PTM_OTPY) ELSE                                                ');
         Sql.Add('                                              PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */               ');
         Sql.Add('                                   (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                          ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                              0 ELSE                                                                     ');
         Sql.Add('                                              TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                       ');
         Sql.Add('                                   (LTERM_ALW)                 tmo_LTERM_ALW_1     , /*장기근속수당*/                    ');
         Sql.Add('                                   0                          tmo_OT_ALW_1        , /*시간외수당*/                       ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/       ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
         Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                        ');
         Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                        ');
         Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                        ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end

{//2011.03.18까지 사용본-start
         Sql.Add('                                   (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                        ');
         Sql.Add('                                   (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                        ');
         Sql.Add('                                   (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                        ');
//2011.03.18까지 사용본-end}
         Sql.Add('                                   (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                        ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                              ');
         Sql.Add('                                   (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/ ');
         Sql.Add('                                   IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                    ');
         Sql.Add('                                   (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                    ');
         Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                          ');
         Sql.Add('                                   (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                        ');
         Sql.Add('                                   CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                            ');
         Sql.Add('                                     (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END) ');
         Sql.Add('                                   ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                        ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                         tmo_OTH_D_MN1_1     ,   /*생휴*/                            ');
         Sql.Add('                                   (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                      ');
         Sql.Add('                                   (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                      ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                             0 ELSE                                                                      ');
         Sql.Add('                                              PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                    ');
         Sql.Add('                                   (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                      ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                             ');
         Sql.Add('                                                                                     /*국고교원*/                        ');
         Sql.Add('                                   (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                        ');
         Sql.Add('                                   (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                    ');
         Sql.Add('                                  0                          tmo_UNFEE_MN_1          /*토요진료수당*/                    ');
         Sql.Add('                            FROM GBMOSALT                                                                                ');
         Sql.Add('                            WHERE 1 = 1                                                                                  ');
//         Sql.Add('                              AND PY_DT >=  ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '        ');
         SQL.Add( SQLString );
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                            ');
         Sql.Add('                              AND PY_CD = ''1''                                                                          ');
         Sql.Add('                                                                                                                         ');
         Sql.Add('         union all                                                                                                       ');
         Sql.Add('         SELECT      SUBSTRING(PY_DT,1,6)  PY_YM_1,  IN_HOSPI_DT IN_HOSPI_DT_1,                                          ');
         Sql.Add('                                   (PY_T_SUM)                tmo_PY_T_SUM_1      ,   /*급여총액 0 */                     ');
         Sql.Add('                                   (PYMT_HUND)               tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                     ');
         Sql.Add('                                  /*평균임금구하기*/                                                                     ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                              ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''4'' THEN                                                     ');
         Sql.Add('                                              (PTM_PTMPY + PTM_OTPY) ELSE                                                ');
         Sql.Add('                                              PYMT_BON END)     tmo_PYMT_BON_1   , /*기본급(본봉)     2 */               ');
         Sql.Add('                                   (DNGR_ALW)                tmo_DNGR_ALW_1      , /*위험수당*/                          ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                              0 ELSE                                                                     ');
         Sql.Add('                                              TRT_ALW END)      tmo_TRT_ALW_1       , /*진료수당*/                       ');
         Sql.Add('                                   (LTERM_ALW)               tmo_LTERM_ALW_1     , /*장기근속수당*/                      ');
         Sql.Add('                                   0                         tmo_OT_ALW_1        , /*시간외수당*/                        ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                         tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/       ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
         Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                        ');
         Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                        ');
         Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                        ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end
{//2011.03.18까지 사용본-start
         Sql.Add('                                   (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                        ');
         Sql.Add('                                   (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                        ');
         Sql.Add('                                   (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                        ');
//2011.03.18까지 사용본-end}
         Sql.Add('                                   (DUTY_ALW)                tmo_DUTY_ALW_1      ,   /*직책수당*/                        ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                              ');
         Sql.Add('                                   (TECH_ALW+MNTR_ALW)       tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/ ');
         Sql.Add('                                   IsNull(LVSPRT_ALW, 0) + IsNull(FAMLY_ALW, 0)              tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                    ');
         Sql.Add('                                   (SEC_ALW + SPEC_ALW + SP_E_ALW+DWOO_ALW)     tmo_SPEC_ALW_1      ,                    ');
         Sql.Add('                                 /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
         Sql.Add('                                   (AUDT_ALW)               tmo_AUDT_ALW_1       ,   /*감사수당*/                        ');
         Sql.Add('                                   CASE WHEN IN_HOSPI_DT >= ''20040901'' THEN                                            ');
         Sql.Add('                                 (CASE WHEN SUBSTRING(PY_DT,1,6) = ''200510'' THEN (OTH2_ALW)/3 ELSE (OTH2_ALW) END)     ');
         Sql.Add('                                   ELSE (OTH2_ALW)  END + IsNull(OTH5_ALW, 0)  tmo_OTH2_ALW_1         ,   /*보건수당*/                        ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                             ');
         Sql.Add('                                   0                              tmo_OTH_D_MN1_1     ,   /*생휴*/                       ');
         Sql.Add('                                   (MEAL_SPRT_M)             tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                      ');
         Sql.Add('                                   (TRAF_SPRT_M)             tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                      ');
         Sql.Add('                                   (CASE JOBTYPE1_CD WHEN ''3'' THEN                                                     ');
         Sql.Add('                                             0 ELSE                                                                      ');
         Sql.Add('                                              PRTRT_ALW END)    tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                    ');
         Sql.Add('                                   (RSRCH_ALW)               tmo_RSRCH_ALW_1     ,   /*연구보조비*/                      ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                             ');
         Sql.Add('                                                                                        /*국고교원*/                     ');
         Sql.Add('                                   (NT_TEACH_S)              tmo_NT_TEACH_S_1    ,   /*봉급조정*/                        ');
         Sql.Add('                                   (SP_P_ALW)                tmo_SP_P_ALW_1      ,   /*업무연구수당*/                    ');
         Sql.Add('                                    0                        tmo_UNFEE_MN_1          /*토요진료수당*/                    ');
         Sql.Add('                            FROM GBCAMOSALT                                                                              ');
         Sql.Add('                            WHERE 1 = 1                                                                                  ');
//         Sql.Add('                               AND PY_DT >=  ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '       ');
         SQL.Add( SQLString );
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                            ');
         Sql.Add('                              AND PY_CD = ''1''                                                                          ');
         Sql.Add('         union all                                                                                                       ');
         Sql.Add('      /*수당성 금액은 익월에 지급됨으로 익월값을 구해서 해당월에 밀어넣어준다.*/                                                                                                    ');
         Sql.Add('                SELECT   substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)       ');
         Sql.Add('                    +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 , ');
         Sql.Add('                                  IN_HOSPI_DT IN_HOSPI_DT_1,                                                              ');
         Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
         Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
         Sql.Add('                                  /*평균임금구하기*/                                                                      ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
         Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
         Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
         Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
         Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
         Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
         Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
         Sql.Add('                                  (NGT_ALW)                  tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
         Sql.Add('                                  (NNGT_ALW)                 tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
         Sql.Add('                                  (COO_TRT_ALW)              tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end
{//2011.03.18까지 사용본-start
         Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
         Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
         Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18까지 사용본-end}
         Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
         Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
         Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
         Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
         Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
         Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
         Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
         Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
         Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
         Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
         Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
         Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
         Sql.Add('                                                                                     /*국고교원*/                         ');
         Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
         Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
         Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
         Sql.Add('                            FROM GBMOSALT                                                                                 ');
         Sql.Add('                            WHERE 1 = 1                                                                                   ');
//         Sql.Add('                              AND PY_DT >=  ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + '    ');
         SQL.Add( SQLString1 );
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
         Sql.Add('                              AND PY_CD = ''1''                                                                           ');
         Sql.Add('         union all                                                                                                        ');
         Sql.Add('                SELECT substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),1,4)          ');
         Sql.Add('                     +substring((convert(varchar(10), DATEADD(MM,-1,CONVERT(DATETIME, PY_DT , 111)),111 )),6,2)  PY_YM_1 ,');
         Sql.Add('                                 IN_HOSPI_DT IN_HOSPI_DT_1,                                                               ');
         Sql.Add('                                   0              tmo_PY_T_SUM_1      ,   /*급여총액 0 */                                 ');
         Sql.Add('                                   0              tmo_PYMT_HUND_1     ,   /*본봉100% 1 */                                 ');
         Sql.Add('                                  /*평균임금구하기*/                                                                      ');
         Sql.Add('                                  /*report 1번째줄 세로로*/                                                               ');
         Sql.Add('                                   0              tmo_PYMT_BON_1   , /*기본급(본봉)     2 */                              ');
         Sql.Add('                                   0              tmo_DNGR_ALW_1      , /*위험수당*/                                      ');
         Sql.Add('                                   0              tmo_TRT_ALW_1       , /*진료수당*/                                      ');
         Sql.Add('                                   0              tmo_LTERM_ALW_1     , /*장기근속수당*/                                  ');
         Sql.Add('                                   (OT_ALW)                  tmo_OT_ALW_1        , /*시간외수당*/                         ');
         Sql.Add('                                   /*report 2번째줄 세로로*/                                                              ');
         Sql.Add('                                   (HOLI_ALW + TVAC_WKALW)   tmo_HOLI_ALW_1      ,   /*휴일근무수당+명절근무수당*/        ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-start
         Sql.Add('                                   (NGT_ALW)                 tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
         Sql.Add('                                   (NNGT_ALW)                tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
         Sql.Add('                                   (COO_TRT_ALW)             tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18 야간근무,통상야간,야간가산은 수당성이라 익월에 지급되는것이 맞다.(2011.03.17  신정선 선생님 확인)-end

{//2011.03.18까지 사용본-start
         Sql.Add('                                   0                         tmo_NGT_ALW_1       ,   /*야간근무*/                         ');
         Sql.Add('                                   0                         tmo_NNGT_ALW_1      ,   /*통상야간*/                         ');
         Sql.Add('                                   0                         tmo_COO_TRT_ALW_1   ,   /*야간가산*/                         ');
//2011.03.18까지 사용본-end}
         Sql.Add('                                   0                         tmo_DUTY_ALW_1      ,   /*직책수당*/                         ');
         Sql.Add('                                  /*report 3번째줄 세로로*/                                                               ');
         Sql.Add('                                   0                         tmo_TECH_ALW_1      ,   /*기술수당(교수직연구비)+출납수당*/  ');
         Sql.Add('                                   0                         tmo_LVSPRT_ALW_1    ,   /*가계보조수당*/                     ');
         Sql.Add('                                   0                         tmo_SPEC_ALW_1      ,                                        ');
         Sql.Add('                                  /*비서수당+별정수당+별정전문직수당+대우수당*/                                           ');
         Sql.Add('                                   0                        tmo_AUDT_ALW_1       ,   /*감사수당*/                         ');
         Sql.Add('                                   0                        tmo_OTH2_ALW_1         ,   /*보건수당*/                       ');
         Sql.Add('                                   /*report 4번째줄 세로로*/                                                              ');
         Sql.Add('                                   (OTH_D_MN1+OTH_D_MN2)     tmo_OTH_D_MN1_1     ,   /*생휴*/                             ');
         Sql.Add('                                   0                         tmo_MEAL_SPRT_M_1   ,   /*급식보조비*/                       ');
         Sql.Add('                                   0                         tmo_TRAF_SPRT_M_1   ,   /*교통보조비*/                       ');
         Sql.Add('                                   0                         tmo_PRTRT_ALW_1  ,   /*선택진료수당*/                        ');
         Sql.Add('                                   0                         tmo_RSRCH_ALW_1     ,   /*연구보조비*/                       ');
         Sql.Add('                                   /*report 5번째줄 세로로*/                                                              ');
         Sql.Add('                                                                                     /*국고교원*/                         ');
         Sql.Add('                                   0                         tmo_NT_TEACH_S_1    ,   /*봉급조정*/                         ');
         Sql.Add('                                   0                         tmo_SP_P_ALW_1      ,   /*업무연구수당*/                     ');
         Sql.Add('                                   (UNFEE_MN)                tmo_UNFEE_MN_1          /*토요진료수당*/                     ');
         Sql.Add('                     FROM GBCAMOSALT                                                                                      ');
         Sql.Add('                            WHERE 1 = 1                                                                                   ');
//         Sql.Add('                              AND PY_DT >=  ' + QuotedStr(sbf_pydt_ts) + ' AND PY_DT <= ' + QuotedStr(sbf_pydt_te) + '    ');
         SQL.Add( SQLString1 );
         Sql.Add('                              AND ID = ' + QuotedStr(sid) + '                                                             ');
         Sql.Add('                              AND PY_CD = ''1''                                                                           ');
         Sql.Add('          ) A                                                                                                             ');
         Sql.Add('          group by  IN_HOSPI_DT_1                                                                                         ');
    END;


         Sql.EndUpdate;

         //Memo1.Text := Sql.Text;
         LogWrite(TraceValue, 'TGB0802JS', 'Average_pytsum1' + CRLF + SQLDebug(CQuery));
         Open;
         if RecordCount > 0 then
         begin
            iResult := Trunc(Fields[0].AsFloat);
         end;
      end;
      Result := iResult;
   end;
end;

function TGB0802JS.Max_Pydt(sid, sYear: string): string; ///급여 최종일자
var
   AQuery: TADOQuery;
   s_Year, iResult: string;
begin
   iResult := '';
   s_Year := sYear;//Copy(sYear, 1, 6) + '%';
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
         Sql.Add(' AND PY_DT <= ' + QuotedStr(s_Year) + ' ');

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

//2010.04.28급여발생 최종일자 구하기 -start
function TGB0802JS.Max_Pydt_S(sid, sYear: string): string; ///급여 최종일자
var
   AQuery: TADOQuery;
   ss_Year, iResult: string;
begin
   iResult := '';
   ss_Year := sYear;//Copy(sYear, 1, 4) + '%';
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
///2010.04.28
//1.퇴직일자보다 작은 급여중에 휴직기간에 속하지 않는 제일 큰 급여값
//2.휴직기간동안에는 급여가 제대로 나가지 않기때문..
//3.산전휴가는 들어가는 칼럼명이 다름으로 상관없다.산전은 급여가 제대로 나가니까 패스
//4.휴직이 있는 사람과 없는 사람 각가 구해서 union 구하기..
         Sql.Add('select a.PY_DT from (                     ');
         Sql.Add('select max(a.PY_DT) PY_DT                 ');
         Sql.Add('from GBMOSALT a ,  GBSALBCT b             ');
         Sql.Add('where a.ID = ' + QuotedStr(sid) + '       ');
         Sql.Add('and   a.WK_SUS_FDT < a.WK_SUS_TDT         ');
         Sql.Add('and ((a.WK_SUS_FDT > a.PY_DT )            ');
         Sql.Add('      or  (a.PY_DT > a.WK_SUS_TDT ))      ');
         Sql.Add('and  a.ID =b.ID                           ');
         Sql.Add('and  a.PY_DT < ' + QuotedStr(sYear) + '  ');
         Sql.Add('union all                                 ');
         Sql.Add('SELECT max(a.PY_DT)  PY_DT                ');
         Sql.Add('FROM  GBMOSALT a ,  GBSALBCT b            ');
         Sql.Add('WHERE 1 = 1                               ');
         Sql.Add('AND a.ID  = ' + QuotedStr(sid) + '        ');
         Sql.Add('AND a.PY_DT <= ' + QuotedStr(ss_Year) + '');
         Sql.Add('AND isnull(a.WK_SUS_CLS,'''') =''''       ');
         Sql.Add('AND  a.ID =b.ID                           ');
         Sql.Add(')a                                        ');
         Sql.Add('where isnull(a.PY_DT,'''') <> ''''        ');

      LogWrite(TraceValue, 'TGB0802JS', 'Max_Pydt_S' + CRLF + SQLDebug(AQuery));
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
//2010.04.28급여발생 최종일자 구하기 -end

procedure TGB0802JS.sBitBtn6Click(Sender: TObject);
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

function TGB0802JS.MaxDatail_YYYYMM(sid, adjmt_dt: string): string;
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
         Sql.Add(' SELECT MAX(PY_YM) FROM   GBREMNDT_RES ');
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

function TGB0802JS.Insert_gbbremnct(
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

//2.상여계산-start
function TGB0802JS.Select_DetailData_Bnssum(sid, adjmt_dt: string): Integer;
var
   nTemp01, nTemp02: Double;
   iResult: Integer;
   sMaxpy_dt, sbf_pydt, sNextYear,cls,FDT,TDT,smid_pydt,SQLString ,sMaxpy_dt_yon,sbf_pydt_yon: string;
   sbf_dd, TDT_dd,FDT_dd : string;
   AQuery: TADOQuery;
   BQuery: TADOQuery;
begin
   iResult := 0;
   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GBDMS.ADOConnection1;

   BQuery := TADOQuery.Create(Application);
   BQuery.Connection := GBDMS.ADOConnection1;

   sbf_pydt := '';
   sMaxpy_dt := '';

   //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -start
    sMaxpy_dt := Max_Pydt_S(sid, adjmt_dt);
   //2010.04.28 급여발생중 정상 발행한 월의 급여일자 구하기   -end

  ///연월차용 기간..기간이몇갠지 모르겠다..--;;-start
  //* 연월차를 급여기준으로 최종급여값인   Max_Pydt_S(sid, adjmt_dt) 이용하면
  //  퇴직한 해에 연월차가 발생했어도 잘못하면 그직전해의 연월차금액을 가져올수있다
  //-예를들어 D5009김은영 2010.03.05퇴직인데
  //  Max_Pydt_S에서 구하면 2009.09이 최종 급여일임으로 2009.01의 연월차금액인  2,565,200원을 갖고오나
  // 실제로  2010.01에 발생한  1,727,570원이 발생하여야 함으로   Max_Pydt함수이용함.
   sMaxpy_dt_yon := Max_Pydt(sid, adjmt_dt);
    if adjmt_dt > sMaxpy_dt_yon then
    sMaxpy_dt_yon :=sMaxpy_dt_yon
   else
    sMaxpy_dt_yon :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt_yon));

   if sMaxpy_dt_yon <> '' then
     sbf_pydt_yon := Copy(getBeForeMonth('-11', sMaxpy_dt_yon), 1, 6) + '01';

///연월차용 기간..기간이몇갠지 모르겠다..--;;-end


    //기본급+위험+장기근속+직책+기술+출납+가계보조+대우+별정+감사+보건수당+급식보조+교통보조  ==> 정산월 합계
   //(시간외+통상야근+휴일수당+야간가산금) => 직전 3개월치 / 3
  ///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -start
    with CQuery do
    begin
       Sql.Clear;
       Sql.Add(' /*산전휴가나 그밖의 휴직이 있는경우 산전휴가일자와 휴직시작일자를 비교하여 큰것의 값을 가져돈다*/          ');
       Sql.Add('select ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1                                                 ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_CLS                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_CLS                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1                                                                                ');
       Sql.Add('              else null  end ) cls,                                                                         ');
       Sql.Add('      ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and           ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_FDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_FDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_FDT                                                                            ');
       Sql.Add('             else null  end ) FDT,                                                                          ');
       Sql.Add('       ( case when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                   (WK_SUS_FDT < WK_OTH1_FDT ) then WK_OTH1_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  and          ');
       Sql.Add('                    (WK_SUS_FDT > WK_OTH1_FDT ) then WK_SUS_TDT                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') <> ''0'') and (isnull(WK_OTH1,''0'')= ''0''))  then           ');
       Sql.Add('                     WK_SUS_TDT                                                                             ');
       Sql.Add('              when ((isnull(WK_SUS_CLS,''0'') = ''0'') and (isnull(WK_OTH1,''0'') <> ''0''))  then          ');
       Sql.Add('                     WK_OTH1_TDT                                                                            ');
       Sql.Add('             else null  end ) TDT                                                                           ');
       Sql.Add('from GBSALBCT                                                                                               ');
       Sql.Add('where 1=1                                                                                                   ');
       Sql.Add('and ID =' + QuotedStr(Trim(sid)) + '                                                                        ');
//2010.08.11 급여기본에 퇴직일자가 안들어간다.예상치니까..--;;)
//       Sql.Add('and   isnull(RET_DT,''99999999'') = ' + QuotedStr(adjmt_dt) + '                                             ');
     Open;
    cls := Fields[0].AsString;
    FDT := Fields[1].AsString;
    TDT := Fields[2].AsString;
   end;
///2010.03.22 1.휴직자들 휴직일자 산출을 위해서 -end


    //퇴직일자보다 마지막 급여일이 작으면 그냥두고
    //퇴직일자보다 마지막 급여일이 크면 산출된 급여일에서 한달을 뺴준다.
    // 2010.02.28이면 마지막 급여일이 2010.02.17이니까 그냥 두고
    // 2010.03.12이면 마지막 급여일이 2010.03.17이 되니까 2010.02.17을 구해준다.
 if adjmt_dt > sMaxpy_dt then
    sMaxpy_dt :=sMaxpy_dt
 else
    sMaxpy_dt :=Max_Pydt(sid, getBeForeMonth('-1', sMaxpy_dt));

 //상여만..연월차빼고..휴직이 있으면 휴직시작전 급여일을 기준으로 산정
   if (copy(TDT,1,6) =  copy(sMaxpy_dt,1,6)) and (cls <> '0214')  then
       sMaxpy_dt:=Max_Pydt(sid, getBeForeMonth('-1', FDT))
   else
       sMaxpy_dt :=sMaxpy_dt ;

   //2010.03.11  2.상여의 경우 시작일을 마지막 급여일포함 12개월전  포함이기때문에 11을빼야함
   if sMaxpy_dt <> '' then
     sbf_pydt := Copy(getBeForeMonth('-11', sMaxpy_dt), 1, 6) + '01';

    sbf_dd := Copy(sbf_pydt, 1, 6)  ;
    TDT_dd := Copy(TDT, 1, 6)  ;
    FDT_dd := Copy(FDT, 1, 6)  ;
  //2010.08.09  -start
  //1.1년미만자 처리를 위해 구분한다...
  //2.기본금: 가장 최근달(급여에 손해를 보지않는범위)의 급여를 기준으로 곱하기 * 3 함
  //(기본급여,위험수당,진료수당,장기근속,직책수당,기술+출납,가계보조,대우+별정,감사수당,보건수당,
  // 급식보조,교통보조,선택진료,업무연구 수당만 더한다)
  //3.상여금: 정률곱하기(연월차수당,연월차보전은 잡지않기로 결정 -2010-08-06 14:00확인)
  // 일반상여,가계지원비,특별상여,정근수당 더함 ( 일반상여 :(기본급+직책수당) *2.5 ,가계지원비 : 기본급 * 2.5 ,특별상여   : 기본급 )

      with AQuery do
      begin
        Sql.Clear;

    IF  nnSWork_Year = -1 THEN  //*1년미만*/
     BEGIN
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-start
        Sql.Add('select  sum(x.tmo_BNS)       tmo_BNS       ,sum(x.tmo_SPC_BNS)    tmo_SPC_BNS      ,sum(x.tmo_ATT_ALW)   tmo_ATT_ALW,                                ');
        Sql.Add('        sum(x.tmo_NPEN_DCSN) tmo_NPEN_DCSN ,sum(x.tmo_NOREST_ALW) tmo_NOREST_ALW   ,sum(x.tmo_PTRAIN_MN) tmo_PTRAIN_MN,                              ');
        Sql.Add('        sum(x.tmo_TVAC_BON)  tmo_TVAC_BON  ,isnull(sum(x.tmoOTH1_ALW),0)    tmoOTH1_ALW      ,sum(x.tmoSP_C_ALW)   tmoSP_C_ALW,                                ');
        Sql.Add('        sum(x.tmo_FXMN_ALW)  tmo_FXMN_ALW  ,sum(x.tmo_JOB_ALW)    tmo_JOB_ALW      ,isnull(sum(x.tmo_FX_EDU_S),0)  tmo_FX_EDU_S     ,max(x.PY_YM)              ');
        Sql.Add('from(                                                                                                                                                ');
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-end
        Sql.Add('SELECT                                                                                                                                               ');
        Sql.Add('             /*상여관련 정리-start*/                                                                                                                 ');
        Sql.Add('             /*report 6 번째줄 세로로*/                                                                                                              ');
        Sql.Add('             /*레지던트 3년차의 경우 본봉의 합을 구해서 12개월로 나누고 2.5 곱한다 group by 가 안먹어서 --;;*/                                       ');
        Sql.Add('                 (max(tmo_PYMT_BON_1) * 2.5) tmo_BNS           ,   /*일반상여금*/                                                                                        ');
        Sql.Add('                  max(tmo_PYMT_BON_1)   tmo_SPC_BNS              ,      /*특별상여금*/                                                                                       ');
        Sql.Add('             sum(tmo_ATT_ALW_1    )     tmo_ATT_ALW        ,   /*정근수당*/                                                                          ');
        Sql.Add('             0                          tmo_NPEN_DCSN      ,   /*연월차수당*/                                                                        ');
        Sql.Add('             0                          tmo_NOREST_ALW     ,    /* 보전수당*/                                                                        ');
        Sql.Add('           /*report 7 번째줄 세로로*/                                                                                                                ');
        Sql.Add('             (max(tmo_PYMT_BON_1) * 2.5) tmo_PTRAIN_MN ,    /*가계지원비*/                                                                                              ');
        Sql.Add('             0                           tmo_TVAC_BON      ,   /*명절휴가비,효도 휴가비*/                                                             ');
        Sql.Add('             0                           tmoOTH1_ALW       ,   /*대민지원비*/                                                                         ');
        Sql.Add('             0                           tmoSP_C_ALW       ,   /*업무지원비(휴가비)*/                                                                 ');
        Sql.Add('            /*report 8 번째줄 세로로*/                                                                                                               ');
        Sql.Add('             0                            tmo_FXMN_ALW     ,   /*정액수당(교수직치과성과급)*/                                                         ');
        Sql.Add('             0                            tmo_JOB_ALW      ,   /*직무수당*/                                                                           ');
        Sql.Add('                                                              /*교재연구비*/                                                                         ');
        Sql.Add('             0                            tmo_FX_EDU_S     ,                                                                                          ');
        Sql.Add('        /*상여관련 정리-end*/                                                                                                                        ');
        Sql.Add('            SUBSTRING(max(PY_YM_1),1,6) PY_YM , IN_HOSPI_DT_1                                                                                        ');
        Sql.Add('from                                                                                                                                                 ');
        Sql.Add('(                                                                                                                                                    ');
        Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                                               ');
        Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                                                          ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         (TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                                                    ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                                                    ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         (TVAC_BON)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                                                    ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT = ' + QuotedStr(sMaxpy_dt) + '                                                                                    ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add(') A                                                                                                                                                  ');
        Sql.Add('group by   IN_HOSPI_DT_1                                                                                                                   ');
        Sql.Add(') x                                                                                                                                                  ');

  END
 ELSE
  BEGIN
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-start
        Sql.Add('select  sum(x.tmo_BNS)       tmo_BNS       ,sum(x.tmo_SPC_BNS)    tmo_SPC_BNS      ,sum(x.tmo_ATT_ALW)   tmo_ATT_ALW,                                ');
        Sql.Add('        sum(x.tmo_NPEN_DCSN) tmo_NPEN_DCSN ,sum(x.tmo_NOREST_ALW) tmo_NOREST_ALW   ,sum(x.tmo_PTRAIN_MN) tmo_PTRAIN_MN,                              ');
        Sql.Add('        sum(x.tmo_TVAC_BON)  tmo_TVAC_BON  ,isnull(sum(x.tmoOTH1_ALW),0)    tmoOTH1_ALW      ,sum(x.tmoSP_C_ALW)   tmoSP_C_ALW,                                ');
        Sql.Add('        sum(x.tmo_FXMN_ALW)  tmo_FXMN_ALW  ,sum(x.tmo_JOB_ALW)    tmo_JOB_ALW      ,isnull(sum(x.tmo_FX_EDU_S),0)  tmo_FX_EDU_S     ,max(x.PY_YM)              ');
        Sql.Add('from(                                                                                                                                                ');
     //2010.06.11 중간에 직급이 바뀌는 사람때문에 추가-end
        Sql.Add('SELECT                                                                                                                                               ');
        Sql.Add('             /*상여관련 정리-start*/                                                                                                                 ');
        Sql.Add('             /*report 6 번째줄 세로로*/                                                                                                              ');
        Sql.Add('             /*레지던트 3년차의 경우 본봉의 합을 구해서 12개월로 나누고 2.5 곱한다 group by 가 안먹어서 --;;*/                                       ');
{//2010.06.16까지 사용본-start
        Sql.Add('           case  when ((POSRK_CD >= ''22'') and  (POSRK_CD <= ''29'')) or ( POSRK_CD in (''15'',''151'',''152'',''153''))                           ');
        Sql.Add('           then (sum(tmo_PYMT_BON_1)/12 * 2.5)                                                                                                       ');
        Sql.Add('                   else  sum(tmo_BNS_1) end tmo_BNS        ,    /*일반상여금*/                                                                       ');
//2010.06.16까지 사용본-end}
        Sql.Add('           case  when ((max(POSRK_CD) >= ''22'') and  (max(POSRK_CD) <= ''29'')) or ( max(POSRK_CD) in (''15'',''151'',''152'',''153''))                            ');
        Sql.Add('                 then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(TDT_dd) + '                                                                           ');
        Sql.Add('                 then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(FDT_dd) + '                                                                           ');
        Sql.Add('                 then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 else  sum(tmo_BNS_1) end  tmo_BNS ,   /*일반상여금*/                                                                                ');
{//2010.06.16까지 사용본-start
        Sql.Add('             sum(tmo_SPC_BNS_1    )     tmo_SPC_BNS        ,   /*특별상여금*/                                                                        ');
//2010.06.16까지 사용본-end}
        Sql.Add('          case   when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(TDT_dd) + '                                                                           ');
        Sql.Add('                then    max(tmo_PYMT_BON_1)                                                                                                         ');
        Sql.Add('                when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(FDT_dd) + '                                                                           ');
        Sql.Add('                then    max(tmo_PYMT_BON_1)                                                                                                         ');
        Sql.Add('                 else  sum(tmo_SPC_BNS_1) end  tmo_SPC_BNS ,   /*특별상여금*/                                                                                    ');
        Sql.Add('             sum(tmo_ATT_ALW_1    )     tmo_ATT_ALW        ,   /*정근수당*/                                                                          ');
        Sql.Add('             sum(tmo_NPEN_DCSN_1  )     tmo_NPEN_DCSN      ,   /*연월차수당*/                                                                        ');
        Sql.Add('             sum(tmo_NOREST_ALW_1 )     tmo_NOREST_ALW     ,    /* 보전수당*/                                                                        ');
        Sql.Add('           /*report 7 번째줄 세로로*/                                                                                                                ');
{//2010.06.16까지 사용본-start
        Sql.Add('             sum(tmo_PTRAIN_MN_1 )      tmo_PTRAIN_MN     ,   /*가계지원비*/                                                                         ');
//2010.06.16까지 사용본-end}
        Sql.Add('         case   when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(TDT_dd) + '                                                                           ');
        Sql.Add('                then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                when ' + QuotedStr(sbf_dd) + ' =' + QuotedStr(FDT_dd) + '                                                                           ');
        Sql.Add('                then    (max(tmo_PYMT_BON_1) * 2.5)                                                                                                 ');
        Sql.Add('                 else  sum(tmo_PTRAIN_MN_1) end  tmo_PTRAIN_MN ,    /*가계지원비*/                                                                  ');
        Sql.Add('             sum(tmo_TVAC_BON_1  )      tmo_TVAC_BON      ,   /*명절휴가비,효도 휴가비*/                                                             ');
        Sql.Add('             sum(tmoOTH1_ALW     )      tmoOTH1_ALW       ,   /*대민지원비*/                                                                         ');
        Sql.Add('             sum(tmoSP_C_ALW     )      tmoSP_C_ALW       ,   /*업무지원비(휴가비)*/                                                                 ');
        Sql.Add('            /*report 8 번째줄 세로로*/                                                                                                               ');
        Sql.Add('             sum(tmo_FXMN_ALW_1   )      tmo_FXMN_ALW     ,   /*정액수당(교수직치과성과급)*/                                                         ');
        Sql.Add('             sum(tmo_JOB_ALW_1    )      tmo_JOB_ALW      ,   /*직무수당*/                                                                           ');
        Sql.Add('                                                              /*교재연구비*/                                                                         ');
        Sql.Add('             sum(tmo_FX_EDU_S_1   )      tmo_FX_EDU_S     ,                                                                                          ');
        Sql.Add('        /*상여관련 정리-end*/                                                                                                                        ');
        Sql.Add('            SUBSTRING(max(PY_YM_1),1,6) PY_YM , IN_HOSPI_DT_1                                                                                        ');
        Sql.Add('from                                                                                                                                                 ');
        Sql.Add('(                                                                                                                                                    ');
        Sql.Add('/*기본급여쪽과 상여쪽은 구해는 기간이 달라서 각각 구해서 union 건다.*/                                                                               ');
        Sql.Add('/*기본급여는 직전 3개월 상여는 12개월한다*/                                                                                                          ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         IsNull(TVAC_BON, 0) + IsNull(STVAC_BON, 0)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '                                              ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt_yon) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt_yon) + '                                      ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, PYMT_BON  tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         (BNS)                     tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         (SPC_BNS)                 tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         (ATT_ALW)                 tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         0                         tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         0                         tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (PTRAIN_MN)               tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         IsNull(TVAC_BON, 0) + IsNull(STVAC_BON, 0)                tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         (OTH1_ALW)                tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         (SP_C_ALW)                tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         (FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         (JOB_ALW)                 tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         (FX_EDU_S)                tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt) + '                                              ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add('union all                                                                                                                                            ');
        Sql.Add('SELECT    SUBSTRING(PY_DT,1,6)  PY_YM_1 , IN_HOSPI_DT IN_HOSPI_DT_1,                                                                                 ');
        Sql.Add('          POSRK_CD, 0         tmo_PYMT_BON_1,                                                                                                        ');
        Sql.Add('                                    /*상여관련 정리-start*/                                                                                          ');
        Sql.Add('                                     /*report 6 번째줄 세로로*/                                                                                      ');
        Sql.Add('                                         0                         tmo_BNS_1           ,   /*일반상여금*/                                            ');
        Sql.Add('                                         0                         tmo_SPC_BNS_1       ,   /*특별상여금*/                                            ');
        Sql.Add('                                         0                         tmo_ATT_ALW_1       ,   /*정근수당*/                                              ');
        Sql.Add('                                         (NPEN_DCSN)                tmo_NPEN_DCSN_1    ,   /*연월차수당*/                                            ');
        Sql.Add('                                         (NOREST_ALW)                tmo_NOREST_ALW_1  , /* 보전수당*/                                               ');
        Sql.Add('                                    /*report 7 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_PTRAIN_MN_1     ,   /*가계지원비*/                                            ');
        Sql.Add('                                         0                         tmo_TVAC_BON_1      ,   /*명절휴가비,효도 휴가비*/                                ');
        Sql.Add('                                         0                         tmoOTH1_ALW         ,   /*대민지원비*/                                            ');
        Sql.Add('                                         0                         tmoSP_C_ALW         ,   /*업무지원비(휴가비)*/                                    ');
        Sql.Add('                                    /*report 8 번째줄 세로로*/                                                                                       ');
        Sql.Add('                                         0                         tmo_FXMN_ALW_1      ,   /*정액수당(교수직치과성과급)*/                            ');
        Sql.Add('                                         0                         tmo_JOB_ALW_1       ,   /*직무수당*/                                              ');
        Sql.Add('                                                                                           /*교재연구비 (TEXT_RSRCH) 교육연구자제비*/                ');
        Sql.Add('                                         0                         tmo_FX_EDU_S_1          /*정액교육지원비*/                                        ');
        Sql.Add('                            /*상여관련 정리-end*/                                                                                                    ');
        Sql.Add('                   FROM GBCAMOSALT                                                                                                                     ');
        Sql.Add('                   WHERE 1 = 1                                                                                                                       ');
        Sql.Add('                     AND PY_DT >= ' + QuotedStr(sbf_pydt_yon) + ' AND PY_DT <= ' + QuotedStr(sMaxpy_dt_yon) + '                                      ');
        Sql.Add('                     AND ID = ' + QuotedStr(sid) + '                                                                                                 ');
        Sql.Add('                     AND PY_CD = ''1''                                                                                                               ');
        Sql.Add('                                                                                                                                                     ');
        Sql.Add(') A                                                                                                                                                  ');
        Sql.Add('group by   IN_HOSPI_DT_1                                                                                                                   ');
        Sql.Add(') x                                                                                                                                                  ');
 END;
   //      Memo1.Text := Sql.Text;
          LogWrite(TraceValue, 'TGB0802JS', 'Select_DetailData_Bnssum' + CRLF + SQLDebug(AQuery));
         Open;
         if RecordCount > 0 then
         begin
            sMaxpy_dt := '';
            sMaxpy_dt := MaxDatail_YYYYMM(sid, DateToStr2(dtp_Adj_Dt.DateTime));
            try
               with BQuery do
               begin
                  Sql.Clear;
                  Sql.Add('UPDATE GBREMNDT_RES SET               ');
                  Sql.Add('   BNS          = :BNS            ');
                  Sql.Add('  ,SPC_BNS      = :SPC_BNS        ');
                  Sql.Add('  ,ATT_ALW      = :ATT_ALW        ');
                  Sql.Add('  ,NPEN_DCSN    = :NPEN_DCSN      ');
                  Sql.Add('  ,NOREST_ALW   = :NOREST_ALW     ');

                  Sql.Add('  ,PTRAIN_MN    = :PTRAIN_MN      ');
                  Sql.Add('  ,TVAC_BON     = :TVAC_BON       ');
                  Sql.Add('  ,OTH1_ALW     = :OTH1_ALW       ');
                  Sql.Add('  ,SP_C_ALW     = :SP_C_ALW       ');

                  Sql.Add('  ,FXMN_ALW     = :FXMN_ALW       ');
                  Sql.Add('  ,JOB_ALW      = :JOB_ALW        ');
                  Sql.Add('  ,FX_EDU_S     = :FX_EDU_S       ');
                  Sql.Add('WHERE ID = ' + QuotedStr(sid) + ' ');
                  Sql.Add('  AND ADJMT_DT = ' + Quotedstr(DateToStr2(dtp_Adj_Dt.DateTime)) + ' ');
                  Sql.Add('  AND PY_YM = ' + Quotedstr(sMaxpy_dt) + ' ');
                  Parameters.ParamByName('BNS').Value        := AQuery.FieldByName('tmo_BNS').AsInteger;
                  Parameters.ParamByName('SPC_BNS').Value    := AQuery.FieldByName('tmo_SPC_BNS').AsInteger;
                  Parameters.ParamByName('ATT_ALW').Value    := AQuery.FieldByName('tmo_ATT_ALW').AsInteger;
                  Parameters.ParamByName('NPEN_DCSN').Value  := AQuery.FieldByName('tmo_NPEN_DCSN').AsInteger;
                  Parameters.ParamByName('NOREST_ALW').Value  := AQuery.FieldByName('tmo_NOREST_ALW').AsInteger;
                  Parameters.ParamByName('PTRAIN_MN').Value  := AQuery.FieldByName('tmo_PTRAIN_MN').AsInteger;
                  Parameters.ParamByName('TVAC_BON').Value   := AQuery.FieldByName('tmo_TVAC_BON').AsInteger;
                  Parameters.ParamByName('OTH1_ALW').Value   := AQuery.FieldByName('tmoOTH1_ALW').AsVariant;
                  Parameters.ParamByName('SP_C_ALW').Value   := AQuery.FieldByName('tmoSP_C_ALW').AsInteger;
                  Parameters.ParamByName('FXMN_ALW').Value   := AQuery.FieldByName('tmo_FXMN_ALW').AsInteger;
                  Parameters.ParamByName('JOB_ALW').Value    := AQuery.FieldByName('tmo_JOB_ALW').AsInteger;
                  Parameters.ParamByName('FX_EDU_S').Value   := AQuery.FieldByName('tmo_FX_EDU_S').AsVariant;

                  ExecSql;
               end;
            except on E: Exception do
               begin
                  iResult := -1;
               end;
            end;
      end;
   end;
   AQuery.Destroy;
   BQuery.Destroy;
   Result := iResult;
end;
//2.상여계산-end

//3.세금계산-start
function TGB0802JS.fn_cal_tax(sid, adjmt_dt: string): Integer;
var
   nTemp01, nTemp02,nTemp03: Double;
   iResult: Integer;
   AQuery: TADOQuery;
   BQuery: TADOQuery;
   nRT_ALW,nRT_B_ALW ,nY_AV_ALW ,nY_AV_TAX ,nGATAX,nRES_TAX  :Integer ;
   s_year :string ;
begin
   iResult   :=0 ;
   nRT_ALW   :=0 ;
   nRT_B_ALW :=0 ;
   nY_AV_ALW :=0 ;
   nY_AV_TAX :=0 ;
   nGATAX    :=0 ;
   nRES_TAX  :=0 ;

   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GBDMS.ADOConnection1;

   BQuery := TADOQuery.Create(Application);
   BQuery.Connection := GBDMS.ADOConnection1;

{
      with AQuery do
      begin
      Sql.Clear;
       Sql.Add('select RET_ALW /*퇴직금총계*/                                                                        ');
       Sql.Add('      ,DRET_MONTH /*근무년수*/                                                                       ');
       Sql.Add('      ,case when (DRET_MONTH % 12) = 0 then  round((DRET_MONTH /12),0) /*나머지 구하는 함수 mod =%*/ ');
       Sql.Add('       else round( ((DRET_MONTH /12)+0.5),0) end   YEAR                                              ');
       Sql.Add('from GBREMNRT                                                                                        ');
       Sql.Add(' where ID       = ' + QuotedStr(sid) + '                                                               ');
       Sql.Add(' and ADJMT_DT = ' + QuotedStr(adjmt_dt) + '                                                          ');
      Open;
}
///2010.06.21총근무년수로 한다.-명예퇴직의 경우 명예퇴직 세금계산에서 따로 계산한다.
      with AQuery do
      begin
      Sql.Clear;
       Sql.Add('select RET_ALW /*퇴직금총계*/                                                                        ');
       Sql.Add('      ,WORK_MONTH /*근무년수*/                                                                       ');
       Sql.Add('      ,case when (WORK_MONTH % 12) = 0 then  round((WORK_MONTH /12),0) /*나머지 구하는 함수 mod =%*/ ');
       Sql.Add('       else round( ((WORK_MONTH /12)+0.5),0) end   YEAR                                              ');
       Sql.Add('from GBREMNRT_RES                                                                                    ');
       Sql.Add(' where ID       = ' + QuotedStr(sid) + '                                                             ');
       Sql.Add(' and ADJMT_DT = ' + QuotedStr(adjmt_dt) + '                                                          ');
      Open;



      //퇴직소득공제산출 -start  (정률공제+근속연수공제)

      //2011.04.22 시스템개선요청서 총무과 -1145
      //2011년 개정세법 5.퇴직일시금에 대한 퇴직소득공제 축소 45%-> 40%변경  -start
      IF   copy(adjmt_dt,1,4) <= '2010' THEN begin
      //1.정률공제 = 퇴직소득금액 * 45%  RT_ALW
        nRT_ALW :=   Trunc(AQuery.FieldByName('RET_ALW').AsInteger   * 0.45)  ;
         end
      ELSE
      //1.정률공제 = 퇴직소득금액 * 40%  RT_ALW
        begin
        nRT_ALW :=   Trunc(AQuery.FieldByName('RET_ALW').AsInteger   * 0.40)  ;
       end  ;
      //2011년 개정세법 5.퇴직일시금에 대한 퇴직소득공제 축소 45%-> 40%변경  -end
      //2.근속연수공제
      //5년이하           =30만원 * 근속연수
      //5년초과 10년이하  =150만원 + (50만원  * (근속년수-5년))
      //5년초과 10년이하  =400만원 + (80만원  * (근속년수-10년))
      //5년초과 10년이하  =1200만원 + (120만원  * (근속년수-20년))
        if   (AQuery.FieldByName('YEAR').AsInteger) <= 5 then
             nRT_ALW :=nRT_ALW + (300000 *  (AQuery.FieldByName('YEAR').AsInteger))
        else if  ( AQuery.FieldByName('YEAR').AsInteger > 5 ) and
                 ( AQuery.FieldByName('YEAR').AsInteger<= 10) then
              nRT_ALW :=nRT_ALW + (1500000 + (500000 * (AQuery.FieldByName('YEAR').AsInteger-5)))
        else if  ( AQuery.FieldByName('YEAR').AsInteger > 10 ) and
                 ( AQuery.FieldByName('YEAR').AsInteger<= 20) then
              nRT_ALW :=nRT_ALW + (4000000 + (800000 * (AQuery.FieldByName('YEAR').AsInteger-10)))
        else if  ( AQuery.FieldByName('YEAR').AsInteger > 20 ) then
              nRT_ALW :=nRT_ALW + (12000000 + (1200000 * (AQuery.FieldByName('YEAR').AsInteger-20))) ;

      //퇴직소득과세표준  = 퇴직소득금액  -  퇴직소득공제산출
         nRT_B_ALW :=    AQuery.FieldByName('RET_ALW').AsInteger -  nRT_ALW   ;
      //연평균과세표준  =  퇴직소득과세표준/ 근속년수
        if   nRT_B_ALW <> 0 then
         nY_AV_ALW   :=  Trunc(nRT_B_ALW / (AQuery.FieldByName('YEAR').AsInteger))
        else
          nY_AV_ALW   := 0;
         s_year :=copy( adjmt_dt,1,4);

      //  연평균산출세액 =   연평균과세표준 *과세표준
         nY_AV_TAX   := fn_ret_taxrate(s_year,nY_AV_ALW);

     //2010.06.21 -퇴직소득세액공제 (퇴직일자 2009.01~2009.12까지 퇴직자들에 한해서 한시적으로 적용)
     //             퇴직소득세액공제 =산출세액 *0.3
     ///산출세액 = 산출세액 - 퇴직소득세액공제
       if  s_year ='2009' then
        begin
        nGATAX    :=   nY_AV_TAX *  (AQuery.FieldByName('YEAR').AsInteger)  ;
        nGATAX    := nGATAX -Trunc(nGATAX * 0.3)   ;
        end
       else
        begin
        nGATAX    :=   nY_AV_TAX *  (AQuery.FieldByName('YEAR').AsInteger)  ;
        end;
     //주민세
         nRES_TAX  :=   Trunc(nGATAX * 0.1)   ;                                       ;


         if RecordCount > 0 then
         begin
            try
               with BQuery do
               begin
                  Sql.Clear;
                  Sql.Add('UPDATE GBREMNRT_RES SET        ');
                  Sql.Add('   RT_ALW        = :nRT_ALW    ');
                  Sql.Add('  ,RT_B_ALW      = :nRT_B_ALW  ');
                  Sql.Add('  ,Y_AV_ALW      = :nY_AV_ALW  ');
                  Sql.Add('  ,Y_AV_TAX      = :nY_AV_TAX  ');
                  Sql.Add('  ,GATAX         = :nGATAX     ');
                  Sql.Add('  ,RES_TAX       = :nRES_TAX   ');
                  Sql.Add('WHERE ID = ' + QuotedStr(sid) + ' ');
                  Sql.Add('  AND ADJMT_DT = ' + Quotedstr(DateToStr2(dtp_Adj_Dt.DateTime)) + ' ');
                  Parameters.ParamByName('nRT_ALW').Value    := nRT_ALW     ;
                  Parameters.ParamByName('nRT_B_ALW').Value  := nRT_B_ALW   ;
                  Parameters.ParamByName('nY_AV_ALW').Value  := nY_AV_ALW   ;
                  Parameters.ParamByName('nY_AV_TAX').Value  := nY_AV_TAX   ;
                  Parameters.ParamByName('nRES_TAX').Value   := nRES_TAX    ;
                  Parameters.ParamByName('nGATAX').Value     := nGATAX    ;
                  ExecSql;
               end;
            except on E: Exception do
               begin
                  iResult := -1;
               end;
            end;
      end;
     end;
   AQuery.Destroy;
   BQuery.Destroy;
   Result := iResult;
end;
//3.세금계산-end

//4.연평균산출세액-과세표준  -start
function TGB0802JS.fn_ret_taxrate(s_year : string;amt: Integer): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
    tax_YR_FMONY : LongInt        ;    //*   연간보수총액               */
    tax_YR_TMONY : LongInt        ;    //*   연간보수총액(TO)           */
    tax_TAX_RATE : LongInt        ;    //*   급여세율                   */
    tax_TAX_NUJIN : LongInt       ;    //*   누진세액                   */
begin
    Result := 0;

    i_return := 0;
    i_NTMP1 := 0;

    i_NTMP1 := amt;

    tax_YR_FMONY  := 0; //* 연간보수총액       */
    tax_YR_TMONY  := 0; //* 연간보수총액(TO)   */
    tax_TAX_RATE  := 0; //* 급여세율           */
    tax_TAX_NUJIN := 0; //* 누진세액           */

   //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add('select YR_FMONY,              ');
            Sql.Add('         YR_TMONY,            ');
            Sql.Add('         TAX_RATE ,           ');
            Sql.Add('         TAX_NUJIN            ');
            if s_year ='2008' then
            Sql.Add('   from   GBYTAXRAT_08             ')
            else if s_year ='2009' then
            Sql.Add('    from   GBYTAXRAT_09             ')
            else
            Sql.Add('   from   GBTAXRAT             ');
            //Sql.Add('   from   mis..GBTAXRAT_2010             ');
            Sql.Add('   where   YR_FMONY <= ' + IntToStr(i_NTMP1) + ' ');
            Sql.Add('     and   YR_TMONY >= ' + IntToStr(i_NTMP1) + '');

            Open;

            tax_YR_FMONY := Fields[0].AsInteger;
            tax_YR_TMONY := Fields[1].AsInteger;
            tax_TAX_RATE := Fields[2].AsInteger;
            tax_TAX_NUJIN := Fields[3].AsInteger;

            if IsEmpty then
            begin
                wADOQuery.Destroy;
            end;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
            end;
        end;
    end;
    if tax_TAX_RATE <> 0 then
        i_return := (Trunc(i_NTMP1 * (tax_TAX_RATE / 100)));
    if tax_TAX_NUJIN <> 0 then
        i_return := (i_return - tax_TAX_NUJIN);

    Result := i_return;
end;
//4.연평균산출세액-과세표준  -end


procedure TGB0802JS.N1Click(Sender: TObject);
var
 i :integer ;
 sDate :string ;
begin
//2010.08.02 일단 출력은 안하니까 막는다
  sDate := DateToStr2(dtp_Adj_Dt.DateTime);

  sBitBtn7Click(sender);
   FOR i := 2 to sg_Grid.RowCount - 1 DO
    Begin
     GB0802PS  := TGB0802PS.Create(Application);
     GB0802PS.QuickRep1.PreviewInitialState := wsMaximized;
     CDDataSet_GB0802PS_CDSet1_Open_Procedure(sg_Grid.Cells[01, i] ,sDate);

     GBDMS.CDSet_Sysdate.Active := True;
     GBDMS.CDSet_Sysdate.Active := False;

     GB0802PS.QuickRep1.Preview ;

     GB0802PS.Free;
    End;
//2010.08.02 일단 출력은 안하니까 막는다}
end;

procedure TGB0802JS.CDDataSet_GB0802PS_CDSet1_Open_Procedure(ID, ADJMT: string);
begin
//2010.08.02 일단 출력은 안하니까 막는다
   with GB0802PS do
   begin
      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add('SELECT B.ID                                                                                                                ');
         Sql.Add('      ,B.NM                                                                                                                ');
         Sql.Add('      ,substring(B.SSN,1,6)+''-''+substring(B.SSN,7,7) SSN                                                                 ');
         Sql.Add('      ,(substring(B.IN_HOSPI_DT,1,4)+''.''+ substring(B.IN_HOSPI_DT,5,2)+''.''+substring(B.IN_HOSPI_DT,7,2))               ');
         Sql.Add('        +''-''+(substring(B.RET_DT ,1,4)+''.''+ substring(B.RET_DT,5,2)+''.''+substring(B.RET_DT,7,2))                     ');
         Sql.Add('      +''  (''+ convert(char(3),B.WORK_MONTH)+''개월 )''  JAJIC  /*재직기간*/                                              ');
//         Sql.Add('      ,B.MID1_RET_DT/*중간정산일자*/                                                                                     ');
         Sql.Add('     ,CASE WHEN ISNULL(B.MID1_RET_DT,'''') ='''' THEN ''없음'' ELSE                                                        ');
         Sql.Add('         (substring(B.MID1_RET_DT,1,4)+''.''+ substring(B.MID1_RET_DT,5,2)+''.''+substring(B.MID1_RET_DT,7,2))             ');
         Sql.Add('      end  MID1_RET_DT/*중간정산일자*/                                                                                     ');
         Sql.Add('     ,CASE WHEN ISNULL(B.NRET_MONTH,0) =0 THEN ''없음'' ELSE                                                               ');
         Sql.Add('         (substring(B.N_FDTE,1,4)+''.''+ substring(B.N_FDTE,5,2)+''.''+substring(B.N_FDTE,7,2))                            ');
         Sql.Add('         +''-''+(substring(B.N_TDTE ,1,4)+''.''+ substring(B.N_TDTE,5,2)+''.''+substring(B.N_TDTE,7,2))                    ');
         Sql.Add('         +''  (''+ convert(char(3),B.NRET_MONTH)+''개월 )'' end  RNGIGN  /*퇴직금 누진제 적용기간*/                        ');
         Sql.Add('     ,CASE WHEN ISNULL(B.DRET_MONTH,0) =0 THEN ''없음'' ELSE                                                               ');
         Sql.Add('         (substring(B.D_FDTE,1,4)+''.''+ substring(B.D_FDTE,5,2)+''.''+substring(B.D_FDTE,7,2))                            ');
//2010.06.17-start
//         Sql.Add('         +''-''+(substring(B.N_TDTE ,1,4)+''.''+ substring(B.N_TDTE,5,2)+''.''+substring(B.N_TDTE,7,2))                    ');
//2010.06.17-start
         Sql.Add('         +''-''+(substring(B.RET_DT ,1,4)+''.''+ substring(B.RET_DT,5,2)+''.''+substring(B.RET_DT,7,2))                    ');
         Sql.Add('         +''  (''+ convert(char(3),B.DRET_MONTH)+''개월 )'' end RDGIGN /*퇴직금 단수제 적용기간*/                          ');
         Sql.Add('      ,COST_UNT_NAME /*소속*/                                                                                              ');
         Sql.Add('      ,JOBTYPE_NAME  /*직종*/                                                                                              ');
         Sql.Add('      ,(POSRK_NAME+''/''+B.PYSTEP ) HO /*직급/호봉*/                                                                       ');
         Sql.Add('      ,B.ADDR  /*주소*/                                                                                                    ');
         Sql.Add('      ,(E.KOR_NM+'''' +D.PY_BOOK_1) PY_BOOK_1 /*급여이체통장*/                                                             ');
         Sql.Add('      ,B.TPAY_SUM  /*평균임금*/                                                                                            ');
         Sql.Add('      ,B.TBNS_SUM   /*평균상여*/                                                                                           ');
         Sql.Add('      ,B.DRET_DALW /*단수퇴직금*/                                                                                          ');
         Sql.Add('      ,B.NRET_NALW /*누진퇴직금*/                                                                                          ');
         Sql.Add('      ,B.AVER_TPAY /*평균임금*/                                                                                            ');
         Sql.Add('      ,B.DRET_MONTH/*단수적용월*/                                                                                          ');
         Sql.Add('      ,B.WORK_MONTH/*근무개월수*/                                                                                          ');
         Sql.Add('      ,B.ALOW_SALW/*퇴직수당*/                                                                                             ');
         Sql.Add('      ,B.ALOW_CALW /*퇴직금*/                                                                                              ');
         Sql.Add('      ,B.RET_ALW /*퇴직금총액*/                                                                                            ');
         Sql.Add('      ,B.MRET_ALW /*휴직퇴직금*/                                                                                           ');
         Sql.Add('      ,B.DRET_UPMON/*휴직월*/                                                                                              ');
         Sql.Add('      ,B.NRET_YAVR /*  년누진율*/                                                                                          ');
         Sql.Add('      ,B.NRET_MAVR/*  월누진율*/                                                                                           ');
         Sql.Add('      ,B.NRET_MONTH/*누진개월수*/                                                                                          ');
         Sql.Add('      ,A.*                                                                                                                 ');
         ///Sql.Add('FROM GBREMNDT_RES A ,GBREMNRT_RES B,GAINSAMT_VIEW C, GBSALBCT D  ,GBCCODET  E                                              ');
         Sql.Add('FROM GBREMNDT_RES A JOIN GBREMNRT_RES B ON A.ID = B.ID                                                                     ');
         Sql.Add('           JOIN GAINSAMT_VIEW C ON B.ID = C.ID                                                                                            ');
         Sql.Add('           JOIN GBSALBCT D ON B.ID = D.ID                                                                                  ');
         Sql.Add('     LEFT  JOIN GBCCODET E ON D.PY_BNK_CD1 =E.SMAGRP_CD AND E.LARGRP_CD = ''C''                                            ');
         Sql.Add('WHERE  1 = 1                                                                                                               ');
         Sql.Add('     AND  A.ADJMT_DT = ' + '''' + Trim(ADJMT) + '''                                                                        ');
         if Trim(ID) <> '' then
            Sql.Add('     AND  A.ID = ' + '''' + Trim(ID) + '''                                                                              ');
         Sql.Add('ORDER BY A.ID,A.PY_YM DESC                                                                                                 ');
         LogWrite(TraceValue, 'TGB0802JS', 'CDDataSet_GB0802PS_CDSet1_Open_Procedure' + CRLF + SQLDebug(GB0802PS.CDSet1));
         Open;
      end;
   end;
//2010.08.02 일단 출력은 안하니까 막는다}
end;


procedure TGB0802JS.sBitBtn7Click(Sender: TObject);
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
         Sql.Add('SELECT A.*,DEPT_NAME,POSRK_NAME,JOBTYPE_NAME FROM  GBREMNRT_RES A, GAINSAMT_VIEW B');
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
         LogWrite(TraceValue, 'TGB0802JS', 'Max_Pydt_S' + CRLF + SQLDebug(CQuery));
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

procedure TGB0802JS.fn_get_in_ret(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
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

procedure TGB0802JS.fn_get_ret_Calc(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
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
  {// 2010.06.14까지 사용
  // if Copy(Base_Date, 7, 2) < Copy(ADJMT_DT, 7, 2) then
  // nSWork_TMonth := nSWork_TMonth + 1;
  // 2010.06.14까지 사용}

  if Copy(Base_Date, 7, 2) <= Copy(ADJMT_DT, 7, 2) then
      nSWork_TMonth := nSWork_TMonth + 1;

   //  퇴직수당에 대한 요율은 중간정산자라 하더라도 중간정산일 기준이 아닌 총 입사일부터 근무년수를 계산한다.
   nSWork_TMonth  := nSWork_TMonth;                 //근무총 개월수
   nSWork_Month   := Trunc(nSWork_TMonth mod 12);   //근무총 월수
   nSWork_Year    := Trunc(nSWork_TMonth / 12);     //근무총 년수

   // 중간 정산일자가 충당금 계산 일자 보다 크면.
   // 이전 중간 정산 일자로 한다. by In-Jae

   if (MID_RET_DT  > ADJMT_DT) then MID_RET_DT  := '';
   if (MID_RET_DT2 > ADJMT_DT) then MID_RET_DT2 := '';

   //=================================================================

   if (Trim(MID_RET_DT) <> '') or (Trim(MID_RET_DT2) <> '') then begin
      if Trim(MID_RET_DT) < Trim(MID_RET_DT2) then begin
         Base_Date := MID_RET_DT2 ;
         Base_Date := get_NextDay(Base_Date, '+1');
      end
      else begin
         Base_Date := MID_RET_DT;
         Base_Date := get_NextDay(Base_Date, '+1');
       end;
   end;
   {//2010.06.14
   //Base_Date := get_NextDay(Base_Date, '+1');
   //2010.06.14}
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

     //2010.03.16 누진제 기간  start
      nN_FDTE := Base_Date; //누진제 적용기간시작
      nN_TDTE := Half_Date;  //누진제 적용기간 끝
     //2010.03.16 누진제기간 end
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
    {//2010.06.14
    //   if Copy(Base_Date, 7, 2) < Copy(ADJMT_DT, 7, 2) then
    //2010.06.14    }
     if Copy(Base_Date, 7, 2) <= Copy(ADJMT_DT, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nDWork_TMonth := T_Work_Month;              //단수총개월수
      nDWork_Month := Trunc(T_Work_Month mod 12); //단수월수
      nDWork_Year := Trunc(T_Work_Month / 12);    //단수년수

      //2010.03.16 단수제 기간  start
      nD_FDTE :=  Base_Date; //get_NextDay(Base_Date, '-1'); //단수제 적용기간시작
      nD_TDTE := ADJMT_DT;  //단수제 적용기간 끝
     //2010.03.16 단수제 기간 end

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
        //2010.03.16 단수제 기간  start
      nD_FDTE := Base_Date; //단수제 적용기간시작
      nD_TDTE := ADJMT_DT;  //단수제 적용기간 끝
        //2010.03.16 단수제 기간 end

      ///------------------------------------------
      // 근속년수 산정 기준일자 계산
      ///------------------------------------------
      T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
      if Copy(IN_HOSPI_DT, 7, 2) <= Copy(ADJMT_DT, 7, 2) then
         T_Work_Month := T_Work_Month + 1;

      nTWork_TMonth := T_Work_Month;              //누진총개월수
      nTWork_Month := Trunc(T_Work_Month mod 12); //근무총월수
      nTWork_Year := Trunc(T_Work_Month / 12);    //근무년수
     //2010.03.16 누진제 기간  start
      nN_FDTE := IN_HOSPI_DT; //누진제 적용기간시작
      nN_TDTE := ADJMT_DT;  //누진제 적용기간 끝
      //2010.03.16 누진제기간 end
   end;

  //2010.08.05 퇴직금중간정산자중 1998-12-31, 1999-12-31,2000-12-31, 2001-12-31사람은
  //퇴직수당도 받았기 대문에 이들은 재직기간 말고 정산한후로 기간산정
  //-start
  if  (MID_RET_DT ='19981231') or (MID_RET_DT ='19991231') or
      (MID_RET_DT ='20001231') or (MID_RET_DT ='20011231') then
      begin
       nSWork_TMonth := nTWork_TMonth;              //근무총 개월수
       nSWork_Month  := nTWork_Month;               //근무총 월수
       nSWork_Year   := nTWork_Year ;               //근무총 년수
      end
  else
     begin
       nSWork_TMonth := nSWork_TMonth;              //근무총 개월수
       nSWork_Month  := nSWork_Month;               //근무총 월수
       nSWork_Year   := nSWork_Year ;               //근무총 년수
     end;
  //2010.08.05 퇴직금중간정산자중 1998-12-31, 1999-12-31,2000-12-31, 2001-12-31사람은
  //퇴직수당도 받았기 대문에 이들은 재직기간 말고 정산한후로 기간산정
  //-end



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

function TGB0802JS.Get_Retlwt(nWork_Year: string): Double;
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

procedure TGB0802JS.Get_Retlwt_Calc(nWork_Year, nWork_Month: string);
var
  s_nWork_Year  : string;
  s_nWork_Month : string;
begin
   n_RET_LAW := 0;
   n_RET_LAW2 := 0;

  s_nWork_Year :=  nWork_Year ;

   if nWork_Year = '0' then
      nWork_Year := '1';

{//2010.06.14까지 사용본 -start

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
//2010.06.14까지 사용본 -end}
//2010.06.14 퇴직금 요일 곱하는 것이 틀려서 수정 -start

//30년 6개월이면    누진제적용 년	52.5	나머진 기간에 대해서는 	2.1
///(30 * 52.5)  + (6 * 2.1)
   with DQuery do
   begin
      ///* 누적년수에 해당하는 퇴직요율 가져오기 */
      Sql.Clear;
      Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + (nWork_Year) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW,   /* 누진제(년)적용  */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + (nWork_Month) + ' THEN DIFF_LAW  ELSE 0 END) trw_DIFF_LAW  /* 누진제적용(월)  */   ');
      Sql.Add('   FROM  GBRETLWT                      ');
      Sql.Add(' WHERE  SERV_YR = ' + (nWork_Year) + '           ');

      Open;
    //1년 미만이면 누진월에 대한 값만 필요하다.
       if s_nWork_Year = '0' then
        begin
         n_RET_LAW := 0;
         n_RET_LAW2 := FieldByName('trw_DIFF_LAW').AsFloat;
        end
       else
         begin
         n_RET_LAW := FieldByName('trw_RET_LAW').AsFloat;
         n_RET_LAW2 := FieldByName('trw_DIFF_LAW').AsFloat;
         end;
   end;
//2010.06.14 퇴직금 요일 곱하는 것이 틀려서 수정 -end
end;

procedure TGB0802JS.sg_GridCellValidate(Sender: TObject; ACol,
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

procedure TGB0802JS.sg_GridGetDisplText(Sender: TObject; ACol,
   ARow: Integer; var Value: string);
begin
   if ARow > 1 then
   begin
      case ACol of
         13, 14, 15, 16, 17, 18, 19, 20, 21, 24, 25, 26, 28, 29, 30, 31, 32, 33, 34: Value := FormatFloat('###,##0', StrToFloatDef(Value, 0));
      end;
   end;
end;

procedure TGB0802JS.cb_gubunsChange(Sender: TObject);
var
 ws_jobtype :String;
 s_year,last_day :String;

 wADOQuery: TADOQuery;

begin
   ws_jobtype := cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 0];

///1.전공의는 매해 2월 마지막날 일괄로 퇴직하기때문에 2월의 마지막날을 구해서 셋팅해준다.-start
  if ws_jobtype ='2' then
   Begin
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
      begin
        Sql.Clear;
        Sql.Add('select convert(char(4),YEAR(getdate())) ');
        Open;

     last_day  := IntToStr(kcMonthDays(StrToInt('02'),StrToInt(wADOQuery.Fields[0].AsString)));
      s_year :=  wADOQuery.Fields[0].AsString +'02'+ last_day ;
      end;
     wADOQuery.Destroy;
     dtp_Adj_Dt.Date := StrToDate2(s_year);
    End
///1.전공의는 매해 2월 마지막날 일괄로 퇴직하기때문에 2월의 마지막날을 구해서 셋팅해준다.-start
  else
    Begin
    GBDMS.CDSet_Sysdate.Active := True;
   // dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
    dtp_Adj_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
    GBDMS.CDSet_Sysdate.Active := False;
    End;
end;

function TGB0802JS.fn_rest_gign(sid: string)  : Integer ;
var
   AQuery: TADOQuery;
   iResult: Integer;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;

      ///육아휴직,산전휴가(1301, 0214)  재직으로 인정
     /// 질병휴직 (1302)  50%인정-홀수인경우 어떻게 처리할지 결정안됨
     /// =1개월일때 50% 어떻게 처리하고 1개월 1일 일때 어떻게 처리할지
     ///  인사팀(2010.04.27 신정선쌘 의뢰 답변없음)
     /// 그밖의 휴직 (의원휴직 1311등 ) 재직으로 인정안됨

      with AQuery do
      begin
         SQL.Clear;
         Sql.Add('select  sum(  case when  (a.RSN_CD =''1302'') then a.gigan* 0.5 else a.gigan end )                                 ');
         Sql.Add('from                                                                                                               ');
         Sql.Add('(                                                                                                                  ');
         Sql.Add('select ID,RSN_CD,SDTE,EDTE                                                                                         ');
         Sql.Add('       ,case when  (substring(SDTE, 7, 2) < substring(EDTE, 7, 2)) then                                            ');
         Sql.Add('             convert(int,CONVERT(VARCHAR(8), DATEDIFF(MM, CONVERT(DATETIME, SDTE),CONVERT(DATETIME, EDTE)))) + 1   ');
         Sql.Add('        else                                                                                                       ');
         Sql.Add('              convert(int,CONVERT(VARCHAR(8), DATEDIFF(MM, CONVERT(DATETIME, SDTE),CONVERT(DATETIME, EDTE))))      ');
         Sql.Add('        end gigan                                                                                                  ');
         Sql.Add('from GAWRKSAT                                                                                                      ');
         Sql.Add('where CLS_CD =''13''                                                                                               ');
         Sql.Add('and   RSN_CD not in (''1301'')                                                                                     ');
         Sql.Add('and   ID = ' + QuotedStr(sid) + '                                                                                  ');
         Sql.Add(') a                                                                                                                ');
         Sql.Add('group by  a.ID                                                                                                     ');

         Open;
         if RecordCount > 0 then
         begin
            iResult := Fields[0].AsVariant;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

procedure TGB0802JS.sBitBtn5Click(Sender: TObject);
var
   II, KK, JJ, LL, iResult: Integer;
   s_id, ws_jobtype, ws_deptcd, ws_Date: string;
   n_Temp01, n_Temp02, n_Temp03, n_Temp04, n_Temp05,n_Temp06,nAver_pay: Double;
   a_id, a_nm, a_ssn, a_deptnm, a_jobtypenm, a_Posrk_nm, a_Pystep: Variant;
   a_indte, a_retdte, a_WorkYear, a_med1, a_med2: Variant;
   n_rest_gi :Integer ;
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
               Cells[35, KK] := a_indte[II]; //입사일자
               Cells[36, KK] := a_med1[II]; //중간정산
               Cells[37, KK] := a_med2[II]; //중간정산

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

               fn_get_ret_Calc(
                  Copy(a_jobtypenm[II], 1, 2),
                  a_indte[II],
                  a_med1[II],
                  a_med2[II],
                  DateToStr2(dtp_Adj_Dt.Date));


               Inc(KK);
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Application.ProcessMessages;
            sg_Grid.Refresh;
         end;
      end;
      Statusbar1.SimpleText := '▶ 퇴직충당금이 정산되었습니다...';
      Gauge1.Progress := 0;
   finally
      Screen.Cursor := crDefault;
      AutoSizeGridSync(sg_grid);
      //sg_grid.ColWidths[33] := 0;
   end;
end;
end.

