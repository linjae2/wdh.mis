unit GB201112S;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,comobj, ActiveX,
  DB, ADODB,DBTables, AdvObj, RzPanel, RzRadGrp;

type
  TGB201112T = class(TForm)
    GroupBox1: TGroupBox;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    GroupBox2: TGroupBox;
    rb_sum: TRadioButton;
    rb_mon: TRadioButton;
    Panel1: TPanel;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DTPJ1: TDateTimePicker;
    DTPJ2: TDateTimePicker;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    ed_ID: TEdit;
    AdvColumnGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    AQuery: TADOQuery;
    Panel2: TPanel;
    GroupBox5: TGroupBox;
    rb_all: TRadioButton;
    rb_jang: TRadioButton;
    rb_send: TRadioButton;
    rb_snudh: TRadioButton;
    rg_File: TRzRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bt_closeClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  function getBeForeMonth(bfMonth, sDate: string): string;

  function SEARCH_GBMOSALT(var v_from,v_to,v_ID,v_SNUDH :String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI ,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW , va_MNTR_ALW, va_HOLI_ALW,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS ,va_BNS_ALW  ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_PTM_PTMPY,va_TVAC_BON,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID ,
                                  va_NPEN_MONY  ,va_SPARE_2  ,va_SPARE_1 ,va_EMP_INS   ,va_PAY_GATAX   ,
                                  va_PAY_RES_TAX,va_OTH_D_MN2,va_EXEMPT  ,va_RETCOM_ALW,va_RETCOM_D_MN , va_INCENTIVE,
                                  va_SSN, va_SELF_DEVELOP                                                :Variant  ) :  LongInt;

  function SEARCH_GBMOSALT1(var v_from,v_to,v_ID,v_SNUDH :String ;
                           var va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC,va_JAGI ,va_PY_DT,va_PY_CD,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_MNTR_ALW ,va_HOLI_ALW,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS ,va_BNS_ALW  ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_PTM_PTMPY,va_TVAC_BON,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID ,
                                  va_NPEN_MONY  ,va_SPARE_2  ,va_SPARE_1 ,va_EMP_INS   ,va_PAY_GATAX   ,
                                  va_PAY_RES_TAX,va_OTH_D_MN2,va_EXEMPT  ,va_RETCOM_ALW,va_RETCOM_D_MN , va_INCENTIVE,
                                  va_SSN, va_SELF_DEVELOP                                                   :Variant  ) :  LongInt;


  public
    { Public declarations }
  end;

var
  GB201112T: TGB201112T;

implementation

uses mUtils,   comfunc,   GBDMT,   GASPLHT;

{$R *.dfm}

procedure TGB201112T.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB201112T := nil;
   Action := caFree;
end;

procedure Value_Insert(Query : TADOQuery; FieldNo : Integer; var data: Variant);
Var
   i : Integer;
Begin
   Query.First;
   Data := VarArrayCreate([0, Query.RecordCount], varVariant);

   i := 0;
   Repeat
      Data[i] := Query.Fields[FieldNo].AsString;
      inc(i);
      Query.Next;
   Until Query.Eof;

End;

procedure Set_Record(Sender: TStringGrid);
begin
  GB201112T.AdvColumnGrid1.ColCount := 40;
   GB201112T.AdvColumnGrid1.Cells[ 0,0] := '개인번호         ';
   GB201112T.AdvColumnGrid1.Cells[ 1,0] := '소속             ';
   GB201112T.AdvColumnGrid1.Cells[ 2,0] := '부서             ';
   GB201112T.AdvColumnGrid1.Cells[ 3,0] := '직종             ';
   GB201112T.AdvColumnGrid1.Cells[ 4,0] := '직책             ';
   GB201112T.AdvColumnGrid1.Cells[ 5,0] := '직급             ';
   GB201112T.AdvColumnGrid1.Cells[ 6,0] := '성명             ';
   GB201112T.AdvColumnGrid1.Cells[ 7,0] := '재직여부         ';
   GB201112T.AdvColumnGrid1.Cells[ 8,0] := '재직기간         ';
   GB201112T.AdvColumnGrid1.Cells[ 9,0] := '기본급           ';
   GB201112T.AdvColumnGrid1.Cells[10,0] := '직책수당         ';
   GB201112T.AdvColumnGrid1.Cells[11,0] := '장애인진료수당   ';
   GB201112T.AdvColumnGrid1.Cells[12,0] := '출납수당         ';  // 2021.05.19 김은성샘 요청....출납수당 추가...
   GB201112T.AdvColumnGrid1.Cells[13,0] := '휴일수당         ';
   GB201112T.AdvColumnGrid1.Cells[14,0] := '시간외수당       ';
   GB201112T.AdvColumnGrid1.Cells[15,0] := '가족수당         ';
   GB201112T.AdvColumnGrid1.Cells[16,0] := '성과수당         ';
   GB201112T.AdvColumnGrid1.Cells[17,0] := '상여수당         ';
   GB201112T.AdvColumnGrid1.Cells[18,0] := '기타지급         ';
   GB201112T.AdvColumnGrid1.Cells[19,0] := '여름휴가비       ';
   GB201112T.AdvColumnGrid1.Cells[20,0] := '선택적복지수당   ';
   GB201112T.AdvColumnGrid1.Cells[21,0] := '연월차수당       ';
   GB201112T.AdvColumnGrid1.Cells[22,0] := '시간제시급       ';
   GB201112T.AdvColumnGrid1.Cells[23,0] := '명절휴가비       ';
   GB201112T.AdvColumnGrid1.Cells[24,0] := '격려금           ';
   GB201112T.AdvColumnGrid1.Cells[25,0] := '자기개발비 ';
   GB201112T.AdvColumnGrid1.Cells[26,0] := '급여총액(A)      ';
   GB201112T.AdvColumnGrid1.Cells[27,0] := '계산급여총액(B)  ';
   GB201112T.AdvColumnGrid1.Cells[28,0] := '급여차액(A)-(B)  ';
   GB201112T.AdvColumnGrid1.Cells[29,0] := '국민연금     ';
   GB201112T.AdvColumnGrid1.Cells[30,0] := '건보료       ';
   GB201112T.AdvColumnGrid1.Cells[31,0] := '장기요양보험 ';
   GB201112T.AdvColumnGrid1.Cells[32,0] := '고용보험     ';
   GB201112T.AdvColumnGrid1.Cells[33,0] := '소득세       ';
   GB201112T.AdvColumnGrid1.Cells[34,0] := '주민세       ';
   GB201112T.AdvColumnGrid1.Cells[35,0] := '생휴공제     ';
   GB201112T.AdvColumnGrid1.Cells[36,0] := '비과세       ';
   GB201112T.AdvColumnGrid1.Cells[37,0] := '정산갑근세   ';
   GB201112T.AdvColumnGrid1.Cells[38,0] := '정산주민세   ';
   GB201112T.AdvColumnGrid1.Cells[39,0] := '주민등록번호 ';


end ;

procedure Set_Record1(Sender: TStringGrid);
begin
  GB201112T.AdvColumnGrid1.ColCount := 41;
   GB201112T.AdvColumnGrid1.Cells[ 0,0] := '개인번호        ';
   GB201112T.AdvColumnGrid1.Cells[ 1,0] := '소속             ';
   GB201112T.AdvColumnGrid1.Cells[ 2,0] := '부서             ';
   GB201112T.AdvColumnGrid1.Cells[ 3,0] := '직종             ';
   GB201112T.AdvColumnGrid1.Cells[ 4,0] := '직책             ';
   GB201112T.AdvColumnGrid1.Cells[ 5,0] := '직급             ';
   GB201112T.AdvColumnGrid1.Cells[ 6,0] := '성명             ';
   GB201112T.AdvColumnGrid1.Cells[ 7,0] := '재직여부         ';
   GB201112T.AdvColumnGrid1.Cells[ 8,0] := '재직기간         ';
   GB201112T.AdvColumnGrid1.Cells[ 9,0] := '급여일자         ';
   GB201112T.AdvColumnGrid1.Cells[10,0] := '기본급           ';
   GB201112T.AdvColumnGrid1.Cells[11,0] := '직책수당         ';
   GB201112T.AdvColumnGrid1.Cells[12,0] := '장애인진료수당   ';
   GB201112T.AdvColumnGrid1.Cells[13,0] := '출납수당         ';          // 2021.05.19 김은성샘 요청....출납수당 추가...
   GB201112T.AdvColumnGrid1.Cells[14,0] := '휴일수당         ';
   GB201112T.AdvColumnGrid1.Cells[15,0] := '시간외수당       ';
   GB201112T.AdvColumnGrid1.Cells[16,0] := '가족수당         ';
   GB201112T.AdvColumnGrid1.Cells[17,0] := '성과수당         ';
   GB201112T.AdvColumnGrid1.Cells[18,0] := '상여수당         ';
   GB201112T.AdvColumnGrid1.Cells[19,0] := '기타지급         ';
   GB201112T.AdvColumnGrid1.Cells[20,0] := '여름휴가비       ';
   GB201112T.AdvColumnGrid1.Cells[21,0] := '선택적복지수당   ';
   GB201112T.AdvColumnGrid1.Cells[22,0] := '연월차수당       ';
   GB201112T.AdvColumnGrid1.Cells[23,0] := '시간제시급       ';
   GB201112T.AdvColumnGrid1.Cells[24,0] := '명절휴가비       ';
   GB201112T.AdvColumnGrid1.Cells[25,0] := '격려금           ';
   GB201112T.AdvColumnGrid1.Cells[26,0] := '자기개발비       ';
   GB201112T.AdvColumnGrid1.Cells[27,0] := '급여총액(A)      ';
   GB201112T.AdvColumnGrid1.Cells[28,0] := '계산급여총액(B)  ';
   GB201112T.AdvColumnGrid1.Cells[29,0] := '급여차액(A)-(B)  ';
   GB201112T.AdvColumnGrid1.Cells[30,0] := '국민연금     ';
   GB201112T.AdvColumnGrid1.Cells[31,0] := '건보료       ';
   GB201112T.AdvColumnGrid1.Cells[32,0] := '장기요양보험 ';
   GB201112T.AdvColumnGrid1.Cells[33,0] := '고용보험     ';
   GB201112T.AdvColumnGrid1.Cells[34,0] := '소득세       ';
   GB201112T.AdvColumnGrid1.Cells[35,0] := '주민세       ';
   GB201112T.AdvColumnGrid1.Cells[36,0] := '생휴공제     ';
   GB201112T.AdvColumnGrid1.Cells[37,0] := '비과세       ';
   GB201112T.AdvColumnGrid1.Cells[38,0] := '정산갑근세   ';
   GB201112T.AdvColumnGrid1.Cells[39,0] := '정산주민세   ';
   GB201112T.AdvColumnGrid1.Cells[40,0] := '주민등록번호 ';


end ;


function TGB201112T.getBeForeMonth(bfMonth, sDate: string): string;
var
    wADOQuery: TADOQuery;
    iResult, Calc_Month: string;
begin
    iResult := '';
    Calc_Month := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT (VARCHAR(6),DATEADD(MM,' + bfMonth + ',CONVERT(DATETIME, ' + '''' + Trim(sDate) +
            ''')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

procedure Value_Inserts(Query : TQuery; FieldNo : Integer; var data: Variant);
Var
   i : Integer;
Begin
   Query.First;
   Data := VarArrayCreate([0, Query.RecordCount], varVariant);

   i := 0;
   Repeat
      Data[i] := Query.Fields[FieldNo].AsString;
      inc(i);
      Query.Next;
   Until Query.Eof;
End;


procedure TGB201112T.FormShow(Sender: TObject);
var
last_day :string;
begin
    GBDMS.CDSet_Sysdate.Active := True;
 //1.조회하는 시점의 월의 첫날   예를들면 2011.11.29 조회하면 2011.11에 첫날인 01을 더해 2011.11.01
     DTPJ1.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] +GBDMS.CDSet_Sysdate.FieldValues['SYS_M']+ '01');
 //2.조회하는 시점의 월의 다음달 예를들면 2011.11.29 조회하면 2011.11에 다음달인  01을 더하고 첫날 01을 더해  2011.12.01
     last_day := getBeForeMonth('+1',GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] +GBDMS.CDSet_Sysdate.FieldValues['SYS_M']+GBDMS.CDSet_Sysdate.FieldValues['SYS_D'])+'01';
 //3.2번에서 바꾼 날짜에서 하루를 빼면 조회하는 달의 마지막 날이된다.
     DTPJ2.Date := StrToDate2(last_day)-1;
    GBDMS.CDSet_Sysdate.Active := False;

//    if (s_Userid = '2009073') then
//    if (s_Userid = '2015114') then     //2015.07.16
    if (s_Userid = '2015114') or (s_Userid = '2017147') then       //2016.02.22
      Panel2.Visible :=true
    else
      Panel2.Visible :=false;

end;

procedure TGB201112T.bt_closeClick(Sender: TObject);
begin
 close;
end;

procedure TGB201112T.bt_excelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
   i_fromdate,i_todate :string ;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
    i_fromdate := formatdatetime('yyyy/mm/dd', DTPJ1.Date)  ;
    i_todate   := formatdatetime('yyyy/mm/dd', DTPJ2.Date)  ;

      sGrid := AdvColumnGrid1 ;

     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

           xlsheet.Name := '급여내역'+ i_fromdate +' ~ '+  i_todate;

        xl.Visible := True;

      //xlsheet.Cells[1, 7]:= '기간 :'+ i_fromdate +' ~ '+  i_todate;
      xlsheet.Cells[1, 60]:= '출력시간:' ;
      xlsheet.Cells[1, 61]:= formatdatetime('yyyy/mm/dd hh:mm', Now());

        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
                if (jj>=1) and (jj < 2) then
               xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii] ;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
       // xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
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

procedure TGB201112T.bt_searchClick(Sender: TObject);
var
v_from, v_to,v_ID,v_SNUDH :string;
i,rows,k : longint;
i_NPEN_MONY ,i_CAREINS_MN, i_EMP_INS1, i_COM_INS : integer;
va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI ,
va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_HOLI_ALW,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS  ,   va_BNS_ALW    ,
va_MNTR_ALW,     // 2021.05.19 김은성샘 요청....출납수당 추가...
va_SPC_BNS  ,va_NPEN_DCSN,va_PTM_PTMPY,va_TVAC_BON,va_OTHER_PY2,va_STVAC_BON ,va_PY_T_SUM,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM   ,va_PY_DT  ,va_PY_CD,va_ID,
va_NPEN_MONY,va_SPARE_2  ,va_SPARE_1 ,va_EMP_INS   ,va_PAY_GATAX   ,
va_PAY_RES_TAX,va_OTH_D_MN2,va_EXEMPT  ,va_RETCOM_ALW,va_RETCOM_D_MN ,va_INCENTIVE,
va_SSN, va_SELF_DEVELOP    :Variant ;

begin
 pl_Wait2.Visible := True;
 Application.ProcessMessages;
 sysDelay(1);
 
 //AdvColumnGrid1.row:=0;
 AdvColumnGrid1.ClearNormalCells;
 AdvColumnGrid1.RowCount:=1;

//기간
 v_from  :=  DateToStr2(DTPJ1.Date) ;
 v_to    :=  DateToStr2(DTPJ2.Date) ;

 if trim(ed_ID.Text) <> '' then
    v_ID  :=trim(ed_ID.Text)
 else
    v_ID  := 'N';

 if rb_all.Checked = true then         //전직원
    v_SNUDH  := '1'
 else if rb_jang.Checked = true then   //파견직 제외
    v_SNUDH  := '2'
 else if rb_send.Checked = true then   //파견직만
    v_SNUDH  := '3'
 else if rb_snudh.Checked = true then   //파견직 급여중 서울대병원 급여
    v_SNUDH  := '4' ;

//1.기간전체합산 -start

 IF rb_sum.Checked = True THEN
  BEGIN
     Set_Record(AdvColumnGrid1);
      Rows := SEARCH_GBMOSALT(v_from           ,
                              v_to             ,
                              v_ID             ,
                              v_SNUDH          ,
                              va_DEPT_NM       ,
                              va_COST_NM       ,
                              va_JOB_NM        ,
                              va_DUTY_NM       ,
                              va_POSK_NM       ,
                              va_NM            ,
                              va_JAJIC         ,
                              va_JAGI          ,
                              va_PYMT_BON      ,
                              va_DUTY_ALW      ,
                              va_OTH5_ALW      ,
                              va_MNTR_ALW      ,   // 2021.05.19 김은성샘 요청....출납수당 추가...
                              va_HOLI_ALW      ,
                              va_OT_ALW        ,
                              va_FAMLY_ALW     ,
                              va_BNS           ,
                              va_BNS_ALW       ,
                              va_OTHER_PY2     ,
                              va_STVAC_BON     ,
                              va_SPC_BNS       ,
                              va_NPEN_DCSN     ,
                              va_PTM_PTMPY     ,
                              va_TVAC_BON      ,
                              va_PY_T_SUM      ,
                              va_CA_PY_T_SUM   ,
                              va_MIN_PY_T_SUM  ,
                              va_ID            ,
                              va_NPEN_MONY     ,
                              va_SPARE_2       ,
                              va_SPARE_1       ,
                              va_EMP_INS       ,
                              va_PAY_GATAX     ,
                              va_PAY_RES_TAX   ,
                              va_OTH_D_MN2     ,
                              va_EXEMPT        ,
                              va_RETCOM_ALW    ,
                              va_RETCOM_D_MN   ,
                              va_INCENTIVE     ,
                              va_SSN           ,
                              va_SELF_DEVELOP  );

        if Rows = 0 then
          begin
            showmessage('자료가 없습니다');
            AdvColumnGrid1.row:=0;
            AdvColumnGrid1.ClearNormalCells;
            AdvColumnGrid1.RowCount:=1;
          end
        else if Rows > 0 then
          begin
           AdvColumnGrid1.RowCount := rows + 1;
           k:=1;
           BEGIN
            for i := 0 to rows - 1 do begin
            AdvColumnGrid1.Cells[ 0, i + 1] := va_ID[i]      ;//IntToStr(k)   ;
            AdvColumnGrid1.Cells[ 1, i + 1] := va_DEPT_NM[i] ;
            AdvColumnGrid1.Cells[ 2, i + 1] := va_COST_NM[i] ;
            AdvColumnGrid1.Cells[ 3, i + 1] := va_JOB_NM[i]  ;
            AdvColumnGrid1.Cells[ 4, i + 1] := va_DUTY_NM[i] ;
            AdvColumnGrid1.Cells[ 5, i + 1] := va_POSK_NM[i] ;
            AdvColumnGrid1.Cells[ 6, i + 1] := va_NM[i]      ;
            AdvColumnGrid1.Cells[ 7, i + 1] := va_JAJIC[i]   ;
            AdvColumnGrid1.Cells[ 8, i + 1] := va_JAGI[i]    ;
            AdvColumnGrid1.Cells[ 9, i + 1] :=FormatFloat('#,#0', va_PYMT_BON[i]     ); // 기본급
            AdvColumnGrid1.Cells[10, i + 1] :=FormatFloat('#,#0', va_DUTY_ALW[i]     ); // 직제수당
            AdvColumnGrid1.Cells[11, i + 1] :=FormatFloat('#,#0', va_OTH5_ALW[i]     ); // 장애인진료수당
            AdvColumnGrid1.Cells[12, i + 1] :=FormatFloat('#,#0', va_MNTR_ALW[i]     ); // 2021.05.19 김은성샘 요청....출납수당 추가...
            AdvColumnGrid1.Cells[13, i + 1] :=FormatFloat('#,#0', va_HOLI_ALW[i]     ); // 휴일수당
            AdvColumnGrid1.Cells[14, i + 1] :=FormatFloat('#,#0', va_OT_ALW[i]       ); // 시간외수당
            AdvColumnGrid1.Cells[15, i + 1] :=FormatFloat('#,#0', va_FAMLY_ALW[i]    ); // 가족수당
            AdvColumnGrid1.Cells[16, i + 1] :=FormatFloat('#,#0', va_BNS[i]          ); // 성과수당
            AdvColumnGrid1.Cells[17, i + 1] :=FormatFloat('#,#0', va_BNS_ALW[i]          ); // 상여수당
            AdvColumnGrid1.Cells[18, i + 1] :=FormatFloat('#,#0', va_OTHER_PY2[i]    ); // 기타지급
            AdvColumnGrid1.Cells[19, i + 1] :=FormatFloat('#,#0', va_STVAC_BON[i]    ); // 여름휴가비
            AdvColumnGrid1.Cells[20, i + 1] :=FormatFloat('#,#0', va_SPC_BNS[i]      ); // 선택적복지수당
            AdvColumnGrid1.Cells[21, i + 1] :=FormatFloat('#,#0', va_NPEN_DCSN[i]    ); // 연월차수당
            AdvColumnGrid1.Cells[22, i + 1] :=FormatFloat('#,#0', va_PTM_PTMPY[i]    ); // 시간제시급
            AdvColumnGrid1.Cells[23, i + 1] :=FormatFloat('#,#0', va_TVAC_BON[i]     ); // 명절휴가비
            AdvColumnGrid1.Cells[24, i + 1] :=FormatFloat('#,#0',va_INCENTIVE[i]     );    // 격려금(2020.01.13 오성진쌤요청)
            AdvColumnGrid1.Cells[25, i + 1] :=FormatFloat('#,#0',va_SELF_DEVELOP[i]  );    // 자기개발비(2023.11. 김수민쌤 요청)

            AdvColumnGrid1.Cells[26, i + 1] :=FormatFloat('#,#0', va_PY_T_SUM[i]     ); // 급여총액
            AdvColumnGrid1.Cells[27, i + 1] :=FormatFloat('#,#0', va_CA_PY_T_SUM[i]  );
            AdvColumnGrid1.Cells[28, i + 1] :=FormatFloat('#,#0', va_MIN_PY_T_SUM[i] );
            AdvColumnGrid1.Cells[29, i + 1] :=FormatFloat('#,#0',va_NPEN_MONY[i]     );    // 국민연금
            AdvColumnGrid1.Cells[30, i + 1] :=FormatFloat('#,#0',va_SPARE_2[i]       );    // 건보료
            AdvColumnGrid1.Cells[31, i + 1] :=FormatFloat('#,#0',va_SPARE_1[i]       );    // 장기요양보험
            AdvColumnGrid1.Cells[32, i + 1] :=FormatFloat('#,#0',va_EMP_INS[i]       );    // 고용보험
            AdvColumnGrid1.Cells[33, i + 1] :=FormatFloat('#,#0',va_PAY_GATAX[i]     );    // 소득세
            AdvColumnGrid1.Cells[34, i + 1] :=FormatFloat('#,#0',va_PAY_RES_TAX[i]   );    // 주민세
            AdvColumnGrid1.Cells[35, i + 1] :=FormatFloat('#,#0',va_OTH_D_MN2[i]     );    // 생휴공제
            AdvColumnGrid1.Cells[36, i + 1] :=FormatFloat('#,#0',va_EXEMPT[i]        );    // 비과세
            AdvColumnGrid1.Cells[37, i + 1] :=FormatFloat('#,#0',va_RETCOM_ALW[i]    );    // 정산갑근세
            AdvColumnGrid1.Cells[38, i + 1] :=FormatFloat('#,#0',va_RETCOM_D_MN[i]   );    // 정산주민세
            AdvColumnGrid1.Cells[39, i + 1] :=va_SSN[i]                           ;     // 주민등록번호



            Inc(k);
            end;
           END;
        end;
  END
  ELSE IF rb_mon.Checked = True THEN
  BEGIN
     Set_Record1(AdvColumnGrid1);
      Rows := SEARCH_GBMOSALT1(v_from          ,
                              v_to             ,
                              v_ID             ,
                              v_SNUDH          ,
                              va_DEPT_NM       ,
                              va_COST_NM       ,
                              va_JOB_NM        ,
                              va_DUTY_NM       ,
                              va_POSK_NM       ,
                              va_NM            ,
                              va_JAJIC         ,
                              va_JAGI          ,
                              va_PY_DT         ,
                              va_PY_CD         ,
                              va_PYMT_BON      ,
                              va_DUTY_ALW      ,
                              va_OTH5_ALW      ,
                              va_MNTR_ALW      ,   // 2021.05.19 김은성샘 요청....출납수당 추가...
                              va_HOLI_ALW      ,
                              va_OT_ALW        ,
                              va_FAMLY_ALW     ,
                              va_BNS           ,
                              va_BNS_ALW       ,
                              va_OTHER_PY2     ,
                              va_STVAC_BON     ,
                              va_SPC_BNS       ,
                              va_NPEN_DCSN     ,
                              va_PTM_PTMPY     ,
                              va_TVAC_BON      ,
                              va_PY_T_SUM      ,
                              va_CA_PY_T_SUM   ,
                              va_MIN_PY_T_SUM  ,
                              va_ID            ,
                              va_NPEN_MONY     ,
                              va_SPARE_2       ,
                              va_SPARE_1       ,
                              va_EMP_INS       ,
                              va_PAY_GATAX     ,
                              va_PAY_RES_TAX   ,
                              va_OTH_D_MN2     ,
                              va_EXEMPT        ,
                              va_RETCOM_ALW    ,
                              va_RETCOM_D_MN   ,
                              va_INCENTIVE     ,
                              va_SSN           ,
                              va_SELF_DEVELOP  );



        if Rows = 0 then
          begin
            showmessage('자료가 없습니다');
            AdvColumnGrid1.row:=0;
            AdvColumnGrid1.ClearNormalCells;
            AdvColumnGrid1.RowCount:=1;
          end
        else if Rows > 0 then
          begin
           AdvColumnGrid1.RowCount := rows + 1;
           k:=1;
           BEGIN
            for i := 0 to rows - 1 do begin
            AdvColumnGrid1.Cells[ 0, i + 1] := va_ID[i]      ;//IntToStr(k)   ;
            AdvColumnGrid1.Cells[ 1, i + 1] := va_DEPT_NM[i] ;
            AdvColumnGrid1.Cells[ 2, i + 1] := va_COST_NM[i] ;
            AdvColumnGrid1.Cells[ 3, i + 1] := va_JOB_NM[i]  ;
            AdvColumnGrid1.Cells[ 4, i + 1] := va_DUTY_NM[i] ;
            AdvColumnGrid1.Cells[ 5, i + 1] := va_POSK_NM[i] ;
            AdvColumnGrid1.Cells[ 6, i + 1] := va_NM[i]      ;
            AdvColumnGrid1.Cells[ 7, i + 1] := va_JAJIC[i]   ;
            AdvColumnGrid1.Cells[ 8, i + 1] := va_JAGI[i]    ;
            AdvColumnGrid1.Cells[ 9, i + 1] := va_PY_DT[i]   ;
            AdvColumnGrid1.Cells[10, i + 1] := FormatFloat('#,#0', va_PYMT_BON[i]     );     // 기본급
            AdvColumnGrid1.Cells[11, i + 1] := FormatFloat('#,#0', va_DUTY_ALW[i]     );     // 직제수당
            AdvColumnGrid1.Cells[12, i + 1] := FormatFloat('#,#0', va_OTH5_ALW[i]     );     // 장애인진료수당
            AdvColumnGrid1.Cells[13, i + 1] := FormatFloat('#,#0', va_MNTR_ALW[i]     );     // 2021.05.19 김은성샘 요청....출납수당 추가...
            AdvColumnGrid1.Cells[14, i + 1] := FormatFloat('#,#0', va_HOLI_ALW[i]     );     // 휴일수당
            AdvColumnGrid1.Cells[15, i + 1] := FormatFloat('#,#0', va_OT_ALW[i]       );     // 시간외수당
            AdvColumnGrid1.Cells[16, i + 1] := FormatFloat('#,#0', va_FAMLY_ALW[i]    );     // 가족수당
            AdvColumnGrid1.Cells[17, i + 1] := FormatFloat('#,#0', va_BNS[i]          );     // 성과수당
            AdvColumnGrid1.Cells[18, i + 1] := FormatFloat('#,#0', va_BNS_ALW[i]          );     // 상여수당
            AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0', va_OTHER_PY2[i]    );     // 기타지급
            AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0', va_STVAC_BON[i]    );     // 여름휴가비
            AdvColumnGrid1.Cells[21, i + 1] := FormatFloat('#,#0', va_SPC_BNS[i]      );     // 선택적복지수당
            AdvColumnGrid1.Cells[22, i + 1] := FormatFloat('#,#0', va_NPEN_DCSN[i]    );     // 연월차수당
            AdvColumnGrid1.Cells[23, i + 1] := FormatFloat('#,#0', va_PTM_PTMPY[i]    );     // 시간제시급
            AdvColumnGrid1.Cells[24, i + 1] := FormatFloat('#,#0', va_TVAC_BON[i]     );     // 명절휴가비
            AdvColumnGrid1.Cells[25, i + 1] := FormatFloat('#,#0',va_INCENTIVE[i]     );    // 격려금(2020.01.13 오성진쌤요청)
            AdvColumnGrid1.Cells[26, i + 1] := FormatFloat('#,#0',va_SELF_DEVELOP[i]  );    // 자기개발비(2023.11. 김수민쌤요청)

            AdvColumnGrid1.Cells[27, i + 1] := FormatFloat('#,#0', va_PY_T_SUM[i]     );     // 급여총액
            AdvColumnGrid1.Cells[28, i + 1] := FormatFloat('#,#0', va_CA_PY_T_SUM[i]  );
            AdvColumnGrid1.Cells[29, i + 1] := FormatFloat('#,#0', va_MIN_PY_T_SUM[i] );
            AdvColumnGrid1.Cells[30, i + 1] := FormatFloat('#,#0',va_NPEN_MONY[i]     );    // 국민연금
            AdvColumnGrid1.Cells[31, i + 1] := FormatFloat('#,#0',va_SPARE_2[i]       );    // 건보료
            AdvColumnGrid1.Cells[32, i + 1] := FormatFloat('#,#0',va_SPARE_1[i]       );    // 장기요양보험
            AdvColumnGrid1.Cells[33, i + 1] := FormatFloat('#,#0',va_EMP_INS[i]       );    // 고용보험
            AdvColumnGrid1.Cells[34, i + 1] := FormatFloat('#,#0',va_PAY_GATAX[i]     );    // 소득세
            AdvColumnGrid1.Cells[35, i + 1] := FormatFloat('#,#0',va_PAY_RES_TAX[i]   );    // 주민세
            AdvColumnGrid1.Cells[36, i + 1] := FormatFloat('#,#0',va_OTH_D_MN2[i]     );    // 생휴공제
            AdvColumnGrid1.Cells[37, i + 1] := FormatFloat('#,#0',va_EXEMPT[i]        );    // 비과세
            AdvColumnGrid1.Cells[38, i + 1] := FormatFloat('#,#0',va_RETCOM_ALW[i]    );    // 정산갑근세
            AdvColumnGrid1.Cells[39, i + 1] := FormatFloat('#,#0',va_RETCOM_D_MN[i]   );    // 정산주민세
            AdvColumnGrid1.Cells[40, i + 1] := va_SSN[i]                           ;     // 주민등록번호


            Inc(k);
            end;
           END;
        end;
  END;

  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault; //모래시계끝
end;

function TGB201112T.SEARCH_GBMOSALT(var v_from,v_to,v_ID,v_SNUDH :String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI ,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_MNTR_ALW ,va_HOLI_ALW,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS ,va_BNS_ALW  ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_PTM_PTMPY,va_TVAC_BON,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID,
                                  va_NPEN_MONY  ,va_SPARE_2  ,va_SPARE_1 ,va_EMP_INS   ,va_PAY_GATAX   ,
                                  va_PAY_RES_TAX,va_OTH_D_MN2,va_EXEMPT  ,va_RETCOM_ALW,va_RETCOM_D_MN , va_INCENTIVE,
                                  va_SSN , va_SELF_DEVELOP                                             :Variant  ) :  LongInt;

begin


//1.기간전체합산
   { With GBDMS.Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add('/*2011.01~2013.03월별급여 -2014.03.25*/     ');
          SQl.Add('select  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM  ');
          SQl.Add('       ,Y.NM      ,Y.JAJIC   ,Y.JAGI    ');
          SQl.Add('       ,SUM(Y.PYMT_BON )    PYMT_BON    ');
          SQl.Add('       ,SUM(Y.DUTY_ALW   )  DUTY_ALW    ');
          SQl.Add('       ,SUM(Y.OTH5_ALW)     OTH5_ALW    ');
          SQl.Add('       ,SUM(Y.HOLI_ALW   )  HOLI_ALW    ');
          SQl.Add('       ,SUM(Y.OT_ALW     )  OT_ALW      ');
          SQl.Add('       ,SUM(Y.FAMLY_ALW )   FAMLY_ALW   ');
          SQl.Add('       ,SUM(Y.BNS )         BNS         ');
          SQl.Add('       ,SUM(Y.OTHER_PY2 )   OTHER_PY2   ');
          SQl.Add('       ,SUM(Y.STVAC_BON )   STVAC_BON   ');
          SQl.Add('       ,SUM(Y.SPC_BNS )     SPC_BNS     ');
          SQl.Add('       ,SUM(Y.NPEN_DCSN )   NPEN_DCSN   ');
          SQl.Add('       ,SUM(Y.PTM_PTMPY )   PTM_PTMPY   ');
          SQl.Add('       ,SUM(Y.TVAC_BON )    TVAC_BON    ');
          SQl.Add('       ,SUM(Y.PY_T_SUM )    PY_T_SUM    ');
          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON) CA_PY_T_SUM                         ');
          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON++Y.OTHER_PY2+Y.STVAC_BON) ) MIN_PY_T_SUM       ');
          SQl.Add('       ,Y.ID     ');
          SQl.Add('from (                                                                                                                                                                                         ');
         IF  ( v_SNUDH  = '1') OR  ( v_SNUDH  = '2')  THEN //전직원이거나 파견직 제외일때
         BEGIN
          SQl.Add('/*1.파견직 제외 장치병원직원 급여내역 -start*/                                                               ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                                                     ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                                                     ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                                                      ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                                     ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                                     ');
          SQl.Add('       , X.NM                    NM                                                                          ');
          SQl.Add('       , X.ID                    ID                                                                          ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC    ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+     ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급*/              ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당*/            ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/      ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당 */           ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당*/          ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당*/            ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당*/            ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급*/            ');
          SQl.Add('       ,SUM(X.STVAC_BON )   STVAC_BON  /*여름휴가비*/          ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/      ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/          ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY  /*시간제시급*/          ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비*/          ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/            ');
          SQl.Add(' From (                                                        ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD        ');
          SQl.Add('      ,A.PY_DT                                                 ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                   ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                  ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0)+isnull(A.LTERM_ALW,0))    PYMT_BON    /*기본월액*/ ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/               ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/         ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/               ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/             ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/               ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                 /*성과수당*/               ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2           /*기타지급*/               ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON          /*여름휴가비*/             ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS   /*선택적복지수당*/');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/   ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                 ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                          ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                          ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                        ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                                ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                         ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                           ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;

          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT , isnull(B.OLD_ID,''XX'')');
          SQl.Add(' ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B          ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                           ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                               ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                 ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                 ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                 ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                 ');
          SQl.Add('AND    X.ID = A.ID                                                                          ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                 ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                          ');
          SQl.Add('AND    substring(X.OLD_ID,1,1) <> ''D''                                                     ');
          SQl.Add('Group By  X.NM ,X.ID , A.IN_DTE,A.RET_DTE  /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */               ');
          SQl.Add('/*1.파견직 제외 장치병원직원 급여내역 -end*/                                                ');
         END ;

         IF  ( v_SNUDH  = '1') THEN
         BEGIN
          SQl.Add('union all                                            ');
         END;

         IF  ( v_SNUDH  = '1') OR  ( v_SNUDH  = '3')  THEN  //전직원, 파견직만
         BEGIN
          SQl.Add('/*2.파견직급여 장치발생본 25일,성과수당등등-start*/  ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM             ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM             ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM              ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM             ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM             ');
          SQl.Add('       , X.NM                    NM                  ');
          SQl.Add('       , X.ID                    ID                  ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC     ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+      ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI  ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급*/             ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당*/           ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/     ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당 */          ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당*/         ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당*/           ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당*/           ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급*/           ');
          SQl.Add('       ,SUM(X.STVAC_BON)    STVAC_BON  /*여름휴가비*/         ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/     ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/         ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY  /*시간제시급*/         ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비*/         ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/           ');
          SQl.Add(' From (                                                       ');
          SQl.Add('SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD        ');
          SQl.Add('      ,A.PY_DT                                                ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                  ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON            /*기본월액*/       ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/       ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/ ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/       ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/     ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/       ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                 /*성과수당*/       ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2           /*기타지급*/       ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON          /*여름휴가비*/     ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS    /*선택적복지수당*/');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/    ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/ ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                          ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                          ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                        ');
          SQl.Add('  WHERE A.ID   = B.ID                                                 ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                         ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                           ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('    AND substring(B.OLD_ID,1,1) = ''D''                               ');
          SQl.Add('    AND isnull(A.SEND_GB,'''') <> ''Y''                               ');
          SQl.Add('   GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT , isnull(B.OLD_ID,''XX'') ');
          SQl.Add('  ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B           ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD     ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD         ');
          SQl.Add('AND    Z.CODEGUBN = ''005''           ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD           ');
          SQl.Add('AND    P.CODEGUBN = ''007''           ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD          ');
          SQl.Add('AND    O.CODEGUBN = ''008''           ');
          SQl.Add('AND    X.ID = A.ID                    ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD           ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''    ');
          SQl.Add('AND    substring(X.OLD_ID,1,1) = ''D''  ');
          SQl.Add('Group By  X.NM  , X.ID, A.IN_DTE,A.RET_DTE   /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */          ');
          SQl.Add('/*2.파견직급여 장치발생본 25일,성과수당등등-end*/                                             ');
          SQl.Add('union all                                                                                     ');
         END;

         IF  ( v_SNUDH  = '1') OR  ( v_SNUDH  = '3') OR ( v_SNUDH  = '4')  THEN  //전직원,파견직 , 파견직 급여중 서울대병원 급여
         BEGIN
          SQl.Add('/*3.파견직급여 서울대발생본 기본급에 각종수당이 더해져있다고 간주(연월차만 제외)-start*/      ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                                      ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                                      ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                                       ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                      ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                      ');
          SQl.Add('       , X.NM                    NM                                                           ');
          SQl.Add('       , X.ID                    ID                                                           ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC    ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+     ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI ');
          SQl.Add('       ,SUM(PY_T_SUM -NPEN_DCSN- OTHER_PY2-STVAC_BON)    PYMT_BON   /*기본급*/                               ');
          SQl.Add('       ,0  DUTY_ALW   /*직제수당*/                                                                           ');
          SQl.Add('       ,0  OTH5_ALW   /*장애인진료수당*/                                                                     ');
          SQl.Add('       ,0  HOLI_ALW   /*휴일수당 */                                                                          ');
          SQl.Add('       ,0  OT_ALW     /*시간외수당*/                                                                         ');
          SQl.Add('       ,0  FAMLY_ALW  /*가족수당*/                                                                           ');
          SQl.Add('       ,0  BNS        /*성과수당*/                                                                           ');
          SQl.Add('       ,SUM(OTHER_PY2 )  OTHER_PY2  /*기타지급*/                                                             ');
          SQl.Add('       ,SUM(STVAC_BON )   STVAC_BON  /*여름휴가비*/                                                          ');
          SQl.Add('       ,0  SPC_BNS    /*선택적복지수당*/                                                                     ');
          SQl.Add('       ,SUM(NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/                                                          ');
          SQl.Add('       ,0  PTM_PTMPY  /*시간제시급*/                                                                         ');
          SQl.Add('       ,0  TVAC_BON   /*명절휴가비*/                                                                         ');
          SQl.Add('       ,SUM(PY_T_SUM )  PY_T_SUM   /*급여총액*/                                                              ');
          SQl.Add(' From (                                                                                                      ');
          SQl.Add('SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                                                       ');
          SQl.Add('      ,A.PY_DT                                                                                               ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                                                                 ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                                                               ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON            /*기본월액*/                                         ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                                   ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                                       ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                /*성과수당*/                                          ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2          /*기타지급*/                                          ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON         /*여름휴가비*/                                        ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS            /*선택적복지수당*/              ');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/                          ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                                        ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                                                 ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                                                 ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                                               ');
          SQl.Add('  WHERE A.ID   = B.ID                                                                                        ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                                                ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                                                  ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('    AND substring(B.OLD_ID,1,1) = ''D''                                                                      ');
          SQl.Add('    AND isnull(A.SEND_GB,'''') = ''Y''                                                                       ');
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT , isnull(B.OLD_ID,''XX'')                 ');
          SQl.Add('  ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B                          ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                                            ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                                                ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                                  ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                                  ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                                  ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                                 ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                                  ');
          SQl.Add('AND    X.ID = A.ID                                                                                           ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                                  ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                                           ');
          SQl.Add('AND    substring(X.OLD_ID,1,1) = ''D''                                                                       ');
          SQl.Add('Group By  X.NM  , X.ID, A.IN_DTE,A.RET_DTE  /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */                          ');
          SQl.Add('/*3.파견직급여 서울대발생본 기본급에 각종수당이 더해져있다고 간주(연월차만 제외)-end*/                       ');
       END;
          SQl.Add(')  Y                                                                                        ');
          SQl.Add('group by  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM     ');
          SQl.Add('         ,Y.NM      ,Y.JAJIC   ,Y.JAGI   ,Y.ID                     ');
          SQl.Add('order by Y.DEPT_NM                                                 ');
   }

         With GBDMS.Query Do Begin
          Close;
          SQL.Clear;
          SQl.Add('select  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM      ');
          SQl.Add('       ,Y.NM      ,Y.JAJIC   ,Y.JAGI                              ');
          SQl.Add('       ,SUM(Y.PYMT_BON )    PYMT_BON                              ');
          SQl.Add('       ,SUM(Y.DUTY_ALW   )  DUTY_ALW                              ');
          SQl.Add('       ,SUM(Y.OTH5_ALW)     OTH5_ALW                              ');
          SQl.Add('       ,SUM(Y.MNTR_ALW)     MNTR_ALW                              ');  // 2021.05.19 김은성샘 요청....출납수당 추가...
          SQl.Add('       ,SUM(Y.HOLI_ALW   )  HOLI_ALW                              ');
          SQl.Add('       ,SUM(Y.OT_ALW     )  OT_ALW                                ');
          SQl.Add('       ,SUM(Y.FAMLY_ALW )   FAMLY_ALW                             ');
          SQl.Add('       ,SUM(Y.BNS )         BNS                                   ');
          SQl.Add('       ,SUM(Y.OTHER_PY2 )   OTHER_PY2                             ');
          SQl.Add('       ,SUM(Y.STVAC_BON )   STVAC_BON                             ');
          SQl.Add('       ,SUM(Y.SPC_BNS )     SPC_BNS                               ');
          SQl.Add('       ,SUM(Y.NPEN_DCSN )   NPEN_DCSN                             ');
          SQl.Add('       ,SUM(Y.PTM_PTMPY )   PTM_PTMPY                             ');
          SQl.Add('       ,SUM(Y.TVAC_BON )    TVAC_BON                              ');
          SQl.Add('       ,SUM(Y.PY_T_SUM )    PY_T_SUM                              ');
//          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON +Y.INCENTIVE) CA_PY_T_SUM                      ');
//          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON+Y.INCENTIVE) ) MIN_PY_T_SUM    ');
          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.MNTR_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON +Y.INCENTIVE +Y.SELF_DEVELOP+Y.BNS_ALW) CA_PY_T_SUM                    ');  // 2021.05.19 김은성샘 요청....출납수당 추가...  //2024.04.29 자기개발비 + 상여수당 추가
          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.MNTR_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON+Y.INCENTIVE +Y.SELF_DEVELOP+Y.BNS_ALW) ) MIN_PY_T_SUM    ');  // 2021.05.19 김은성샘 요청....출납수당 추가...  //2024.04.29 자기개발비 + 상여수당 추가
          SQl.Add('       ,Y.ID                                                            ');
          SQl.Add('       ,SUM(Y.NPEN_MONY)   NPEN_MONY                            /*국민연금    */  ');
          SQl.Add('       ,SUM(Y.SPARE_2)     SPARE_2                              /*건보료      */  ');
          SQl.Add('       ,SUM(Y.SPARE_1)     SPARE_1                              /*장기요양보험*/  ');
          SQl.Add('       ,SUM(Y.EMP_INS)     EMP_INS                              /*고용보험    */  ');
          SQl.Add('       ,SUM(Y.PAY_GATAX)   PAY_GATAX                            /*소득세      */  ');
          SQl.Add('       ,SUM(Y.PAY_RES_TAX) PAY_RES_TAX                          /*주민세      */  ');
          SQl.Add('       ,SUM(Y.OTH_D_MN2)   OTH_D_MN2                            /*생휴공제    */  ');
          SQl.Add('       ,SUM(Y.EXEMPT)      EXEMPT                               /*비과세      */  ');
          SQl.Add('       ,SUM(Y.RETCOM_ALW)  RETCOM_ALW                           /*정산갑근세  */  ');
          SQl.Add('       ,SUM(Y.RETCOM_D_MN) RETCOM_D_MN                          /*정산주민세  */  ');
          SQl.Add('       ,SUM(Y.INCENTIVE)   INCENTIVE                            /*격려금(2020.01.13 오성진쌤요청)  */  ');
          SQl.Add('       , Y.SSN                                                            ');
          SQl.Add('       ,SUM(Y.SELF_DEVELOP) SELF_DEVELOP                        /*자기개발비(2023.11 김수민쌤요청)  */  ');
          SQl.Add('       ,SUM(Y.BNS_ALW )     BNS_ALW                              /*상여수당*/     ');
          SQl.Add('from (                                                                            ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                          ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                          ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                           ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                                       ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                                       ');
          SQl.Add('       , X.NM                    NM                                                                            ');
          SQl.Add('       , X.ID                    ID                                                                            ');
          SQl.Add('       , X.SSN                   SSN                                                                           ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC      ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+       ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI   ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급*/                                                              ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당*/                                                            ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/                                                      ');
          SQl.Add('       ,SUM(X.MNTR_ALW)     MNTR_ALW   /*출납수당*/                                                            ');  // 2021.05.19 김은성샘 요청....출납수당 추가...
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당 */                                                           ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당*/                                                          ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당*/                                                            ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당*/                                                            ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급*/                                                            ');
          SQl.Add('       ,SUM(X.STVAC_BON )   STVAC_BON  /*여름휴가비*/                                                          ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/                                                      ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/                                                          ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY  /*시간제시급*/                                                          ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비*/                                                          ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/                                                            ');
          SQl.Add('       ,SUM(X.NPEN_MONY)   NPEN_MONY                            /*국민연금    */                               ');
          SQl.Add('       ,SUM(X.SPARE_2)     SPARE_2                              /*건보료      */                               ');
          SQl.Add('       ,SUM(X.SPARE_1)     SPARE_1                              /*장기요양보험*/                               ');
          SQl.Add('       ,SUM(X.EMP_INS)     EMP_INS                              /*고용보험    */                               ');
          SQl.Add('       ,SUM(X.PAY_GATAX)   PAY_GATAX                            /*소득세      */                               ');
          SQl.Add('       ,SUM(X.PAY_RES_TAX) PAY_RES_TAX                          /*주민세      */                               ');
          SQl.Add('       ,SUM(X.OTH_D_MN2)   OTH_D_MN2                            /*생휴공제    */                               ');
          SQl.Add('       ,SUM(X.EXEMPT)      EXEMPT                               /*비과세      */                               ');
          SQl.Add('       ,SUM(X.RETCOM_ALW)  RETCOM_ALW                           /*정산갑근세  */                               ');
          SQl.Add('       ,SUM(X.RETCOM_D_MN) RETCOM_D_MN                          /*정산주민세  */                               ');
          SQl.Add('       ,SUM(X.INCENTIVE)   INCENTIVE                            /*격려금(2020.01.13 오성진쌤요청)  */          ');
          SQl.Add('       ,SUM(X.SELF_DEVELOP) SELF_DEVELOP                        /*자기개발비(2023.11 김수민쌤요청)  */  ');
          SQl.Add('       ,SUM(X.BNS_ALW )     BNS_ALW                              /*상여수당*/     ');
          SQl.Add(' From (                                                                                                        ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                                                        ');
          SQl.Add('      ,A.PY_DT ,B.SSN                                                                                          ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                                                                   ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                                                                 ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0)+isnull(A.LTERM_ALW,0))    PYMT_BON    /*기본월액*/                             ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                                     ');
          SQl.Add('      ,SUM(isnull(A.MNTR_ALW,0))    MNTR_ALW            /*출납수당*/                                           ');  // 2021.05.19 김은성샘 요청....출납수당 추가...
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                 /*성과수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2           /*기타지급*/                                           ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON          /*여름휴가비*/                                         ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS   /*선택적복지수당*/                         ');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                                          ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                                                   ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                                                   ');
          SQl.Add('      ,SUM(isnull(A.NPEN_MONY,0))   NPEN_MONY                            /*국민연금    */                      ');
          SQl.Add('      ,SUM(isnull(A.SPARE_2,0))     SPARE_2                              /*건보료      */                      ');
          SQl.Add('      ,SUM(isnull(A.SPARE_1,0))     SPARE_1                              /*장기요양보험*/                      ');
          SQl.Add('      ,SUM(isnull(A.EMP_INS,0))     EMP_INS                              /*고용보험    */                      ');
          SQl.Add('      ,SUM(isnull(A.PY_GATAX_C,0) + isnull(A.BNS_GATAX_C,0)) PAY_GATAX   /*소득세      */                      ');
          SQl.Add('      ,SUM(isnull(A.PY_RES_TAX,0) + isnull(A.BNS_RES_TAX,0)) PAY_RES_TAX /*주민세      */                      ');
          SQl.Add('      ,SUM(isnull(A.OTH_D_MN2,0))    OTH_D_MN2                           /*생휴공제    */                      ');
          SQl.Add('      ,SUM(isnull(A.EXEMPT,0))       EXEMPT                              /*비과세      */                      ');
          SQl.Add('      ,SUM(isnull(A.RETCOM_ALW,0))   RETCOM_ALW                          /*정산갑근세  */                      ');
          SQl.Add('      ,SUM(isnull(A.RETCOM_D_MN,0))  RETCOM_D_MN                         /*정산주민세  */                      ');
          SQl.Add('      ,SUM(isnull(A.INCENTIVE,0))    INCENTIVE                           /*격려금(2020.01.13 오성진쌤요청)  */ ');
          SQl.Add('      ,SUM(isnull(A.SELF_DEVELOP,0))           SELF_DEVELOP              /*자기개발비(2023.11 김수민쌤요청)  */');
          SQl.Add('      ,SUM(isnull(A.BNS_ALW,0) )     BNS_ALW                              /*상여수당*/     ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                                                 ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                                                         ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                                                  ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                                                    ');

          // 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
          // rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여 Start~
          if rg_file.ItemIndex = 0 then
             Sql.Add('   AND A.PY_CD = ''1''                        ')
          else if rg_file.ItemIndex = 1 then
             Sql.Add('   AND A.PY_CD = ''2''                        ')
          else
             Sql.Add('   AND A.PY_CD = ''3''                        ');
          // 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
          // rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여  End.

         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT , B.SSN,isnull(B.OLD_ID,''XX'')             ');
          SQl.Add(' ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B                             ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                                              ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                                                  ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                                    ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                                    ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                                    ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                                   ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                                    ');
          SQl.Add('AND    X.ID = A.ID                                                                                             ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                                    ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                                             ');
          SQl.Add('Group By  X.NM ,X.ID ,X.SSN  , A.IN_DTE,A.RET_DTE  /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */                     ');
          SQl.Add(')  Y                                                                                                           ');
          SQl.Add('group by  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM                                                 ');
          SQl.Add('         ,Y.NM      ,Y.JAJIC   ,Y.JAGI   ,Y.ID      ,Y.SSN                                                     ');
          SQl.Add('order by Y.DEPT_NM                                                                                             ');
        GBDMS.Query.SQL.SaveToFile('C:\insacount.TXT');




        Open;
        first;

       If  GBDMS.Query.RecordCount <= 0 Then
         Begin
         GBDMS.Query.Close;
         Result := 0;
         Exit;
       End;


       Value_Inserts(GBDMS.Query,  0, va_DEPT_NM      );
       Value_Inserts(GBDMS.Query,  1, va_COST_NM      );
       Value_Inserts(GBDMS.Query,  2, va_JOB_NM       );
       Value_Inserts(GBDMS.Query,  3, va_DUTY_NM      );              
       Value_Inserts(GBDMS.Query,  4, va_POSK_NM      );              
       Value_Inserts(GBDMS.Query,  5, va_NM           );              
       Value_Inserts(GBDMS.Query,  6, va_JAJIC        );
       Value_Inserts(GBDMS.Query,  7, va_JAGI         );
       Value_Inserts(GBDMS.Query,  8, va_PYMT_BON     );              
       Value_Inserts(GBDMS.Query,  9, va_DUTY_ALW     );              
       Value_Inserts(GBDMS.Query, 10, va_OTH5_ALW     );
       Value_Inserts(GBDMS.Query, 11, va_MNTR_ALW     );    // 2021.05.19 김은성샘 요청....출납수당 추가...
       Value_Inserts(GBDMS.Query, 12, va_HOLI_ALW     );
       Value_Inserts(GBDMS.Query, 13, va_OT_ALW       );
       Value_Inserts(GBDMS.Query, 14, va_FAMLY_ALW    );
       Value_Inserts(GBDMS.Query, 15, va_BNS          );
       Value_Inserts(GBDMS.Query, 16, va_OTHER_PY2    );
       Value_Inserts(GBDMS.Query, 17, va_STVAC_BON    );
       Value_Inserts(GBDMS.Query, 18, va_SPC_BNS      );
       Value_Inserts(GBDMS.Query, 19, va_NPEN_DCSN    );
       Value_Inserts(GBDMS.Query, 20, va_PTM_PTMPY    );
       Value_Inserts(GBDMS.Query, 21, va_TVAC_BON     );
       Value_Inserts(GBDMS.Query, 22, va_PY_T_SUM     );
       Value_Inserts(GBDMS.Query, 23, va_CA_PY_T_SUM  );
       Value_Inserts(GBDMS.Query, 24, va_MIN_PY_T_SUM );
       Value_Inserts(GBDMS.Query, 25, va_ID           );

       Value_Inserts(GBDMS.Query, 26, va_NPEN_MONY     );
       Value_Inserts(GBDMS.Query, 27, va_SPARE_2       );
       Value_Inserts(GBDMS.Query, 28, va_SPARE_1       );
       Value_Inserts(GBDMS.Query, 29, va_EMP_INS       );
       Value_Inserts(GBDMS.Query, 30, va_PAY_GATAX     );
       Value_Inserts(GBDMS.Query, 31, va_PAY_RES_TAX   );
       Value_Inserts(GBDMS.Query, 32, va_OTH_D_MN2     );
       Value_Inserts(GBDMS.Query, 33, va_EXEMPT        );
       Value_Inserts(GBDMS.Query, 34, va_RETCOM_ALW    );
       Value_Inserts(GBDMS.Query, 35, va_RETCOM_D_MN   );
       Value_Inserts(GBDMS.Query, 36, va_INCENTIVE     );
       Value_Inserts(GBDMS.Query, 37, va_SSN           );
       Value_Inserts(GBDMS.Query, 38, va_SELF_DEVELOP  );
       Value_Inserts(GBDMS.Query, 39, va_BNS_ALW  );

      Result := RecordCount;
    end;
end;


function TGB201112T.SEARCH_GBMOSALT1(var v_from,v_to,v_ID,v_SNUDH   :String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI , va_PY_DT, va_PY_CD,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_MNTR_ALW ,va_HOLI_ALW,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS ,va_BNS_ALW  ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_PTM_PTMPY,va_TVAC_BON,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID  ,
                                  va_NPEN_MONY  ,va_SPARE_2  ,va_SPARE_1 ,va_EMP_INS   ,va_PAY_GATAX   ,
                                  va_PAY_RES_TAX,va_OTH_D_MN2,va_EXEMPT  ,va_RETCOM_ALW,va_RETCOM_D_MN , va_INCENTIVE,
                                  va_SSN , va_SELF_DEVELOP                                              :Variant  ) :  LongInt;

begin
    { With GBDMS.Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add('/*2011.01~2013.03월별급여 -2014.03.25*/     ');
          SQl.Add('select  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM  ');
          SQl.Add('       ,Y.NM      ,Y.JAJIC   ,Y.JAGI ,Y.PY_DT,Y.PY_CD   ');
          SQl.Add('       ,SUM(Y.PYMT_BON )    PYMT_BON    ');
          SQl.Add('       ,SUM(Y.DUTY_ALW   )  DUTY_ALW    ');
          SQl.Add('       ,SUM(Y.OTH5_ALW)     OTH5_ALW    ');
          SQl.Add('       ,SUM(Y.HOLI_ALW   )  HOLI_ALW    ');
          SQl.Add('       ,SUM(Y.OT_ALW     )  OT_ALW      ');
          SQl.Add('       ,SUM(Y.FAMLY_ALW )   FAMLY_ALW   ');
          SQl.Add('       ,SUM(Y.BNS )         BNS         ');
          SQl.Add('       ,SUM(Y.OTHER_PY2 )   OTHER_PY2   ');
          SQl.Add('       ,SUM(Y.STVAC_BON )   STVAC_BON   ');
          SQl.Add('       ,SUM(Y.SPC_BNS )     SPC_BNS     ');
          SQl.Add('       ,SUM(Y.NPEN_DCSN )   NPEN_DCSN   ');
          SQl.Add('       ,SUM(Y.PTM_PTMPY )   PTM_PTMPY   ');
          SQl.Add('       ,SUM(Y.TVAC_BON )    TVAC_BON    ');
          SQl.Add('       ,SUM(Y.PY_T_SUM )    PY_T_SUM    ');
          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON) CA_PY_T_SUM                         ');
          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON++Y.OTHER_PY2+Y.STVAC_BON) ) MIN_PY_T_SUM       ');
          SQl.Add('       ,Y.ID       ');
          SQl.Add('from (                                                                                                                                                                                         ');
         IF  ( v_SNUDH  = '1') OR  ( v_SNUDH  = '2')  THEN //전직원이거나 파견직 제외일때
         BEGIN
          SQl.Add('/*1.파견직 제외 장치병원직원 급여내역 -start*/                                                               ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                                                     ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                                                     ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                                                      ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                                     ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                                     ');
          SQl.Add('       , X.NM                    NM                                                                          ');
          SQl.Add('       , X.ID                    ID                                                                          ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC    ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+     ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI ');
          SQl.Add('       , substring(X.PY_DT,1,4)+''.''+  substring(X.PY_DT,5,2)+''.''+ substring(X.PY_DT,7,2) PY_DT                                                                   ');
          SQl.Add('       , X.PY_CD                 PY_CD                  ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급*/              ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당*/            ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/      ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당 */           ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당*/          ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당*/            ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당*/            ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급*/            ');
          SQl.Add('       ,SUM(X.STVAC_BON )   STVAC_BON  /*여름휴가비*/          ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/      ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/          ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY  /*시간제시급*/          ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비*/          ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/            ');
          SQl.Add(' From (                                                        ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD        ');
          SQl.Add('      ,A.PY_DT  ,A.PY_CD                                               ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                   ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                  ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0)+isnull(A.LTERM_ALW,0))    PYMT_BON    /*기본월액*/ ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/               ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/         ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/               ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/             ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/               ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                 /*성과수당*/               ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2           /*기타지급*/               ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON          /*여름휴가비*/             ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS   /*선택적복지수당*/');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/   ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                 ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                          ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                          ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                        ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                                ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                         ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                           ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT ,A.PY_CD ,isnull(B.OLD_ID,''XX'')');
          SQl.Add(' ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B          ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                           ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                               ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                 ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                 ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                 ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                 ');
          SQl.Add('AND    X.ID = A.ID                                                                          ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                 ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                          ');
          SQl.Add('AND    substring(X.OLD_ID,1,1) <> ''D''                                                     ');
          SQl.Add('Group By  X.NM  ,X.ID, A.IN_DTE,A.RET_DTE ,X.PY_DT,X.PY_CD  /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */               ');
          SQl.Add('/*1.파견직 제외 장치병원직원 급여내역 -end*/                                                ');
         END ;

         IF  ( v_SNUDH  = '1') THEN
         BEGIN
          SQl.Add('union all                                            ');
         END;

         IF  ( v_SNUDH  = '1') OR  ( v_SNUDH  = '3')  THEN  //전직원, 파견직만
         BEGIN
          SQl.Add('/*2.파견직급여 장치발생본 25일,성과수당등등-start*/  ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM             ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM             ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM              ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM             ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM             ');
          SQl.Add('       , X.NM                    NM                  ');
          SQl.Add('       , X.ID                    ID                  ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC     ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+      ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI  ');
          SQl.Add('       , substring(X.PY_DT,1,4)+''.''+  substring(X.PY_DT,5,2)+''.''+ substring(X.PY_DT,7,2) PY_DT                                                                   ');
          SQl.Add('       , X.PY_CD                 PY_CD                  ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급*/             ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당*/           ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/     ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당 */          ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당*/         ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당*/           ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당*/           ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급*/           ');
          SQl.Add('       ,SUM(X.STVAC_BON)    STVAC_BON  /*여름휴가비*/         ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/     ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/         ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY  /*시간제시급*/         ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비*/         ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/           ');
          SQl.Add(' From (                                                       ');
          SQl.Add('SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD        ');
          SQl.Add('      ,A.PY_DT  ,A.PY_CD                                      ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                  ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON            /*기본월액*/       ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/       ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/ ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/       ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/     ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/       ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                 /*성과수당*/       ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2           /*기타지급*/       ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON          /*여름휴가비*/     ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS    /*선택적복지수당*/');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/    ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/ ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                          ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                          ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                        ');
          SQl.Add('  WHERE A.ID   = B.ID                                                 ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                         ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                           ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('    AND substring(B.OLD_ID,1,1) = ''D''                               ');
          SQl.Add('    AND isnull(A.SEND_GB,'''') <> ''Y''                               ');
          SQl.Add('   GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT,A.PY_CD  , isnull(B.OLD_ID,''XX'') ');
          SQl.Add('  ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B           ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD     ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD         ');
          SQl.Add('AND    Z.CODEGUBN = ''005''           ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD           ');
          SQl.Add('AND    P.CODEGUBN = ''007''           ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD          ');
          SQl.Add('AND    O.CODEGUBN = ''008''           ');
          SQl.Add('AND    X.ID = A.ID                    ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD           ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''    ');
          SQl.Add('AND    substring(X.OLD_ID,1,1) = ''D''  ');
          SQl.Add('Group By  X.NM  , X.ID, A.IN_DTE,A.RET_DTE ,X.PY_DT ,X.PY_CD  /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */                ');
          SQl.Add('/*2.파견직급여 장치발생본 25일,성과수당등등-end*/                                             ');
          SQl.Add('union all                                                                                     ');
         END;

         IF  ( v_SNUDH  = '1') OR  ( v_SNUDH  = '3') OR ( v_SNUDH  = '4')  THEN  //전직원,파견직 , 파견직 급여중 서울대병원 급여
         BEGIN
          SQl.Add('/*3.파견직급여 서울대발생본 기본급에 각종수당이 더해져있다고 간주(연월차만 제외)-start*/      ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                                      ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                                      ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                                       ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                      ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                      ');
          SQl.Add('       , X.NM                    NM                                                           ');
          SQl.Add('       , X.ID                    ID                                                           ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC    ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+     ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI ');
          SQl.Add('       , substring(X.PY_DT,1,4)+''.''+  substring(X.PY_DT,5,2)+''.''+ substring(X.PY_DT,7,2) PY_DT                                                                   ');
          SQl.Add('       , X.PY_CD                 PY_CD                  ');
          SQl.Add('       ,SUM(PY_T_SUM -NPEN_DCSN- OTHER_PY2-STVAC_BON)    PYMT_BON   /*기본급*/                               ');
          SQl.Add('       ,0  DUTY_ALW   /*직제수당*/                                                                           ');
          SQl.Add('       ,0  OTH5_ALW   /*장애인진료수당*/                                                                     ');
          SQl.Add('       ,0  HOLI_ALW   /*휴일수당 */                                                                          ');
          SQl.Add('       ,0  OT_ALW     /*시간외수당*/                                                                         ');
          SQl.Add('       ,0  FAMLY_ALW  /*가족수당*/                                                                           ');
          SQl.Add('       ,0  BNS        /*성과수당*/                                                                           ');
          SQl.Add('       ,SUM(OTHER_PY2 )  OTHER_PY2  /*기타지급*/                                                             ');
          SQl.Add('       ,SUM(STVAC_BON )   STVAC_BON  /*여름휴가비*/                                                          ');
          SQl.Add('       ,0  SPC_BNS    /*선택적복지수당*/                                                                     ');
          SQl.Add('       ,SUM(NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/                                                          ');
          SQl.Add('       ,0  PTM_PTMPY  /*시간제시급*/                                                                         ');
          SQl.Add('       ,0  TVAC_BON   /*명절휴가비*/                                                                         ');
          SQl.Add('       ,SUM(PY_T_SUM )  PY_T_SUM   /*급여총액*/                                                              ');
          SQl.Add(' From (                                                                                                      ');
          SQl.Add('SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                                                       ');
          SQl.Add('      ,A.PY_DT   ,A.PY_CD                                                                                    ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                                                                 ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                                                               ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON            /*기본월액*/                                         ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                                   ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                                       ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                /*성과수당*/                                          ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2          /*기타지급*/                                          ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON         /*여름휴가비*/                                        ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS            /*선택적복지수당*/              ');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/                          ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                                        ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                                                 ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                                                 ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                                               ');
          SQl.Add('  WHERE A.ID   = B.ID                                                                                        ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                                                ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                                                  ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('    AND substring(B.OLD_ID,1,1) = ''D''                                                                      ');
          SQl.Add('    AND isnull(A.SEND_GB,'''') = ''Y''                                                                       ');
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT ,A.PY_CD , isnull(B.OLD_ID,''XX'')                 ');
          SQl.Add('  ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B                          ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                                            ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                                                ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                                  ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                                  ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                                  ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                                 ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                                  ');
          SQl.Add('AND    X.ID = A.ID                                                                                           ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                                  ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                                           ');
          SQl.Add('AND    substring(X.OLD_ID,1,1) = ''D''                                                                       ');
          SQl.Add('Group By  X.NM  ,X.ID, A.IN_DTE,A.RET_DTE ,X.PY_DT ,X.PY_CD /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */                                ');
          SQl.Add('/*3.파견직급여 서울대발생본 기본급에 각종수당이 더해져있다고 간주(연월차만 제외)-end*/                       ');
         END;
          SQl.Add(')  Y                                                                                        ');
          SQl.Add('group by  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM     ');
          SQl.Add('         ,Y.NM      ,Y.JAJIC   ,Y.JAGI ,Y.PY_DT,Y.PY_CD ,Y.ID      ');
          SQl.Add('order by Y.DEPT_NM                                                 ');

     //   GBDMS.Query.SQL.SaveToFile('C:\insacount.TXT');
    }

         With GBDMS.Query Do Begin
          Close;
          SQL.Clear;
          SQl.Add('select  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM      ');
          SQl.Add('       ,Y.NM      ,Y.JAJIC   ,Y.JAGI ,Y.PY_DT,Y.PY_CD             ');
          SQl.Add('       ,SUM(Y.PYMT_BON )    PYMT_BON                              ');
          SQl.Add('       ,SUM(Y.DUTY_ALW   )  DUTY_ALW                              ');
          SQl.Add('       ,SUM(Y.OTH5_ALW)     OTH5_ALW                              ');
          SQl.Add('       ,SUM(Y.MNTR_ALW)     MNTR_ALW                              ');  // 2021.05.19 김은성샘 요청....출납수당 추가...
          SQl.Add('       ,SUM(Y.HOLI_ALW   )  HOLI_ALW                              ');
          SQl.Add('       ,SUM(Y.OT_ALW     )  OT_ALW                                ');
          SQl.Add('       ,SUM(Y.FAMLY_ALW )   FAMLY_ALW                             ');
          SQl.Add('       ,SUM(Y.BNS )         BNS                                   ');
          SQl.Add('       ,SUM(Y.OTHER_PY2 )   OTHER_PY2                             ');
          SQl.Add('       ,SUM(Y.STVAC_BON )   STVAC_BON                             ');
          SQl.Add('       ,SUM(Y.SPC_BNS )     SPC_BNS                               ');
          SQl.Add('       ,SUM(Y.NPEN_DCSN )   NPEN_DCSN                             ');
          SQl.Add('       ,SUM(Y.PTM_PTMPY )   PTM_PTMPY                             ');
          SQl.Add('       ,SUM(Y.TVAC_BON )    TVAC_BON                              ');
          SQl.Add('       ,SUM(Y.PY_T_SUM )    PY_T_SUM                              ');
//          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON+Y.INCENTIVE) CA_PY_T_SUM                      ');
//          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON++Y.OTHER_PY2+Y.STVAC_BON+Y.INCENTIVE) ) MIN_PY_T_SUM    ');
          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.MNTR_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON+Y.OTHER_PY2+Y.STVAC_BON+Y.INCENTIVE+Y.SELF_DEVELOP+Y.BNS_ALW) CA_PY_T_SUM                      ');  // 2021.05.19 김은성샘 요청....출납수당 추가...   //2024.04.29 자기개발비 + 상여수당 추가
          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.MNTR_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.SPC_BNS+Y.NPEN_DCSN+Y.PTM_PTMPY+Y.TVAC_BON++Y.OTHER_PY2+Y.STVAC_BON+Y.INCENTIVE+Y.SELF_DEVELOP+Y.BNS_ALW) ) MIN_PY_T_SUM    ');  // 2021.05.19 김은성샘 요청....출납수당 추가...   //2024.04.29 자기개발비 + 상여수당 추가
          SQl.Add('       ,Y.ID                                                            ');
          SQl.Add('       ,SUM(Y.NPEN_MONY)   NPEN_MONY                            /*국민연금    */  ');
          SQl.Add('       ,SUM(Y.SPARE_2)     SPARE_2                              /*건보료      */  ');
          SQl.Add('       ,SUM(Y.SPARE_1)     SPARE_1                              /*장기요양보험*/  ');
          SQl.Add('       ,SUM(Y.EMP_INS)     EMP_INS                              /*고용보험    */  ');
          SQl.Add('       ,SUM(Y.PAY_GATAX)   PAY_GATAX                            /*소득세      */  ');
          SQl.Add('       ,SUM(Y.PAY_RES_TAX) PAY_RES_TAX                          /*주민세      */  ');
          SQl.Add('       ,SUM(Y.OTH_D_MN2)   OTH_D_MN2                            /*생휴공제    */  ');
          SQl.Add('       ,SUM(Y.EXEMPT)      EXEMPT                               /*비과세      */  ');
          SQl.Add('       ,SUM(Y.RETCOM_ALW)  RETCOM_ALW                           /*정산갑근세  */  ');
          SQl.Add('       ,SUM(Y.RETCOM_D_MN) RETCOM_D_MN                          /*정산주민세  */  ');
          SQl.Add('       ,SUM(Y.INCENTIVE)   INCENTIVE                            /*격려금(2020.01.13 오성진쌤요청)  */  ');
          SQl.Add('       , Y.SSN                                                            ');
          SQl.Add('       ,SUM(Y.SELF_DEVELOP) SELF_DEVELOP                        /*자기개발비(2023.11 김수민쌤요청) */  ');
          SQl.Add('       ,SUM(Y.BNS_ALW )         BNS_ALW                         /*상여수당*/          ');
          SQl.Add('from (                                                                            ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                          ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                          ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                           ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                                       ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                                       ');
          SQl.Add('       , X.NM                    NM                                                                            ');
          SQl.Add('       , X.ID                    ID                                                                            ');
          SQl.Add('       , X.SSN                   SSN  , X.PY_DT,X.PY_CD                                                        ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC      ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+       ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI   ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급*/                                                              ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당*/                                                            ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/                                                      ');
          SQl.Add('       ,SUM(X.MNTR_ALW)     MNTR_ALW   /*출납수당*/                                                            '); // 2021.05.19 김은성샘 요청....출납수당 추가...
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당 */                                                           ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당*/                                                          ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당*/                                                            ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당*/                                                            ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급*/                                                            ');
          SQl.Add('       ,SUM(X.STVAC_BON )   STVAC_BON  /*여름휴가비*/                                                          ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/                                                      ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당*/                                                          ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY  /*시간제시급*/                                                          ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비*/                                                          ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/                                                            ');
          SQl.Add('       ,SUM(X.NPEN_MONY)   NPEN_MONY                            /*국민연금    */                               ');
          SQl.Add('       ,SUM(X.SPARE_2)     SPARE_2                              /*건보료      */                               ');
          SQl.Add('       ,SUM(X.SPARE_1)     SPARE_1                              /*장기요양보험*/                               ');
          SQl.Add('       ,SUM(X.EMP_INS)     EMP_INS                              /*고용보험    */                               ');
          SQl.Add('       ,SUM(X.PAY_GATAX)   PAY_GATAX                            /*소득세      */                               ');
          SQl.Add('       ,SUM(X.PAY_RES_TAX) PAY_RES_TAX                          /*주민세      */                               ');
          SQl.Add('       ,SUM(X.OTH_D_MN2)   OTH_D_MN2                            /*생휴공제    */                               ');
          SQl.Add('       ,SUM(X.EXEMPT)      EXEMPT                               /*비과세      */                               ');
          SQl.Add('       ,SUM(X.RETCOM_ALW)  RETCOM_ALW                           /*정산갑근세  */                               ');
          SQl.Add('       ,SUM(X.RETCOM_D_MN) RETCOM_D_MN                          /*정산주민세  */                               ');
          SQl.Add('       ,SUM(X.INCENTIVE)   INCENTIVE                            /*격려금(2020.01.13 오성진쌤요청)  */          ');
          SQl.Add('       ,SUM(X.SELF_DEVELOP) SELF_DEVELOP                        /*자기개발비(2023.11 김수민쌤요청) */          ');
          SQl.Add('       ,SUM(X.BNS_ALW )         BNS_ALW                         /*상여수당*/          ');
          SQl.Add(' From (                                                                                                        ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                                                        ');
          SQl.Add('      ,A.PY_DT ,B.SSN   ,A.PY_CD                                                                               ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')        OLD_ID                                                                   ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                                                                 ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0)+isnull(A.LTERM_ALW,0))    PYMT_BON    /*기본월액*/                             ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                                     ');
          SQl.Add('      ,SUM(isnull(A.MNTR_ALW,0))    MNTR_ALW            /*출납수당*/                                           '); // 2021.05.19 김은성샘 요청....출납수당 추가...
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                                         ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                 /*성과수당*/                                           ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2           /*기타지급*/                                           ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))   STVAC_BON          /*여름휴가비*/                                         ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))     SPC_BNS   /*선택적복지수당*/                         ');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                                          ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                                                   ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                                                   ');
          SQl.Add('      ,SUM(isnull(A.NPEN_MONY,0))   NPEN_MONY                            /*국민연금    */                      ');
          SQl.Add('      ,SUM(isnull(A.SPARE_2,0))     SPARE_2                              /*건보료      */                      ');
          SQl.Add('      ,SUM(isnull(A.SPARE_1,0))     SPARE_1                              /*장기요양보험*/                      ');
          SQl.Add('      ,SUM(isnull(A.EMP_INS,0))     EMP_INS                              /*고용보험    */                      ');
          SQl.Add('      ,SUM(isnull(A.PY_GATAX_C,0) + isnull(A.BNS_GATAX_C,0)) PAY_GATAX   /*소득세      */                      ');
          SQl.Add('      ,SUM(isnull(A.PY_RES_TAX,0) + isnull(A.BNS_RES_TAX,0)) PAY_RES_TAX /*주민세      */                      ');
          SQl.Add('      ,SUM(isnull(A.OTH_D_MN2,0))    OTH_D_MN2                           /*생휴공제    */                      ');
          SQl.Add('      ,SUM(isnull(A.EXEMPT,0))       EXEMPT                              /*비과세      */                      ');
          SQl.Add('      ,SUM(isnull(A.RETCOM_ALW,0))   RETCOM_ALW                          /*정산갑근세  */                      ');
          SQl.Add('      ,SUM(isnull(A.RETCOM_D_MN,0))  RETCOM_D_MN                         /*정산주민세  */                      ');
          SQl.Add('      ,SUM(isnull(A.INCENTIVE,0))    INCENTIVE                           /*격려금(2020.01.13 오성진쌤요청)  */ ');
          SQl.Add('      ,SUM(isnull(A.SELF_DEVELOP,0))   SELF_DEVELOP                      /*자기개발비(2023.11 김수민쌤요청) */ ');
          SQl.Add('      ,SUM(isnull(A.BNS_ALW,0) )         BNS_ALW                         /*상여수당*/          ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                                                 ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                                                         ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                                                  ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                                                    ');

          // 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
          // rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여 Start~
          if rg_file.ItemIndex = 0 then
             Sql.Add('   AND A.PY_CD = ''1''                        ')
          else if rg_file.ItemIndex = 1 then
             Sql.Add('   AND A.PY_CD = ''2''                        ')
          else
             Sql.Add('   AND A.PY_CD = ''3''                        ');
          // 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
          // rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여  End.

         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT ,A.PY_CD    , B.SSN,isnull(B.OLD_ID,''XX'') ');
          SQl.Add(' ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B                             ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                                              ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                                                  ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                                    ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                                    ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                                    ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                                   ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                                    ');
          SQl.Add('AND    X.ID = A.ID                                                                                             ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                                    ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                                             ');
          SQl.Add('Group By  X.NM ,X.ID ,X.SSN  , A.IN_DTE,A.RET_DTE , X.PY_DT,X.PY_CD    /*B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME , */                     ');
          SQl.Add(')  Y                                                                                                           ');
          SQl.Add('group by  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM                                                 ');
          SQl.Add('         ,Y.NM      ,Y.JAJIC   ,Y.JAGI   ,Y.ID  , Y.SSN    ,Y.PY_DT,Y.PY_CD                                    ');
          SQl.Add('order by Y.DEPT_NM                                                                                             ');

        Open;
        first;

       If  GBDMS.Query.RecordCount <= 0 Then
         Begin
         GBDMS.Query.Close;
         Result := 0;
         Exit;
       End;


       Value_Inserts(GBDMS.Query,  0, va_DEPT_NM      );
       Value_Inserts(GBDMS.Query,  1, va_COST_NM      );
       Value_Inserts(GBDMS.Query,  2, va_JOB_NM       );
       Value_Inserts(GBDMS.Query,  3, va_DUTY_NM      );
       Value_Inserts(GBDMS.Query,  4, va_POSK_NM      );
       Value_Inserts(GBDMS.Query,  5, va_NM           );
       Value_Inserts(GBDMS.Query,  6, va_JAJIC        );
       Value_Inserts(GBDMS.Query,  7, va_JAGI         );
       Value_Inserts(GBDMS.Query,  8, va_PY_DT        );
       Value_Inserts(GBDMS.Query,  9, va_PY_CD        );
       Value_Inserts(GBDMS.Query, 10, va_PYMT_BON     );
       Value_Inserts(GBDMS.Query, 11, va_DUTY_ALW     );
       Value_Inserts(GBDMS.Query, 12, va_OTH5_ALW     );
       Value_Inserts(GBDMS.Query, 13, va_MNTR_ALW     );     // 2021.05.19 김은성샘 요청....출납수당 추가...
       Value_Inserts(GBDMS.Query, 14, va_HOLI_ALW     );
       Value_Inserts(GBDMS.Query, 15, va_OT_ALW       );
       Value_Inserts(GBDMS.Query, 16, va_FAMLY_ALW    );
       Value_Inserts(GBDMS.Query, 17, va_BNS          );
       Value_Inserts(GBDMS.Query, 18, va_OTHER_PY2    );
       Value_Inserts(GBDMS.Query, 19, va_STVAC_BON    );
       Value_Inserts(GBDMS.Query, 20, va_SPC_BNS      );
       Value_Inserts(GBDMS.Query, 21, va_NPEN_DCSN    );
       Value_Inserts(GBDMS.Query, 22, va_PTM_PTMPY    );
       Value_Inserts(GBDMS.Query, 23, va_TVAC_BON     );
       Value_Inserts(GBDMS.Query, 24, va_PY_T_SUM     );
       Value_Inserts(GBDMS.Query, 25, va_CA_PY_T_SUM  );
       Value_Inserts(GBDMS.Query, 26, va_MIN_PY_T_SUM );
       Value_Inserts(GBDMS.Query, 27, va_ID            );


       Value_Inserts(GBDMS.Query, 28, va_NPEN_MONY     );
       Value_Inserts(GBDMS.Query, 29, va_SPARE_2       );
       Value_Inserts(GBDMS.Query, 30, va_SPARE_1       );
       Value_Inserts(GBDMS.Query, 31, va_EMP_INS       );
       Value_Inserts(GBDMS.Query, 32, va_PAY_GATAX     );
       Value_Inserts(GBDMS.Query, 33, va_PAY_RES_TAX   );
       Value_Inserts(GBDMS.Query, 34, va_OTH_D_MN2     );
       Value_Inserts(GBDMS.Query, 35, va_EXEMPT        );
       Value_Inserts(GBDMS.Query, 36, va_RETCOM_ALW    );
       Value_Inserts(GBDMS.Query, 37, va_RETCOM_D_MN   );
       Value_Inserts(GBDMS.Query, 38, va_INCENTIVE     );
       Value_Inserts(GBDMS.Query, 39, va_SSN           );
       Value_Inserts(GBDMS.Query, 40, va_SELF_DEVELOP  );
       Value_Inserts(GBDMS.Query, 41, va_BNS_ALW       );

      Result := RecordCount;
    end;


{//2.급여일자별합산
     With GBDMS.Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add('Select  B.DEPT_NM                DEPT_NM                                                                                                                             ');
          SQl.Add('       , Y.DEPT_NM               COST_NM                                                                                                                             ');
          SQl.Add('       , Z.CODNAME               JOB_NM                                                                                                                              ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                                                                                             ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                                                                                             ');
          SQl.Add('       , X.NM                    NM                                                                                                                                  ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC                                                            ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+                                                             ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI                                                         ');
          SQl.Add('       , substring(X.PY_DT,1,4)+''.''+  substring(X.PY_DT,5,2)+''.''+ substring(X.PY_DT,7,2) PY_DT                                                                   ');
          SQl.Add('       ,X.PY_CD                                                                                                                                                      ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON                                                                                                                                 ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW                                                                                                                                 ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW                                                                                                                                 ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW                                                                                                                                 ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW                                                                                                                                   ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW                                                                                                                                ');
          SQl.Add('       ,SUM(X.BNS )         BNS                                                                                                                                      ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS                                                                                                                                  ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN                                                                                                                                ');
          SQl.Add('       ,SUM(X.PTM_PTMPY )   PTM_PTMPY                                                                                                                                ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON                                                                                                                                 ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM                                                                                                                                 ');
          SQl.Add('       ,SUM(X.PYMT_BON +X.DUTY_ALW+X.OTH5_ALW+X.HOLI_ALW+X.OT_ALW +X.FAMLY_ALW+X.BNS+X.SPC_BNS+X.NPEN_DCSN+X.PTM_PTMPY+X.TVAC_BON) CA_PY_T_SUM                       ');
          SQl.Add('       ,sum(X.PY_T_SUM - (X.PYMT_BON +X.DUTY_ALW+X.OTH5_ALW+X.HOLI_ALW+X.OT_ALW +X.FAMLY_ALW+X.BNS+X.SPC_BNS+X.NPEN_DCSN+X.PTM_PTMPY+X.TVAC_BON) ) MIN_PY_T_SUM      ');
          SQl.Add(' From (                                                                                                                                                              ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                                                                                                              ');
          SQl.Add('      ,A.PY_DT ,A.PY_CD                                                                                                                                              ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                                                                                                                       ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON            /*기본월액*/                                                                                                 ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                                                                                                 ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                                                                                           ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                                                                                                 ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                                                                                               ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                                                                                                 ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS                /*성과수당*/                                                                                                  ');
          SQl.Add('      ,SUM(isnull(A.SPC_BNS,0)+isnull(A.WFARE_ALW,0))  SPC_BNS  /*선택적복지수당*/                                                                                   ');
          SQl.Add('      ,SUM(isnull(A.NPEN_DCSN,0)+isnull(A.NOREST_ALW,0) )  NPEN_DCSN /*연월차수당*/                                                                                  ');
          SQl.Add('      ,SUM(isnull(A.PTM_PTMPY,0))   PTM_PTMPY          /*시간제시급*/                                                                                                ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON                                                                                                                         ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                                                                                                                         ');
          SQl.Add('  FROM GBMOSALT A , GBSALBCT B                                                                                                                                       ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                                                                                                               ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                                                                                                                        ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                                                                                                          ');
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT ,A.PY_CD                                                                                          ');
          SQl.Add(' ) X , CCDEPART  Y ,CCCODEST  Z , CCCODEST P , CCCODEST O , GAINSAMT A, CCDEPART B                                                                                   ');
          SQl.Add('WHERE  X.COST_UNT_CD *= Y.DEPT_CD                                                                                                                                    ');
          SQl.Add('AND    X.JOBTYPE_CD  *= Z.CCD                                                                                                                                        ');
          SQl.Add('AND    Z.CODEGUBN = ''005''                                                                                                                                          ');
          SQl.Add('AND    X.POSRK_CD  *= P.CCD                                                                                                                                          ');
          SQl.Add('AND    P.CODEGUBN = ''007''                                                                                                                                          ');
          SQl.Add('AND    X.CU_DUTY_CD *= O.CCD                                                                                                                                         ');
          SQl.Add('AND    O.CODEGUBN = ''008''                                                                                                                                          ');
          SQl.Add('AND    X.ID = A.ID                                                                                                                                                   ');
          SQl.Add('AND    A.DEPT_CD =B.DEPT_CD                                                                                                                                          ');
          SQl.Add('AND    substring(X.ID,1,1) < ''A''                                                                                                                                   ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                                                                                            ');
         end;

          SQl.Add('Group By B.DEPT_NM , Y.DEPT_NM ,Z.CODNAME ,  X.NM  , A.IN_DTE,A.RET_DTE ,X.PY_DT,X.PY_CD                                                                             ');
          SQl.Add('order by Y.DEPT_NM                                                                                                                                                   ');

      //   GBDMS.Query.SaveToFile('C:\GBMOSALT2011113.TXT');

        Open;
        first;

       If  GBDMS.Query.RecordCount <= 0 Then
         Begin
         GBDMS.Query.Close;
         Result := 0;
         Exit;
       End;

       Value_Inserts(GBDMS.Query,  0, va_DEPT_NM      );
       Value_Inserts(GBDMS.Query,  1, va_COST_NM      );
       Value_Inserts(GBDMS.Query,  2, va_JOB_NM       );
       Value_Inserts(GBDMS.Query,  3, va_DUTY_NM      );
       Value_Inserts(GBDMS.Query,  4, va_POSK_NM      );
       Value_Inserts(GBDMS.Query,  5, va_NM           );
       Value_Inserts(GBDMS.Query,  6, va_JAJIC        );
       Value_Inserts(GBDMS.Query,  7, va_JAGI         );
       Value_Inserts(GBDMS.Query,  8, va_PY_DT        );
       Value_Inserts(GBDMS.Query,  9, va_PY_CD        );
       Value_Inserts(GBDMS.Query, 10, va_PYMT_BON     );
       Value_Inserts(GBDMS.Query, 11, va_DUTY_ALW     );
       Value_Inserts(GBDMS.Query, 12, va_OTH5_ALW     );
       Value_Inserts(GBDMS.Query, 13, va_HOLI_ALW     );
       Value_Inserts(GBDMS.Query, 14, va_OT_ALW       );
       Value_Inserts(GBDMS.Query, 15, va_FAMLY_ALW    );
       Value_Inserts(GBDMS.Query, 16, va_BNS          );
       Value_Inserts(GBDMS.Query, 17, va_SPC_BNS      );
       Value_Inserts(GBDMS.Query, 18, va_NPEN_DCSN    );
       Value_Inserts(GBDMS.Query, 19, va_PTM_PTMPY    );
       Value_Inserts(GBDMS.Query, 20, va_TVAC_BON     );
       Value_Inserts(GBDMS.Query, 21, va_PY_T_SUM     );
       Value_Inserts(GBDMS.Query, 22, va_CA_PY_T_SUM  );
       Value_Inserts(GBDMS.Query, 23, va_MIN_PY_T_SUM );

      Result := RecordCount;
    end;
}
end;


procedure TGB201112T.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bt_searchClick(sender);
  end;

end;

end.
