unit GB6120T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,comobj, ActiveX,
  DB, ADODB;

type
  TGB6120S = class(TForm)
    GroupBox1: TGroupBox;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    GroupBox2: TGroupBox;
    rb_TA: TRadioButton;
    rb_MID: TRadioButton;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DTPJ1: TDateTimePicker;
    DTPJ2: TDateTimePicker;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    ed_ID: TEdit;
    AQuery: TADOQuery;
    rb_CH: TRadioButton;
    AdvColumnGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    procedure FormShow(Sender: TObject);
    procedure bt_closeClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  function getBeForeMonth(bfMonth, sDate: string): string;
  function SEARCH_GBRETIRT(var v_from,v_to,v_ID :String ;
                           var  va_ID     ,va_NM         ,va_COST_UNT_CD  ,va_JOBTYPE_CD  ,va_SSN
                           ,va_ADRESS     ,va_ADJMT_DT   ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
                           ,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
                           ,va_AVR_SALARY ,va_DAY
                           ,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
                           ,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
                           ,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
                           ,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
                           ,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
                           ,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1                :Variant  ) :  LongInt;

  function SEARCH_GBRETMIT (var v_from,v_to,v_ID :String ;
                            var  va_ID     ,va_NM         ,va_COST_UNT_CD  ,va_JOBTYPE_CD  ,va_SSN
                            ,va_ADRESS     ,va_ADJMT_DT   ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
                            ,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
                            ,va_AVR_SALARY ,va_DAY
                            ,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
                            ,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
                            ,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
                            ,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
                            ,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
                            ,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1                :Variant  ) :  LongInt;

  function SEARCH_GBRETIRT_CH(var v_from,v_to,v_ID :String ;
                               var  va_ID     ,va_NM         ,va_COST_UNT_CD  ,va_JOBTYPE_CD  ,va_SSN
                               ,va_ADRESS     ,va_ADJMT_DT   ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
                               ,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
                               ,va_AVR_SALARY ,va_DAY
                               ,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
                               ,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
                               ,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
                               ,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
                               ,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
                               ,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1                :Variant  ) :  LongInt;





  public
    { Public declarations }
  end;

var
  GB6120S: TGB6120S;

implementation

uses mUtils,   comfunc,   GBDMT,   GASPLHT;
{$R *.dfm}

procedure TGB6120S.FormShow(Sender: TObject);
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

procedure TGB6120S.bt_closeClick(Sender: TObject);
begin
 close;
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

function TGB6120S.getBeForeMonth(bfMonth, sDate: string): string;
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

procedure Set_Record(Sender: TStringGrid);
begin
   GB6120S.AdvColumnGrid1.Cells[ 0,0] := ''                    ;
   GB6120S.AdvColumnGrid1.Cells[ 1,0] := '사    번'            ;
   GB6120S.AdvColumnGrid1.Cells[ 2,0] := '성    명'            ;
   GB6120S.AdvColumnGrid1.Cells[ 3,0] := '소속부서'            ;
   GB6120S.AdvColumnGrid1.Cells[ 4,0] := '직    종'            ;
   GB6120S.AdvColumnGrid1.Cells[ 5,0] := '주민등록번호'        ;
   GB6120S.AdvColumnGrid1.Cells[ 6,0] := '주    소'            ;
   GB6120S.AdvColumnGrid1.Cells[ 7,0] := '퇴직일자'            ;
   GB6120S.AdvColumnGrid1.Cells[ 8,0] := '재직기간'            ;
   GB6120S.AdvColumnGrid1.Cells[ 9,0] := '근 속 년'            ;
   GB6120S.AdvColumnGrid1.Cells[10,0] := '근속개월'            ;
   GB6120S.AdvColumnGrid1.Cells[11,0] := '중간정산일'          ;
   GB6120S.AdvColumnGrid1.Cells[12,0] := '퇴직금단수제적용기간';
   GB6120S.AdvColumnGrid1.Cells[13,0] := '퇴 직 금'            ;
   GB6120S.AdvColumnGrid1.Cells[14,0] := '급 여 계'            ;
   GB6120S.AdvColumnGrid1.Cells[15,0] := '상 여 계'            ;
   GB6120S.AdvColumnGrid1.Cells[16,0] := '평균임금'            ;
   GB6120S.AdvColumnGrid1.Cells[17,0] := '일    수'            ;

   GB6120S.AdvColumnGrid1.Cells[18,0] := '년월(1)'             ;
   GB6120S.AdvColumnGrid1.Cells[19,0] := '기본급여(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[20,0] := '직책수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[21,0] := '장애인진료수당(1)'   ;
   GB6120S.AdvColumnGrid1.Cells[22,0] := '가족수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[23,0] := '시간외수당(1)'       ;
   GB6120S.AdvColumnGrid1.Cells[24,0] := '성과수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[25,0] := '선택적복지수당(1)'   ;
   GB6120S.AdvColumnGrid1.Cells[26,0] := '연월차수당(1)';      ;

   GB6120S.AdvColumnGrid1.Cells[27,0] := '년월(2)'             ;
   GB6120S.AdvColumnGrid1.Cells[28,0] := '기본급여(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[29,0] := '직책수당(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[30,0] := '장애인진료수당(2)'   ;
   GB6120S.AdvColumnGrid1.Cells[31,0] := '가족수당(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[32,0] := '시간외수당(2)'       ;
   GB6120S.AdvColumnGrid1.Cells[33,0] := '성과수당(2)';        ;
   GB6120S.AdvColumnGrid1.Cells[34,0] := '선택적복지수당(2)'   ;
   GB6120S.AdvColumnGrid1.Cells[35,0] := '연월차수당(2)';      ;

   GB6120S.AdvColumnGrid1.Cells[36,0] := '년월(3)'             ;
   GB6120S.AdvColumnGrid1.Cells[37,0] := '기본급여(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[38,0] := '직책수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[39,0] := '장애인진료수당(3)'   ;
   GB6120S.AdvColumnGrid1.Cells[40,0] := '가족수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[41,0] := '시간외수당(3)'       ;
   GB6120S.AdvColumnGrid1.Cells[42,0] := '성과수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[43,0] := '선택적복지수당(3)'   ;
   GB6120S.AdvColumnGrid1.Cells[44,0] := '연월차수당(3)'       ;
end ;

procedure Set_Record1(Sender: TStringGrid);
begin
   GB6120S.AdvColumnGrid1.Cells[ 0,0] := ''                    ;
   GB6120S.AdvColumnGrid1.Cells[ 1,0] := '사    번'            ;
   GB6120S.AdvColumnGrid1.Cells[ 2,0] := '성    명'            ;
   GB6120S.AdvColumnGrid1.Cells[ 3,0] := '소속부서'            ;
   GB6120S.AdvColumnGrid1.Cells[ 4,0] := '직    종'            ;
   GB6120S.AdvColumnGrid1.Cells[ 5,0] := '주민등록번호'        ;
   GB6120S.AdvColumnGrid1.Cells[ 6,0] := '주    소'            ;
   GB6120S.AdvColumnGrid1.Cells[ 7,0] := '중간정산일자'      ;
   GB6120S.AdvColumnGrid1.Cells[ 8,0] := '재직기간'            ;
   GB6120S.AdvColumnGrid1.Cells[ 9,0] := '근 속 년'            ;
   GB6120S.AdvColumnGrid1.Cells[10,0] := '근속개월'            ;
   GB6120S.AdvColumnGrid1.Cells[11,0] := '직전중간정산일'          ;
   GB6120S.AdvColumnGrid1.Cells[12,0] := '퇴직금단수제적용기간';
   GB6120S.AdvColumnGrid1.Cells[13,0] := '중간퇴직금'          ;
   GB6120S.AdvColumnGrid1.Cells[14,0] := '급 여 계'            ;
   GB6120S.AdvColumnGrid1.Cells[15,0] := '상 여 계'            ;
   GB6120S.AdvColumnGrid1.Cells[16,0] := '평균임금'            ;
   GB6120S.AdvColumnGrid1.Cells[17,0] := '일    수'            ;

   GB6120S.AdvColumnGrid1.Cells[18,0] := '년월(1)'             ;
   GB6120S.AdvColumnGrid1.Cells[19,0] := '기본급여(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[20,0] := '직책수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[21,0] := '장애인진료수당(1)'   ;
   GB6120S.AdvColumnGrid1.Cells[22,0] := '가족수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[23,0] := '시간외수당(1)'       ;
   GB6120S.AdvColumnGrid1.Cells[24,0] := '성과수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[25,0] := '선택적복지수당(1)'   ;
   GB6120S.AdvColumnGrid1.Cells[26,0] := '연월차수당(1)';      ;

   GB6120S.AdvColumnGrid1.Cells[27,0] := '년월(2)'             ;
   GB6120S.AdvColumnGrid1.Cells[28,0] := '기본급여(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[29,0] := '직책수당(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[30,0] := '장애인진료수당(2)'   ;
   GB6120S.AdvColumnGrid1.Cells[31,0] := '가족수당(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[32,0] := '시간외수당(2)'       ;
   GB6120S.AdvColumnGrid1.Cells[33,0] := '성과수당(2)';        ;
   GB6120S.AdvColumnGrid1.Cells[34,0] := '선택적복지수당(2)'   ;
   GB6120S.AdvColumnGrid1.Cells[35,0] := '연월차수당(2)';      ;

   GB6120S.AdvColumnGrid1.Cells[36,0] := '년월(3)'             ;
   GB6120S.AdvColumnGrid1.Cells[37,0] := '기본급여(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[38,0] := '직책수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[39,0] := '장애인진료수당(3)'   ;
   GB6120S.AdvColumnGrid1.Cells[40,0] := '가족수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[41,0] := '시간외수당(3)'       ;
   GB6120S.AdvColumnGrid1.Cells[42,0] := '성과수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[43,0] := '선택적복지수당(3)'   ;
   GB6120S.AdvColumnGrid1.Cells[44,0] := '연월차수당(3)'       ;
end ;

procedure Set_Record2(Sender: TStringGrid);
begin
   GB6120S.AdvColumnGrid1.Cells[ 0,0] := ''                    ;
   GB6120S.AdvColumnGrid1.Cells[ 1,0] := '사    번'            ;
   GB6120S.AdvColumnGrid1.Cells[ 2,0] := '성    명'            ;
   GB6120S.AdvColumnGrid1.Cells[ 3,0] := '소속부서'            ;
   GB6120S.AdvColumnGrid1.Cells[ 4,0] := '직    종'            ;
   GB6120S.AdvColumnGrid1.Cells[ 5,0] := '주민등록번호'        ;
   GB6120S.AdvColumnGrid1.Cells[ 6,0] := '주    소'            ;
   GB6120S.AdvColumnGrid1.Cells[ 7,0] := '충당금산정일자'      ;
   GB6120S.AdvColumnGrid1.Cells[ 8,0] := '재직기간'            ;
   GB6120S.AdvColumnGrid1.Cells[ 9,0] := '근 속 년'            ;
   GB6120S.AdvColumnGrid1.Cells[10,0] := '근속개월'            ;
   GB6120S.AdvColumnGrid1.Cells[11,0] := '중간정산일'          ;
   GB6120S.AdvColumnGrid1.Cells[12,0] := '퇴직금단수제적용기간';
   GB6120S.AdvColumnGrid1.Cells[13,0] := '퇴직충당금'          ;
   GB6120S.AdvColumnGrid1.Cells[14,0] := '급 여 계'            ;
   GB6120S.AdvColumnGrid1.Cells[15,0] := '상 여 계'            ;
   GB6120S.AdvColumnGrid1.Cells[16,0] := '평균임금'            ;
   GB6120S.AdvColumnGrid1.Cells[17,0] := '일    수'            ;

   GB6120S.AdvColumnGrid1.Cells[18,0] := '년월(1)'             ;
   GB6120S.AdvColumnGrid1.Cells[19,0] := '기본급여(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[20,0] := '직책수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[21,0] := '장애인진료수당(1)'   ;
   GB6120S.AdvColumnGrid1.Cells[22,0] := '가족수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[23,0] := '시간외수당(1)'       ;
   GB6120S.AdvColumnGrid1.Cells[24,0] := '성과수당(1)'         ;
   GB6120S.AdvColumnGrid1.Cells[25,0] := '선택적복지수당(1)'   ;
   GB6120S.AdvColumnGrid1.Cells[26,0] := '연월차수당(1)';      ;

   GB6120S.AdvColumnGrid1.Cells[27,0] := '년월(2)'             ;
   GB6120S.AdvColumnGrid1.Cells[28,0] := '기본급여(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[29,0] := '직책수당(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[30,0] := '장애인진료수당(2)'   ;
   GB6120S.AdvColumnGrid1.Cells[31,0] := '가족수당(2)'         ;
   GB6120S.AdvColumnGrid1.Cells[32,0] := '시간외수당(2)'       ;
   GB6120S.AdvColumnGrid1.Cells[33,0] := '성과수당(2)';        ;
   GB6120S.AdvColumnGrid1.Cells[34,0] := '선택적복지수당(2)'   ;
   GB6120S.AdvColumnGrid1.Cells[35,0] := '연월차수당(2)';      ;

   GB6120S.AdvColumnGrid1.Cells[36,0] := '년월(3)'             ;
   GB6120S.AdvColumnGrid1.Cells[37,0] := '기본급여(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[38,0] := '직책수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[39,0] := '장애인진료수당(3)'   ;
   GB6120S.AdvColumnGrid1.Cells[40,0] := '가족수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[41,0] := '시간외수당(3)'       ;
   GB6120S.AdvColumnGrid1.Cells[42,0] := '성과수당(3)'         ;
   GB6120S.AdvColumnGrid1.Cells[43,0] := '선택적복지수당(3)'   ;
   GB6120S.AdvColumnGrid1.Cells[44,0] := '연월차수당(3)'       ;
end ;

procedure TGB6120S.bt_excelClick(Sender: TObject);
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

      if rb_TA.Checked =true then
         begin
         xlsheet.Name := '퇴직금 '+ i_fromdate +' ~ '+  i_todate  ;
         xlsheet.Cells[1, 1]:= '퇴직금' ;
         end
      else if rb_MID.Checked =true then
         begin
         xlsheet.Name := '중간정산'+ i_fromdate +' ~ '+  i_todate ;
         xlsheet.Cells[1, 1]:= '중간정산' ;
         end
      else if rb_CH.Checked =true then
         begin
         xlsheet.Name := '퇴직충당금'+ i_fromdate +' ~ '+  i_todate    ;
         xlsheet.Cells[1, 1]:= '퇴직충당금'
         end;

        xl.Visible := True;

      xlsheet.Cells[1, 60]:= '출력시간:' ;
      xlsheet.Cells[1, 61]:= formatdatetime('yyyy/mm/dd hh:mm', Now());

        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
             //   if (jj>=1) and (jj < 2) then
             //  xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
             //else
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

procedure TGB6120S.bt_searchClick(Sender: TObject);
var
v_from, v_to,v_ID :string;
i,rows,k : longint;
 va_ID         ,va_INM        ,va_ICOST_UNT_CD ,va_IJOBTYPE_CD ,va_SSN
,va_ADRESS     ,va_JMT_DT     ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
,va_AVR_SALARY ,va_DAY
,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1  :variant;

begin
 pl_Wait2.Visible := True;
 Application.ProcessMessages;
 sysDelay(1);  // sysDelay있어야 pl_Wait2가 보인다.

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

//1.퇴직금리스트 -start
 IF rb_TA.Checked = True THEN
  BEGIN
     Set_Record(AdvColumnGrid1);
      Rows := SEARCH_GBRETIRT(v_from
                             ,v_to
                             ,v_ID
                             ,va_ID
                             ,va_INM
                             ,va_ICOST_UNT_CD
                             ,va_IJOBTYPE_CD
                             ,va_SSN
                             ,va_ADRESS
                             ,va_JMT_DT
                             ,va_JAJIC
                             ,va_ACCU_YR
                             ,va_ACCU_MON
                             ,va_MIDDTE
                             ,va_DAN
                             ,va_RET_MONY
                             ,va_TSUDANG_ALW
                             ,va_TBNS_ALW
                             ,va_AVR_SALARY
                             ,va_DAY
                             ,va_MON3
                             ,va_BASIC_PY3
                             ,va_DUTY_ALW3
                             ,va_OTH5_ALW3
                             ,va_FAMLY_ALW3
                             ,va_OT_ALW3
                             ,va_BNS3
                             ,va_SPC_BNS3
                             ,va_NOREST_ALW3
                             ,va_MON2
                             ,va_BASIC_PY2
                             ,va_DUTY_ALW2
                             ,va_OTH5_ALW2
                             ,va_FAMLY_ALW2
                             ,va_OT_ALW2
                             ,va_BNS2
                             ,va_SPC_BNS2
                             ,va_NOREST_ALW2
                             ,va_MON1
                             ,va_BASIC_PY1
                             ,va_DUTY_ALW1
                             ,va_OTH5_ALW1
                             ,va_FAMLY_ALW1
                             ,va_OT_ALW1
                             ,va_BNS1
                             ,va_SPC_BNS1
                             ,va_NOREST_ALW1  );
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
            AdvColumnGrid1.Cells[ 0, i + 1] :=  IntToStr(k)                           ;
            AdvColumnGrid1.Cells[ 1, i + 1] :=  va_ID[i]                              ; // 사    번                  
            AdvColumnGrid1.Cells[ 2, i + 1] :=  va_INM[i]                             ; // 성    명                  
            AdvColumnGrid1.Cells[ 3, i + 1] :=  va_ICOST_UNT_CD[i]                    ; // 소속부서                  
            AdvColumnGrid1.Cells[ 4, i + 1] :=  va_IJOBTYPE_CD[i]                     ; // 직    종                  
            AdvColumnGrid1.Cells[ 5, i + 1] :=  va_SSN[i]                             ; // 주민등록번호              
            AdvColumnGrid1.Cells[ 6, i + 1] :=  va_ADRESS[i]                          ; // 주    소                  
            AdvColumnGrid1.Cells[ 7, i + 1] :=  va_JMT_DT[i]                          ; // 퇴직일자                  
            AdvColumnGrid1.Cells[ 8, i + 1] :=  va_JAJIC[i]                           ; // 재직기간                  
            AdvColumnGrid1.Cells[ 9, i + 1] :=  va_ACCU_YR[i]                         ; // 근 속 년                  
            AdvColumnGrid1.Cells[10, i + 1] :=  va_ACCU_MON[i]                        ; // 근속개월                  
            AdvColumnGrid1.Cells[11, i + 1] :=  va_MIDDTE[i]                          ; // 중간정산일                
            AdvColumnGrid1.Cells[12, i + 1] :=  va_DAN[i]                             ; // 퇴직금단수제적용기간      
            AdvColumnGrid1.Cells[13, i + 1] :=  FormatFloat('#,#0',va_RET_MONY[i]    ); // 퇴 직 금                  
            AdvColumnGrid1.Cells[14, i + 1] :=  FormatFloat('#,#0',va_TSUDANG_ALW[i] ); // 급 여 계                  
            AdvColumnGrid1.Cells[15, i + 1] :=  FormatFloat('#,#0',va_TBNS_ALW[i]    ); // 상 여 계                  
            AdvColumnGrid1.Cells[16, i + 1] :=  FormatFloat('#,#0',va_AVR_SALARY[i]  ); // 평균임금                  
            AdvColumnGrid1.Cells[17, i + 1] :=  va_DAY[i]                             ; // 일    수                  

            AdvColumnGrid1.Cells[18, i + 1] := va_MON3[i]                           ;  // 년월(3)
            AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0', va_BASIC_PY3[i]  ); // 기본급여(3)
            AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0', va_DUTY_ALW3[i]  ); // 직책수당(3)
            AdvColumnGrid1.Cells[21, i + 1] := FormatFloat('#,#0', va_OTH5_ALW3[i]  ); // 장애인진료수당(3)
            AdvColumnGrid1.Cells[22, i + 1] := FormatFloat('#,#0', va_FAMLY_ALW3[i] ); // 가족수당(3)
            AdvColumnGrid1.Cells[23, i + 1] := FormatFloat('#,#0', va_OT_ALW3[i]    ); // 시간외수당(3)
            AdvColumnGrid1.Cells[24, i + 1] := FormatFloat('#,#0', va_BNS3[i]       ); // 성과수당(3)
            AdvColumnGrid1.Cells[25, i + 1] := FormatFloat('#,#0', va_SPC_BNS3[i]   ); // 선택적복지수당(3)
            AdvColumnGrid1.Cells[26, i + 1] := FormatFloat('#,#0', va_NOREST_ALW3[i]); // 연월차수당(3)

            AdvColumnGrid1.Cells[27, i + 1] :=  va_MON2[i]                           ;  // 년월(2)
            AdvColumnGrid1.Cells[28, i + 1] :=  FormatFloat('#,#0', va_BASIC_PY2[i]  ); // 기본급여(2)
            AdvColumnGrid1.Cells[29, i + 1] :=  FormatFloat('#,#0', va_DUTY_ALW2[i]  ); // 직책수당(2)
            AdvColumnGrid1.Cells[30, i + 1] :=  FormatFloat('#,#0', va_OTH5_ALW2[i]  ); // 장애인진료수당(2)
            AdvColumnGrid1.Cells[31, i + 1] :=  FormatFloat('#,#0', va_FAMLY_ALW2[i] ); // 가족수당(2)
            AdvColumnGrid1.Cells[32, i + 1] :=  FormatFloat('#,#0', va_OT_ALW2[i]    ); // 시간외수당(2)
            AdvColumnGrid1.Cells[33, i + 1] :=  FormatFloat('#,#0', va_BNS2[i]       ); // 성과수당(2)               
            AdvColumnGrid1.Cells[34, i + 1] :=  FormatFloat('#,#0', va_SPC_BNS2[i]   ); // 선택적복지수당(2)         
            AdvColumnGrid1.Cells[35, i + 1] :=  FormatFloat('#,#0', va_NOREST_ALW2[i]); // 연월차수당(2)

            AdvColumnGrid1.Cells[36, i + 1] :=  va_MON1[i]                            ; // 년월(1)                   
            AdvColumnGrid1.Cells[37, i + 1] :=  FormatFloat('#,#0', va_BASIC_PY1[i]  ); // 기본급여(1)
            AdvColumnGrid1.Cells[38, i + 1] :=  FormatFloat('#,#0', va_DUTY_ALW1[i]  ); // 직책수당(1)               
            AdvColumnGrid1.Cells[39, i + 1] :=  FormatFloat('#,#0', va_OTH5_ALW1[i]  ); // 장애인진료수당(1)
            AdvColumnGrid1.Cells[40, i + 1] :=  FormatFloat('#,#0', va_FAMLY_ALW1[i] ); // 가족수당(1)
            AdvColumnGrid1.Cells[41, i + 1] :=  FormatFloat('#,#0', va_OT_ALW1[i]    ); // 시간외수당(1)             
            AdvColumnGrid1.Cells[42, i + 1] :=  FormatFloat('#,#0', va_BNS1[i]       ); // 성과수당(1)               
            AdvColumnGrid1.Cells[43, i + 1] :=  FormatFloat('#,#0', va_SPC_BNS1[i]   ); // 선택적복지수당(1)         
            AdvColumnGrid1.Cells[44, i + 1] :=  FormatFloat('#,#0', va_NOREST_ALW1[i]); // 연월차수당(1)

            Inc(k);
            end;
           END;
        end;
  END
//1.퇴직금리스트 -end
//2.중간정산리스트  -start
 ELSE IF rb_MID.Checked = True THEN
  BEGIN
    Set_Record1(AdvColumnGrid1);
      Rows := SEARCH_GBRETMIT(v_from
                             ,v_to
                             ,v_ID
                             ,va_ID
                             ,va_INM
                             ,va_ICOST_UNT_CD
                             ,va_IJOBTYPE_CD
                             ,va_SSN
                             ,va_ADRESS
                             ,va_JMT_DT
                             ,va_JAJIC
                             ,va_ACCU_YR
                             ,va_ACCU_MON
                             ,va_MIDDTE
                             ,va_DAN
                             ,va_RET_MONY
                             ,va_TSUDANG_ALW
                             ,va_TBNS_ALW
                             ,va_AVR_SALARY
                             ,va_DAY
                             ,va_MON3
                             ,va_BASIC_PY3
                             ,va_DUTY_ALW3
                             ,va_OTH5_ALW3
                             ,va_FAMLY_ALW3
                             ,va_OT_ALW3
                             ,va_BNS3
                             ,va_SPC_BNS3
                             ,va_NOREST_ALW3
                             ,va_MON2
                             ,va_BASIC_PY2
                             ,va_DUTY_ALW2
                             ,va_OTH5_ALW2
                             ,va_FAMLY_ALW2
                             ,va_OT_ALW2
                             ,va_BNS2
                             ,va_SPC_BNS2
                             ,va_NOREST_ALW2
                             ,va_MON1
                             ,va_BASIC_PY1
                             ,va_DUTY_ALW1
                             ,va_OTH5_ALW1
                             ,va_FAMLY_ALW1
                             ,va_OT_ALW1
                             ,va_BNS1
                             ,va_SPC_BNS1
                             ,va_NOREST_ALW1  );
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
            AdvColumnGrid1.Cells[ 0, i + 1] :=  IntToStr(k)                           ;
            AdvColumnGrid1.Cells[ 1, i + 1] :=  va_ID[i]                              ; // 사    번                  
            AdvColumnGrid1.Cells[ 2, i + 1] :=  va_INM[i]                             ; // 성    명                  
            AdvColumnGrid1.Cells[ 3, i + 1] :=  va_ICOST_UNT_CD[i]                    ; // 소속부서                  
            AdvColumnGrid1.Cells[ 4, i + 1] :=  va_IJOBTYPE_CD[i]                     ; // 직    종                  
            AdvColumnGrid1.Cells[ 5, i + 1] :=  va_SSN[i]                             ; // 주민등록번호              
            AdvColumnGrid1.Cells[ 6, i + 1] :=  va_ADRESS[i]                          ; // 주    소                  
            AdvColumnGrid1.Cells[ 7, i + 1] :=  va_JMT_DT[i]                          ; // 퇴직일자                  
            AdvColumnGrid1.Cells[ 8, i + 1] :=  va_JAJIC[i]                           ; // 재직기간                  
            AdvColumnGrid1.Cells[ 9, i + 1] :=  va_ACCU_YR[i]                         ; // 근 속 년                  
            AdvColumnGrid1.Cells[10, i + 1] :=  va_ACCU_MON[i]                        ; // 근속개월                  
            AdvColumnGrid1.Cells[11, i + 1] :=  va_MIDDTE[i]                          ; // 중간정산일                
            AdvColumnGrid1.Cells[12, i + 1] :=  va_DAN[i]                             ; // 퇴직금단수제적용기간      
            AdvColumnGrid1.Cells[13, i + 1] :=  FormatFloat('#,#0',va_RET_MONY[i]    ); // 퇴 직 금                  
            AdvColumnGrid1.Cells[14, i + 1] :=  FormatFloat('#,#0',va_TSUDANG_ALW[i] ); // 급 여 계                  
            AdvColumnGrid1.Cells[15, i + 1] :=  FormatFloat('#,#0',va_TBNS_ALW[i]    ); // 상 여 계                  
            AdvColumnGrid1.Cells[16, i + 1] :=  FormatFloat('#,#0',va_AVR_SALARY[i]  ); // 평균임금                  
            AdvColumnGrid1.Cells[17, i + 1] :=  va_DAY[i]                             ; // 일    수                  

            AdvColumnGrid1.Cells[18, i + 1] := va_MON3[i]                           ;  // 년월(3)
            AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0', va_BASIC_PY3[i]  ); // 기본급여(3)
            AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0', va_DUTY_ALW3[i]  ); // 직책수당(3)
            AdvColumnGrid1.Cells[21, i + 1] := FormatFloat('#,#0', va_OTH5_ALW3[i]  ); // 장애인진료수당(3)
            AdvColumnGrid1.Cells[22, i + 1] := FormatFloat('#,#0', va_FAMLY_ALW3[i] ); // 가족수당(3)
            AdvColumnGrid1.Cells[23, i + 1] := FormatFloat('#,#0', va_OT_ALW3[i]    ); // 시간외수당(3)
            AdvColumnGrid1.Cells[24, i + 1] := FormatFloat('#,#0', va_BNS3[i]       ); // 성과수당(3)
            AdvColumnGrid1.Cells[25, i + 1] := FormatFloat('#,#0', va_SPC_BNS3[i]   ); // 선택적복지수당(3)
            AdvColumnGrid1.Cells[26, i + 1] := FormatFloat('#,#0', va_NOREST_ALW3[i]); // 연월차수당(3)

            AdvColumnGrid1.Cells[27, i + 1] :=  va_MON2[i]                           ;  // 년월(2)
            AdvColumnGrid1.Cells[28, i + 1] :=  FormatFloat('#,#0', va_BASIC_PY2[i]  ); // 기본급여(2)
            AdvColumnGrid1.Cells[29, i + 1] :=  FormatFloat('#,#0', va_DUTY_ALW2[i]  ); // 직책수당(2)
            AdvColumnGrid1.Cells[30, i + 1] :=  FormatFloat('#,#0', va_OTH5_ALW2[i]  ); // 장애인진료수당(2)
            AdvColumnGrid1.Cells[31, i + 1] :=  FormatFloat('#,#0', va_FAMLY_ALW2[i] ); // 가족수당(2)
            AdvColumnGrid1.Cells[32, i + 1] :=  FormatFloat('#,#0', va_OT_ALW2[i]    ); // 시간외수당(2)
            AdvColumnGrid1.Cells[33, i + 1] :=  FormatFloat('#,#0', va_BNS2[i]       ); // 성과수당(2)               
            AdvColumnGrid1.Cells[34, i + 1] :=  FormatFloat('#,#0', va_SPC_BNS2[i]   ); // 선택적복지수당(2)         
            AdvColumnGrid1.Cells[35, i + 1] :=  FormatFloat('#,#0', va_NOREST_ALW2[i]); // 연월차수당(2)

            AdvColumnGrid1.Cells[36, i + 1] :=  va_MON1[i]                            ; // 년월(1)                   
            AdvColumnGrid1.Cells[37, i + 1] :=  FormatFloat('#,#0', va_BASIC_PY1[i]  ); // 기본급여(1)
            AdvColumnGrid1.Cells[38, i + 1] :=  FormatFloat('#,#0', va_DUTY_ALW1[i]  ); // 직책수당(1)               
            AdvColumnGrid1.Cells[39, i + 1] :=  FormatFloat('#,#0', va_OTH5_ALW1[i]  ); // 장애인진료수당(1)
            AdvColumnGrid1.Cells[40, i + 1] :=  FormatFloat('#,#0', va_FAMLY_ALW1[i] ); // 가족수당(1)
            AdvColumnGrid1.Cells[41, i + 1] :=  FormatFloat('#,#0', va_OT_ALW1[i]    ); // 시간외수당(1)             
            AdvColumnGrid1.Cells[42, i + 1] :=  FormatFloat('#,#0', va_BNS1[i]       ); // 성과수당(1)               
            AdvColumnGrid1.Cells[43, i + 1] :=  FormatFloat('#,#0', va_SPC_BNS1[i]   ); // 선택적복지수당(1)         
            AdvColumnGrid1.Cells[44, i + 1] :=  FormatFloat('#,#0', va_NOREST_ALW1[i]); // 연월차수당(1)

            Inc(k);
            end;
           END;
        end;
  END
//2.중간정산리스트 -end

//3.퇴직충당금리스트 -start
  ELSE IF   rb_CH.Checked = True THEN
  BEGIN
      Set_Record2(AdvColumnGrid1);
      Rows := SEARCH_GBRETIRT_CH(v_from
                                 ,v_to
                                 ,v_ID
                                 ,va_ID
                                 ,va_INM
                                 ,va_ICOST_UNT_CD
                                 ,va_IJOBTYPE_CD
                                 ,va_SSN
                                 ,va_ADRESS
                                 ,va_JMT_DT
                                 ,va_JAJIC
                                 ,va_ACCU_YR
                                 ,va_ACCU_MON
                                 ,va_MIDDTE
                                 ,va_DAN
                                 ,va_RET_MONY
                                 ,va_TSUDANG_ALW
                                 ,va_TBNS_ALW
                                 ,va_AVR_SALARY
                                 ,va_DAY
                                 ,va_MON3
                                 ,va_BASIC_PY3
                                 ,va_DUTY_ALW3
                                 ,va_OTH5_ALW3
                                 ,va_FAMLY_ALW3
                                 ,va_OT_ALW3
                                 ,va_BNS3
                                 ,va_SPC_BNS3
                                 ,va_NOREST_ALW3
                                 ,va_MON2
                                 ,va_BASIC_PY2
                                 ,va_DUTY_ALW2
                                 ,va_OTH5_ALW2
                                 ,va_FAMLY_ALW2
                                 ,va_OT_ALW2
                                 ,va_BNS2
                                 ,va_SPC_BNS2
                                 ,va_NOREST_ALW2
                                 ,va_MON1
                                 ,va_BASIC_PY1
                                 ,va_DUTY_ALW1
                                 ,va_OTH5_ALW1
                                 ,va_FAMLY_ALW1
                                 ,va_OT_ALW1
                                 ,va_BNS1
                                 ,va_SPC_BNS1
                                 ,va_NOREST_ALW1  );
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
            AdvColumnGrid1.Cells[ 0, i + 1] :=  IntToStr(k)                           ;
            AdvColumnGrid1.Cells[ 1, i + 1] :=  va_ID[i]                              ; // 사    번                  
            AdvColumnGrid1.Cells[ 2, i + 1] :=  va_INM[i]                             ; // 성    명                  
            AdvColumnGrid1.Cells[ 3, i + 1] :=  va_ICOST_UNT_CD[i]                    ; // 소속부서                  
            AdvColumnGrid1.Cells[ 4, i + 1] :=  va_IJOBTYPE_CD[i]                     ; // 직    종                  
            AdvColumnGrid1.Cells[ 5, i + 1] :=  va_SSN[i]                             ; // 주민등록번호              
            AdvColumnGrid1.Cells[ 6, i + 1] :=  va_ADRESS[i]                          ; // 주    소                  
            AdvColumnGrid1.Cells[ 7, i + 1] :=  va_JMT_DT[i]                          ; // 퇴직일자                  
            AdvColumnGrid1.Cells[ 8, i + 1] :=  va_JAJIC[i]                           ; // 재직기간                  
            AdvColumnGrid1.Cells[ 9, i + 1] :=  va_ACCU_YR[i]                         ; // 근 속 년                  
            AdvColumnGrid1.Cells[10, i + 1] :=  va_ACCU_MON[i]                        ; // 근속개월                  
            AdvColumnGrid1.Cells[11, i + 1] :=  va_MIDDTE[i]                          ; // 중간정산일                
            AdvColumnGrid1.Cells[12, i + 1] :=  va_DAN[i]                             ; // 퇴직금단수제적용기간
            AdvColumnGrid1.Cells[13, i + 1] :=  FormatFloat('#,#0',va_RET_MONY[i]    ); // 퇴 직 금
            AdvColumnGrid1.Cells[14, i + 1] :=  FormatFloat('#,#0',va_TSUDANG_ALW[i] ); // 급 여 계
            AdvColumnGrid1.Cells[15, i + 1] :=  FormatFloat('#,#0',va_TBNS_ALW[i]    ); // 상 여 계
            AdvColumnGrid1.Cells[16, i + 1] :=  FormatFloat('#,#0',va_AVR_SALARY[i]  ); // 평균임금                  
            AdvColumnGrid1.Cells[17, i + 1] :=  va_DAY[i]                             ; // 일    수

            AdvColumnGrid1.Cells[18, i + 1] := va_MON3[i]                           ;  // 년월(3)
            AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0', va_BASIC_PY3[i]  ); // 기본급여(3)
            AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0', va_DUTY_ALW3[i]  ); // 직책수당(3)
            AdvColumnGrid1.Cells[21, i + 1] := FormatFloat('#,#0', va_OTH5_ALW3[i]  ); // 장애인진료수당(3)
            AdvColumnGrid1.Cells[22, i + 1] := FormatFloat('#,#0', va_FAMLY_ALW3[i] ); // 가족수당(3)
            AdvColumnGrid1.Cells[23, i + 1] := FormatFloat('#,#0', va_OT_ALW3[i]    ); // 시간외수당(3)
            AdvColumnGrid1.Cells[24, i + 1] := FormatFloat('#,#0', va_BNS3[i]       ); // 성과수당(3)
            AdvColumnGrid1.Cells[25, i + 1] := FormatFloat('#,#0', va_SPC_BNS3[i]   ); // 선택적복지수당(3)
            AdvColumnGrid1.Cells[26, i + 1] := FormatFloat('#,#0', va_NOREST_ALW3[i]); // 연월차수당(3)

            AdvColumnGrid1.Cells[27, i + 1] :=  va_MON2[i]                           ;  // 년월(2)
            AdvColumnGrid1.Cells[28, i + 1] :=  FormatFloat('#,#0', va_BASIC_PY2[i]  ); // 기본급여(2)
            AdvColumnGrid1.Cells[29, i + 1] :=  FormatFloat('#,#0', va_DUTY_ALW2[i]  ); // 직책수당(2)
            AdvColumnGrid1.Cells[30, i + 1] :=  FormatFloat('#,#0', va_OTH5_ALW2[i]  ); // 장애인진료수당(2)
            AdvColumnGrid1.Cells[31, i + 1] :=  FormatFloat('#,#0', va_FAMLY_ALW2[i] ); // 가족수당(2)
            AdvColumnGrid1.Cells[32, i + 1] :=  FormatFloat('#,#0', va_OT_ALW2[i]    ); // 시간외수당(2)
            AdvColumnGrid1.Cells[33, i + 1] :=  FormatFloat('#,#0', va_BNS2[i]       ); // 성과수당(2)               
            AdvColumnGrid1.Cells[34, i + 1] :=  FormatFloat('#,#0', va_SPC_BNS2[i]   ); // 선택적복지수당(2)         
            AdvColumnGrid1.Cells[35, i + 1] :=  FormatFloat('#,#0', va_NOREST_ALW2[i]); // 연월차수당(2)

            AdvColumnGrid1.Cells[36, i + 1] :=  va_MON1[i]                            ; // 년월(1)                   
            AdvColumnGrid1.Cells[37, i + 1] :=  FormatFloat('#,#0', va_BASIC_PY1[i]  ); // 기본급여(1)
            AdvColumnGrid1.Cells[38, i + 1] :=  FormatFloat('#,#0', va_DUTY_ALW1[i]  ); // 직책수당(1)               
            AdvColumnGrid1.Cells[39, i + 1] :=  FormatFloat('#,#0', va_OTH5_ALW1[i]  ); // 장애인진료수당(1)
            AdvColumnGrid1.Cells[40, i + 1] :=  FormatFloat('#,#0', va_FAMLY_ALW1[i] ); // 가족수당(1)
            AdvColumnGrid1.Cells[41, i + 1] :=  FormatFloat('#,#0', va_OT_ALW1[i]    ); // 시간외수당(1)             
            AdvColumnGrid1.Cells[42, i + 1] :=  FormatFloat('#,#0', va_BNS1[i]       ); // 성과수당(1)               
            AdvColumnGrid1.Cells[43, i + 1] :=  FormatFloat('#,#0', va_SPC_BNS1[i]   ); // 선택적복지수당(1)         
            AdvColumnGrid1.Cells[44, i + 1] :=  FormatFloat('#,#0', va_NOREST_ALW1[i]); // 연월차수당(1)

            Inc(k);
            end;
           END;
        end;
  END ;
//3.퇴직충당금리스트 -end


  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault;

end;

function TGB6120S.SEARCH_GBRETIRT(var v_from,v_to,v_ID :String ;
                           var  va_ID     ,va_NM         ,va_COST_UNT_CD  ,va_JOBTYPE_CD  ,va_SSN
                           ,va_ADRESS     ,va_ADJMT_DT   ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
                           ,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
                           ,va_AVR_SALARY ,va_DAY
                           ,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
                           ,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
                           ,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
                           ,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
                           ,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
                           ,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1                :Variant  ) :  LongInt;


begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

//1.퇴직금리스트
     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('  Select y.ID                                  /*사번*/                               ');
          SQl.Add('        ,y.NM                                  /*성명*/                               ');
          SQl.Add('        ,y.COST_UNT_CD                         /*소속부서*/                           ');
          SQl.Add('        ,y.JOBTYPE_CD                          /*직종*/                               ');
          SQl.Add('        ,y.SSN                                 /*주민번호*/                           ');
          SQl.Add('        ,y.ADRESS                              /*주소*/                               ');
          SQl.Add('        ,substring(y.ADJMT_DT,1,4)+''.''+                                             ');
          SQl.Add('         substring(y.ADJMT_DT,5,2)+''.''+                                             ');
          SQl.Add('         substring(y.ADJMT_DT,7,2)       ADJMT_DT                                     ');
          SQl.Add('        ,y.JAJIC                               /*재직기간*/                           ');
          SQl.Add('        ,y.ACCU_YR                             /*재직년*/                             ');
          SQl.Add('        ,y.ACCU_MON                            /*재직월*/                             ');
          SQl.Add('        ,y.MIDDTE                               /*중간정산*/                          ');
          SQl.Add('        ,y.DAN                                 /*퇴직금 단수제 적용기간*/             ');
          SQl.Add('        ,isnull(y.RET_MONY,0)     RET_MONY     /*퇴직금*/                             ');
          SQl.Add('        ,isnull(y.TSUDANG_ALW ,0) TSUDANG_ALW  /*급여계*/                             ');
          SQl.Add('        ,isnull(y.TBNS_ALW,0)     TBNS_ALW     /*상여계*/                             ');
          SQl.Add('        ,isnull(y.AVR_SALARY,0)   AVR_SALARY   /*평균임금*/                           ');
          SQl.Add('        ,y.DAY                                 /*퇴직금근무일수*/                     ');
          SQl.Add('         /*세번째 달*/                                                                ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.PY_YM       else ''0'' end ) MON3            ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.BASIC_PY    else 0 end ) BASIC_PY3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.DUTY_ALW    else 0 end ) DUTY_ALW3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.OTH5_ALW    else 0 end ) OTH5_ALW3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW3          ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.OT_ALW      else 0 end ) OT_ALW3             ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.BNS         else 0 end ) BNS3                ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.SPC_BNS     else 0 end ) SPC_BNS3            ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.NOREST_ALW  else 0 end ) NOREST_ALW3         ');
          SQl.Add('         /*두번째 달*/                                                                ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.PY_YM       else ''0'' end ) MON2            ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.BASIC_PY    else 0 end ) BASIC_PY2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.DUTY_ALW    else 0 end ) DUTY_ALW2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.OTH5_ALW    else 0 end ) OTH5_ALW2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW2          ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.OT_ALW      else 0 end ) OT_ALW2             ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.BNS         else 0 end ) BNS2                ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.SPC_BNS     else 0 end ) SPC_BNS2            ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.NOREST_ALW  else 0 end ) NOREST_ALW2         ');
          SQl.Add('          /*첫번째 달*/                                                               ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.PY_YM       else ''0'' end ) MON1            ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.BASIC_PY    else 0 end ) BASIC_PY1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.DUTY_ALW    else 0 end ) DUTY_ALW1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.OTH5_ALW    else 0 end ) OTH5_ALW1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW1          ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.OT_ALW      else 0 end ) OT_ALW1             ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.BNS         else 0 end ) BNS1                ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.SPC_BNS     else 0 end ) SPC_BNS1            ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.NOREST_ALW  else 0 end ) NOREST_ALW1         ');
          SQl.Add('  From (                                                                              ');
          SQl.Add('  select a.ID,a.ADJMT_DT,a.PY_YM                                                      ');
          SQl.Add('        ,isnull(a.BASIC_PY,0)   BASIC_PY     /*기본급여*/                             ');
          SQl.Add('        ,isnull(a.DUTY_ALW,0)   DUTY_ALW     /*직책수당*/                             ');
          SQl.Add('        ,isnull(a.OTH5_ALW,0)   OTH5_ALW     /*장애인진료수당*/                       ');
          SQl.Add('        ,isnull(a.FAMLY_ALW,0)  FAMLY_ALW    /*가족수당*/                             ');
          SQl.Add('        ,isnull(a.OT_ALW,0) +                                                         ');
          SQl.Add('         isnull(a.HOLI_ALW,0)   OT_ALW       /*시간외수당*/                           ');
          SQl.Add('        ,isnull(a.BNS,0)        BNS          /*성과수당*/                             ');
          SQl.Add('        ,isnull(a.SPC_BNS,0)    SPC_BNS      /*선택적복지수당*/                       ');
          SQl.Add('        ,isnull(a.NOREST_ALW,0) NOREST_ALW   /*연월차수당*/                           ');
          SQl.Add('        ,seq = (select count(*) + 1 from GBRETDTT b where b.PY_YM < a.PY_YM           ');
          SQl.Add('                and  a.ID        = b.ID                                               ');
          SQl.Add('                and  a.ADJMT_DT  = b.ADJMT_DT )                                       ');
          SQl.Add('  from GBRETDTT a                                                                     ');
          SQl.Add('  ) x,                                                                                ');
          SQl.Add('  (select a.ID                                  /*사번*/                              ');
          SQl.Add('        ,a.NM                                  /*성명*/                               ');
          SQl.Add('        ,b.DEPT_NM   COST_UNT_CD               /*소속부서*/                           ');
          SQl.Add('        ,c.CODNAME  JOBTYPE_CD                 /*직종*/                               ');
          SQl.Add('        ,substring(a.SSN,1,6) +''-''+                                                 ');
          SQl.Add('         substring(a.SSN,7,7)  SSN             /*주민번호*/                           ');
          SQl.Add('        ,a.ADDR+a.RET_RSN    ADRESS            /*주소*/                               ');
          SQl.Add('        ,a.ADJMT_DT                                                                   ');
          SQl.Add('        ,substring(a.IN_HOSPI_DT,1,4)+''.''+                                          ');
          SQl.Add('         substring(a.IN_HOSPI_DT,5,2)+''.''+                                          ');
          SQl.Add('         substring(a.IN_HOSPI_DT,7,2)                                                 ');
          SQl.Add('        +''~''+                                                                       ');
          SQl.Add('         substring(a.ADJMT_DT,1,4)+''.''+                                             ');
          SQl.Add('         substring(a.ADJMT_DT,5,2)+''.''+                                             ');
          SQl.Add('         substring(a.ADJMT_DT,7,2) JAJIC                                              ');
          SQl.Add('                                               /*재직기간*/                           ');
          SQl.Add('        ,a.ACCU_YR                             /*재직년*/                             ');
          SQl.Add('        ,a.ACCU_MON                            /*재직월*/                             ');
          SQl.Add('        ,substring(a.MID_RET_DT,1,4)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,7,2)  MIDDTE                                          ');
          SQl.Add('                                               /*중간정산*/                           ');
          SQl.Add('        ,substring(a.MID_RET_DT,1,4)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,7,2)                                                  ');
          SQl.Add('        +''~''+                                                                       ');
          SQl.Add('         substring(a.ADJMT_DT,1,4)+''.''+                                             ');
          SQl.Add('         substring(a.ADJMT_DT,5,2)+''.''+                                             ');
          SQl.Add('         substring(a.ADJMT_DT,7,2)   DAN       /*퇴직금 단수제 적용기간*/             ');
          SQl.Add('        ,a.RET_MONY                            /*퇴직금*/                             ');
          SQl.Add('        ,a.TSUDANG_ALW                         /*급여계*/                             ');
          SQl.Add('        ,a.TBNS_ALW                            /*상여계*/                             ');
          SQl.Add('        ,a.AVR_SALARY                          /*평균임금*/                           ');
          SQl.Add('        ,datediff(dd,a.MID_RET_DT,a.ADJMT_DT)  DAY /*퇴직금근무일수*/                 ');  //T_WK_DAYS
          SQl.Add('  from  GBRETIRT a , CCDEPART  b ,CCCODEST c                                          ');
          SQl.Add('  where a.COST_UNT_CD  = b.DEPT_CD                                                    ');
          SQl.Add('  and   a.JOBTYPE_CD   = c.CCD                                                        ');
          SQl.Add('  and   c.CODEGUBN = ''005''                                                          ');
          SQl.Add('  ) y                                                                                 ');
          SQl.Add('Where  x.ID        = y.ID                                                             ');
          SQl.Add('And    x.ADJMT_DT  = y.ADJMT_DT                                                       ');
          SQl.Add('And    x.ADJMT_DT >= ''' + copy(v_from,1,8)+ '''                                      ');
          SQl.Add('And    x.ADJMT_DT <= ''' + copy(v_to,1,8)+ '''                                        ');
          if v_ID <> 'N' then
          begin
          SQl.Add('And ((y.ID ='''+v_ID+''') OR   (y.NM ='''+v_ID+''') )                                 ');
          end;
          SQl.Add('Group by y.ID     ,y.NM        ,y.COST_UNT_CD ,y.JOBTYPE_CD  ,y.SSN                   ');
          SQl.Add('        ,y.ADRESS ,y.ADJMT_DT  ,y.JAJIC       ,y.ACCU_YR     ,y.ACCU_MON              ');
          SQl.Add('        ,y.MIDDTE ,y.DAN       ,y.RET_MONY    ,y.TSUDANG_ALW ,y.TBNS_ALW              ');
          SQl.Add('        ,y.AVR_SALARY          ,y.DAY                                                 ');

      // AQuery.SQL.SaveToFile('C:\GBRETIRT.TXT');

        Open;

       Value_Insert(AQuery,  0, va_ID            );
       Value_Insert(AQuery,  1, va_NM            );
       Value_Insert(AQuery,  2, va_COST_UNT_CD   );
       Value_Insert(AQuery,  3, va_JOBTYPE_CD    );
       Value_Insert(AQuery,  4, va_SSN           );
       Value_Insert(AQuery,  5, va_ADRESS        );
       Value_Insert(AQuery,  6, va_ADJMT_DT      );
       Value_Insert(AQuery,  7, va_JAJIC         );
       Value_Insert(AQuery,  8, va_ACCU_YR       );
       Value_Insert(AQuery,  9, va_ACCU_MON      );
       Value_Insert(AQuery, 10, va_MIDDTE        );
       Value_Insert(AQuery, 11, va_DAN           );
       Value_Insert(AQuery, 12, va_RET_MONY      );
       Value_Insert(AQuery, 13, va_TSUDANG_ALW   );
       Value_Insert(AQuery, 14, va_TBNS_ALW      );
       Value_Insert(AQuery, 15, va_AVR_SALARY    );
       Value_Insert(AQuery, 16, va_DAY           );
       Value_Insert(AQuery, 17, va_MON3          );
       Value_Insert(AQuery, 18, va_BASIC_PY3     );
       Value_Insert(AQuery, 19, va_DUTY_ALW3     );
       Value_Insert(AQuery, 20, va_OTH5_ALW3     );
       Value_Insert(AQuery, 21, va_FAMLY_ALW3    );
       Value_Insert(AQuery, 22, va_OT_ALW3       );
       Value_Insert(AQuery, 23, va_BNS3          );
       Value_Insert(AQuery, 24, va_SPC_BNS3      );
       Value_Insert(AQuery, 25, va_NOREST_ALW3   );
       Value_Insert(AQuery, 26, va_MON2          );
       Value_Insert(AQuery, 27, va_BASIC_PY2     );
       Value_Insert(AQuery, 28, va_DUTY_ALW2     );
       Value_Insert(AQuery, 29, va_OTH5_ALW2     );
       Value_Insert(AQuery, 30, va_FAMLY_ALW2    );
       Value_Insert(AQuery, 31, va_OT_ALW2       );
       Value_Insert(AQuery, 32, va_BNS2          );
       Value_Insert(AQuery, 33, va_SPC_BNS2      );
       Value_Insert(AQuery, 34, va_NOREST_ALW2   );
       Value_Insert(AQuery, 35, va_MON1          );
       Value_Insert(AQuery, 36, va_BASIC_PY1     );
       Value_Insert(AQuery, 37, va_DUTY_ALW1     );
       Value_Insert(AQuery, 38, va_OTH5_ALW1     );
       Value_Insert(AQuery, 39, va_FAMLY_ALW1    );
       Value_Insert(AQuery, 40, va_OT_ALW1       );
       Value_Insert(AQuery, 41, va_BNS1          );
       Value_Insert(AQuery, 42, va_SPC_BNS1      );
       Value_Insert(AQuery, 43, va_NOREST_ALW1   );
                                                 
                                                 
      Result := RecordCount;                     
    end;                                         
      AQuery.Close;
      AQuery.Free;
end;

function TGB6120S.SEARCH_GBRETMIT(var v_from,v_to,v_ID :String ;
                                  var  va_ID     ,va_NM         ,va_COST_UNT_CD  ,va_JOBTYPE_CD  ,va_SSN
                                  ,va_ADRESS     ,va_ADJMT_DT   ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
                                  ,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
                                  ,va_AVR_SALARY ,va_DAY
                                  ,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
                                  ,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
                                  ,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
                                  ,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
                                  ,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
                                  ,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1                :Variant  ) :  LongInt;


begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

//2.중간리스트
     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('  Select y.ID                                  /*사번*/                               ');
          SQl.Add('        ,y.NM                                  /*성명*/                               ');
          SQl.Add('        ,y.COST_UNT_CD                         /*소속부서*/                           ');
          SQl.Add('        ,y.JOBTYPE_CD                          /*직종*/                               ');
          SQl.Add('        ,y.SSN                                 /*주민번호*/                           ');
          SQl.Add('        ,y.ADRESS                              /*주소*/                               ');
          SQl.Add('        ,substring(y.MID_RET_DT,1,4)+''.''+                                           ');
          SQl.Add('         substring(y.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(y.MID_RET_DT,7,2)       ADJMT_DT                                   ');
          SQl.Add('        ,y.JAJIC                               /*재직기간*/                           ');
          SQl.Add('        ,y.ACCU_YR                             /*재직년*/                             ');
          SQl.Add('        ,y.ACCU_MON                            /*재직월*/                             ');
          SQl.Add('        ,y.MIDDTE                               /*중간정산*/                          ');
          SQl.Add('        ,y.DAN                                 /*퇴직금 단수제 적용기간*/             ');
          SQl.Add('        ,isnull(y.RET_MONY,0)     RET_MONY     /*퇴직금*/                             ');
          SQl.Add('        ,isnull(y.TSUDANG_ALW ,0) TSUDANG_ALW  /*급여계*/                             ');
          SQl.Add('        ,isnull(y.TBNS_ALW,0)     TBNS_ALW     /*상여계*/                             ');
          SQl.Add('        ,isnull(y.AVR_SALARY,0)   AVR_SALARY   /*평균임금*/                           ');
          SQl.Add('        ,y.DAY                                 /*퇴직금근무일수*/                     ');
          SQl.Add('         /*세번째 달*/                                                                ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.PY_YM       else ''0'' end ) MON3            ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.BASIC_PY    else 0 end ) BASIC_PY3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.DUTY_ALW    else 0 end ) DUTY_ALW3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.OTH5_ALW    else 0 end ) OTH5_ALW3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW3          ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.OT_ALW      else 0 end ) OT_ALW3             ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.BNS         else 0 end ) BNS3                ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.SPC_BNS     else 0 end ) SPC_BNS3            ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.NOREST_ALW  else 0 end ) NOREST_ALW3         ');
          SQl.Add('         /*두번째 달*/                                                                ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.PY_YM       else ''0'' end ) MON2            ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.BASIC_PY    else 0 end ) BASIC_PY2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.DUTY_ALW    else 0 end ) DUTY_ALW2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.OTH5_ALW    else 0 end ) OTH5_ALW2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW2          ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.OT_ALW      else 0 end ) OT_ALW2             ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.BNS         else 0 end ) BNS2                ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.SPC_BNS     else 0 end ) SPC_BNS2            ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.NOREST_ALW  else 0 end ) NOREST_ALW2         ');
          SQl.Add('          /*첫번째 달*/                                                               ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.PY_YM       else ''0'' end ) MON1            ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.BASIC_PY    else 0 end ) BASIC_PY1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.DUTY_ALW    else 0 end ) DUTY_ALW1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.OTH5_ALW    else 0 end ) OTH5_ALW1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW1          ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.OT_ALW      else 0 end ) OT_ALW1             ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.BNS         else 0 end ) BNS1                ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.SPC_BNS     else 0 end ) SPC_BNS1            ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.NOREST_ALW  else 0 end ) NOREST_ALW1         ');
          SQl.Add('  From (                                                                              ');
          SQl.Add('  select a.ID,a.ADJMT_DT,a.PY_YM                                                      ');
          SQl.Add('        ,isnull(a.BASIC_PY,0)   BASIC_PY     /*기본급여*/                             ');
          SQl.Add('        ,isnull(a.DUTY_ALW,0)   DUTY_ALW     /*직책수당*/                             ');
          SQl.Add('        ,isnull(a.OTH5_ALW,0)   OTH5_ALW     /*장애인진료수당*/                       ');
          SQl.Add('        ,isnull(a.FAMLY_ALW,0)  FAMLY_ALW    /*가족수당*/                             ');
          SQl.Add('        ,isnull(a.OT_ALW,0) +                                                         ');
          SQl.Add('         isnull(a.HOLI_ALW,0)   OT_ALW       /*시간외수당*/                           ');
          SQl.Add('        ,isnull(a.BNS,0)        BNS          /*성과수당*/                             ');
          SQl.Add('        ,isnull(a.SPC_BNS,0)    SPC_BNS      /*선택적복지수당*/                       ');
          SQl.Add('        ,isnull(a.NOREST_ALW,0) NOREST_ALW   /*연월차수당*/                           ');
          SQl.Add('        ,seq = (select count(*) + 1 from GBRETDTT b where b.PY_YM < a.PY_YM           ');
          SQl.Add('                and  a.ID        = b.ID                                               ');
          SQl.Add('                and  a.ADJMT_DT  = b.ADJMT_DT )                                       ');
          SQl.Add('  from GBRETDTT a                                                                     ');
          SQl.Add('  ) x,                                                                                ');
          SQl.Add('  (select a.ID                                  /*사번*/                              ');
          SQl.Add('        ,a.NM                                  /*성명*/                               ');
          SQl.Add('        ,b.DEPT_NM   COST_UNT_CD               /*소속부서*/                           ');
          SQl.Add('        ,c.CODNAME  JOBTYPE_CD                 /*직종*/                               ');
          SQl.Add('        ,substring(a.SSN,1,6) +''-''+                                                 ');
          SQl.Add('         substring(a.SSN,7,7)  SSN             /*주민번호*/                           ');
          SQl.Add('        ,a.ADDR+a.RET_RSN    ADRESS            /*주소*/                               ');
          SQl.Add('        ,a.MID_RET_DT                                                                 ');
          SQl.Add('        ,a.ADJMT_DT                                                                   ');
          SQl.Add('        ,substring(a.IN_HOSPI_DT,1,4)+''.''+                                          ');
          SQl.Add('         substring(a.IN_HOSPI_DT,5,2)+''.''+                                          ');
          SQl.Add('         substring(a.IN_HOSPI_DT,7,2)                                                 ');
          SQl.Add('        +''~''+                                                                       ');
          SQl.Add('         substring(a.MID_RET_DT,1,4)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,7,2) JAJIC                                            ');
          SQl.Add('                                               /*재직기간*/                           ');
          SQl.Add('        ,a.ACCU_YR                             /*재직년*/                             ');
          SQl.Add('        ,a.ACCU_MON                            /*재직월*/                             ');
          SQl.Add('        , convert(char(4),convert(int,substring(a.MID_RET_DT,1,4))-1) +''.''+         ');
          SQl.Add('         substring(a.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,7,2)  MIDDTE                                          ');
          SQl.Add('                                               /*중간정산*/                           ');
          SQl.Add('        ,convert(char(4),convert(int,substring(a.MID_RET_DT,1,4))-1) +''.''+          ');
          SQl.Add('         substring(a.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,7,2)                                                  ');
          SQl.Add('        +''~''+                                                                       ');
          SQl.Add('         substring(a.MID_RET_DT,1,4)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,5,2)+''.''+                                           ');
          SQl.Add('         substring(a.MID_RET_DT,7,2)   DAN       /*퇴직금 단수제 적용기간*/           ');
          SQl.Add('        ,a.RET_MONY                            /*퇴직금*/                             ');
          SQl.Add('        ,a.TSUDANG_ALW                         /*급여계*/                             ');
          SQl.Add('        ,a.TBNS_ALW                            /*상여계*/                             ');
          SQl.Add('        ,a.AVR_SALARY                          /*평균임금*/                           ');
          SQl.Add('        ,365        DAY /*퇴직금근무일수*/                                            ');
        //SQl.Add('        ,datediff(dd,a.MID_RET_DT,a.ADJMT_DT)  DAY /*퇴직금근무일수*/                 ');
          SQl.Add('  from  GBRETMIT a , CCDEPART  b ,CCCODEST c                                          ');
          SQl.Add('  where a.COST_UNT_CD  = b.DEPT_CD                                                    ');
          SQl.Add('  and   a.JOBTYPE_CD   = c.CCD                                                        ');
          SQl.Add('  and   c.CODEGUBN = ''005''                                                          ');
          SQl.Add('  ) y                                                                                 ');
          SQl.Add('Where  x.ID        = y.ID                                                             ');
          SQl.Add('And    x.ADJMT_DT  = y.ADJMT_DT                                                       ');
          SQl.Add('And    x.ADJMT_DT >= ''' + copy(v_from,1,8)+ '''                                      ');
          SQl.Add('And    x.ADJMT_DT <= ''' + copy(v_to,1,8)+ '''                                        ');
          if v_ID <> 'N' then
          begin
          SQl.Add('And ((y.ID ='''+v_ID+''') OR   (y.NM ='''+v_ID+''') )                                 ');
          end;
          SQl.Add('Group by y.ID     ,y.NM        ,y.COST_UNT_CD ,y.JOBTYPE_CD  ,y.SSN                   ');
          SQl.Add('        ,y.ADRESS ,y.ADJMT_DT  ,y.JAJIC       ,y.ACCU_YR     ,y.ACCU_MON              ');
          SQl.Add('        ,y.MIDDTE ,y.DAN       ,y.RET_MONY    ,y.TSUDANG_ALW ,y.TBNS_ALW              ');
          SQl.Add('        ,y.AVR_SALARY          ,y.DAY                                                 ');

     //  AQuery.SQL.SaveToFile('C:\GBRETMIT.TXT');

        Open;

       Value_Insert(AQuery,  0, va_ID            );
       Value_Insert(AQuery,  1, va_NM            );
       Value_Insert(AQuery,  2, va_COST_UNT_CD   );
       Value_Insert(AQuery,  3, va_JOBTYPE_CD    );
       Value_Insert(AQuery,  4, va_SSN           );
       Value_Insert(AQuery,  5, va_ADRESS        );
       Value_Insert(AQuery,  6, va_ADJMT_DT      );
       Value_Insert(AQuery,  7, va_JAJIC         );
       Value_Insert(AQuery,  8, va_ACCU_YR       );
       Value_Insert(AQuery,  9, va_ACCU_MON      );
       Value_Insert(AQuery, 10, va_MIDDTE        );
       Value_Insert(AQuery, 11, va_DAN           );
       Value_Insert(AQuery, 12, va_RET_MONY      );
       Value_Insert(AQuery, 13, va_TSUDANG_ALW   );
       Value_Insert(AQuery, 14, va_TBNS_ALW      );
       Value_Insert(AQuery, 15, va_AVR_SALARY    );
       Value_Insert(AQuery, 16, va_DAY           );
       Value_Insert(AQuery, 17, va_MON3          );
       Value_Insert(AQuery, 18, va_BASIC_PY3     );
       Value_Insert(AQuery, 19, va_DUTY_ALW3     );
       Value_Insert(AQuery, 20, va_OTH5_ALW3     );
       Value_Insert(AQuery, 21, va_FAMLY_ALW3    );
       Value_Insert(AQuery, 22, va_OT_ALW3       );
       Value_Insert(AQuery, 23, va_BNS3          );
       Value_Insert(AQuery, 24, va_SPC_BNS3      );
       Value_Insert(AQuery, 25, va_NOREST_ALW3   );
       Value_Insert(AQuery, 26, va_MON2          );
       Value_Insert(AQuery, 27, va_BASIC_PY2     );
       Value_Insert(AQuery, 28, va_DUTY_ALW2     );
       Value_Insert(AQuery, 29, va_OTH5_ALW2     );
       Value_Insert(AQuery, 30, va_FAMLY_ALW2    );
       Value_Insert(AQuery, 31, va_OT_ALW2       );
       Value_Insert(AQuery, 32, va_BNS2          );
       Value_Insert(AQuery, 33, va_SPC_BNS2      );
       Value_Insert(AQuery, 34, va_NOREST_ALW2   );
       Value_Insert(AQuery, 35, va_MON1          );
       Value_Insert(AQuery, 36, va_BASIC_PY1     );
       Value_Insert(AQuery, 37, va_DUTY_ALW1     );
       Value_Insert(AQuery, 38, va_OTH5_ALW1     );
       Value_Insert(AQuery, 39, va_FAMLY_ALW1    );
       Value_Insert(AQuery, 40, va_OT_ALW1       );
       Value_Insert(AQuery, 41, va_BNS1          );
       Value_Insert(AQuery, 42, va_SPC_BNS1      );
       Value_Insert(AQuery, 43, va_NOREST_ALW1   );
                                                 
                                                 
      Result := RecordCount;
    end;                                         
      AQuery.Close;
      AQuery.Free;
end;

function TGB6120S.SEARCH_GBRETIRT_CH(var v_from,v_to,v_ID :String ;
                                     var  va_ID     ,va_NM         ,va_COST_UNT_CD  ,va_JOBTYPE_CD  ,va_SSN
                                     ,va_ADRESS     ,va_ADJMT_DT   ,va_JAJIC        ,va_ACCU_YR     ,va_ACCU_MON
                                     ,va_MIDDTE     ,va_DAN        ,va_RET_MONY     ,va_TSUDANG_ALW ,va_TBNS_ALW
                                     ,va_AVR_SALARY ,va_DAY
                                     ,va_MON3       ,va_BASIC_PY3  ,va_DUTY_ALW3    ,va_OTH5_ALW3   ,va_FAMLY_ALW3
                                     ,va_OT_ALW3    ,va_BNS3       ,va_SPC_BNS3     ,va_NOREST_ALW3
                                     ,va_MON2       ,va_BASIC_PY2  ,va_DUTY_ALW2    ,va_OTH5_ALW2   ,va_FAMLY_ALW2
                                     ,va_OT_ALW2    ,va_BNS2       ,va_SPC_BNS2     ,va_NOREST_ALW2
                                     ,va_MON1       ,va_BASIC_PY1  ,va_DUTY_ALW1    ,va_OTH5_ALW1   ,va_FAMLY_ALW1
                                     ,va_OT_ALW1    ,va_BNS1       ,va_SPC_BNS1     ,va_NOREST_ALW1                :Variant  ) :  LongInt;


begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

//3.퇴직충당금리스트
     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('  Select y.ID                                  /*사번*/                               ');
          SQl.Add('        ,y.NM                                  /*성명*/                               ');
          SQl.Add('        ,y.COST_UNT_CD                         /*소속부서*/                           ');
          SQl.Add('        ,y.JOBTYPE_CD                          /*직종*/                               ');
          SQl.Add('        ,y.SSN                                 /*주민번호*/                           ');
          SQl.Add('        ,y.ADRESS                              /*주소*/                               ');
          SQl.Add('        ,substring(y.ADJMT_DT,1,4)+''.''+                                             ');
          SQl.Add('         substring(y.ADJMT_DT,5,2)+''.''+                                             ');
          SQl.Add('         substring(y.ADJMT_DT,7,2)       ADJMT_DT                                     ');
          SQl.Add('        ,y.JAJIC                               /*재직기간*/                           ');
          SQl.Add('        ,y.ACCU_YR                             /*재직년*/                             ');
          SQl.Add('        ,y.ACCU_MON                            /*재직월*/                             ');
          SQl.Add('        ,y.MIDDTE                               /*중간정산*/                          ');
          SQl.Add('        ,y.DAN                                 /*퇴직금 단수제 적용기간*/             ');
          SQl.Add('        ,isnull(y.RET_MONY,0)     RET_MONY     /*퇴직금*/                             ');
          SQl.Add('        ,isnull(y.TSUDANG_ALW ,0) TSUDANG_ALW  /*급여계*/                             ');
          SQl.Add('        ,isnull(y.TBNS_ALW,0)     TBNS_ALW     /*상여계*/                             ');
          SQl.Add('        ,isnull(y.AVR_SALARY,0)   AVR_SALARY   /*평균임금*/                           ');
          SQl.Add('        ,y.DAY                                 /*퇴직금근무일수*/                     ');
          SQl.Add('         /*세번째 달*/                                                                ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.PY_YM       else ''0'' end ) MON3            ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.BASIC_PY    else 0 end ) BASIC_PY3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.DUTY_ALW    else 0 end ) DUTY_ALW3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.OTH5_ALW    else 0 end ) OTH5_ALW3           ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW3          ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.OT_ALW      else 0 end ) OT_ALW3             ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.BNS         else 0 end ) BNS3                ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.SPC_BNS     else 0 end ) SPC_BNS3            ');
          SQl.Add('         ,Max(case when x.seq = 3 then x.NOREST_ALW  else 0 end ) NOREST_ALW3         ');
          SQl.Add('         /*두번째 달*/                                                                ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.PY_YM       else ''0'' end ) MON2            ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.BASIC_PY    else 0 end ) BASIC_PY2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.DUTY_ALW    else 0 end ) DUTY_ALW2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.OTH5_ALW    else 0 end ) OTH5_ALW2           ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW2          ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.OT_ALW      else 0 end ) OT_ALW2             ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.BNS         else 0 end ) BNS2                ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.SPC_BNS     else 0 end ) SPC_BNS2            ');
          SQl.Add('         ,Max(case when x.seq = 2 then x.NOREST_ALW  else 0 end ) NOREST_ALW2         ');
          SQl.Add('          /*첫번째 달*/                                                               ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.PY_YM       else ''0'' end ) MON1            ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.BASIC_PY    else 0 end ) BASIC_PY1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.DUTY_ALW    else 0 end ) DUTY_ALW1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.OTH5_ALW    else 0 end ) OTH5_ALW1           ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.FAMLY_ALW   else 0 end ) FAMLY_ALW1          ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.OT_ALW      else 0 end ) OT_ALW1             ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.BNS         else 0 end ) BNS1                ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.SPC_BNS     else 0 end ) SPC_BNS1            ');
          SQl.Add('         ,Max(case when x.seq = 1 then x.NOREST_ALW  else 0 end ) NOREST_ALW1         ');
          SQl.Add('  From (                                                                              ');
          SQl.Add('  select a.ID,a.ADJMT_DT,a.PY_YM                                                      ');
          SQl.Add('        ,isnull(a.BASIC_PY,0)   BASIC_PY     /*기본급여*/                             ');
          SQl.Add('        ,isnull(a.DUTY_ALW,0)   DUTY_ALW     /*직책수당*/                             ');
          SQl.Add('        ,isnull(a.OTH5_ALW,0)   OTH5_ALW     /*장애인진료수당*/                       ');
          SQl.Add('        ,isnull(a.FAMLY_ALW,0)  FAMLY_ALW    /*가족수당*/                             ');
          SQl.Add('        ,isnull(a.OT_ALW,0) +                                                         ');
          SQl.Add('         isnull(a.HOLI_ALW,0)   OT_ALW       /*시간외수당*/                           ');
          SQl.Add('        ,isnull(a.BNS,0)        BNS          /*성과수당*/                             ');
          SQl.Add('        ,isnull(a.SPC_BNS,0)    SPC_BNS      /*선택적복지수당*/                       ');
          SQl.Add('        ,isnull(a.NOREST_ALW,0) NOREST_ALW   /*연월차수당*/                           ');
          SQl.Add('        ,seq = (select count(*) + 1 from GBRETDTT_CH b where b.PY_YM < a.PY_YM        ');
          SQl.Add('                and  a.ID        = b.ID                                               ');
          SQl.Add('                and  a.ADJMT_DT  = b.ADJMT_DT )                                       ');
          SQl.Add('  from GBRETDTT_CH a                                                                  ');
          SQl.Add('  ) x,                                                                                ');
          SQl.Add('  (select a.ID                                  /*사번*/                              ');
          SQl.Add('        ,a.NM                                  /*성명*/                               ');
          SQl.Add('        ,b.DEPT_NM   COST_UNT_CD               /*소속부서*/                           ');
          SQl.Add('        ,c.CODNAME  JOBTYPE_CD                 /*직종*/                               ');
          SQl.Add('        ,substring(a.SSN,1,6) +''-''+                                                 ');
          SQl.Add('         substring(a.SSN,7,7)  SSN             /*주민번호*/                           ');
          SQl.Add('        ,a.ADDR+a.RET_RSN    ADRESS            /*주소*/                               ');
          SQl.Add('        ,a.ADJMT_DT                                                                   ');
          SQl.Add('        ,substring(a.IN_HOSPI_DT,1,4)+''.''+                                          ');
          SQl.Add('         substring(a.IN_HOSPI_DT,5,2)+''.''+                                          ');
          SQl.Add('         substring(a.IN_HOSPI_DT,7,2)                                                 ');
          SQl.Add('        +''~''+                                                                       ');
          SQl.Add('         substring(a.ADJMT_DT,1,4)+''.''+                                             ');
          SQl.Add('         substring(a.ADJMT_DT,5,2)+''.''+                                             ');
          SQl.Add('         substring(a.ADJMT_DT,7,2) JAJIC                                              ');
          SQl.Add('                                               /*재직기간*/                           ');
          SQl.Add('        ,a.ACCU_YR                             /*재직년*/                             ');
          SQl.Add('        ,a.ACCU_MON                            /*재직월*/                             ');
          SQl.Add('        ,case when a.MID_RET_DT <> '''' then                                          ');
          SQl.Add('                   substring(a.MID_RET_DT,1,4)+''.''+                                 ');
          SQl.Add('                   substring(a.MID_RET_DT,5,2)+''.''+                                 ');
          SQl.Add('                   substring(a.MID_RET_DT,7,2)                                        ');
          SQl.Add('              else ''''                  end   MIDDTE  /*중간정산*/                   ');
          SQl.Add('        ,case when (MID_RET_DT <> '''') and (a.MID_RET_DT < a.ADJMT_DT) and           ');
          SQl.Add('                 (substring(a.MID_RET_DT,1,4) = substring(a.ADJMT_DT,1,4)) then       ');
          SQl.Add('                  substring(a.MID_RET_DT,1,4)+''.''+                                  ');
          SQl.Add('                  substring(a.MID_RET_DT,5,2)+''.''+                                  ');
          SQl.Add('                  substring(a.MID_RET_DT,7,2)                                         ');
          SQl.Add('                 +''~''+                                                              ');
          SQl.Add('                  substring(a.ADJMT_DT,1,4)+''.''+                                    ');
          SQl.Add('                  substring(a.ADJMT_DT,5,2)+''.''+                                    ');
          SQl.Add('                  substring(a.ADJMT_DT,7,2)                                           ');
          SQl.Add('              else                                                                    ');
          SQl.Add('                 substring(a.ADJMT_DT,1,4)+''.''+''01.01''                            ');
          SQl.Add('                   +''~''+                                                            ');
          SQl.Add('                    substring(a.ADJMT_DT,1,4)+''.''+                                  ');
          SQl.Add('                    substring(a.ADJMT_DT,5,2)+''.''+                                  ');
          SQl.Add('                    substring(a.ADJMT_DT,7,2)   end  DAN    /*퇴직금 단수제 적용기간*/');
          SQl.Add('        ,a.RET_MONY                            /*퇴직금*/                             ');
          SQl.Add('        ,a.TSUDANG_ALW                         /*급여계*/                             ');
          SQl.Add('        ,a.TBNS_ALW                            /*상여계*/                             ');
          SQl.Add('        ,a.AVR_SALARY                          /*평균임금*/                           ');
          SQl.Add('        ,case when (MID_RET_DT <> '''') and (a.MID_RET_DT < a.ADJMT_DT) and           ');
          SQl.Add('                 (substring(a.MID_RET_DT,1,4) = substring(a.ADJMT_DT,1,4)) then       ');
          SQl.Add('             datediff(dd,a.MID_RET_DT,a.ADJMT_DT)           /*퇴직금근무일수*/        ');
          SQl.Add('         else                                                                         ');
          SQl.Add('             datediff(dd,substring(a.ADJMT_DT,1,4) +''-01-01'',a.ADJMT_DT) end DAY    ');
          SQl.Add('  from  GBRETIRT_CH a , CCDEPART  b ,CCCODEST c                                       ');
          SQl.Add('  where a.COST_UNT_CD  = b.DEPT_CD                                                    ');
          SQl.Add('  and   a.JOBTYPE_CD   = c.CCD                                                        ');
          SQl.Add('  and   c.CODEGUBN = ''005''                                                          ');
          SQl.Add('  ) y                                                                                 ');
          SQl.Add('Where  x.ID        = y.ID                                                             ');
          SQl.Add('And    x.ADJMT_DT  = y.ADJMT_DT                                                       ');
          SQl.Add('And    x.ADJMT_DT >= ''' + copy(v_from,1,8)+ '''                                      ');
          SQl.Add('And    x.ADJMT_DT <= ''' + copy(v_to,1,8)+ '''                                        ');
          if v_ID <> 'N' then
          begin
          SQl.Add('And ((y.ID ='''+v_ID+''') OR   (y.NM ='''+v_ID+''') )                                 ');
          end;
          SQl.Add('Group by y.ID     ,y.NM        ,y.COST_UNT_CD ,y.JOBTYPE_CD  ,y.SSN                   ');
          SQl.Add('        ,y.ADRESS ,y.ADJMT_DT  ,y.JAJIC       ,y.ACCU_YR     ,y.ACCU_MON              ');
          SQl.Add('        ,y.MIDDTE ,y.DAN       ,y.RET_MONY    ,y.TSUDANG_ALW ,y.TBNS_ALW              ');
          SQl.Add('        ,y.AVR_SALARY          ,y.DAY                                                 ');

      // AQuery.SQL.SaveToFile('C:\GBRETIRT_CH.TXT');

        Open;

       Value_Insert(AQuery,  0, va_ID            );
       Value_Insert(AQuery,  1, va_NM            );
       Value_Insert(AQuery,  2, va_COST_UNT_CD   );
       Value_Insert(AQuery,  3, va_JOBTYPE_CD    );
       Value_Insert(AQuery,  4, va_SSN           );
       Value_Insert(AQuery,  5, va_ADRESS        );
       Value_Insert(AQuery,  6, va_ADJMT_DT      );
       Value_Insert(AQuery,  7, va_JAJIC         );
       Value_Insert(AQuery,  8, va_ACCU_YR       );
       Value_Insert(AQuery,  9, va_ACCU_MON      );
       Value_Insert(AQuery, 10, va_MIDDTE        );
       Value_Insert(AQuery, 11, va_DAN           );
       Value_Insert(AQuery, 12, va_RET_MONY      );
       Value_Insert(AQuery, 13, va_TSUDANG_ALW   );
       Value_Insert(AQuery, 14, va_TBNS_ALW      );
       Value_Insert(AQuery, 15, va_AVR_SALARY    );
       Value_Insert(AQuery, 16, va_DAY           );
       Value_Insert(AQuery, 17, va_MON3          );
       Value_Insert(AQuery, 18, va_BASIC_PY3     );
       Value_Insert(AQuery, 19, va_DUTY_ALW3     );
       Value_Insert(AQuery, 20, va_OTH5_ALW3     );
       Value_Insert(AQuery, 21, va_FAMLY_ALW3    );
       Value_Insert(AQuery, 22, va_OT_ALW3       );
       Value_Insert(AQuery, 23, va_BNS3          );
       Value_Insert(AQuery, 24, va_SPC_BNS3      );
       Value_Insert(AQuery, 25, va_NOREST_ALW3   );
       Value_Insert(AQuery, 26, va_MON2          );
       Value_Insert(AQuery, 27, va_BASIC_PY2     );
       Value_Insert(AQuery, 28, va_DUTY_ALW2     );
       Value_Insert(AQuery, 29, va_OTH5_ALW2     );
       Value_Insert(AQuery, 30, va_FAMLY_ALW2    );
       Value_Insert(AQuery, 31, va_OT_ALW2       );
       Value_Insert(AQuery, 32, va_BNS2          );
       Value_Insert(AQuery, 33, va_SPC_BNS2      );
       Value_Insert(AQuery, 34, va_NOREST_ALW2   );
       Value_Insert(AQuery, 35, va_MON1          );
       Value_Insert(AQuery, 36, va_BASIC_PY1     );
       Value_Insert(AQuery, 37, va_DUTY_ALW1     );
       Value_Insert(AQuery, 38, va_OTH5_ALW1     );
       Value_Insert(AQuery, 39, va_FAMLY_ALW1    );
       Value_Insert(AQuery, 40, va_OT_ALW1       );
       Value_Insert(AQuery, 41, va_BNS1          );
       Value_Insert(AQuery, 42, va_SPC_BNS1      );
       Value_Insert(AQuery, 43, va_NOREST_ALW1   );
                                                 
                                                 
      Result := RecordCount;
    end;                                         
      AQuery.Close;
      AQuery.Free;
end;


procedure TGB6120S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bt_searchClick(sender);
  end;
end;

end.




