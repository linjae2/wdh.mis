// 프로그램명 : 생일자현황(GA1400S)
unit GA1400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, DBCtrls, ComCtrls, Grids, DBGridEH, Db,
  DBGrids, ADODB,ComObj,Variants;

type
  TGA1400S = class(TForm)
    GroupBox1: TGroupBox;
    rg_1: TRadioGroup;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    Panel14: TPanel;
    pl_Wait: TPanel;
    Label10: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    cbb_Dept: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    DTP_from: TDateTimePicker;
    DTP_to: TDateTimePicker;
    lbx_Report: TListBox;
    PBar1: TProgressBar;
    stic_Text: TStaticText;
    Pnl_Progress: TPanel;
    rg_2: TRadioGroup;
    DBNavigator1: TDBNavigator;
    CDSet1: TADOQuery;
    CDSet1NM: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1Ca_BrthDate: TStringField;
    CDSetTemp: TADOQuery;
    CDSetTempNM: TStringField;
    CDSetTempLu_JOBTYPE_CD: TStringField;
    CDSetTempLu_POSRK_CD: TStringField;
    CDSetTempLu_DEPT_CD: TStringField;
    CDSetTempIN_DTE: TStringField;
    CDSetTempBRTH: TStringField;
    CDSetTempINTEL: TStringField;
    CDSetTempLu_JOB_CD: TStringField;
    CDSetTempJOB_CD: TStringField;
    CDSetTempBRTH_CLS: TStringField;
    CDSetTempID: TStringField;
    CDSetTempJOBTYPE_CD: TStringField;
    CDSetTempPOSRK_CD: TStringField;
    CDSetTempDEPT_CD: TStringField;
    CDSetReport: TADOQuery;
    CDSetReportNM: TStringField;
    CDSetReportLu_JOBTYPE_CD: TStringField;
    CDSetReportLu_POSRK_CD: TStringField;
    CDSetReportLu_DEPT_CD: TStringField;
    CDSetReportIN_DTE: TStringField;
    CDSetReportBRTH: TStringField;
    CDSetReportINTEL: TStringField;
    CDSetReportLu_JOB_CD: TStringField;
    CDSetReportJOB_CD: TStringField;
    CDSetReportBRTH_CLS: TStringField;
    CDSetReportID: TStringField;
    CDSetReportJOBTYPE_CD: TStringField;
    CDSetReportPOSRK_CD: TStringField;
    CDSetReportDEPT_CD: TStringField;
    CDSetReportCa_BrthDate: TStringField;
    CDSetReportCa_Brth_Cls: TStringField;
    CDSetReportCa_NO: TIntegerField;
    CDSet4: TADOQuery;
    CDSet4ID: TStringField;
    CDSet4SDTE: TStringField;
    CDSet4EDTE: TStringField;
    CDSet4CLS_CD: TStringField;
    CDSet4RSN_CD: TStringField;
    CDSet4Lu_CLS_CD: TStringField;
    CDSet3: TADOQuery;
    CDSet3ID: TStringField;
    CDSet3SSN: TStringField;
    CDSet3FAMLY_NM: TStringField;
    CDSet3JOB_CD: TStringField;
    CDSet3FAMLY_CD: TStringField;
    CDSet3Lu_JOB_CD: TStringField;
    CDSet3Lu_FAMLY_CD: TStringField;
    CDSet3Ca_Nai: TIntegerField;
    Panel2: TPanel;
    bbt_print: TBitBtn;
    bbt_print_s: TBitBtn;
    bbt_Preview: TBitBtn;
    BitBtn1: TBitBtn;
    Memo1: TMemo;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    function NumStr(A,Num : integer) : String;
    function Solar2Lunar(SDate : string) : string;
    function Lunar2Solar(LDate : string; LLeap : byte) : string;
    procedure bbt_findClick(Sender: TObject);
    procedure DTP_toExit(Sender: TObject);
    procedure DTP_fromExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_print_sClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptChange(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSetReportCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGridEH1DblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    st_DeptCd : TStringList;
    solYear  : Word;
    solMonth : Word;
    solDay   : Word;
    lunYear  : Word;
    lunMonth : Word;
    lunDay   : Word;
    isLeap   : Boolean;

    sBRANCHCD : array[1..9] of String;
    sBRANCHNM : array[1..9] of String;
    arrID : array[1..1000] of String[7];
    gb_DeptCD : String;
    gb_Index : Integer;
    procedure Lunar2Solar2;
    { Private declarations }
  public
    sSYS_Y 	  : String;
    sNew_Date : String;
    sCHK		  : String;
    { Public declarations }
  end;
const
  kk : array [0..162, 0..12] of char
       =('1212122322121', // 1881
         '1212121221220',
         '1121121222120',
         '2112132122122',
         '2112112121220',
         '2121211212120',
         '2212321121212',
         '2122121121210',
         '2122121212120',
         '1232122121212',

         '1212121221220', // 1891
         '1121123221222',
         '1121121212220',
         '1212112121220',
         '2121231212121',
         '2221211212120',
         '1221212121210',
         '2123221212121',
         '2121212212120',
         '1211212232212',

         '1211212122210', // 1901
         '2121121212220',
         '1212132112212',
         '2212112112210',
         '2212211212120',
         '1221412121212',
         '1212122121210',
         '2112212122120',
         '1231212122212',
         '1211212122210',

         '2121123122122', // 1911
         '2121121122120',
         '2212112112120',
         '2212231212112',
         '2122121212120',
         '1212122121210',
         '2132122122121',
         '2112121222120',
         '1211212322122',
         '1211211221220',

         '2121121121220', // 1921
         '2122132112122',
         '1221212121120',
         '2121221212110',
         '2122321221212',
         '1121212212210',
         '2112121221220',
         '1231211221222',
         '1211211212220',
         '1221123121221',

         '2221121121210', // 1931
         '2221212112120',
         '1221241212112',
         '1212212212120',
         '1121212212210',
         '2114121212221',
         '2112112122210',
         '2211211412212',
         '2211211212120',
         '2212121121210',

         '2212214112121', // 1941
         '2122122121120',
         '1212122122120',
         '1121412122122',
         '1121121222120',
         '2112112122120',
         '2231211212122',
         '2121211212120',
         '2212121321212',
         '2122121121210',

         '2122121212120', //1951
         '1212142121212',
         '1211221221220',
         '1121121221220',
         '2114112121222',
         '1212112121220',
         '2121211232122',
         '1221211212120',
         '1221212121210',
         '2121223212121',

         '2121212212120', // 1961
         '1211212212210',
         '2121321212221',
         '2121121212220',
         '1212112112210',
         '2223211211221',
         '2212211212120',
         '1221212321212',
         '1212122121210',
         '2112212122120',

         '1211232122212', // 1971
         '1211212122210',
         '2121121122210',
         '2212312112212',
         '2212112112120',
         '2212121232112',
         '2122121212110',
         '2212122121210',
         '2112124122121',
         '2112121221220',

         '1211211221220', // 1981
         '2121321122122',
         '2121121121220',
         '2122112112322',
         '1221212112120',
         '1221221212110',
         '2122123221212',
         '1121212212210',
         '2112121221220',
         '1211231212222',

         '1211211212220', // 1991
         '1221121121220',
         '1223212112121',
         '2221212112120',
         '1221221232112',
         '1212212122120',
         '1121212212210',
         '2112132212221',
         '2112112122210',
         '2211211212210',

         '2221321121212', //2001
         '2212121121210',
         '2212212112120',
         '1232212121212',
         '1212122122110',
         '2121212322122',
         '1121121222120',
         '2112112122120',
         '2211231212122',
         '2121211212120',

         '2122121121210', // 2011
         '2124212112121',
         '2122121212120',
         '1212121223212',
         '1211212221220',
         '1121121221220',
         '2112132121222',
         '1212112121220',
         '2121211212120',
         '2122321121212',

         '1221212121210', // 2021
         '2121221212120',
         '1232121221212',
         '1211212212210',
         '2121123212221',
         '2121121212220',
         '1212112112220',
         '1221231211221',
         '2212211211220',
         '1212212121210',

         '2123212212121', // 2031
         '2112122122120',
         '1211212322212',
         '1211212122210',
         '2121121122120',
         '2212114112122',
         '2212112112120',
         '2212121211210',
         '2212232121211',
         '2122122121210',

         '2112122122120', // 2041
         '1231212122212',
         '1211211221220');

  dt : array [0..162] of Integer
      =(384, 355, 354, 384, 354, 354, 384, 354, 355, 384,
        355, 384, 354, 354, 383, 355, 354, 384, 355, 384,
        354, 355, 383, 354, 355, 384, 354, 355, 384, 354,
        384, 354, 354, 384, 355, 354, 384, 355, 384, 354,
        354, 384, 354, 354, 385, 354, 355, 384, 354, 383,
        354, 355, 384, 355, 354, 384, 354, 384, 354, 354,
        384, 355, 355, 384, 354, 354, 384, 354, 384, 354,
        355, 384, 355, 354, 384, 354, 384, 354, 354, 384,
        355, 354, 384, 355, 353, 384, 355, 384, 354, 355,
        384, 354, 354, 384, 354, 384, 354, 355, 384, 355,
        354, 384, 354, 384, 354, 354, 385, 354, 355, 384,
        354, 354, 383, 355, 384, 355, 354, 384, 354, 354,
        384, 354, 355, 384, 354, 384, 354, 354, 384, 354,
        354, 384, 355, 384, 355, 354, 384, 354, 354, 384,
        354, 355, 384, 354, 384, 355, 354, 383, 355, 354,
        384, 355, 384, 354, 354, 384, 354, 354, 384, 355,
        355, 384, 354);

  m : array[0..11] of byte = (31,28,31,30,31,30,31,31,30,31,30,31);


var
  GA1400S: TGA1400S;
  sDateFrom_save, sDateTo_save : String;
  sDate : String; //청가사유 조회시 필요한 6개월전의 날짜

  function formatSpace(i:Integer):String;
  function formatSpaceDept(s:String):String;

implementation

uses
    GA1000T, GA8780B    , GA8781B, GA8782B,
    GADMCOT, SolarLunar , mUtils ;

{$R *.DFM}


function TGA1400S.NumStr(A,Num : integer) : String;
var S : string;
begin
  if a>2 then
  begin
    ShowMessage('System 에러 발생 (NumStr) 문의要');
    Abort;
  end;
  str(Num:a, S);
  Case a of
    2 : if S[1]=' ' then S:='0'+S[2];
  end;
  NumStr := S;
end;

{ 양력 일자를 음력 일자로 변환 }
function TGA1400S.Solar2Lunar(SDate : string) : string;
var
  syear, smonth, sday,
  lyear, lmonth, lday,
  m1, m2, i, j, i1, j1, jcount, ll, w, m0, td, td0, td1, td2, k11 : integer;
  dt : array [0..162] of integer;
begin
   sYear  := StrToInt(Copy(SDate,1,4));
   sMonth := StrToInt(Copy(SDate,5,2));
   sDay   := StrToInt(Copy(SDate,7,2));

   for i := 0 to 162 do begin
     dt[i] := 0;
   for j :=0 to 11 do
     Case kk[i][j] of
         '1','3' : dt[i] := dt[i] + 29;
         '2','4' : dt[i] := dt[i] + 30;
     end;
     Case kk[i][12] of
     '1','3' : dt[i] := dt[i] + 29;
     '2','4' : dt[i] := dt[i] + 30;
     end;
   end;
    // 1. 1. 1. - 1910. 2. 10.
    td1 := 1880*365 + Trunc(1880/4) - Trunc(1880/100) + Trunc(1880/400) + 30;

    k11 := (syear-1);
    td2 := k11*365 + Trunc(k11/4) - Trunc(k11/100) + Trunc(k11/400);

    m[1] := 28;
    if ((sYear mod 4=0) and not (sYear mod 100=0)) or
       (sYear mod 400=0) then
       m[1] := 29;
    for i := 0 to sMonth-2 do
      td2 := td2 + m[i];
      td2 := td2 + sDay;

    // 1881. 1. 30. - syear. smonth. sday.
    td := td2 - td1 + 1;

    // Lunar Year Caculation
    td0 := dt[0];
    for i := 0 to 162 do begin
      if td <= td0 then break;
      td0 := td0 + dt[i+1];
    end;

    lyear := i + 1881; // Calculated Lunar Year

    // Lunar Month Calculation
    td0 := td0 - dt[i];
    td := td - td0;
    if kk[i][12]<>'0' then jcount := 13
    else jcount := 12;
    m2 := 0;
    for j := 0 to jcount-1 do begin
      if kk[i][j] <= '2' then begin
        inc(m2);
        m1 := StrToInt(kk[i][j]) + 28;
      end else
        m1 := StrToInt(kk[i][j]) + 26;
      if td <= m1 then break;
        td := td - m1;
    end;
    m0 := j;
    lmonth := m2; // Calculated Lunar Month

    lday := td; // Calculated Lunar Day

    w := td2 mod 7; // Week of Day

    i := (td2+4) mod 10;
    j := (td2+2) mod 12;
    i1 := (lyear + 6) mod 10; // 육
    j1 := (lyear + 8) mod 12; // 갑

    if (kk[lyear-1881][12]<>'0') and
       (kk[lyear-1881][m0] >'2') then; // 윤년
    Solar2Lunar := IntToStr(lYear)+NumStr(2,lMonth)+NumStr(2,lDay);
end;

// 음력 일자를 양력 일자로 변환 string형식 YYYYMMDD LLeap=0정상,=1윤달
function TGA1400S.Lunar2Solar(LDate : string; LLeap : byte) : string;
var
  syear, smonth,sday,lyear, lmonth, lday,m1,m2,n2,i,j,i1,j1,jcount,
  ll,w,r,m0,y,k1,k2,td,td0,td1,td2,k11 : integer;
  dt : array [0..162] of integer;
begin
  lYear  := StrToInt(Copy(lDate,1,4));
  lMonth := StrToInt(Copy(lDate,5,2));
  lDay   := StrToInt(Copy(lDate,7,2));

  m1 := -1;
  td := 0;

  if lYear<>1881 then begin
    m1 := lYear - 1882;
  for i := 0 to m1 do begin
    for j := 0 to 12 do td := td + StrToInt(kk[i][j]);
      if kk[i][12]='0' then td := td + 336
        else td := td + 362;
    end;
  end;

  Inc(m1);
  n2 := lmonth-1;
  m2 := -1;

  r := 2;
  repeat
    Inc(m2);
    if kk[m1][m2]>'2' then begin
      td := td + 26 + StrToInt(kk[m1][m2]);
      Inc(n2);
    end
    else
    if (m2=n2) then
      break
    else
      td := td + 28 + StrToInt(kk[m1][m2]);
  until r=1;

  if (LLeap<>0) then td := td + 28 + StrToInt(kk[m1][m2]);
  td := td + lday + 29;
  m1 := 1880;

  r := 2;
  repeat
    inc(m1);
    m2 := 365;
    if ((m1 mod 4=0) and not (m1 mod 100=0)) or
      (m1 mod 400=0) then m2 := 366;
    if (td < m2) then break;
    td := td - m2;
  until r=1;

  syear := m1;
  m[1] := m2 - 337;
  m1 := 0;

  r := 2;
  repeat
    Inc(m1);
    if (td <= m[m1-1]) then break;
        td := td - m[m1-1];
  until r=1;

  smonth := m1;
  sday := td;

  y := sYear - 1;

  td := (y*365) + Trunc(y/4) - Trunc(y/100) + Trunc(y/400);

  m[1] := 28;
  if ((sYear mod 4=0) and not (sYear mod 100=0)) or
      (sYear mod 400=0) then m[1] := 29;

  for i:=0 to smonth-2 do td := td + m[i];

  td := td + sday;

  w := (td mod 7);

  i  := (td mod 10);
  i  := (i+4) mod 10;
  j  := (td mod 12);
  j  := (j+2) mod 12;
  k1 := (lyear + 6) mod 10; // 육
  k2 := (lyear + 8) mod 12; // 갑

  Lunar2Solar := IntToStr(sYear)+NumStr(2,sMonth)+NumStr(2,sDay);
end;

procedure TGA1400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA1400S := nil;
   Action  := caFree;
end;

procedure TGA1400S.bbt_closeClick(Sender: TObject);
begin
   GA1400S.Close;
   GA1400S.Free;
end;

procedure TGA1400S.FormShow(Sender: TObject);
var
  dDate : TDate;
begin
   st_DeptCd := TStringList.Create;
   sBRANCHCD[1] := 'CLS';
   sBRANCHCD[2] := 'DEH';
   sBRANCHCD[3] := 'CHH';
   sBRANCHCD[4] := 'ADS';
   sBRANCHCD[5] := 'HIS';
   sBRANCHCD[6] := 'NU';
   sBRANCHCD[7] := 'CRI';
   sBRANCHCD[8] := 'BOH';
   sBRANCHCD[9] := 'RTO';

   sBRANCHNM[1] := '진료부문';
   sBRANCHNM[2] := '치과진료부문';
   sBRANCHNM[3] := '소아진료부문';
   sBRANCHNM[4] := '행정처';
   sBRANCHNM[5] := '의료정보실';
   sBRANCHNM[6] := '간호부';
   sBRANCHNM[7] := '임상의학';
   sBRANCHNM[8] := '보라매';
   sBRANCHNM[9] := '교육연구부';

   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;

   dDate := StrToDate(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                      +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                      +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value);

   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   With GADMCOS.CDSet099 do
   begin
     First;
     While Not Eof do
     begin
       cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
       st_DeptCd.Add(FieldByName('CCD').AsString);
       Next;
     end;
   end;

   DTP_from.Date := dDate;
   DTP_to.Date := dDate + 7;
   sDate := DateToStr2( dDate - 180 );
end;

procedure TGA1400S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('데이터가 없습니다.');
      Exit;
   end;

   Screen.Cursor := crHourGlass ;//모래시계시작
   if rg_2.ItemIndex <> 9 then
   begin
     GA8780R := TGA8780R.create(Application);

      if (rg_1.ItemIndex = 0) and (rg_2.ItemIndex = 0) then
        //보직자와 전체를 선택했을 경우
      begin
        GA8780R.QRLabel_Kind.Caption := '전체';
        GA8780R.QRLabel_SubJect.Caption := '보직자 생일현황';
      end
      else if (rg_1.ItemIndex = 1) and (rg_2.ItemIndex = 0) then
        //4급이하와 전체를 선택했을 경우
      begin
        GA8780R.QRLabel_Kind.Caption := '전체';
        GA8780R.QRLabel_SubJect.Caption := '4급이하 생일현황';
      end
      else if (rg_1.ItemIndex = 0) and
              ((rg_2.ItemIndex = 1) or (rg_2.ItemIndex = 2) or (rg_2.ItemIndex = 3)
               or (rg_2.ItemIndex = 4) or (rg_2.ItemIndex = 5) or (rg_2.ItemIndex = 6)
               or (rg_2.ItemIndex = 7) or (rg_2.ItemIndex = 8) or (rg_2.ItemIndex = 9)) then
        //보직자와 부문별을 선택했을 경우
      begin
        GA8780R.QRLabel_Kind.Caption := sBRANCHNM[rg_2.ItemIndex];
        GA8780R.QRLabel_SubJect.Caption := '보직자 생일현황';
      end
      else if  (rg_1.ItemIndex = 1) and
              ((rg_2.ItemIndex = 1) or (rg_2.ItemIndex = 2) or (rg_2.ItemIndex = 3)
               or (rg_2.ItemIndex = 4) or (rg_2.ItemIndex = 5) or (rg_2.ItemIndex = 6)
               or (rg_2.ItemIndex = 7) or (rg_2.ItemIndex = 8) or (rg_2.ItemIndex = 9)) then
        //4급이하와 부문별을 선택했을 경우
      begin
        GA8780R.QRLabel_Kind.Caption := sBRANCHNM[rg_2.ItemIndex];
        GA8780R.QRLabel_SubJect.Caption := '4급이하 생일현황';
      end;


     GA8780R.QRLbl_from_date.Caption := sDateFrom_Save;
     GA8780R.QRLbl_to_date.Caption := sDateTo_Save;
     GA8780R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;


     if (Sender as TBitBtn).Tag = 1 then
     begin
       Screen.Cursor := crDefault ;//모래시계끝
       GA8780R.QuickRep1.preview;
     end
     else
       GA8780R.QuickRep1.Print;

    GA8780R.Free;
   end
   else
   begin
     GA8782R := TGA8782R.create(Application);

      if (rg_1.ItemIndex = 0) and (rg_2.ItemIndex = 0) then
        //보직자와 전체를 선택했을 경우
      begin
        GA8782R.QRLabel_SubJect.Caption := '보직자 생일현황';
      end
      else if (rg_1.ItemIndex = 1) and (rg_2.ItemIndex = 0) then
        //4급이하와 전체를 선택했을 경우
      begin
        GA8782R.QRLabel_SubJect.Caption := '4급이하 생일현황';
      end
      else if  (rg_1.ItemIndex = 0) and
              ((rg_2.ItemIndex = 1) or (rg_2.ItemIndex = 2) or (rg_2.ItemIndex = 3)
               or (rg_2.ItemIndex = 4) or (rg_2.ItemIndex = 5) or (rg_2.ItemIndex = 6)
               or (rg_2.ItemIndex = 7) or (rg_2.ItemIndex = 8) or (rg_2.ItemIndex = 9)) then
        //보직자와 부문별을 선택했을 경우
      begin
        GA8782R.QRLabel_SubJect.Caption := '보직자 생일현황';
      end
      else if (rg_1.ItemIndex = 1) and
              ((rg_2.ItemIndex = 1) or (rg_2.ItemIndex = 2) or (rg_2.ItemIndex = 3)
               or (rg_2.ItemIndex = 4) or (rg_2.ItemIndex = 5) or (rg_2.ItemIndex = 6)
               or (rg_2.ItemIndex = 7) or (rg_2.ItemIndex = 8) or (rg_2.ItemIndex = 9)) then
        //4급이하와 부문별을 선택했을 경우
      begin
        GA8782R.QRLabel_SubJect.Caption := '4급이하 생일현황';
      end;


     GA8782R.QRLbl_from_date.Caption := sDateFrom_Save;
     GA8782R.QRLbl_to_date.Caption := sDateTo_Save;
     GA8782R.QRLabelDate.Caption  := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;


     if (Sender as TBitBtn).Tag = 1 then
     begin
       Screen.Cursor := crDefault ;
       GA8782R.QuickRep1.preview;
     end
     else
       GA8782R.QuickRep1.Print;

     GA8782R.Free;
   end;
end;

procedure TGA1400S.bbt_findClick(Sender: TObject);
var
  sDateFrom_Sun, sDateTo_Sun,sDateFrom_Moon, sDateTo_Moon : String;
  sDateFrom_Sun2, sDateTo_Sun2,sDateFrom_Moon2, sDateTo_Moon2 : String;
  Cnt,i : Integer;
  sString : String;
begin
  //먼저 양력을 음력으로 바꾼다.

  gb_DeptCD := '';
  gb_Index := 1;

  sDateFrom_Sun  := DateToStr2(DTP_from.Date);
  sDateTo_Sun    := DateToStr2(DTP_to.Date);
  sDateFrom_Save := DateToStr(DTP_from.Date); //report에 찍어줄 기간이 변경될경우를
  sDateTo_Save   := DateToStr(DTP_to.Date);   //대비하여 조회한 날짜를 저장함.

  sDateFrom_Moon := Copy(Solar2Lunar(sDateFrom_Sun),5,4);
  sDateTo_Moon   := Copy(Solar2Lunar(sDateTo_Sun),5,4);

   //수정요함
   //해당해의 음력설을 찾는다
      DecodeDate(StrToDate2(Copy(sDateFrom_Sun,1,4)+'0101'),lunYear,lunMonth,lunDay);
      Lunar2Solar2;
      sNew_Date :=  Copy(DateToStr2(EncodeDate(solYear,solMonth,solDay)),5,4);

   if sDateFrom_Sun < sNew_Date then
   begin
     //설이전일때
     sSYS_Y := IntToStr(StrToInt(Copy(sDateFrom_Sun,1,4))-1);
   end
   else
   begin
     //설이후일때
     sSYS_Y := Copy(sDateFrom_Sun,1,4);
   end;

  //해가 넘어갔을때(음력)
  if Copy(Solar2Lunar(sDateFrom_Sun),1,4) <>  Copy(Solar2Lunar(sDateTo_Sun),1,4) then
  begin
     sCHK := '해넘어감';
     sDateFrom_Moon2 := '0101';
     sDateTo_Moon2   := sDateTo_Moon;
     sDateFrom_Moon  := sDateFrom_Moon;
     sDateTo_Moon    := '1229';
  end
  else
  begin
     sDateFrom_Moon2 := sDateFrom_Moon;
     sDateTo_Moon2   := sDateTo_Moon;
  end;

  sDateFrom_Sun := Copy(DateToStr2(DTP_from.Date),5,4);
  sDateTo_Sun   := Copy(DateToStr2(DTP_to.Date),5,4);

  try
    pl_Wait.Visible := True;
    sysDelay(1);

    for i := 1 to 1000 do
      arrID[i] := '';

    lbx_Report.Clear;
    Cnt := 1;
    CDSetTemp.Active := False;

    Screen.Cursor := crHourGlass;
    CDSet1.Active := False;

    CDSetReport.Active := False;

    //년말~년초일 경우에 대비해서 데이터를 축적할 수있도록 데이터 셋에
    //년말 데이터를 저장하고 년초데이터를 append할 수있도록 준비함.
    if (sDateFrom_Sun < sDateTo_Sun) and (sDateFrom_Moon <= sDateTo_Moon) then
    begin
        CDSet1.Close;
        CDSet1.SQL.Clear;
        CDSet1.SQL.ADD( ' SELECT                     ' );
        CDSet1.SQL.ADD( '    A.ID		      ID,	       ' ); //*개인번호*/
        CDSet1.SQL.ADD( '    A.NM		      NM,		     ' ); //*성명*/
        CDSet1.SQL.ADD( '    A.BRTH		    BRTH,		   ' ); //*생년월일*/
        CDSet1.SQL.ADD( '    A.BRTH_CLS	  BRTH_CLS,  ' ); //*음양*/
        CDSet1.SQL.ADD( '    A.JOBTYPE_CD  JOBTYPE_CD,');  //*현재직종코드*/
        CDSet1.SQL.ADD( '    A.POSRK_CD	  POSRK_CD,	 ' ); //*현재직급코드*/
        CDSet1.SQL.ADD( '    A.JOB_CD	    JOB_CD,	   ' ); //*현재직무코드*/
        CDSet1.SQL.ADD( '    A.IN_DTE	    IN_DTE,	   ' ); //*입사일자*/
        CDSet1.SQL.ADD( '    A.DEPT_CD	    DEPT_CD,	 ');  //*부서코드*/
        CDSet1.SQL.ADD( '    A.INTEL		    INTEL      ');
        CDSet1.SQL.ADD( 'FROM                         ' );
        CDSet1.SQL.ADD( '(                            ' );
        CDSet1.SQL.ADD( '  SELECT ID, NM, BRTH, BRTH_CLS, JOBTYPE_CD, POSRK_CD, ');
        CDSet1.SQL.ADD( '         JOB_CD, IN_DTE, DEPT_CD, INTEL '               );
        CDSet1.SQL.ADD( '  FROM GAINSAMT '                                       );
        CDSet1.SQL.ADD( '  WHERE 1  = 1 ' );
          if DBLCBox099.Text <> '' then
            CDSet1.SQL.ADD( '  AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
          CDSet1.SQL.ADD( '  AND ISNULL(BRTH_CLS,''NIL'') = ISNULL(''양'',ISNULL(BRTH_CLS,''NIL'')) ');
          CDSet1.SQL.ADD( '  AND  ((SUBSTRING(BRTH,5,4) >= ' + '''' +  Trim(sDateFrom_Sun) + ''')  AND (SUBSTRING(BRTH,5,4) <= ' + '''' +  Trim(sDateTo_Sun) + ''' ))');
          CDSet1.SQL.ADD( '  AND (RET_DTE IS NULL OR DATALENGTH(RET_DTE) = 0) ');
          CDSet1.SQL.ADD( '  UNION                                        ');
          CDSet1.SQL.ADD( '  SELECT ID, NM, BRTH, BRTH_CLS, JOBTYPE_CD, POSRK_CD, ');
          CDSet1.SQL.ADD( '         JOB_CD, IN_DTE, DEPT_CD, INTEL ');
          CDSet1.SQL.ADD( '  FROM GAINSAMT ');
          CDSet1.SQL.ADD( '  WHERE 1 = 1');

          if DBLCBox099.Text <> '' then
            CDSet1.SQL.ADD( '  AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

          CDSet1.SQL.ADD( '  AND ( ISNULL(BRTH_CLS,''NIL'') = ISNULL(''음'',ISNULL(BRTH_CLS,''NIL''))) ');
          CDSet1.SQL.ADD( '  AND  ((SUBSTRING(BRTH,5,4) >= ' + '''' +  Trim(sDateFrom_Sun) + ''')  AND (SUBSTRING(BRTH,5,4) <= ' + '''' +  Trim(sDateTo_Sun) + ''' ))');
          CDSet1.SQL.ADD( '  AND ( RET_DTE IS NULL OR DATALENGTH(RET_DTE) = 0)  ');
          CDSet1.SQL.ADD( '  ) A, GAINSAMT B ');
          CDSet1.SQL.ADD( '  WHERE 	A.ID = B.ID ');
          CDSet1.SQL.ADD( '  ORDER BY A.DEPT_CD,A.ID');

        Memo1.text := CDSet1.SQL.Text;
        CDSet1.Open;
      if CDSet1.IsEmpty then
      begin
        Screen.Cursor := crDefault;
        ShowMessage('데이터가 존재하지 않습니다.');
        CDSet1.Active := False;
      end;
    end;

    Cnt := 1;
    if CDSet1.IsEmpty then
    begin
      CDSetReport.Active := False;
      Exit;
    end;

    CDSet1.First;
    while not CDSet1.EOF do
    begin
      if rg_2.ItemIndex = 9 then
      begin
        lbx_Report.Items.Add(formatSpaceDept(CDSet1.FieldByName('DEPT_CD').AsString)+
                             Copy(CDSet1.FieldByName('Ca_BrthDate').AsString,1,2)+
                             Copy(CDSet1.FieldByName('Ca_BrthDate').AsString,4,2)+
                             Format('%-4s',[CDSet1.FieldByName('POSRK_CD').AsString])+formatSpace(Cnt));
      end
      else
      begin
        lbx_Report.Items.Add(Copy(CDSet1.FieldByName('Ca_BrthDate').AsString,1,2)+
                             Copy(CDSet1.FieldByName('Ca_BrthDate').AsString,4,2)+
                             Format('%-4s',[CDSet1.FieldByName('POSRK_CD').AsString])+formatSpace(Cnt));
      end;

      arrID[Cnt] := CDSet1.FieldByName('ID').AsString;
      Inc(Cnt);
      CDSet1.Next;
    end;

    Pnl_Progress.Visible := True;
    PBar1.Max := lbx_Report.Items.Count-1;
    PBar1.Position := 0;
    sysDelay(1);

   //진료부문일때 간호부제외
   if ( rg_2.ItemIndex = 1 )  then
   begin
      CDSetReport.Active   := True;
   end
   else
   begin
      CDSetReport.Active   := True;
   end;

    CDSetReport.DisableControls;
    pl_Wait.Visible := False;

    for i := 0 to lbx_Report.Items.Count-1 do
    begin
      if rg_2.ItemIndex = 9 then
      begin
        Cnt := StrToInt(Trim(Copy(lbx_Report.Items[i],14,5)));
      end
      else
        Cnt := StrToInt(Trim(Copy(lbx_Report.Items[i],9,5)));

      if CDSet1.Locate('ID', arrID[Cnt], []) then
      begin
        CDSetReport.append;
        CDSetReport.FieldByName('ID').Value         := CDSet1.FieldByName('ID').Value;
        CDSetReport.FieldByName('NM').Value         := CDSet1.FieldByName('NM').Value;
        CDSetReport.FieldByName('JOBTYPE_CD').Value := CDSet1.FieldByName('JOBTYPE_CD').Value;
        CDSetReport.FieldByName('POSRK_CD').Value   := CDSet1.FieldByName('POSRK_CD').Value;
        CDSetReport.FieldByName('DEPT_CD').Value    := CDSet1.FieldByName('DEPT_CD').Value;
        CDSetReport.FieldByName('IN_DTE').Value     := CDSet1.FieldByName('IN_DTE').Value;
        CDSetReport.FieldByName('BRTH').Value       := CDSet1.FieldByName('BRTH').Value;
        CDSetReport.FieldByName('BRTH_CLS').Value   := CDSet1.FieldByName('BRTH_CLS').Value;
        CDSetReport.FieldByName('INTEL').Value      := CDSet1.FieldByName('INTEL').Value;
        CDSetReport.FieldByName('JOB_CD').Value     := CDSet1.FieldByName('JOB_CD').Value;
        CDSetReport.Post;
        CDSet1.Next;
      end;
      PBar1.Position := PBar1.Position + 1;
    end;
    CDSetReport.First;

  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crDefault;
    Pnl_Progress.Visible := False;
    CDSetReport.EnableControls;
  end;
end;

function formatSpace(i:Integer):String;
var
  sString,sString1 : String;
begin

  sString := IntToStr(i);
  sString1 := IntToStr(i);

  for i := 1 to 5-Length(sString) do
  begin
    sString1 := '0'+sString1;
  end;
  formatSpace := sString1;
end;

function formatSpaceDept(s:String):String;
var
  sString,sString1 : String;
  i : Integer;
begin
  sString := s;
  sString1 := s;

  for i := 1 to 5-Length(sString) do
  begin
    sString1 := '0'+sString1;
  end;
  formatSpaceDept := sString1;
end;

procedure TGA1400S.DTP_toExit(Sender: TObject);
begin
  if DTP_from.Date > DTP_to.Date then
  begin
    DTP_to.Date := DTP_from.Date;
  end;
end;

procedure TGA1400S.DTP_fromExit(Sender: TObject);
begin
  if DTP_from.Date > DTP_to.Date then
    DTP_to.Date := DTP_from.Date;
end;


procedure TGA1400S.bbt_print_sClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('데이터가 없습니다.');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    GA8781R := TGA8781R.create(Application);
    CDSet1.First;
    
    GA8781R.QRLbl_from_date.Caption := sDateFrom_Save;
    GA8781R.QRLbl_to_date.Caption   := sDateTo_Save;

    Screen.Cursor := crDefault ;
    GA8781R.QuickRep1.preview;
    GA8781R.Free;
    
  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA1400S.DS1DataChange(Sender: TObject; Field: TField);
var
  sString : String;
begin
  if GA8781R = nil then
    Exit;

  Try
    Screen.Cursor := crHourGlass;
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAFAMLYT					|
    //	Description	: 가족사항테이블을 조회한다.				|
    //	Relational Table: GAFAMLYT						|
    //--------------------------------------------------------------------------
    sString := '';
    CDSet3.SQL.Clear;
    sString := ' SELECT ID, SSN, BRTH, FAMLY_NM, SCHOLAR_CD, '
	            +'        JOB_CD, FAMLY_CD, FSPRT_YN, MONY_DSC_YN, '
	            +'        CRIPPLE_YN, OLD_SPRT_YN, INS_CRDNO, ORGN_CD '
              +' FROM GAFAMLYT '
              +' WHERE ID = ''' + CDSet1.FieldByName('ID').Value + ''' ';

    CDSet3.SQL.Text := sString;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAWRKSAT01					|
    //	Description	: 생일자 세부사항을 위한 청가사유를 조회한다.		|
    //	Relational Table: GAWRKSAT						|
    //--------------------------------------------------------------------------
    sString := '';
    CDSet4.SQL.Clear;
    sString := ' SELECT ID, SDTE, EDTE, CLS_CD, RSN_CD '
              +' FROM GAWRKSAT '
              +' WHERE ID = ''' + CDSet1.FieldByName('ID').Value + ''' '
              +' AND CLS_CD = ''02'' '
              +' AND SDTE > ''' + sDate + ''' ';

    CDSet4.SQL.Text := sString;
    CDSet4.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1400S.CDSet3CalcFields(DataSet: TDataSet);
var
  sSsn : String;
  iNai,iSsn,iYr : integer;
begin
  //나이를 계산한다.
  sSsn := CDSet3.FieldByName('SSN').Value;
  iSsn := StrToInt(Copy(sSsn,1,2));
  iYr  := StrToInt( Copy(sDate,3,2));
  iNai := iYr - iSsn;
  if iNai < 0 then
  begin
    iNai := iNai + 100;
  end;

  CDSet3.FieldByName('Ca_Nai').Value := iNai;

end;

procedure TGA1400S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.ReadOnly = False) then
  begin
    if (DBLCBox099.Text <> '') then
    begin
      cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
    end
    else
      cbb_Dept.ItemIndex := -1;
      
    cbb_Dept.Visible := True;
    DBLCBox099.Visible := False;
    cbb_Dept.SetFocus;
  end

end;

procedure TGA1400S.cbb_DeptChange(Sender: TObject);
begin
  if not cbb_Dept.Droppeddown then
  begin
    if cbb_Dept.ItemIndex >= 0 then
    begin
      DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
    end;
  end;
end;

procedure TGA1400S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;

end;

procedure TGA1400S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
    begin
      DBLCBox099.KeyValue := '';
      Exit;
    end;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA1400S.CDSet1CalcFields(DataSet: TDataSet);
var
  sBirth : String;
  Year,Month,Day,Year1,Month1,Day1 : Word;
begin
   if CDSet1.FieldByName('BRTH_CLS').AsString = '음' then
   begin
      //해가 넘어갔을때(음력)
      {if sCHK = '해넘어감' then
      begin
         if copy(CDSet1.FieldByName('BRTH').AsString,5,1) = '1' then
         begin
            sSYS_Y :=  IntToStr(StrToInt(sSYS_Y)-1);
         end;
      end;
      }
      sBirth :=  sSYS_Y + copy(CDSet1.FieldByName('BRTH').AsString,5,4);
      //sBirth :=  Copy(Lunar2Solar(sBirth,0),5,4);
      DecodeDate(StrToDate2(sBirth),lunYear,lunMonth,lunDay);
      Lunar2Solar2;
      sBirth :=  Copy(DateToStr2(EncodeDate(solYear,solMonth,solDay)),5,4);
      //sBirth :=  Copy(Lunar_To_Solar(sBirth),5,4);
      Insert('-', sBirth, 3);
      CDSet1.FieldByName('Ca_BrthDate').Value := sBirth ;
   end
   else
   begin
      sBirth :=  copy(CDSet1.FieldByName('BRTH').AsString,5,4);
      Insert('-', sBirth, 3);
      CDSet1.FieldByName('Ca_BrthDate').Value := sBirth ;
   end;
end;

procedure TGA1400S.CDSetReportCalcFields(DataSet: TDataSet);
var
  sBirth : String;
  Year,Month,Day,Year1,Month1,Day1 : Word;
begin
   if CDSetReport.FieldByName('BRTH_CLS').AsString = '음' then
   begin
      sBirth :=  sSYS_Y + copy(CDSetReport.FieldByName('BRTH').AsString,5,4);
      DecodeDate(StrToDate2(sBirth),lunYear,lunMonth,lunDay);
      Lunar2Solar2;
      sBirth :=  Copy(DateToStr2(EncodeDate(solYear,solMonth,solDay)),5,4);

      Insert('-', sBirth, 3);
      CDSetReport.FieldByName('Ca_BrthDate').Value := sBirth ;
      CDSetReport.FieldByName('Ca_Brth_Cls').AsString := '음';
   end
   else
   begin
      sBirth :=  copy(CDSetReport.FieldByName('BRTH').AsString,5,4);
      Insert('-', sBirth, 3);
      CDSetReport.FieldByName('Ca_BrthDate').Value := sBirth ;
      CDSetReport.FieldByName('Ca_Brth_Cls').AsString := '';
   end;

   if rg_2.ItemIndex <> 9 then
     DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo)
   else
   begin
     if gb_DeptCD <> CDSetReport.FieldByName('DEPT_CD').AsString then
     begin
       gb_Index := 1;
       gb_DeptCD := CDSetReport.FieldByName('DEPT_CD').AsString;
     end;

     DataSet.FieldByName('Ca_NO').AsInteger := gb_Index;
     Inc(gb_Index);
   end;
end;

procedure TGA1400S.BitBtn1Click(Sender: TObject);
 var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    ACDS: TADOQuery;
begin
    oldExist := True;
    ACDS := GA1400S.CDSet1;

   //엑셀을 실행
    try
        XL := GetActiveOLEObject('Excel.Application'); //기존의 Excel instance 인터페이스를 받는다
    except
    end;
    if VarIsEmpty(XL) then //현재 Excel이 실행되어 있지 않을경우 생성
    begin
        try
            XL := CreateOLEObject('Excel.Application');

            oldExist := False;
        except
            MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
            Exit;
        end;
    end;

    try
        with ACDS do
        begin
            DisableControls;

            i := 1;
            ii := 1;
            while i <= FieldCount do
            begin
                if Hangul_Check_Return(Fields[i - 1].DisplayLabel) then
                    inc(ii)
                else if Fields[i - 1].Visible then
                    Fields[i - 1].Visible := False;

                inc(i);
            end;

         //타이틀 처리변수
            XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
            XArr := VarArrayCreate([1, ii], VarVariant);

            Application.ProcessMessages;

            XL.Visible := False;
            XL.WorkBooks.Add;
            i := 1;
            ii := 1;
            k := 1;

            while i <= FieldCount do
            begin
            // 그리드에 보이는 컬럼만 추출
                if Fields[i - 1].Visible then
                begin
                    XTitle[ii] := Fields[i - 1].DisplayLabel;
                    Inc(ii);
                end;
                Inc(i);
            end;


         //타이틀처리
            // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경         
            try
              case trunc(ii / 26) of
                0: XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle;
                1: XL.Range['A1', 'A' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                2: XL.Range['A1', 'B' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                3: XL.Range['A1', 'C' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                4: XL.Range['A1', 'D' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;

            First;
            while not EOF do
            begin
                j := 1;
                jj := 1;
                while j <= FieldCount do
                begin
               // 그리드에 보이는 컬럼만 추출
                    try
                        if Fields[j - 1].Visible then begin
////2008.07.07 날짜값 처리 2009-12-31이런식으로 하기 위해서
//// varIsNull은 null일때 처리하기 위해서 찾은 함수
                           if   ((jj = 6) or  (jj = 7))  then
                                    begin
                                   if not VarIsNull(Fields[j - 1].Value) then
                                         XArr[jj] := copy(Fields[j - 1].Value,1,4)+'-'+copy(Fields[j - 1].Value,5,2)  +'-'+copy(Fields[j - 1].Value,7,2)
                                    else
                                        XArr[jj] := Fields[j - 1].AsString;
                                    end
////2008.07.07 날짜값 처리 2009-12-31이런식으로 하기 위해서

                           else if jj = 11 then
                                  XArr[jj] := '''' +Fields[j - 1].AsString

                           else
                                XArr[jj] := Fields[j - 1].AsString;

                            inc(jj);
                        end;
                    except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
                    end;
                    Inc(j);
                end;

          // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경
            try
              case trunc(ii / 26) of
                0: XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr;
                1: XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                2: XL.Range['A' + IntToStr(k + 1), 'B' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                3: XL.Range['A' + IntToStr(k + 1), 'C' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                4: XL.Range['A' + IntToStr(k + 1), 'D' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;


                Next;
                Inc(k);
            end;
        end;

    finally
        try
         //셀 크기 조정
            if (64 + ii) <= 89 then
                XL.Range['A1', CHR(64 + ii) + IntToStr(k)].Select
            else
                XL.Range['A1', CHR(64 + ii mod 25) + IntToStr(k)].Select;

            XL.Selection.Columns.AutoFit;
            XL.Range['A1', 'A1'].Select;
        except
        end;

        ACDS.EnableControls;
        ACDS.First;

        XL.Visible := True;
    end;
  ///2008-07-04 이주희 선생님요청   }



end;


procedure TGA1400S.DBGridEH1DblClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
     Exit;

   if GA1000S = nil then
   begin
     GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

     GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
     GA1000S.bbt_findClick(Sender);
     GA1000S.show;
   end
   else
   begin
     GA1000S.WindowState := wsNormal;

     GA1000S.CDSetnm.Active:= False;
     GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
     GA1000S.bbt_findClick(Sender);
     GA1000S.Show;
   end;
end;

procedure TGA1400S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
      if Memo1.Visible = False then Memo1.Visible := True
      else Memo1.Visible := False;
    end;
end;

procedure TGA1400S.Lunar2Solar2;
var
  yy, mm, n2,
  i, j, r : Integer;
  acc_day : LongInt;
begin
   yy := -1;
   acc_day := 0;

   if lunYear <> 1881 then begin
     yy := lunYear - 1882;
     for i := 0 to yy do begin
       for j := 0 to 12 do acc_day := acc_day + StrToInt(kk[i][j]);
       if kk[i][12]='0' then acc_day := acc_day + 336
       else                  acc_day := acc_day + 362;
     end;
   end;

   Inc(yy);
   n2 := lunMonth - 1;
   mm := -1;

   r  := 2;
   repeat
     Inc(mm);
     if kk[yy][mm] > '2' then begin
        acc_day := acc_day + 26 + StrToInt(kk[yy][mm]);
        Inc(n2);
     end
     else
     if mm = n2 then
        break
     else
        acc_day := acc_day + 28 + StrToInt(kk[yy][mm]);
   until r = 1;

   // 윤달이면...
   if isLeap then acc_day := acc_day + 28 + StrToInt(kk[yy][mm]);
   acc_day := acc_day + lunDay + 29;
   yy := 1880;

   r := 2;
   repeat
     Inc(yy);
     mm := 365;
     if ((yy mod 4=0) and not (yy mod 100=0)) or
        (yy mod 400=0) then  mm := 366;
     if acc_day <= mm then  break;
     acc_day := acc_day - mm;
   until r=1;

   solYear := yy;
   m[1]  := mm - 337;
   yy    := 0;

   r := 2;
   repeat
     Inc(yy);
     if (acc_day <= m[yy-1]) then  break;
     acc_day := acc_day - m[yy-1];
   until r = 1;

   solMonth := yy;
   solDay   := acc_day;
end;


end.
