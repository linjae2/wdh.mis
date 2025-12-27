unit GB201111T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,comobj, ActiveX,
  DB, ADODB, AdvObj;

type
  TGB201111S = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    DTPJ1: TDateTimePicker;
    DTPJ2: TDateTimePicker;
    AdvColumnGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    AQuery: TADOQuery;
    GroupBox2: TGroupBox;
    rb_sum: TRadioButton;
    rb_mon: TRadioButton;
    Panel1: TPanel;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    ed_ID: TEdit;
    Panel2: TPanel;
    procedure bt_closeClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure rb_sumClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
  function getBeForeMonth(bfMonth, sDate: string): string;

  function SEARCH_GBMOSALT(var v_from,v_to,v_ID :String ;
                             var   va_ID        ,va_NM          ,va_JOBTYPE_CD  ,va_COST_UNT_CD  ,
                                   va_YON       ,va_PYMT_BON    ,va_PY_T_SUM    ,va_total        ,
                                   va_DUTY_ALW  ,va_OTH5_ALW    ,va_HOLI_ALW    ,va_OT_ALW       ,
                                   va_FAMLY_ALW ,va_NPEN_MONY   ,va_SPARE_2     ,va_SPARE_1      ,
                                   va_CAREINS_MN,va_TCAREINS_MN ,va_EMP_INS     ,va_EMP_INS1     ,
                                   va_COM_INS   ,va_PAY_GATAX   ,va_PAY_RES_TAX ,va_D_MONY_SUM   ,
                                   va_D_MONY_SUM1,va_NETINCOM   ,va_NETINCOM1   ,va_YR           ,
                                   va_RETCOM_ALW ,va_RETCOM_D_MN,va_OTH_D_MN2 :Variant  ) :  LongInt;

  function SEARCH_GBMOSALT1(var v_from,v_to,v_ID :String ;
                             var   va_ID        ,va_NM          ,va_JOBTYPE_CD  ,va_COST_UNT_CD  , va_PYDT   ,
                                   va_YON       ,va_PYMT_BON    ,va_PY_T_SUM    ,va_total        ,
                                   va_DUTY_ALW  ,va_OTH5_ALW    ,va_HOLI_ALW    ,va_OT_ALW       ,
                                   va_FAMLY_ALW ,va_NPEN_MONY   ,va_SPARE_2     ,va_SPARE_1      ,
                                   va_CAREINS_MN,va_TCAREINS_MN ,va_EMP_INS     ,va_EMP_INS1     ,
                                   va_COM_INS   ,va_PAY_GATAX   ,va_PAY_RES_TAX ,va_D_MONY_SUM   ,
                                   va_D_MONY_SUM1,va_NETINCOM   ,va_NETINCOM1   ,va_PY_CD        ,
                                   va_RETCOM_ALW ,va_RETCOM_D_MN,va_OTH_D_MN2   :Variant  ) :  LongInt;


  public
    { Public declarations }

  end;

var
  GB201111S: TGB201111S;

implementation

uses mUtils,   comfunc,   GBDMT,   GASPLHT;
{$R *.dfm}

procedure TGB201111S.bt_closeClick(Sender: TObject);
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

procedure TGB201111S.bt_excelClick(Sender: TObject);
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

function TGB201111S.getBeForeMonth(bfMonth, sDate: string): string;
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
   GB201111S.AdvColumnGrid1.Cells[ 0,0] := '';
   GB201111S.AdvColumnGrid1.Cells[ 1,0] := '년도';//'개인번호 ';
   GB201111S.AdvColumnGrid1.Cells[ 2,0] := '이름     ';
   GB201111S.AdvColumnGrid1.Cells[ 3,0] := '연봉총액 ';
   GB201111S.AdvColumnGrid1.Cells[ 4,0] := '기본월액 ';
   GB201111S.AdvColumnGrid1.Cells[ 5,0] := '급여총계 ';
   GB201111S.AdvColumnGrid1.Cells[ 6,0] := '직제수당 ';
   GB201111S.AdvColumnGrid1.Cells[ 7,0] := '장애인진료수당';
   GB201111S.AdvColumnGrid1.Cells[ 8,0] := '시간외수당';
   GB201111S.AdvColumnGrid1.Cells[ 9,0] := '휴일수당'  ;
   GB201111S.AdvColumnGrid1.Cells[10,0] := '가족수당'  ;
   GB201111S.AdvColumnGrid1.Cells[11,0] := '국민연금(개인)     ';
   GB201111S.AdvColumnGrid1.Cells[12,0] := '국민연금(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[13,0] := '건강보험(개인)     ';
   GB201111S.AdvColumnGrid1.Cells[14,0] := '건강보험(장기요양) ';
   GB201111S.AdvColumnGrid1.Cells[15,0] := '건강보험(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[16,0] := '고용보험(개인)     ';
   GB201111S.AdvColumnGrid1.Cells[17,0] := '고용보험(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[18,0] := '산재보험(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[19,0] := '4대보험총액(사업장)';
   GB201111S.AdvColumnGrid1.Cells[20,0] := '갑근세(개인)'       ;
   GB201111S.AdvColumnGrid1.Cells[21,0] := '주민세(개인)'       ;
   GB201111S.AdvColumnGrid1.Cells[22,0] := '공제액계(개인)'     ;
   GB201111S.AdvColumnGrid1.Cells[23,0] := '차인지급액'         ;
   GB201111S.AdvColumnGrid1.Cells[24,0] := '차감소득세'         ;
   GB201111S.AdvColumnGrid1.Cells[25,0] := '차감주득세'         ;
   GB201111S.AdvColumnGrid1.Cells[26,0] := '생휴공제'            ;

end ;

procedure Set_Record_mon(Sender: TStringGrid);
begin
   GB201111S.AdvColumnGrid1.Cells[ 0,0] := '';
   GB201111S.AdvColumnGrid1.Cells[ 1,0] := '개인번호 ';
   GB201111S.AdvColumnGrid1.Cells[ 2,0] := '이름     ';
   GB201111S.AdvColumnGrid1.Cells[ 3,0] := '급여일   ';
   GB201111S.AdvColumnGrid1.Cells[ 4,0] := '연봉총액 ';
   GB201111S.AdvColumnGrid1.Cells[ 5,0] := '기본월액 ';
   GB201111S.AdvColumnGrid1.Cells[ 6,0] := '급여총계 ';
   GB201111S.AdvColumnGrid1.Cells[ 7,0] := '직제수당 ';
   GB201111S.AdvColumnGrid1.Cells[ 8,0] := '장애인진료수당';
   GB201111S.AdvColumnGrid1.Cells[ 9,0] := '시간외수당';
   GB201111S.AdvColumnGrid1.Cells[10,0] := '휴일수당'  ;
   GB201111S.AdvColumnGrid1.Cells[11,0] := '가족수당'  ;
   GB201111S.AdvColumnGrid1.Cells[12,0] := '국민연금(개인)     ';
   GB201111S.AdvColumnGrid1.Cells[13,0] := '국민연금(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[14,0] := '건강보험(개인)     ';
   GB201111S.AdvColumnGrid1.Cells[15,0] := '건강보험(장기요양) ';
   GB201111S.AdvColumnGrid1.Cells[16,0] := '건강보험(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[17,0] := '고용보험(개인)     ';
   GB201111S.AdvColumnGrid1.Cells[18,0] := '고용보험(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[19,0] := '산재보험(사업장)   ';
   GB201111S.AdvColumnGrid1.Cells[20,0] := '4대보험총액(사업장)';
   GB201111S.AdvColumnGrid1.Cells[21,0] := '갑근세(개인)'       ;
   GB201111S.AdvColumnGrid1.Cells[22,0] := '주민세(개인)'       ;
   GB201111S.AdvColumnGrid1.Cells[23,0] := '공제액계(개인)'     ;
   GB201111S.AdvColumnGrid1.Cells[24,0] := '차인지급액'         ;
   GB201111S.AdvColumnGrid1.Cells[25,0] := '차감소득세'         ;
   GB201111S.AdvColumnGrid1.Cells[26,0] := '차감주득세'         ;
   GB201111S.AdvColumnGrid1.Cells[27,0] := '생휴공제'           ;

end ;


procedure TGB201111S.FormShow(Sender: TObject);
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

procedure TGB201111S.bt_searchClick(Sender: TObject);
var
v_from, v_to,v_ID :string;
i,rows,k : longint;
i_NPEN_MONY ,i_CAREINS_MN, i_EMP_INS1, i_COM_INS : integer;
va_ID         ,va_NM          ,va_JOBTYPE_CD  ,va_COST_UNT_CD  , va_PYDT ,
va_YON        ,va_PYMT_BON    ,va_PY_T_SUM    ,va_total        ,
va_DUTY_ALW   ,va_OTH5_ALW    ,va_HOLI_ALW    ,va_OT_ALW       ,
va_FAMLY_ALW  ,va_NPEN_MONY   ,va_SPARE_2     ,va_SPARE_1      ,
va_CAREINS_MN ,va_TCAREINS_MN ,va_EMP_INS     ,va_EMP_INS1     ,
va_COM_INS    ,va_PAY_GATAX   ,va_PAY_RES_TAX ,va_D_MONY_SUM   ,
va_D_MONY_SUM1,va_NETINCOM    ,va_NETINCOM1   ,va_YR           ,
va_PY_CD      ,va_RETCOM_ALW  ,va_RETCOM_D_MN ,va_OTH_D_MN2:variant;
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
                              va_ID            ,
                              va_NM            ,
                              va_JOBTYPE_CD    ,
                              va_COST_UNT_CD   ,
                              va_YON           ,
                              va_PYMT_BON      ,
                              va_PY_T_SUM      ,
                              va_total         ,
                              va_DUTY_ALW      ,
                              va_OTH5_ALW      ,
                              va_HOLI_ALW      ,
                              va_OT_ALW        ,
                              va_FAMLY_ALW     ,
                              va_NPEN_MONY     ,
                              va_SPARE_2       ,
                              va_SPARE_1       ,
                              va_CAREINS_MN    ,
                              va_TCAREINS_MN   ,
                              va_EMP_INS       ,
                              va_EMP_INS1      ,
                              va_COM_INS       ,
                              va_PAY_GATAX     ,
                              va_PAY_RES_TAX   ,
                              va_D_MONY_SUM    ,
                              va_D_MONY_SUM1   ,
                              va_NETINCOM      ,
                              va_NETINCOM1     ,
                              va_YR            ,
                              va_RETCOM_ALW    ,
                              va_RETCOM_D_MN   ,
                              va_OTH_D_MN2    );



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
            AdvColumnGrid1.Cells[ 0, i + 1] := IntToStr(k)          ;
            AdvColumnGrid1.Cells[ 1, i + 1] :=  va_YR[i]            ;   //va_ID[i]            ;                   //*개인번호*/
            AdvColumnGrid1.Cells[ 2, i + 1] :=  va_NM[i]            ;                   //*이름    */
            AdvColumnGrid1.Cells[ 3, i + 1] :=  FormatFloat('#,#0',va_YON[i]         ); //*연봉 */
            AdvColumnGrid1.Cells[ 4, i + 1] :=  FormatFloat('#,#0',va_PYMT_BON[i]    ); //*기본월액*/
            AdvColumnGrid1.Cells[ 5, i + 1] :=  FormatFloat('#,#0',va_PY_T_SUM[i]    ); //*급여총액*/
            AdvColumnGrid1.Cells[ 6, i + 1] :=  FormatFloat('#,#0',va_DUTY_ALW[i]    ); //*직제수당*/
            AdvColumnGrid1.Cells[ 7, i + 1] :=  FormatFloat('#,#0',va_OTH5_ALW[i]    ); //*장애인진료수당*/
            AdvColumnGrid1.Cells[ 8, i + 1] :=  FormatFloat('#,#0',va_OT_ALW[i]      ); //*시간외수당*/
            AdvColumnGrid1.Cells[ 9, i + 1] :=  FormatFloat('#,#0',va_HOLI_ALW[i]    ); //*휴일수당*/
            AdvColumnGrid1.Cells[10, i + 1] :=  FormatFloat('#,#0',va_FAMLY_ALW[i]   ); //*가족수당*/
            AdvColumnGrid1.Cells[11, i + 1] :=  FormatFloat('#,#0',va_NPEN_MONY[i]   ); //*국민연금(개인)*/
            AdvColumnGrid1.Cells[12, i + 1] :=  FormatFloat('#,#0',va_NPEN_MONY[i]   ); //*국민연금(사업장)금액은 동일*/
            AdvColumnGrid1.Cells[13, i + 1] :=  FormatFloat('#,#0',va_SPARE_2[i]     ); //*건보료*/
            AdvColumnGrid1.Cells[14, i + 1] :=  FormatFloat('#,#0',va_SPARE_1[i]     ); //*장기요양보험*/
            AdvColumnGrid1.Cells[15, i + 1] :=  FormatFloat('#,#0',va_CAREINS_MN[i]  ); //*건보합계(건보료사업장)금액은동일*/
            AdvColumnGrid1.Cells[16, i + 1] :=  FormatFloat('#,#0',va_EMP_INS[i]     ); //*고용보험(개인)
            if (Copy(va_JOBTYPE_CD[i], 1, 2) <> '01') then
            begin
            //AdvColumnGrid1.Cells[17, i + 1] :=  FormatFloat('#,#0',(Trunc(va_EMP_INS1[i] * 0.1) * 10 )); //*고용보험(사업장)총급여 의 0.9*/
            //AdvColumnGrid1.Cells[18, i + 1] :=  FormatFloat('#,#0',(Trunc(va_COM_INS[i] * 0.1) * 10 ));  //*산재보험        총급여 의 0.575*/
            //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -start
             AdvColumnGrid1.Cells[17, i + 1] :=  FormatFloat('#,#0',va_EMP_INS1[i] );
             AdvColumnGrid1.Cells[18, i + 1] :=  FormatFloat('#,#0',va_COM_INS[i]  );

              i_NPEN_MONY := 0;  i_CAREINS_MN :=0; i_EMP_INS1:=0; i_COM_INS:=0;

              i_NPEN_MONY :=va_NPEN_MONY[i];  //국민연금(사업자)변수
              i_CAREINS_MN:=va_CAREINS_MN[i]; //건강보험(사업자) 변수
              //i_EMP_INS1  :=(Trunc(va_EMP_INS1[i] * 0.1) * 10 ); //고용보험(사용자)변수
              //i_COM_INS   :=(Trunc(va_COM_INS[i] * 0.1) * 10 ); //산재보험(사업장) 변수
              i_EMP_INS1  := va_EMP_INS1[i] ; //고용보험(사용자)변수
              i_COM_INS   := va_COM_INS[i]  ; //산재보험(사업장) 변수

              AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0',(i_NPEN_MONY+i_CAREINS_MN+i_EMP_INS1+i_COM_INS));//4대보험 총액
             //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -end
            end
            else if (Copy(va_JOBTYPE_CD[i], 1, 2) = '01') then  //원장은 고용보험을 때지않는다.
             begin
             AdvColumnGrid1.Cells[17, i + 1] :=  '0'; //*고용보험(사업장)총급여 의 0.9%*/
             AdvColumnGrid1.Cells[18, i + 1] :=  '0'; //*산재보험        총급여 의 0.575%*/
            //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -start
              i_NPEN_MONY := 0;  i_CAREINS_MN :=0; i_EMP_INS1:=0; i_COM_INS:=0;

              i_NPEN_MONY :=0;  //국민연금(사업자)변수
              i_CAREINS_MN:=va_CAREINS_MN[i]; //건강보험(사업자) 변수
              i_EMP_INS1  :=0; //고용보험(사용자)변수
              i_COM_INS   :=0; //산재보험(사업장) 변수
              AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0',(i_NPEN_MONY+i_CAREINS_MN+i_EMP_INS1+i_COM_INS));//4대보험 총액
             //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -end
             end ;

            AdvColumnGrid1.Cells[20, i + 1] :=  FormatFloat('#,#0',va_PAY_GATAX[i]   ); //*소득세  */
            AdvColumnGrid1.Cells[21, i + 1] :=  FormatFloat('#,#0',va_PAY_RES_TAX[i] ); //*주민세  */
            AdvColumnGrid1.Cells[22, i + 1] :=  FormatFloat('#,#0',va_D_MONY_SUM[i]  ); //*공제총액*/
            AdvColumnGrid1.Cells[23, i + 1] :=  FormatFloat('#,#0',va_NETINCOM[i]    ); //*차인지급액*/
            AdvColumnGrid1.Cells[24, i + 1] :=  FormatFloat('#,#0',va_RETCOM_ALW[i]  ); //*정산갑근세*/
            AdvColumnGrid1.Cells[25, i + 1] :=  FormatFloat('#,#0',va_RETCOM_D_MN[i] ); //*정산주민세*/
            AdvColumnGrid1.Cells[26, i + 1] :=  FormatFloat('#,#0',va_OTH_D_MN2[i]   ); //*생휴공제*/

           //AdvColumnGrid1.Cells[24, i + 1] :=  FormatFloat('#,#0',va_total[i]       ); //*계산총급여*/
           //AdvColumnGrid1.Cells[25, i + 1] :=  FormatFloat('#,#0',va_TCAREINS_MN[i] ); //*계산건보합계*/
           //AdvColumnGrid1.Cells[26, i + 1] :=  FormatFloat('#,#0',va_D_MONY_SUM1[i] ); //*계산공제총액*/
           //AdvColumnGrid1.Cells[27, i + 1] :=  FormatFloat('#,#0',va_NETINCOM1[i]   );  //*계산차인지급액*/
            Inc(k);
            end;
           END;
        end;
  END
  ELSE IF rb_mon.Checked = True THEN
  BEGIN
    Set_Record_mon(AdvColumnGrid1);
      Rows :=SEARCH_GBMOSALT1(v_from           ,
                              v_to             ,
                              v_ID             ,
                              va_ID            ,
                              va_NM            ,
                              va_JOBTYPE_CD    ,
                              va_COST_UNT_CD   ,
                              va_PYDT          ,
                              va_YON           ,
                              va_PYMT_BON      ,
                              va_PY_T_SUM      ,
                              va_total         ,
                              va_DUTY_ALW      ,
                              va_OTH5_ALW      ,
                              va_HOLI_ALW      ,
                              va_OT_ALW        ,
                              va_FAMLY_ALW     ,
                              va_NPEN_MONY     ,
                              va_SPARE_2       ,
                              va_SPARE_1       ,
                              va_CAREINS_MN    ,
                              va_TCAREINS_MN   ,
                              va_EMP_INS       ,
                              va_EMP_INS1      ,
                              va_COM_INS       ,
                              va_PAY_GATAX     ,
                              va_PAY_RES_TAX   ,
                              va_D_MONY_SUM    ,
                              va_D_MONY_SUM1   ,
                              va_NETINCOM      ,
                              va_NETINCOM1     ,
                              va_PY_CD         ,
                              va_RETCOM_ALW    ,
                              va_RETCOM_D_MN   ,
                              va_OTH_D_MN2     );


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
            AdvColumnGrid1.Cells[ 0, i + 1] := IntToStr(k)          ;
            AdvColumnGrid1.Cells[ 1, i + 1] := va_ID[i]            ;                   //*개인번호*/
            AdvColumnGrid1.Cells[ 2, i + 1] := va_NM[i]            ;                   //*이름    */
            AdvColumnGrid1.Cells[ 3, i + 1] := va_PYDT[i]          ;                   //*급여일  */
            AdvColumnGrid1.Cells[ 4, i + 1] := FormatFloat('#,#0',va_YON[i]         ); //*연봉 */ 
            AdvColumnGrid1.Cells[ 5, i + 1] := FormatFloat('#,#0',va_PYMT_BON[i]    ); //*기본월액*/ 
            AdvColumnGrid1.Cells[ 6, i + 1] := FormatFloat('#,#0',va_PY_T_SUM[i]    ); //*급여총액*/ 
            AdvColumnGrid1.Cells[ 7, i + 1] := FormatFloat('#,#0',va_DUTY_ALW[i]    ); //*직제수당*/ 
            AdvColumnGrid1.Cells[ 8, i + 1] := FormatFloat('#,#0',va_OTH5_ALW[i]    ); //*장애인진료수당*/ 
            AdvColumnGrid1.Cells[ 9, i + 1] := FormatFloat('#,#0',va_OT_ALW[i]      ); //*시간외수당*/ 
            AdvColumnGrid1.Cells[10, i + 1] := FormatFloat('#,#0',va_HOLI_ALW[i]    ); //*휴일수당*/ 
            AdvColumnGrid1.Cells[11, i + 1] := FormatFloat('#,#0',va_FAMLY_ALW[i]   ); //*가족수당*/ 
            AdvColumnGrid1.Cells[12, i + 1] := FormatFloat('#,#0',va_NPEN_MONY[i]   ); //*국민연금(개인)*/
            AdvColumnGrid1.Cells[13, i + 1] := FormatFloat('#,#0',va_NPEN_MONY[i]   ); //*국민연금(사업장)금액은 동일*/
            AdvColumnGrid1.Cells[14, i + 1] := FormatFloat('#,#0',va_SPARE_2[i]     ); //*건보료*/ 
            AdvColumnGrid1.Cells[15, i + 1] := FormatFloat('#,#0',va_SPARE_1[i]     ); //*장기요양보험*/
            AdvColumnGrid1.Cells[16, i + 1] := FormatFloat('#,#0',va_CAREINS_MN[i]  ); //*건보합계(건보료사업장)금액은동일*/
            AdvColumnGrid1.Cells[17, i + 1] := FormatFloat('#,#0',va_EMP_INS[i]     );   //*고용보험(개인)  총급여 의 0.65*/
            if (Copy(va_JOBTYPE_CD[i], 1, 2) <> '01') then
            begin
            //AdvColumnGrid1.Cells[18, i + 1] :=  FormatFloat('#,#0',(Trunc(va_EMP_INS1[i] * 0.1) * 10 )); //*고용보험(사업장)총급여 의 0.9*/
            //AdvColumnGrid1.Cells[19, i + 1] :=  FormatFloat('#,#0',(Trunc(va_COM_INS[i] * 0.1) * 10 ));  //*산재보험        총급여 의 0.575*/
             AdvColumnGrid1.Cells[18, i + 1] :=FormatFloat('#,#0',va_EMP_INS1[i] );      //*고용보험(사업장)총급여 의 0.9*/
             AdvColumnGrid1.Cells[19, i + 1] :=FormatFloat('#,#0',va_COM_INS[i]  );      //*산재보험        총급여 의 0.575*/
            //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -start
              i_NPEN_MONY := 0;  i_CAREINS_MN :=0; i_EMP_INS1:=0; i_COM_INS:=0;

              i_NPEN_MONY :=va_NPEN_MONY[i];  //국민연금(사업자)변수
              i_CAREINS_MN:=va_CAREINS_MN[i]; //건강보험(사업자) 변수
             // i_EMP_INS1  :=(Trunc(va_EMP_INS1[i] * 0.1) * 10 ); //고용보험(사용자)변수
             // i_COM_INS   :=(Trunc(va_COM_INS[i] * 0.1) * 10 ); //산재보험(사업장) 변수
              i_EMP_INS1  := va_EMP_INS1[i] ;     //고용보험(사용자)변수
              i_COM_INS   := va_COM_INS[i]  ;    //산재보험(사업장) 변수

              AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0',(i_NPEN_MONY+i_CAREINS_MN+i_EMP_INS1+i_COM_INS));//4대보험 총액
             //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -end
            end
            else if (Copy(va_JOBTYPE_CD[i], 1, 2) = '01') then  //원장은 고용보험을 때지않는다.
             begin
             AdvColumnGrid1.Cells[18, i + 1] :=  '0'; //*고용보험(사업장)총급여 의 0.9*/
             AdvColumnGrid1.Cells[19, i + 1] :=  '0'; //*산재보험        총급여 의 0.575*/
            //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -start
              i_NPEN_MONY := 0;  i_CAREINS_MN :=0; i_EMP_INS1:=0; i_COM_INS:=0;

              i_NPEN_MONY :=0;  //국민연금(사업자)변수
              i_CAREINS_MN:=va_CAREINS_MN[i]; //건강보험(사업자) 변수
              i_EMP_INS1  :=0; //고용보험(사용자)변수
              i_COM_INS   :=0; //산재보험(사업장) 변수
              AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0',(i_NPEN_MONY+i_CAREINS_MN+i_EMP_INS1+i_COM_INS));//4대보험 총액
             //4대보험 총액 국민연금(사업자)+건강보험(사업자)+고용보험(사용자)+산재보험(사업장) -end
             end ;

            AdvColumnGrid1.Cells[21, i + 1] :=  FormatFloat('#,#0',va_PAY_GATAX[i]   ); //*소득세  */
            AdvColumnGrid1.Cells[22, i + 1] :=  FormatFloat('#,#0',va_PAY_RES_TAX[i] ); //*주민세  */
            AdvColumnGrid1.Cells[23, i + 1] :=  FormatFloat('#,#0',va_D_MONY_SUM[i]  ); //*공제총액*/
            AdvColumnGrid1.Cells[24, i + 1] :=  FormatFloat('#,#0',va_NETINCOM[i]    ); //*차인지급액*/
            AdvColumnGrid1.Cells[25, i + 1] :=  FormatFloat('#,#0',va_RETCOM_ALW[i]  ); //*정산갑근세*/
            AdvColumnGrid1.Cells[26, i + 1] :=  FormatFloat('#,#0',va_RETCOM_D_MN[i] ); //*정산주민세*/
            AdvColumnGrid1.Cells[27, i + 1] :=  FormatFloat('#,#0',va_OTH_D_MN2[i]   ); //*생휴공제*/


            //AdvColumnGrid1.Cells[25, i + 1] :=  FormatFloat('#,#0',va_total[i]       ); //*계산총급여*/
            //AdvColumnGrid1.Cells[26, i + 1] :=  FormatFloat('#,#0',va_TCAREINS_MN[i] ); //*계산건보합계*/
            //AdvColumnGrid1.Cells[27, i + 1] :=  FormatFloat('#,#0',va_D_MONY_SUM1[i] ); //*계산공제총액*/
            //AdvColumnGrid1.Cells[28, i + 1] :=  FormatFloat('#,#0',va_NETINCOM1[i]   );  //*계산차인지급액*/
            Inc(k);
            end;
           END;
        end;

  END;
  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault; //모래시계끝

end;


function TGB201111S.SEARCH_GBMOSALT(var v_from,v_to,v_ID :String ;
                             var   va_ID        ,va_NM          ,va_JOBTYPE_CD  ,va_COST_UNT_CD  ,
                                   va_YON       ,va_PYMT_BON    ,va_PY_T_SUM    ,va_total        ,
                                   va_DUTY_ALW  ,va_OTH5_ALW    ,va_HOLI_ALW    ,va_OT_ALW       ,
                                   va_FAMLY_ALW ,va_NPEN_MONY   ,va_SPARE_2     ,va_SPARE_1      ,
                                   va_CAREINS_MN,va_TCAREINS_MN ,va_EMP_INS     ,va_EMP_INS1     ,
                                   va_COM_INS   ,va_PAY_GATAX   ,va_PAY_RES_TAX ,va_D_MONY_SUM   ,
                                   va_D_MONY_SUM1,va_NETINCOM   ,va_NETINCOM1   ,va_YR           ,
                                   va_RETCOM_ALW ,va_RETCOM_D_MN,va_OTH_D_MN2 :Variant  ) :  LongInt;
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

//1.기간전체합산
     With AQuery Do Begin
         Close;
          SQL.Clear;

          SQl.Add(' Select X.ID         ,X.NM            ,X.JOBTYPE_CD  ,X.COST_UNT_CD ,                            ');
          SQl.Add('        X.YON        ,MAX(X.PYMT_BON) PYMT_BON       ,SUM(X.PY_T_SUM   ) PY_T_SUM      ,SUM(X.total     ) total      ,SUM(X.DUTY_ALW   ) DUTY_ALW     ,SUM(X.OTH5_ALW) OTH5_ALW   ,                           ');
          SQl.Add('        SUM(X.HOLI_ALW   ) HOLI_ALW   ,SUM(X.OT_ALW     ) OT_ALW        ,SUM(X.FAMLY_ALW ) FAMLY_ALW  ,SUM(X.NPEN_MONY  ) NPEN_MONY    ,SUM(X.SPARE_2 ) SPARE_2    ,SUM(X.SPARE_1) SPARE_1   , ');
          SQl.Add('        SUM(X.CAREINS_MN ) CAREINS_MN ,SUM(X.TCAREINS_MN) TCAREINS_MN   ,SUM(X.EMP_INS   ) EMP_INS    ,SUM(X.EMP_INS1   ) EMP_INS1     ,SUM(X.COM_INS ) COM_INS    ,                           ');
          SQl.Add('        SUM(X.PAY_GATAX  ) PAY_GATAX  ,SUM(X.PAY_RES_TAX) PAY_RES_TAX   ,SUM(X.D_MONY_SUM) D_MONY_SUM ,SUM(X.D_MONY_SUM1) D_MONY_SUM1  ,SUM(X.NETINCOM) NETINCOM   ,SUM(X.NETINCOM1) NETINCOM1 ');
          SQl.Add('       ,SUBSTRING(X.PY_DT,1,4) YR                                                               ');
          SQl.Add('      ,SUM(X.RETCOM_ALW)   RETCOM_ALW         /*정산갑근세*/                 ');
          SQl.Add('      ,SUM(X.RETCOM_D_MN)  RETCOM_D_MN        /*정산주민세*/                 ');
          //2014.07.14 생휴공제 추가 -start
          SQl.Add('      ,SUM(X.OTH_D_MN2)  OTH_D_MN2          /*생휴공제*/                     ');
          //2014.07.14 생휴공제 추가 -end

          SQl.Add(' From (                                                                                         ');
          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,B.COST_UNT_CD  ,A.PY_DT                                          ');
          SQl.Add('      ,SUM(B.YON)  YON                                                                          ');
          //2013.10.21 장기근속수당은 기본월액에 포함해서 보여준다.-start
          //SQl.Add('      ,SUM(isnull(B.NORMAL_SAL,0))  PYMT_BON            /*기본월액*/                            ');
          SQl.Add('      ,SUM(isnull(B.NORMAL_SAL,0)+ isnull(A.LTERM_ALW,0))  PYMT_BON    /*기본월액*/             ');
          //2013.10.21 장기근속수당은 기본월액에 포함해서 보여준다.-end
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM            /*급여총액*/                            ');
          SQl.Add('      ,SUM(  isnull(A.PYMT_BON,0)+isnull(A.DUTY_ALW,0)+isnull(A.OTH5_ALW,0)                     ');
          SQl.Add('            +isnull(A.HOLI_ALW,0)+isnull(A.OT_ALW,0)  +isnull(A.FAMLY_ALW,0)) total             ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                      ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                          ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.NPEN_MONY,0))   NPEN_MONY           /*국민연금*/                            ');
          SQl.Add('      ,SUM(isnull(A.SPARE_2,0))     SPARE_2             /*건보료*/                              ');
          SQl.Add('      ,SUM(isnull(A.SPARE_1,0))     SPARE_1             /*장기요양보험*/                        ');
          SQl.Add('      ,SUM(isnull(A.CAREINS_MN,0))  CAREINS_MN         /*건보합계*/                             ');
          SQl.Add('      ,SUM(isnull(A.SPARE_2,0) +isnull(A.SPARE_1,0)) TCAREINS_MN                                ');
          SQl.Add('      ,SUM(isnull(A.EMP_INS,0))     EMP_INS               /*고용보험*/                          ');
         //SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0) * 0.009) EMP_INS1     /*고용보험(사업장)0.9%*/                  ');
         //SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0) * 0.00575) COM_INS    /*산재보험 0.575%*/                       ');
          SQl.Add('      ,SUM(Round((isnull(A.PY_T_SUM,0) * 0.009),-1)) EMP_INS1     /*고용보험(사업장)0.9%*/      ');
         // SQl.Add('      ,SUM(Round((isnull(A.PY_T_SUM,0) * 0.00575),-1)) COM_INS    /*산재보험 0.575%*/           ');
         //2015.02.04 산재보험 변경   0.575%* ->0.574%*
          SQl.Add('      ,SUM(case  when A.PY_DT <  ''20150201'' then Round((isnull(A.PY_T_SUM,0) * 0.00575),-1)   ');
          SQl.Add('                 when A.PY_DT >= ''20150201'' then Round((isnull(A.PY_T_SUM,0) * 0.00574),-1)   ');
          SQl.Add('            end) COM_INS                                                                        ');
          SQl.Add('      ,SUM(isnull(A.PY_GATAX_C,0) + isnull(A.BNS_GATAX_C,0)) PAY_GATAX   /*소득세  */           ');
          SQl.Add('      ,SUM(isnull(A.PY_RES_TAX,0) + isnull(A.BNS_RES_TAX,0)) PAY_RES_TAX /*주민세  */           ');
          SQl.Add('      ,SUM(isnull(A.D_MONY_SUM,0))    D_MONY_SUM       /*공제총액*/                             ');
          SQl.Add('      ,SUM(isnull(A.NPEN_MONY,0)  + isnull(A.CAREINS_MN,0)+isnull(A.EMP_INS,0) +                ');
          SQl.Add('           isnull(A.PY_GATAX_C,0) + isnull(A.BNS_GATAX_C,0)                    +                ');
          SQl.Add('           isnull(A.PY_RES_TAX,0) + isnull(A.BNS_RES_TAX,0)                    +                ');
          SQl.Add('           isnull(A.RETCOM_ALW,0) + isnull(A.RETCOM_D_MN,0)                    +                ');
          SQl.Add('           isnull(A.TEACH_MN,0)   + isnull(A.OTH_D_MN1,0) - isnull(A.OTH_D_MN2,0)    ) D_MONY_SUM1   ');
          SQl.Add('      ,SUM(isnull(A.NETINCOM,0))   NETINCOM             /*차인금액(실수령액) */                 ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0)-isnull(A.D_MONY_SUM,0))   NETINCOM1  /*계산차인금액(실수령액) */');

          SQl.Add('      ,SUM(isnull(A.RETCOM_ALW,0))   RETCOM_ALW         /*정산갑근세*/                 ');
          SQl.Add('      ,SUM(isnull(A.RETCOM_D_MN,0))  RETCOM_D_MN        /*정산주민세*/                 ');
          //2014.07.14 생휴공제 추가 -start
          SQl.Add('      ,SUM(isnull(A.OTH_D_MN2,0))    OTH_D_MN2        /*생휴공제*/                     ');
          //2014.07.14 생휴공제 추가 -end

          SQl.Add('  FROM GBMOSALT A                                                                               ');
          SQl.Add('      ,(Select a.YR, a.ID,b.NM ,b.COST_UNT_CD,sum(a.NORMAL_SAL) NORMAL_SAL                      ');
          SQl.Add('              ,sum((a.NORMAL_SAL+isnull(c.ITM_MN,0)+isnull(d.ITM_MN,0))*12) YON                 ');
          SQl.Add('        From  GBMOSALTJ_FIX a, GBSALBCT b                                                       ');
          SQl.Add('            ,(select ITM_SMA_CD,ITM_MN from  GBPYNMMT                                           ');
          SQl.Add('              where ITM_LAR_CD = ''SW'' and  USE_YN = ''Y'' ) c                                 ');
          SQl.Add('            ,(select ITM_SMA_CD,ITM_MN from  GBPYNMMT                                           ');
          SQl.Add('               where ITM_LAR_CD = ''SC'' and  USE_YN = ''Y'' ) d                                ');
          SQl.Add('        Where a.YR >=''' + copy(v_from,1,4)+ '''                                                ');
          SQl.Add('          And a.YR <=''' + copy(v_to,1,4)+ '''                                                  ');
          SQl.Add('          And   a.ID =b.ID                                                                      ');
          SQl.Add('          And   b.OTH5_ALWCD *= c.ITM_SMA_CD                                                    ');
          SQl.Add('          And   b.DUTY_ALWCD *= d.ITM_SMA_CD                                                    ');
          SQl.Add('        Group by a.YR, a.ID,b.NM,b.COST_UNT_CD  ) B                                             ');
          SQl.Add('  WHERE A.ID   = B.ID                                                                           ');
          SQl.Add('    AND SUBSTRING(A.PY_DT,1,4) = B.YR                                                           ');
          SQl.Add('    AND A.PY_DT >= ''' + copy(v_from,1,8)+ '''                                                  ');
          SQl.Add('    AND A.PY_DT <= ''' + copy(v_to,1,8)+ '''                                                    ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                      ');
         end;
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,B.COST_UNT_CD,A.PY_DT                                         ');
          SQl.Add(' ) X                                                                                            ');
          SQl.Add('Group By X.ID         ,X.NM        ,X.JOBTYPE_CD ,X.COST_UNT_CD , X.YON ,SUBSTRING(X.PY_DT,1,4) ');
          SQl.Add('ORDER BY X.COST_UNT_CD,X.JOBTYPE_CD                                                             ');

       //AQuery.SQL.SaveToFile('C:\GBMOSALT.TXT');

        Open;

       Value_Insert(AQuery,  0, va_ID          );
       Value_Insert(AQuery,  1, va_NM          ); 
       Value_Insert(AQuery,  2, va_JOBTYPE_CD  );
       Value_Insert(AQuery,  3, va_COST_UNT_CD );
       Value_Insert(AQuery,  4, va_YON         ); 
       Value_Insert(AQuery,  5, va_PYMT_BON    ); 
       Value_Insert(AQuery,  6, va_PY_T_SUM    ); 
       Value_Insert(AQuery,  7, va_total       ); 
       Value_Insert(AQuery,  8, va_DUTY_ALW    );
       Value_Insert(AQuery,  9, va_OTH5_ALW    );
       Value_Insert(AQuery, 10, va_HOLI_ALW    );
       Value_Insert(AQuery, 11, va_OT_ALW      );
       Value_Insert(AQuery, 12, va_FAMLY_ALW   );
       Value_Insert(AQuery, 13, va_NPEN_MONY   ); 
       Value_Insert(AQuery, 14, va_SPARE_2     );
       Value_Insert(AQuery, 15, va_SPARE_1     );
       Value_Insert(AQuery, 16, va_CAREINS_MN  );
       Value_Insert(AQuery, 17, va_TCAREINS_MN ); 
       Value_Insert(AQuery, 18, va_EMP_INS     ); 
       Value_Insert(AQuery, 19, va_EMP_INS1    ); 
       Value_Insert(AQuery, 20, va_COM_INS     );
       Value_Insert(AQuery, 21, va_PAY_GATAX   );
       Value_Insert(AQuery, 22, va_PAY_RES_TAX );
       Value_Insert(AQuery, 23, va_D_MONY_SUM  );
       Value_Insert(AQuery, 24, va_D_MONY_SUM1 );
       Value_Insert(AQuery, 25, va_NETINCOM    );
       Value_Insert(AQuery, 26, va_NETINCOM1   );
       Value_Insert(AQuery, 27, va_YR          );
       Value_Insert(AQuery, 28, va_RETCOM_ALW  );
       Value_Insert(AQuery, 29, va_RETCOM_D_MN );
       Value_Insert(AQuery, 30, va_OTH_D_MN2   );


      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

function TGB201111S.SEARCH_GBMOSALT1(var v_from,v_to,v_ID :String ;
                             var   va_ID        ,va_NM          ,va_JOBTYPE_CD  ,va_COST_UNT_CD  , va_PYDT  ,
                                   va_YON       ,va_PYMT_BON    ,va_PY_T_SUM    ,va_total        ,
                                   va_DUTY_ALW  ,va_OTH5_ALW    ,va_HOLI_ALW    ,va_OT_ALW       ,
                                   va_FAMLY_ALW ,va_NPEN_MONY   ,va_SPARE_2     ,va_SPARE_1      ,
                                   va_CAREINS_MN,va_TCAREINS_MN ,va_EMP_INS     ,va_EMP_INS1     ,
                                   va_COM_INS   ,va_PAY_GATAX   ,va_PAY_RES_TAX ,va_D_MONY_SUM   ,
                                   va_D_MONY_SUM1,va_NETINCOM   ,va_NETINCOM1   ,va_PY_CD        ,
                                   va_RETCOM_ALW ,va_RETCOM_D_MN,va_OTH_D_MN2   :Variant  ) :  LongInt;
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

//2.급여일자별 합산
     With AQuery Do Begin
         Close;
          SQL.Clear;

          SQl.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,B.COST_UNT_CD  ,A.PY_DT                                          ');
          SQl.Add('      ,SUM(B.YON)  YON                                                                          ');
//          SQl.Add('      ,SUM(isnull(B.NORMAL_SAL,0))    PYMT_BON          /*기본월액*/                            ');
          //2013.10.21 장기근속수당은 기본월액에 포함해서 보여준다.-start
          SQl.Add('      ,SUM(isnull(B.NORMAL_SAL,0)+ isnull(A.LTERM_ALW,0))  PYMT_BON    /*기본월액*/             ');
          //2013.10.21 장기근속수당은 기본월액에 포함해서 보여준다.-end
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0))    PY_T_SUM            /*급여총액*/                            ');
          SQl.Add('      ,SUM(  isnull(A.PYMT_BON,0)+isnull(A.DUTY_ALW,0)+isnull(A.OTH5_ALW,0)                     ');
          SQl.Add('            +isnull(A.HOLI_ALW,0)+isnull(A.OT_ALW,0)  +isnull(A.FAMLY_ALW,0)) total             ');
          SQl.Add('      ,SUM(isnull(A.DUTY_ALW,0))    DUTY_ALW            /*직제수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.OTH5_ALW,0))    OTH5_ALW            /*장애인진료수당*/                      ');
          SQl.Add('      ,SUM(isnull(A.HOLI_ALW,0))    HOLI_ALW            /*휴일수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.OT_ALW,0))      OT_ALW              /*시간외수당*/                          ');
          SQl.Add('      ,SUM(isnull(A.FAMLY_ALW,0))   FAMLY_ALW           /*가족수당*/                            ');
          SQl.Add('      ,SUM(isnull(A.NPEN_MONY,0))   NPEN_MONY           /*국민연금*/                            ');
          SQl.Add('      ,SUM(isnull(A.SPARE_2,0))     SPARE_2             /*건보료*/                              ');
          SQl.Add('      ,SUM(isnull(A.SPARE_1,0))     SPARE_1             /*장기요양보험*/                        ');
          SQl.Add('      ,SUM(isnull(A.CAREINS_MN,0))  CAREINS_MN         /*건보합계*/                             ');
          SQl.Add('      ,SUM(isnull(A.SPARE_2,0) +isnull(A.SPARE_1,0)) TCAREINS_MN                                ');
          SQl.Add('      ,SUM(isnull(A.EMP_INS,0))     EMP_INS               /*고용보험*/                          ');
//          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0) * 0.009) EMP_INS1     /*고용보험(사업장)0.9%*/                  ');
//          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0) * 0.00575) COM_INS    /*산재보험 0.575%*/                       ');
          SQl.Add('      ,SUM(Round((isnull(A.PY_T_SUM,0) * 0.009),-1)) EMP_INS1     /*고용보험(사업장)0.9%*/      ');
//          SQl.Add('      ,SUM(Round((isnull(A.PY_T_SUM,0) * 0.00575),-1)) COM_INS    /*산재보험 0.575%*/           ');
         //2015.02.04 산재보험 변경   0.575%* ->0.574%*
          SQl.Add('      ,SUM(case  when A.PY_DT <  ''20150201'' then Round((isnull(A.PY_T_SUM,0) * 0.00575),-1)   ');
          SQl.Add('                 when A.PY_DT >= ''20150201'' then Round((isnull(A.PY_T_SUM,0) * 0.00574),-1)   ');
          SQl.Add('            end) COM_INS                                                                        ');
          SQl.Add('      ,SUM(isnull(A.PY_GATAX_C,0) + isnull(A.BNS_GATAX_C,0)) PAY_GATAX   /*소득세  */           ');
          SQl.Add('      ,SUM(isnull(A.PY_RES_TAX,0) + isnull(A.BNS_RES_TAX,0)) PAY_RES_TAX /*주민세  */           ');
          SQl.Add('      ,SUM(isnull(A.D_MONY_SUM,0))    D_MONY_SUM       /*공제총액*/                             ');
          SQl.Add('      ,SUM(isnull(A.NPEN_MONY,0)  + isnull(A.CAREINS_MN,0)+isnull(A.EMP_INS,0) +                ');
          SQl.Add('           isnull(A.PY_GATAX_C,0) + isnull(A.BNS_GATAX_C,0)                    +                ');
          SQl.Add('           isnull(A.PY_RES_TAX,0) + isnull(A.BNS_RES_TAX,0)                    +                ');
          SQl.Add('           isnull(A.RETCOM_ALW,0) + isnull(A.RETCOM_D_MN,0)                    +                ');
          SQl.Add('           isnull(A.TEACH_MN,0)   + isnull(A.OTH_D_MN1,0) -isnull(A.OTH_D_MN2,0)        ) D_MONY_SUM1   ');
          SQl.Add('      ,SUM(isnull(A.NETINCOM,0))   NETINCOM             /*차인금액(실수령액) */                 ');
          SQl.Add('      ,SUM(isnull(A.PY_T_SUM,0)-isnull(A.D_MONY_SUM,0))   NETINCOM1  /*계산차인금액(실수령액) */');
          SQl.Add('      ,A.PY_CD                                                                                  ');

          SQl.Add('      ,SUM(isnull(A.RETCOM_ALW,0))   RETCOM_ALW         /*정산갑근세*/                 ');
          SQl.Add('      ,SUM(isnull(A.RETCOM_D_MN,0))  RETCOM_D_MN        /*정산주민세*/                 ');
          //2014.07.14 생휴공제 추가 -start
          SQl.Add('      ,SUM(isnull(A.OTH_D_MN2,0))    OTH_D_MN2        /*생휴공제*/                     ');
          //2014.07.14 생휴공제 추가 -end

          SQl.Add('  FROM GBMOSALT A                                                                               ');
          SQl.Add('      ,(Select  a.YR,a.ID,b.NM,b.COST_UNT_CD,sum(a.NORMAL_SAL) NORMAL_SAL                       ');
          SQl.Add('              ,sum((a.NORMAL_SAL+isnull(c.ITM_MN,0)+isnull(d.ITM_MN,0))*12) YON                 ');
          SQl.Add('        From  GBMOSALTJ_FIX a, GBSALBCT b                                                       ');
          SQl.Add('            ,(select ITM_SMA_CD,ITM_MN from  GBPYNMMT                                           ');
          SQl.Add('              where ITM_LAR_CD = ''SW'' and  USE_YN = ''Y'' ) c                                 ');
          SQl.Add('            ,(select ITM_SMA_CD,ITM_MN from  GBPYNMMT                                           ');
          SQl.Add('               where ITM_LAR_CD = ''SC'' and  USE_YN = ''Y'' ) d                                ');
          SQl.Add('        Where a.YR >=''' + copy(v_from,1,4)+ '''                                                ');
          SQl.Add('          And a.YR <=''' + copy(v_to,1,4)+ '''                                                  ');
          SQl.Add('          And   a.ID =b.ID                                                                      ');
          SQl.Add('          And   b.OTH5_ALWCD *= c.ITM_SMA_CD                                                    ');
          SQl.Add('          And   b.DUTY_ALWCD *= d.ITM_SMA_CD                                                    ');
          SQl.Add('        Group by  a.YR,a.ID,b.NM,b.COST_UNT_CD  ) B                                             ');
          SQl.Add('  WHERE A.ID   = B.ID                                                                           ');
          SQl.Add('    AND A.PY_DT >= ''' + copy(v_from,1,8)+ '''                                                  ');
          SQl.Add('    AND A.PY_DT <= ''' + copy(v_to,1,8)+ '''                                                    ');
          SQl.Add('    AND SUBSTRING(A.PY_DT,1,4) = B.YR                                                           ');
         if v_ID <> 'N' then
         begin
          SQl.Add('    AND ((A.ID ='''+v_ID+''') OR   (A.NM ='''+v_ID+''') )                                       ');
         end;
          SQl.Add('  GROUP BY A.ID,A.NM,A.JOBTYPE_CD,B.COST_UNT_CD ,A.PY_DT ,A.PY_CD                               ');
          SQl.Add('  ORDER BY B.COST_UNT_CD,A.JOBTYPE_CD  ,A.ID ,A.PY_DT                                           ');

       // AQuery.SQL.SaveToFile('C:\GBMOSALT.TXT');

        Open;

       Value_Insert(AQuery,  0, va_ID          );
       Value_Insert(AQuery,  1, va_NM          );
       Value_Insert(AQuery,  2, va_JOBTYPE_CD  ); 
       Value_Insert(AQuery,  3, va_COST_UNT_CD );
       Value_Insert(AQuery,  4, va_PYDT        );
       Value_Insert(AQuery,  5, va_YON         );
       Value_Insert(AQuery,  6, va_PYMT_BON    );
       Value_Insert(AQuery,  7, va_PY_T_SUM    );
       Value_Insert(AQuery,  8, va_total       );
       Value_Insert(AQuery,  9, va_DUTY_ALW    );
       Value_Insert(AQuery, 10, va_OTH5_ALW    );
       Value_Insert(AQuery, 11, va_HOLI_ALW    );
       Value_Insert(AQuery, 12, va_OT_ALW      );
       Value_Insert(AQuery, 13, va_FAMLY_ALW   );
       Value_Insert(AQuery, 14, va_NPEN_MONY   );
       Value_Insert(AQuery, 15, va_SPARE_2     );
       Value_Insert(AQuery, 16, va_SPARE_1     );
       Value_Insert(AQuery, 17, va_CAREINS_MN  );
       Value_Insert(AQuery, 18, va_TCAREINS_MN );
       Value_Insert(AQuery, 19, va_EMP_INS     );
       Value_Insert(AQuery, 20, va_EMP_INS1    );
       Value_Insert(AQuery, 21, va_COM_INS     );
       Value_Insert(AQuery, 22, va_PAY_GATAX   );
       Value_Insert(AQuery, 23, va_PAY_RES_TAX );
       Value_Insert(AQuery, 24, va_D_MONY_SUM  );
       Value_Insert(AQuery, 25, va_D_MONY_SUM1 );
       Value_Insert(AQuery, 26, va_NETINCOM    );
       Value_Insert(AQuery, 27, va_NETINCOM1   );
       Value_Insert(AQuery, 28, va_PY_CD       );
       Value_Insert(AQuery, 29, va_RETCOM_ALW  );
       Value_Insert(AQuery, 30, va_RETCOM_D_MN );
       Value_Insert(AQuery, 31, va_OTH_D_MN2    );

      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGB201111S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB201111S := nil;
   Action := caFree;

end;

procedure TGB201111S.rb_sumClick(Sender: TObject);
begin
 if rb_sum.Checked =true then
   Panel1.Caption :='*조회기간 중 장기근속이 발생한 경우 기본월액에 장기근속수당이 합산되어 산출됩니다.'
 else if rb_mon.Checked =true then
   Panel1.Caption :=  '';
end;

procedure TGB201111S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bt_searchClick(sender);
  end;

end;

end.

