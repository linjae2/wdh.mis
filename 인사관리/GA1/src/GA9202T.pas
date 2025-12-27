unit GA9202T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, ExtCtrls, Grids, Buttons, ComCtrls, printers,ComObj, Variants,
  Spin, AdvCombo, ColCombo, DB, ADODB, Gauges;

type
  TGA9202S = class(TForm)
    Panel1: TPanel;
    Panel4: TPanel;
    Panel7: TPanel;
    Panel11: TPanel;
    Label2: TLabel;
    Label5: TLabel;
    Panel20: TPanel;
    LabelNIGT: TLabel;
    PanelEVEN: TPanel;
    LabelEVEN: TLabel;
    PanelDAY: TPanel;
    LabelDAY: TLabel;
    StringGrid3: TStringGrid;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    EditUser: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Panel5: TPanel;
    Panel10: TPanel;
    BitBtnsave: TBitBtn;
    BitBtnexit: TBitBtn;
    PrintDialog1: TPrintDialog;
    PrinterSetupDialog1: TPrinterSetupDialog;
    Panel6: TPanel;
    Clearbtn: TSpeedButton;
    Speed1: TSpeedButton;
    Speed2: TSpeedButton;
    Speed3: TSpeedButton;
    Speed4: TSpeedButton;
    Speed5: TSpeedButton;
    Speed6: TSpeedButton;
    Speed7: TSpeedButton;
    Label10: TLabel;
    Label11: TLabel;
    EditCOM: TEdit;
    SButtonIMODE: TSpeedButton;
    LabelMSG: TLabel;
    Label17: TLabel;
    EditOFFS: TEdit;
    EditPOFFS: TEdit;
    BitBtn1: TBitBtn;
    Button3: TBitBtn;
    Panel14: TPanel;
    Panel18: TPanel;
    Panel19: TPanel;
    se_Year: TSpinEdit;
    Label3: TLabel;
    se_Month: TSpinEdit;
    Label12: TLabel;
    StringGrid2: TStringGrid;
    StringGrid1: TStringGrid;
    Panel3: TPanel;
    Label1: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    Panel2: TPanel;
    Label14: TLabel;
    cb_deptcd: TColumnComboBox;
    Panel8: TPanel;
    Edit1: TEdit;
    bbt_find: TBitBtn;
    Memo1: TMemo;
    Gauge1: TGauge;
    bbt_Delete: TBitBtn;
    ColumnComboBox1: TColumnComboBox;
    rg_jobtype: TRadioGroup;
    Panel9: TPanel;
    RadioGroup2: TRadioGroup;
    Label15: TLabel;
    bbt_Preview: TBitBtn;
    CDSet1: TADOQuery;
    DS1: TDataSource;
    DS2: TDataSource;
    CDSet2: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet2ID: TStringField;
    CDSet2DAY: TStringField;
    CDSet2D_WORK: TStringField;
    CDSet2N_WORK: TStringField;
    CDSet2S_WORK: TStringField;
    CDSet2A_WORK: TStringField;
    CDSet1CODNAME1: TStringField;
    BitBtnprint: TBitBtn;
    Label21: TLabel;
    Label22: TLabel;
    Label16: TLabel;
    CDSet2B_WORK: TStringField;

    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure StringGrid3DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);

    procedure SpeedBtnClick(Sender: TObject);
    procedure Makeup;
    procedure Search;
    procedure Get_Date;
    procedure Get_Nrwst;
    procedure SetofSpeedBtn;
    procedure Sum_find;
    procedure Get_sum(Col,Row :integer);
    function GetDaysOfMonth( Year, Month : String) : integer;
    procedure AlignDrawCell(Sender: TObject; Col, Row: Integer;
       Rect: TRect; State: TGridDrawState);
    procedure ClearbtnClick(Sender: TObject);
    procedure BitBtnsaveClick(Sender: TObject);
    procedure BtnCheckClick(Sender: TObject);
    procedure Btn1stClick(Sender: TObject);
    procedure StringGrid2SelectCell(Sender: TObject; Col, Row: Integer;
       var CanSelect: Boolean);
    procedure Btn2ndClick(Sender: TObject);

    // for printing...
    procedure BitBtnprintClick(Sender: TObject);
    procedure Print_Setup;
    procedure Print_Title;
    procedure Print_Header;
    procedure Print_Footer;
    procedure Print_detail;
    procedure Print_BaseLine;
    procedure FormDestroy(Sender: TObject);
    procedure Print_approv;
    procedure BitBtnexitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EditCOMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditCOMExit(Sender: TObject);
    procedure EditCOMEnter(Sender: TObject);
    procedure EditOFFSEnter(Sender: TObject);
    procedure EditOFFSExit(Sender: TObject);
    procedure EditOFFSKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditPOFFSEnter(Sender: TObject);
    procedure EditPOFFSExit(Sender: TObject);
    procedure EditPOFFSKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SCOMPUTEClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure se_MonthChange(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure SButtonIMODEClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_DeleteClick(Sender: TObject);

   // 특정 데이타를 EXCEL로 보낸다
    procedure trans_excel(title :string; UserGrid1: TStringGrid; UserGrid2: TStringGrid; UserGrid3: TStringGrid);
    procedure ColumnComboBox1Change(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure rg_jobtypeClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure StringGrid2Click(Sender: TObject);

    // EXCEL 데이터를 grid로 보낸다.
    //procedure trans_grid(title :string; UserGrid: TStringGrid);
  private
    AQuery : TADOQuery;
    DayNumberOfMonth : Integer;
    LoginTime,Click_btn  : String;    //Form Access Time
    function Check_Groupcnt(Workday : String) : String;
    procedure Scend_Rtn;
    procedure Open_GAINSAMT_Procedure(ID,DEPT_CD : String);
    Function  StringGrid2_MaxRow_Return(ID : String) : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
   GA9202S: TGA9202S;

implementation

uses GADMCOT,
     PCLASS2,
     mUtils, GWFuncs,
     GA9202_1B;


{$R *.DFM}

var SELECTED_ROW_COLOR,SELECTED_ROW_BUFFER : String; //눌려진 버튼의 근무코드,색상 저장
    DutyStr : array[0..200] of String; //금지패턴 확인을 위한 근무코드 저장 배열
    DuCd, DuDy : Variant;
    DuCnt : LongInt;
    DownFlag : String;
    g_Chk : Boolean;
    g_Col, g_Row : Integer;

procedure TGA9202S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    Release;
end;

procedure TGA9202S.FormCreate(Sender: TObject);
var i : Integer;
    rs : LongInt;
begin
     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;
     se_Year.Text := (Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,1,4));
     se_Month.Text := (Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,5,2));
     GADMCOS.CDSet_Sysdate.Active := False;

     GADMCOS.CDSet099.Active := False;
     GADMCOS.CDSet099.Active := True;
      GADMCOS.CDSet099.First;
      With GADMCOS.CDSet099 do
      begin
        cb_deptcd.ComboItems.Clear;
        First;
        While Not Eof do
        begin
          with cb_deptcd.ComboItems.Add do
          begin
               Strings.Add(FieldByName('CODNAME').AsString);
               Strings.Add(FieldByName('CCD').AsString);
          end;
          with ColumnComboBox1.ComboItems.Add do
          begin
               Strings.Add(FieldByName('CODNAME').AsString);
               Strings.Add(FieldByName('CCD').AsString);
          end;
          Next;
        end;
      end;

      cb_deptcd.Text := ColumnComboBox1.ColumnItems[ColumnComboBox1.ItemIndex,0];


     Click_btn := 'D';

     Makeup;  //기본 타이틀 및 당월 일수,요일 출력

     SELECTED_ROW_COLOR := '0';
     SELECTED_ROW_BUFFER :='';

     for i := 0 to 200 do DutyStr[i] := '';


     Ducnt := rs;


end;

procedure TGA9202S.Makeup; {기본 타이틀 및 당월 일수,요일 출력}
var TextSize,i,j : Integer;
begin
   StringGrid3.Cells[0,0] := 'D 근무자수';
   StringGrid3.Cells[0,1] := 'N 근무자수';
   StringGrid3.Cells[0,2] := 'S 근무자수';
   StringGrid3.Cells[0,3] := '총근무자수';

    StringGrid2.RowCount := 0;
    for i := 0 to StringGrid2.RowCount - 1 do
    begin
      for j := 0 to StringGrid2.ColCount - 1 do
      begin
        StringGrid2.Cells[j,i] := '';//날짜 뿌리기
      end;
    end;
    StringGrid2.Repaint;

    for i := 0 to StringGrid3.RowCount - 1 do
    begin
      for j := 1 to StringGrid3.ColCount - 1 do
      begin
        StringGrid3.Cells[j,i] := '';//날짜 뿌리기
      end;
    end;
    StringGrid3.Repaint;

   Get_Date;  // 당월의 날짜와 요일, 공휴일을 출력한다.
end;

         {해당월의 총 일수를 구하는 함수}
function TGA9202S.GetDaysOfMonth( Year, Month : String) : integer;
const
   days : array [1..12] of integer = (31,28,31,30,31,30,31,31,30,31,30,31); {각월의 날짜수}
begin
   if ((StrToInt(Year) mod 4 = 0) and
      ((StrToInt(Year) mod 100 <> 0) or (StrToInt(Year) mod 400 = 0))) and
      (StrToInt(Month) = 2) then {윤년 2월달이면}
      result := 29
   else
      result := days[StrToInt(Month)];
end;

procedure TGA9202S.Get_Date; {날짜, 공휴일, 요일을 StringGrid1에 뿌리는 procedure}
var NowDate : TDateTime;
    rows, i ,j: integer;
    day: String;              // 요일.
    holiday, holiname: Variant;
begin
    for i:= 1 to 35 do
    begin
        StringGrid1.Cells[i + 1,0] := '';//날짜 뿌리기
        StringGrid1.Cells[i + 1,1] := '';//날짜 뿌리기
    end;

    // 휴일은 일요일및 공휴일의 수와 상관없이 7~8을 지정합니다.
    // 화면에서 직접 휴일수를 입력하도록 바꿉니다.
    DayNumberOfMonth := 0;
    DayNumberOfMonth := GetDaysOfMonth(se_Year.Text, se_Month.Text);



    for i:= 1 to DayNumberOfMonth do
    begin
        StringGrid1.Cells[i + 1,0] := IntToStr(i);//날짜 뿌리기
        if i < 10 then    //한자리수 날짜에 '0' 붙여 두자리로.
            NowDate := StrToDate(se_Year.Text + '-'
                       + se_Month.Text + '-' + '0' + IntToStr(i))
        else
            NowDate := StrToDate(se_Year.Text + '-'
                       + se_Month.Text + '-' + IntToStr(i));

        Case (DayOfWeek(NowDate)-1) of     // DayOfWeek 는 델파이 함수로
           1:  day := '월';                // yyyy-mm-dd 값을 입력 받아
           2:  day := '화';                // {1, 2, 3, 4, 5, 6, 7} 을 리턴
           3:  day := '수';                // 하는데 각각의 정수값은
           4:  day := '목';                // {일,월,화,수,목,금,토}에 대응하므로
           5:  day := '금';                // 현재 이 프로그램에서 사용하는
           6:  day := '토';                // {월,화,수,목,금,토,일} 형태로
           0:  day := '일';                // 바꾸기 위해 1을 빼고, Grid에 뿌릴때는
        end;                               // 일요일의 경우 '0'을 '7'로 바꿔준다.

        StringGrid1.Cells[i+1,1] := day;      // 요일 Write.

        {숨겨 놓은 Row에 요일number(1..8) 값 뿌리기}
        if (StringGrid1.Cells[i+1,2] <> '8')and((DayOfWeek(NowDate)-1)<>0) then
           StringGrid1.Cells[i+1,2] := IntToStr(DayOfWeek(NowDate)-1) //평일은 그대로
        else if ((DayOfWeek(NowDate)-1) = 0) then
           StringGrid1.Cells[i+1,2] := '7';  //일요일은 '0'에서 '7'로 바꾸어 출력
    end;
end;

procedure TGA9202S.Get_Nrwst;                      //조회시 호출되는 프로시저로
var i, j, rows, daynum          : integer;          //당월 기 작성된 근무표를
    v_meddept, v_dutydate       : String;           //단순 select
    nurselvl, hname   , empno   ,
    dispseqn, dutycode, hloffcnt,
    mnoffcnt, holdycnt,memo1,meddept : Variant;
begin
    try
      if Trim(cb_deptcd.Text) <> '' then
      v_meddept := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1];

      // 근무표 년월, 근무표의 날짜는 무조건 그달의 1일로 들어 있습니다. ㅂㅎㅅ
      if StrToInt(se_Month.text) < 10 then
        v_dutydate := se_Year.Text +  '0' + IntToStr(StrToInt(se_Month.Text))
      else
        v_dutydate := se_Year.Text + se_Month.Text ;

      Open_GAINSAMT_Procedure('',ColumnComboBox1.ColumnItems[ColumnComboBox1.ItemIndex,1]);
      with CDSet2 do
      begin


// 2008-04-03 김준열(당직근무명령서 레포트 미리보기 형식 추가하기 위하여 새로 만듦.
{
        Sql.Clear;
        Sql.ADD(' SELECT ID,SUBSTRING(ONWTCH_DTE,7,2)    DAY,        ');
        Sql.ADD('        SUM(CONVERT(INTEGER,ONWTCH_CD)) D_WORK,     ');
        Sql.ADD('        SUM(CONVERT(INTEGER,HOLI_YN))   N_WORK,     ');
        Sql.ADD('        SUM(CONVERT(INTEGER,SAT_CD))    S_WORK FROM GADANGPT ');
        Sql.Add(' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' ');
        if Trim(cb_deptcd.Text) <> '' then
        Sql.Add('   AND ONWTCH_PLC = ''' + Trim(v_meddept) + ''' ');
        Sql.ADD(' GROUP BY ID,SUBSTRING(ONWTCH_DTE,7,2)  ');
        Sql.Add(' ORDER BY ID,SUBSTRING(ONWTCH_DTE,7,2) ');
        Open;
        if RecordCount > 0 then
        begin
          First;
          While Not Eof do
          begin
            for Rows := 0 to  StringGrid2.RowCount - 1 do
            begin
              if Trim(StringGrid2.Cells[1,Rows]) = Trim(FieldByName('ID').AsString) then
              begin
                if Trim(FieldByName('D_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'D'
                else if Trim(FieldByName('N_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'N'
                else if Trim(FieldByName('S_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'S';
                Break;
              end;
            end;

            Next;
          end;
        end;
}
        Sql.Clear;
        Sql.ADD(' SELECT ID,SUBSTRING(ONWTCH_DTE,7,2)    DAY,                                                                                                              ');
        Sql.ADD('CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) = 1 AND SUM(CONVERT(INTEGER,HOLI_YN)) IS NULL AND SUM(CONVERT(INTEGER,SAT_CD)) IS NULL THEN ''D'' ELSE '''' END D_WORK,   ');
        Sql.ADD('CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) IS NULL  AND SUM(CONVERT(INTEGER,HOLI_YN)) = 1 AND SUM(CONVERT(INTEGER,SAT_CD)) IS NULL THEN ''N'' ELSE '''' END N_WORK,  ');
        Sql.ADD('CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) IS NULL  AND SUM(CONVERT(INTEGER,HOLI_YN)) IS NULL AND SUM(CONVERT(INTEGER,SAT_CD)) = 1 THEN ''S'' ELSE '''' END  S_WORK, ');
        Sql.ADD('CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) = 1  AND SUM(CONVERT(INTEGER,HOLI_YN)) = 1 AND SUM(CONVERT(INTEGER,SAT_CD)) IS NULL THEN ''A'' ELSE '''' END  A_WORK,      ');
        Sql.ADD('CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) IS NULL  AND SUM(CONVERT(INTEGER,HOLI_YN)) = 1 AND SUM(CONVERT(INTEGER,SAT_CD)) = 1 THEN ''B'' ELSE '''' END  B_WORK      ');
        Sql.ADD('FROM GADANGPT ');
        Sql.Add(' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' ');
        if Trim(cb_deptcd.Text) <> '' then
        Sql.Add('   AND ONWTCH_PLC = ''' + Trim(v_meddept) + ''' ');
        Sql.ADD(' GROUP BY ID,SUBSTRING(ONWTCH_DTE,7,2)  ');
        Sql.Add(' ORDER BY ID,SUBSTRING(ONWTCH_DTE,7,2) ');
        Open;
        if RecordCount > 0 then
        begin
          First;
          While Not Eof do
          begin
            for Rows := 0 to  StringGrid2.RowCount - 1 do
            begin
              if Trim(StringGrid2.Cells[1,Rows]) = Trim(FieldByName('ID').AsString) then
              begin
                if Trim(FieldByName('D_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'D'
                else if Trim(FieldByName('N_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'N'
                else if Trim(FieldByName('S_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'S'
                else if Trim(FieldByName('A_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'A'
                else if Trim(FieldByName('B_WORK').AsString) <> '' then
                  StringGrid2.Cells[FieldByName('DAY').AsInteger + 1, Rows] := 'B';
                Break;
              end;
            end;

            Next;
          end;
        end;

      end;

    finally
      Screen.Cursor := crDefault;
    end;

      //개인별,일자별 합계를 구하여 보여주고
      Sum_find;

end;



//새로운 달의 근무표를 만들때
procedure TGA9202S.Search;                         //추가시 호출되는 프로시저로
var rows, i, j, rday,                               //현재 병동인력구성상태와
    Rowcnt : Integer;             //전월 근무표의 누적휴일수를
    v_meddept, v_lastmonth   ,
    empnoNREMT,empnoNRWST: String;                   //Grid에 출력한다.
    a_dispseqn, b_nurselvm, b_nurselvl, a_empno,
    va_empno, a_hname, retdate, va_hloffcnt,va_meddept : Variant;
begin
    DayNumberOfMonth := GetDaysOfMonth(se_Year.Text,se_Month.Text); //총일수



    if (rows > 16) then
       StringGrid2.RowCount := rows
    else
       StringGrid2.RowCount := 16;      // 최소 Rowcount


    for i := 0 to rows - 1 do
    begin

       //등급과 성명(외래부서는 진료과를 보여준다)
       if v_meddept = 'OPD' then
          if va_meddept[i] = '' then
             StringGrid2.Cells[0,i] := '   '         + ' ' + a_hname[i]
          else
             StringGrid2.Cells[0,i] := va_meddept[i] + ' ' + a_hname[i]
       else
          StringGrid2.Cells[0,i] := b_nurselvl[i] + ' ' + a_hname[i];  //등급과 성명

       //사번도 같이 세팅한다.
       StringGrid2.Cells[43,i] := a_empno[i];

        if (Copy(retdate[i],5,2) = se_Month.Text) then
        begin
            rday := StrtoInt(copy(retdate[i],7,2));

            for j := rday to DayNumberOfMonth do
                StringGrid2.Cells[j + 1,i] := 'X';  //퇴직예정자 'R' 미리 출력
        end;

        //최우선 순위자를 책임자로 출력
        EditUser.Text := s_UserId + ' ' + s_UserNm;  //최우선 순위자를 책임자로 출력
    end;


    Rowcnt := rows;     //인원수
    if se_Month.Text = '01' then
       v_LastMonth := InttoStr(StrtoInt(se_Year.Text) - 1) + '/12/01';


    //현재 화면에 나온 사람수만큼 돌면서
    for i := 0 to Rowcnt - 1 do
    begin
        //일단 초기화
        StringGrid2.Cells[1,i]  := '0.0';
        //StringGrid2.Cells[40,i] := FormatFloat('##0.0',StrToFloat('0') - StrToFloat(EditOffday.Text));

        //화면의 선택된 한사람에 대해
        //근무표의 리스트 갯수만큼 돌면서
        for j := 0 to rows - 1 do
        begin
            empnoNREMT := a_empno[i];
            empnoNRWST := va_empno[j];
            //환자번호가 일치하면(근무자명단=근무표) 전월근무수를 세팅
            if (a_empno[i] = va_empno[j]) then
            begin
                if Trim(va_hloffcnt[j])= '' then
                   va_hloffcnt[j] := '0';

                StringGrid2.Cells[1,i]  := FormatFloat('##0.0',StrToFloat(va_hloffcnt[j])); //전달의 당월누적휴일수를 전월누적off에 사용
                break;
            end;
        end;
    end;
end;


/////////////////////////////////////////////////////////////////////////////////
//작업중에 선택한 row,col의 십자형 합계를 구하는 프로시저.(Sum_Find의 일부)
/////////////////////////////////////////////////////////////////////////////////
procedure TGA9202S.Get_sum(Col,Row :integer);
var i, j, k, d_cnt, e_cnt, n_cnt, c_cnt,
    f_cnt, s_cnt, m_cnt, h_cnt, dr_cnt,
    er_cnt, nr_cnt, cr_cnt, pr_cnt, Rowcnt: integer;
    Off_Cnt,Lft_Cnt: Single;
begin
    /////////////////////// 변수 먼저 초기화 /////////////////////////

    d_cnt  := 0;  {DAY 근무일수}
    e_cnt  := 0;  {EVENING 근무일수}
    n_cnt  := 0;  {NIGHT 근무일수}
    c_cnt  := 0;  {Call 근무일수 }
    f_cnt  := 0;  {OFF 일수}
    h_cnt  := 0;  {Half DAY 일수}
    s_cnt  := 0;  {병가 일수}
    m_cnt  := 0;  {생리휴가 일수}
    dr_cnt := 0;  {DAY 근무자수}
    er_cnt := 0;  {EVENING 근무자수}
    nr_cnt := 0;  {NIGHT 근무자수}
    cr_cnt := 0;  { }
    pr_cnt := 0;  {중간번 근무자수}
    Off_Cnt := 0; { }
    Lft_Cnt := 0; { }
    Rowcnt  := 0;


    for j := 0 to StringGrid2.RowCount - 1 do begin
        if (StringGrid2.Cells[0,j] = '') then  break;
        Rowcnt := j;    //비어있는 Row는 계산하지 않도록 마지막 Row 기억.
    end;

    /////////////////////// 일자별 합계를 구해 보여줌 /////////////////////////

   //일별 통계
   for j := 0 to Rowcnt do
      if       StringGrid2.Cells[Col,j] = 'D'     then  dr_cnt := dr_cnt + 1
      else if  StringGrid2.Cells[Col,j] = 'N'     then  er_cnt := er_cnt + 1
      else if  StringGrid2.Cells[Col,j] = 'S'     then  nr_cnt := nr_cnt + 1
      else if  StringGrid2.Cells[Col,j] = 'A'     then
      begin
           dr_cnt := dr_cnt + 1;
           er_cnt := er_cnt + 1;
      end
      else if  StringGrid2.Cells[Col,j] = 'B'     then
      begin
           er_cnt := er_cnt + 1;
           nr_cnt := nr_cnt + 1;
      end
      else if  StringGrid2.Cells[Col,j] = 'C'     then
      begin
           dr_cnt := dr_cnt + 1;
           nr_cnt := nr_cnt + 1;
      end
      else if  StringGrid2.Cells[Col,j] = 'Z'     then
      begin
           dr_cnt := dr_cnt + 1;
           er_cnt := er_cnt + 1;
           nr_cnt := nr_cnt + 1;
      end;

   // D 일직
   if dr_cnt > 0 then     StringGrid3.Cells[Col - 1,0] := IntToStr(dr_cnt)
   else                    StringGrid3.Cells[Col - 1,0] := '';

   // E 당직
   if er_cnt > 0 then     StringGrid3.Cells[Col - 1,1] := IntToStr(er_cnt)
   else                    StringGrid3.Cells[Col - 1,1] := '';


   // m 토요근무
   if nr_cnt > 0 then     StringGrid3.Cells[Col - 1,2] := IntToStr(nr_cnt)
   else                    StringGrid3.Cells[Col - 1,2] := '';

   // 총 근무자수
   if (dr_cnt + er_cnt + nr_cnt) > 0 then
          StringGrid3.Cells[Col - 1,3] := IntToStr(dr_cnt + er_cnt + nr_cnt)
   else   StringGrid3.Cells[Col - 1,3] := '';


    /////////////////////// 개인별 합계를 구해 보여줌 /////////////////////////

    //개인별 통계(가로로 sum)
    for i := 0 to 30 do
    begin
        if      StringGrid2.Cells[i + 2,Row] = 'D' then  d_cnt := d_cnt + 1
        else if StringGrid2.Cells[i + 2,Row] = 'N' then  e_cnt := e_cnt + 1
        else if StringGrid2.Cells[i + 2,Row] = 'S' then  n_cnt := n_cnt + 1
        else if StringGrid2.Cells[i + 2,Row] = 'A' then
        begin
            d_cnt := d_cnt + 1;
            e_cnt := e_cnt + 1;
        end
        else if StringGrid2.Cells[i + 2,Row] = 'B' then
        begin
            e_cnt := e_cnt + 1;
            n_cnt := n_cnt + 1;
        end
        else if StringGrid2.Cells[i + 2,Row] = 'C' then
        begin
            d_cnt := d_cnt + 1;
            n_cnt := n_cnt + 1;
        end
        else if StringGrid2.Cells[i + 2,Row] = 'Z' then
        begin
            d_cnt := d_cnt + 1;
            e_cnt := e_cnt + 1;
            n_cnt := n_cnt + 1;
        end;
   end;

   //D
   if d_cnt > 0 then   StringGrid2.Cells[33,Row] := IntToStr(d_cnt)
   else                 StringGrid2.Cells[33,Row] := '';
   //E
   if e_cnt > 0 then   StringGrid2.Cells[34,Row] := IntToStr(e_cnt)
   else                 StringGrid2.Cells[34,Row] := '';
   if n_cnt > 0 then   StringGrid2.Cells[35,Row] := IntToStr(n_cnt)
   else                 StringGrid2.Cells[35,Row] := '';

   if (d_cnt + e_cnt + n_cnt) > 0 then
      StringGrid2.Cells[36,Row] := IntToStr(d_cnt + e_cnt + n_cnt)
   else
      StringGrid2.Cells[36,Row] := '';

    d_cnt  := 0;  {DAY 근무일수}
    e_cnt  := 0;  {EVENING 근무일수}
    n_cnt  := 0;  {NIGHT 근무일수}
    c_cnt  := 0;  {Call 근무일수 }
    f_cnt  := 0;  {OFF 일수}
    h_cnt  := 0;  {Half DAY 일수}
    s_cnt  := 0;  {병가 일수}
    m_cnt  := 0;  {생리휴가 일수}
    dr_cnt := 0;  {DAY 근무자수}
    er_cnt := 0;  {EVENING 근무자수}
    nr_cnt := 0;  {NIGHT 근무자수}
    cr_cnt := 0;  { }
    pr_cnt := 0;  {중간번 근무자수}
    Off_Cnt := 0; { }
    Lft_Cnt := 0; { }
    Rowcnt  := 0;
end;


/////////////////////////////////////////////////////////////////////////////////
//전체적으로 합계를 구하는 작업.(가로,세로)
/////////////////////////////////////////////////////////////////////////////////
procedure TGA9202S.Sum_find;
var i, j, k, d_cnt, e_cnt, n_cnt, c_cnt,
    f_cnt, s_cnt, m_cnt, dr_cnt, Rowcnt,
    h_cnt, er_cnt, nr_cnt, cr_cnt, pr_cnt: Integer;
    Off_Cnt: Single;
begin
    d_cnt  := 0;  //DAY 근무일수
    e_cnt  := 0;  //EVENING 근무일수
    n_cnt  := 0;  //NIGHT 근무일수
    c_cnt  := 0;  //call count
    f_cnt  := 0;  //OFF 일수
    h_cnt  := 0;  //Half DAY 일수
    s_cnt  := 0;  //병가 일수
    m_cnt  := 0;  //생리휴가 일수
    dr_cnt := 0;  //DAY 근무자수
    er_cnt := 0;  //EVENING 근무자수
    nr_cnt := 0;  //NIGHT 근무자수
    cr_cnt := 0;  //Call 근무자수
    pr_cnt := 0;  //중간번 근무자수
    Off_Cnt := 0;

    //비어있는 Row는 계산하지 않도록 마지막 ROW기억.
    Rowcnt := 0;
    for j := 0 to StringGrid2.RowCount - 1 do begin
        if (StringGrid2.Cells[0,j] = '') then  break;
        Rowcnt := j;
    end;

    //////////////////// 일자별 합계를 구해 화면에 보인다 /////////////////////

    //각 요일별 합계를 구하는 작업
    for i := 0 to 30 do begin
       for j := 0 to Rowcnt do
          if (StringGrid2.Cells[i + 2,j] = 'D')       then  dr_cnt := dr_cnt + 1
          else if  StringGrid2.Cells[i + 2,j] = 'N'   then  er_cnt := er_cnt + 1
          else if  StringGrid2.Cells[i + 2,j] = 'S'   then  nr_cnt := nr_cnt + 1
          else if  StringGrid2.Cells[i + 2,j] = 'A'   then
          begin
              dr_cnt := dr_cnt + 1;
              er_cnt := er_cnt + 1;
          end
          else if  StringGrid2.Cells[i + 2,j] = 'B'   then
          begin
              er_cnt := er_cnt + 1;
              nr_cnt := nr_cnt + 1;
          end
          else if  StringGrid2.Cells[i + 2,j] = 'C'   then
          begin
              dr_cnt := dr_cnt + 1;
              nr_cnt := nr_cnt + 1;
          end
          else if  StringGrid2.Cells[i + 2,j] = 'Z'   then
          begin
              dr_cnt := dr_cnt + 1;
              er_cnt := er_cnt + 1;
              nr_cnt := nr_cnt + 1;
          end;

          // D 근무자수
          if dr_cnt > 0 then    StringGrid3.Cells[i + 1,0] := IntToStr(dr_cnt)
          else                  StringGrid3.Cells[i + 1,0] := '';

          // E 근무자수
          if er_cnt > 0 then    StringGrid3.Cells[i + 1,1] := IntToStr(er_cnt)
          else                  StringGrid3.Cells[i + 1,1] := '';

          // m 근무자수
          if nr_cnt > 0 then    StringGrid3.Cells[i + 1,2] := IntToStr(nr_cnt)
          else                  StringGrid3.Cells[i + 1,2] := '';

          // 총 근무자수
          if (dr_cnt + er_cnt + nr_cnt) > 0 then
                 StringGrid3.Cells[i + 1,3] := IntToStr(dr_cnt + er_cnt + nr_cnt)
          else   StringGrid3.Cells[i + 1,3] := '';

          //변수초기화후 다음컬럼을 계산
          dr_cnt := 0;          er_cnt := 0;
          nr_cnt := 0;          cr_cnt := 0;
          pr_cnt := 0;
    end;


    //////////////////// 개인별 합계를 구해 화면에 보인다 /////////////////////


    //각 개인별 합계를 구하는작업
    for j := 0 to Rowcnt do begin
       for i := 0 to 30 do
       begin
          if      StringGrid2.Cells[i + 2,j] = 'D' then   d_cnt  := d_cnt + 1
          else if StringGrid2.Cells[i + 2,j] = 'N' then   e_cnt  := e_cnt + 1
          else if StringGrid2.Cells[i + 2,j] = 'S' then   n_cnt  := n_cnt + 1
          else if StringGrid2.Cells[i + 2,j] = 'A' then
          begin
              d_cnt  := d_cnt + 1;
              e_cnt  := e_cnt + 1;
          end
          else if StringGrid2.Cells[i + 2,j] = 'B' then
          begin
              e_cnt  := e_cnt + 1;
              n_cnt  := n_cnt + 1;
          end
          else if StringGrid2.Cells[i + 2,j] = 'C' then
          begin
              d_cnt  := d_cnt + 1;
              n_cnt  := n_cnt + 1;
          end
          else if StringGrid2.Cells[i + 2,j] = 'Z' then
          begin
              d_cnt  := d_cnt + 1;
              e_cnt  := e_cnt + 1;
              n_cnt  := n_cnt + 1;
          end;
       end;

       //D
       if d_cnt > 0 then  StringGrid2.Cells[33,j] := IntToStr(d_cnt)
       else               StringGrid2.Cells[33,j] := '';
       //E
       if e_cnt > 0 then  StringGrid2.Cells[34,j] := IntToStr(e_cnt)
       else               StringGrid2.Cells[34,j] := '';
       //d
       if n_cnt > 0 then    StringGrid2.Cells[35,j] := IntToStr(n_cnt)
       else                 StringGrid2.Cells[35,j] := '';

       //변수초기화후 다음라인을 계산
       d_cnt  := 0;       e_cnt  := 0;
       n_cnt  := 0;       c_cnt  := 0;
       f_cnt  := 0;       h_cnt  := 0;
       s_cnt  := 0;       m_cnt  := 0;
       Off_Cnt := 0;
    end;
end;

procedure TGA9202S.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
var StartPos_l,StartPos_t : integer;
begin
    with StringGrid1.Canvas do
    begin
       if (StringGrid1.Cells[Col,1] = '일') or
          (StringGrid1.Cells[Col,2] = '8')
          then Font.Color := ClRed                   //일,공휴일은 빨간색으로
       else if StringGrid1.Cells[Col,1] = '토' then
               Font.Color := ClBlue                  //토요일은 파랑색으로
       else    Font.Color := ClBlack;                //평일은 검정색.

       //모두 중앙정렬
       FillRect(Rect);
       StartPos_l := Rect.Left + trunc(( (Rect.Right - Rect.Left)-
                     TextWidth(StringGrid1.Cells[Col,Row]) )/2);
       StartPos_t := Rect.Top + trunc(( (Rect.Bottom - Rect.Top)-
                     TextHeight(StringGrid1.Cells[Col,Row]) )/2);
       TextOut(StartPos_l,StartPos_t,StringGrid1.Cells[Col,Row]);
    end;
end;

procedure TGA9202S.StringGrid2DrawCell(Sender: TObject; Col,
  Row: Integer; Rect: TRect; State: TGridDrawState);
var i,j,k,StartPos_l,StartPos_t,daynum : Integer;
    SpdIndex : array[0..21] of Integer;
begin
////2008.06.04 이주희선생님 요청 포커스나 셀렉트가 되어도 파란색으로 선택되지 않도록 -start
  with TStringGrid(Sender) do
  begin
    if gdFocused in State then
     begin
      Canvas.Brush.Color := clwhite;
      Canvas.font.Color := clBtnText;
     end
    else if gdSelected in State then
    begin
      Canvas.Brush.Color := clwhite;
      Canvas.font.Color := clBtnText;
    end;
  end;

////2008.06.04 이주희선생님 요청 포커스나 셀렉트가 되어도 파란색으로 선택되지 않도록
   //#인경우 빈칸으로 바꿈
   if StringGrid2.Cells[Col,Row] = '#' then
   begin
      StringGrid2.Cells[Col,Row] := '';
      exit;
   end;

   // 2008-04-10 연번을 추가하고 0번째 col 은 좌측정렬로 처리 한다.
   if (Col = 0) then
   begin
      SetTextAlign(StringGrid2.Canvas.Handle, TA_LEFT);
      Exit;
   end;

   for daynum := 28 to 32 do     //날짜수 Check.
       if StringGrid1.Cells[daynum + 1,0] = '' then break;

   k := 0;
   for i := 0 to GA9202S.ComponentCount - 1 do
       if copy(GA9202S.Components[i].name,1,5)='Speed' then begin
          SpdIndex[k] := i;     //스피드버튼의 컴포넌트 인덱스를 저장
          k := k + 1;
       end;

   for i := 0 to 6 do
      if (TSpeedButton(GA9202S.Components[SpdIndex[i]]).Down = true) Then
      begin
          break;                 //현재 눌려진 버튼의 인덱스를 i에 저장.
      end;

   with StringGrid2.Canvas do
   begin

      if (Copy(DutyStr[Row],Col+6,1)='!') and (Col>1) and (Col<daynum+1) and
         (StringGrid2.Cells[0,Row] <> '') then
          Brush.Color := cl3DLight   //금지패턴에 어긋난 부분 모두를 회색으로

      else if (Copy(DutyStr[Row],Col+6,1)='?')and(Col >1)and(Col<daynum+1)and
         (StringGrid2.Cells[0,Row] <> '') then
          Brush.Color := clYellow    //금지패턴에 어긋난 결정적인 날을 노랑색으로

      //눌려진 버튼의 근무형태와 색상을 가져다 뿌린다. clear 버튼은 지운다.
      else If (gdSelected in state) and (Col < daynum + 1) and (Col>1) and
         (StringGrid2.Cells[Col,Row]<>selected_Row_buffer) and
         (StringGrid2.Cells[0,Row] <> '') Then
      begin
         if (selected_Row_buffer <>'') then
         begin
            StringGrid2.Cells[Col,Row] := SELECTED_ROW_BUFFER;
             if gdSelected in State Then Font.Color := clYellow
             else                        Font.Color := clBlue;
               TextOut(Rect.Left,Rect.Top,StringGrid2.Cells[Col,Row]);

         end
         else if (Clearbtn.Down = True) then
            StringGrid2.Cells[Col,Row] := SELECTED_ROW_BUFFER;
         Font.Style := Font.Style +[];
         Font.Size := 10;

      end
      //버튼이 눌려져 있지 않으면 코드에 해당하는 색상을 찾아 뿌린다.
      else if(StringGrid2.Cells[Col,Row]<>'')and(Col<daynum+1)and(Col>1)then
      begin
         for i := 0 to k-1 do
            if (TSpeedButton(GA9202S.Components[SpdIndex[i]]).Caption  = StringGrid2.Cells[Col,Row]) Then
            begin
               Font.Color := TSpeedButton(GA9202S.Components[SpdIndex[i]]).Font.color;
               break;
            end;

         Font.Style := Font.Style +[];
         Font.Size := 10;
      end

      //개인별 통계부분은 밝은 회색으로
      else if (Col > 32) and (Col < 37) then
         Brush.Color := cl3DLight

      //당월 누적off수
      else if (Col = 37)  then
         Brush.Color := clTeal
      else if ((Col = 1) or (Col = 38))  then
         Brush.Color := clYellow

      //fixed cell 인 경우 중앙정렬만
      else begin
         AlignDrawCell(Sender,Col,Row,Rect,State);
         exit;
      end;

      //마무리
      FillRect(Rect);
      StartPos_l := Rect.Left + trunc(((Rect.Right - Rect.Left)-
                    TextWidth(StringGrid2.Cells[Col,Row]))/2);
      StartPos_t := Rect.Top + trunc(((Rect.Bottom - Rect.Top)-
                    TextHeight(StringGrid2.Cells[Col,Row]))/2);
      TextOut(StartPos_l,StartPos_t,StringGrid2.Cells[Col,Row]);
   end;
end;


procedure TGA9202S.StringGrid3DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
////2008.06.04 이주희선생님 요청 포커스나 셀렉트가 되어도 파란색으로 선택되지 않도록 -start
  with TStringGrid(Sender) do
  begin
     if gdSelected in State then
    begin
      Canvas.Brush.Color := $00ECF2E3;
      Canvas.font.Color := clBtnText;
    end
  end;

////2008.06.04 이주희선생님 요청 포커스나 셀렉트가 되어도 파란색으로 선택되지 않도록

    AlignDrawCell(Sender,Col,Row,Rect,State);  // 중앙정렬만
end;

procedure TGA9202S.SetofSpeedBtn;
var i,k,rows : Integer;
    SpdIndex : array[0..21] of Integer;  //스피드버튼들의 인덱스를 저장하는 배열(20개)
    dutycode,dutycolor,dutyname : Variant;
begin

     k := 0;
     for i := 0 to ComponentCount - 1 do
         if copy(Components[i].name,1,5)='Speed' then begin
            SpdIndex[k] := i;           //스피드버튼들의 인덱스를 배열에 저장
            k := k + 1;
         end;
     for i := 0 to rows - 1 do
     begin    //select한 값들을 버튼에 적용
         TSpeedButton(Components[SpdIndex[i]]).visible := True;
         TSpeedButton(Components[SpdIndex[i]]).Caption := dutycode[i];
         TSpeedButton(Components[SpdIndex[i]]).Hint := dutyname[i];
         TSpeedButton(Components[SpdIndex[i]]).Font.Color
                     := TColor(StrToInt('$' + dutycolor[i]));
     end;
end;

procedure TGA9202S.AlignDrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
var StartPos_l,StartPos_t :Integer;
begin
     with TStringGrid(Sender).Canvas do  //Grid의 값들을 중앙정렬
         begin
            FillRect(Rect);
            StartPos_l := Rect.Left + trunc(( (Rect.Right - Rect.Left)-
                          TextWidth((Sender as TStringGrid).Cells[Col,Row]) )/2);
            StartPos_t := Rect.Top + trunc(( (Rect.Bottom - Rect.Top)-
                          TextHeight((Sender as TStringGrid).Cells[Col,Row]) )/2);
            TextOut(StartPos_l,StartPos_t,(Sender as TStringGrid).Cells[Col,Row]);
         end;
end;

procedure TGA9202S.ClearbtnClick(Sender: TObject);
begin
  if Clearbtn.Down then
  begin
    SELECTED_ROW_BUFFER := '';   //클리어 버튼 -> 지우기
    Speed1.Down := False;
    Speed2.Down := False;
    Speed3.Down := False;
    Speed4.Down := False;
    Speed5.Down := False;
    Speed6.Down := False;
    Speed7.Down := False;
    Click_btn := '';
    DownFlag := '';
  end
  else
  begin
    if SButtonIMODE.Down then
    begin
        DownFlag := 'Down';
        if Speed1.Down then  Click_btn := 'D'
        else if Speed2.Down then  Click_btn := 'N'
        else if Speed3.Down then  Click_btn := 'S'
        else if Speed4.Down then  Click_btn := 'A'
        else if Speed5.Down then  Click_btn := 'B'
        else if Speed6.Down then  Click_btn := 'C'
        else if Speed7.Down then  Click_btn := 'Z';
        SELECTED_ROW_BUFFER := (Sender As TSpeedButton).Caption;
    end;
  end;
end;

procedure TGA9202S.SpeedBtnClick(Sender: TObject);
var i,k : Integer;
    SpdIndex : array[0..21] of Integer;
begin
  if SButtonIMODE.Down then
  begin
      DownFlag := 'Down';
      if Speed1.Down then  Click_btn := 'D'
      else if Speed2.Down then  Click_btn := 'N'
      else if Speed3.Down then  Click_btn := 'S'
      else if Speed4.Down then  Click_btn := 'A'
      else if Speed5.Down then  Click_btn := 'B'
      else if Speed6.Down then  Click_btn := 'C'
      else if Speed7.Down then  Click_btn := 'Z';
      SELECTED_ROW_BUFFER := (Sender As TSpeedButton).Caption;
  end;
end;

procedure TGA9202S.BitBtnsaveClick(Sender: TObject);
var
    nRow,nCol : integer;
    i, k, j,CO : integer;
    YYMM,MM : String;
begin
    try
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GADMCOS.ADOConn;
    Screen.Cursor := crHourGlass;

    Gauge1.Progress := 0;
    Gauge1.Visible := True;
    YYMM := '';
    YYMM := se_Year.Text;
    if se_Month.Value < 10 then
      YYMM := YYMM + '0' + IntToStr(se_Month.Value)
    else
      YYMM := YYMM + IntToStr(se_Month.Value);

    if Trim(cb_deptcd.Text) = '' then
    begin
      ShowMessage('입력부서를 선택하시기 바랍니다');
      exit;
    end;
    //저장여부
    if MessageDlg('입력하신 당직 내역을 저장하시겠습니까?',mtWarning,[MBOK,MBCANCEL],0) = mrCANCEL then exit;

///////2008.07.29/////인사팀에서 당직확인을 하면 당직을 손되
     with AQuery do
        begin
          Sql.Clear;
          Sql.Add('SELECT COUNT(*)  CO                         ');
          Sql.Add('FROM   GBONWATT                             ');
          Sql.Add('WHERE YR_MON  LIKE ''' + Trim(YYMM) + '%''  ');
          Sql.Add('  AND APPR_YN =''Y''                        ');
          if Trim(cb_deptcd.Text) <> '' then
//          Sql.Add('  AND COST_UNT_CD = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');
          Sql.Add('  AND INPUT_DEPT = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');

        open;

        CO   := FieldByName('CO').Asinteger;
       end ;

       IF   CO > 0 THEN   BEGIN
          Showmessage('인사팀에서 이미 당직확인을 하셔서 변경하실 수 없습니다.');
          exit;
       END;



    Gauge1.MinValue := 0;
    Gauge1.MaxValue := (StringGrid2.RowCount - 1) * DayNumberOfMonth;

    for nRow := 0 to  StringGrid2.RowCount - 1 do
    begin
      if Trim(StringGrid2.Cells[0,nRow]) <> '' then
      begin
        with AQuery do
        begin
          Sql.Clear;
          Sql.Add('DELETE FROM GADANGPT ');
          Sql.Add('WHERE ID = ''' + Trim(StringGrid2.Cells[1,nRow]) + ''' ');
          Sql.Add('  AND ONWTCH_DTE LIKE ''' + Trim(YYMM) + '%'' ');
          if Trim(cb_deptcd.Text) <> '' then
          Sql.Add('  AND ONWTCH_PLC = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');
          ExecSql;
        end;
        for nCol := 2 to  StringGrid2.ColCount - 6 do
        begin
          if Trim(StringGrid2.Cells[nCol,nRow]) <> '' then
          begin
            MM := '';
            with AQuery do
            begin
              Sql.Clear;
              Sql.Add(' INSERT INTO  GADANGPT (ONWTCH_DTE,ID,ONWTCH_PLC, ');
              if Trim(StringGrid2.Cells[nCol,nRow]) = 'D' then
                Sql.Add(' ONWTCH_CD , ')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'N' then
                Sql.Add(' HOLI_YN , ')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'S' then
                Sql.Add(' SAT_CD , ')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'A' then
                Sql.Add(' ONWTCH_CD , HOLI_YN , ')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'B' then
                Sql.Add(' HOLI_YN , SAT_CD , ')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'C' then
                Sql.Add(' ONWTCH_CD , SAT_CD , ')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'Z' then
                Sql.Add(' ONWTCH_CD , HOLI_YN , SAT_CD , ');
              Sql.Add(' EDIT_DTE,EDIT_ID) VALUES ( ');
              if StrToInt(Trim(StringGrid1.Cells[nCol,0])) < 10 then
                MM := '0' + Trim(StringGrid1.Cells[nCol,0])
              else
                MM := Trim(StringGrid1.Cells[nCol,0]);
              Sql.Add(' ''' + Trim(YYMM) + Trim(MM) + ''', ');
              Sql.Add(' ''' + Trim(StringGrid2.Cells[1,nRow]) + ''', ');
              Sql.Add(' ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''', ');
              if (Trim(StringGrid2.Cells[nCol,nRow]) = 'D') or (Trim(StringGrid2.Cells[nCol,nRow]) = 'N')
                 or (Trim(StringGrid2.Cells[nCol,nRow]) = 'S') then
                Sql.Add(' ''1'' , ')
              else if (Trim(StringGrid2.Cells[nCol,nRow]) = 'A') or (Trim(StringGrid2.Cells[nCol,nRow]) = 'B')
                 or (Trim(StringGrid2.Cells[nCol,nRow]) = 'C') then
                Sql.Add(' ''1'' , ''1'' ,')
              else if Trim(StringGrid2.Cells[nCol,nRow]) = 'Z' then
                Sql.Add(' ''1'' , ''1'' , ''1'' ,');
              Sql.Add(' CONVERT(CHAR(8),GETDATE(),112), ');
              Sql.Add(' ''' + s_UserId + ''') ');
              Memo1.text := Sql.text;
              ExecSql;
              Gauge1.Progress := Gauge1.Progress + 1;
            end;
          end;
        end;
      end;
    end;

    /// 급여 테이블에 정보 저장...
    for nRow := 0 to  StringGrid2.RowCount - 1 do
    begin
      if Trim(StringGrid2.Cells[0,nRow]) <> '' then
      begin
        with AQuery do
        begin
          Sql.Clear;
          Sql.Add('DELETE FROM GBONWATT ');
          Sql.Add('WHERE ID = ''' + Trim(StringGrid2.Cells[1,nRow]) + ''' ');
          Sql.Add('  AND YR_MON LIKE ''' + Trim(YYMM) + '%'' ');
          if Trim(cb_deptcd.Text) <> '' then
          Sql.Add('  AND INPUT_DEPT = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');
          ExecSql;

          Sql.Clear;
          Sql.Add(' INSERT INTO GBONWATT  ');
          Sql.Add(' SELECT A.ID,YYMM,INPUT_DEPT,ONWATCH1,ONWATCH2,CONVERT(CHAR(8),GETDATE(),112),' + '''' + Trim(s_UserId) + ''', ');
          Sql.Add('        JOBTYPE1_CD,JOBTYPE_CD,POSRK_CD,NEW_PYSTEP,COST_UNT_CD,0,ONWATCH3,''N'' FROM (   ');
          Sql.Add(' SELECT ID,SUBSTRING(ONWTCH_DTE,1,6) YYMM, ONWTCH_PLC INPUT_DEPT,      ');
          Sql.Add('        SUM(CONVERT(INTEGER,ONWTCH_CD)) ONWATCH1,                      ');
          Sql.Add('        SUM(CONVERT(INTEGER,HOLI_YN)) ONWATCH2,                        ');
          Sql.Add('        SUM(CONVERT(INTEGER,SAT_CD)) ONWATCH3 FROM GADANGPT            ');
          Sql.Add(' WHERE ID = ''' + Trim(StringGrid2.Cells[1,nRow]) + ''' ');
          Sql.Add(' AND ONWTCH_DTE LIKE ''' + Trim(YYMM) + '%'' ');
          if Trim(cb_deptcd.Text) <> '' then
          Sql.Add('  AND ONWTCH_PLC = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');
          Sql.Add(' GROUP BY ID,SUBSTRING(ONWTCH_DTE,1,6),ONWTCH_PLC ) A, GBSALBCT B      ');
          Sql.Add(' WHERE A.ID *= B.ID                                                    ');
          ExecSql;
        end;
      end;
    end;


    finally
      Screen.Cursor := crDefault;
      Gauge1.Visible := False;
      AQuery.Close;
      AQuery.Free;
      bbt_findClick(bbt_find)
    end;
end;

procedure TGA9202S.BtnCheckClick(Sender: TObject); //금지패턴 Check 프로시저
var  i, j, k, n, p, rows,
     Nursecnt,        {간호사 수}
     OffGap,          {Off 간격}
     TopofMsgBox, LeftofMsgBox : Integer;
     v_meddept,LastMonth,LastDutyStr,ThisDutyStr,query,tmp,chkStr : String;
     dutypatt,outvars : Variant;
     dispseqnlist, empnolist, dutycodelist: Variant;
     msgAnswer : Word ;
     u_Rectangle : TRect;
begin
     chkStr := '!!!!!!?';   // 금지된 근무형태 위반을 표시하기위한 문자열

     if se_Month.Text = '01' then          //전월 구하기
        LastMonth := InttoStr(StrtoInt(se_Year.Text) - 1) + '/12/01'
     else
        LastMonth := se_Year.Text +'/';
     Nursecnt := rows;  //간호사 수

     for i := 0 to Nursecnt - 1 do begin
        LastDutyStr := '';    //전월 7일 근무형태
        ThisDutyStr := '';    //당월 근무형태
        DutyStr[i] := '';     //위 두문자열의 합

        if dutycodelist[i] <> '' then
           LastDutyStr :=               //전월 7일 근무형태 잘라내기
              Copy(dutycodelist[i],Length(dutycodelist[i])-6,7)
        else
           LastDutyStr := '       ';    //없으면 빈칸으로 채운다

        for j := 0 to 30 do
           if StringGrid2.Cells[j+2,i] = '' then
              ThisDutyStr := ThisDutyStr + ' '  // 없으면 빈칸으로 채우기.
           else                                 // 당월 근무형태
              ThisDutyStr := ThisDutystr + StringGrid2.Cells[j+2,i];

        DutyStr[i] := LastDutyStr + ThisDutyStr; //Check할 전체 문자열

        for j := 1 to 38 do
        begin
           for k := 0 to rows - 1 do  //금지패턴 위반여부 체크 루틴
           begin
              p := length(dutypatt[k]);          //읽어 온 금지패턴의 길이

              {j번째부터 p개의 근무형태가 읽어 온 금지 패턴과 일치하는가를 체크}
              if (Copy(DutyStr[i],j,p)=dutypatt[k]) and ((j + p) > 8) then  begin
                 tmp := copy(Dutystr[i],j,p); //임시저장
                 Dutystr[i] := copy(Dutystr[i],1,j-1)+copy(chkstr,8-p,p)
                               + copy(dutyStr[i],j+p,37-j-p); //위반부분 위반표시문자열로 대체
                 for n := 1 to p do
                    if (j+n-1>7) then   //Grid에 위반부분 표시
                       StringGrid2.Cells[j+n-7,i]:= Copy(tmp,n,1);

                 if ( j > 8 ) then     //메세지 박스 위치 보정
                    u_Rectangle := StringGrid2.CellRect(j-5,i)
                 else
                    u_Rectangle := StringGrid2.CellRect(3,i);

                 TopofMsgBox := StringGrid2.Top + u_Rectangle.bottom + 105;
                 LeftofMsgBox := StringGrid2.Left + u_Rectangle.Right - 40;

                 msgAnSwer := MessageDlgPos('금지된 근무형태입니다.'+ chr(13) +
                    '수정하시겠습니까?',mtConfirmation,mbYesNoCancel,0,LeftofMsgBox,TopofMsgBox);

                 if ( msgAnSwer = mrNo) then begin
                    DutyStr[i] := LastDutyStr + ThisDutyStr; //근무형태 원상복귀
                    for n := 1 to p do
                      if (j+n-1>7) then                      //Grid색 다시 칠하기
                         StringGrid2.Cells[j+n-7,i]:=Copy(tmp,n,1);
                 end
                 else if ( msgAnSwer = mrCancel) then Exit;  //빠져나가기
              end;
           end;

           {7일 이상 연속근무인지 확인하는 루틴}
           OffGap := 0; //off 간격을 0으로

           if ((copy(Dutystr[i],j,1)<>'D')and(copy(Dutystr[i],j,1)<>'E')and
               (copy(Dutystr[i],j,1)<>'N')and(copy(Dutystr[i],j,1)<>'m')and
               (copy(Dutystr[i],j,1)<>'!')and(copy(Dutystr[i],j,1)<>'?')and
               (copy(Dutystr[i],j,1)<>'d'))or(j=1)then
           begin
              //'D,E,N,P,d'만 근무로 인정하고 continue.
              //그러므로 위 형태가 아닌 날부터 off Term을 count.

              for k := 1 to 7 do
                  if (copy(Dutystr[i],j+k,1)<>'D')and(copy(Dutystr[i],j+k,1)<>'E')and
                     (copy(Dutystr[i],j+k,1)<>'N')and(copy(Dutystr[i],j+k,1)<>'m')and
                     (copy(Dutystr[i],j+k,1)<>'d')then
                     OffGap := k;           //off 간격 계산

              if (OffGap = 0) then
              begin
                 tmp := copy(Dutystr[i],j+1,7);   //원래 근무형태 저장

                 Dutystr[i] := copy(Dutystr[i],1,j)   //위반부분 표시문자열 대체
                               + chkstr + copy(dutyStr[i],j+8,31-j);

                 for n := 1 to 7 do         //7일이상 근무부분에 색상 표시
                    if (j+n >7) then StringGrid2.Cells[j+n-6,i] := Copy(tmp,n,1);

                 if (j > 8) then            //메세지 박스 위치 보정
                    u_Rectangle := StringGrid2.CellRect(j-4,i)
                 else
                    u_Rectangle := StringGrid2.CellRect(3,i);

                 TopofMsgBox := StringGrid2.Top + u_Rectangle.bottom + 105;
                 LeftofMsgBox := StringGrid2.Left + u_Rectangle.Right - 40;

                 msgAnSwer := MessageDlgPos('7일 이상 연속근무는 금지합니다.'+chr(13)+
                    '수정하시겠습니까?',mtConfirmation,mbYesNoCancel,0,LeftofMsgBox,TopofMsgBox);

                 if ( msgAnSwer = mrNo) then
                 begin
                    DutyStr[i] := LastDutyStr + ThisDutyStr; //근무코드 원상복귀
                    for n := 1 to 7 do                       //Grid색상 원상복귀
                       if (j+n >7) then StringGrid2.Cells[j+n-6,i] := Copy(tmp,n,1);
                 end
                 else if ( msgAnSwer = mrCancel) then Exit;  //빠져나가기
              end;
           end;
        end;
     end;

   MessageBeep(MB_ICONEXCLAMATION);
   LabelMSG.Caption :=  '금지패턴Check 완료';
end;

{1차 자동근무표 생성 프로시저}
procedure TGA9202S.Btn1stClick(Sender: TObject);
var nurselvl, dutycode: Variant;
    i, j, p, r, rows, Rowcnt, day, len : integer;
    pat : String;
begin
     day := 0;     //당월 첫날의 요일 결정
     if (StringGrid1.Cells[2,1] = '월') then  day := 1
     else if (StringGrid1.Cells[2,1] =  '화') then day := 2
     else if (StringGrid1.Cells[2,1] =  '수') then  day := 3
     else if (StringGrid1.Cells[2,1] =  '목') then  day := 4
     else if (StringGrid1.Cells[2,1] =  '금') then  day := 5
     else if (StringGrid1.Cells[2,1] =  '토') then  day := 6
     else if (StringGrid1.Cells[2,1] =  '일') then  day := 7;

     DayNumberOfMonth := GetDaysOfMonth(se_Year.Text,se_Month.Text);
                         //당월의 총 일수
     Rowcnt := 0;
     for j := 0 to StringGrid2.RowCount - 1 do
     begin
         if (StringGrid2.Cells[0,j] = '') then  break;
         Rowcnt := j;   //비어있지 않은 마지막 Row 값.
     end;

     {고정된 근무형태를 가지는 등급의 간호사 근무코드 자동작성 루틴}
     for i := 0 to Rowcnt do
     begin
         for j := 0 to rows - 1 do
         begin
             if (copy(StringGrid2.Cells[0,i], 1, Length(nurselvl[j])) = nurselvl[j]) then
             begin
                 len := Length(copy(dutycode[j], day, (7 - day) + 1));
                 pat := copy(dutycode[j], day, (7 - day) + 1);
                 r := 1;
                 for p := 1 to DayNumberOfMonth do
                 begin
                     if (p <= len) then
                     begin
                         if StringGrid1.Cells[p+1,2] = '8' then
                             StringGrid2.Cells[p+1,i] := Copy(dutycode[j],8,1)
                         else
                            StringGrid2.Cells[p+1,i] := copy(pat,p,1);
                     end
                     else if (p > len) then
                     begin
                         if StringGrid1.Cells[p+1,2] = '8' then
                              StringGrid2.Cells[p+1,i] := Copy(dutycode[j],8,1)
                         else
                            StringGrid2.Cells[p+1,i] := Copy(dutycode[j],r,1);
                         r := r + 1;
                         if r > 7 then r := 1;
                     end;
                 end;
             end;
         end;
     end;
     
     Sum_find;
     MessageBeep(MB_ICONEXCLAMATION);
     LabelMSG.Caption :=  '자동작성 완료';
end;

procedure TGA9202S.StringGrid2SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
var  i,j,Rowcnt : integer;
var  u_Rectangle:TRect;
begin
         //근무자가 없는 라인은 입력모드가 되지 않도록
    //if ((StringGrid2.Cells[0,Row] = '') or (StringGrid1.Cells[Col,0] = '')) then exit;
    //StringGrid2.Cells[Col,Row] := Click_btn;
    //Get_sum(Col,Row);
end;

function  TGA9202S.Check_Groupcnt(Workday : String) : String;
begin
    case StrToInt(Workday) of
      1 : Result := '월요일';
      2 : Result := '화요일';
      3 : Result := '수요일';
      4 : Result := '목요일';
      5 : Result := '금요일';
      6 : Result := '토요일';
      7 : Result := '일요일';
      8 : Result := '공휴일';
    end;
end;

//2차 근무표 자동생성 프로시저
procedure TGA9202S.Btn2ndClick(Sender: TObject);
var RNSelected : Boolean;

    i, j, k, m, rows, rs,
    NumberOfRN,       NumberOfAN,
    NumberOfCN,       WardMember,   FirstRNIndex,
    DaycntMth,        EvecntMth,    NgtcntMth,
    Groupcnt,         GroupMember,  GroupPoint,
    EndPoint,         OffTerm,      NTerm,
    DTerm,            Eterm,        Ncnt,
    Dcnt,             Ecnt,         Ocnt,
    RefKey,           MinRankRow,   OffcntDay,
    DMember,          EMember,      NMember,
    OMember,          FirstCNIndex, FirstANIndex,
    Chknum : Integer;

    Chkchar : char;

    query,        LastMonth,    v_meddept,
    v_workday,    TempStr: String;

    outvars,      MakeDutyStr,  RankNum,
    nurselvl,     dutycode,     nursecnt : Variant;
    dispseqnlist, nurselvllist, empnolist,
    dutycodelist: Variant;

    RNDayNum ,RNEveNum, RNNgtNum : array [1..8] of Integer;
begin
   Screen.Cursor := crHourglass;
   try
   for i := 0 to rows - 1 do
       if (dutycodelist[i] = 'N') then break;

   // night가 없는 곳이라면 Scend_Rtn으로 가 주십시오.
   if (i = rows) then
   begin
      showmessage('자동 근무표 작성이 지원되지 않는 부서 입니다.'+#13+
                  '화면 왼쪽 아래의 버튼을 이용해서 근무표를 작성하십시오.');
      exit;
   end;

   DayNumberOfMonth := GetDaysOfMonth(se_Year.Text,se_Month.Text);
   //############ 전월 근무표, 금월 근무자, 등급 SELECT #############
   WardMember := rows; {병동 총 인원}

   MakeDutyStr := VarArrayCreate([0,rows-1], varVariant);
                  //하루하루 작성된 근무표를 저장하는 배열

   for i := 0 to rows-1 do  {기본으로 전달6일}
      if dutycodelist[i] <> '' then
         MakeDutyStr[i] := Copy(dutycodelist[i],length(dutycodelist[i])-5,6)
      else
         MakeDutyStr[i] := '######';

//##############  간호사 Counting  ################

   NumberOfCN := 0;  {CN 인원수}  // 책임간호사
   NumberOfRN := 0;  {RN 인원수}  // 간호사
   NumberOfAn := 0;  {NA 인원수}  // 간호조무사

   for i := 0 to rows - 1 do
   begin
      if (nurselvllist[i] = 'CN') then NumberOfCN := NumberOfCN + 1
      else if (nurselvllist[i] = 'RN') then NumberOfRN := NumberOfRN + 1
      else if (nurselvllist[i] = 'NA') then NumberOfAN := NumberOfAN + 1;
   end;

//##############  첫번째 RN의 ROW값 구하기  ##################
   FirstRNIndex := 0;

   for j := 0 to rows - 1 do
       if (nurselvllist[j] = 'RN') then
       begin
           FirstRNIndex := j;
           break;
       end;

//###########  월 RN 1인당 근무형태별 평균 근무일수  ############
   DaycntMth := 0;   {월 1인당 평균 Day일수}
   EvecntMth := 0;   {월 1인당 평균 Evening일수}
   NgtcntMth := 0;   {월 1인당 평균 Night일수}

   for i := 1 to DayNumberOfMonth do
   begin
       v_workday := StringGrid1.Cells[i+1,2];   //요일


       if (rows <= 0) then
       begin
           MessageDLG('근무형태별 요일별 인원수등록을 먼저하셔야 작업을 계속할 수 있습니다' + #13 +  #13 + '2nd 작업 실패',
                      mtInformation,[mbok],0);
           Screen.Cursor := crDefault;
           exit;
       end;

       // RN 형태별 월 총 근무자수와 요일별 근무자수를 구한다.
       for j := 0 to rows - 1 do
       begin
           if (nurselvl[j] = 'RN') and (dutycode[j] = 'D') then
           begin
               RNDayNum[StrtoInt(v_workday)] := StrtoInt(nursecnt[j]);
               DaycntMth := DaycntMth + StrtoInt(nursecnt[j]);
           end;

           if (nurselvl[j] = 'RN') and (dutycode[j] = 'E') then
           begin
               RNEveNum[StrtoInt(v_workday)] := StrtoInt(nursecnt[j]);
               EvecntMth := EvecntMth + StrtoInt(nursecnt[j]);
           end;

           if (nurselvl[j] = 'RN') and (dutycode[j] = 'N') then
           begin
               RNNgtNum[StrtoInt(v_workday)] := StrtoInt(nursecnt[j]);
               NgtcntMth := NgtcntMth + StrtoInt(nursecnt[j]);
           end;
       end;
   end;

   //인원수로 나누면 RN 1인당 평균 근무일수
   DaycntMth := DaycntMth div NumberOfRN;
   EvecntMth := EvecntMth div NumberOfRN;
   NgtcntMth := NgtcntMth div NumberOfRN;

//###############################################################
//###             RN 근무형태 뿌리기  (순서 N -> D -> E )    ####
//###############################################################

   for i := 1 to DayNumberOfMonth do
   begin  {하루하루 만들어 나간다.}
       v_workday  := StringGrid1.Cells[i+1,2]; {요일값 구하기}
       GroupPoint := FirstRNIndex;  {Group의 첫 시작 Row 값}

{       OffcntDay := round(NumberOfRN*Trunc(StrtoFloat(EditOffday.Text))/(DayNumberOfMonth));
       {일일 평균 off RN수 := (병동 총RN수 * 금월지정휴일수)/(당월 총일수)}

       //현재 병동에 배치된 RN수가 (일일평균 OFF RN수+최소RN DAY수+최소RN EVENING수
       // +최소RN NIGHT수) 보다 작으면 근무표작성이 불가능하므로 메세지 출력.
       if ((Offcntday+RNNgtNum[StrtoInt(v_workday)]+RNDayNum[StrtoInt(v_workday)]
           +RNEveNum[StrtoInt(v_workday)]) > NumberOfRN) then
       begin
           showmessage('현재 설정된 요일별 인원수로는 자동근무표작성이 불가능 합니다.'
                        +chr(13)+'요일별 인원수를 먼저 수정하세요!');
           exit;
       end;

//##############  Night 뿌리기  #######################################

       // Work Group Count 구하기(Group당 Night 1명) #########

       Groupcnt :=  RNNgtNum[StrtoInt(v_workday)]; {Group 수 =  Night 근무자수}

       //2004.09.18 일 추가
       if (Groupcnt = 0) then
       begin
           TempStr := Check_Groupcnt(v_workday);
           MessageDLG('근무형태별 요일별 인원수 등록에서 ' + TempStr + '  RN의 Night 인원수를 등록후 작업하세요.' + #13  + #13 +
                      '2nd  작업 실패',mtInformation,[mbok],0);
           exit;
       end;

       GroupMember :=  NumberOfRN div Groupcnt;

       //if (NumberOfRN MOD Groupcnt) = 0 then  {Group당 인원수 구하기}
       //GroupMember :=  NumberOfRN div Groupcnt;


       // + 1 을 하면 인원수를 초과하게된다..  98,09,15 수정
       //else                                   {나누어 떨어지지 않으면 1명 추가}
       //    GroupMember :=  ( NumberOfRN div Groupcnt ) + 1;
                                  {고참그룹의 인원이 많아야 근무가 띄엄띄엄}
       //############# Group 별로 Night 근무자 1명 선정 Routine ###############

       for j := 1 to Groupcnt do
       begin   {Group 수만큼 반복}
           RNSelected := False;  {당일 해당 그룹의 Night 근무자 설정여부}

           EndPoint := GroupPoint + GroupMember - 1; {그룹 마지막 Row 값}

           if (j = Groupcnt) then
               EndPoint := GroupPoint + NumberOfRn - 1;

           RankNum := VarArrayCreate([GroupPoint,EndPoint], varVariant);
                     {Night 우선 순위 점수 저장 배열}

           //인당 평균 Night일수가 3의배수가 아니면 적당히 N+N+O를 섞기위한 난수발생.
           RefKey := 1;

         //  if ((NgtcntMth MOD 3) <> 0) then
         //  begin
         //      Randomize;
         //      RefKey := Random(3); //확률을 3분의 1로
         //  end;

           for k := GroupPoint to EndPoint do
           begin
               RankNum[k] := 500;    // 기본점수 500점 (점수가 높을수록 낮은 순위)

               if (StringGrid2.Cells[i+1,k] = 'N') then
                   RNSelected := True;          {Night가 설정됐는지 확인}

               if (Copy(StringGrid2.Cells[0,k],1,2) <> 'RN') then
                   Continue;                     {RN 이 아니면 Continue}
                   OffTerm := 6;  //기본 Off Term을 6일로

               for m := i to i + 5 do
               if (Copy(makeDutyStr[k],m,1)<>'D') and (Copy(makeDutyStr[k],m,1)<>'E')and
                  (Copy(makeDutyStr[k],m,1)<>'d') and (Copy(makeDutyStr[k],m,1)<>'N')and
                  (Copy(makeDutyStr[k],m,1)<>'m') and (Copy(makeDutyStr[j],m,1)<>'e')then
                   OffTerm := i + 5 - m ;  {지난 6일동안 비근무일수 찾기}

               if (OffTerm = 6) then
               begin   {6일 연속 근무면 Off 뿌리고 Continue}
                   StringGrid2.Cells[i+1,k] := 'F';
                   Continue;                  {당일 근무 설정에서 제외}
               end;

               if (StringGrid2.Cells[i+1,k] <> '') and
                  (StringGrid2.Cells[i+1,k] <> '#') then Continue;
                  {Cell에 이미 입력된 내용이 있으면 당일 근무 설정에서 제외}

             //##### 순위를 정하기 위한 인별 N수, 최종 N,E 근무일과의 간격 구하기

               Ncnt := 0;      { 현재까지 설정된 인별 Night 수 }
               Nterm := 0;     { 최종 Night 근무일, 당일과 가까울수록 큰값}
               Eterm := 0;     { 최종 Evening 근무일, 당일과 가까울수록 작은값}

               for m := 1 to length(makeDutyStr[k]) do
               begin
                   if (Copy(makeDutyStr[k],m,1) = 'N') then
                       NTerm := m;

                   if (m>6)and(Copy(makeDutyStr[k],m,1) = 'N') then
                       Ncnt := Ncnt + 1;

                   if (Copy(makeDutyStr[k],m,1) = 'E') then
                       ETerm := Length(makeDutyStr[k]) - m ;

               end;

            //############   N+N+N+OFF+OFF 적용 부분   ############

               if (Copy(makeDutyStr[k],i+5,1) = 'N') then
               begin
                   if (Copy(makeDutyStr[k],i+4,1) = 'N') then
                   begin
                       if (Copy(makeDutyStr[k],i+3,1) = 'N') then
                       begin
                           StringGrid2.Cells[i+1,k] := 'F';

                           if ((StringGrid2.Cells[i+2,k] = '') or
                               (StringGrid2.Cells[i+2,k] = '#')) and
                               ( i < DayNumberOfMonth ) then
                               StringGrid2.Cells[i+2,k] := 'F';

                               Continue; {NNN이면 OFF 둘 뿌리고 Continue}
                       end

               // 이전 근무가 N+N 이고, 근무자 설정안됐고, N근무일수를 넘지않은 경우
               // N + N 은 oFF 하나만 2004/9/29/ㅂㅎㅅ
                       else If not(RNSelected) and (Ncnt <= NgtcntMth) and (RefKey > 0) then
                       begin
                           StringGrid2.Cells[i+1,k] := 'N';
                           RNSelected := True;

                           if ((StringGrid2.Cells[i+2,k] = '') or
                              (StringGrid2.Cells[i+2,k] = '#')) and
                              ( i < DayNumberOfMonth ) then
                               StringGrid2.Cells[i+2,k] := 'F'
                           else
                              Continue;

//                           if ((StringGrid2.Cells[i+3,k] = '') or
//                              (StringGrid2.Cells[i+3,k] = '#')) and
//                              ( i+1 < DayNumberOfMonth ) then
//                              StringGrid2.Cells[i+3,k] := 'F';

                              Continue;
                       end
                       else
                       begin
                           StringGrid2.Cells[i+1,k] := 'F';
                           Continue;
                       end;
                   end  //if (Copy(makeDutyStr[k],i+4,1) = 'N') end

                   //전날 N이고 당일 N이 설정되지않은 경우
                   else If not(RNSelected) then
                   begin
                       StringGrid2.Cells[i+1,k] := 'N';
                       RNSelected := True;
                       Continue;
                   end

                   //전날 N이고 이미 당일 N이 설정되어 있는 경우
                   else
                   begin
                       StringGrid2.Cells[i+1,k] := 'F';
                       Continue;
                   end;
               end; // if (Copy(makeDutyStr[k],i+5,1) = 'N') then end

                //########## 우선순위 랭킹 선정 ###########

               RankNum[k] := (Ncnt*10)+(NTerm*3)+ETerm; {작을수록 우선 순위값}

           end; //for k := GroupPoint to EndPoint do begin end

           //  아직 근무자 선정이 되지 않았으면 최우선 순위자에게 Night 출력

           if (not(RNselected)) and (GroupPoint < EndPoint) then
           begin
               MinRankRow := EndPoint;

               for m := GroupPoint to EndPoint - 1 do
                   if (RankNum[m] <= RankNum[MinRankRow]) then
                       MinRankRow := m;

               StringGrid2.Cells[i+1,MinRankRow] := 'N';
           end;

           GroupPoint := GroupPoint + GroupMember;

       end; //for j := 1 to Groupcnt do begin end

//#####################  Day 뿌리기  ############################

       //########  Work Group Count 구하기(Group당 Day 1명) #########

       GroupPoint := FirstRNIndex;  {Group의 첫 시작 Row 값}
       Groupcnt :=  RNDayNum[StrtoInt(v_workday)]; {Group 수 =  Day 근무자수}

       if (Groupcnt = 0) then
       begin
           TempStr := Check_Groupcnt(v_workday);
           MessageDLG('근무형태별 요일별 인원수 등록에서 ' + TempStr + ' RN의  Day 인원수를 등록후 작업하세요.' + #13 + #13 +
                      '2nd  작업 실패',mtInformation,[mbok],0);
           exit;
       end;

      // if ( NumberOfRN MOD Groupcnt ) = 0 then     {Group당 인원수 구하기}
      GroupMember :=  NumberOfRN div Groupcnt;

       // + 1 을 하면 인원수를 초과하게된다..  98,09,15 수정
       //else
       //   GroupMember :=  ( NumberOfRN div Groupcnt ) + 1;

       //############# Group 별로 Day 근무자 1명 선정 Routine ###############

       for j := 1 to Groupcnt do
       begin   {Group 수만큼 반복}
           RNSelected := False;  {당일 해당 그룹의 Day 근무자 설정여부}
           EndPoint := GroupPoint + GroupMember - 1; {그룹 마지막 Row 값}

           if (j = Groupcnt - 1) then
               EndPoint := NumberOfRn;

           RankNum := VarArrayCreate([GroupPoint,EndPoint], varVariant);
                     {Day 우선 순위}

           for k := GroupPoint to EndPoint do
           begin
               RankNum[k] := 500;

               if (StringGrid2.Cells[i+1,k] = 'D') then
                   RNSelected := True;     {Day가 설정됐는지 확인}

               if (Copy(StringGrid2.Cells[0,k],1,2) <> 'RN') then Continue; {RN 만}

               if (StringGrid2.Cells[i+1,k] <> '') and (StringGrid2.Cells[i+1,k] <> '#') then Continue;
                  {Cell에 이미 입력된 내용이 있으면 건너 뛰기}

               //##### 순위를 정하기 위한 인별 D수, 최종 D,N 근무일과의 간격 구하기

               Dcnt := 0;
               Dterm := 0;
               Nterm := 0;

               for m := 1 to length(makeDutyStr[k]) do
               begin
                   if (Copy(makeDutyStr[k],m,1) = 'D') then
                       DTerm := m;                { 최종 Day 근무일 }

                   if (m>6)and(Copy(makeDutyStr[k],m,1) = 'D') then
                       Dcnt := Dcnt + 1;          { 현재까지 설정된 인별 Day 수 }

                   if (Copy(makeDutyStr[k],m,1) = 'N') then
                       NTerm := Length(makeDutyStr[k]) - m ;
                   // 최종 Night 근무일, 당일과 가까울수록 작은값
               end;

               //전날 N 또는 E 근무면 Continue.(16 시간 이上 연속근무 금지)
               if (Copy(makeDutyStr[k],i+5,1) = 'N') or
                   (Copy(makeDutyStr[k],i+5,1) = 'E') then Continue;

               //일단 전날이 D이고, 10일동안 D가 별로 없으면 D뿌리고 Continue.
               if (Copy(makeDutyStr[k],i+5,1) = 'D') and
                   (Dcnt <= (((i div 10)+1)*(Round(DaycntMth/3))+2)) then
               begin
                   StringGrid2.Cells[i+1,k] := 'D';
                   RNSelected := True;
                   Continue;
               end;

               //######## 우선순위 랭킹 선정 ##########

               RankNum[k] := (Dcnt*5)+(DTerm*2)+NTerm; {작을수록 우선 순위값}

           end; //for k := GroupPoint to EndPoint do begin end

           //  아직 근무자 선정이 되지 않았으면 최우선 순위자에게 Day 출력

           if (not(RNselected))  then
           begin
               MinRankRow := EndPoint;

               for m := GroupPoint to EndPoint - 1 do
                   if (RankNum[m] <= RankNum[MinRankRow]) then
                       MinRankRow := m;

               if (StringGrid2.Cells[i+1,MinRankRow] = '') and
                   (Copy(makeDutyStr[MinRankRow],i+5,1) <> 'N') and
                   (Copy(makeDutyStr[MinRankRow],i+5,1) <> 'E')then
                   StringGrid2.Cells[i+1,MinRankRow] := 'D';
           end;

           GroupPoint := GroupPoint + GroupMember;

       end; //for j := 1 to Groupcnt do begin end


//##############  Evening 뿌리기 #######################################

       //########  Work Group Count 구하기(Group당 Evening 1명) #########

       GroupPoint := FirstRNIndex;  {Group의 첫 시작 Row 값}
       Groupcnt :=  RNEveNum[StrtoInt(v_workday)]; {Group 수 =  Evening 근무자수}

       if (Groupcnt = 0) then
       begin
           TempStr := Check_Groupcnt(v_workday);
           MessageDLG('근무형태별 요일별 인원수 등록에서 ' + TempStr + ' RN의 Evening 인원수를 등록후 작업하세요.' + #13 + #13 +
                      '2nd  작업 실패',mtInformation,[mbok],0);
           exit;
       end;

       //if ( NumberOfRN MOD Groupcnt ) = 0 then     {Group당 인원수 구하기}
       GroupMember :=  NumberOfRN div Groupcnt;
       // + 1 을 하면 인원수를 초과하게 된다...
       //else
       // GroupMember :=  ( NumberOfRN div Groupcnt + 1);

       //############# Group 별로 Evening 근무자 1명 선정 Routine ###############

       for j := 1 to Groupcnt do
       begin   {Group 수만큼 반복}
           RNSelected := False;  {당일 해당 그룹의 Evening 근무자 설정여부}
           EndPoint := GroupPoint + GroupMember - 1; {그룹 마지막 Row 값}

           if (j = Groupcnt - 1) then
               EndPoint := NumberOfRn;

           RankNum := VarArrayCreate([GroupPoint,EndPoint], varVariant);
                     {Evening 우선 순위}

           for k := GroupPoint to EndPoint do
           begin
               RankNum[k] := 500;

               if (StringGrid2.Cells[i+1,k] = 'E') then
                   RNSelected := True; {Evening이 설정됐는지 확인}

               if (Copy(StringGrid2.Cells[0,k],1,2) <> 'RN') then Continue; {Rn 만}

               if (StringGrid2.Cells[i+1,k] <> '') and
                   (StringGrid2.Cells[i+1,k] <> '#') then Continue;
                {Cell에 이미 입력된 내용이 있으면 건너 뛰기}

               //##### 순위를 정하기 위한 인별 E수, 최종 E,D 근무일과의 간격 구하기

               Ecnt := 0;
               Eterm := 0;
               Dterm := 0;

               for m := 1 to length(makeDutyStr[k]) do
               begin
                   if (Copy(makeDutyStr[k],m,1) = 'E') then
                       ETerm := m;                { 최종 Evening 근무일 }

                   if (m>6)and(Copy(makeDutyStr[k],m,1) = 'E') then
                       Ecnt := Ecnt + 1;          { 현재까지 설정된 인별 Evening 수 }

                   if (Copy(makeDutyStr[k],m,1) = 'D') then
                       DTerm := Length(makeDutyStr[k]) - m ;
                    // 최종 Night 근무일, 당일과 가까울수록 작은값
               end;

               //전날 N 근무면 Continue.(16 시간 이하 연속근무 금지)
               if (Copy(makeDutyStr[k],i+5,1) = 'N') then Continue;

               //일단 전날이 E이면 대강 E뿌리고 Continue.
               if (Copy(makeDutyStr[k],i+5,1) = 'E') and
                   (Ecnt <= (((i div 10)+1)*(Round(EvecntMth/3))+2)) then
               begin
                   StringGrid2.Cells[i+1,k] := 'E';
                   RNSelected := True;
                   Continue;
               end;

               //######## 우선순위 랭킹 선정 ##########

               RankNum[k] := (Ecnt*10)+(ETerm*5)+DTerm; {작을수록 우선 순위값}

           end; //for k := GroupPoint to EndPoint do begin end

           //  아직 근무자 선정이 되지 않았으면 최우선 순위자에게 Evening 출력

           if (not(RNselected)) then
           begin
               MinRankRow := EndPoint;

               for m := GroupPoint to EndPoint - 1 do
                  if (RankNum[m] <= RankNum[MinRankRow]) then
                      MinRankRow := m;

               if (StringGrid2.Cells[i+1,MinRankRow] = '') and
                   (Copy(makeDutyStr[MinRankRow],i+5,1) = 'N') then
                   StringGrid2.Cells[i+1,MinRankRow] := 'E';

           end;

           GroupPoint := GroupPoint + GroupMember;

       end;  //for j := 1 to Groupcnt do begin end

//#################  RN 빈칸 채우기  ###########################

       DMember := 0;     {당일 day RN 수}
       EMember := 0;     {당일 evening RN 수}
       NMember := 0;     {당일 night RN 수}
       OMember := 0;     {당일 off RN 수}

       for j := FirstRNIndex to (FirstRNIndex + NumberOfRN - 1) do
       begin
           if (Stringgrid2.Cells[i+1,j]='D')or(Stringgrid2.Cells[i+1,j]='d') then
               DMember := DMember + 1;

           if (Stringgrid2.Cells[i+1,j]='E') then
                EMember := EMember + 1;

           if (Stringgrid2.Cells[i+1,j]='N') then
               NMember := NMember + 1;

           if (Stringgrid2.Cells[i+1,j]='F') then
               OMember := OMember + 1;
       end;

       for m := (FirstRNIndex + NumberOfRN - 1) downto FirstRNIndex do
       begin
           if (Stringgrid2.Cells[i+1,m]='') then
           begin
               Dcnt := 0;       {해당 간호사의 전일까지 day 근무일수}
               Ecnt := 0;       {해당 간호사의 전일까지 enening 근무일수}
               Ncnt := 0;       {해당 간호사의 전일까지 night 근무일수}
               Ocnt := 0;       {해당 간호사의 전일까지 off 근무일수}

               for k := 7 to length(makeDutyStr[m]) + 1 do
               begin
                   if (Copy(makeDutyStr[m],k,1) = 'D') then
                       Dcnt := Dcnt + 1;

                   if (Copy(makeDutyStr[m],k,1) = 'E') then
                       Ecnt := Ecnt + 1;

                   if (Copy(makeDutyStr[m],k,1) = 'N') then
                       Ncnt := Ncnt + 1;

                   if (Copy(makeDutyStr[m],k,1) = 'F') then
                       Ocnt := Ocnt + 1;
               end;

               if      ( RNNgtNum[StrtoInt(v_workday)] > NMember )
                   and ( Ncnt <= NgtcntMth + 1 )then
               begin               //N이 부족한지 제일 먼저 확인
                   StringGrid2.Cells[i+1,m] := 'N';
                   NMember := NMember + 1;
                   Continue;
               end
               else if     ( RNEveNum[StrtoInt(v_workday)] > EMember )
                       and ( Copy(makeDutyStr[m],i+5,1) <> 'N' ) then
               begin  //E 근무자수 확인
                   StringGrid2.Cells[i+1,m] := 'E';
                   EmemBer := EMember + 1;
                   Continue;
               end
               else if (RNDayNum[StrtoInt(v_workday)] > DMember) and
                   (Copy(makeDutyStr[m],i+5,1) <> 'E') and
                   (Copy(makeDutyStr[m],i+5,1) <> 'N') then
               begin  //D 근무자수 확인
                   Stringgrid2.Cells[i+1,m] := 'D';
                   DMember := DMember + 1;
                   Continue;
               end
{               else if (Ocnt < (trunc((StrtoFloat(EditOffday.Text))-
                   (StrtoFloat(StringGrid2.Cells[1,m]))))) and
                   (Ocnt<=(((i div 10)+1)*(round(StrtoFloat(EditOffday.Text)/3))))
                   and (Copy(makeDutyStr[m],i+4,2) <> 'FF') then
               begin
                   Stringgrid2.Cells[i+1,m] := 'F';    //off수가 적당한지 확인
                   OMember := OMember + 1;
                   Continue;
               end
}               else if    (DMember > EMember)
                      and (Dcnt > Ecnt)
                      and (Ecnt < EvecntMth + 2)
                      and (EMember < RNEveNum[StrtoInt(v_workday)] + 2)
                      and (Copy(makeDutyStr[m],i+5,1) <> 'N') then
               begin
                   Stringgrid2.Cells[i+1,m] := 'E';    //당일 D와 E수를 비슷하게
                   EMemBer := EMember + 1;
                   Continue;
               end
               else if    (Copy(makeDutyStr[m],i+5,1) <> 'E')
                      and (Copy(makeDutyStr[m],i+5,1) <> 'N') then
               begin
                   Stringgrid2.Cells[i+1,m] := 'D';       //빈칸보다는 D로!
                   DMember := Dmember + 1;
                   Continue;
               end
               else
                   Stringgrid2.Cells[i+1,m] := 'F';       //어쩔수 없을땐 쉬도록
           end; //if (Stringgrid2.Cells[i+1,m]='') then begin end
       end;  //for m := (FirstRNIndex + NumberOfRN - 1) downto FirstRNIndex do begin end

//###########   CN 근무 작성   ###########
///***********************************************************************///
     //  if (NumberOFCN = 0) Then Continue;
     // 이부분은 조금더 생각을 요할 부분이다.... (Continue)
///***********************************************************************///
       for m := 0 to WardMember - 1 do
          if (Copy(StringGrid2.Cells[0,m],1,2)='CN') then break;

       FirstCNIndex := m;

       for j := FirstCNIndex to (FirstCNIndex + NumberOfCN - 1) do
       begin
           OffTerm := 6;

           for m := i to i + 5 do
              if (Copy(makeDutyStr[j],m,1)<>'D')and(Copy(makeDutyStr[j],m,1)<>'E')and
                 (Copy(makeDutyStr[j],m,1)<>'d')and(Copy(makeDutyStr[j],m,1)<>'N')and
                 (Copy(makeDutyStr[j],m,1)<>'M')and(Copy(makeDutyStr[j],m,1)<>'e')then
                  OffTerm := i + 5 - m ;  {지난 6일동안 비근무일수 찾기}

           if (OffTerm = 6) then
           begin   {6일 연속 근무면 Off 뿌리고 Continue}
               StringGrid2.Cells[i+1,j] := 'F';
               Continue;
           end;

           if (StringGrid2.Cells[i+1,j] <> '') and (StringGrid2.Cells[i+1,j] <> '#') then Continue;
               {Cell에 이미 입력된 내용이 있으면 건너 뛰기}

           if (j mod 2) = 1 then Chkchar := 'E'
           else Chkchar := 'D';

           if (RNNgtNum[StrtoInt(v_workday)]>NMember) then
           begin
               Stringgrid2.Cells[i+1,j] := 'N';
               NMember := NMember + 1;
               Continue;
           end

           else if (RNDayNum[StrtoInt(v_workday)]>DMember) and
               (Copy(makeDutyStr[j],i+5,1)<>'N') and
               (Copy(makeDutyStr[j],i+5,1)<>'E') then
           begin
               Stringgrid2.Cells[i+1,j] := 'D';
               DMember := DMember + 1;
               Continue;
           end

           else if (RNEveNum[StrtoInt(v_workday)]>EMember) and
               (Copy(makeDutyStr[j],i+5,1)<>'N') then
           begin
               Stringgrid2.Cells[i+1,j] := 'E';
               EMember := EMember + 1;
               Continue;
           end

           else if (v_workday='6') and (RNEveNum[StrtoInt(v_workday)]<=EMember) and ((i mod 2)=0) then
           begin
               Stringgrid2.Cells[i+1,j] := 'F';
               OMember := OMember + 1;
               Continue;
           end

           else if (v_workday='6') and (RNEveNum[StrtoInt(v_workday)]<=EMember) and ((i mod 2)=1) then
           begin
               Stringgrid2.Cells[i+1,j] := 'd';
               DMember := DMember + 1;
               Continue;
           end

           else if ((v_workday='7') or (v_workday='8'))  and
               (RNEveNum[StrtoInt(v_workday)]<=EMember) then
           begin
               Stringgrid2.Cells[i+1,j] := 'F';
               OMember := OMember + 1;
               Continue;
           end

           else if(Chkchar = 'E') and (Copy(makeDutyStr[j],i+5,1)<>'N')then
           begin
               Stringgrid2.Cells[i+1,j] := 'E';
               EMember := EMember + 1;
               Continue;
           end

           else if(Chkchar = 'D') and (Copy(makeDutyStr[j],i+5,1)<>'N') and
               (Copy(makeDutyStr[j],i+5,1)<>'E') then
           begin
               Stringgrid2.Cells[i+1,j] := 'D';
               DMember := DMember + 1;
               Continue;
           end
           else
               Stringgrid2.Cells[i+1,j] := 'F';
       end; //for j := FirstCNIndex to (FirstCNIndex + NumberOfCN - 1) do begin end

//##################  AN 뿌리기 ####################
///***********************************************************************///
     //  if (NumberOFAN = 0) then Continue;
     //  이부분은 조금더 생각을 해보아야 할 부분이다...
///***********************************************************************///

       for m := 0 to WardMember - 1 do
          if (Copy(StringGrid2.Cells[0,m],1,2)='NA') then break;
              FirstANIndex := m;

       for j := FirstANIndex to (FirstANIndex + NumberOfAN - 1) do
       begin
           Dcnt := 0;
           Ecnt := 0;
           Ocnt := 0;

           for k := 7 to length(makeDutyStr[j]) + 1 do
           begin
               if (Copy(makeDutyStr[j],k,1) = 'D') then
                   Dcnt := Dcnt + 1

               else if (Copy(makeDutyStr[j],k,1) = 'E') then
                   Ecnt := Ecnt + 1

               else if (Copy(makeDutyStr[j],k,1) = 'F') then
                   Ocnt := Ocnt + 1;
           end;

           OffTerm := 6;

           for m := i to i + 5 do
           if (Copy(makeDutyStr[j],m,1)<>'D')and(Copy(makeDutyStr[j],m,1)<>'E')and
              (Copy(makeDutyStr[j],m,1)<>'d')and(Copy(makeDutyStr[j],m,1)<>'N')and
              (Copy(makeDutyStr[j],m,1)<>'m')and(Copy(makeDutyStr[j],m,1)<>'e')then
               OffTerm := i + 5 - m ;  {지난 6일동안 비근무일수 찾기}

           if (OffTerm = 6) then
           begin   {6일 연속 근무면 Off 뿌리고 Continue}
               StringGrid2.Cells[i+1,j] := 'F';
               Continue;
           end;

           if (StringGrid2.Cells[i+1,j] <> '') and (StringGrid2.Cells[i+1,j] <> '#') then Continue;
            {Cell에 이미 입력된 내용이 있으면 건너 뛰기}

           if (RNNgtNum[StrtoInt(v_workday)]>NMember) then
           begin
               Stringgrid2.Cells[i+1,j] := 'N';
               NMember := NMember + 1;
               Continue;
           end

           else if (RNDayNum[StrtoInt(v_workday)]>DMember) then
           begin
               Stringgrid2.Cells[i+1,j] := 'D';
               DMember := DMember + 1;
               Continue;
           end

           else if (RNEveNum[StrtoInt(v_workday)]>EMember) then
           begin
               Stringgrid2.Cells[i+1,j] := 'E';
               EMember := EMember + 1;
               Continue;
           end

           else if(Copy(makeDutyStr[j],i+5,1)<>'N') and (Dmember >= Emember)
               and (Ecnt <= (((i div 10)+1)*(Round(EvecntMth/3))+1))then
           begin
               Stringgrid2.Cells[i+1,j] := 'E';
               EMember := EMember + 1;
               Continue;
           end
           else if(Copy(makeDutyStr[j],i+5,1)<>'N') and (Emember >= Dmember) and
               (Copy(makeDutyStr[j],i+5,1)<>'E') and
               (Dcnt <= (((i div 10)+1)*(Round(DaycntMth/3))+1))then
           begin
               Stringgrid2.Cells[i+1,j] := 'D';
               DMember := DMember + 1;
               Continue;
           end
{           else if (Ocnt < (trunc((StrtoFloat(EditOffday.Text))-
               (StrtoFloat(StringGrid2.Cells[1,j]))))) and
               (Ocnt<=(((i div 10)+1)*(round(StrtoFloat(EditOffday.Text)/3))))
                and (Copy(makeDutyStr[j],i+4,2) <> 'FF') then
           begin
               Stringgrid2.Cells[i+1,j] := 'F';
               OMember := OMember + 1;
               Continue;
           end
}           else
               Stringgrid2.Cells[i+1,j] := 'D';
       end; //for j := FirstANIndex to (FirstANIndex + NumberOfAN - 1) do begin end

//########### 하루를 다 채웠으면 MakeDutyStr에도 한글자 추가 #############

       for j := 0 to Wardmember - 1 do
           if StringGrid2.Cells[i+1,j] = '' then
               MakeDutyStr[j] := MakeDutyStr[j] + '#'
           else
               MakeDutyStr[j] := MakeDutyStr[j] + StringGrid2.Cells[i+1,j];
   end;  //for i := 1 to DayNumberOfMonth do begin end

   Sum_find;

//###################  요일별 최소 RN 수 검산하고 수정  ####################
{   Chknum := 0;

   for j := 0 to 2 do begin

      for i := 1 to DayNumberOfMonth do begin

         if (j=0) then begin
           Chkchar := 'D';
           Chknum := RNDayNum[StrtoInt(StringGrid1.Cells[i+1,2])];
         end
         else if (j=1) then begin
           Chkchar := 'E';
           Chknum := RNEveNum[StrtoInt(StringGrid1.Cells[i+1,2])];
         end
         else begin
           Chkchar := 'N';
           Chknum := RNNgtNum[StrtoInt(StringGrid1.Cells[i+1,2])];
         end;

         if (StringGrid3.Cells[i,j] = '') then
            StringGrid3.Cells[i,j] := '0';

         if (StrtoInt(StringGrid3.Cells[i,j]) < Chknum) then begin

            RNSelected := False;

            if (NumberOfAN = 0) then
               EndPoint := FirstRNIndex + NumberOfRN - 1
            else
               EndPoint := FirstANIndex + NumberOfAN - 1;

            for k := FirstRNIndex to EndPoint do begin

               if((StringGrid2.Cells[i+1,k]='O')or(StringGrid2.Cells[i+1,k]<>ChkChar))
                  and(not(RNSelected))then begin

                  OffTerm := 6;
                  for m := i to i + 5 do
                  if(Copy(makeDutyStr[k],m,1)<>'D')and(Copy(makeDutyStr[k],m,1)<>'E')and
                    (Copy(makeDutyStr[k],m,1)<>'d')and(Copy(makeDutyStr[k],m,1)<>'N')and
                    (Copy(makeDutyStr[k],m,1)<>'m')and(Copy(makeDutyStr[k],m,1)<>'e')then
                     OffTerm := i + 5 - m ;  //지난 6일동안 비근무일수 찾기

                  if (OffTerm <>6) and (Copy(makeDutyStr[k],i+5,1)<>'N') and
                     (Copy(makeDutyStr[k],i+5,1)<>'E')and(ChkChar='D')then begin
                     StringGrid2.Cells[i+1,k] := 'D';
                     RNSelected := True;
                     end
                  else if (OffTerm <>6) and (ChkChar='E') and
                     (Copy(makeDutyStr[k],i+5,1)<>'N') then begin
                     StringGrid2.Cells[i+1,k] := 'E';
                     RNSelected := True;
                     end
                  else if (OffTerm <>6)and(Copy(makeDutyStr[k],i+3,3)<>'NNN')and
                     (Copy(makeDutyStr[k],i+7,1)<>'D') and
                     (Copy(makeDutyStr[k],i+7,1)<>'E') and
                     (Copy(makeDutyStr[k],i+7,3)<>'NNN') and
                     (ChkChar='N') then begin
                     StringGrid2.Cells[i+1,k] := 'N';
                     RNSelected := True;
                  end;
               end;
            end;

            if not(Rnselected) then
              StringGrid2.Cells[i+1,FirstANIndex + NumberOfAN - 1] := ChkChar;

         end;
      end;
   end;

   Sum_Find;
}
   MessageBeep(MB_ICONEXCLAMATION);
   LabelMSG.Caption :=  '자동작성 완료';

   finally
   Screen.Cursor := crDefault;
   end;
end;

procedure TGA9202S.Scend_Rtn;
var rows, rs : LongInt;
    query, LeTemp, v_meddept, v_workday, LastMonth : String;
    outvars : Variant;
    UseCk : Real;
    NurSel : Boolean;
    i, j, k, Start_Point, End_Point,Sp ,Ep, na, l, HaCnt,
    OffTerm, m, HaPoint, RowPoint, HalfTerm, Hpoint, Cnt, HRow, p, RowCnt, Mok,
    Percnt, sk : Integer;
    dispseqnlist, nurselvllist, empnolist, dutycodelist: Variant;
    MakeDutyStr, HalfDuty, Level, DutyCd : Variant;
    va_nurselvl, va_dutycode, va_nursecnt : Variant;
begin
    HRow := 0;
    RowPoint := 0;


    DutyCd      := VarArrayCreate([0,rs-1], varVariant);

    //휴일 근무형태
    for i := 0 to rs - 1 do
        DutyCd[i] := (dutycodelist[i]);
    //휴일 근무형태수
    Hacnt := rs;

   DayNumberOfMonth := GetDaysOfMonth(se_Year.Text,se_Month.Text);


   RowCnt := rows;

   HalfDuty    := VarArrayCreate([0,rows-1], varVariant);
   MakeDutyStr := VarArrayCreate([0,rows-1], varVariant);
                  //하루하루 작성된 근무표를 저장하는 배열

   for i := 0 to rows-1 do  {기본으로 전달6일}
   begin
       if dutycodelist[i] <> '' then
       begin
           MakeDutyStr[i] := Copy(dutycodelist[i],length(dutycodelist[i])-5,6);
           HalfDuty[i]    := Copy(dutycodelist[i],length(dutycodelist[i])-17,18);
       end
       else
       begin
           MakeDutyStr[i] := '######';
           HalfDuty[i]    := '##################';
       end;
   end;

   //본격적으로 시작한다..
   //먼저 1일 부터 말일까지 For Loop를 돌리고
   for i := 1 to DayNumberOfMonth do
   begin
       v_workday := StringGrid1.Cells[i+1,2];   //요일

       //등급별로 For loop
       for j := 0 to rows - 1 do
       begin
           // 'RN'의 스케쥴만 만들겠습니다. 99/9/29/ㅂㅎㅅ
           if va_nurselvl[j] <> 'RN' then
              continue;

           //등급별 시작점을 찾는다..
           for p := 0 to RowCnt - 1 do
               if (Copy(StringGrid2.Cells[0,p],1,2) = va_nurselvl[j]) then
               begin
                   Start_Point := p;
                   break;
               end;

           if (p = RowCnt) then
           begin
               // 근무형태에는 있지만, 병동의 근무자명단에는 없는 간호등급입니다...
               MessageDLG( va_nurselvl[j] + ' 는 존재하지 않는 간호등급 입니다.' + #13 + #13  +
                         ' 근무형태별 요일별 인원수 등록에서 간호등급을 확인하세요',mtInformation,[mbOk],0);
               exit;
           end;

           for p := Start_Point to RowCnt - 1 do
               if (Copy(StringGrid2.Cells[0,p],1,2) <> va_nurselvl[j]) then
               begin
                   End_Point := p - 1;
                   Break;
               end;
           if (p = RowCnt) then
               End_Point := RowCnt - 1;

           //자주 사용되는 근무형태인지 Check 한다..
           Caption := va_dutycode[j];
           if (End_Point <> Start_Point) then
               UseCk:=(StrToInt(va_nursecnt[j])*DayNumberOfMonth)/(End_Point - Start_Point)
           else
               UseCk:=(StrToInt(va_nursecnt[j])*DayNumberOfMonth);

           //인원수 만큼
           for k := 0 to StrToInt(va_nursecnt[j]) - 1 do
           begin
               //요일별 인원수 만큼 Group 을 잡는다.
               na := ((End_Point - Start_Point) + 1) div StrToInt(va_nursecnt[j]);
               Mok := ((End_Point - Start_Point) + 1) mod StrToInt(va_nursecnt[j]);

               if (Mok > 0) then
                  PerCnt := StrToint(va_nursecnt[j]) div Mok
               else
                  PerCnt := 0;

               if (na = 0) then
                   na := 1;

               //인원수로 그굽인원이 나누어 떨어지지않으면
               if (PerCnt > 0) then
               begin
                   if (StrToInt(va_nursecnt[j]) mod PerCnt = 0) then
                   begin
                       if (k <> (StrToInt(va_nursecnt[j]) - 1)) then
                           ep := Start_Point + (na * (k + 1))
                       else
                           ep := End_Point;
                   end
                   else
                       ep := Start_Point + (na * (k + 1));
               end
               else
               begin
                   if (k <> (StrToInt(va_nursecnt[j]) - 1)) then
                       ep := Start_Point + (na * (k))
                   else
                       ep := End_Point;
               end;

               sp := Start_Point + (na * k);

               //자주사용되는 근무형태이면
               if (UseCk >= 3.0) then
               begin
                   Hapoint := 0;
                   Hpoint  := 0;
                   NurSel  := False;

                   for l := sp to ep do
                   begin
                       sk := 0;
                       OffTerm := 6;

                       if (StringGrid2.Cells[i+1,l] = '') and (Nursel = False) then
                       begin
                           for m := i + 5 downto i do
                           begin
                               for cnt := 0 to Hacnt - 1 do
                                   if (Copy(makeDutyStr[l],m,1) = DutyCd[cnt]) then
                                   begin
                                       OffTerm := i + 5 - m ;  //지난 6일동안 비근무일수 찾기
                                       sk := 1;
                                       break;
                                   end;

                               if (sk = 1) then
                                   break;
                           end;

                           if (OffTerm = 6) then
                           begin   //6일 연속 근무면 Off 뿌리고 Continue
                               StringGrid2.Cells[i+1,l] := 'F';
                               MakeDutyStr[l] := MakeDutyStr[l] + 'F';
                               HalfDuty[l] := HalfDuty[l] + 'F';
                           end;

                           if (StringGrid2.Cells[i+1,l] = '') then
                               if (Hapoint < OffTerm) then
                               begin
                                   Hapoint  := OffTerm;
                                   RowPoint := l;
                               end;
                       end;
                   end;

                   if (NurSel = False) then
                   begin
                       if (RowPoint = 999) then
                           if (l = RowCnt) then
                              RowPoint := l- 1
                           else
                              RowPoint := l;

                       if (StringGrid2.Cells[i+1,RowPoint] = '') then
                       begin
                           StringGrid2.Cells[i + 1 ,RowPoint] := va_dutycode[j];
                           MakeDutyStr[RowPoint] := MakeDutyStr[RowPoint] + StringGrid2.Cells[i + 1,RowPoint];
                           HalfDuty[RowPoint] := HalfDuty[RowPoint] + StringGrid2.Cells[i + 1,l];

                           NurSel   := True;
                           RowPoint := 999;
                       end;
                   end;
               end
               //자주 사용되지 않는 근무형태이면
               else
               begin
                   Hpoint := 0;

                   //자주사용되지 않는 근무형태가 없으면 그것을 먼저 세우기 위해서
                   NurSel  := False;

                   for l := sp to ep do
                   begin
                       sk := 0;
                       OffTerm := 6;
                       Caption := StringGrid2.Cells[i+1,l];
                       if (StringGrid2.Cells[i+1,l] = '') and (NurSel = False) then
                       begin

                      // if (NurSel = False) then
                      // begin
                           for m := i + 5 downto i do
                           begin
                               for cnt := 0 to Hacnt - 1 do
                               begin

                                   if (Copy(makeDutyStr[l],m,1) = DutyCd[cnt]) then
                                   begin
                                       OffTerm := i + 5 - m;  //지난 6일동안 비근무일수 찾기
                                       sk := 1;
                                       break;
                                   end;
                               end;
                               if (sk = 1) then break;
                           end;

                           if (OffTerm = 6) then
                           begin   //6일 연속 근무면 Off 뿌리고 Continue
                               StringGrid2.Cells[i+1,l] := 'F';
                               MakeDutyStr[l] := MakeDutyStr[l] + 'F';
                               HalfDuty[l]    := HalfDuty[l] + 'F';
                           end;

                           HalfTerm := 18;
                           sk := 0;

                           for m := i + 17 downto i do
                           begin
                               if (Copy(HalfDuty[l],m,1) = va_dutycode[j]) then
                               begin
                                   HalfTerm := i + 17 - m;
                                   sk := 1;
                                   break;
                               end;
                               if (sk = 1) then break;
                           end;

                           if (StringGrid2.Cells[i+1,l] <> '') or //and 를 or로 바꿈 99/9/29/ㅂㅎㅅ
                              (StringGrid2.Cells[i+1,l] <> '#') then Continue;
                              //Cell에 이미 입력된 내용이 있으면 당일 근무 설정에서 제외

                               if (HalfTerm = 18) then
                               begin
                                   StringGrid2.Cells[i + 1,l] := va_dutycode[j];
                                   MakeDutyStr[l] := MakeDutyStr[l] + va_dutycode[j];
                                   HalfDuty[l]    := HalfDuty[l] + va_dutycode[j];
                                   NurSel := True;
                               end;

                               if (Hpoint < HalfTerm) and (StringGrid2.Cells[i+1,l] = '') then
                               begin
                                   HPoint := HalfTerm;
                                   HRow   := l;
                               end;
                       end;
                   end;

                   if (NurSel = False) then
                   begin
                      // if (HRow = 999) then HRow := l;
                       if (HRow = 999) then
                       begin
                           if (l = RowCnt) then
                              HRow := l- 1
                           else
                              HRow := l;
                       end;    

                       StringGrid2.Cells[i + 1,HRow] := va_dutycode[j];
                       MakeDutyStr[HRow] := MakeDutyStr[HRow] + va_dutycode[j];
                       HalfDuty[HRow]    := HalfDuty[HRow] + va_dutycode[j];
                       NurSel := True;
                       HRow := 999;
                   end;
               end;
           end; //인원수만큼 end
       end; //등급별 For end


   end; //일자별 For end
   Sum_find;
end;

//##########################  출력 부분  ############################

var
     TopMargin    : Integer;
     LeftMargin   : Integer;
     TitleHeight  : Integer;
     HeaderHeight : Integer;
     DetailHeight : Integer;
     CellWidth    : Integer;
     CharWidth    : Integer;
     TextMargin   : Integer;
     LineHeight   : Integer;
     BorderTop    : Integer;
     BorderLeft   : Integer;
     BorderRight  : Integer;
     BorderBottom : Integer;

procedure TGA9202S.BitBtnPrintClick(Sender: TObject);
begin
     Print_SetUp;

     //if PrintDialog1.Execute then begin
        Screen.Cursor := crHourglass;
        Printer.BeginDoc;
        Print_Title;
        Print_approv;
        Print_BaseLine;
        Print_Header;
        Print_Footer;
        Print_Detail;
        Printer.EndDoc;
        Screen.Cursor := crDefault;
     //end;

     Printer.Orientation := poPortrait;

   MessageBeep(MB_ICONEXCLAMATION);
   MessageDlg('출력을 완료하였습니니다.',mtInformation,[mbOK],0);
   LabelMSG.Caption :=  '출력 완료';
end;

procedure TGA9202S.Print_SetUp;
begin
   Printer.Orientation := polandscape;

   with Printer.Canvas do begin
       Font.Name  := '굴림체';
       Font.Size  := 10;
       Font.Color := clBlack;
       Pen.Color  := clBlack;
       Pen.Width  := 4;

       CharWidth    := TextWidth('X');
       LineHeight   := TextHeight('Y');
       TopMargin    := 0;
       LeftMargin   := CharWidth*3;
       BorderTop    := TopMargin;
       BorderLeft   := LeftMargin;
       BorderRight  := Printer.PageWidth - (LeftMargin div 6);
       BorderBottom := Printer.PageWidth - TopMargin;
       TitleHeight  := LineHeight * 6;
       HeaderHeight := LineHeight * 6;
       DetailHeight := LineHeight * 32;
       CellWidth    := (Printer.PageWidth - LeftMargin) div 46;
       TextMargin   := (CellWidth - CharWidth) div 2;
    end;
end;

procedure TGA9202S.Print_Title;
var X,Y : Integer;
begin
     with Printer.Canvas do begin
        Font.Name := '굴림체';
        Font.Size := 20;
        Font.Style := [fsUnderLine];
     end;
end;

procedure TGA9202S.Print_Header;
var
   j, X, Y,CellX : Integer;
begin
     ////////////////////////////////////////////////////////////////////////////
     X := BorderLeft;
     Y := BorderTop + TitleHeight + ( LineHeight div 2 );
     ////////////////////////////////////////////////////////////////////////////

     with Printer.Canvas do begin
        Font.Size := 10;
        Font.Style := [];
        Font.Name := '굴림체';

     ////////////////////////////////////////////////////////////////////////////
        Font.size := 9;
        Y := Y + ( LineHeight * 2 );
     ////////////////////////////////////////////////////////////////////////////

        Textout(X+(CharWidth*6),Y,'직종  및');
        //Textout(X+(CellWidth*4)+(TextMargin div 3),Y,'전월');


        for j := 2 to 32 do begin
            CellX := (CellWidth - TextWidth(StringGrid1.Cells[j,0])) div 2;
            Textout(X+CellWidth*(j+2)+CellX,Y,StringGrid1.cells[j,0]);
        end;
        Textout(X+CellWidth*40+(TextMargin div 2),Y,'병');
        Textout(X+CellWidth*41+(TextMargin div 2),Y,'생');
        Textout(X+CellWidth*42+(TextMargin div 2),Y,'금');
        Textout(X+CellWidth*43-20+(TextMargin div 2),Y,'누');
        Textout(X+CellWidth*44+20+(TextMargin div 2),Y,'비');
        //Textout(X+CellWidth*44+(TextMargin div 2)+(CharWidth*4),Y,'월');

     ////////////////////////////////////////////////////////////////////////////
        Y := Y + LineHeight;
     ////////////////////////////////////////////////////////////////////////////

        Textout(X+CellWidth*35+TextMargin,Y,'D');
        Textout(X+CellWidth*36+TextMargin,Y,'E');
        Textout(X+CellWidth*37+TextMargin,Y,'S');


        Textout(X+CellWidth*43-20+(TextMargin div 2),Y,'적');

     ////////////////////////////////////////////////////////////////////////////
        Y := Y + LineHeight;
     ////////////////////////////////////////////////////////////////////////////

        Textout(X+(CellWidth*3)-(CharWidth*6),Y,'성 명');
        //Textout(X+(CellWidth*4)+(TextMargin div 3),Y,'휴일');

        //요일명
        for j := 2 to 32 do begin
            CellX := (CellWidth - TextWidth(StringGrid1.Cells[j,1])) div 2;
            Textout(X+CellWidth*(j+2)+CellX,Y,StringGrid1.cells[j,1]);
        end;

        Textout(X+CellWidth*40+(TextMargin div 2),Y,'가');
        Textout(X+CellWidth*41+(TextMargin div 2),Y,'휴');
        Textout(X+CellWidth*42+(TextMargin div 2),Y,'월');
        Textout(X+CellWidth*43-20+(TextMargin div 2),Y,'수');
        Textout(X+CellWidth*44+20+(TextMargin div 2),Y,'고');
     end;
end;


procedure TGA9202S.Print_Footer;
var
   i,j, X, Y, CellX : Integer;
begin
   with Printer.Canvas do begin
     Font.Size := 7;
     Font.Style := [];
     Font.Name := '굴림체';

     X := BorderLeft;
     Y := BorderTop+TitleHeight+HeaderHeight+DetailHeight+(LineHeight div 2);

     for i := 0 to 4 do begin
        //타이틀명
        Textout(X+((CellWidth*5 - CharWidth*8) div 2),Y,StringGrid3.Cells[0,i]);
        //자료
        for j := 2 to 32 do begin
            CellX := (CellWidth - TextWidth(StringGrid3.Cells[j,i])) div 2;
            Textout(X+CellWidth*(j+2)+CellX,Y,StringGrid3.cells[j-1,i]);
        end;
        Y := Y + (LineHeight*2)
     end;

     //Textout(X+CellWidth*2,Y,'Page : ' + InttoStr(Printer.PageNumber));
     Font.Size := 12;
     Textout(BorderRight-(CharWidth*30),Y,'서울대학교치과병원');
     end;
end;

//선을 그린다
procedure TGA9202S.Print_BaseLine;
var
   i, Y, YTop,YBottom : Integer;
begin
   with Printer.Canvas do begin
     //////////////////////////////////////////////////////////
     { 가로선 긋기 }
     Y := BorderTop + TitleHeight + (LineHeight * 2);
     //line1
     Pen.Width  := 8;
     MoveTo(BorderLeft+(CellWidth*1),Y);
     LineTo(BorderRight             ,Y);
     //line2
     Y := Y + (LineHeight * 2);
     Pen.Width  := 4;
     MoveTo(BorderLeft + (CellWidth*4) ,Y);
     LineTo(BorderLeft + (CellWidth*35),Y);

     for i := 3 to 24 do begin
        Pen.Width  := 4;
        Y := Y + (LineHeight * 2);
        if (i = 3) or (i = 19) or (i = 24) then Pen.Width  := 8;
        MoveTo(BorderLeft + (CellWidth*1 ),Y);
        LineTo(BorderRight                ,Y);
     end;


     //////////////////////////////////////////////////////////
     { 세로선 긋기 }

     //왼쪽끝(직위및 성명)
     YTop := BorderTop + TitleHeight + (LineHeight * 2);
     YBottom := BorderTop + TitleHeight + (LineHeight * 48);

     Pen.Width  := 8;
     MoveTo(BorderLeft+(CellWidth*1),YTop);
     LineTo(BorderLeft+(CellWidth*1),YBottom);
     Pen.Width  := 4;


     for i := 4 to 42 do begin
        if (i = 4) or (i = 35) or (i = 42) then Pen.Width  := 8
        else                                    Pen.Width  := 4;
        MoveTo(BorderLeft+(CellWidth*i),YTop);
        LineTo(BorderLeft+(CellWidth*i),YBottom);
     end;

     Pen.Width  := 4;
     MoveTo(BorderLeft+(CellWidth*44)-30,YTop);
     LineTo(BorderLeft+(CellWidth*44)-30,YBottom);

     Pen.Width  := 8;
     MoveTo(BorderRight,YTop);
     LineTo(BorderRight,YBottom);
     Pen.Width  := 4;
   end;
end;

// 결재란을 만듭니다.
procedure TGA9202S.Print_approv;
var
   X, Y, YTop,YBottom : Integer;
   CText: String;
   i: Integer;
begin

 if Printer.PageNumber = 1 then
 begin
   with Printer.Canvas do
   begin

      Font.Name := '굴림체';
      Font.Size := 15;
      Font.Style := [];

      Y := BorderTop + 30;
      Y := Y + (LineHeight * 2);

      CText := '<' + se_Year.Text + '년 ' + se_Month.Text + '월 ' + ColumnComboBox1.ColumnItems[ColumnComboBox1.ItemIndex,0] + ' 전공의 당직 근무>';
      X := BorderLeft + CellWidth*16;
//      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      // 가로 줄긋기
      Y := BorderTop + 30;
      MoveTo(BorderLeft+(CellWidth*1),Y);
      LineTo(BorderLeft+(CellWidth*11),Y);

      Y := Y + (LineHeight * 2);
      MoveTo(BorderLeft+(CellWidth*2),Y);
      LineTo(BorderLeft+(CellWidth*11),Y);

      Y := Y + (LineHeight * 4);
      MoveTo(BorderLeft+(CellWidth*1),Y);
      LineTo(BorderLeft+(CellWidth*11),Y);

      // 세로줄 넣기
      YTop := BorderTop + 30;
      YBottom := YTop + (LineHeight * 6);

      MoveTo(BorderLeft+(CellWidth*1),YTop);
      LineTo(BorderLeft+(CellWidth*1),YBottom);

      MoveTo(BorderLeft+(CellWidth*2),YTop);
      LineTo(BorderLeft+(CellWidth*2),YBottom);

      MoveTo(BorderLeft+(CellWidth*5),YTop);
      LineTo(BorderLeft+(CellWidth*5),YBottom);

      MoveTo(BorderLeft+(CellWidth*8),YTop);
      LineTo(BorderLeft+(CellWidth*8),YBottom);

      MoveTo(BorderLeft+(CellWidth*11),YTop);
      LineTo(BorderLeft+(CellWidth*11),YBottom);


      // 가로 줄긋기
      Y := BorderTop + 30;
      MoveTo(BorderLeft+(CellWidth*36),Y);
      LineTo(BorderLeft+(CellWidth*46),Y);

      Y := Y + (LineHeight * 2);
      MoveTo(BorderLeft+(CellWidth*37),Y);
      LineTo(BorderLeft+(CellWidth*46),Y);

      Y := Y + (LineHeight * 4);
      MoveTo(BorderLeft+(CellWidth*36),Y);
      LineTo(BorderLeft+(CellWidth*46),Y);

      // 세로줄 넣기
      YTop := BorderTop + 30;
      YBottom := YTop + (LineHeight * 6);

//      MoveTo(BorderLeft+(CellWidth*33),YTop);
//      LineTo(BorderLeft+(CellWidth*33),YBottom);

      MoveTo(BorderLeft+(CellWidth*36),YTop);
      LineTo(BorderLeft+(CellWidth*36),YBottom);

      MoveTo(BorderLeft+(CellWidth*37),YTop);
      LineTo(BorderLeft+(CellWidth*37),YBottom);

      MoveTo(BorderLeft+(CellWidth*40),YTop);
      LineTo(BorderLeft+(CellWidth*40),YBottom);

      MoveTo(BorderLeft+(CellWidth*43),YTop);
      LineTo(BorderLeft+(CellWidth*43),YBottom);

      MoveTo(BorderLeft+(CellWidth*46),YTop);
      LineTo(BorderLeft+(CellWidth*46),YBottom);



      Font.Name := '굴림체';
      Font.Size := 10;
      Font.Style := [];

      // 글씨 넣기
      CText := '결';
      X := BorderLeft + CellWidth*2 - TextWidth(CText)-(TextMargin div 2);
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := '재';
      X := BorderLeft + CellWidth*2 - TextWidth(CText)-(TextMargin div 2);
      Y := BorderTop + 30 + (LineHeight * 4) + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := ' 담  당 ';
      X := BorderLeft + CellWidth*5 - TextWidth(CText)-TextMargin;
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := ' 의무장 ';
      X := BorderLeft + CellWidth*8 - TextWidth(CText)-TextMargin;
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := ' 과  장 ';
      X := BorderLeft + CellWidth*11 - TextWidth(CText)-TextMargin;
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);



      // 글씨 넣기
      CText := '총';
      X := BorderLeft + CellWidth*37 - TextWidth(CText)-(TextMargin div 2);
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := '무';
      X := BorderLeft + CellWidth*37 - TextWidth(CText)-(TextMargin div 2);
      Y := BorderTop + 30 + (LineHeight * 2) + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := '과';
      X := BorderLeft + CellWidth*37 - TextWidth(CText)-(TextMargin div 2);
      Y := BorderTop + 30 + (LineHeight * 4) + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := '   계   ';
      X := BorderLeft + CellWidth*40 - TextWidth(CText)-TextMargin;
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := ' 계  장 ';
      X := BorderLeft + CellWidth*43 - TextWidth(CText)-TextMargin;
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);

      CText := ' 과  장 ';
      X := BorderLeft + CellWidth*46 - TextWidth(CText)-TextMargin;
      Y := BorderTop + 30 + (LineHeight div 2);
      Textout(X,Y,CText);


   end;
  end;
end;

//StringGrid2의 내용을 넣는다
procedure TGA9202S.Print_detail;
var
   i,j, X, Y, CellX : Integer;
   CText : String;
begin
     Y := BorderTop + TitleHeight + HeaderHeight + (LineHeight div 2);

     with Printer.Canvas do begin

         Font.Name := '굴림체';
         Font.Size := 7;

         for i := 0 to StringGrid2.RowCount - 1 do begin
            //이름이 없는중이 나오면 끝낸다.
            if StringGrid2.Cells[0,i] = '' then exit;

            //직위및성명
            X := BorderLeft + ((CellWidth*5 - CharWidth*8) div 2);
            Textout(X,Y,StringGrid2.cells[0,i]);

            //자료
            Font.Name := 'MS Sans Serif';
            for j := 2 to 32 do begin
                CellX := (CellWidth - TextWidth(StringGrid2.Cells[j,i])) div 2;
                X := BorderLeft + CellWidth*(j+2) + CellX;
                if StringGrid2.cells[j,i] = 'F' then
                begin
                   Font.Color := clRed;
                   Textout(X,Y,StringGrid2.cells[j,i]);
                   Font.Color := clBlack;
                end
                else
                   Textout(X,Y,StringGrid2.cells[j,i]);
            end;

            //오른쪽 요약부분
            Font.Name := '굴림체';
            Font.Size := 7;
            for j := 33 to 39 do begin
                CellX := (CellWidth - TextWidth(StringGrid2.Cells[j,i])) div 2;
                X := BorderLeft + CellWidth*(j+2) + CellX;
                Textout(X,Y,StringGrid2.cells[j,i]);
            end;

            //당월
            if (StringGrid2.Cells[40,i] <> '') then
                 CText := FloatToStr(StrToFloat(StringGrid2.Cells[40,i]))
            else CText := '';
            X := BorderLeft + CellWidth*44 - 55 - TextWidth(CText) - TextMargin;
            Textout(X,Y,CText);

            //메모사항
            X := BorderLeft + CellWidth*46 - 70 - TextWidth(CText) - TextMargin;
            Textout(X,Y,Trim(StringGrid2.Cells[41,i]));

            //근무자수가 16줄 넘어가면 다음장에
            if ((i+1) mod 16 ) = 0 then
            begin
               Printer.NewPage;
               Print_Title;
               Print_BaseLine;
               Print_Header;
               Print_approv;
               Print_Footer;
               Y := BorderTop + TitleHeight + HeaderHeight + (LineHeight div 2);
               Font.Size := 7;
            end
            else Y := Y + (LineHeight*2);
        end;
     end;
end;

procedure TGA9202S.FormDestroy(Sender: TObject);
begin
     GA9202S := nil;
end;


procedure TGA9202S.BitBtnexitClick(Sender: TObject);
begin
    Close;
end;

procedure TGA9202S.FormShow(Sender: TObject);
begin
   // Form Access Time
   //직접 입력모드로
   SButtonIMODE.Down := True;
   rg_jobtype.ItemIndex := 2;
   EditUser.Text := s_UserId + ' ' + s_UserNm;  //최우선 순위자를 책임자로 출력
   ColumnComboBox1.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);
   if s_UserDept <> '22BA' then
   begin
     cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);
     ColumnComboBox1.Enabled := False;
     cb_deptcd.Enabled := False;
   end;
end;

procedure TGA9202S.EditCOMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var CanSelect: Boolean;
var beforeValue,currValue: String;
begin
   //이동전 값을 StringGrid에 담는다
   beforeValue := StringGrid2.Cells[StringGrid2.Col,StringGrid2.row];
   StringGrid2.Cells[StringGrid2.Col,StringGrid2.row] := EditCOM.Text;
   currValue := EditCOM.Text;

   //값이 바뀐경우만 강제로 cross Sum호출
   if beforeValue <> currValue then Get_Sum(StringGrid2.Col,StringGrid2.row);


   CanSelect := True;
   //리턴키나 Right키
   if (Key = VK_RETURN) or (Key = VK_RIGHT) then
   begin
      //다음으로 이동가능한지 체크후 이동
      if StringGrid1.Cells[StringGrid2.Col + 1,0] <> '' then
          StringGrid2.Col := StringGrid2.Col + 1
      else
      begin
          //다음줄 처음으로 넘어간다
          if StringGrid2.Cells[0,StringGrid2.Row+1] <> '' then
          begin
              StringGrid2.Row := StringGrid2.Row + 1;
              StringGrid2.Col := 2;
          end
          else exit;
      end;
   end

   //Left키를 누른경우
   else if Key = VK_LEFT then
   begin
      //Left 이동가능한지 체크후 이동
      if StringGrid2.Col >= 2 then
           StringGrid2.Col := StringGrid2.Col - 1
      else exit;
   end

   //Up키를 누른경우
   else if Key = VK_UP then
   begin
      //위로 이동가능한지 체크후 이동
      if StringGrid2.Row >= 1 then
           StringGrid2.Row := StringGrid2.Row - 1
      else exit;
   end

   //Down키를 누른경우
   else if Key = VK_DOWN then
   begin
      //아래로 이동가능한지 체크후 이동
      if StringGrid2.Cells[0,StringGrid2.Row+1] <> '' then
           StringGrid2.Row := StringGrid2.Row + 1
      else exit;
   end;

   //이동발생
   StringGrid2SelectCell(Sender,StringGrid2.Col,StringGrid2.Row,CanSelect);
end;

procedure TGA9202S.EditCOMExit(Sender: TObject);
begin
   EditCOM.Text := '';
   EditCOM.visible := False;
end;

procedure TGA9202S.EditCOMEnter(Sender: TObject);
begin
    EditCOM.SelectAll;
    EditCOM.SetFocus;
end;

procedure TGA9202S.EditOFFSEnter(Sender: TObject);
begin
    EditOFFS.SelectAll;
    EditOFFS.SetFocus;
end;

procedure TGA9202S.EditOFFSExit(Sender: TObject);
begin
   EditOFFS.Text := '';
   EditOFFS.visible := False;
end;

procedure TGA9202S.EditOFFSKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var CanSelect: Boolean;
var beforeValue,currValue: String;
begin
   if NOT(
      (Key = VK_UP) or
      (Key = VK_DOWN) or
      (Key = VK_RETURN)) then exit;

   //이동전 값을 StringGrid에 담는다
   beforeValue := StringGrid2.Cells[StringGrid2.Col,StringGrid2.row];
   StringGrid2.Cells[StringGrid2.Col,StringGrid2.row] := EditOFFS.Text;
   currValue := EditOFFS.Text;


   CanSelect := True;
   //리턴키나 DOWN키
   if (Key = VK_RETURN) or (Key = VK_DOWN) then
   begin
      //아래로 이동가능한지 체크후 이동
      if StringGrid2.Cells[0,StringGrid2.Row+1] <> '' then
           StringGrid2.Row := StringGrid2.Row + 1
      else exit;
   end

   //Left키를 누른경우
   else if (Key = VK_LEFT) or (Key = VK_RIGHT) then
   begin
      if StringGrid2.Col = 40 then
            StringGrid2.Col := 41
      else  StringGrid2.Col := 40;
   end

   //Up키를 누른경우
   else if Key = VK_UP then
   begin
      //위로 이동가능한지 체크후 이동
      if StringGrid2.Row >= 1 then
           StringGrid2.Row := StringGrid2.Row - 1
      else exit;
   end;

   //이동발생
   StringGrid2SelectCell(Sender,StringGrid2.Col,StringGrid2.Row,CanSelect);
end;

procedure TGA9202S.EditPOFFSEnter(Sender: TObject);
begin
    EditPOFFS.SelectAll;
    EditPOFFS.SetFocus;
end;

procedure TGA9202S.EditPOFFSExit(Sender: TObject);
begin
   EditPOFFS.Text := '';
   EditPOFFS.visible := False;
end;

procedure TGA9202S.EditPOFFSKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var CanSelect: Boolean;
var beforeValue,currValue: String;
begin
   if NOT ((Key = VK_LEFT) or
      (Key = VK_RIGHT) or
      (Key = VK_UP) or
      (Key = VK_DOWN) or
      (Key = VK_RETURN)) then exit;

   //이동전 값을 StringGrid에 담는다
   beforeValue := StringGrid2.Cells[StringGrid2.Col,StringGrid2.row];
   StringGrid2.Cells[StringGrid2.Col,StringGrid2.row] := EditPOFFS.Text;
   currValue := EditPOFFS.Text;

   //값이 바뀐경우만 강제로 cross Sum호출
   if beforeValue <> currValue then Get_Sum(StringGrid2.Col,StringGrid2.row);


   CanSelect := True;
   //리턴키나 DOWN키
   if (Key = VK_RETURN) or (Key = VK_DOWN) then
   begin
      //아래로 이동가능한지 체크후 이동
      if StringGrid2.Cells[0,StringGrid2.Row+1] <> '' then
           StringGrid2.Row := StringGrid2.Row + 1
      else exit;
   end

   //Left키를 누른경우
   else if (Key = VK_RIGHT) then
        StringGrid2.Col := StringGrid2.Col + 1

   //Up키를 누른경우
   else if (Key = VK_UP) or (Key = VK_LEFT) then
   begin
      //위로 이동가능한지 체크후 이동
      if StringGrid2.Row >= 1 then
           StringGrid2.Row := StringGrid2.Row - 1
      else exit;
   end;

   //이동발생
   StringGrid2SelectCell(Sender,StringGrid2.Col,StringGrid2.Row,CanSelect);
end;

procedure TGA9202S.SCOMPUTEClick(Sender: TObject);
begin
    //강제로 수정값을 금월누적휴일수 계산에 반영하고자 할때
    Sum_find;
end;


//하단은 test용

procedure TGA9202S.trans_excel(title :string; UserGrid1: TStringGrid; UserGrid2: TStringGrid; UserGrid3: TStringGrid);
// 특정 데이타를 EXCEL로 보낸다
var
   WinHandle : Thandle;
   XLApp , Sheet : OleVariant ;
   j , i , k , s , sheetcnt : Integer ;
begin
     WinHandle := FindWindow( 'XLMAIN', nil );
    //EXCEL의 CLASSNAME : XLMAIN ;
    //현재 EXCEL이 실행되어있는가 ?

    if  WinHandle <> 0 then  // 이미 excel이 실행되었으면
    begin
      XLApp := GetActiveOLEObject('Excel.Application');
    end else
    begin
        try
            XLApp := CreateOLEObject ( 'Excel.Application') ;
            XLApp.Visible := True ;
        except
            Application.MessageBox ( '엑셀을 열 수 없습니다' + chr(13) +
               '엑셀이 설치되어있는지 확인하십시오' , '알림' , MB_OK ) ;
        end;
    end;

    Try
       SetForegroundWindow( WinHandle );
       XLApp.WorkBooks.Add ;  //엑셀에 workbook을 1개 추가한다.
       sheetcnt := XLApp.workbooks.count ;
       XLApp.Workbooks[sheetcnt].WorkSheets[1].Name := title ;
       Sheet := XLApp.WorkBooks[sheetcnt].WorkSheets[title] ;



       //Title
       i := 1;
       Sheet.Cells[i,7]  := '당직 근무표';

       i := i + 2;
       Sheet.Cells[i,1]  := se_Year.Text + '년' + se_Month.Text + '월';
       Sheet.Cells[i,3]  := '';
       Sheet.Cells[i,12] := '작성자 : ' +  s_UserId + ' ' + s_UserNm;  //최우선 순위자를 책임자로 출력

       i := i + 1;
       //요일보여주기
       for k := i to (i + UserGrid1.RowCount - 2) do
           for j := 0 to UserGrid1.colcount - 1 do
           begin
               Sheet.Cells[k+1,j+1] := UserGrid1.Cells[j,k-i];
           end;

       //타이틀이 안들어간것 작성해줌(특수경우)
       Sheet.Cells[i+1,1]  := '직급 및 성명';
       Sheet.Cells[i+1,2]  := '개인번호';
       Sheet.Cells[i+1,34] := '숙직(D)';
       Sheet.Cells[i+1,35] := '일직(N)';
       Sheet.Cells[i+1,36] := '토요근무(S)';
       Sheet.Cells[i+1,37] := 'TOTAL';
       Sheet.Cells[i+1,38] := '비고';


       i := k;
       //근무내용보여주기
       for k := i to (i + UserGrid2.RowCount - 1) do
       begin
           if Trim(UserGrid2.Cells[0,k - i]) = '' then break;

           for j := 0 to UserGrid2.colcount - 1 do
           begin
               Sheet.Cells[k+1,j+1] := UserGrid2.Cells[j , k - i];

           end;
       end;


       i := k;
       //요약보여주기
       for k := i to (i + UserGrid3.RowCount - 1) do
       begin
           Sheet.Cells[k+1,1] := UserGrid3.Cells[0,k];
           for j := 1 to UserGrid3.colcount - 1 do
           begin
               Sheet.Cells[k+1,j+1] := UserGrid3.Cells[j-1,k-i];
           end;
       end;
    Except
        Exit;
    end;

end;

procedure trans_grid(title :string; UserGrid: TStringGrid);
// EXCEL 데이터를 grid로 보낸다.
var
   WinHandle : Thandle;
   XLApp , Sheet : Variant ;
   j , i , max_i, sheetcnt: Integer ;

begin
     WinHandle := FindWindow( 'XLMAIN', nil );

    if  WinHandle = 0 then  // excel이 실행되지 않았으면
        Application.MessageBox ( '엑셀 자료를 가져올 수 없습니다' + chr(13) +
                  '엑셀이 실행중인지 확인하십시오' , '알림' , MB_OK )
    else
    begin
        try
            XLApp := GetActiveOLEObject('Excel.Application')
        except
            Application.MessageBox ( '엑셀 자료를 가져올 수 없습니다' + chr(13) +
                  '엑셀이 정상적으로 실행중인지 확인하십시오' , '알림' , MB_OK ) ;
        end;
        XLApp.Visible := True ;
    end;
    Try
       sheetcnt := XLApp.workbooks.count ;
       Sheet := XLApp.WorkBooks[sheetcnt].WorkSheets[title] ;

       for i := 0 to UserGrid.RowCount-1 do
        for j := 0 to UserGrid.ColCount-1 do
            UserGrid.Cells[j,i] := '';

       max_i := 0;
       i := 1;

       while CompareStr(Sheet.Cells[i,1],'') <> 0 do
       begin
           if (i > max_i) then
               max_i := i;
           i := i + 1;
       end;

       UserGrid.RowCount := max_i;

       for j := 1 to UserGrid.ColCount do
       begin
           for i := 1 to UserGrid.RowCount do
               if CompareStr(Sheet.Cells[i,j],'') <> 0 then
                   UserGrid.Cells[j-1,i-1] := Sheet.Cells[i,j];
       end;
    Except
        Exit;
    end;

end;

procedure TGA9202S.BitBtn1Click(Sender: TObject);
begin
    trans_excel('당직관리', StringGrid1,StringGrid2,StringGrid3);
end;

procedure TGA9202S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGA9202S.se_MonthChange(Sender: TObject);
begin
  Makeup;  //기본 타이틀 및 당월 일수,요일 출력
end;

Function TGA9202S.StringGrid2_MaxRow_Return(ID : String) : Integer;
var
  nRow,iResult : Integer;
begin
  iResult := -1;
  for nRow := 0 to StringGrid2.RowCount - 1 do
  begin
    if Trim(StringGrid2.Cells[0,nRow]) <> '' then
    begin
      if Trim(StringGrid2.Cells[1,nRow]) <> Trim(ID) then
        iResult := nRow
      else
      begin
        iResult := -99;
        Break;
      end;
    end;
  end;
  if iResult <> -99 then
  begin
    if iResult < 0 then iResult := 0
    else iResult := iResult + 1;
  end;
  Result := iResult;
end;

procedure TGA9202S.Open_GAINSAMT_Procedure(ID,DEPT_CD : String);
var
  nRow,i : Integer;
  sDate : String;
begin
  //Makeup;
  sDate := se_Year.Text;
  if Length(se_Month.Text) = 1 then
    sDate := sDate + '0' + se_Month.Text
  else
    sDate := sDate + se_Month.Text;

  with CDSet1 do
  begin
    Sql.Clear;
    Sql.ADD(' SELECT A.ID, A.NM, CODNAME, CODNAME1 FROM GAINSAMT A,GBSALBCT B, ');
    Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST ');
    Sql.Add(' WHERE CODEGUBN = ''005'') C,');
    Sql.Add('(SELECT CCD,CODNAME CODNAME1 FROM CCCODEST ');
    Sql.Add(' WHERE CODEGUBN = ''007'') D');
//    Sql.Add(' WHERE (RTRIM(LTRIM(A.RET_DTE)) IS NULL OR RTRIM(LTRIM(A.RET_DTE)) = ''20080229'')');
    // 2008-03-05 퇴직일이 2월인 사람도 포함해서 넣을수 있도록 처리 해 놓는다.....임시적용...입력 후 막을것.
    Sql.Add(' WHERE RTRIM(LTRIM(A.RET_DTE)) IS NULL ');
    Sql.Add('   AND A.JOBTYPE_CD = C.CCD ');
    Sql.Add('   AND A.POSRK_CD = D.CCD ');
    Sql.Add('   AND A.ID = B.ID ');
    Sql.Add('   AND A.DEPT_CD <> ''23AO'' ');
    if Trim(ID) <> '' then
    Sql.Add('   AND (A.ID = ''' + Trim(ID) + ''' OR A.NM LIKE ''%' + Trim(ID) + '%'') ');
    if Trim(DEPT_CD) <> '' then
    Sql.Add('   AND A.COST_UNT_CD LIKE ''' + Trim(DEPT_CD) + '%'' ');
    if rg_jobtype.ItemIndex <> 0 then
    begin
      if rg_jobtype.ItemIndex = 2 then
      begin
        Sql.Add('   AND B.JOBTYPE1_CD = ''' + Trim(IntToStr(rg_jobtype.ItemIndex)) + ''' ');
        Sql.Add('   AND B.ID LIKE ''R%'' ');
      end
      else
      begin
        Sql.Add('   AND B.JOBTYPE1_CD = ''' + Trim(IntToStr(rg_jobtype.ItemIndex)) + ''' ');
      end;
    end;
    Sql.Add(' UNION ');
    Sql.Add(' SELECT BB.ID, BB.NM, CC.CODNAME, DD.CODNAME1 FROM GAINSAMT BB, ');
    Sql.Add(' (SELECT A.ID, A.DTE, A.WKAT_CD, B.JOBTYPE1_CD FROM GAAPOINT A, GBSALBCT B ');
    Sql.Add(' WHERE 1=1         ');
    Sql.Add(' AND A.ID = B.ID   ');
    Sql.Add(' AND A.DTE LIKE ''' + sDate + '%'' ');
    Sql.Add(' AND A.CLS_CD = ''51'' ');
    Sql.Add(' AND B.JOBTYPE1_CD = ''2''   ');
    Sql.Add(' AND A.BLN_CD = ''23AO'') AA,    ');
    Sql.Add(' (SELECT CCD,CODNAME FROM CCCODEST     ');
    Sql.Add('  WHERE CODEGUBN = ''005'') CC,        ');
    Sql.Add(' (SELECT CCD,CODNAME CODNAME1 FROM CCCODEST     ');
    Sql.Add('  WHERE CODEGUBN = ''007'') DD         ');
    Sql.Add(' WHERE BB.ID = AA.ID                   ');
    Sql.Add(' AND BB.JOBTYPE_CD = CC.CCD            ');
    Sql.Add(' AND BB.POSRK_CD = DD.CCD              ');
    Sql.Add(' AND AA.WKAT_CD LIKE ''' + Trim(DEPT_CD) + '%'' ');
    if rg_jobtype.ItemIndex <> 0 then
    begin
      if rg_jobtype.ItemIndex = 2 then
      begin
        Sql.Add('   AND AA.JOBTYPE1_CD = ''' + Trim(IntToStr(rg_jobtype.ItemIndex)) + ''' ');
        Sql.Add('   AND AA.ID LIKE ''R%'' ');
      end
      else
      begin
        Sql.Add('   AND AA.JOBTYPE1_CD = ''' + Trim(IntToStr(rg_jobtype.ItemIndex)) + ''' ');
      end;
    end;
    Open;
    if RecordCount > 0 then
    begin
      nRow := 0;
      First;
      While Not Eof do
      begin
          if Trim(ID) <> '' then
          begin
              nRow := StringGrid2_MaxRow_Return(FieldByName('ID').AsString);
              if nRow = -99 then
              begin
                ShowMessage('이미등록된 등록번호입니다');
                exit;
              end;
          end;
          with StringGrid2 do
          begin
           // 2008-04-10 연번 추가(전체 조회시 100 단위까지 나가므로 세자리까지 0 을 붙여준다.)
            Cells[1,nRow] := FieldByName('ID').AsString;

            if (nRow + 1) < 10 then
            begin
                Cells[0,nRow] := '   ' + '00' + intToStr(nRow + 1) + ' | ' + FieldByName('CODNAME').AsString + '/' + FieldByName('CODNAME1').AsString + '/' + FieldByName('NM').AsString;
            end
            else if (nRow + 1) < 100 then
            begin
                Cells[0,nRow] := '   ' + '0' + intToStr(nRow + 1) + ' | ' + FieldByName('CODNAME').AsString + '/' + FieldByName('CODNAME1').AsString + '/' + FieldByName('NM').AsString;
            end
            else
            begin
                Cells[0,nRow] := '   ' + intToStr(nRow + 1) + ' | ' + FieldByName('CODNAME').AsString + '/' + FieldByName('CODNAME1').AsString + '/' + FieldByName('NM').AsString;
            end;

            for i := 2 to ColCount - 1 do
            begin
              Cells[i,nRow] := '';
            end;

          end;
          INC(nRow);
          StringGrid2.RowCount := nRow;
          Next;
      end;
    end;
  end;

end;

procedure TGA9202S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Trim(Edit1.Text) <> '' then
      Open_GAINSAMT_Procedure(Trim(Edit1.Text),'');
    Edit1.Text := '';
  end;
end;

procedure TGA9202S.SButtonIMODEClick(Sender: TObject);
begin
    if SButtonIMODE.Down then
    begin
        DownFlag := 'Down';
        if Speed1.Down then  Click_btn := 'D'
        else if Speed2.Down then  Click_btn := 'N'
        else if Speed3.Down then  Click_btn := 'S'
        else if Speed4.Down then  Click_btn := 'A'
        else if Speed5.Down then  Click_btn := 'B';
    end;
end;

procedure TGA9202S.bbt_findClick(Sender: TObject);
begin
  Makeup;  //기본 타이틀 및 당월 일수,요일 출력
  Get_Nrwst;
end;

procedure TGA9202S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    ColumnComboBox1.ItemIndex := -1;
    ColumnComboBox1.Text := '';
  end;
end;

procedure TGA9202S.bbt_DeleteClick(Sender: TObject);
var
  nRow : Integer;
  YYMM : String;
begin
  if MessageDlg('입력하신 당직 내역을 삭제하시겠습니까? ' + #13#13 +
                '급여관련 당직비 내역도 삭제처리됩니다. ',mtWarning,[MBOK,MBCANCEL],0) = mrCANCEL then exit;

  Try
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GADMCOS.ADOConn;
    Screen.Cursor := crHourGlass;

    Gauge1.Progress := 0;
    Gauge1.Visible := True;
    YYMM := '';
    YYMM := se_Year.Text;
    if se_Month.Value < 10 then
      YYMM := YYMM + '0' + IntToStr(se_Month.Value)
    else
      YYMM := YYMM + IntToStr(se_Month.Value);

    /// 급여 테이블에 정보 저장...
    for nRow := 0 to  StringGrid2.RowCount - 1 do
    begin
      if Trim(StringGrid2.Cells[0,nRow]) <> '' then
      begin
        with AQuery do
        begin
          Sql.Clear;
          Sql.Add('DELETE FROM GADANGPT ');
          Sql.Add('WHERE ID = ''' + Trim(StringGrid2.Cells[1,nRow]) + ''' ');
          Sql.Add('  AND ONWTCH_DTE LIKE ''' + Trim(YYMM) + '%'' ');
          if Trim(cb_deptcd.Text) <> '' then
          Sql.Add('  AND ONWTCH_PLC = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');
          ExecSql;

          Sql.Add('DELETE FROM GBONWATT ');
          Sql.Add('WHERE ID = ''' + Trim(StringGrid2.Cells[1,nRow]) + ''' ');
          Sql.Add('  AND YR_MON LIKE ''' + Trim(YYMM) + ''' ');
          if Trim(cb_deptcd.Text) <> '' then
          Sql.Add('  AND INPUT_DEPT = ''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1] + ''' ');
          ExecSql;
        end;
      end;
    end;
    finally
      AQuery.Close;
      Gauge1.Visible := False;
      AQuery.Free;
    end;
    bbt_findClick(nil);
end;

procedure TGA9202S.ColumnComboBox1Change(Sender: TObject);
begin
  if Trim(ColumnComboBox1.Text) <> '' then
  begin
    bbt_findClick(NIL);
  end;
end;

procedure TGA9202S.RadioGroup2Click(Sender: TObject);
begin
  if RadioGroup2.ItemIndex = 0 then
  begin
    Edit1.Color := ClWhite;
    Edit1.Enabled := True;
    ColumnComboBox1.Color := clBtnFace;
    ColumnComboBox1.Enabled  := False;
    ColumnComboBox1.ItemIndex := -1;
  end
  else
  begin
    ColumnComboBox1.Enabled  := True;
    Edit1.Color := clBtnFace;
    ColumnComboBox1.Color := ClWhite;
    Edit1.Text := '';
    Edit1.Enabled := False;
  end;
end;

procedure TGA9202S.rg_jobtypeClick(Sender: TObject);
begin
  ColumnComboBox1Change(NIL);
end;

procedure TGA9202S.bbt_PreviewClick(Sender: TObject);
var
   i, j: Integer;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GA9202_1R := TGA9202_1R.create(Application);
      GA9202_1R.QuickRep1.PreviewInitialState := wsMaximized;

      for i := st_Approval.Count - 1 downto 0 do
      begin
         if i = st_Approval.Count - 1 then
            GA9202_1R.QRlbl_5.Caption := st_Approval[i]
         else if i = st_Approval.Count - 2 then
            GA9202_1R.QRlbl_4.Caption := st_Approval[i]
         else if i = st_Approval.Count - 3 then
            GA9202_1R.QRlbl_3.Caption := st_Approval[i]
         else if i = st_Approval.Count - 4 then
            GA9202_1R.QRlbl_2.Caption := st_Approval[i]
         else if i = st_Approval.Count - 5 then
            GA9202_1R.QRlbl_1.Caption := st_Approval[i];
      end;

      if st_Approval.Count <> 5 then
      begin
         if st_Approval.Count = 4 then
         begin
            GA9202_1R.QRShp_1.Width := 0;
            GA9202_1R.QRlbl_1.Caption := '';
            GA9202_1R.QRlbl_1.Width := 0;
            GA9202_1R.QRLbl_6.Left := GA9202_1R.QRLbl_6.Left + 60;
            GA9202_1R.QRShp_6.Left := GA9202_1R.QRShp_6.Left + 60;
            GA9202_1R.QRShp_7.Left := GA9202_1R.QRShp_7.Left + 60;
            GA9202_1R.QRShp_7.Width := GA9202_1R.QRShp_7.Width - 60;
         end
         else if st_Approval.Count = 3 then
         begin
            GA9202_1R.QRShp_1.Width := 0;
            GA9202_1R.QRlbl_1.Caption := '';
            GA9202_1R.QRlbl_1.Width := 0;
            GA9202_1R.QRShp_2.Width := 0;
            GA9202_1R.QRlbl_2.Caption := '';
            GA9202_1R.QRlbl_2.Width := 0;

            GA9202_1R.QRLbl_6.Left := GA9202_1R.QRLbl_6.Left + 120;
            GA9202_1R.QRShp_6.Left := GA9202_1R.QRShp_6.Left + 120;
            GA9202_1R.QRShp_7.Left := GA9202_1R.QRShp_7.Left + 120;
            GA9202_1R.QRShp_7.Width := GA9202_1R.QRShp_7.Width - 120;
         end
         else if st_Approval.Count = 2 then
         begin
            GA9202_1R.QRShp_1.Width := 0;
            GA9202_1R.QRlbl_1.Caption := '';
            GA9202_1R.QRlbl_1.Width := 0;
            GA9202_1R.QRShp_2.Width := 0;
            GA9202_1R.QRlbl_2.Caption := '';
            GA9202_1R.QRlbl_2.Width := 0;
            GA9202_1R.QRShp_3.Width := 0;
            GA9202_1R.QRlbl_3.Caption := '';
            GA9202_1R.QRlbl_3.Width := 0;

            GA9202_1R.QRLbl_6.Left := GA9202_1R.QRLbl_6.Left + 180;
            GA9202_1R.QRShp_6.Left := GA9202_1R.QRShp_6.Left + 180;
            GA9202_1R.QRShp_7.Left := GA9202_1R.QRShp_7.Left + 180;
            GA9202_1R.QRShp_7.Width := GA9202_1R.QRShp_7.Width - 180;
         end;
      end;

      GA9202_1R.day1.Caption := StringGrid1.Cells[2,0];
      GA9202_1R.day2.Caption := StringGrid1.Cells[3,0];
      GA9202_1R.day3.Caption := StringGrid1.Cells[4,0];
      GA9202_1R.day4.Caption := StringGrid1.Cells[5,0];
      GA9202_1R.day5.Caption := StringGrid1.Cells[6,0];
      GA9202_1R.day6.Caption := StringGrid1.Cells[7,0];
      GA9202_1R.day7.Caption := StringGrid1.Cells[8,0];
      GA9202_1R.day8.Caption := StringGrid1.Cells[9,0];
      GA9202_1R.day9.Caption := StringGrid1.Cells[10,0];
      GA9202_1R.day10.Caption := StringGrid1.Cells[11,0];
      GA9202_1R.day11.Caption := StringGrid1.Cells[12,0];
      GA9202_1R.day12.Caption := StringGrid1.Cells[13,0];
      GA9202_1R.day13.Caption := StringGrid1.Cells[14,0];
      GA9202_1R.day14.Caption := StringGrid1.Cells[15,0];
      GA9202_1R.day15.Caption := StringGrid1.Cells[16,0];
      GA9202_1R.day16.Caption := StringGrid1.Cells[17,0];
      GA9202_1R.day17.Caption := StringGrid1.Cells[18,0];
      GA9202_1R.day18.Caption := StringGrid1.Cells[19,0];
      GA9202_1R.day19.Caption := StringGrid1.Cells[20,0];
      GA9202_1R.day20.Caption := StringGrid1.Cells[21,0];
      GA9202_1R.day21.Caption := StringGrid1.Cells[22,0];
      GA9202_1R.day22.Caption := StringGrid1.Cells[23,0];
      GA9202_1R.day23.Caption := StringGrid1.Cells[24,0];
      GA9202_1R.day24.Caption := StringGrid1.Cells[25,0];
      GA9202_1R.day25.Caption := StringGrid1.Cells[26,0];
      GA9202_1R.day26.Caption := StringGrid1.Cells[27,0];
      GA9202_1R.day27.Caption := StringGrid1.Cells[28,0];
      GA9202_1R.day28.Caption := StringGrid1.Cells[29,0];
      GA9202_1R.day29.Caption := StringGrid1.Cells[30,0];
      GA9202_1R.day30.Caption := StringGrid1.Cells[31,0];
      GA9202_1R.day31.Caption := StringGrid1.Cells[32,0];

      GA9202_1R.week1.Caption := StringGrid1.Cells[2,1];
      GA9202_1R.week2.Caption := StringGrid1.Cells[3,1];
      GA9202_1R.week3.Caption := StringGrid1.Cells[4,1];
      GA9202_1R.week4.Caption := StringGrid1.Cells[5,1];
      GA9202_1R.week5.Caption := StringGrid1.Cells[6,1];
      GA9202_1R.week6.Caption := StringGrid1.Cells[7,1];
      GA9202_1R.week7.Caption := StringGrid1.Cells[8,1];
      GA9202_1R.week8.Caption := StringGrid1.Cells[9,1];
      GA9202_1R.week9.Caption := StringGrid1.Cells[10,1];
      GA9202_1R.week10.Caption := StringGrid1.Cells[11,1];
      GA9202_1R.week11.Caption := StringGrid1.Cells[12,1];
      GA9202_1R.week12.Caption := StringGrid1.Cells[13,1];
      GA9202_1R.week13.Caption := StringGrid1.Cells[14,1];
      GA9202_1R.week14.Caption := StringGrid1.Cells[15,1];
      GA9202_1R.week15.Caption := StringGrid1.Cells[16,1];
      GA9202_1R.week16.Caption := StringGrid1.Cells[17,1];
      GA9202_1R.week17.Caption := StringGrid1.Cells[18,1];
      GA9202_1R.week18.Caption := StringGrid1.Cells[19,1];
      GA9202_1R.week19.Caption := StringGrid1.Cells[20,1];
      GA9202_1R.week20.Caption := StringGrid1.Cells[21,1];
      GA9202_1R.week21.Caption := StringGrid1.Cells[22,1];
      GA9202_1R.week22.Caption := StringGrid1.Cells[23,1];
      GA9202_1R.week23.Caption := StringGrid1.Cells[24,1];
      GA9202_1R.week24.Caption := StringGrid1.Cells[25,1];
      GA9202_1R.week25.Caption := StringGrid1.Cells[26,1];
      GA9202_1R.week26.Caption := StringGrid1.Cells[27,1];
      GA9202_1R.week27.Caption := StringGrid1.Cells[28,1];
      GA9202_1R.week28.Caption := StringGrid1.Cells[29,1];
      GA9202_1R.week29.Caption := StringGrid1.Cells[30,1];
      GA9202_1R.week30.Caption := StringGrid1.Cells[31,1];
      GA9202_1R.week31.Caption := StringGrid1.Cells[32,1];

      GA9202_1R.QRlbl_dept.Caption := ColumnComboBox1.ColumnItems[ColumnComboBox1.ItemIndex,0];
      GA9202_1R.QRLabel24.Caption := se_Year.Text + ' ' + '년 ';
      GA9202_1R.QRLabel28.Caption := se_Month.Text + ' ' + '월';


      if (Sender as TBitBtn).Tag = 1 then
      begin
         Screen.Cursor := crDefault; //모래시계끝
         GA9202_1R.QuickRep1.Preview;
         GA9202_1R.Close;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
         GA9202_1R.QuickRep1.Print;
         GA9202_1R.Close;
      end;


   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA9202S.StringGrid2Click(Sender: TObject);
//procedure TGA9202S.StringGrid2SelectCell(Sender: TObject; Col,
//  Row: Integer; var CanSelect: Boolean);
begin
         //근무자가 없는 라인은 입력모드가 되지 않도록
    if ((StringGrid2.Cells[0,StringGrid2.Row] = '') or (StringGrid1.Cells[StringGrid2.Col,0] = '')) then exit;
    StringGrid2.Cells[StringGrid2.Col, StringGrid2.Row] := Click_btn;
    Get_sum(StringGrid2.Col, StringGrid2.Row);
end;

end.





