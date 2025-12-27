unit GB201113S;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,comobj, ActiveX,
  DB, ADODB,DBTables, AdvObj;

type
  TGB201113T = class(TForm)
    GroupBox1: TGroupBox;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    GroupBox2: TGroupBox;
    rb_sum: TRadioButton;
    rb_mon: TRadioButton;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bt_closeClick(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
  private
    { Private declarations }
   function getBeForeMonth(bfMonth, sDate: string): string;

   function SEARCH_GBMOSALT(var v_from,v_to,v_ID:String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM  ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI ,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_HOLI_ALW ,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS   ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_TVAC_BON ,va_INCENTIVE,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID, va_SSN  , va_SELF_DEVELOP
                                 :Variant  ) :  LongInt;

    function SEARCH_GBMOSALT1(var v_from,v_to,v_ID :String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI , va_PY_DT, va_PY_CD,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_HOLI_ALW ,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS   ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_TVAC_BON ,va_INCENTIVE,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID, va_SSN , va_SELF_DEVELOP
                                 :Variant  ) :  LongInt;

  public
    { Public declarations }
  end;

var
  GB201113T: TGB201113T;

implementation

uses mUtils,   comfunc,   GBDMT,   GASPLHT;

{$R *.dfm}

function TGB201113T.getBeForeMonth(bfMonth, sDate: string): string;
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


procedure TGB201113T.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB201113T := nil;
   Action := caFree;
end;

procedure TGB201113T.FormShow(Sender: TObject);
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
end;

procedure TGB201113T.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bt_searchClick(sender);
  end;
end;

procedure TGB201113T.bt_closeClick(Sender: TObject);
begin
close;
end;

procedure Set_Record(Sender: TStringGrid);
begin
   GB201113T.AdvColumnGrid1.Cells[ 0,0] := '개인번호         ';
   GB201113T.AdvColumnGrid1.Cells[ 1,0] := '소속             ';
   GB201113T.AdvColumnGrid1.Cells[ 2,0] := '부서             ';
   GB201113T.AdvColumnGrid1.Cells[ 3,0] := '직종             ';
   GB201113T.AdvColumnGrid1.Cells[ 4,0] := '직책             ';
   GB201113T.AdvColumnGrid1.Cells[ 5,0] := '직급             ';
   GB201113T.AdvColumnGrid1.Cells[ 6,0] := '성명             ';
   GB201113T.AdvColumnGrid1.Cells[ 7,0] := '재직여부         ';
   GB201113T.AdvColumnGrid1.Cells[ 8,0] := '재직기간         ';
   GB201113T.AdvColumnGrid1.Cells[ 9,0] := '기본급           ';
   GB201113T.AdvColumnGrid1.Cells[10,0] := '직제수당         ';
   GB201113T.AdvColumnGrid1.Cells[11,0] := '장애인진료수당   ';
   GB201113T.AdvColumnGrid1.Cells[12,0] := '휴일수당         ';
   GB201113T.AdvColumnGrid1.Cells[13,0] := '시간외수당       ';
   GB201113T.AdvColumnGrid1.Cells[14,0] := '가족수당         ';
   GB201113T.AdvColumnGrid1.Cells[15,0] := '성과수당         ';
   GB201113T.AdvColumnGrid1.Cells[16,0] := '기타지급         ';
   GB201113T.AdvColumnGrid1.Cells[17,0] := '여름휴가비       ';
   GB201113T.AdvColumnGrid1.Cells[18,0] := '선택적복지수당   ';
   GB201113T.AdvColumnGrid1.Cells[19,0] := '연월차수당       ';
   GB201113T.AdvColumnGrid1.Cells[20,0] := '명절휴가비       ';
   GB201113T.AdvColumnGrid1.Cells[21,0] := '격려금           ';
   GB201113T.AdvColumnGrid1.Cells[22,0] := '급여총액(A)      ';
   GB201113T.AdvColumnGrid1.Cells[23,0] := '계산급여총액(B)  ';
   GB201113T.AdvColumnGrid1.Cells[24,0] := '급여차액(A)-(B)  ';
   GB201113T.AdvColumnGrid1.Cells[25,0] := '주민등록번호     ';
   GB201113T.AdvColumnGrid1.Cells[26,0] := '자기개발비       ';
end ;

procedure Set_Record1(Sender: TStringGrid);
begin
   GB201113T.AdvColumnGrid1.Cells[ 0,0] := '개인번호         ';
   GB201113T.AdvColumnGrid1.Cells[ 1,0] := '소속             ';
   GB201113T.AdvColumnGrid1.Cells[ 2,0] := '부서             ';
   GB201113T.AdvColumnGrid1.Cells[ 3,0] := '직종             ';
   GB201113T.AdvColumnGrid1.Cells[ 4,0] := '직책             ';
   GB201113T.AdvColumnGrid1.Cells[ 5,0] := '직급             ';
   GB201113T.AdvColumnGrid1.Cells[ 6,0] := '성명             ';
   GB201113T.AdvColumnGrid1.Cells[ 7,0] := '재직여부         ';
   GB201113T.AdvColumnGrid1.Cells[ 8,0] := '재직기간         ';
   GB201113T.AdvColumnGrid1.Cells[ 9,0] := '급여일자         ';
   GB201113T.AdvColumnGrid1.Cells[10,0] := '기본급           ';
   GB201113T.AdvColumnGrid1.Cells[11,0] := '직제수당         ';
   GB201113T.AdvColumnGrid1.Cells[12,0] := '장애인진료수당   ';
   GB201113T.AdvColumnGrid1.Cells[13,0] := '휴일수당         ';
   GB201113T.AdvColumnGrid1.Cells[14,0] := '시간외수당       ';
   GB201113T.AdvColumnGrid1.Cells[15,0] := '가족수당         ';
   GB201113T.AdvColumnGrid1.Cells[16,0] := '성과수당         ';
   GB201113T.AdvColumnGrid1.Cells[17,0] := '기타지급         ';
   GB201113T.AdvColumnGrid1.Cells[18,0] := '여름휴가비       ';
   GB201113T.AdvColumnGrid1.Cells[19,0] := '선택적복지수당   ';
   GB201113T.AdvColumnGrid1.Cells[20,0] := '연월차수당       ';
   GB201113T.AdvColumnGrid1.Cells[21,0] := '명절휴가비       ';
   GB201113T.AdvColumnGrid1.Cells[22,0] := '격려금           ';
   GB201113T.AdvColumnGrid1.Cells[23,0] := '급여총액(A)      ';
   GB201113T.AdvColumnGrid1.Cells[24,0] := '계산급여총액(B)  ';
   GB201113T.AdvColumnGrid1.Cells[25,0] := '급여차액(A)-(B)  ';
   GB201113T.AdvColumnGrid1.Cells[26,0] := '주민등록번호     ';
   GB201113T.AdvColumnGrid1.Cells[27,0] := '자기개발비       ';
end ;


procedure TGB201113T.bt_searchClick(Sender: TObject);
var
v_from, v_to,v_ID,v_SNUDH :string;
i,rows,k : longint;
i_NPEN_MONY ,i_CAREINS_MN, i_EMP_INS1, i_COM_INS : integer;
va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM  , va_POSK_NM  ,va_NM         ,va_JAJIC ,va_JAGI ,
va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_HOLI_ALW , va_OT_ALW   ,va_FAMLY_ALW  ,va_BNS  ,
va_SPC_BNS  ,va_NPEN_DCSN,va_TVAC_BON ,va_INCENTIVE, va_OTHER_PY2,va_STVAC_BON ,va_PY_T_SUM,
va_CA_PY_T_SUM ,va_MIN_PY_T_SUM   ,va_PY_DT  ,va_PY_CD,va_ID,
va_SSN, va_SELF_DEVELOP    :Variant ;

begin
 pl_Wait2.Visible := True;
 Application.ProcessMessages;
 sysDelay(1);

 AdvColumnGrid1.row:=0;
 AdvColumnGrid1.ClearNormalCells;
 AdvColumnGrid1.RowCount:=1;

//기간
 v_from  :=  DateToStr2(DTPJ1.Date) ;
 v_to    :=  DateToStr2(DTPJ2.Date) ;

 if trim(ed_ID.Text) <> '' then
    v_ID  :=trim(ed_ID.Text)
 else
    v_ID  := 'N';

//1.기간전체합산 -start

 IF rb_sum.Checked = True THEN
  BEGIN
     Set_Record(AdvColumnGrid1);

      Rows := SEARCH_GBMOSALT(v_from           ,
                              v_to             ,
                              v_ID             ,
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
                              va_HOLI_ALW      ,
                              va_OT_ALW        ,
                              va_FAMLY_ALW     ,
                              va_BNS           ,
                              va_OTHER_PY2     ,
                              va_STVAC_BON     ,
                              va_SPC_BNS       ,
                              va_NPEN_DCSN     ,
                              va_TVAC_BON      ,
                              va_INCENTIVE     ,
                              va_PY_T_SUM      ,
                              va_CA_PY_T_SUM   ,
                              va_MIN_PY_T_SUM  ,
                              va_ID            ,
                              va_SSN           ,
                              va_SELF_DEVELOP
                              );
                                                                                          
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
            AdvColumnGrid1.Cells[ 9, i + 1] :=FormatFloat('#,#0', va_PYMT_BON[i]    ); // 기본급
            AdvColumnGrid1.Cells[10, i + 1] :=FormatFloat('#,#0', va_DUTY_ALW[i]    ); // 직제수당
            AdvColumnGrid1.Cells[11, i + 1] :=FormatFloat('#,#0', va_OTH5_ALW[i]    ); // 장애인진료수당
            AdvColumnGrid1.Cells[12, i + 1] :=FormatFloat('#,#0', va_HOLI_ALW[i]    ); // 휴일수당
            AdvColumnGrid1.Cells[13, i + 1] :=FormatFloat('#,#0', va_OT_ALW[i]      ); // 시간외수당
            AdvColumnGrid1.Cells[14, i + 1] :=FormatFloat('#,#0', va_FAMLY_ALW[i]   ); // 가족수당
            AdvColumnGrid1.Cells[15, i + 1] :=FormatFloat('#,#0', va_BNS[i]         ); // 성과수당
            AdvColumnGrid1.Cells[16, i + 1] :=FormatFloat('#,#0', va_OTHER_PY2[i]   ); // 기타지급
            AdvColumnGrid1.Cells[17, i + 1] :=FormatFloat('#,#0', va_STVAC_BON[i]   ); // 여름휴가비
            AdvColumnGrid1.Cells[18, i + 1] :=FormatFloat('#,#0', va_SPC_BNS[i]     ); // 선택적복지수당
            AdvColumnGrid1.Cells[19, i + 1] :=FormatFloat('#,#0', va_NPEN_DCSN[i]   ); // 연월차수당
            AdvColumnGrid1.Cells[20, i + 1] :=FormatFloat('#,#0', va_TVAC_BON[i]    ); // 명절휴가비
            AdvColumnGrid1.Cells[21, i + 1] :=FormatFloat('#,#0', va_INCENTIVE[i]   ); // 격려금
            AdvColumnGrid1.Cells[22, i + 1] :=FormatFloat('#,#0', va_PY_T_SUM [i]   );
            AdvColumnGrid1.Cells[23, i + 1] :=FormatFloat('#,#0', va_CA_PY_T_SUM[i] );
            AdvColumnGrid1.Cells[24, i + 1] :=FormatFloat('#,#0', va_MIN_PY_T_SUM[i]);
            AdvColumnGrid1.Cells[25, i + 1] :=va_SSN[i]                              ; // 주민등록번호
            AdvColumnGrid1.Cells[26, i + 1] :=FormatFloat('#,#0', va_SELF_DEVELOP[i]); // 자기개발비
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
                              va_HOLI_ALW      ,
                              va_OT_ALW        ,
                              va_FAMLY_ALW     ,
                              va_BNS           ,
                              va_OTHER_PY2     ,
                              va_STVAC_BON     ,
                              va_SPC_BNS       ,
                              va_NPEN_DCSN     ,
                              va_TVAC_BON      ,
                              va_INCENTIVE     ,
                              va_PY_T_SUM      ,
                              va_CA_PY_T_SUM   ,
                              va_MIN_PY_T_SUM  ,
                              va_ID            ,
                              va_SSN           ,
                              va_SELF_DEVELOP
                              );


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
            AdvColumnGrid1.Cells[10, i + 1] := FormatFloat('#,#0', va_PYMT_BON[i]    ); // 기본급
            AdvColumnGrid1.Cells[11, i + 1] := FormatFloat('#,#0', va_DUTY_ALW[i]    ); // 직제수당
            AdvColumnGrid1.Cells[12, i + 1] := FormatFloat('#,#0', va_OTH5_ALW[i]    ); // 장애인진료수당
            AdvColumnGrid1.Cells[13, i + 1] := FormatFloat('#,#0', va_HOLI_ALW[i]    ); // 휴일수당
            AdvColumnGrid1.Cells[14, i + 1] := FormatFloat('#,#0', va_OT_ALW[i]      ); // 시간외수당
            AdvColumnGrid1.Cells[15, i + 1] := FormatFloat('#,#0', va_FAMLY_ALW[i]   ); // 가족수당
            AdvColumnGrid1.Cells[16, i + 1] := FormatFloat('#,#0', va_BNS[i]         ); // 성과수당
            AdvColumnGrid1.Cells[17, i + 1] := FormatFloat('#,#0', va_OTHER_PY2[i]   ); // 기타지급
            AdvColumnGrid1.Cells[18, i + 1] := FormatFloat('#,#0', va_STVAC_BON[i]   ); // 여름휴가비
            AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0', va_SPC_BNS[i]     ); // 선택적복지수당
            AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0', va_NPEN_DCSN[i]   ); // 연월차수당
            AdvColumnGrid1.Cells[21, i + 1] := FormatFloat('#,#0', va_TVAC_BON[i]    ); // 명절휴가비
            AdvColumnGrid1.Cells[22, i + 1] := FormatFloat('#,#0', va_INCENTIVE[i]   ); // 격려금
            AdvColumnGrid1.Cells[23, i + 1] := FormatFloat('#,#0', va_PY_T_SUM [i]   );
            AdvColumnGrid1.Cells[24, i + 1] := FormatFloat('#,#0', va_CA_PY_T_SUM[i] );
            AdvColumnGrid1.Cells[25, i + 1] := FormatFloat('#,#0', va_MIN_PY_T_SUM[i]);
            AdvColumnGrid1.Cells[26, i + 1] := va_SSN[i]                              ; // 주민등록번호
            AdvColumnGrid1.Cells[27, i + 1] := FormatFloat('#,#0', va_SELF_DEVELOP[i]); // 자기개발비

            Inc(k);
            end;
           END;
        end;
  END;

  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault; //모래시계끝
end;


function TGB201113T.SEARCH_GBMOSALT(var v_from,v_to,v_ID :String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM  ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI ,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_HOLI_ALW ,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS   ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_TVAC_BON ,va_INCENTIVE,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID, va_SSN , va_SELF_DEVELOP
                                 :Variant  ) :  LongInt;

begin


         With GBDMS.Query Do Begin
          Close;
          SQL.Clear;
          SQl.Add('select  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM      ');
          SQl.Add('       ,Y.NM      ,Y.JAJIC   ,Y.JAGI                              ');
          SQl.Add('       ,SUM(Y.PYMT_BON )    PYMT_BON                              ');
          SQl.Add('       ,SUM(Y.DUTY_ALW   )  DUTY_ALW                              ');
          SQl.Add('       ,SUM(Y.OTH5_ALW)     OTH5_ALW                              ');
          SQl.Add('       ,SUM(Y.HOLI_ALW   )  HOLI_ALW                              ');
          SQl.Add('       ,SUM(Y.OT_ALW     )  OT_ALW                                ');
          SQl.Add('       ,SUM(Y.FAMLY_ALW )   FAMLY_ALW                             ');
          SQl.Add('       ,SUM(Y.BNS )         BNS                                   ');
          SQl.Add('       ,SUM(Y.OTHER_PY2 )   OTHER_PY2                             ');
          SQl.Add('       ,SUM(Y.STVAC_BON )   STVAC_BON                             ');
          SQl.Add('       ,SUM(Y.SPC_BNS )     SPC_BNS                               ');
          SQl.Add('       ,SUM(Y.NPEN_DCSN )   NPEN_DCSN                             ');
          SQl.Add('       ,SUM(Y.TVAC_BON )    TVAC_BON                              ');
          SQl.Add('       ,SUM(Y.INCENTIVE)    INCENTIVE                             ');
          SQl.Add('       ,SUM(Y.PY_T_SUM )    PY_T_SUM                              ');
          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.OTHER_PY2+Y.STVAC_BON +Y.SPC_BNS+Y.NPEN_DCSN+Y.TVAC_BON+Y.INCENTIVE+Y.SELF_DEVELOP) CA_PY_T_SUM                      ');
          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.OTHER_PY2+Y.STVAC_BON +Y.SPC_BNS+Y.NPEN_DCSN+Y.TVAC_BON+Y.INCENTIVE+Y.SELF_DEVELOP) ) MIN_PY_T_SUM    ');
          SQl.Add('       ,Y.ID                                                      ');
          SQl.Add('       ,Y.SSN                                                     ');
          SQl.Add('       ,SUM(Y.SELF_DEVELOP)    SELF_DEVELOP                       ');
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
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급        */                  ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당      */                  ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/                  ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당      */                  ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당    */                  ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당      */                  ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당      */                  ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급      */                  ');
          SQl.Add('       ,SUM(X.STVAC_BON )   STVAC_BON  /*여름휴가비    */                  ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/                  ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당    */                  ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비    */                  ');
          SQl.Add('       ,SUM(X.INCENTIVE)    INCENTIVE  /*격려금(2020.01.13 오성진쌤요청)*/ ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/                        ');
          SQl.Add('       ,SUM(X.SELF_DEVELOP) SELF_DEVELOP  /*자기개발비(2021.11 김수민쌤요청)*/ ');
          SQl.Add(' From (                                                                    ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                    ');
          SQl.Add('      ,A.PY_DT ,B.SSN                                                      ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')      OLD_ID                                 ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                             ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON     /*기본급        */        ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW     /*직제수당      */        ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW     /*장애인진료수당*/        ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW     /*휴일수당      */        ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW       /*시간외수당    */        ');               
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW    /*가족수당      */        ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS          /*성과수당      */        ');
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2    /*기타지급      */        ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))  STVAC_BON    /*여름휴가비    */        ');               
          SQl.Add('      ,SUM(isnull(A.WFARE_ALW,0))   SPC_BNS      /*선택적복지수당*/        ');               
          SQl.Add('      ,SUM(isnull(A.NOREST_ALW,0) ) NPEN_DCSN    /*연월차수당    */        ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON     /*명절휴가비    */        ');
          SQl.Add('      ,SUM(isnull(A.INCENTIVE,0))   INCENTIVE    /*격려금(2020.01.13 오성진쌤요청)  */ ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                               ');
          SQl.Add('      ,SUM(isnull(A.SELF_DEVELOP, 0))  SELF_DEVELOP /*자기개발비(2021.11 김수민쌤요청) */ ');
          SQl.Add('  FROM GBCAMOSALT A , GBSALBCT B                                           ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                     ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                              ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                  ');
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
          SQl.Add('         ,Y.NM      ,Y.JAJIC   ,Y.JAGI   ,Y.ID  ,Y.SSN                                                         ');
          SQl.Add('order by Y.DEPT_NM                                                                                             ');
        //GBDMS.Query.SQL.SaveToFile('C:\insacount.TXT');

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
       Value_Inserts(GBDMS.Query, 11, va_HOLI_ALW     );
       Value_Inserts(GBDMS.Query, 12, va_OT_ALW       );
       Value_Inserts(GBDMS.Query, 13, va_FAMLY_ALW    );
       Value_Inserts(GBDMS.Query, 14, va_BNS          );
       Value_Inserts(GBDMS.Query, 15, va_OTHER_PY2    );
       Value_Inserts(GBDMS.Query, 16, va_STVAC_BON    );
       Value_Inserts(GBDMS.Query, 17, va_SPC_BNS      );
       Value_Inserts(GBDMS.Query, 18, va_NPEN_DCSN    );
       Value_Inserts(GBDMS.Query, 19, va_TVAC_BON     );
       Value_Inserts(GBDMS.Query, 20, va_INCENTIVE    );
       Value_Inserts(GBDMS.Query, 21, va_PY_T_SUM     );
       Value_Inserts(GBDMS.Query, 22, va_CA_PY_T_SUM  );
       Value_Inserts(GBDMS.Query, 23, va_MIN_PY_T_SUM );
       Value_Inserts(GBDMS.Query, 24, va_ID           );
       Value_Inserts(GBDMS.Query, 25, va_SSN          );
       Value_Inserts(GBDMS.Query, 26, va_SELF_DEVELOP );

      Result := RecordCount;
    end;
end;


function TGB201113T.SEARCH_GBMOSALT1(var v_from,v_to,v_ID :String ;
                             var  va_DEPT_NM  ,va_COST_NM  ,va_JOB_NM   ,va_DUTY_NM ,va_POSK_NM ,va_NM          ,va_JAJIC ,va_JAGI , va_PY_DT, va_PY_CD,
                                  va_PYMT_BON ,va_DUTY_ALW ,va_OTH5_ALW ,va_HOLI_ALW ,va_OT_ALW  ,va_FAMLY_ALW   ,va_BNS   ,va_OTHER_PY2,va_STVAC_BON  ,
                                  va_SPC_BNS  ,va_NPEN_DCSN,va_TVAC_BON ,va_INCENTIVE,va_PY_T_SUM ,va_CA_PY_T_SUM ,va_MIN_PY_T_SUM ,va_ID, va_SSN, va_SELF_DEVELOP
                                 :Variant  ) :  LongInt;

begin


         With GBDMS.Query Do Begin
          Close;
          SQL.Clear;
          SQl.Add('select  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM      ');
          SQl.Add('       ,Y.NM      ,Y.JAJIC   ,Y.JAGI ,Y.PY_DT,Y.PY_CD             ');
          SQl.Add('       ,SUM(Y.PYMT_BON )    PYMT_BON                              ');
          SQl.Add('       ,SUM(Y.DUTY_ALW   )  DUTY_ALW                              ');
          SQl.Add('       ,SUM(Y.OTH5_ALW)     OTH5_ALW                              ');
          SQl.Add('       ,SUM(Y.HOLI_ALW   )  HOLI_ALW                              ');
          SQl.Add('       ,SUM(Y.OT_ALW     )  OT_ALW                                ');
          SQl.Add('       ,SUM(Y.FAMLY_ALW )   FAMLY_ALW                             ');
          SQl.Add('       ,SUM(Y.BNS )         BNS                                   ');
          SQl.Add('       ,SUM(Y.OTHER_PY2 )   OTHER_PY2                             ');
          SQl.Add('       ,SUM(Y.STVAC_BON )   STVAC_BON                             ');
          SQl.Add('       ,SUM(Y.SPC_BNS )     SPC_BNS                               ');
          SQl.Add('       ,SUM(Y.NPEN_DCSN )   NPEN_DCSN                             ');
          SQl.Add('       ,SUM(Y.TVAC_BON )    TVAC_BON                              ');
          SQl.Add('       ,SUM(Y.INCENTIVE)    INCENTIVE                             ');
          SQl.Add('       ,SUM(Y.PY_T_SUM )    PY_T_SUM                              ');
          SQl.Add('       ,SUM(Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.OTHER_PY2+Y.STVAC_BON +Y.SPC_BNS+Y.NPEN_DCSN+Y.TVAC_BON+Y.INCENTIVE+Y.SELF_DEVELOP) CA_PY_T_SUM                      ');
          SQl.Add('       ,SUM(Y.PY_T_SUM - (Y.PYMT_BON +Y.DUTY_ALW+Y.OTH5_ALW+Y.HOLI_ALW+Y.OT_ALW +Y.FAMLY_ALW+Y.BNS+Y.OTHER_PY2+Y.STVAC_BON +Y.SPC_BNS+Y.NPEN_DCSN+Y.TVAC_BON+Y.INCENTIVE+Y.SELF_DEVELOP) ) MIN_PY_T_SUM     ');
          SQl.Add('       ,Y.ID                                                      ');
          SQl.Add('       ,Y.SSN                                                     ');
          SQl.Add('       ,SUM(Y.SELF_DEVELOP)    SELF_DEVELOP                       ');
          SQl.Add('from (                                                                            ');
          SQl.Add('Select   max(B.DEPT_NM)          DEPT_NM                                          ');
          SQl.Add('       , max(Y.DEPT_NM)          COST_NM                                          ');
          SQl.Add('       , max(Z.CODNAME)          JOB_NM                                           ');
          SQl.Add('       , max(O.CODNAME)          DUTY_NM                                                                       ');
          SQl.Add('       , max(P.CODNAME)          POSK_NM                                                                       ');
          SQl.Add('       , X.NM                    NM                                                                            ');
          SQl.Add('       , X.ID                    ID                                                                            ');
          SQl.Add('       , X.SSN                   SSN       , X.PY_DT,X.PY_CD                                                   ');
          SQl.Add('       , case when isnull(A.RET_DTE,''99999999'') <> ''99999999'' then ''퇴직'' else ''재직'' end   JAJIC      ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''.''+  substring(A.IN_DTE,5,2)+''.''+ substring(A.IN_DTE,7,2)  +''~''+       ');
          SQl.Add('         substring(A.RET_DTE,1,4)+''.''+  substring(A.RET_DTE,5,2)+''.''+ substring(A.RET_DTE,7,2)      JAGI   ');
          SQl.Add('       ,SUM(X.PYMT_BON )    PYMT_BON   /*기본급        */                  ');
          SQl.Add('       ,SUM(X.DUTY_ALW   )  DUTY_ALW   /*직제수당      */                  ');
          SQl.Add('       ,SUM(X.OTH5_ALW)     OTH5_ALW   /*장애인진료수당*/                  ');
          SQl.Add('       ,SUM(X.HOLI_ALW   )  HOLI_ALW   /*휴일수당      */                  ');
          SQl.Add('       ,SUM(X.OT_ALW     )  OT_ALW     /*시간외수당    */                  ');
          SQl.Add('       ,SUM(X.FAMLY_ALW )   FAMLY_ALW  /*가족수당      */                  ');
          SQl.Add('       ,SUM(X.BNS )         BNS        /*성과수당      */                  ');
          SQl.Add('       ,SUM(X.OTHER_PY2)    OTHER_PY2  /*기타지급      */                  ');
          SQl.Add('       ,SUM(X.STVAC_BON )   STVAC_BON  /*여름휴가비    */                  ');
          SQl.Add('       ,SUM(X.SPC_BNS )     SPC_BNS    /*선택적복지수당*/                  ');
          SQl.Add('       ,SUM(X.NPEN_DCSN )   NPEN_DCSN  /*연월차수당    */                  ');
          SQl.Add('       ,SUM(X.TVAC_BON )    TVAC_BON   /*명절휴가비    */                  ');
          SQl.Add('       ,SUM(X.INCENTIVE)    INCENTIVE  /*격려금(2020.01.13 오성진쌤요청)*/ ');
          SQl.Add('       ,SUM(X.PY_T_SUM )    PY_T_SUM   /*급여총액*/                        ');
          SQl.Add('       ,SUM(X.SELF_DEVELOP) SELF_DEVELOP  /*자기개발비(2023.11 김수민쌤요청)*/ ');
          SQl.Add(' From (                                                                    ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD                    ');
          SQl.Add('      ,A.PY_DT ,B.SSN   ,A.PY_CD                                           ');
          SQl.Add('      ,isnull(B.OLD_ID,''XX'')      OLD_ID                                 ');
          SQl.Add('      ,max(A.CU_DUTY_CD)            CU_DUTY_CD                             ');
          SQl.Add('      ,SUM(isnull(A.PYMT_BON,0))    PYMT_BON     /*기본급        */        ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW     /*직제수당      */        ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW     /*장애인진료수당*/        ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW     /*휴일수당      */        ');               
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW       /*시간외수당    */        ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW    /*가족수당      */        ');
          SQl.Add('      ,SUM(isnull(A.BNS,0))         BNS          /*성과수당      */        ');               
          SQl.Add('      ,SUM(isnull(A.OTHER_PY2,0))   OTHER_PY2    /*기타지급      */        ');
          SQl.Add('      ,SUM(isnull(A.STVAC_BON ,0))  STVAC_BON    /*여름휴가비    */        ');               
          SQl.Add('      ,SUM(isnull(A.WFARE_ALW,0))   SPC_BNS      /*선택적복지수당*/        ');               
          SQl.Add('      ,SUM(isnull(A.NOREST_ALW,0) ) NPEN_DCSN    /*연월차수당    */        ');
          SQl.Add('      ,SUM(isnull(A.TVAC_BON,0))    TVAC_BON     /*명절휴가비    */        ');               
          SQl.Add('      ,SUM(isnull(A.INCENTIVE,0))   INCENTIVE    /*격려금(2020.01.13 오성진쌤요청)  */ ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM                               ');
          SQl.Add('      ,SUM(isnull(A.SELF_DEVELOP,0))  SELF_DEVELOP /*자기개발비(2023.11 김수민쌤요청)*/ ');
          SQl.Add('  FROM GBCAMOSALT A , GBSALBCT B                                           ');
          SQl.Add('  WHERE A.ID   *= B.ID                                                     ');
          SQl.Add('    AND A.PY_DT >=''' + copy(v_from,1,8)+ '''                              ');
          SQl.Add('    AND A.PY_DT <=''' + copy(v_to,1,8)+ '''                                ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                  ');
         end;
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,B.COST_UNT_CD,A.PY_DT ,A.PY_CD , B.SSN,isnull(B.OLD_ID,''XX'')    ');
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
          SQl.Add('Group By  X.NM ,X.ID ,X.SSN  , A.IN_DTE,A.RET_DTE , X.PY_DT,X.PY_CD                                            ');
          SQl.Add(')  Y                                                                                                           ');
          SQl.Add('group by  Y.DEPT_NM ,Y.COST_NM ,Y.JOB_NM ,Y.DUTY_NM ,Y.POSK_NM                                                 ');
          SQl.Add('         ,Y.NM      ,Y.JAJIC   ,Y.JAGI   ,Y.ID  ,Y.SSN,Y.PY_DT,Y.PY_CD                                         ');
          SQl.Add('order by Y.DEPT_NM                                                                                             ');
      //  GBDMS.Query.SQL.SaveToFile('C:\insacount.TXT');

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
       Value_Inserts(GBDMS.Query, 17, va_OTHER_PY2    );
       Value_Inserts(GBDMS.Query, 18, va_STVAC_BON    );
       Value_Inserts(GBDMS.Query, 19, va_SPC_BNS      );
       Value_Inserts(GBDMS.Query, 20, va_NPEN_DCSN    );
       Value_Inserts(GBDMS.Query, 21, va_TVAC_BON     );
       Value_Inserts(GBDMS.Query, 22, va_INCENTIVE    );
       Value_Inserts(GBDMS.Query, 23, va_PY_T_SUM     );
       Value_Inserts(GBDMS.Query, 24, va_CA_PY_T_SUM  );
       Value_Inserts(GBDMS.Query, 25, va_MIN_PY_T_SUM );
       Value_Inserts(GBDMS.Query, 26, va_ID           );
       Value_Inserts(GBDMS.Query, 27, va_SSN          );
       Value_Inserts(GBDMS.Query, 28, va_SELF_DEVELOP );
      Result := RecordCount;
    end;
end;


procedure TGB201113T.bt_excelClick(Sender: TObject);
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

           xlsheet.Name := '소급차액'+ i_fromdate +' ~ '+  i_todate;

        xl.Visible := True;

      xlsheet.Cells[1, 25]:= '출력시간:' ;
      xlsheet.Cells[1, 26]:= formatdatetime('yyyy/mm/dd hh:mm', Now());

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

end.
