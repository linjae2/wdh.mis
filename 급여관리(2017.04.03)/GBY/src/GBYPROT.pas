unit GBYPROT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, NumEdit, Grids, BaseGrid, AdvGrid, StdCtrls, Gauges, ComCtrls,
  sButtonControl, sCustomButton, AdvCombo, ColCombo, ExtCtrls, DB, ADODB,
  AdvCGrid,comobj, ActiveX;

type
  TGBYPROU = class(TForm)
    Panel5: TPanel;
    Image1: TImage;
    Label2: TLabel;
    Image2: TImage;
    Label1: TLabel;
    sbtn_people: TsBitBtn;
    sbtn_cal: TsBitBtn;
    sbtn_close: TsBitBtn;
    dtp_Adj_Dt: TDateTimePicker;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel2: TPanel;
    Label7: TLabel;
    Image4: TImage;
    Gauge1: TGauge;
    Label4: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cb_deptcd: TColumnComboBox;
    ed_id: TEdit;
    ed_name: TEdit;
    sBitBtn3: TsBitBtn;
    Panel3: TPanel;
    sg_Grid: TAdvStringGrid;
    Panel4: TPanel;
    Label5: TLabel;
    Image3: TImage;
    Label6: TLabel;
    ne_11: TNumEdit;
    ne_12: TNumEdit;
    ne_13: TNumEdit;
    ne_14: TNumEdit;
    ne_15: TNumEdit;
    ne_10: TNumEdit;
    cb_gubuns: TColumnComboBox;
    ListBox1: TListBox;
    Memo1: TMemo;
    AQuery: TADOQuery;
    TabSheet2: TTabSheet;
    sbtn_search: TsBitBtn;
    adv_1: TAdvColumnGrid;
    sbtn_excel: TsBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure sbtn_peopleClick(Sender: TObject);
    procedure sbtn_calClick(Sender: TObject);
    procedure sbtn_closeClick(Sender: TObject);
    procedure dtp_Adj_DtChange(Sender: TObject);
    procedure ed_idKeyPress(Sender: TObject; var Key: Char);
    procedure sbtn_searchClick(Sender: TObject);
    procedure sbtn_excelClick(Sender: TObject);
  private
    { Private declarations }
   procedure sg_Grid_Clear_Pro;

  public
    { Public declarations }
  end;

var
  GBYPROU: TGBYPROU;

implementation

uses gbyradjt_cls, gbyradjt_p_01_gbypr, mUtils, comfunc, GB1112T, GBDMT, GASPLHT, SERPMSGU;


{$R *.dfm}



function Select_gbyradjt_Person_Listpro(
   ayear: string;
   adept_cd: string;
   ajobtype: string;
   sid: string;
   var aid: Variant;
   var anm: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant;
   var apy_step: Variant;
   var apy_t_sum: Variant;
   var abns: Variant;
   var anetincom: Variant;
   var agatax_c: Variant;
   var ares_tax: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         Sql.BeginUpdate;
         SQL.Clear;
         Sql.add(' SELECT A.ID,B.NM,B.DEPT_NAME,B.JOBTYPE_NAME,POSRK_NAME,NEW_PYSTEP, ');
         Sql.add(' ISNULL(PY_T_SUM,0) PY_T_SUM,ISNULL(BNS,0) BNS,ISNULL(NETINCOM,0) NETINCOM, ');
         Sql.add(' ISNULL(GATAX_C,0) GATAX_C,ISNULL(RES_TAX,0) RES_TAX FROM GBYRADJMT A , GAINSAMT_VIEW B,GBSALBCT C,');
         Sql.add(' (SELECT ID,SUBSTRING(PY_DT,1,4) PY_YR,SUM(PY_T_SUM) PY_T_SUM,SUM(BNS) BNS ,SUM(NETINCOM) NETINCOM, ');
         Sql.add(' SUM(PY_GATAX_C + BNS_GATAX_C) GATAX_C, ');
         Sql.add('         SUM(PY_RES_TAX + BNS_RES_TAX) RES_TAX FROM GBMOSALT ');
         Sql.add(' WHERE PY_DT LIKE  :ADJMT_YR1 '); //* 정산일자                     */
         Sql.add(' GROUP BY ID,SUBSTRING(PY_DT,1,4) ) D ');
         Sql.add(' WHERE  ADJMT_DT LIKE :ADJMT_YR2 '); //* 정산일자                     */
         if Trim(sid) <> '' then
            Sql.add('   AND A.ID = ' + QuotedStr(sid) + ' ');
{///임상교수 및 촉탁제외
         if ajobtype = '3' then
         begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
         end;
///임상교수 및 촉탁제외
///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -start
         if ajobtype = '6' then
         begin
            Sql.add('   AND C.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'') ');
         end;
///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -end
}   //     Sql.add('   AND A.ID >=''P0066'' ');
         Sql.add(' AND C.JOBTYPE1_CD = ''3''');
         Sql.add(' AND RTRIM(C.RET_DT) IS NULL ');


         Sql.add('   AND A.ID = B.ID  ');
         Sql.add('   AND A.ID = C.ID  ');
         Sql.add('   AND A.ID *= D.ID  ');
         Sql.add('   AND SUBSTRING(ADJMT_DT,1,4) *= D.PY_YR ');
         Sql.add(' ORDER BY A.ID ');
         Sql.EndUpdate;
         Parameters.ParamByName('ADJMT_YR1').Value := copy(ayear,1,4) + '%';
         Parameters.ParamByName('ADJMT_YR2').Value := copy(ayear,1,4) + '%';

         open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aid);
            Value_Insert(AQuery, 1, anm);
            Value_Insert(AQuery, 2, adept_nm);
            Value_Insert(AQuery, 3, ajobtype_nm);
            Value_Insert(AQuery, 4, aposrk_nm);
            Value_Insert(AQuery, 5, apy_step);
            Value_Insert(AQuery, 6, apy_t_sum);
            Value_Insert(AQuery, 7, abns);
            Value_Insert(AQuery, 8, anetincom);
            Value_Insert(AQuery, 9, agatax_c);
            Value_Insert(AQuery, 10, ares_tax);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

procedure TGBYPROU.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GBYPROU := nil;
   Action := caFree;

end;

procedure TGBYPROU.FormShow(Sender: TObject);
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
      Strings.Add('3');
      Strings.Add('교수직');
   end;

    cb_gubuns.ItemIndex   :=0;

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

procedure Set_Record(Sender: TStringGrid);
var
year,yearA,yearM :string ;
begin
  year := copy(DateToStr2(GBYPROU.dtp_Adj_Dt.Date),1,4) ;
  yearA:= IntToStr(StrToInt(year)+1);
  yearM:= IntToStr(StrToInt(year)-1);

  GBYPROU.adv_1.Cells[ 0, 0] := '사  번' ;
  GBYPROU.adv_1.Cells[ 1, 0] := '성  명' ;
  GBYPROU.adv_1.Cells[ 2, 0] := '직종명' ;
  GBYPROU.adv_1.Cells[ 3, 0] := year  +'년 1월 1~12월 기납부소득세 '      ;
  GBYPROU.adv_1.Cells[ 4, 0] := year  +'년 1월 전체 소득세'               ;
  GBYPROU.adv_1.Cells[ 5, 0] := year  +'년에 남길 1월 소득세(A) '         ;
  GBYPROU.adv_1.Cells[ 6, 0] := yearM +'년으로 넘길  1월 소득세'          ;
  GBYPROU.adv_1.Cells[ 7, 0] := yearA +'년1월 전체 소득세'                ;
  GBYPROU.adv_1.Cells[ 8, 0] := yearA +'년에 남길 1월 소득세 '            ;
  GBYPROU.adv_1.Cells[ 9, 0] := year  +'년으로 넘길 1월 소득세(B)'        ;
  GBYPROU.adv_1.Cells[10, 0] := year  +'년 1월 총급여 '                   ;
  GBYPROU.adv_1.Cells[11, 0] := year  +'년으로 남길 1월 총급여(1)  '      ;
  GBYPROU.adv_1.Cells[12, 0] := yearM +'년으로 넘길 1월 총급여'           ;
  GBYPROU.adv_1.Cells[13, 0] := yearA +'년 1월 총급여'                    ;
  GBYPROU.adv_1.Cells[14, 0] := yearA +'년으로 남길 1월 총급여 '          ;
  GBYPROU.adv_1.Cells[15, 0] := year  +'년으로 넘길 1월 총급여(2)'        ;
  GBYPROU.adv_1.Cells[16, 0] := year  +'년 2~12월 +급여외소득(3)'         ;
  GBYPROU.adv_1.Cells[17, 0] := year  +'년 2~12월 기납부소득세(C)'        ;
  GBYPROU.adv_1.Cells[18, 0] := year  +'년 총급여액(1+2+3)'               ;
  GBYPROU.adv_1.Cells[19, 0] := year  +'년 기납부소득세(A+B+C)'           ;
  GBYPROU.adv_1.Cells[20, 0] := year  +'년 총급여+급여외소득(지급일기준)' ;
  GBYPROU.adv_1.Cells[21, 0] := year  +'년 연말정산 기납부 소득세'        ;
  GBYPROU.adv_1.Cells[22, 0] := '급여계-연말정산 총급여'                  ;
  GBYPROU.adv_1.Cells[23, 0] := '기납부 소득세-연말정산 기납부 소득세'    ;
{ //2013.01.14까지 사용본 -start
  adv_1.Cells[ 0, 0] := '사번'
  adv_1.Cells[ 1, 0] := '성명'
  adv_1.Cells[ 2, 0] := '직종명'
  adv_1.Cells[ 3, 0] := '연말정산년도 총 소득세'
  adv_1.Cells[ 4, 0] := '연말정산년도 1월 소득세'
  adv_1.Cells[ 5, 0] := '연말정산년도1월 6항목제외소득'
  adv_1.Cells[ 6, 0] := '연말정산년도1월 6항목 소득세'
  adv_1.Cells[ 7, 0] := '다음년도 1월 소득세'
  adv_1.Cells[ 8, 0] := '다음년도1월 6항목제외소득세'
  adv_1.Cells[ 9, 0] := '다음년도1월 6항목 소득세'
  adv_1.Cells[10, 0] := '연말정산년도 1월총급여
  adv_1.Cells[11, 0] := '연말정산년도1월 6항목제외'
  adv_1.Cells[12, 0] := '연말정산년도1월 6항목'
  adv_1.Cells[13, 0] := '다음년도1월총급여'
  adv_1.Cells[14, 0] := '다음년도1월 6항목제외'
  adv_1.Cells[15, 0] := '다음년도1월 6항목'
  adv_1.Cells[16, 0] := '연말정산년도(2월~12월) 급여'
  adv_1.Cells[17, 0] := '연말정산년도(2월~12월) 소득세'
  adv_1.Cells[18, 0] := '급여계 (해당년 연말정산 총급여)'
  adv_1.Cells[19, 0] := '기납부 소득세'
  adv_1.Cells[20, 0] := '연말정산 총급여'
  adv_1.Cells[21, 0] := '연말정산 기납부 소득세'
  adv_1.Cells[22, 0] := '급여계-연말정산 총급여'
  adv_1.Cells[23, 0] := '기납부 소득세-연말정산 기납부 소득세'
//2013.01.14까지 사용본 -end}
end;

procedure TGBYPROU.sg_Grid_Clear_Pro;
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


procedure TGBYPROU.sbtn_peopleClick(Sender: TObject);
var
   II, KK, JJ, iResult: Integer;
   s_id,ws_deptcd,ws_jobtype: string;
   wf_rdtax1, wf_rdtax2: Real;
   a_id, a_nm, a_deptnm, a_jobtypenm, a_Posrk_nm, a_Pystep: Variant;
   a_pytsum, a_bns, a_netincom, a_gatax_c, a_res_tax: Variant;
begin
   Screen.Cursor := crHourGlass;
   Gauge1.Progress := 0;

   sg_Grid_Clear_Pro;

   s_id := Trim(ed_id.Text);
   ws_deptcd := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0] + '%';
   if ws_deptcd = '999%' then
      ws_deptcd := '';
   ws_jobtype := cb_gubuns.ColumnItems[cb_gubuns.ItemIndex, 0];
   if ws_jobtype = '0' then
      ws_jobtype := '';

   iResult := Select_gbyradjt_Person_Listpro(
      DateToStr2(dtp_Adj_Dt.Date),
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

   Gauge1.Progress := 0;
   Screen.Cursor := crDefault;
end;
procedure TGBYPROU.sbtn_calClick(Sender: TObject);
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

   icheck1 := '1';
   icheck2 := '0';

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
      '교수직 1월 급여,세금분리를 계산하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      GASPLHS := TGASPLHS.Create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 정산 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      ListBox1.Clear;

      rc := gby_calc01_proc_gbypr(
             iadj_dt,
             gJobtype,
             ROW_CNT, // 처리할 개인번호 갯수
             ITEM_LIST, // 처리할 개인번호 배열
             iid_wk,
             icheck1,  //정산연도 효도휴가비 적용
             icheck2,  //정산연도 효도휴가비 적용
             Gauge1);
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
      Gauge1.Progress := 0;
      ITEM_LIST.Destroy;
   end;
   if rc <> 0 then
      ShowMessage('교수직 1월 급여,세금분리 완료되지 못했습니다.')
   else
      showmessage('교수직 1월 급여,세금분리가 완료되었습니다.');
end;

function gby_calc01_proc_gbypr(
   iadj_dt,
   ijobtype1_cd,
   ROW_CNT: string;
   ITEM_LIST: TStringList;
   iid_wk: string;
   icheck1: string;
   icheck2: string;
   iGauge: TGauge): Integer;
var
   i, count: Integer;
   fail_sum: Integer;
begin
   fail_sum := 0;
   ADJ_DT := iadj_dt;
   m_Message_String := TStringList.Create;
   JOBTYPE1_CD := ijobtype1_cd;
   C_TvacBon1 := icheck1;
   C_TvacBon2 := icheck2;

   ///* 월급여 공제기준금액들을 구한다.   */
   if (get_adj_fix_dedmn <> 1) then
   begin
   end;

   count := StrToIntDef(ROW_CNT, 0);

   if (count > 0) then                            ///**일부 정산**/
   begin
      iGauge.Progress := 0;
      iGauge.MinValue := 0;
      iGauge.MaxValue := ITEM_LIST.count - 1;
      for i := 0 to ITEM_LIST.count - 1 do
      begin
         ID_CALC := '';                           ///*    개인번호 clear      */
         ID_CALC := Trim(ITEM_LIST.Strings[i]);   ///*작업할 개인번호*/
         fail_sum := calc_year_tax(ID_CALC, Copy(ADJ_DT, 1, 4));
         Application.ProcessMessages;
         iGauge.Progress := iGauge.Progress + 1;
      end
   end;
   m_Message_String.SaveToFile('C:\GBYRADJMT.txt');
   m_Message_String.Destroy;
   Result := fail_sum;
end;

procedure TGBYPROU.sbtn_closeClick(Sender: TObject);
begin
close ;
end;


procedure TGBYPROU.dtp_Adj_DtChange(Sender: TObject);
begin
 clear_GBYRADJT_variables;
end;

procedure TGBYPROU.ed_idKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
    sbtn_peopleClick(sender);
end;

procedure TGBYPROU.sbtn_searchClick(Sender: TObject);
begin
 PageControl1.ActivePageIndex := 1;
   adv_1.row:=0;
   adv_1.ClearNormalCells;
   adv_1.RowCount:=2;
   Set_Record(adv_1);

      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         Sql.BeginUpdate;
         SQL.Clear;

         Sql.add('select a.ID,a.NM, b.JOBTYPE_NAME,                                                   ');
         Sql.add('       a.PRE_NOW_JITAX, /*이전년도 총 소득세*/                                      ');
         Sql.add('       a.PREJ_NOW_JITAX,/*이전년도 1월 소득세*/                                     ');
         Sql.add('       a.PREJ_NOW_JITAX1,/*이전년도1월 6항목제외소득세*/                            ');
         Sql.add('       a.PREJ_NOW_JITAX6,/*이전년도1월 6항목 소득세*/                               ');
         Sql.add('       a.PASTJ_NOW_JITAX,/*다음년도 1월 소득세*/                                    ');
         Sql.add('       a.PASTJ_NOW_JITAX1,/*다음년도1월 6항목제외소득세*/                           ');
         Sql.add('       a.PASTJ_NOW_JITAX6,/*다음년도1월 6항목 소득세*/                              ');
         Sql.add('       a.PREJ_NOW_P_SUM,  /*이전년도1월총급여*/                                     ');
         Sql.add('       a.PREJ_NOW_P_SUM1, /*이전년도1월 6항목제외*/                                 ');
         Sql.add('       a.PREJ_NOW_P_SUM6, /*이전년도1월 6항목 */                                    ');
         Sql.add('       a.PASTJ_NOW_P_SUM, /*다음년도1월총급여*/                                     ');
         Sql.add('       a.PASTJ_NOW_P_SUM1, /*다음년도1월 6항목제외*/                                ');
         Sql.add('       a.PASTJ_NOW_P_SUM6, /*다음년도1월 6항목 */                                   ');
         Sql.add('       a.PRET_NOW_P_SUM,/*이전년도(2월~12월) 급여*/                                 ');
         Sql.add('       a.PRET_NOW_JITAX,/*이전년도(2월~12월) 소득세*/                               ');
         Sql.add('       a.T_P_SUM,/*급여계 (해당년 연말정산 급여계 금액*/                            ');
         Sql.add('       a.T_JITAX/*기납부 소득세 (해당년 연말정산 기납부 소득세 계 금액 )*/,         ');
         Sql.add('       c.WK_P_SUM , /*연말정산 총급여*/                                             ');
         Sql.add('       c.NOW_JITAX, /*연말정산 기납부 소득세*/                                      ');
         Sql.add('       (a.T_P_SUM -c.WK_P_SUM ) aa, /*총급여 차액*/                                 ');
         Sql.add('       (a.T_JITAX -c.NOW_JITAX) bb/*기납부소득세차액*/                              ');
         Sql.add('from  GBYPRO a,GAINSAMT_VIEW  b ,                                                   ');
         Sql.add('     ( select ID,ADJMT_DT,                                                          ');
         Sql.add('            sum(WK_P_SUM)  WK_P_SUM,                                                ');
         Sql.add('            sum(NOW_JITAX ) NOW_JITAX                                               ');
         Sql.add('       from GBYRADJMT                                                               ');
         Sql.add('       where ADJMT_DT like :ADJMT_YR1                                               ');
         Sql.add('       and   JOBTYPE1_CD  =''3''                                                    ');
         Sql.add('      group by ID,ADJMT_DT ) c                                                      ');
         Sql.add('where a.ADJMT_DT like :ADJMT_YR2                                                    ');
         Sql.add('and   a.JOBTYPE_CD =b.JOBTYPE_CD                                                    ');
         Sql.add('and   a.ID =b.ID                                                                    ');
         Sql.add('and   a.ID =c.ID                                                                    ');
         Sql.EndUpdate;
         Parameters.ParamByName('ADJMT_YR1').Value := copy(DateToStr2(dtp_Adj_Dt.Date),1,4) + '%';
         Parameters.ParamByName('ADJMT_YR2').Value := copy(DateToStr2(dtp_Adj_Dt.Date),1,4) + '%';
         open ;

         first;

          If AQuery.RecordCount <=0 Then
           Begin
            showmessage('조회할 내역이 없습니다!');
            exit;
           End;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_1.RowCount:=adv_1.RowCount + 1;
              adv_1.Cells[ 0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;
              adv_1.Cells[ 1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;
              adv_1.Cells[ 2,adv_1.RowCount-2] := AQuery.Fields[2].AsString;
              adv_1.Cells[ 3,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[3].AsString))  ;
              adv_1.Cells[ 4,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[4].AsString))  ;
              adv_1.Cells[ 5,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[5].AsString))  ;
              adv_1.Cells[ 6,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[6].AsString))  ;
              adv_1.Cells[ 7,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[7].AsString))  ;
              adv_1.Cells[ 8,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[8].AsString))  ;
              adv_1.Cells[ 9,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[9].AsString))  ;
              adv_1.Cells[10,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[10].AsString))  ;
              adv_1.Cells[11,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[11].AsString))  ;
              adv_1.Cells[12,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[12].AsString))  ;
              adv_1.Cells[13,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[13].AsString))  ;
              adv_1.Cells[14,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[14].AsString))  ;
              adv_1.Cells[15,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[15].AsString))  ;
              adv_1.Cells[16,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[16].AsString))  ;
              adv_1.Cells[17,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[17].AsString))  ;
              adv_1.Cells[18,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[18].AsString))  ;
              adv_1.Cells[19,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[19].AsString))  ;
              adv_1.Cells[20,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[20].AsString))  ;
              adv_1.Cells[21,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[21].AsString))  ;
              adv_1.Cells[22,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[22].AsString))  ;
              adv_1.Cells[23,adv_1.RowCount-2] := FormatFloat('#,##0',StrToFloat(AQuery.Fields[23].AsString))  ;

              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGBYPROU.sbtn_excelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
     sGrid := adv_1;

     if Trim(sGrid.Cells[0, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

        xlsheet.Name := copy(DateToStr2(dtp_Adj_Dt.Date),1,4)+ '년 교수직 연말정산 및 1월급여 분리액 산출' ;

        xl.Visible := True;
        xlsheet.Cells[1, 1]:= copy(DateToStr2(dtp_Adj_Dt.Date),1,4) ;

        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;

        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
                if jj < 3 then
                xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii] ;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
      end;
end;

end.
