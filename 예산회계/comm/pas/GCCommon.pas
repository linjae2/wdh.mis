//==============================================================================
// 시스템  명 : 일반관리-재무회계,예산관리,고정자산(Gccommon)
// 작  성  일 : 2004.05.27
// 작  성  자 : 박찬희,정지윤
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GCCommon;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   DBGrids,
   DBGridEH,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ComObj,
   ADODB,
   DBClient,
   DBCtrls,
   Mask,
   Clipbrd,
   Variants,
   Math,
   IniFiles,
   winsock,
   Menus,
   ShellAPI,
   MaskUtils,
   VerCheckTimer;

type
   TPchar = array[0..256] of char;

   TXSLADDType = (ADDSheet, ADDBook);

function DateToQuarter(aDate : TDateTime) : integer;
function getQuarter(a_DateTime : TDateTime; a_isStart : Boolean) : string;
function ApproverLines(idx : integer; Ident : string; Value : string = '') : string;
function To_KorNumber(ANumber : string) : string; overload;
function To_KorNumber(ANumber : Extended) : string; overload;
function MsgChoice(nMsg : Integer) : string;
function StrPad(ASourceStr : string; PadLen : Integer; PadStr, Site : string) : string;
function SetPCSystemTime(tDati : TDateTime) : Boolean;
function Replace(AText : string; ATargetStr : string; AChangeStr : string) : string;
function InsertComma(Buffer : string) : string;
function DeleteComma(Buffer : string) : string;
function To_Number(AValue : string) : Double;
function GetLastDay(AYear, AMonth : string) : string;
function GetPreLastMonth(AKbn : Integer; AYear, ATMonth : string) : string;
function GetLastDate(wDate : TDateTime) : string;
function DateToStr2(dNow : TDateTime) : string;
function DateFail(ADate : string) : Boolean;
function GetLastYear(wDate : TDateTime) : TDateTime;
function GetQuarterDate(wDate : TDateTime; wIndex : Integer) : TDateTime;
function BeginOfQuarter(sYear : Word; sQuarter : Integer) : string;
function EndOfQuarter(sYear : Word; sQuarter : Integer) : string;
function GetNumber(sValue : string) : string;
// 추가함수
function begin_work(aQuery : TADOQuery) : Integer;
function commit_work(aQuery : TADOQuery) : Integer;
function rollback_work(aQuery : TADOQuery) : Integer;
function fc_Add_Months(sYmd : string; sDif : Integer; sGb : Integer = 1) : string;
function DateDiff(sFromDate, sToDate : string) : Integer;
function RealTrunc(rValue, iIndex : Real) : Real;
function GetLastRpyDate(sRPY : Integer; sSDTE : string) : TDateTime;
function LoadUpdateCheckInfo(var VerCheckTimer : TVerCheckTimer) : Boolean;
function DataBaseString_Returnn_Value(DefaultDB : string = 'mis') : string;
function OleProvider_Returnn_Value : string;
function GetUserIP : string;
function GetUserHostName : string;
function ConCatDept(Dept : string) : string;      // 부서코드를 5자리로 리턴하는 함수
function GetHospi(sDept_Cd : string) : string;    // 부서에 해당하는 사업장을 구한다.
function UserIPExistsINDevIP(asUserIP : string; aArray : array of string) : Boolean;
function WrapString(Str : string; ColWidth : integer) : string;
function CutStringC(value : string; index, count : Integer) : string;
function CutStringA(value : string; count : integer) : string;
function CutStringF(value : string; index : Integer) : string;
function CutString(value : string; len : Integer) : string;

procedure CreateChildForm(var sFrm : TForm; sCls : TFormClass; Menu : TObject = nil);
procedure DBGridSort(AColumn : TColumn); Overload;
procedure DBGridSort(AColumn : TColumnEH); Overload;
procedure CDSToExcel(ACDS : TADOQuery; AddNewKind : TXSLADDType = ADDBook); overload;
procedure CDSToExcel(ADBG : TDBGrid; AddNewKind : TXSLADDType = ADDBook); overload;
procedure ADOToExcel(ACDS : TADOQuery; AddNewKind : TXSLADDType = ADDBook);
procedure CDSToExcelCore(ACDS : TADOQuery; AddNewKind : TXSLADDType = ADDBook);
procedure GridToExcel(AGrid : TStringGrid; AddNewKind : TXSLADDType = ADDBook);
procedure ShowWait(nMsg : Integer; DataSet : TDataSet = nil);
procedure HideWait;
procedure DetailEnabledChange(AForm : TForm; APanel : TPanel; AEnabled : Boolean);
procedure ClearDetail(AForm : TForm; APanel : TPanel);
procedure SetDateTimeFormat;
procedure ClearStringGrid(AGrid : TStringGrid; RowCount : Integer);
procedure SayState(sForm : TForm; sMsg : string);
procedure AddTitle(DataSet : TADOQuery);
procedure PutData(DataSet : TADOQuery; s_Title : string);
procedure PutDataN(DataSet : TADOQuery; s_Title : string);
procedure SetACCNO;
// 예산현황관리
procedure pc_Budget_Display(cdset : TADOQuery; st_Yr, st_CostUnt, st_Acctcd, st_Budcd, st_From, st_To : string);
// 장비도입현황
procedure pc_EquipMent_Display(cdset : TADOQuery; st_Yr, st_CostUnt : string);
// 장비보유현황, 장비과별현황
procedure pc_EquipMent_BoyuDis(cdset : TADOQuery; st_Hospi, st_MgtNo, st_Deptcd, st_Icqdte1, st_Icadte2, st_IassetFcd, st_Icont_cd : string);
// 예산부(관리부서)
procedure pc_gca_sel_GCBGAGRT2_Select(cdset : TADOQuery; st_Regdt1, st_Regdt2, st_acct, st_CostUnt, st_Budcd, st_Arge_step1, st_Arge_step2, st_Bud_seq, st_Bud_req_no : string);
procedure pc_gca_sel_GCBGAGRT3_Select(cdset : TADOQuery; st_Regdt1, st_Regdt2, st_acct, st_CostUnt, st_Budcd, st_Arge_step1, st_Arge_step2, st_Bud_seq, st_Bud_req_no : string);
procedure getSearchDateRange(fromObj, toObj : TDateTimePicker);
procedure SQLWriter(SQL : TStrings; isHidden : Boolean = False); overload;
procedure SQLWriter(DataSet : TADOQuery; isHidden : Boolean = False); overload;
procedure SQLWriter(SQLStatement : string); overload;

function CheckPersonalID(aPId: String): Boolean;
function CheckPersonalID2(aPId: String): Boolean;

const
   // 급여결의 자동발생시 기타수당항목에 대하여 차변또는 대변발생가능에 대한처리에 사용.
   PAY_ECT_SUDANG_ACCTCD = '511449';             //
   MEDICALTOOL_ACCTCD    = '12350';              // 의료장비
   CURRENT_PROFIT_ACCT   = '32219';              //
   DEPART_IMSANG_CD      = '24AD';               //임상치의학 연구소 부서코드
   EDUCATIONROOM_CHARGE  = '612994';             // 교육장사용료 계정코드

   DEVELOPER_COUNT = 1;
   TESTER_COUNT = 1;

//   DEVELOPER_IP : array[1..DEVELOPER_COUNT] of string = ('192.168.2.202');
//2015.06.15
   //DEVELOPER_IP : array[1..DEVELOPER_COUNT] of string = ('192.168.2.202');
   //DEVELOPER_IP : array[1..DEVELOPER_COUNT] of string = ('192.168.99.1');
   DEVELOPER_IP : array[1..DEVELOPER_COUNT] of string = ('192.168.2.204');
   TESTER_IP : array[1..TESTER_COUNT] of string = ('');

var
   TempStringLst : TStringList;

   gbDebug : boolean = False;

   gsAC  : string = '22BB';                       // 경리과->원무과
   gsPAY : string = '22BA';                       // 급여결의관리->총무과  -> 총무팀
   gsHIT : string = '22BA';                       // 전산팀->의료정보팀    -> 총무팀
   gsBE  : string = '21BA';                       // 의공과 -> 의공실      -> 총무팀
   gsPL  : string = '22BA';                       // 기획조정실-기획경영팀 -> 공공사업팀 2023.10.20. 오성진 쌤 총무팀 예산, 공공단 팀장 겸임

   gsAdmin : string = '2017147';                  // 2023.10.20. 성진쌤 아이디
   gsTestServerIP : string = '192.168.2.202';

   s_UserID   : string;                           // 로그인id
   s_UserNM   : string;                           // 로그인명
   s_PassWord : string;                           // 로그인암호
   s_DEPT_CD  : string;                           // 로그인부서
   s_Dept_Nm  : string;                           // 로그인부서명
   s_UserGn   : string;                           // 부서행정업무검사

   //PopUp 관련변수
   st_Gb   : string;
   st_Code : string;
   // 관리부서, 운영부서, 사용부서
   sOperDept, sUseDept, sSentaDept : string;

   // 회계관련 지출 계좌정보
   gsGIACCT_CD : string;
   gsGIACCNO   : string;
   gsGIACCNOFUNDS : string;
   gsGIACCNOBNKCD : string;
   gsGIACCNOSVGCD : string;
   gsGIACCNOSEQNO : string;

   // 회계관련 수입 계좌정보
   gsSUACCT_CD : string;
   gsSUACCNO   : string;
   gsSUACCNOFUNDS : string;
   gsSUACCNOBNKCD : string;
   gsSUACCNOSVGCD : string;
   gsSUACCNOSEQNO : string;

   // 급여결의화면을 볼수 있는 사람을 세팅한다 (2004-11-05)
   {
   SELECT * FROM GAINSAMT M
   WHERE M.NM IN ('정창우', '김희은', '최진호', '신정선', '윤원팔', '김재경', '박현숙', '변영만')
   AND RTRIM(M.RET_DTE) IS NULL
   }

   // gsPAY_AUTH: array[0..7] of string = ('02146','02245','02260','02370','33052','40327','51145','P0019');
   //   gsPAY_AUTH : array[0..7] of string = ('D0006', 'D0007', 'D0010', 'D0011', 'D0012', 'D0016', 'D0020', 'D0023');

   // 부서이동으로 D0010 -> D0027로 변경 2008-11-04 (*) // 인사과와 총무과의 직원들에게만 권한을 준다. 'GC2'
   gsPAY_AUTH : array[0..7] of string = ('2009073', '2010086', 'D0027', 'D0011', 'D0012', 'D0016', 'D0020', 'D0023');

   // 기획경영팀의 '김숙영','심민경','박종서','강봉선'  결산관리메뉴 보게끔 권한주기 위함 (2005-02-03)
   //   gsWON_AUTH : array[0..3] of string = ('D0027', 'D0032', 'D0024', 'D3804');
   // 부서이동으로 D0027 -> D9003으로 변경 2008-11-04 (*)
   gsWON_AUTH : array[0..4] of string = ('2009073', '2010086', 'D0024', 'D3804','US001'); // GC1 결산관리 (분개장, 보조부, 총계정원장, 제무제표 출력)만 열어줌

   // 결산관리 메뉴중 보조부 조회만 가능하도록..
   // 박종서, 강봉선, 신정선
   gsWON_AUTH_2 : array[0..2] of string = ('2010086', '2009073', 'D0020');  // GC1    (분개장조회, 총계정원장, 재무제표출력) Visible = False;

var
  servername: String;

implementation

uses
   GEWait,
   GCCmnDMT,
   GC7DMT,
   mUtils,
   GCCMUT01;

function UserIPExistsINDevIP(asUserIP : string; aArray : array of string) : Boolean;
var
   idx : integer;
begin
   Result := False;
   for idx := 0 to High(aArray) do
   begin
      if SameText(aArray[idx], asUserIP) then
      begin
         Result := True;
         Break;
      end;
   end;
end;

{*******************************************************************************
함 수 명 : SQLWriter(SQL:TStringList)
함수개요 :
작 성 일 : 2005.06.11
수 정 일 :
수정내역 :

procedure SQLWriter(SQL: TStrings); overload;
procedure SQLWriter(DataSet: TADOQuery); overload;
procedure SQLWriter(SQLStatement: string); overload;
*******************************************************************************}

procedure SQLWriter(DataSet : TADOQuery; isHidden : Boolean = False);
var
   SQLStatement : TStringList;
   i : integer;
   ParamName, ParamValue : string;
   OwnerFormInformation : string;
begin
   if not gbDebug then
      Exit;

   SQLStatement := TStringList.Create;
   try
      SQLStatement.Clear;

      try
         if (DataSet.Owner <> nil) and (DataSet.Owner.ClassType = TForm) then
            OwnerFormInformation := '[' + DataSet.Owner.Name + ']' + TForm(DataSet.Owner).Caption;
      except
      end;

      SQLStatement.Add('/*******************************************************************/');
      SQLStatement.Add('/* 연결정보 : ' + DataSet.Connection.ConnectionString + '*/');
      SQLStatement.Add('/* 상위폼명 : ' + OwnerFormInformation + '*/');
      SQLStatement.Add('/* 실행시간 : ' + DateTimeToStr(now) + '*/');
      SQLStatement.Add('/********************************************************************/');

      // 쿼리문장을 가져온다.
      SQLStatement.AddStrings(DataSet.SQL);

      // 인수갯수만큼...
      for i := 0 to DataSet.Parameters.Count - 1 do
      begin
         ParamName := ':' + DataSet.Parameters.Items[i].Name;
         // StringType이면 싱글따옴표를 붙여주도록..
         if DataSet.Parameters.Items[i].DataType in [ftString, ftUnknown, ftMemo, ftFmtMemo, ftWideString] then
            ParamValue := QuotedStr(VarToStr(DataSet.Parameters.Items[i].Value))
         else
            ParamValue := VarToStr(DataSet.Parameters.Items[i].Value);

         // 쿼리문장에 :인수명   형태의 문자열을 실제 값으로 대치한다.
         SQLStatement.CommaText := StringReplace(SQLStatement.CommaText, ParamName, ParamValue, [rfReplaceAll]);
      end;

      // 조합된 쿼리문장을 윈도우 임시 폴더에 저장한다.
      try
         SQLWriter(SQLStatement, isHidden);
      except
      end;

   finally
      SQLStatement.Free;
   end;
end;

procedure SQLWriter(SQL : TStrings; isHidden : Boolean = False);
var
   aDir : array[0..255] of Char;
   tempFileName : string;
begin
   if not gbDebug then
      Exit;

   GetTempPath(30, aDir);
   tempFileName := StrPas(ADir);
   tempFileName := ExtractShortPathName(tempFileName);

   tempFileName := tempFileName + 'SQL_' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.sql';

   if FileExists(tempFileName) then
   begin
      sleep(0);
      tempFileName := aDir + 'SQL_' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.sql';

      if FileExists(tempFileName) then
         DeleteFile(tempFileName);

   end;

   try
      if FileExists(tempFileName) then
         DeleteFile(tempFileName);

      try
         SQL.SaveToFile(tempFileName);
      except
      end;

      //if not isHidden then
      //   ShellExecute(Application.MainForm.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);

   except
   end;
end;

procedure SQLWriter(SQLStatement : string);
var
   SQL : TStringList;
   aDir : array[0..255] of Char;
   tempFileName : string;
begin
   if not gbDebug then
      Exit;

   GetTempPath(30, aDir);
   tempFileName := StrPas(ADir);
   tempFileName := ExtractShortPathName(tempFileName);

   tempFileName := tempFileName + 'SQL_' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.sql';

   SQL := TStringList.Create;

   SQL.Clear;
   SQL.Add(SQLStatement);

   try
      if FileExists(tempFileName) then
         DeleteFile(tempFileName);

      try
         SQL.SaveToFile(tempFileName);
         ShellExecute(Application.MainForm.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);
      except
      end;

   finally
      SQL.Free;
   end;
end;

procedure getSearchDateRange(fromObj, toObj : TDateTimePicker);
begin
   if not Assigned(GCCMFT01) then
      GCCMFT01 := TGCCMFT01.Create(nil);

   GCCMFT01.FFromObj := fromObj;
   GCCMFT01.FToObj := toObj;

   GCCMFT01.ShowModal;
   GCCMFT01.Close;
end;

{*******************************************************************************
  함 수 명 : getParentCaption
  함수개요 : 현재 선택된 메뉴의 단계별 경로 명칭을 가져온다.
  작 성 일 : 2005.06.11
  수 정 일 :
  수정내역 :
*******************************************************************************}

function getParentCaption(aMenu : TObject) : string;
begin
   try
      if (TMenuItem(aMenu).HasParent) and (TMenuItem(aMenu).Caption > EmptyStr) then
      begin
         Result := getParentCaption(TMenuItem(aMenu).Parent)
            + ' > ' + TMenuItem(aMenu).Caption;
      end
      else
      begin
         Result := TMenuItem(aMenu).Caption;
      end;
   except
      Result := EmptyStr;
   end;
end;

function ApproverLines(idx : integer; Ident : string; Value : string = '') : string;
var
   MyIniFile : TIniFile;
   CPath : string;
begin
   CPath := GetCurrentDir();
   Result := '-1,-1,-1,-1,-1';
   MyIniFile := TIniFile.Create(CPath + '\SNUDH.INI');
   try
      with MyIniFile do
      begin
         if SameText(Value, EmptyStr) then
         begin
            if MyIniFile.SectionExists('Approver') then
               Result := ReadString('Approver', Ident + 'Line' + intTostr(idx), '-1,-1,-1,-1,-1')
            else
               WriteString('Approver', Ident + 'Line' + intTostr(idx), '-1,-1,-1,-1,-1');
         end
         else
         begin
            WriteString('Approver', Ident + 'Line' + intTostr(idx), Value);
         end;
      end;
   finally
      MyIniFile.Free;
   end;
end;

(*-----------------------------------------------------------------------------------------------
   프로시져명 : DBGridSort(AColumn : TColumn)
         개요 : 컬럼 클릭시 해당 컬럼으로 오름차순, 내림차순 정렬
       인수값 : AColumn : 클릭된 컬럼.
------------------------------------------------------------------------------------------------*)

procedure DBGridSort(AColumn : TColumn);
var
   sFieldName : string;
begin
   try

      if AColumn.Field.FieldKind = fkLookup then
         sFieldName := AColumn.Field.KeyFields
      else
         sFieldName := AColumn.FieldName;

      //    TCustomADODataSet을 사용하면 TADOQuery, TADOTable, TADODataset, TADOStoredProcedure 에도 적용가능하리라 봄..^^;
      //    with TCustomADODataSet(AColumn.Grid.DataSource.DataSet) do
      with TADOQuery(AColumn.Grid.DataSource.DataSet) do
      begin
         if FindField(sFieldName) = nil then
            Exit;

         if pos('ASC', Sort) > 0 then
            Sort := sFieldName + ' DESC '
         else
            Sort := sFieldName + ' ASC '
      end;
   except
   end;
end;

procedure DBGridSort(AColumn : TColumnEH);
var
   sFieldName : string;
begin
   try

      if AColumn.Field.FieldKind = fkLookup then
         sFieldName := AColumn.Field.KeyFields
      else
         sFieldName := AColumn.FieldName;

      with TADOQuery(TCustomDBGrid(AColumn.Grid).DataSource.DataSet) do
      begin
         if FindField(sFieldName) = nil then
            Exit;

         if pos('ASC', Sort) > 0 then
            Sort := sFieldName + ' DESC '
         else
            Sort := sFieldName + ' ASC '
      end;
   except
   end;
end;

function DateToQuarter(aDate : TDateTime) : integer;
var
   Year, Month, Day : Word;
begin
   DecodeDate(aDate, Year, Month, Day);

   case Month of
      1..3 : Result := 1;
      4..6 : Result := 2;
      7..9 : Result := 3;
   else
      Result := 4;
   end;
end;

function getQuarter(a_DateTime : TDateTime; a_isStart : Boolean) : string;
var
   lw_Year, lw_Month, lw_Day : Word;
begin
   DecodeDate(a_DateTime, lw_Year, lw_Month, lw_Day);

   if a_isStart then
   begin
      case lw_Month of
         1..3 : Result := '01';
         4..6 : Result := '04';
         7..9 : Result := '07';
         10..12 : Result := '10';
      else
         result := '1';
      end;
   end
   else
   begin
      case lw_Month of
         1..3 : Result := '03';
         4..6 : Result := '06';
         7..9 : Result := '09';
         10..12 : Result := '12';
      else
         result := '12';
      end;
   end;
end;

{*******************************************************************************
 함 수 명 : SetACCNO
 함수개요 : 원무과에 관련된 계좌정보를 전역변수로 저장하기 위함
 작 성 일 : 2004.08.25
 수 정 일 :
 수정내역 :
*******************************************************************************}

procedure SetACCNO;
var
   wQuery : TADOQuery;
begin
   // 회계관련 지출 계좌정보
   gsGIACCT_CD := '11113';
   //gsGIACCNO := '367-01-214632';
   // 2006/08/01 김재경 선생님 요청에 의해서 계좌번호 변경.
   gsGIACCNO := '100-021-295990';

   gsGIACCNOFUNDS := '';
   gsGIACCNOBNKCD := '';
   gsGIACCNOSVGCD := '';
   gsGIACCNOSEQNO := '';

   // 회계관련 수입/전도금 계좌정보
   gsSUACCT_CD := '11113';
   gsSUACCNO := '367-01-214624';
   gsSUACCNOFUNDS := '';
   gsSUACCNOBNKCD := '';
   gsSUACCNOSVGCD := '';
   gsSUACCNOSEQNO := '';

   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GCCmnDMS.ADOConnection1;

   with wQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT ACCNO, FUNDS_KND_CD, BNK_CD, SVG_CD, SEQNO       '
         + '  FROM GCMSVMBT                                         '
         + ' WHERE ACCNO in (''' + gsGIACCNO + ''', ''' + gsSUACCNO + ''')  '
         + ' ORDER BY ACCNO                                         ';
      Open;
      First;

      while not eof do
      begin
         // 지출계좌
         if FieldByName('ACCNO').AsString = gsGIACCNO then
         begin
            gsGIACCNOFUNDS := FieldByName('FUNDS_KND_CD').AsString;
            gsGIACCNOBNKCD := FieldByName('BNK_CD').AsString;
            gsGIACCNOSVGCD := FieldByName('SVG_CD').AsString;
            gsGIACCNOSEQNO := FieldByName('SEQNO').AsString;
         end
            // 수입계좌
         else
            if FieldByName('ACCNO').AsString = gsSUACCNO then
         begin
            gsSUACCNOFUNDS := FieldByName('FUNDS_KND_CD').AsString;
            gsSUACCNOBNKCD := FieldByName('BNK_CD').AsString;
            gsSUACCNOSVGCD := FieldByName('SVG_CD').AsString;
            gsSUACCNOSEQNO := FieldByName('SEQNO').AsString;
         end;

         Next;
      end;
      Close;
   end;
   wQuery.Free;
end;

{*******************************************************************************
 함 수 명 : AddTitle
 함수개요 : Excel변환전 데이터셋의 필드들의 타이틀을 TempStringList에 추가
 인수     : DataSet
 리턴값   :
 작 성 일 :
 수 정 일 :
 수정내역 :
*******************************************************************************}

procedure AddTitle(DataSet : TADOQuery);
var
   i : Integer;
   sAdd : string;
begin
   TempStringLst := TStringList.Create;
   with DataSet do
   begin
      sAdd := '';
      for i := 0 to (FieldCount - 1) do
      begin
         sAdd := sAdd + (Fields[i].DisplayLabel) + #9;
      end;
      TempStringLst.Add(sAdd);
   end;
end;

{*******************************************************************************
  함 수 명 : PutData
  함수개요 : DataSet의 필드들의 값들을 TempStringList 에 추가한뒤 엑셀파일로저장
  인수     : DataSet   : 데이터셋
             s_Title    : 파일이름
  리턴값   :
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure PutData(DataSet : TADOQuery; s_Title : string);
var
   i, j : Integer;
   sData : string;
   index : Integer;
begin
   with DataSet do
   begin
      First;
      for j := 0 to (RecordCount - 1) do
      begin
         sData := '';
         for i := 0 to (FieldCount - 1) do
         begin
            if Fields[i].Size = 0 then
               sData := sData + (Fields[i].AsString) + #9
            else
            begin
               index := pos('"', Fields[i].AsString);
               if index > 0 then
                  sData := sData + (Fields[i].AsString) + #9
               else
                  sData := sData + '="' + (Fields[i].AsString) + '"' + #9;
            end;
         end;
         TempStringLst.Add(SData);
         Next;
      end;
   end;

   try
      TempStringLst.SaveToFile(s_Title + '.xls');
      MessageDlg('엑셀파일로 저장하였습니다!!', mtInformation, [mbOK], 0);
   except
      MessageDlg('저장중 에러가 발생했습니다!!', mtError, [mbOK], 0);
      Exit;
   end;
end;


//2020.01.15
procedure PutDataN(DataSet : TADOQuery; s_Title : string);
var
   i, j : Integer;
   sData : string;
   index : Integer;
begin
   with DataSet do
   begin
      First;
      for j := 0 to (RecordCount - 1) do
      begin
         sData := '';
         for i := 0 to (FieldCount - 1) do
         begin
            if Fields[i].Size = 0 then
               sData := sData + (Fields[i].AsString) + #9
            else
            begin
               index := pos('"', Fields[i].AsString);
               if index > 0 then
                  sData := sData + (Fields[i].AsString) + #9
               else
                  sData := sData + '"' + (Fields[i].AsString) + '"' + #9;
            end;
         end;
         TempStringLst.Add(SData);
         Next;
      end;
   end;

   try
      TempStringLst.SaveToFile(s_Title + '.xls');
      MessageDlg('엑셀파일로 저장하였습니다!!', mtInformation, [mbOK], 0);
   except
      MessageDlg('저장중 에러가 발생했습니다!!', mtError, [mbOK], 0);
      Exit;
   end;
end;


// 예산관리부

procedure pc_gca_sel_GCBGAGRT2_Select(cdset : TADOQuery; st_Regdt1, st_Regdt2, st_acct,
   st_CostUnt, st_Budcd, st_Arge_step1, st_Arge_step2, st_Bud_seq, st_Bud_req_no : string);
begin
   with cdset do
   begin
      CLose;
      sql.Clear;
      SQL.Text := ' SELECT A.BUD_DTE                        BUD_DTE,' + #13
         + '          A.BUD_SEQ                        BUD_SEQ,' + #13
         + '          A.FIS_YR                         FIS_YR,' + #13
         + '          A.HOSPI                          HOSPI,' + #13
         + '          A.COST_UNT                       COST_UNT,' + #13
         + '          ISNULL(D.DEPT_NM, A.COST_UNT)    COST_UNT_NM,' + #13
         + '          A.BUD_CD                         BUD_CD,' + #13
         + '          A.ACCT_CD                        ACCT_CD,' + #13
         + '          ISNULL(AC.ACCT_NM, A.ACCT_CD)    ACCT_NM,' + #13
         + '          A.BUD_SEQNO                      BUD_SEQNO,' + #13
         + '          A.FIS_MONTH                      FIS_MONTH,' + #13
         + '          A.REGDTE                         REGDTE,' + #13
         + '          A.BUD_REQ_NO                     BUD_REQ_NO,' + #13
         + '          A.ROWNO                          ROWNO,' + #13
         + '          A.AGRE_STEP                      AGRE_STEP,' + #13
         + '          A.AGRENO                         AGRENO,' + #13
         + '          A.VENDOR                         VENDOR,' + #13
         + '          ISNULL(V.VENDOR_NM, A.VENDOR)    VENDOR_NM,' + #13
         + '          SUM(ISNULL(A.ESTI_MONY,0) * (CASE WHEN A.BUD_CD = ''1'' AND AC.CD_YN = ''D'' THEN -1 ELSE 1 END)) ESTI_MONY,' + #13
         + '          SUM(ISNULL(A.USED_MONY,0) * (CASE WHEN A.BUD_CD = ''1'' AND AC.CD_YN = ''D'' THEN -1 ELSE 1 END)) USED_MONY,' + #13
         + '          CASE COUNT(A.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)' + #13
         + '                                       ELSE MAX(A.TITLE) + ''외'' + CONVERT(VARCHAR(40),' + #13
         + '                                            COUNT(A.ACCT_CD) -1) + ''건'' END TITLE' + #13
         + '     FROM GCBGAGRT A, GCCACCTT AC, CCDEPART D, GEVNDIFT V' + #13
         + '    WHERE A.BUD_DTE     BETWEEN ''' + Trim(st_Regdt1) + ''' AND ''' + Trim(st_Regdt2) + '''' + #13
         + '      AND A.COST_UNT    LIKE ''' + Trim(st_CostUnt) + '%''' + #13
         + '      AND AC.BUD_CD     LIKE ''' + Trim(st_Budcd) + '%''' + #13
         + '      AND A.ACCT_CD     =    AC.ACCT_CD' + #13
         + '      AND AC.IN_ACCT_YN =    ''Y''' + #13
         + '      AND AC.ACCT_CD    LIKE ''' + Trim(st_Acct) + '%''' + #13
         + '      AND A.COST_UNT   *=    D.DEPT_CD' + #13
         + '      AND ISNULL(V.VALID, ''Y'') <> ''N''' + #13
         + '      AND A.VENDOR     *= V.BIZSNO' + #13
         + '      AND A.AGRE_STEP   BETWEEN ''' + Trim(st_Arge_step1) + ''' AND ''' + Trim(st_Arge_step2) + '''' + #13
         + '      AND ISNULL(A.BUD_REQ_NO,'''') LIKE ''' + Trim(st_Bud_req_no) + '%''' + #13
         + '    GROUP BY A.BUD_DTE,   A.BUD_SEQ,    A.FIS_YR,    A.HOSPI,     A.COST_UNT,    A.BUD_CD,    ' + #13
         + '             A.ACCT_CD,   A.BUD_SEQNO,  A.FIS_MONTH, A.REGDTE,    A.BUD_REQ_NO,  A.ROWNO,' + #13
         + '             A.AGRE_STEP, A.AGRENO,     A.VENDOR,    D.DEPT_NM,   V.VENDOR_NM,   AC.ACCT_NM' + #13
         + '    ORDER BY BUD_CD, ACCT_CD, COST_UNT, BUD_DTE, AGRENO ' + #13;
      {
          sql.Add('  SELECT A.BUD_DTE              BUD_DTE,                                     	    		   ');
          sql.Add(' 	      A.BUD_SEQ              BUD_SEQ   ,                                               ');
          sql.Add(' 	      B.FIS_YR	             FIS_YR	  ,	                                               ');
          sql.Add(' 	      B.HOSPI	               HOSPI	  ,	                                               ');
          sql.Add('         B.COST_UNT	           COST_UNT  ,	                                             ');
          sql.Add('         B.BUD_CD	             BUD_CD	  ,                                                ');
          sql.Add('         B.ACCT_CD	             ACCT_CD	  ,	 		                                         ');
          sql.Add('         A.BUD_SEQNO	           BUD_SEQNO ,	 		                                         ');
          sql.Add('         A.FIS_MONTH	           FIS_MONTH ,	                                             ');
          sql.Add('         A.REGDTE	             REGDTE	  ,	 		                                           ');
          sql.Add('         A.BUD_REQ_NO	         BUD_REQ_NO,	 		                                         ');
          sql.Add('         A.ROWNO                ROWNO     ,                                               ');
          sql.Add('         A.AGRE_STEP	           AGRE_STEP ,                                               ');
          sql.Add('         A.AGRENO               AGRENO	  ,                                                ');
          sql.Add('         A.VENDOR	             VENDOR    ,                                               ');
          sql.Add('         ISNULL(SUM(A.ESTI_MONY),0)	ESTI_MONY,	 		                                     ');
          sql.Add('         ISNULL(SUM(A.USED_MONY),0)	USED_MONY, 		                                       ');
          sql.Add('         CASE COUNT(B.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)                                   ');
          sql.Add('                                      ELSE MAX(A.TITLE) + ''외'' + CONVERT(VARCHAR(40),   ');
          sql.Add('                                           COUNT(B.ACCT_CD) -1) + ''건'' END TITLE,       ');
          sql.Add('         A.BUD_DTE                   OLD_BUD_DTE  ,                                       ');
          sql.Add('         B.COST_UNT	                OLD_COST_UNT ,	                                     ');
          sql.Add('         B.BUD_CD	                  OLD_BUD_CD   ,                                       ');
          sql.Add('         B.ACCT_CD	                  OLD_ACCT_CD  ,	 	                                   ');
          sql.Add('         ISNULL(SUM(A.ESTI_MONY),0)  OLD_EST1     ,                                       ');
          sql.Add('         ISNULL(SUM(A.USED_MONY),0)  OLD_USED                                             ');
          // 총잔액을 구하기 위해서 실행테이블을 기준으로 해서 계정을 읽어온다. (04-12-13)
          sql.Add(' 	  FROM GCBGAGRT A, (SELECT DISTINCT HOSPI, FIS_YR, BUD_CD, COST_UNT, ACCT_CD           ');
          Sql.Add('                         FROM GCBGEXTT WHERE FIS_YR = SUBSTRING(''' + st_Regdt1 + ''',1,4)    ');
          Sql.Add('                                         AND BUD_CD LIKE rtrim(''' + st_BudCd + ''')+''%'' ) B');
          sql.Add('    WHERE A.FIS_YR   =* B.FIS_YR                                                          ');
          sql.Add('      AND A.COST_UNT =* B.COST_UNT                                                        ');
          sql.Add('      AND A.ACCT_CD  =* B.ACCT_CD                                                         ');
          sql.Add('      AND A.BUD_CD   =* B.BUD_CD                                                          ');
          sql.Add('      AND A.HOSPI    =* B.HOSPI                                                           ');
          sql.Add('      AND A.BUD_DTE BETWEEN ''' + st_Regdt1 + ''' AND ''' + st_Regdt2 + '''               ');
          sql.Add(' 	   AND A.COST_UNT   LIKE rtrim(''' + st_CostUnt + ''') + ''%''                         ');
          sql.Add(' 	   AND A.BUD_CD     LIKE rtrim(''' + st_Budcd + ''') + ''%''                           ');
          sql.Add('      AND ( B.ACCT_CD  IN ( SELECT A.ACCT_CD                                              ');
          sql.Add('                              FROM GCCACCTT A,                                            ');
          sql.Add('                                 ( SELECT ACCT0, ACCT1, ACCT2, ACCT3, ACCT4, ACCT5 from GCCACCTT_CON WHERE ACCT_CD = ''' + st_acct + ''') V  ');
          sql.Add('                                    WHERE A.ACCT_CD IN (V.ACCT0, V.ACCT1, V.ACCT2, V.ACCT3, V.ACCT4, V.ACCT5)  ');
          sql.Add('                                      AND A.IN_ACCT_YN = ''Y'' )');
          sql.Add('             OR                                                                           ');
          if Length(Trim(st_acct)) = 0 then begin
            sql.Add('       B.ACCT_CD   IN (                                                                 ');
            sql.Add('                      SELECT A.ACCT_CD                                                  ');
            sql.Add('                        FROM GCCACCTT_CON A, GCCACCTT B                                 ');
            sql.Add('                       WHERE A.ACCT_CD Like ''%''                                       ');
            sql.Add('                         AND A.ACCT_CD = B.ACCT_CD                                      ');
            sql.Add('                         AND B.IN_ACCT_YN = ''Y'')                                      ');
            sql.Add(' )                                                                                      ');
          end
          else begin
            sql.Add(' B.ACCT_CD   IN (                                                                       ');
            sql.Add('                      SELECT A.ACCT_CD                                                  ');
            sql.Add('                        FROM GCCACCTT_CON A, GCCACCTT B                                 ');
            sql.Add('                       WHERE A.ACCT_CD Like rtrim(''' + st_Acct + ''')+''%''                ');
            sql.Add('                         AND A.ACCT_CD = B.ACCT_CD                                      ');
            sql.Add('                         AND B.IN_ACCT_YN = ''Y'')                                      ');
            sql.Add(' )                                                                                      ');
          end;
          sql.Add(' 	 AND A.AGRE_STEP BETWEEN ''' + st_Arge_step1 + '''  AND ''' + st_Arge_step2 + '''      ');
          sql.Add('    AND ISNULL(A.BUD_REQ_NO,''%'') LIKE rtrim(''' + st_Bud_req_no + ''') + ''%''          ');
          sql.Add('  GROUP BY A.BUD_DTE, A.BUD_SEQ, B.FIS_YR, B.HOSPI, B.COST_UNT,                           ');
          sql.Add('           B.BUD_CD , B.ACCT_CD, A.BUD_SEQNO, A.FIS_MONTH,                                ');
          sql.Add('           A.REGDTE , A.BUD_REQ_NO, A.ROWNO    ,                                          ');
          sql.Add('           A.AGRE_STEP , A.AGRENO , A.VENDOR                                              ');
          // 실행예산엔 없고 예산추산정보에만 있을수 있으므로 아우터조인을 양쪽을 걸어서 union을 한다. (04-12-13)
          sql.Add(' UNION                                                                                    ');
          sql.Add('  SELECT A.BUD_DTE              BUD_DTE,	    		                                         ');
          sql.Add(' 	      A.BUD_SEQ              BUD_SEQ   ,                                               ');
          sql.Add(' 	      A.FIS_YR	             FIS_YR	  ,	                                               ');
          sql.Add(' 	      A.HOSPI	               HOSPI	  ,	                                               ');
          sql.Add('         A.COST_UNT	           COST_UNT  ,	                                             ');
          sql.Add('         A.BUD_CD	             BUD_CD	  ,                                                ');
          sql.Add('         A.ACCT_CD	             ACCT_CD	  ,	 		                                         ');
          sql.Add('         A.BUD_SEQNO	           BUD_SEQNO ,	 		                                         ');
          sql.Add('         A.FIS_MONTH	           FIS_MONTH ,	                                             ');
          sql.Add('         A.REGDTE	             REGDTE	  ,	 		                                           ');
          sql.Add('         A.BUD_REQ_NO	         BUD_REQ_NO,	 		                                         ');
          sql.Add('         A.ROWNO                ROWNO     ,                                               ');
          sql.Add('         A.AGRE_STEP	           AGRE_STEP ,                                               ');
          sql.Add('         A.AGRENO               AGRENO	  ,                                                ');
          sql.Add('         A.VENDOR	             VENDOR    ,                                               ');
          sql.Add('         ISNULL(SUM(A.ESTI_MONY),0)	ESTI_MONY,	 		                                     ');
          sql.Add('         ISNULL(SUM(A.USED_MONY),0)	USED_MONY, 		                                       ');
          sql.Add('         CASE COUNT(A.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)                                   ');
          sql.Add('                                      ELSE MAX(A.TITLE) + ''외'' + CONVERT(VARCHAR(40),   ');
          sql.Add('                                           COUNT(A.ACCT_CD) -1) + ''건'' END TITLE,       ');
          sql.Add('         A.BUD_DTE                   OLD_BUD_DTE  ,                                       ');
          sql.Add('         A.COST_UNT	                OLD_COST_UNT ,	                                     ');
          sql.Add('         A.BUD_CD	                  OLD_BUD_CD   ,                                       ');
          sql.Add('         A.ACCT_CD	                  OLD_ACCT_CD  ,	 	                                   ');
          sql.Add('         ISNULL(SUM(A.ESTI_MONY),0)  OLD_EST1     ,                                       ');
          sql.Add('         ISNULL(SUM(A.USED_MONY),0)  OLD_USED                                             ');
          // 총잔액을 구하기 위해서 실행테이블을 기준으로 해서 계정을 읽어온다. (04-12-13)
          sql.Add(' 	  FROM GCBGAGRT A, (SELECT DISTINCT HOSPI, FIS_YR, BUD_CD, COST_UNT, ACCT_CD           ');
          Sql.Add('                         FROM GCBGEXTT WHERE FIS_YR = SUBSTRING(''' + st_Regdt1 + ''',1,4)    ');
          Sql.Add('                                         AND BUD_CD LIKE rtrim(''' + st_BudCd + ''')+''%'' ) B');
          sql.Add('    WHERE A.FIS_YR   *= B.FIS_YR                                                          ');
          sql.Add('      AND A.COST_UNT *= B.COST_UNT                                                        ');
          sql.Add('      AND A.ACCT_CD  *= B.ACCT_CD                                                         ');
          sql.Add('      AND A.BUD_CD   *= B.BUD_CD                                                          ');
          sql.Add('      AND A.HOSPI    *= B.HOSPI                                                           ');
          sql.Add('      AND A.BUD_DTE BETWEEN ''' + st_Regdt1 + ''' AND ''' + st_Regdt2 + '''               ');
          sql.Add(' 	   AND A.COST_UNT   LIKE rtrim(''' + st_CostUnt + ''') + ''%''                         ');
          sql.Add(' 	   AND A.BUD_CD     LIKE rtrim(''' + st_Budcd + ''') + ''%''                           ');
          sql.Add('      AND ( A.ACCT_CD  IN ( SELECT A.ACCT_CD                                              ');
          sql.Add('                              FROM GCCACCTT A,                                            ');
          sql.Add('                                 ( SELECT ACCT0, ACCT1, ACCT2, ACCT3, ACCT4, ACCT5 from GCCACCTT_CON WHERE ACCT_CD = ''' + st_acct + ''') V  ');
          sql.Add('                                    WHERE A.ACCT_CD IN (V.ACCT0, V.ACCT1, V.ACCT2, V.ACCT3, V.ACCT4, V.ACCT5)  ');
          sql.Add('                                      AND A.IN_ACCT_YN = ''Y'' )');
          sql.Add('             OR                                                                           ');
          if Length(Trim(st_acct)) = 0 then begin
            sql.Add('       A.ACCT_CD   IN (                                                                 ');
            sql.Add('                      SELECT A.ACCT_CD                                                  ');
            sql.Add('                        FROM GCCACCTT_CON A, GCCACCTT B                                 ');
            sql.Add('                       WHERE A.ACCT_CD Like ''%''                                       ');
            sql.Add('                         AND A.ACCT_CD = B.ACCT_CD                                      ');
            sql.Add('                         AND B.IN_ACCT_YN = ''Y'')                                      ');
            sql.Add(' )                                                                                      ');
          end
          else begin
            sql.Add(' A.ACCT_CD   IN (                                                                       ');
            sql.Add('                      SELECT A.ACCT_CD                                                  ');
            sql.Add('                        FROM GCCACCTT_CON A, GCCACCTT B                                 ');
            sql.Add('                       WHERE A.ACCT_CD Like rtrim(''' + st_Acct + ''')+''%''                ');
            sql.Add('                         AND A.ACCT_CD = B.ACCT_CD                                      ');
            sql.Add('                         AND B.IN_ACCT_YN = ''Y'')                                      ');
            sql.Add(' )                                                                                      ');
          end;
          sql.Add(' 	 AND A.AGRE_STEP BETWEEN ''' + st_Arge_step1 + '''  AND ''' + st_Arge_step2 + '''      ');
          sql.Add('    AND ISNULL(A.BUD_REQ_NO,''%'') LIKE rtrim(''' + st_Bud_req_no + ''') + ''%''          ');
          sql.Add('  GROUP BY A.BUD_DTE, A.BUD_SEQ, A.FIS_YR, A.HOSPI, A.COST_UNT,                           ');
          sql.Add('           A.BUD_CD , A.ACCT_CD, A.BUD_SEQNO, A.FIS_MONTH,                                ');
          sql.Add('           A.REGDTE , A.BUD_REQ_NO, A.ROWNO    ,                                          ');
          sql.Add('           A.AGRE_STEP , A.AGRENO , A.VENDOR                                              ');
          sql.Add('  ORDER BY BUD_CD, ACCT_CD, COST_UNT, BUD_DTE                                             ');
      }
   end;
end;

procedure pc_gca_sel_GCBGAGRT3_Select(cdset : TADOQuery; st_Regdt1, st_Regdt2, st_acct,
   st_CostUnt, st_Budcd, st_Arge_step1, st_Arge_step2, st_Bud_seq, st_Bud_req_no : string);
begin
   with cdset do
   begin
      CLose;
      sql.Clear;
      SQL.Text := ' SELECT A.BUD_DTE                        BUD_DTE,' + #13
         + '          A.BUD_SEQ                        BUD_SEQ,' + #13
         + '          A.FIS_YR                         FIS_YR,' + #13
         + '          A.HOSPI                          HOSPI,' + #13
         + '          A.COST_UNT                       COST_UNT,' + #13
         + '          ISNULL(D.DEPT_NM, A.COST_UNT)    COST_UNT_NM,' + #13
         + '          A.BUD_CD                         BUD_CD,' + #13
         + '          A.ACCT_CD                        ACCT_CD,' + #13
         + '          ISNULL(AC.ACCT_NM, A.ACCT_CD)    ACCT_NM,' + #13
         + '          A.BUD_SEQNO                      BUD_SEQNO,' + #13
         + '          A.FIS_MONTH                      FIS_MONTH,' + #13
         + '          A.REGDTE                         REGDTE,' + #13
         + '          A.BUD_REQ_NO                     BUD_REQ_NO,' + #13
         + '          A.ROWNO                          ROWNO,' + #13
         + '          A.AGRE_STEP                      AGRE_STEP,' + #13
         + '          A.AGRENO                         AGRENO,' + #13
         + '          A.VENDOR                         VENDOR,' + #13
         + '          ISNULL(V.VENDOR_NM, A.VENDOR)    VENDOR_NM,' + #13
         + '          SUM(ISNULL(A.ESTI_MONY,0) * (CASE WHEN A.BUD_CD = ''1'' AND AC.CD_YN = ''D'' THEN -1 ELSE 1 END)) ESTI_MONY,' + #13
         + '          SUM(ISNULL(A.USED_MONY,0) * (CASE WHEN A.BUD_CD = ''1'' AND AC.CD_YN = ''D'' THEN -1 ELSE 1 END)) USED_MONY,' + #13
         + '          CASE COUNT(A.ACCT_CD) WHEN 1 THEN MAX(A.TITLE)' + #13
         + '                                       ELSE MAX(A.TITLE) + ''외'' + CONVERT(VARCHAR(40),' + #13
         + '                                            COUNT(A.ACCT_CD) -1) + ''건'' END TITLE' + #13
         + '     FROM GCBGAGRT A, GCCACCTT AC, CCDEPART D, GEVNDIFT V' + #13
         + '    WHERE A.BUD_DTE     BETWEEN ''' + Trim(st_Regdt1) + ''' AND ''' + Trim(st_Regdt2) + '''' + #13
         + '      AND A.COST_UNT    LIKE ''' + Trim(st_CostUnt) + '%''' + #13
         + '      AND AC.BUD_CD     LIKE ''' + Trim(st_Budcd) + '%''' + #13
         + '      AND A.ACCT_CD     =    AC.ACCT_CD' + #13
         + '      AND AC.IN_ACCT_YN =    ''Y''' + #13
         + '      AND AC.ACCT_CD    LIKE ''' + Trim(st_Acct) + '%''' + #13
         + '      AND A.COST_UNT   *=    D.DEPT_CD' + #13
         + '      AND ISNULL(V.VALID, ''Y'') <> ''N''' + #13
         + '      AND A.VENDOR     *= V.BIZSNO' + #13
         + '      AND ISNULL(A.USED_MONY,0) = 0 ' + #13
         + '      AND A.AGRE_STEP   BETWEEN ''' + Trim(st_Arge_step1) + ''' AND ''' + Trim(st_Arge_step2) + '''' + #13
         + '      AND ISNULL(A.BUD_REQ_NO,'''') LIKE ''' + Trim(st_Bud_req_no) + '%''' + #13
         + '    GROUP BY A.BUD_DTE,   A.BUD_SEQ,    A.FIS_YR,    A.HOSPI,     A.COST_UNT,    A.BUD_CD,    ' + #13
         + '             A.ACCT_CD,   A.BUD_SEQNO,  A.FIS_MONTH, A.REGDTE,    A.BUD_REQ_NO,  A.ROWNO,' + #13
         + '             A.AGRE_STEP, A.AGRENO,     A.VENDOR,    D.DEPT_NM,   V.VENDOR_NM,   AC.ACCT_NM' + #13
         + '    ORDER BY BUD_CD, ACCT_CD, COST_UNT, BUD_DTE, AGRENO ' + #13;
   end;
end;

//------------------------------------------------------------------------------
// 장비보유현황, 장비과별현황

procedure pc_EquipMent_BoyuDis(cdset : TADOQuery; st_Hospi, st_MgtNo, st_Deptcd,
   st_Icqdte1, st_Icadte2, st_IassetFcd, st_Icont_cd : string);
begin
   st_MgtNo := Trim(st_MgtNo) + '%';
   st_Deptcd := Trim(st_Deptcd) + '%';
   st_IassetFcd := Trim(st_IassetFcd) + '%';
   st_Icont_cd := Trim(st_Icont_cd) + '%';

   with cdset do
   begin
      sql.Clear;
      sql.add(' SELECT  A.MGTNO			                     MGTNO	,                ');
      sql.add(' 	      B.ACQ_DTE		                     ACQ_DTE	,              ');
      sql.add(' 	      A.ASSET_OPER_DEPT	               ASSET_OPER_DEPT,        ');
      sql.add(' 	      F.DEPT_NM                        ASSET_OPER_NM  ,        ');
      sql.add(' 	      A.ASSET_USE_DEPT	               ASSET_USE_DEPT	,        ');
      sql.add(' 	      G.DEPT_NM                        ASSET_USE_NM   ,        ');
      sql.add(' 	      B.MODEL_NM		                   MODEL_NM,               ');
      sql.add(' 	      B.SZ			                       SZ	,                    ');
      sql.add(' 	      B.UNT			                       UNT ,                   ');
      //    sql.add(' 	      H.ACQ_PRC	                       ACQ_PRC ,               ');
      sql.add(' 	      B.ACQ_PRC	                       ACQ_PRC ,               ');
      sql.add(' 	      B.ASSET_ACQ_CD		               ASSET_ACQ_CD,           ');
      sql.add(' 	      D.CODNAME                        ASSET_ACQ_NM,           ');
      sql.add(' 	      A.ASSET_FRCT_CD                  ASSET_FRCT_CD,          ');
      sql.add(' 	      E.CODNAME                        ASSET_FRCT_NM,          ');
      sql.add(' 	      C.FIS_YR                         FIS_YR      ,           ');
      sql.add(' 	      C.COST_UNT                       COST_UNT    ,           ');
      sql.add(' 	      C.REASON                         REASON      ,           ');
      sql.add(' 	      C.PURPOSE                        PURPOSE     ,           ');
      sql.add(' 	      C.COMMENTS                       COMMENTS    ,           ');
      sql.add(' 	      C.BUD_AGRE_NO                    BUD_AGRE_NO ,           ');
      sql.add(' 	      SUBSTRING(C.BUD_AGRE_NO,1,8)     BUD_DTE   ,             ');
      sql.add(' 	      C.CONT_CD                        CONT_CD     ,           ');
      sql.add(' 	      F.HSP_CLS                        HOSPI       ,           ');
      sql.add(' 	      ISNULL(I.MAKER_NM, B.MAKER_CD)   MAKER_NM                ');
      sql.add('   FROM  GCBMBADT  C,                                             ');
      sql.add('        (SELECT CCD, CODNAME                                      ');
      sql.add('           FROM CCCODEST                                          ');
      sql.add('          WHERE CODEGUBN = ''112'') D,                            ');
      sql.add('        (SELECT CCD, CODNAME                                      ');
      sql.add('           FROM CCCODEST                                          ');
      sql.add('          WHERE CODEGUBN = ''119'') E,                            ');
      sql.add('         CCDEPART  F,                                             ');
      sql.add('         CCDEPART  G,                                             ');
      sql.add('         GEMANCOT  I,                                             ');
      //    sql.add('        (SELECT MGTNO, MIN(SEQNO)  SEQNO, SUM(ACQ_PRC)  ACQ_PRC   ');
      //    sql.add('           FROM GCFXASDT                                          ');
      //    sql.add('          WHERE DEAL_DTE IS NULL                                  ');
      //    sql.add('            AND ACCT_CD = '''+MEDICALTOOL_ACCTCD+'''                               ');
      //    sql.add('          GROUP BY MGTNO ) H,                                     ');
      sql.add('         GCFXASDT  B,                                             ');
      sql.add('         GCFXASTT  A                                              ');
      sql.add('   WHERE C.HOSPI           = ''' + st_Hospi + '''                 ');
      sql.add(' 	  AND	A.MGTNO           LIKE ''' + st_MgtNo + '''              ');
      sql.add('     AND A.ASSET_OPER_DEPT LIKE ''' + st_Deptcd + '''             ');
      sql.add('     AND	B.ACQ_DTE         BETWEEN ''' + st_Icqdte1 + '''         ');
      sql.Add('     AND ''' + st_Icadte2 + '''                                   ');
      sql.add('     AND ( A.ASSET_FRCT_CD LIKE ''' + st_IassetFcd + '''          ');
      sql.add('      OR   ISNULL(A.ASSET_FRCT_CD,''*'') = ''*'' )                ');
      sql.add('     AND A.ACCT_CD = ''' + MEDICALTOOL_ACCTCD + '''                                    ');
      sql.add('     AND B.ACCT_CD = ''' + MEDICALTOOL_ACCTCD + '''                                    ');
      sql.add('     AND B.MGTNO   = A.MGTNO                                      ');
      //    sql.add('     AND B.MGTNO   = H.MGTNO                                      ');
      //    sql.add('     AND B.SEQNO   = H.SEQNO                                      ');
      sql.add('     AND C.BUD_AGRE_NO =* B.BUD_AGRE_NO                           ');
      sql.add('     AND C.BUD_AGRE_NO =* B.BUD_AGRE_NO                           ');
      sql.add('     AND C.BUD_AGRE_NO > ''''                                     ');
      sql.add('     AND ISNULL(C.CONT_CD, ''1'') LIKE ''' + st_Icont_cd + '''    ');
      sql.add('     AND D.CCD         =* B.ASSET_ACQ_CD                          ');
      sql.add('     AND E.CCD         =* A.ASSET_FRCT_CD                         ');
      sql.add('     AND F.DEPT_CD     =* A.ASSET_OPER_DEPT                       ');
      sql.add('     AND G.DEPT_CD     =* A.ASSET_USE_DEPT                        ');
      sql.add('     AND I.MAKER_CD    =* B.MAKER_CD                              ');
      sql.add(' ORDER BY F.HSP_CLS, F.DEPT_NM, B.ACQ_DTE                         ');

   end;
end;

// 장비도입현황

procedure pc_EquipMent_Display(cdset : TADOQuery; st_Yr, st_CostUnt : string);
begin
   st_CostUnt := Trim(st_CostUnt) + '%';

   with cdset do
   begin
      sql.Clear;
      sql.add('  SELECT  DISTINCT                                                                                     ');
      sql.add('           F.FIS_YR                                      FIS_YR      ,                                 ');
      sql.add('           F.COST_UNT                                    COST_UNT    ,                                 ');
      sql.add('           C.DEPT_NM                                     COST_NM     ,                                 ');
      sql.add('           F.HOSPI                                       HOSPI       ,                                 ');
      sql.add('           D.CODNAME                                     HOSPI_NM    ,                                 ');
      sql.add('           F.PRIOR_SEQ                                   PRIOR_SEQ   ,                                 ');
      sql.add('           F.RNK                                         RNK         ,                                 ');
      sql.add('           F.MED_EQUIP_NM                                MED_EQUIP_NM,                                 ');
      sql.add('           H.CODNAME                                     CUR_CD      ,                                 ');
      sql.add('           F.QTY                                         QTY         ,                                 ');
      sql.add('           FLOOR(ISNULL(F.REQ_MONY,0)/1000)              REQ_MONY    ,                                 ');
      sql.add('           FLOOR(ISNULL(F.ALLO_MONY,0)/1000)             ALLO_MONY   ,                                 ');
      sql.add('           CASE ISNULL(F.BUY_REQ_NO, '' '') WHEN '' '' THEN '' ''                                      ');
      sql.add('                ELSE SUBSTRING(F.BUY_REQ_NO,1,1)+''-''+STR_REPLACE(SUBSTRING(F.BUY_REQ_NO,2,5),''-'','' '')+''-''+');
      sql.add('                     SUBSTRING(F.BUY_REQ_NO,7,4)+''-''+SUBSTRING(F.BUY_REQ_NO,11,5) END  BUY_REQ_NO,   ');
      sql.add('           F.CONT_CD                                     CONT_CD     ,                                 ');
      sql.add('           F.REASON                                      REASON      ,                                 ');
      sql.add('           F.PURPOSE                                     PURPOSE     ,                                 ');
      sql.add('           F.COMMENTS                                    COMMENTS    ,                                 ');
      sql.add('           CASE ISNULL(G.MGTNO,''*'') WHEN ''*'' THEN                                                  ');
      sql.add('                CASE ISNULL(B.CONT_NO,''*'') WHEN  ''*'' THEN                                          ');
      sql.add('                     CASE ISNULL(A.ACPTNO,''*'') WHEN ''*'' THEN                                       ');
      sql.add('                          CASE ISNULL(A.MSG_REQ_NO,''*'') WHEN ''*'' THEN                              ');
      sql.add('                               CASE ISNULL(F.BUD_AGRE_NO,''*'') WHEN ''*'' THEN ''예산과 검토중''      ');
      sql.add('                                                  ELSE CASE F.AGRE_MONY WHEN 0 THEN ''예산과 보류중''  ');
      sql.add('                                                                        ELSE ''의공학과 검토중'' END   ');
      sql.add('                               END                                                                     ');
      sql.add('                          ELSE ''구매과 접수중'' END                                                   ');
      sql.add('                     ELSE ''구매과 계약중'' END                                                        ');
      sql.add('                ELSE ''장비 도입중'' END                                                               ');
      sql.add('           ELSE ''장비설치완료'' END                     STATUS ,                                      ');
      sql.add('                                                                                                       ');
      sql.add('           CASE ISNULL(F.BUD_AGRE_NO, '' '') WHEN '' '' THEN '' ''                                     ');
      sql.add('                ELSE SUBSTRING(F.BUD_AGRE_NO,1,8)+''-''+SUBSTRING(F.BUD_AGRE_NO,9,5) END BUD_AGRE_NO,  ');
      sql.add('           CASE ISNULL(F.BUD_AGRE_NO, '' '') WHEN '' '' THEN  '' ''                                    ');
      sql.add('                ELSE SUBSTRING(F.BUD_AGRE_NO,1,4)+''-''+SUBSTRING(F.BUD_AGRE_NO,5,2) + ''-'' +         ');
      sql.add('                                                        SUBSTRING(F.BUD_AGRE_NO,7,2) END BUD_DTE,      ');
      sql.add('           ISNULL(F.AGRE_QTY,0)                             AGRE_QTY    ,                              ');
      sql.add('           ISNULL(F.AGRE_MONY /1000,0)                      AGRE_MONY   ,                              ');
      sql.add('           A.MTR_NO                                      MTR_NO      ,                                 ');
      sql.add('           A.AUTH_QTY                                    AUTH_QTY    ,                                 ');
      sql.add('           A.MSG_REQ_NO                                MSG_REQ_NO  ,                                   ');
      sql.add('           A.ACPTNO                                      ACPT_NO     ,                                 ');
      sql.add('           B.CNSLT_NO                                    CNSLT_NO    ,                                 ');
      sql.add('           B.BID_NO                                      BID_NO      ,                                 ');
      sql.add('           B.CONT_NO                                     CONT_NO     ,                                 ');
      sql.add('           B.PUTIN_NO                                    PUTIN_NO    ,                                 ');
      sql.add('           G.MGTNO                                       MGTNO                                         ');
      sql.add('  FROM GCBMBADT F,                                                                                     ');
      sql.add('       (SELECT CCD, CODNAME, ISNULL(CONVERT(NUMERIC(10), ETC),0)   EXC_RAT                             ');
      sql.add('          FROM CCCODEST                                                                                ');
      sql.add('         WHERE CODEGUBN = ''157'') H,                                                                  ');
      sql.add('       (SELECT MGTNO, BUD_AGRE_NO                                                                      ');
      sql.add('          FROM GCFXASDT                                                                                ');
      // SQL문 수정 (2005-02-14)
      sql.add('         WHERE ISNULL(rtrim(BUD_AGRE_NO),''*'') <> ''*'') G ,                                          ');
      sql.add('       ( SELECT SUBSTRING(A.ACPTNO, 1, 1) + ''-'' +                                                    ');
      sql.add('                STR_REPLACE(SUBSTRING(A.ACPTNO, 2, 5), ''-'', '' '') + ''-'' +                         ');
      sql.add('                SUBSTRING(A.ACPTNO, 7, 4) + ''-'' + SUBSTRING(A.ACPTNO, 11,5) ACPTNO ,                 ');
      sql.add('                B.BUY_CLS + ''-'' +                                                                    ');
      sql.add('                REPLICATE('' '',5-CHAR_LENGTH(LTRIM(RTRIM(B.DEPT_CD))))+LTRIM(RTRIM(B.DEPT_CD))+''-''+B.YR+''-''+');
      sql.add('                CONVERT(VARCHAR(10), B.SEQ)                               MSG_REQ_NO,                  ');
      sql.add('                B.ASSET_CLS                                               ASSET_CLS,                   ');
      sql.add('                B.MTR_CD                                                  MTR_CD,                      ');
      sql.add('                B.MTR_SUBCD                                               MTR_SUBCD,                   ');
      sql.add('                A.BUD_AGRE_NO                                             BUD_AGRE_NO,                 ');
      sql.add('                A.YR                                                      YR,                          ');
      sql.add('                (B.ASSET_CLS+''-''+B.MTR_CD+''-''+B.MTR_SUBCD)            MTR_NO  ,                    ');
      sql.add('                B.AUTH_QTY                                                AUTH_QTY                     ');
      sql.add('           FROM GEBRCMST A,                                                                            ');
      sql.add('                GEBRDEST B                                                                             ');
      sql.add('          WHERE B.BUY_CLS       = A.BUY_CLS                                                            ');
      sql.add('            AND B.DEPT_CD       = A.DEPT_CD                                                            ');
      sql.add('            AND B.YR            = A.YR                                                                 ');
      sql.add('            AND B.SEQ           = A.SEQ                                                                ');
      // SQL문 수정 (2005-02-14)
      sql.add('            AND ISNULL(rtrim(A.BUD_AGRE_NO),''*'') <> ''*''                                            ');
      sql.add('            AND B.ACCT_CD       = ''' + MEDICALTOOL_ACCTCD + '''  ) A,                                                      ');
      sql.add('       ( SELECT                                                                                        ');
      sql.add('                C.ASSET_CLS     ASSET_CLS,                                                             ');
      sql.add('                C.MTR_CD        MTR_CD,                                                                ');
      sql.add('                C.MTR_SUBCD     MTR_SUBCD,                                                             ');
      sql.add('                D.CNSLT_NO                                                CNSLT_NO,                    ');
      sql.add('                D.BID_NO                                                  BID_NO  ,                    ');
      sql.add('                (D.CONT_SEND_CD+''-''+D.DEPT_CD+''-''+D.YR+''-''+CONVERT(VARCHAR(5),D.SEQ)) CONT_NO ,  ');
      sql.add('                D.PUTIN_NO                                                PUTIN_NO,                    ');
      sql.add('                SUBSTRING(C.ACPTNO, 1, 1) + ''-'' +                                                    ');
      sql.add('                STR_REPLACE(SUBSTRING(C.ACPTNO, 2, 5), ''-'', '' '') + ''-'' +                         ');
      sql.add('                SUBSTRING(C.ACPTNO, 7, 4) + ''-'' +                                                    ');
      sql.add('                SUBSTRING(C.ACPTNO, 11,5)                                    ACPTNO                    ');
      sql.add('           FROM GECDDETT C,                                                                            ');
      sql.add('                GECDCMNT D                                                                             ');
      sql.add('          WHERE D.CONT_SEND_CD  = ''N''                                                                ');
      sql.add('            AND C.CONT_SEND_CD  = D.CONT_SEND_CD                                                       ');
      sql.add('            AND C.DEPT_CD       = D.DEPT_CD                                                            ');
      sql.add('            AND C.YR            = D.YR                                                                 ');
      sql.add('            AND C.SEQ           = D.SEQ    ) B,                                                        ');
      sql.add('       CCDEPART C, CCCODEST D                                                                          ');
      sql.add(' WHERE F.FIS_YR      = ''' + st_Yr + '''                                                               ');
      sql.add('   AND F.COST_UNT    LIKE ''' + st_CostUnt + '''                                                       ');
      sql.add('   AND F.CHK_YN      = ''Y''                                                                           ');
      sql.add('   AND H.CCD         =* F.CUR_CD                                                                       ');
      sql.add('   AND C.DEPT_CD     =* F.COST_UNT                                                                     ');
      sql.add('   AND D.CODEGUBN    = ''101''                                                                         ');
      sql.add('   AND D.CCD         =* F.HOSPI                                                                        ');
      sql.add('   AND G.BUD_AGRE_NO =* F.BUD_AGRE_NO                                                                  ');
      sql.add('   AND A.BUD_AGRE_NO =* F.BUD_AGRE_NO                                                                  ');
      sql.add('   AND A.YR          =* F.FIS_YR                                                                       ');
      sql.add('   AND B.ASSET_CLS   =* A.ASSET_CLS                                                                    ');
      sql.add('   AND B.MTR_CD      =* A.MTR_CD                                                                       ');
      sql.add('   AND B.MTR_SUBCD   =* A.MTR_SUBCD                                                                    ');
      sql.add('   AND B.ACPTNO      =* A.ACPTNO                                                                       ');
      sql.add(' ORDER BY D.CODNAME, C.DEPT_NM                                                                         ');
   end;
end;

procedure pc_Budget_Display(cdset : TADOQuery; st_Yr, st_CostUnt,
   st_Acctcd, st_Budcd, st_From, st_To : string);
var
   wS_MON : string;
   wE_MON : string;
   wS_DTE : string;
   wE_DTE : string;
begin
   st_CostUnt := Trim(st_CostUnt) + '%';
   // 무조건 '비용'계정이면 안되므로 모든조건으로 수정함..(04-10-13)
   st_Budcd := '%';
   st_Acctcd := Trim(st_Acctcd) + '%';

   // 분기
   wS_MON := Format('%2.2d', [Trunc((StrToInt(st_From) - 1) / 3) * 3 + 1]);
   wE_MON := Format('%2.2d', [Trunc((StrToInt(st_To) - 1) / 3) * 3 + 3]);

   wS_DTE := st_Yr + wS_MON + '01';
   wE_DTE := st_Yr + wE_MON + '31';

   with cdset do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select ISNULL(sum(a.ALLO_MONY),0)    ALLO_MONY,                                                                 ' + #13
         + '        ISNULL(sum(b.ESTI_MONY),0)    ESTI_MONY,                                                                        ' + #13
         + '        ISNULL(sum(c.BASE_BUD ),0)    BASE_BUD ,                                                                        ' + #13
         + '        ISNULL(sum(d.ESTI_MONY),0)    Q_ESTI_MONY                                                                       ' + #13
         // 연간예산  사용가능액 + #13
      + '  from (                                                                                                                   ' + #13
         + '         select A.FIS_YR  ,                                                                                             ' + #13
         + '                A.COST_UNT,                                                                                             ' + #13
         + '                A.BUD_CD  ,                                                                                             ' + #13
         + '                A.ACCT_CD ,                                                                                             ' + #13
         + '                SUM((ISNULL(A.BASE_BUD,0) + ISNULL(A.ADD_BUD,0) + ISNULL(A.TRANS_BUD,0))                                ' + #13
         + '                * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) ALLO_MONY                   ' + #13
         + '           from GCBGEXTT A, GCCACCTT C                                                                                  ' + #13
         + '          where A.FIS_YR = ''' + st_Yr + '''                                                                            ' + #13
         + '            and A.COST_UNT like (CASE ''' + st_Acctcd + ''' WHEN ''' + MEDICALTOOL_ACCTCD + '%'' THEN ''' + gsBE + '''  ' + #13
         + '                               ELSE ''' + st_CostUnt + ''' END)                                                         ' + #13
         + '            and A.BUD_CD   like ''' + st_Budcd + '''                                                                    ' + #13
         + '            and A.ACCT_CD  like ''' + st_Acctcd + '''                                                                   ' + #13
         + '            and A.ACCT_CD  = C.ACCT_CD                                                                                  ' + #13
         + '          group by A.FIS_YR, A.COST_UNT, A.BUD_CD, A.ACCT_CD                                                            ' + #13
         + '       ) a,                                                                                                             ' + #13
         // 연간예산추산 + #13
         + '       (                                                                                                                ' + #13
         + '         select FIS_YR  ,                                                                                               ' + #13
         + '                COST_UNT,                                                                                               ' + #13
         + '                BUD_CD  ,                                                                                               ' + #13
         + '                ACCT_CD ,                                                                                               ' + #13
         + '                sum(ESTI_MONY)  ESTI_MONY                                                                               ' + #13
         + '           from GCBGAGRT                                                                                                ' + #13
         + '          where FIS_YR = ''' + st_Yr + '''                                                                              ' + #13
         + '            and COST_UNT like (CASE ''' + st_Acctcd + ''' WHEN ''' + MEDICALTOOL_ACCTCD + '%'' THEN ''' + gsBE + '''    ' + #13
         + '                         ELSE ''' + st_CostUnt + ''' END)                                                               ' + #13
         + '            and BUD_CD   like ''' + st_Budcd + '''                                                                      ' + #13
         + '            and ACCT_CD  like ''' + st_Acctcd + '''                                                                     ' + #13
         + '            and AGRE_STEP  = ''3''                                                                                      ' + #13
         + '          group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD                                                                    ' + #13
         + '       ) b,                                                                                                             ' + #13
         // 분기예산  사용가능액 + #13
      + '       (                                                                                                                   ' + #13
         + '         select FIS_YR  ,                                                                                               ' + #13
         + '                COST_UNT,                                                                                               ' + #13
         + '                BUD_CD  ,                                                                                               ' + #13
         + '                ACCT_CD ,                                                                                               ' + #13
         + '                sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0)) BASE_BUD                              ' + #13
         + '           from GCBGEXTT                                                                                                ' + #13
         + '          where FIS_YR = ''' + st_Yr + '''                                                                              ' + #13
         + '            and COST_UNT like (CASE ''' + st_Acctcd + ''' WHEN ''' + MEDICALTOOL_ACCTCD + '%'' THEN ''' + gsBE + '''    ' + #13
         + '                         ELSE ''' + st_CostUnt + ''' END)                                                               ' + #13
         + '            and BUD_CD   like ''' + st_Budcd + '''                                                                      ' + #13
         + '            and ACCT_CD  like ''' + st_Acctcd + '''                                                                     ' + #13
         + '            and FIS_MONTH between ''' + wS_MON + ''' AND ''' + wE_MON + '''                                             ' + #13
         + '          group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD                                                                    ' + #13
         + '       ) c,                                                                                                             ' + #13
         // 분기예산추산 + #13
      + '       (                                                                                                                   ' + #13
         + '         select FIS_YR  ,                                                                                               ' + #13
         + '                COST_UNT,                                                                                               ' + #13
         + '                BUD_CD  ,                                                                                               ' + #13
         + '                ACCT_CD ,                                                                                               ' + #13
         + '                sum(ESTI_MONY)  ESTI_MONY                                                                               ' + #13
         + '           from GCBGAGRT                                                                                                ' + #13
         + '          where FIS_YR = ''' + st_Yr + '''                                                                              ' + #13
         + '            and COST_UNT like (CASE ''' + st_Acctcd + ''' WHEN ''' + MEDICALTOOL_ACCTCD + '%'' THEN ''' + gsBE + '''    ' + #13
         + '                         ELSE ''' + st_CostUnt + ''' END)                                                               ' + #13
         + '            and BUD_CD   like ''' + st_Budcd + '''                                                                      ' + #13
         + '            and ACCT_CD  like ''' + st_Acctcd + '''                                                                     ' + #13
         + '            and BUD_DTE  BETWEEN ''' + wS_DTE + ''' AND ''' + wE_DTE + '''                                              ' + #13
         + '            and AGRE_STEP  = ''3''                                                                                      ' + #13
         + '          group by FIS_YR,COST_UNT,BUD_CD,ACCT_CD                                                                       ' + #13
         + '       ) d                                                                                                              ' + #13
         + ' where a.FIS_YR    *= b.FIS_YR                                                                                          ' + #13
         + '   and a.COST_UNT  *= b.COST_UNT                                                                                        ' + #13
         + '   and a.BUD_CD    *= b.BUD_CD                                                                                          ' + #13
         + '   and a.ACCT_CD   *= b.ACCT_CD                                                                                         ' + #13
         + '   and a.FIS_YR    *= c.FIS_YR                                                                                          ' + #13
         + '   and a.COST_UNT  *= c.COST_UNT                                                                                        ' + #13
         + '   and a.BUD_CD    *= c.BUD_CD                                                                                          ' + #13
         + '   and a.ACCT_CD   *= c.ACCT_CD                                                                                         ' + #13
         + '   and a.FIS_YR    *= d.FIS_YR                                                                                          ' + #13
         + '   and a.COST_UNT  *= d.COST_UNT                                                                                        ' + #13
         + '   and a.BUD_CD    *= d.BUD_CD                                                                                          ' + #13
         + '   and a.ACCT_CD   *= d.ACCT_CD                                                                                         ' + #13;
   end;
end;

(*-----------------------------------------------------------------------
   함수명 : DateDiff
   개  요 : 날짜일수계산
   일  자 : 2004.05.06
   예  제 : 20030101, 20030203 = 32
 -----------------------------------------------------------------------*)

function DateDiff(sFromDate, sToDate : string) : Integer;
var
   wADOQuery : TADOQuery;
begin
   Result := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   try
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT DATEDIFF(day, CONVERT(DATE, ''' + sFromDate + '''), CONVERT(DATE, ''' + sToDate + ''')) DAY';
         Open;
      end;

      Result := wADOQuery.FieldByName('DAY').AsInteger;

   finally
      wADOQuery.Free;
   end;
end;

//------------------------------------------------------------------------------
// sYmd : st_gb가 2일경우에만 자리수를 8자리가 들어와야 한다.
// sDif : 음수이면 -연산 양수이면 더하기 연산
// sGb     : 1: 일연산
//           2: 월연산
//           3: 년연산
//------------------------------------------------------------------------------

function fc_Add_Months(sYmd : string; sDif : Integer; sGb : Integer = 1) : string;
var
   Query : TADOQuery;
begin
   // 일자검사 함수호출
   if DateFail(sYmd) = True then
   begin
      MessageDlg('일자를 확인하세요(yyyymmdd)', MtWarning, [mbok], 0);
      Exit;
   end;
   Query := TADOQuery.Create(Application);
   Query.Connection := GC7DMS.ADOConnection1;
   with Query do
   begin
      Sql.Clear;
      if sGb = 1 then
         Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(DD, :sDif, CONVERT(DATETIME, :sYmd)), 112)  sDate')
      else
         if sGb = 2 then
         Sql.Add(' SELECT CONVERT(VARCHAR(6), DATEADD(MM, :sDif, CONVERT(DATETIME, :sYmd)), 112)  sDate')
      else
         if sGb = 3 then
         Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(YY, :sDif, CONVERT(DATETIME, :sYmd)), 112)  sDate');
      Parameters.ParamByName('sDif').Value := sDif;
      Parameters.ParamByName('sYmd').Value := sYmd;

      Open;
   end;
   Result := Query.Fields[0].AsString;
end;
//------------------------------------------------------------------------------

function begin_work(aQuery : TADOQuery) : Integer;
begin
   Result := 0;
   try
      with aQuery do
      begin
         SQL.Clear;
         SQL.Text := ' BEGIN TRANSACTION ';
         ExecSQL;
      end;
      Result := 1;
   except
      Exit;
   end;
end;
//------------------------------------------------------------------------------

function commit_work(aQuery : TADOQuery) : Integer;
begin
   Result := 0;
   try
      with aQuery do
      begin
         SQL.Clear;
         SQL.Text := ' COMMIT TRANSACTION ';
         ExecSQL;
      end;
      Result := 1;
   except
      Exit;
   end;
end;
//------------------------------------------------------------------------------

function rollback_work(aQuery : TADOQuery) : Integer;
begin
   Result := 0;
   try
      with aQuery do
      begin
         SQL.Clear;
         SQL.Text := ' ROLLBACK TRANSACTION ';
         ExecSQL;
      end;
      Result := 1;
   except
      Exit;
   end;
end;

(*----------------------------------------------------------------------------
  함수개요 : 날짜의 오류여부를 CHECK하는 함수이다.
             날자는 폼맷을 넣은채로 넘겨도 상관없고, 그냥'19980101'이런식으로
             넘겨도 상관없이 CHECK해준다.
  인 자 값 : String(입력받은날짜)
  리턴구분 : 오류일 경우 True, 정상일 경우 : False
  사 용 예 : if DateFail('19981229') then MessageDlgTimer('날짜오류 !');
  ----------------------------------------------------------------------------*)

function DateFail(ADate : string) : Boolean;
var
   sValue : string;
   sDate : TDateTime;
   Idx : Integer;
begin
   Result := False;

   if ADate = '' then
      Exit;

   for Idx := 1 to Length(ADate) do
   begin
      if ((ADate[Idx] >= '0') and (ADate[Idx] <= '9')) then
         sValue := sValue + ADate[Idx];
   end;
   sValue := Copy(sValue, 1, 4) + '-' +
      Copy(sValue, 5, 2) + '-' +
      Copy(sValue, 7, 2);

   try
      sDate := StrToDateTime(sValue);
      Result := False;
   except on EConvertError do
         Result := True;
   end;
end;

{*******************************************************************************
    함수명 : SayState
    개  요 : Message Display
    사용예 : StatusBar에 해당하는 메세지를 Display한다.
*******************************************************************************}

procedure SayState(sForm : TForm; sMsg : string);
var
   MyComp : TComponent;
begin
   if sForm = nil then
      exit;
   MyComp := sForm.FindComponent('StatusBar1');
   if MyComp is TStatusbar then
      TStatusbar(MyComp).Panels[0].Text := sMsg;
end;

{*******************************************************************************
    함수명 : CreateChildForm
    개  요 : MDI Child FormCreate
    사용예 : 동일화면이 떠 있으면 앞으로 보여주고 그렇지 않으면 화면을 생성한다.
*******************************************************************************}

procedure CreateChildForm(var sFrm : TForm; sCls : TFormClass; Menu : TObject = nil);
var
   i : integer;
   MainForm : TForm;
begin
   {
      if (Menu <> nil) and (pos('Menu', Menu.ClassName) > 0) then
      begin

         if not GCCmnDMS.CreateFormCheck(TMenuItem(Menu).Name) then
         begin
            MessageDlg('☏ 접근 권한 경고!' + #13#10#13#10 +
               '해당 프로그램에 접근권한이 없습니다. ' + #13#10 +
               '관리부서로 문의 하시거나 전산실로 연락 바랍니다.  ',
               mtInformation, [mbOK], 0);
            Exit;
         end;
      end;
   }

   try
      Screen.Cursor := crHourGlass;

      MainForm := Application.MainForm;

      if (MainForm.FormStyle <> fsMDIForm) then
      begin
         MessageDlg('MDI Form 이 아닙니다.', mtWarning, [mbOk], 0);
         Exit;
      end;

      if MainForm.MDIChildCount > 0 then
      begin
         for i := 0 to MainForm.MDIChildCount - 1 do
         begin
            if MainForm.MDIChildren[i] = sFrm then
            begin
               if MainForm.MDIChildren[i].WindowState = wsMinimized then
                  MainForm.MDIChildren[i].WindowState := wsNormal
               else
                  MainForm.MDIChildren[i].BringToFront;
               Screen.Cursor := crDefault;
               Exit;
            end;
         end;
      end;

      LockWindowUpdate(Application.MainForm.Handle);

      sFrm := sCls.Create(MainForm);

      //Application.CreateForm(sCls, sFrm);

      if (Menu <> nil) and (pos('Menu', Menu.ClassName) > 0) then
         sFrm.Caption := sFrm.Name + getParentCaption(Menu);

      LockWindowUpdate(0);
      {
            // DBGrid인 경우
            // Title Click 이벤트가 없으면 Sort이벤트를 지정해준다.
            for i := 0 to sFrm.ComponentCount - 1 do
            begin
               if pos('dbgrid', LowerCase(sFrm.Components[i].ClassName)) > 0 then
               begin
                  if TDBGrid(sFrm.Components[i]).OnTitleClick = nil then
                     TDBGrid(sFrm.Components[i]).OnTitleClick := GC1000S.GridTitleClick;
               end;
            end;
      }

            // 2004-07-13  (JJY)
      if sFrm.FormStyle = fsMDIChild then
         sFrm.SetBounds(sFrm.Left, 0, sFrm.Width, sFrm.Height)
      else
         sFrm.SetBounds(sFrm.Left, 50, sFrm.Width, sFrm.Height);

   finally
      Screen.Cursor := crDefault;
   end;
end;

{*******************************************************************************
    함수명 : ShowWait
    개  요 : 작업처리창 보여줌
*******************************************************************************}

procedure ShowWait(nMsg : Integer; DataSet : TDataSet = nil);
var
   nPosX, nPosY : Integer;
begin

   Screen.Cursor := crHourGlass;

   if not Assigned(GEWaitFrm) then
      GEWaitFrm := TGEWaitFrm.Create(nil);

   if DataSet <> nil then
      GEWaitFrm.GaugeProcess(DataSet);

   nPosX := (Screen.Width div 2) - (GEWaitFrm.Width div 2);
   nPosY := (Screen.Height div 2) - (GEWaitFrm.Height div 2);

   GEWaitFrm.lbl_Message.Caption := MsgChoice(nMsg);

   if nMsg = 6 then
   begin
      GEWaitFrm.lbl_Wait.Visible := False;
      GEWaitFrm.Animate1.Visible := False;
      GEWaitFrm.Img_Wait.Visible := True;
      GEWaitFrm.Img_Wait.Top := 5;
      SetWindowPos(GEWaitFrm.Handle, HWND_TOPMOST, nPosX, nPosY, 500, 120, SWP_SHOWWINDOW);
   end
   else
   begin
      GEWaitFrm.lbl_Wait.Visible := True;
      GEWaitFrm.Animate1.Visible := True;
      GEWaitFrm.Img_Wait.Visible := False;
      SetWindowPos(GEWaitFrm.Handle, HWND_TOPMOST, nPosX, nPosY, 500, 120, SWP_SHOWWINDOW);
   end;

   GEWaitFrm.Show;
end;

{*******************************************************************************
    함수명 : HideWait
    개  요 : 작업처리창 숨김
*******************************************************************************}

procedure HideWait;
begin
   if (FindWindow('TGEWaitFrm', nil) <= 0) then
      Exit;
   GEWaitFrm.Free;
   Screen.Cursor := crDefault;
   //   EnableWindow(GC1000S.Handle, True);
end;

{*******************************************************************************
    함수명 : MsgChoice
    개  요 : 공통 메세지 관리
    사용예 : 1) '1'  => '자료를 조회하고 있습니다' 라는 메세지가 뜸
*******************************************************************************}

function MsgChoice(nMsg : Integer) : string;
begin
   case nMsg of
      001 : Result := '자료를 조회하고 있습니다.';
      002 : Result := 'EXCEL로 데이타를 전송중입니다.';
      003 : Result := '변경사항을 저장하고 있습니다.';
      004 : Result := '기초 자료를 설정하고 있습니다.';
      005 : Result := '출력할 자료를 조회하고 있습니다.';
      006 : Result := '저장이 완료되었습니다.';
      007 : Result := '삭제가 완료되었습니다.';
      // JJY 추가
      008 : Result := '계정코드를 삭제 처리 중입니다.';
      009 : Result := '파일로부터 자료를 불러오고 있습니다.';

      // 재무회계,전표처리 분 메세지
      101 : Result := '검수입고분 미불자료를 대체처리하고 있습니다.';
      102 : Result := '수표번호를 일괄 세팅하고 있습니다.';
      103 : Result := '선택한 전표를 삭제 처리중입니다.';
      104 : Result := '지출확인처리를 실행중입니다.';
      105 : Result := '검수입고 자료를 Load 중입니다.';
      106 : Result := '지출일자를 일괄적으로 세팅 중입니다.';
      107 : Result := '수표번호를 일괄적으로 세팅 중입니다.';
      108 : Result := '세금계산서 합계표(디스켓용) 자료를 생성중입니다.';
      109 : Result := '회계처리단계를 변경중입니다.';
      110 : Result := '세금계산서 자료구분을 변경중입니다.';
      111 : Result := '지출일자를 일괄적으로 삭제 중입니다.';
      112 : Result := '전표처리를 작업중입니다.';
      113 : Result := '변경된 계정코드를 로딩중입니다...';
      114 : Result := '세금계산서 마감여부를 변경중입니다.';

      //원가에 관련된 메세지(04-11-10)
      200 : Result := '배부내역자료를 저장하고 있습니다.';
      201 : Result := '공통비항목 배부 작업중입니다.';
      202 : Result := '해당 배부내역 자료를 삭제중입니다.';

      //예산에 관련된 메세지
      501 : Result := '기본 예산 참조분을 Load중입니다.';
      502 : Result := '예산전용내역을 작업중입니다.';
      503 : Result := '확인 및 취소작업을 진행중입니다.';

      // 코드에 관련된 메세지
      901 : Result := '계정코드를 조회중입니다.';
      902 : Result := '거래처코드를 조회중입니다.';
      903 : Result := '공통코드를 조회중입니다.';

      997 : Result := '고정자산시스템을 Loading 중입니다.';
      998 : Result := '예산관리시스템을 Loading 중입니다.';
      999 : Result := '재무회계시스템을 Loading 중입니다.';

   else
      Result := '';
   end;
end;

{*******************************************************************************
    함수명 : To_KorNumber
    개  요 : 숫자형식문자를 한글표기형태로 변환함..
    사용예 : 1) '123456'   => '일십이만삼천사백오십육
             2) '123,456'  =>  일십이만삼천사백오십육
*******************************************************************************}

function To_KorNumber(ANumber : string) : string;
begin
   Result := To_KorNumber(To_Number(ANumber));
end;

function To_KorNumber(ANumber : Extended) : string;
const
   Units : array[0..9] of string = ('', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구');
   Lower : array[0..3] of string = ('', '십', '백', '천');
   Higher : array[0..4] of string = ('', '만', '억', '조', '경');
var
   num, i, j, k : Integer;
   sNumber : string;
begin
   Result := '';

   sNumber := FloatToStr(ANumber);

   i := 0;
   j := 0;
   k := 0;

   for i := Length(sNumber) downto 1 do
   begin
      if Copy(sNumber, i, 1) = '-' then
         Continue;

      num := StrToInt(Copy(sNumber, i, 1));

      if (j > 3) then
      begin
         j := 0;
         Inc(k);

         // 천단위 사이의 값을 비교한다.  2000/01/06
         if (k > 1) and (Result <> '') then
         begin
            // 이전단위의 값이 결과값의 첫번째자리의 값과 같으면 현재 값으로 다시 세팅해준다.
            // 예) 결과값:만십이 ,, 현재단계 :억 이면 억십이로 바꿔줘야 함. (만을 삭제한다.)
            if Higher[k - 1] = Copy(Result, 1, 2) then
               Delete(Result, 1, 2);
         end;

         Result := Units[num] + Higher[k] + Result;
      end
      else
         if num <> 0 then
         Result := Units[num] + Lower[j] + Result;

      inc(j);
   end;

   if ANumber < 0 then
      Result := '-' + Result;
end;

{*******************************************************************************
    함수명 : CDSToExcel
    개  요 : Client Data Set의 자료를 엑셀로 저장한다.
*******************************************************************************}

procedure CDSToExcel(ADBG : TDBGrid; AddNewKind : TXSLADDType = ADDBook);
var
   Col : integer;
   sFieldName, sFieldCaption : string;
begin

   for Col := 0 to ADBG.DataSource.DataSet.FieldCount - 1 do
      TADOQuery(ADBG.DataSource.DataSet).Fields.Fields[Col].Visible := False;

   for Col := 0 to ADBG.Columns.Count - 1 do
   begin
      sFieldName := ADBG.Columns.Items[Col].FieldName;
      sFieldCaption := ADBG.Columns.Items[Col].Title.Caption;

      TADOQuery(ADBG.DataSource.DataSet).FieldByName(sFieldName).DisplayLabel := sFieldCaption;
      TADOQuery(ADBG.DataSource.DataSet).FieldByName(sFieldName).Visible := True;
   end;

   CDSToExcelCore(TADOQuery(ADBG.DataSource.DataSet), AddNewKind);
end;

procedure CDSToExcel(ACDS : TADOQuery; AddNewKind : TXSLADDType = ADDBook);
var
   i : Integer;
begin
   try
      // 인수로 받은 쿼리가 속한 폼의 컴포넌트 갯수만큼 처리한다.
      for i := 0 to TForm(ACDS.Owner).ComponentCount - 1 do
      begin
         // 디비 그리드이면...
         if pos('DBGrid', TForm(ACDS.Owner).Components[i].ClassName) > 0 then
         begin
            // 디비그리드의 데이터소스의 데이터셋이 인수로 넘겨받은 쿼리 컴포넌트이면..
            if SameText(ACDS.Name, TDBGrid(TForm(ACDS.Owner).Components[i]).DataSource.DataSet.Name) then
            begin
               // 인수로 받은 컴포넌트가 속한 디비그리드를 디비그리드로 처리하는 함수로 전달한다.
               CDSToExcel(TDBGrid(TForm(ACDS.Owner).Components[i]), AddNewKind);
               Exit;
            end;
         end;
      end;
   except
   end;
   // 검색에 실패하였거나 찾지 못했으면 쿼리 컴포넌트를 가지고 작업을 수행한다.
   CDSToExcelCore(ACDS, AddNewKind);
end;

procedure ADOToExcel(ACDS : TADOQuery; AddNewKind : TXSLADDType = ADDBook);
var
   i : Integer;
   XL, XArr, XTitle : Variant;
begin
   try

      // 인수로 받은 쿼리가 속한 폼의 컴포넌트 갯수만큼 처리한다.
      for i := 0 to TForm(ACDS.Owner).ComponentCount - 1 do
      begin
         // 디비 그리드이면...
         if pos('DBGrid', TForm(ACDS.Owner).Components[i].ClassName) > 0 then
         begin
            // 디비그리드의 데이터소스의 데이터셋이 인수로 넘겨받은 쿼리 컴포넌트이면..
            if SameText(ACDS.Name, TDBGrid(TForm(ACDS.Owner).Components[i]).DataSource.DataSet.Name) then
            begin
               // 인수로 받은 컴포넌트가 속한 디비그리드를 디비그리드로 처리하는 함수로 전달한다.
               CDSToExcel(TDBGrid(TForm(ACDS.Owner).Components[i]), AddNewKind);
               Exit;
            end;
         end;
      end;
   except
   end;
   // 검색에 실패하였거나 찾지 못했으면 쿼리 컴포넌트를 가지고 작업을 수행한다.
   CDSToExcelCore(ACDS, AddNewKind);
end;

procedure CDSToExcelCore(ACDS : TADOQuery; AddNewKind : TXSLADDType = ADDBook);
var
   XL, XArr, XTitle : Variant;
   i, j, k : Integer;
   ii, jj : Integer;
   oldExist : Boolean;
   sColumnName : string;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;

   if VarIsEmpty(XL) then                         {현재 Excel이 실행되어 있지 않을경우 생성 }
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
            // 영문컬럼명이 그대로 있는 컬럼은 visible 속성을 false로 바꿔서 excel로 내보낼때 제외시킨다.

            sColumnName := Fields[i - 1].DisplayLabel;
            if (sColumnName[1] in ['a'..'z', 'A'..'Z']) then
            begin
               sColumnName := GCCmnDMS.getFieldCaption(SQL.Text, Fields[i - 1].FieldName);
               Fields[i - 1].DisplayLabel := sColumnName;

               Fields[i - 1].Visible := not (sColumnName[1] in ['a'..'z', 'A'..'Z']);
            end;

            // 그리드에 보이는 컬럼 수 조사
            if Fields[i - 1].Visible then
               inc(ii);

            inc(i);
         end;

         //타이틀 처리변수
         XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
         XArr := VarArrayCreate([1, ii], VarVariant);

         Application.ProcessMessages;

         XL.Visible := False;

         //기존 Excel존재시 Sheet Add,없으면 새로운 페이지 생성
{
         if oldExist then
            XL.WorkSheets.Add
         else
            XL.WorkBooks.Add;
}
         // 내보내기할때 기본적으로 엑셀 워크북을 추가하면서 작업한다.
         if AddNewKind = ADDBook then
            XL.WorkBooks.Add
         else
            XL.WorkSheets.Add;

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
         try
            if (64 + ii) <= 89 then
               XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle
            else
               XL.Range['A1', 'A' + CHR(64 + ii mod 25) + '1'].Value := XTitle;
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
                  if Fields[j - 1].Visible then
                  begin
                     if Fields[j - 1].DataType = ftString then
                        XArr[jj] := '''' + Fields[j - 1].Value // ''''+ Fields[j-1].Value 삭제했음
                     else
                        if Fields[j - 1].DataType = ftFloat then
                        XArr[jj] := FormatFloat('#,##0', Fields[j - 1].AsFloat)
                     else
                        XArr[jj] := Fields[j - 1].Value;

                     inc(jj);
                  end;
               except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
               end;
               Inc(j);
            end;

            //셀에 값을 넣는다.
            // 셀범위가 A에서 Z범위를 넘거갈경우 AA형태로 바뀌므로..
            // 98(Z)보다 초과되는지 검사후 처리..
            try
               if (64 + ii) <= 89 then
                  XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr
               else
                  XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;

            except
               MessageDlg('Excel이 강제 종료 되었습니다. ', MtWarning, [mbok], 0);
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
end;

{*******************************************************************************
    함수명 : GridToExcel
    개  요 : String Grid의 자료를 엑셀로 저장한다.
*******************************************************************************}

procedure GridToExcel(AGrid : TStringGrid; AddNewKind : TXSLADDType = ADDBook);
var
   XL, XArr, XTitle : Variant;
   i, j, k : Integer;
   ii, jj : Integer;
   oldExist : Boolean;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;

   if VarIsEmpty(XL) then                         {현재 Excel이 실행되어 있지 않을경우 생성 }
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
      with AGrid do
      begin
         //    i  := ColCount;
         ii := ColCount;

         //타이틀 처리변수
         XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
         XArr := VarArrayCreate([1, ii], VarVariant);

         ShowWait(2);                             // 'EXCEL로 데이타를 전송중입니다.';
         Application.ProcessMessages;

         XL.Visible := False;

         //기존 Excel존재시 Sheet Add,없으면 새로운 페이지 생성
         //if oldExist then
         //   XL.WorkSheets.Add
         //else
         //XL.WorkBooks.Add;
         // 내보내기할때 기본적으로 엑셀 워크북을 추가하면서 작업한다.
         if AddNewKind = ADDBook then
            XL.WorkBooks.Add
         else
            XL.WorkSheets.Add;

         i := 0;
         ii := 1;
         k := 1;

         while i <= ColCount - 1 do
         begin
            // 그리드에 보이는 컬럼만 추출
//
            if AGrid.ColWidths[i] <= 0 then
            begin
               Inc(i);
               Continue;
            end;
//
            XTitle[ii] := Cells[i, 0];
            Inc(ii);
            Inc(i);
         end;

         // 타이틀처리
         // XL.Range['A1', CHR(64 + ii - 1) + '1'].Value := XTitle;
         try
            if (64 + ii) <= 89 then
               XL.Range['A1', CHR(64 + ii - 1) + '1'].Value := XTitle
            else
               XL.Range['A1', 'A' + CHR(64 + ii - 1 mod 25) + '1'].Value := XTitle;
         except
         end;

         //열
         for k := 1 to RowCount - 1 do
         begin
            j := 0;                               // 행
            jj := 1;                              // Data Array

            while j <= ColCount - 1 do
            begin
               // 그리드에 보이는 컬럼만 추출
//
               if AGrid.ColWidths[j] <= 0 then
               begin
                  Inc(j);
                  Continue;
               end;
 //
               XArr[jj] := Cells[j, k];
               inc(jj);
               Inc(j);
            end;

            //셀에 값을 넣는다.
            try
               //XL.Range['A' + IntToStr(k + 1), CHR(64 + ii - 1) + IntToStr(k + 1)].Value := XArr;

               if (64 + ii) <= 89 then
                  XL.Range['A' + IntToStr(k + 1), CHR(64 + ii - 1) + IntToStr(k + 1)].Value := XArr
               else
                  XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii - 1 mod 25) + IntToStr(k + 1)].Value := XArr;

            except
               MessageDlg('Excel이 강제 종료 되었습니다. ', MtWarning, [mbok], 0);
               Exit;
            end;
         end;
      end;

   finally
      HideWait;
      try
         //셀 크기 조정
         XL.Range['A1', CHR(64 + ii - 1) + IntToStr(k)].Select;
         XL.Selection.Columns.AutoFit;
         XL.Range['A1', 'A1'].Select;
         XL.Visible := True;
      except
      end;
   end;
end;

{*******************************************************************************
   함수명 : DetailEnabledChange(AForm : TForm; APanel : TPanel; AEnabled : Boolean)
   개요   : 판넬Enable 에 따라 판넬위에 있는  모든 콤포넌트의 색깔을 바꿈
   인수값 : AForm : TForm (해당폼)
            APanel : TPanel(Enabled 수정할 판넬명)
            AEnabled : Boolean (Enabled True/False여부)
*******************************************************************************}

procedure DetailEnabledChange(AForm : TForm; APanel : TPanel; AEnabled : Boolean);
var
   Li_Idx : Integer;
   Li_Color : TColor;
begin
   if AEnabled then
      Li_Color := clWhite
   else
      Li_Color := $00DADADA;                      //clSilver;

   with TForm(AForm) do
   begin
      for Li_Idx := 0 to ComponentCount - 1 do
      begin
         if TPanel(Components[Li_Idx]).Parent = APanel then
         begin
            APanel.Enabled := AEnabled;
            if Components[Li_Idx].ClassName = 'TPanel' then
               //TPanel(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TEdit' then
               TEdit(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TMaskEdit' then
               TMaskEdit(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TRadioGroup' then
               TRadioGroup(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TMemo' then
               TMemo(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TComboBox' then
               TComboBox(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TMemo' then
               TMemo(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TDBEdit' then
               TDBEdit(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TDBLookupComboBox' then
               TDBLookupComboBox(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TDBComboBox' then
               TDBComboBox(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TDateTimePicker' then
               TDateTimePicker(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TBitBtn' then
               TDBMemo(Components[Li_Idx]).Color := Li_Color
            else
               if Components[Li_Idx].ClassName = 'TDBMemo' then
               TDBMemo(Components[Li_Idx]).Color := Li_Color;
         end;                                     // if
      end;                                        // for
   end;                                           // With
end;

{*******************************************************************************
  함수개요 : 폼위의 해당판넬위에 있는 개체들을 CLEAR시킨다.
  인 자 값 : 1.AForm(FORM) : 대상폼
             2.APanel(Panel) : Clear시킬 부모판넬
  리턴구분 : 없음.
  사 용 예 : ClearDetail(Self, Panel4);
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure ClearDetail(AForm : TForm; APanel : TPanel);
var
   Li_Idx : Integer;
begin
   with TForm(AForm) do
   begin
      for Li_Idx := 0 to ComponentCount - 1 do
      begin
         if TPanel(Components[Li_Idx]).Parent = APanel then
         begin
            if Components[Li_Idx].ClassName = 'TPanel' then
               TPanel(Components[Li_Idx]).Caption := ''
            else
               if Components[Li_Idx].ClassName = 'TEdit' then
               TEdit(Components[Li_Idx]).Clear
            else
               if Components[Li_Idx].ClassName = 'TMaskEdit' then
               TMaskEdit(Components[Li_Idx]).Clear
            else
               if Components[Li_Idx].ClassName = 'TRadioGroup' then
               TRadioGroup(Components[Li_Idx]).ItemIndex := -1
            else
               if Components[Li_Idx].ClassName = 'TMemo' then
               TMemo(Components[Li_Idx]).Clear
            else
               if Components[Li_Idx].ClassName = 'TComboBox' then
               TComboBox(Components[Li_Idx]).ItemIndex := -1
            else
               if Components[Li_Idx].ClassName = 'TMemo' then
               TMemo(Components[Li_Idx]).Lines.Clear;
         end;                                     // if
      end;                                        // for
   end;                                           // With
end;

{*******************************************************************************
  함 수 명 : StrPAD
  함수개요 : 원하는 SIZE만큼 왼쪽/오른쪽을 원하는 문자열로 채운다.
  인 자 값 : 1.ASourceStr(String) : 대상문자열
             2.PadLen(String) : 채울SIZE
             3.PadStr(String) : 채울문자
             4.Site  (String) : 'L' -왼쪽, 'R'-오른쪽
  리턴구분 : StrPAD한 String.
  사 용 예 : A := StrPAD('123',7,'0','L') --> '0000123'
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function StrPad(ASourceStr : string;
   PadLen : Integer;
   PadStr, Site : string) : string;
var
   i : Integer;
   ResultStr : string;
begin
   ResultStr := ASourceStr;
   for i := 1 to (PadLen - Length(ASourceStr)) do
   begin
      if Site = 'L' then
         ResultStr := Copy(PadStr, 1, 1) + ResultStr
      else
         ResultStr := ResultStr + Copy(PadStr, 1, 1);
   end;
   Result := ResultStr;
end;

{*******************************************************************************
  함 수 명 : SetDateTimeFormat
  함수개요 : 시스템의 국가별 설정 날짜 형식을 'yyyy-MM-dd'의 영태로 변환.
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure SetDateTimeFormat;
var
   DefaultLCID : LCID;
begin
   DefaultLCID := GetThreadLocale;

   if DateSeparator <> '-' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_SDATE, Pchar('-'));
      DateSeparator := '-';
   end;

   if ShortDateFormat <> 'yyyy-MM-dd' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_SSHORTDATE, Pchar('yyyy-MM-dd'));
      ShortDateFormat := 'yyyy-MM-dd';
   end;

   if LongDateFormat <> 'yyyy''년'' M''월'' d''일''' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_SLONGDATE, Pchar('yyyy''년'' M''월'' d''일'''));
      LongDateFormat := 'yyyy''년'' M''월'' d''일''';
   end;

   if TimeSeparator <> ':' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_STIME, Pchar(':'));
      TimeSeparator := ':';
   end;

   if TimeAMString <> '오전' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_S1159, Pchar('오전'));
      TimeAMString := '오전';
   end;

   if TimePMString <> '오후' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_S2359, Pchar('오후'));
      TimePMString := '오후';
   end;

   if GetLocaleStr(DefaultLCID, LOCALE_STIMEFORMAT, '') <> 'HH:mm:ss' then
   begin
      SetLocaleInfo(DefaultLCID, LOCALE_STIMEFORMAT, Pchar('HH:mm:ss'));
      ShortTimeFormat := 'AMPM HH:mm';
      LongTimeFormat := 'AMPM HH:mm:ss';
   end;

   Application.UpdateFormatSettings := False;

end;

{*******************************************************************************
   함수명 : SetPCSystemTime
   개요   : PC의 시스템 시간/날짜 바꾸기
   인수값 : 설정할 날짜와 시간의 TDateTime 형 값
   리턴값: Boolean값으로 True 이면 설정 성공 False 이면 실패
*******************************************************************************}

function SetPCSystemTime(tDati : TDateTime) : Boolean;
var
   tSetDati : TDateTime;
   vDatiBias : Variant;
   tTZI : TTimeZoneInformation;
   tST : TSystemTime;
begin
   GetTimeZoneInformation(tTZI);
   vDatiBias := tTZI.Bias / 1440;
   tSetDati := tDati + vDatiBias;
   with tST do
   begin
      wYear := StrToInt(FormatDateTime('yyyy', tSetDati));
      wMonth := StrToInt(FormatDateTime('mm', tSetDati));
      wDay := StrToInt(FormatDateTime('dd', tSetDati));
      wHour := StrToInt(FormatDateTime('hh', tSetDati));
      wMinute := StrToInt(FormatDateTime('nn', tSetDati));
      wSecond := StrToInt(FormatDateTime('ss', tSetDati));
      wMilliseconds := 0;
   end;
   SetPCSystemTime := SetSystemTime(tST);
end;

function ConCatDept(Dept : string) : string;
begin
   if Length(Dept) = 5 then
      Result := Dept
   else
   begin
      case Length(Dept) of
         1 : Result := Concat(Dept, '----');
         2 : Result := Concat(Dept, '---');
         3 : Result := Concat(Dept, '--');
         4 : Result := Concat(Dept, '-');
      end;
   end;
end;

{*******************************************************************************
  함수개요 : 오라클함수중 Replace와 같은 기능을 한다.
  인 자 값 : 1.AText(String) : 대상문자열
             2.ATargetStr(String) : 문자열중 바꿀문자
             3.AChangeStr(String) : 2번의 문자를 대체할 문자
  리턴구분 : Replace한 String.
  사 용 예 : A := REPLACE('1244443','4','') --> '123'
  수 정 일 :
  수정내역 :
*******************************************************************************}

function Replace(AText : string;
   ATargetStr : string;
   AChangeStr : string) : string;
var
   Idx : integer;
   sSaveStr : string;
begin
   if (ATargetStr = '') and                       // TARGET과 바꿀문자가 않들어온경우 모든공백을 TRIM
   (AChangeStr = '') then
      for Idx := 1 to Length(AText) do
      begin
         if AText[Idx] <> ' ' then
         begin
            sSaveStr := sSaveStr + Copy(AText, Idx, 1);
         end;
      end
   else
      for Idx := 1 to Length(AText) do
      begin
         begin
            if AText[Idx] = ATargetStr then
               sSaveStr := sSaveStr + AChangeStr
            else
               sSaveStr := sSaveStr + Copy(AText, Idx, 1);
         end;
      end;                                        // FOR BEGIN - END
   Result := sSaveStr;
end;

{*******************************************************************************
  함수명 : ClearStringGrid
  개요   : 스트링 그리드 Clear
  인수값 : AGrid    : TStringGrid (대상 그리드)
           RowCount : Integer     (그리드 RowCount)
*******************************************************************************}

procedure ClearStringGrid(AGrid : TStringGrid; RowCount : Integer);
var
   i : Integer;
begin
   for i := AGrid.FixedRows to AGrid.RowCount - (1 - AGrid.FixedRows) do
      AGrid.Rows[i].Clear;

   AGrid.RowCount := RowCount;
   AGrid.Row := AGrid.FixedRows;
end;

{*******************************************************************************
    함수명 : To_number
    개요   : 숫자형식의 문자열을 숫자로 변환
            1. 천단위 ','삽입된것이나 화폐단위(원,달러), '%'포함된 숫자문자열 변환
    사용예 : 1) '123,456'   => 123456
             2) '$123,456'  => 123456
*******************************************************************************}

function To_Number(AValue : string) : Double;
var
   sValue : string;
begin
   if AValue = '' then
      Result := 0
   else
   begin
      sValue := AValue;
      if Trim(sValue) = '' then
         sValue := '0';
      sValue := Replace(sValue, ',', '');
      sValue := Replace(sValue, '￦', '');
      sValue := Replace(sValue, '$', '');
      sValue := Replace(sValue, '%', '');
      sValue := Replace(sValue, '\', '');
      sValue := StringReplace(sValue, '△', '-', [rfReplaceAll]);
      try
         Result := StrToFloat(sValue);
      except
         Result := 0;
      end;
   end;
end;

{*******************************************************************************
    함수명 : InsertComma
    개요   : 숫자형식의 문자열을 3자리 숫자로 변환
    사용예 : '123456'  ==> 123,456
*******************************************************************************}

function InsertComma(Buffer : string) : string;
begin
   Buffer := Trim(Buffer);
   if Buffer <> '' then
      Result := FormatFloat('#,##0', StrToFloat(Buffer))
   else
      Result := '0';
end;

{*******************************************************************************
    함수명 : DeleteComma
    개요   : 숫자형식의 3자리 숫자를 문자로 변환
    사용예 : 123,456 ==> '123456'
*******************************************************************************}

function DeleteComma(Buffer : string) : string;
var
   ni : Integer;
begin
   Buffer := Trim(Buffer);
   if Buffer <> '' then
   begin
      for ni := 1 to Length(Buffer) do
         if (Buffer[ni] = ',') or (Buffer[ni] = '\') then
            Delete(Buffer, ni, 1);
   end;
   Result := Buffer;
end;

(*------------------------------------------------------------------------------
  함수명 : GetLastDay(AYear, AMonth : String) : String
  개요   : 특정 년, 월의 마지막일을 리턴함
  인수   : AYear  : 년
           AMOnth : 월
-------------------------------------------------------------------------------*)

function GetLastDay(AYear, AMonth : string) : string;
const
   DaysPerMonth : array[1..12] of string = ('31', '28', '31', '30', '31', '30', '31', '31', '30', '31', '30', '31');
var
   Year, Month : Integer;
begin
   Year := StrtoInt(AYear);
   Month := StrToInt(AMonth);
   Result := DaysPerMonth[Month];
   if (Month = 2) then                            //2월일경우 윤년이면 29일 리턴
      if (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0)) then
         Result := '29';
end;

(*------------------------------------------------------------------------------
  함수명 : GetLastDate(Date) : String
  개요   : 특정 년, 월의 마지막일을 리턴함
  인수   : AYear  : 년
           AMOnth : 월
-------------------------------------------------------------------------------*)

function GetLastDate(wDate : TDateTime) : string;
var
   wYY, wMM, wDD : Word;
   sDate : TDateTime;
begin
   DecodeDate(wDate, wYY, wMM, wDD);
   if wMM = 12 then
   begin
      wYY := wYY + 1;
      wMM := 1;
   end
   else
      wMM := wMM + 1;
   sDate := EncodeDate(wYY, wMM, 1);
   sDate := sDate - 1;
   Result := DateToStr2(sDate);
end;

function DateToStr2(dNow : TDateTime) : string;
begin
   Result := DateToStr(dNow);
   Delete(Result, 5, 1);
   Delete(Result, 7, 1);
end;

(*------------------------------------------------------------------------------
  함수명 : GetLastYear(Date) : Date
  개요   : 특정 년, 월의 + 1년을 리턴함
  인수   : wDate  : 입력한 날짜 ex) 19990101 => 19991231, 19990809 => 20000808
-------------------------------------------------------------------------------*)

function GetLastYear(wDate : TDateTime) : TDateTime;
var
   yyyy, mm, dd : Word;
   sDate : TDateTime;
   w_DTE : string;
begin
   DecodeDate(wDate, yyyy, mm, dd);
   // 일자가 1일인 경우 처리
   sDate := EncodeDate(yyyy + 1, mm, dd);
   if dd = 1 then
   begin
      if mm = 1 then
         sDate := EncodeDate(yyyy, 12, 31)
      else
      begin
         sDate := EncodeDate(yyyy + 1, mm - 1, dd);
         w_DTE := GetLastDate(sDate);
         w_DTE := Copy(w_DTE, 1, 4) + '-' + Copy(w_DTE, 5, 2) + '-' + Copy(w_DTE, 7, 2);
         sDate := StrToDate(w_DTE);
      end;
   end
   else
      sDate := EncodeDate(yyyy + 1, mm, dd - 1);

   Result := sDate;
end;

(*-----------------------------------------------------------------------
   함수명 :GetPreLastMonth
   개  요 :특정 년 ,월에 대한 이전 월, 분기, 반기의 첫월, 마지막월을 리턴함
 -----------------------------------------------------------------------*)

function GetPreLastMonth(AKbn : Integer; AYear, ATMonth : string) : string;
var
   iYear, iFMonth, iTMonth : Integer;
begin
   iYear := StrToInt(AYear);
   iTMonth := StrToInt(ATMonth);

   case AKbn of
      0 :
         begin
            iTMonth := iTMonth - 1;
            if iTmonth <= 0 then
            begin
               iTmonth := iTmonth + 12;
               iYear := iYear - 1;
            end;
            iFmonth := iTmonth;
         end;

      1 :
         begin                                    //분기별 - 현재분기의 마지막월 -3
            iTMonth := iTMonth - 3;
            if iTmonth <= 0 then
            begin
               iTmonth := 12;
               iYear := iYear - 1;
            end;
            iFmonth := iTmonth - 2;
         end;

      2 :
         begin                                    //반기별 - 현재반기의 마지막월 - 6
            iTMonth := iTMonth - 6;
            if iTmonth <= 0 then
            begin
               iTmonth := 12;
               iYear := iYear - 1;
            end;
            iFmonth := iTmonth - 5;
         end;
      3 :
         begin
            iTmonth := 1;
            iFmonth := 12;
            iYear := iYear - 1;
         end;
   end;

   Result := IntToStr(iYear)
      + strPad(IntToStr(iFmonth), 2, '0', 'L')
      + strPad(IntToStr(iTmonth), 2, '0', 'L');   //년도+시작월+마지막월
end;

(*-----------------------------------------------------------------------
   함수명 :GetQuarterDate
   개  요 : 년,반기,분기,월에 대한 마지막일자를 구한다.
   일  자 : 1999.10.15
   예  제 : 19990101 = > 19991231, 19990331, 19990631, 19990131
 -----------------------------------------------------------------------*)

function GetQuarterDate(wDate : TDateTime; wIndex : Integer) : TDateTime;
var
   yyyy, mm, mm1, dd : Word;
begin
   if (wIndex = 0) then
   begin
      Result := wDate;
      exit;
   end;

   DecodeDate(wDate, yyyy, mm, dd);

   // 6월이 넘고 일자가 1일인 경우에는 년도를 증가시킬 필요가 없다.
   // ex) 19991201 => 20011131
   if (dd = 1) and (mm > 6) then
      mm1 := mm - 1
   else
      mm1 := mm;

   // 년, 반기, 분기, 월에 따른 처리
   case wIndex of
      1 : wDate := EncodeDate(yyyy + ((mm1 + 12) div 12), (mm + 11) mod 12 + 1, dd);
      2 : wDate := EncodeDate(yyyy + ((mm1 + 6) div 12), (mm + 5) mod 12 + 1, dd);
      3 : wDate := EncodeDate(yyyy + ((mm1 + 3) div 12), (mm + 2) mod 12 + 1, dd);
      4 : wDate := EncodeDate(yyyy + ((mm1 + 1) div 12), (mm) mod 12 + 1, dd);
   end;

   DecodeDate(wDate, yyyy, mm, dd);
   Result := wDate - 1;
end;

(*-----------------------------------------------------------------------
   함수명 : BeginOfQuarter
   개  요 : 년,분기에 대한 분기시작일을 구한다.
   일  자 : 1999.10.25
   예  제 : 1999년 3분기 = > 19990701
 -----------------------------------------------------------------------*)

function BeginOfQuarter(sYear : Word; sQuarter : Integer) : string;
var
   wSDTE : TDateTime;
begin
   wSDTE := EncodeDate(sYear, (3 * sQuarter) - 2, 1);
   Result := DateToStr2(wSDTE);
end;

(*-----------------------------------------------------------------------
   함수명 : EndOfQuarter
   개  요 : 년,분기에 대한 분기종료일을 구한다.
   일  자 : 1999.10.25
   예  제 : 1999년 3분기 = > 19991031
 -----------------------------------------------------------------------*)

function EndOfQuarter(sYear : Word; sQuarter : Integer) : string;
var
   wEDTE : TDateTime;
begin
   wEDTE := EncodeDate(sYear, (3 * sQuarter), StrToInt(GetLastDay(IntToStr(sYear), IntToStr(3 * sQuarter))));
   Result := DateToStr2(wEDTE);
end;

(*-----------------------------------------------------------------------
   함수명 : GetNumber
   개  요 : 금액계산
   일  자 : 1999.11.12
   예  제 : 1,234,33 => 123422
 -----------------------------------------------------------------------*)

function GetNumber(sValue : string) : string;
var
   i : Integer;
begin
   Result := '';
   for i := 1 to Length(sValue) do
      if (sValue[i] in ['0'..'9']) then
         Result := Result + sValue[i];
end;

// rValue:변환할 값, iIndex:자릿수

function RealTrunc(rValue, iIndex : Real) : Real;
var
   rTemp : Real;
   iPos : Integer;
begin
   iPos := Trunc(Power(10, iIndex) / 10);
   rTemp := Round(rValue * iPos) / iPos;
   Result := rTemp;
end;

(*-----------------------------------------------------------------------
   함수명 : GetLastRpyDate
   개  요 : 상환주기와 상환횟수에 대한 최종상환일자를 구한다.
   일  자 : 2004-07-20
 -----------------------------------------------------------------------*)

function GetLastRpyDate(sRPY : Integer; sSDTE : string) : TDateTime;
var
   yyyy, mm, dd : Word;
   wSDTE, wEDTE : TDateTime;
   wLastDate : string;
begin
   // 2004-07-01, 3개월이면 2004-09-01이 나와야 하므로 -1을 함.
   sRPY := sRPY - 1;
   wSDTE := StrToDate2(sSDTE);

   if sRPY = 0 then
   begin
      Result := wSDTE;
      Exit;
   end;

   // 상환종료일자를 구한다.
   DecodeDate(wSDTE, yyyy, mm, dd);

   yyyy := yyyy + ((mm + sRPY) div 12);
   if ((mm + sRPY) mod 12) = 0 then
      mm := 12
   else
      mm := (mm + sRPY) mod 12;

   // 말일자인 경우 에러처리하기위함.
   try
      wEDTE := EncodeDate(yyyy, mm, dd);
   except
      wLastDate := GetLastDate(EncodeDate(yyyy, mm, 1));
      wEDTE := StrToDate(Copy(wLastDate, 1, 4) + '-' + Copy(wLastDate, 5, 2) + '-' + Copy(wLastDate, 7, 2));
   end;

   Result := wEDte;
end;

function OleProvider_Returnn_Value : string;
//var
//   ConnectString : string;
//
//   MyIniFile: TIniFile;
//   CPath, DataBaseName: string;
//begin
//
//   DataBaseName := DataBaseString_Returnn_Value;
//
//   //CPath := GetCurrentDir();
//    CPath := ExtractFilePath(ParamStr(0));
//
//    MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');
//    with MyIniFile do
//    begin
//        if DataBaseName = 'jmis'  then
//            ConnectString := ReadString('CONNECT', 'OPER_DATABASE', '')
//        else
//            ConnectString := ReadString('CONNECT', 'TEST_DATABASE', '');
//    end;
//
//    MyIniFile.Free;
//    Result := ConnectString;
//


var
   ConnectString : string;

   MyIniFile: TIniFile;
   CPath, DataBaseName: string;
begin
  DataBaseName := DataBaseString_Returnn_Value;
  CPath := ExtractFilePath(ParamStr(0));

  MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');
  if (servername = 'SNUDH') then DataBaseName := 'jmis' else DataBaseName := 'jmis_test';
  with MyIniFile do begin
    if (servername = 'SNUDH') then
      ConnectString := ReadString('CONNECT', 'OPER_DATABASE', '') else
      ConnectString := ReadString('CONNECT', 'TEST_DATABASE', '');
  end;

  MyIniFile.Free;
  Result := ConnectString;
end;

function LoadUpdateCheckInfo(var VerCheckTimer : TVerCheckTimer) : Boolean;
var
   MyIniFile : TIniFile;
   DataBaseName : string;
begin
   try
      SetCurrentDir(ExtractFilePath(ParamStr(0)));
   except
      Result := False;
   end;

   MyIniFile := TIniFile.Create('..\cfg\update.ini');
   try
      with MyIniFile do
      begin
         with VerCheckTimer do
         begin
            Host := ReadString('FTP', 'Server', 'app.snudh.org');
            Port := ReadString('FTP', 'Port', '21');
            UserName := ReadString('FTP', 'username', 'app');
            PassWord := ReadString('FTP', 'password', 'user');
            ExeDir := ReadString('FTP', 'Path', '/var/SNUDH_App/mis/')
               + ReadString('FTP', 'ExeDir', 'bin/');
            Interval := ReadInteger('FTP', 'Interval', 300000);
            CheckMinute := ReadInteger('FTP', 'CheckMinute', 10);
         end;
      end;
      Result := True;

   finally
      MyIniFile.Free;
      VerCheckTimer.Enabled := Result;
   end;
end;

function DataBaseString_Returnn_Value(DefaultDB : string = 'mis') : string;
var
   MyIniFile : TIniFile;
   DataBaseName : string;
begin
   try
      SetCurrentDir(ExtractFilePath(ParamStr(0)));
   except
      on e : exception do
      begin
         MessageDlgTimer('환경파일 설정중 오류가 발생하였습니다.' + #13 + e.Message);
         Application.Terminate;
         Exit;
      end;
   end;

   MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');
   try

      with MyIniFile do
      begin
         DataBaseName := ReadString('CONNECT', 'DATABASE', DefaultDB);
         DataBaseName := LowerCase(DataBaseName);

         // 품질 테스트팀입니다.
         if UserIPExistsINDevIP(GetUserIP, TESTER_IP) then
         begin
            DataBaseName := 'mis1';
         end;
      end;

   finally
      MyIniFile.Free;
      Result := DataBaseName;
   end;
end;

// 접속한 컴퓨터의 IP를 알아내는 함수

function GetUserIP : string;
var
   WSAData : TWSAData;
   HostEnt : PHostEnt;
   HostName, Address : string;
begin
   Result := '';
   WSAStartup(2, WSAData);
   SetLength(HostName, 255);
   GetHostname(PChar(HostName), 255);

   SetLength(HostName, strLen(PChar(HostName)));
   HostEnt := GetHostbyName(PChar(HostName));

   with HostEnt^ do
   begin
      Address := Format('%d.%d.%d.%d', [Byte(h_addr^[0]), Byte(h_addr^[1]),
         Byte(h_addr^[2]), Byte(h_addr^[3])]);

      Result := Address;
   end;
end;

// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수

function GetUserHostName : string;
var
   WSAData : TWSAData;
   HostName : string;
begin
   Result := '';
   WSAStartup(2, WSAData);
   SetLength(HostName, 255);
   GetHostname(PChar(HostName), 255);
   Result := HostName;
end;

// 부서에 해당하는 사업장을 구한다.

function GetHospi(sDept_cd : string) : string;
var
   wADOQuery : TADOQuery;
begin
   if sDept_cd = '' then
      Result := '1'
   else
   begin
      try
         // ADOQuery Create
         wADOQuery := TADOQuery.Create(Application);
         wADOQuery.Connection := GCCmnDMS.ADOConnection1;

         with wADOQuery do
         begin
            Close;
            Sql.Clear;
            SQL.Text := 'SELECT ISNULL(HSP_CLS, ''1'') HSP_CLS FROM CCDEPART WHERE DEPT_CD = ''' + sDept_Cd + '''';
            Open;
         end;
         Result := wADOQuery.FieldByName('HSP_CLS').AsString;

      finally
         wADOQuery.Free;
      end;
   end;
end;

function CutString(value : string; len : Integer) : string;
{
CutString( '우리나라', 3, 7 ); 하면 '리나'가 리턴
Copy( WideString( '우리나라'), 3, 7 ) => '나라' 가 리턴되
}
var
   tmp : string;
   ch : Char;
   i, num : Integer;
   chk : 0..1;
begin
   tmp := '';
   chk := 0;

   if Length(value) > len then
      num := len
   else
      num := Length(value);

   for i := 1 to num do
   begin
      tmp := tmp + value[i];
      ch := value[i];

      if (ch > #127) and (chk = 0) then
         chk := 1
      else
         if (ch > #127) and (chk = 1) then
         chk := 0;
   end;

   if chk = 1 then
      tmp := Copy(tmp, 1, Length(tmp) - 1);

   CutString := tmp;
end;

function CutStringF(value : string; index : Integer) : string;
var
   tmp : string;
   ch : Char;
   i : Integer;
   chk : 0..1;
begin
   tmp := '';
   chk := 0;

   for i := Length(value) downto Length(value) - index do
   begin
      tmp := value[i] + tmp;
      ch := value[i];

      if (ch > #127) and (chk = 0) then
         chk := 1
      else
         if (ch > #127) and (chk = 1) then
         chk := 0;
   end;

   if chk = 1 then
      tmp := Copy(tmp, 2, Length(tmp) - 1);

   CutStringF := tmp;
end;

function CutStringA(value : string; count : integer) : string;
var
   tmp : string;
   ch : Char;
   i, num : Integer;
   chk : 0..1;
begin
   tmp := '';
   chk := 0;

   if Length(value) > Count then
      num := count
   else
      num := Length(value);

   for i := 1 to num do
   begin
      tmp := tmp + value[i];
      ch := value[i];

      if (ch > #127) and (chk = 0) then
         chk := 1
      else
         if (ch > #127) and (chk = 1) then
         chk := 0;
   end;

   if chk = 1 then
      tmp := Copy(tmp, 1, Length(tmp) - 1) + ' ';

   CutStringA := tmp;
end;

function CutStringC(value : string; index, count : Integer) : string;
var
   tmp : string;
begin
   tmp := CutStringA(value, index + count);
   tmp := CutStringF(tmp, index);

   CutStringc := tmp;
end;

function WrapString(Str : string; ColWidth : integer) : string;
var
   WorkStr, CutStr : string;
begin
   Result := EmptyStr;
   WorkStr := Str;

   if Length(WorkStr) <= ColWidth then
      Result := WorkStr;

   while Length(WorkStr) > ColWidth do
   begin
      CutStr := CutString(WorkStr, ColWidth);
      Result := Result + CutStr + #10#13;
      WorkStr := StringReplace(WorkStr, CutStr, '', [rfReplaceAll]);

      if Length(WorkStr) <= ColWidth then
         Result := Result + WorkStr;
   end;
end;

function CheckPersonalID(aPId: String): Boolean;
const
  iPIDSIZE = 13;   // 주민등록번호
  ChkValue: array[1..iPIDSIZE-1] of word = (2,3,4,5,6,7,8,9,2,3,4,5);
var
  i: Integer;
  iSum, iMod: integer;
  aTmp: Integer;
begin
   Result := False;
   if Length(Trim(aPId)) <> iPIDSIZE then
      exit;

   for i:=1 to iPIDSIZE do
      if not (aPID[i] in ['0'..'9']) then exit;

   iSum := 0;

   for i := 1 to iPIDSIZE-1 do
      iSum := iSum + (StrToInt(aPID[i]) * ChkValue[i]);
   iMod := (iSum mod 11);
   iMod := (11 - iMod);
   if iMod = 10 then iMod := 0;
   if iMod = 11 then iMod := 1;
   if iMod = StrToInt(aPID[13]) then
      result := True;

end;

function CheckPersonalID2(aPId: String): Boolean;
const
  iPIDSIZE = 13;   // 주민등록번호
  ChkValue: array[1..iPIDSIZE-1] of word = (2,3,4,5,6,7,8,9,2,3,4,5);
var
  i: Integer;
  iSum, iMod: integer;
  aTmp: Integer;
begin
   Result := False;

   if Length(Trim(aPId)) <> iPIDSIZE then
      exit;


   for i:=1 to iPIDSIZE do
      if not (aPID[i] in ['0'..'9']) then exit;

   try
      iSum := 0;

      for i := 1 to iPIDSIZE-1 do
           iSum := iSum + (StrToInt(aPID[i]) * ChkValue[i]);

      iMod := (iSum mod 11);
      iMod := (11 - iMod);
      if iMod = 10 then iMod := 0;
      if iMod = 11 then iMod := 1;
      //
      //if iMod = StrToInt(aPID[13]) then
      //   result := True;
      //외국인인 주민번호 체크 추가
      if (StrToInt(aPID[7]) = 5) or (StrToInt(aPID[7])= 6) or (StrToInt(aPID[7])= 7) or (StrToInt(aPID[7])= 8) then
           iMod := iMod + 2;
      if iMod >= 10 then
           iMod := iMod - 10;
      Result := Char(iMod + 48) = aPID[13];
   except
         Result := False;
   end;

end;

end.
