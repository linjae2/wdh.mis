unit GeFunc;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Db,
    //DBT3, DBT0, DBT1, GEPassword,
    ComObj, olectnrs, DBGrids, ExtCtrls, DBGridEh,
    //GEPassword1,
    grids, clipbrd, ADODB, Variants, Menus, ShellAPI, StdCtrls, QRPrntr, QuickRpt,
    WinSock, ShlObj, Inifiles, QRPrev;

type
     {
        myQRPrev로 대체함.
        TQRQRPPreviewInterface = class(TQRPreviewInterface)
           procedure FormMouseWheelDown(Sender: TObject;
              Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
           procedure FormMouseWheelUp(Sender: TObject;
              Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
           procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
              WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
        public
           function Show(AQRPrinter: TQRPrinter): TWinControl; override;
           function ShowModal(AQRPrinter: TQRPrinter): TWinControl; override;
        end;
     }
    TRpcKind = (Sel, Sel2, Ins, Upd, Del, Chk, Prc);
    TPchar = array[0..256] of char;
    TUpdateMode = (umInsert, umUpdate); // 입고, 소급
    TTableName = (tnGEMTSTDT, tnGEEMMLDT, tnGEUSDLDT);

    TUserInfo = packed record
        s_UserId: string;
        s_PassWord: string;
        s_DeptCd: string;
        s_DeptNm: string;
        s_WkGrd: string;
        b_TaskShow: Boolean;
    end;

    TXSLADDType = (ADDSheet, ADDBook);

var
    gbDebug: Boolean = False;

    uInfo: TUserInfo;
    SaveDlg: TSaveDialog;
    sDeptCd, sDeptNm: string;

    RpcErrorMsg: TPchar; // 에러메세지
    RpcErrorNo: integer; // 에러번호
    TempStringLst: TStringList;
    st_ApprovalA: TStringList;
    st_ApprovalB: TStringList;

    gsSERVERNAME: string;
    

function DeleteComma(sString: string): string;

function EndDayCheck(EndDay, NowDay: TDateTime): Boolean;
function FlagClear2(DataSet: TDataSet; FlagField, ConField: string): Boolean;
// 계산필드 모두 지우기     데이타셋,  필드명
procedure RemoveBlank(DataSet: TADOQuery; NullField: string);
procedure sysDelay(aMs: Longint);
function DateZone(dNow: TDateTime; var dFrom, dTo: string): string;
function fnCoKorLan_Mony(cMony: Currency): string;
function LastDay(dNow: TDateTime): TDateTime; // 해당월의 마지막 일자를 구한다.



function DeleteBar(Dept: string): string; // 부서코드에 '-'를 지우는 함수
procedure PutinData(DataSet: TDataSet; FieldName, Data: string);
procedure InsertFlag(DataSet: TDataSet; StateFlag: string); // StateFlag 입력 (조회버튼시...)
function StrToDate2(sNow: string): TDateTime;
function DateToStr2(dNow: TDateTime): string;
function SelectedSum(DataSet: TDataSet; ConditionField, Condition, FieldtoSum: string): real;
// 특정조건이 필드의 합만 구하는 루틴
function FlagClear(DataSet: TDataSet; FlagField: string): Boolean;
// 계산필드 모두 지우기     데이타셋,           필드명
function YCount(DataSet: TADOQUery; Field, Search: string): Integer; // 특정 칼럼에 특정 String이 들어있는 레코드의 갯수

function GetHospFlg(s_UserId: string): string;
function GetNumeric(cNum: string): string;
function CheckHoliday(DateTime: TDateTime): string;

// 해당날짜가 일요일이면 '일요일'이라는 문자열을,
// 공휴일이라면 '공휴일'이라는 문자열을,
// 평일은 '평일'이라는 문자열을 반환한다.
// The function 'CheckHoliday' is apppended by Bae, Byung Heon, on June 22nd, 2000

function ExtractCd(aString: string): string;
function ExtractNm(aString: string): string;

procedure AddTitle(DataSet: TADOQuery);
procedure PutData(DataSet: TADOQuery; s_Title: string);
procedure GridToExcel(AGrid: TStringGrid; s_Title: string);
procedure FunctionKey(Key: Word; tBtn: TWinControl);

function MsgChoice(nMsg: Integer): string;
procedure SetDateTimeFormat;

(* GE25내의 GEFunc.pas내용 추가한것임 *)
function ShowClientWindow(FormClass: TFormClass; Reference: TForm): Pointer;



function IsDigit(sData: string): Boolean;
function CheckSunDay(hAwner: THandle; pCaption: PChar;
    dtDate: TDateTime): TDateTime;





procedure BringToFrontWindow(aForm: TForm);







//EXCEL변환함수
function QryToExcel(Query: TDataSet; Option: Integer; File_nm: string): Boolean;
function DBGridToExcel(DBGrid: TDBGrid; Option: Integer; File_nm: string): Boolean;
function DBGridEhToExcel(DBGrid: TDBGridEh; Option: Integer; File_nm: string): Boolean;
function QryToTxt_XLS(Query: TDataSet; Option: Integer; File_nm: string): Boolean;
function DBGridToTxt_XLS(DBGrid: TDBGrid; Option: Integer; File_nm: string): Boolean;
function DBGridEhToTxt_XLS(DBGrid: TDBGridEh; Option: Integer; File_nm: string): Boolean;

procedure DBGridSort(AColumn: TColumn);

//2005-01
function getCombo_CODE(aComboBox: TComboBox): string; overload;
function getCombo_CODE(aComboBox: TComboBox; aCODE_NAME: string): string; overload;
procedure setCombo_CODE(aComboBox: TComboBox; aCODE: string);
procedure addCombo_CODE(aComboBox: TComboBox; aCODE_NAME, aCODE: string);

procedure CDSToExcel(ACDS: TADOQuery; AddNewKind: TXSLADDType = ADDBook); overload;
procedure CDSToExcel(ADBG: TDBGrid; AddNewKind: TXSLADDType = ADDBook); overload;





procedure getMTR_INFO(var aDATASET: TADOQUERY;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = '';
    aVENDOR: string = '';
    aPRC_CONT_YN: string = '';
    aBUY_REQ_YN: string = ''
    );
procedure getMTR_INFO2(var aDATASET: TADOQUERY;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = '';
    aVENDOR: string = '';
    aPRC_CONT_YN: string = '';
    aBUY_REQ_YN: string = ''
    );

procedure getUSE_MTR_INFO(var aDATASET: TADOQUERY;
    aUSE_DEPT_CD: string;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = '');

procedure getUSE_MTR_INFO3(var aDATASET: TADOQUERY;
    aUSE_DEPT_CD: string;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = '');







function Round5_Up_Date(nValue: double): double;

function SqlwriterLog: Boolean;
procedure SQLWriter(SQL: TStrings); overload;
procedure SQLWriter(DataSet: TADOQuery); overload;
procedure SQLWriter(SQLStatement: string); overload;

///불출번호 리턴...


procedure APProval_Ini_ReadingSection;
function DeleteSpace(sString: string): string;








implementation

uses
    GECommon;

{TQRQRPPreviewInterface}//---------------------------------------------------------------
(*
procedure TQRQRPPreviewInterface.FormMouseWheelDown(Sender: TObject;
   Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
   with TQRStandardPreview(Sender).QRPreview do
      Perform(WM_VSCROLL, SB_LINEDOWN, 0);
end;

procedure TQRQRPPreviewInterface.FormMouseWheelUp(Sender: TObject;
   Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
   with TQRStandardPreview(Sender).QRPreview do
      Perform(WM_VSCROLL, SB_LINEUP, 0);
end;

procedure TQRQRPPreviewInterface.FormMouseWheel(Sender: TObject; Shift: TShiftState;
   WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
   with TQRStandardPreview(Sender).QRPreview do
      if ssMiddle in Shift then
         case wheeldelta of
            120: Zoom := Zoom + 10;
            -120: Zoom := Zoom - 10;
         end;
end;

function TQRQRPPreviewInterface.Show(AQRPrinter: TQRPrinter): TWinControl;
begin
   Result := TQRStandardPreview.CreatePreview(Application, AQRPrinter);

   with TQRStandardPreview(Result) do
   begin
      OnMouseWheel := Self.FormMouseWheel;
      OnMouseWheelDown := Self.FormMouseWheelDown;
      OnMouseWheelUp := Self.FormMouseWheelUp;
   end;

   // 기본값 지정...
   TQRStandardPreview(Result).FormStyle := fsStayOnTop;
   TQRStandardPreview(Result).Visible := False;

   // main form이 mdi이면서 preview를 mdi child로 지정한경우
{
   if (Application.MainForm.FormStyle = fsMDIForm) then
   begin
      TQRStandardPreview(Result).FormStyle := fsMDIChild;
      TQRStandardPreview(Result).Visible := True;
   end;
}
   TQRStandardPreview(Result).Show;
end;

function TQRQRPPreviewInterface.ShowModal(AQRPrinter: TQRPrinter): TWinControl;
begin
   Result := TQRStandardPreview.CreatePreview(Application, AQRPrinter);

   with TQRStandardPreview(Result) do
   begin
      OnMouseWheel := Self.FormMouseWheel;
      OnMouseWheelDown := Self.FormMouseWheelDown;
      OnMouseWheelUp := Self.FormMouseWheelUp;
   end;

   // showmodal인 경우는 항상 최상위 폼으로
   TQRStandardPreview(Result).FormStyle := fsStayOnTop;
   TQRStandardPreview(Result).Visible := False;

   TQRStandardPreview(Result).ShowModal;
end;
*)
///---------TQRQRPPreviewInterface------------------------------------------------------------------------------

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

procedure SQLWriter(DataSet: TADOQuery);
var
    SQLStatement: TStringList;
    i: integer;
    ParamName, ParamValue: string;
    OwnerFormInformation: string;
begin
    if not gbDebug then
        Exit;

    if not SqlwriterLog then
        Exit;

    SQLStatement := TStringList.Create;
    try
        SQLStatement.Clear;

        try
            if DataSet.Owner.ClassType = TForm then
                OwnerFormInformation := '[' + DataSet.Owner.Name + ']' + TForm(DataSet.Owner).Caption;
        except
        end;

        SQLStatement.Add('/********************************************************************/');
        SQLStatement.Add('/* 연결정보 : ' + DataSet.Connection.ConnectionString + '*/');
        SQLStatement.Add('/* 상위폼명 : ' + OwnerFormInformation + '*/');
        SQLStatement.Add('/* 실행시간 : ' + DateTimeToStr(now) + '*/');
        SQLStatement.Add('/*********************************************************************/');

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
        SQLWriter(SQLStatement);

    finally
        SQLStatement.Free;
    end;
end;

function SqlwriterLog: Boolean;
var
    Ini: TIniFile;
begin
    Result := True;
    Ini := TIniFile.Create('..\cfg\SNUDH.ini');

    if not Ini.SectionExists('DEBUG') then
    begin
        Ini.WriteString('DEBUG', 'LOG', '0');
    end;

    if not ini.ReadBool('DEBUG', 'LOG', False) then
    begin
        Result := False;
        Exit;
    end;
end;

procedure SQLWriter(SQL: TStrings);
var
    aDir: array[0..255] of Char;
    tempFileName: string;
begin
    if not gbDebug then
        Exit;

    if not SqlwriterLog then
        Exit;

    GetTempPath(30, aDir);
    tempFileName := aDir + 'SQL_' + FormatDateTime('yyyyMMddhhmmsss', now) + '.sql';
    try
        if FileExists(tempFileName) then
            DeleteFile(tempFileName);

        SQL.SaveToFile(tempFileName);

        ShellExecute(Application.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);

    except
    end;
end;

procedure SQLWriter(SQLStatement: string);
var
    SQL: TStringList;
    aDir: array[0..255] of Char;
    tempFileName: string;
begin
    if not gbDebug then
        Exit;

    if not SqlwriterLog then
        Exit;

    GetTempPath(30, aDir);
    tempFileName := aDir + 'SQL_' + FormatDateTime('yyyyMMddhhmmsss', now) + '.sql';

    SQL := TStringList.Create;

    SQL.Clear;
    SQL.Add(SQLStatement);

    try
        if FileExists(tempFileName) then
            DeleteFile(tempFileName);

        SQL.SaveToFile(tempFileName);

        ShellExecute(Application.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);

    finally
        SQL.Free;
    end;
end;



{*******************************************************************************
    함수명 : MsgChoice
    개  요 : 공통 메세지 관리
    사용예 : 1) '1'  => '자료를 조회하고 있습니다' 라는 메세지가 뜸
*******************************************************************************}

function MsgChoice(nMsg: Integer): string;
begin
    case nMsg of
        001: Result := '자료를 조회하고 있습니다.';
        002: Result := '변경사항을 저장하고 있습니다.';
        003: Result := '해당 자료를 삭제하고 있습니다.';
        004: Result := '기초 자료를 설정하고 있습니다.';
        005: Result := '납품지시 리스트를 생성하고 있습니다.';
        006: Result := '단가와 재고량을 재계산하고 있습니다.';
        007: Result := '출력할 자료를 조회하고 있습니다.';
        008: Result := '선택된 자료를 읽고 있습니다.';
        009: Result := '완료 중입니다.';
        010: Result := '해당 자료를 읽어들이고 있습니다.';
        011: Result := '약품별 세부항목을 조회＊셋팅하고 있습니다.';
        012: Result := '엑셀파일로 저장하고 있습니다.';
    end;
end;

////////////////////////////////////////////////////////////////////////////////
//  Function Key 사용
//------------------------------------------------------------------------------
//  F1 : 도움말
//  F2, F4 : 조회 (code 정보 popup menu)
//  F10 : 화면 사양서 print
//  F12 : 화면 print
//  1. clipbrd를 use시켜야 함.(윗부분)
//  2. ../media/snuhlog2.bmp 있는지 확인
//  3. ccchelpp의 quickrep.dataset := CDS_Help,
//  4. CCHELPQP.qrlb_form.Caption := copy(Screen.ActiveForm.Caption,10,30) + '(' + Screen.ActiveForm.Name + ')';
//  5. Gefunc 인 경우  uses ccchelp2, ccchelpp, sld000_c; 첨가(아랫부분)
//  6. ccchelp2, ccchelpp, sld000_c 를 add project
////////////////////////////////////////////////////////////////////////////////

procedure FunctionKey(Key: Word; tBtn: TWinControl);
var
    FormNm: string;
    FormLen: Integer;
    PrinterSetupDialog1: TPrinterSetupDialog;
    Formid, formname, sysid, descrpt: variant;
    rc, i: LongInt;
    FormImage: TBitMap;
    strlst: TStringList;
begin
     {   // 사용자 설명서

        if Key = vk_F10 then begin
           Screen.Cursor := crHourGlass;

           if not Assigned(CCHELPQP) then
              CCHELPQP := TCCHELPQP.Create(nil);

           strlst := TStringList.Create;

           // sld000_c
           rc := cc_form_help_select(Screen.ActiveForm.Name,
                                     Formid, Formname, SysId, descrpt);
              strlst.Text := descrpt[0];

           with CCHELPQP do begin
              cds_help.Active := False;
              with cds_help do begin
                 CreateDataSet;
                 for i := 0 to strlst.Count - 1 do begin
                    Append;
                    Fields[0].AsString := strlst.Strings[i];
                    Post;
                 end;
              end;
           end;
              // 활성화된 폼의 Image
           FormImage := Screen.ActiveForm.GetFormImage;
           Clipboard.Assign(FormImage);
           if FormImage.Width < 700 then  CCHELPQP.Qrimg_1.Stretch := False;
           CCHELPQP.Qrimg_1.Picture.Assign(Clipboard);
     //      CCHELPQP.qrlb_form.Caption := '재고관리 (' + Screen.ActiveForm.Name + ')';
           CCHELPQP.qrlb_form.Caption := copy(Screen.ActiveForm.Caption,10,30) + '(' + Screen.ActiveForm.Name + ')';
           Screen.Cursor := crDefault;
           CCHELPQP.Preview;
           CCHELPQP.Destroy;
           CCHELPQP := nil;

           FormImage.Free;
           strlst.Free;
        end;
        }
end;

{*******************************************************************************
  함 수 명 : EndDayCheck
  함수개요 : 마감일 체크
  인수     : EndDay  :  마감일
             NowDay  :  현제일
  리턴값   : True/False
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function EndDayCheck(EndDay, NowDay: TDateTime): Boolean;
begin
    Result := False;
    if EndDay - NowDay > 0 then
    begin
        MessageDlg('최종 마감일이 지난 자료이기에 수정 삭제가 불가능합니다!!',
            mtWarning, [mbOK], 0);
        Result := True;
    end;
end;


{*******************************************************************************
  함 수 명 : RemoveBlank
  함수개요 : 특정필드(Field)에 Null이 들어가있는 경우 그 레코드를 삭제하는 루틴.. 주로 물품코드가 해당함.
  인수     : DataSet   :  데이터셋
             NullField :  필드명
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure RemoveBlank(DataSet: TADOQuery; NullField: string);
begin
    with DataSet do
    begin
        DisableControls;
        First;
        while not EOF do
        begin
            if (Trim(FieldByName(NullField).AsString) = '') then
                Delete;
            Next;
        end;
        EnableControls;
    end;
end;

{*******************************************************************************
  함 수 명 : DateZone
  함수개요 :
  인수     : dNow
             dFrom
             dTo
  리턴값   :
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function DateZone(dNow: TDateTime; var dFrom, dTo: string): string;
begin
    dFrom := FormatDateTime('YYYY-MM-', (IncMonth(dNow, -1))) + '32';
    dTo := DateToStr(dNow - 1);
    if (dFrom > dTo) then
        dTo := dFrom;
    Result := dFrom;
end;

{*******************************************************************************
  함 수 명 : fnCoKorLan_Mony
  함수개요 : 숫자를 한글로 표시
  인수     : cMony : 금액
  리턴값   : 한글숫자표시
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function fnCoKorLan_Mony(cMony: Currency): string;
var
    sMony, sTmp: string;
    i, nLoop, nCnt: Integer;
    bOne, bTwo: Boolean;
begin
    sMony := CurrToStr(cMony);
    Result := '';
    sTmp := '';
    bOne := True;
    bTwo := True;
    nLoop := Length(sMony);
    nCnt := 0;

    if (nLoop > 12) then
        Exit; // 12자리 이상은 계산하지 않는다.

    for i := nLoop downto 1 do
    begin // 낮은자리부터 시작한다.
        Inc(nCnt);
        case sMony[i] of
            '1': sTmp := '일';
            '2': sTmp := '이';
            '3': sTmp := '삼';
            '4': sTmp := '사';
            '5': sTmp := '오';
            '6': sTmp := '육';
            '7': sTmp := '칠';
            '8': sTmp := '팔';
            '9': sTmp := '구';
        else
            Continue; // 숫자가 아니면 통과
        end;

        case nCnt of // 자릿수에 따라
            2, 6, 10: sTmp := sTmp + '십';
            3, 7, 11: sTmp := sTmp + '백';
            4, 8, 12: sTmp := sTmp + '천';
        end;

        if bOne then // '만'글자는 한번만
            case nCnt of
                5..8:
                    begin
                        sTmp := sTmp + '만';
                        bOne := False;
                    end;
            end;

        if bTwo then // '억'글자도 한번만
            case nCnt of
                9..12:
                    begin
                        sTmp := sTmp + '억';
                        bTwo := False;
                    end;
            end;

        Result := sTmp + Result;
    end; { for i end }

    Result := '금' + Result + '원정';
end;

{*******************************************************************************
  함 수 명 : LastDay
  함수개요 : 해당월의 마지막 일자를 구한다.
  인수     : dNow
  리턴값   : 마지막일자
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function LastDay(dNow: TDateTime): TDateTime;
var
    wYear, wMonth, wDay: Word;
begin
    DecodeDate(dNow, wYear, wMonth, wDay);
    Inc(wMonth);
    wDay := 1;
    if (wMonth > 12) then
    begin
        wMonth := 1;
        Inc(wYear);
    end;

    Result := EncodeDate(wYear, wMonth, wDay) - 1;
end;




{*******************************************************************************
  함 수 명 : GetHospFlg
  함수개요 : 사용자의 ID를 넘겨받은후 사용자의 사업장을 리턴하는 함수
  인수     : s_UserId : 사용자 ID
  리턴값   : 사업장코드
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function GetHospFlg(s_UserId: string): string;
begin
    Result := '';
     {
   if s_UserId <> '' then
   begin
     DM1.CDSet_GetHospFlag.Active := False;
     DM1.CDSet_GetHospFlag.Parameters.ParamByName('I_WKPERS').value := s_UserId ;
     DM1.CDSet_GetHospFlag.Active := True;
     Result := DM1.CDSet_GetHospFlag.FieldByName('HOSPI_CLS').AsString;
   end;
   }
end;

{*******************************************************************************
  함 수 명 : DeleteBar
  함수개요 : 부서코드에 '-'를 지우는 함수
  인수     : Dept : 부서코드
  리턴값   : 부서코드
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function DeleteBar(Dept: string): string;
var
    index: Integer;
begin
    Result := Dept;
    index := pos('-', Result);
    if Dept <> '' then
        if index > 0 then
            Delete(Result, index, 5);
end;

{*******************************************************************************
  함 수 명 : ConCatDept
  함수개요 : 부서코드를 5자리로 리턴하는 함수
  인수     : Dept : 부서코드
  리턴값   : 부서코드
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function ConCatDept(Dept: string): string;
begin
    if Length(Dept) = 5 then
        Result := Dept
    else
    begin
        case Length(Dept) of
            1: Result := Concat(Dept, '----');
            2: Result := Concat(Dept, '---');
            3: Result := Concat(Dept, '--');
            4: Result := Concat(Dept, '-');
        end;
    end;
end;


{*******************************************************************************
  함 수 명 : DateToStr2
  함수개요 : YYYY-MM-DD형식 날짜를 YYYYMMDD형식 문자열로 변환
  인수     : dNow : 변환날짜
  리턴값   : 변환한 문자열
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function DateToStr2(dNow: TDateTime): string;
begin
    Result := DateToStr(dNow);
    Delete(Result, 5, 1);
    Delete(Result, 7, 1);
end;

{*******************************************************************************
  함 수 명 : StrToDate2
  함수개요 : 날짜형식으로 데이터변환
  인수     : sNow : 날짜변환문자열
  리턴값   : 변환일
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function StrToDate2(sNow: string): TDateTime;
var
    sDate: string;
begin
    Result := now;
    if sNow <> '' then
    begin
        sDate := sNow;
        Insert('-', sDate, 5);
        Insert('-', sDate, 8);
        Result := StrToDate(sDate);
    end;
end;

{*******************************************************************************
  함 수 명 : PutinData
  함수개요 : 특정컬럼에 특정 String 입력
  인수     : DataSet   : 테이트셋
             FieldName : 피드명
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

procedure PutinData(DataSet: TDataSet; FieldName, Data: string);
begin
    with DataSet do
    begin
        First;
        while not EOF do
        begin
            Edit;
            FieldByName(FieldName).Value := Data;
            Next;
        end;
    end;
end;

{*******************************************************************************
  함 수 명 : InsertFlag
  함수개요 : StateFlag 입력 (조회버튼시...)
  인수     : DataSet   : 테이트셋
             StateFlag : StateFlag
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

procedure InsertFlag(DataSet: TDataSet; StateFlag: string); // StateFlag 입력 (조회버튼시...)
begin
    with DataSet do
    begin
        First;
        while not EOF do
        begin
            Edit;
            if FieldByName('StateFlag').Value <> 'I' then
                FieldByName(StateFlag).Value := 'E';
            Next;
        end;
    end;
end;

{*******************************************************************************
  함 수 명 : SelectedSum
  함수개요 : 특정조건이 필드의 합만 구하는 루틴
  인수     : DataSet        : 테이트셋
             ConditionField : 비교필드
             Condition      : 비교조건값
             FieldtoSum     : 합계대상필드명
  리턴값   : 필드의 합
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function SelectedSum(DataSet: TDataSet; ConditionField, Condition, FieldtoSum: string): real;
begin
    result := 0;
    with DataSet do
    begin
        DisableControls;
        First;
        while not EOF do
        begin
            if (FieldByName(ConditionField).Value = Condition) then
                result := result + FieldByName(FieldtoSum).AsFloat;
            Next;
        end;
        EnableControls;
    end;
end;

{*******************************************************************************
  함 수 명 : YCount
  함수개요 : 특정 칼럼에 특정 String이 들어있는 레코드의 갯수
  인수     : DataSet        : 테이트셋
             Field          : 비교필드
             Search         : 비교조건값
  리턴값   : 레코드수
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
*******************************************************************************}

function YCount(DataSet: TADOQuery; Field, Search: string): Integer;
var
    TempMark: TBookMark;
begin
    result := 0;
    with DataSet do
    begin
          //    TempMark := GetBookMark;
        First;
        while not EOF do
        begin
            if FieldByName(Field).AsString = Search then
                result := result + 1;
            Next;
        end;
          //    GotoBookmark(TempMark);
          //    FreeBookmark(TempMark);
    end;
end;

{*******************************************************************************
  함 수 명 : FlagClear
  함수개요 : 계산필드 모두 지우기
  인수     : DataSet   : 데이타셋
             FlagField : 필드명
  리턴값   : True/false
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function FlagClear(DataSet: TDataSet; FlagField: string): Boolean;
begin
    try
        Result := False;
        with DataSet do
        begin
            DisableControls;
            First;
            while not (EOF) do
            begin
                Edit;
                    //            Fields[FieldByName(FlagField).Index].Clear;
                Fields[FieldByName(FlagField).Index].AsString := '';
                Post;
                Next;
            end;
            EnableControls;
        end;
    except
        Result := True; // true : error
    end;
end;

{*******************************************************************************
  함 수 명 : FlagClear2
  함수개요 : 계산필드 모두 지우기
  인수     : DataSet   : 데이타셋
             FlagField : 필드명
             ConField  : 필드명
             nState :
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function FlagClear2(DataSet: TDataSet; FlagField, ConField: string): Boolean;
begin
    Result := False;
    with DataSet do
    begin
        DisableControls;
        First;
        while not (EOF) do
        begin
            Edit;
            Fields[FieldByName(FlagField).Index].Clear;
            Fields[FieldByName(ConField).Index].Clear;
            try
                Post;
            except
                Result := True; // true : error
            end;
            Next;
        end;
        EnableControls;
    end;
end;

{*******************************************************************************
  함 수 명 : sysDelay
  함수개요 : 시간지연
  인수     : aMS :
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure sysDelay(aMs: Longint);
var
    TickCount: LongInt;
begin
    aMs := aMs * 1000;
    TickCount := GetTickCount;
    while (GetTickCount - TickCount) < aMs do
        Application.ProcessMessages;
end;

{*******************************************************************************
  함 수 명 : CheckHoliday
  함수개요 : 해당날짜가 일요일이면 '일요일'이라는 문자열을,
             공휴일이라면 '공휴일'이라는 문자열을,
             평일은 '평일'이라는 문자열을 반환한다.
  인수     : DateTime
  리턴값   : 휴일내용
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function CheckHoliday(DateTime: TDateTime): string;
var
    RegularHolidays: Variant;
    SpecialHolidays: Variant;
    i: integer;
begin
    if DayOfWeek(DateTime) = 1 then
    begin
        result := '일요일';
        exit;
    end;

    RegularHolidays := VarArrayOf(['01-01', '03-01', '04-05', '05-05', '06-06',
        '07-17', '08-15', '10-03', '12-25']);

    for i := 0 to 8 do
        if copy(dateToStr(DateTime), 6, 5) = RegularHolidays[i] then
        begin
            result := '공휴일';
            exit;
        end;

    SpecialHolidays := VarArrayOf(['2000-02-04', '2000-02-05', '2000-04-13',
        '2000-05-11', '2000-09-11', '2000-09-12',
            '2000-09-13']);
     // 음력에 따르는 설날, 석가탄신일, 추석과
     // 매년 달라지는 임시공휴일은
     // SpecialHolidays에 매년 초 추가해주어야 함.

    for i := 0 to 6 do
        if dateToStr(DateTime) = SpecialHolidays[i] then
        begin
            result := '공휴일';
            exit;
        end;

    result := '평일';
end;

{*******************************************************************************
  함 수 명 : GetNumeric
  함수개요 : 숫자리턴
  인수     : cNum
  리턴값   : 숫자값
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function GetNumeric(cNum: string): string;
var
    i: Integer;
begin
    Result := '';

    for i := 1 to Length(cNum) do
        case cNum[i] of
            '0'..'9': Result := Result + cNum[i];
        end;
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

procedure AddTitle(DataSet: TADOQuery);
var
    i: Integer;
    sAdd: string;
begin
    TempStringLst := TStringList.Create;
    with DataSet do
    begin
        sAdd := '';
        for i := 0 to (FieldCount - 1) do
        begin
            if Fields[i].Visible then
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

procedure PutData(DataSet: TADOQuery; s_Title: string);
var
    i, j: Integer;
    sData: string;
    index: Integer;
begin
    with DataSet do
    begin
        First;
        for j := 0 to (RecordCount - 1) do
        begin
            sData := '';
            for i := 0 to (FieldCount - 1) do
            begin
                if Fields[i].Visible then //2005-01-24
                begin
                    if Fields[i].Size = 0 then
                        sData := sData + (Fields[i].AsString) + #9
                    else
                    begin
                        index := pos('"', Fields[i].AsString);
                        if index > 0 then
                            sData := sData + (Fields[i].AsString) + #9
                        else if Fields[i].DataType in [ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency, ftBCD] then
                            sData := sData + '=' + (Fields[i].AsString) + #9
                        else
                            sData := sData + '="' + (Fields[i].AsString) + '"' + #9;
                    end;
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

{*******************************************************************************
  함 수 명 : GridToExcel
  함수개요 : 스트링그리드를 Excel로 저장하기.
  인수     : AGrid : 해당 스트링 그리드
             s_Title : 파일명
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure GridToExcel(AGrid: TStringGrid; s_Title: string);
var
    iRow, iCol: Integer;
    sData: string;
    index: Integer;
    TempStringLst: TStringList;
begin

    TempStringLst := TStringList.Create;

    with AGrid do
    begin
        for iRow := 0 to (RowCount - 1) do
        begin
            sData := '';
            for iCol := 0 to (ColCount - 1) do
            begin
                index := pos('"', Cells[iCol, iRow]);

                if index > 0 then
                    sData := sData + (Cells[iCol, iRow]) + #9
                else
                    sData := sData + '="' + (Cells[iCol, iRow]) + '"' + #9;

            end;
            TempStringLst.Add(SData);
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

{*******************************************************************************
  함 수 명 : ShowClientWindow
  함수개요 : MDIChild form show  ( 미생성시 생성후 show )
  인수     : FormClass : 폼클래스
             Reference : 폼
  리턴값   : Form ParentWindow pointer
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function ShowClientWindow(FormClass: TFormClass; Reference: TForm): Pointer;
begin
    if (Reference = nil) then
    begin
        LockWindowUpdate(Application.MainForm.Handle);
        Reference := FormClass.Create(Application);
        LockWindowUpdate(0);
        try
            if Pos('GE2', UpperCase(Application.exeName)) > 0 then
                Reference.ParentWindow := Application.MainForm.Handle
            else if Pos('GE3', UpperCase(Application.exeName)) > 0 then
                Reference.ParentWindow := Application.MainForm.Handle
            else if Pos('GE5', UpperCase(Application.exeName)) > 0 then
                Reference.ParentWindow := Application.MainForm.Handle
            else
                Reference.ParentWindow := Application.MainForm.Handle; //2001-12-14추가

        except
        end;
        Reference.FormStyle := fsMDIChild;
    end
    else
    begin
        BringWindowToTop(Reference.Handle);
        if Reference.WindowState = wsMinimized then
            Reference.WindowState := wsNormal;

    end;

    Result := Reference;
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
    DefaultLCID: LCID;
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
  함 수 명 : IsDigit
  함수개요 : 숫자 여부 체크
  인수     : sData : 부서코드
  리턴값   : True : 관리부서, False : Not 관리부서
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function IsDigit(sData: string): Boolean;
var
    i: Integer;
begin
    Result := False;
    for i := 1 to Length(sData) do
    begin
        Result := (sData[i] in ['0'..'9']);
        if not (Result) then
            Exit;
    end;
end;

{*******************************************************************************
  함 수 명 : CheckSunDay
  함수개요 : 일요일 여부 체크
  인수     : hAwner    :
             pCaption  :
             dtDate    : 날짜
  리턴값   : 일요일일경우는 날짜+1일, 아닐경우는 날짜
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function CheckSunDay(hAwner: THandle; pCaption: PChar;
    dtDate: TDateTime): TDateTime;
begin
    Result := dtDate;
    if (DayOfWeek(dtDate) = 1) then
    begin
        Result := dtDate + 1;
          //      MessageBox(hAwner, '일요일은 사용할 수 없습니다.', pCaption, mb_IconInformation);
    end;
end;




{*******************************************************************************
  함 수 명 : TaskState
  함수개요 : 관리부서리스트구하기
  인수     : bShow  :
             nState :
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}





procedure BringToFrontWindow(aForm: TForm);
begin
    if aForm.WindowState = wsMinimized then
        aForm.WindowState := wsNormal;
    BringWindowToTop(aForm.Handle);
end;




//EXCEL변환함수

function QryToExcel(Query: TDataSet; Option: Integer; File_nm: string): Boolean;
var
    ExcelObj: Variant;
    TmpFileNm: string;
    Curr_Pos: TBookmark;
    QryRow, QryCol: LongInt;
    liCol: Integer;

    procedure Xls_Add(Row, Col: LongInt; Text: Variant);
    begin
        ExcelObj.Cells[Row, Col].Formula := Text;
    end;
begin
    Result := True;

    if Option = 1 then
        QryRow := 1
    else
        QryRow := 0;
    liCol := 0;
    SaveDlg := TSaveDialog.Create(Application);
    SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';
    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := ExtractFileName(SaveDlg.FileName);

    try
        ExcelObj := CreateOLEObject('Excel.Application');

        try
            ExcelObj.WorkBooks.Add;
            ExcelObj.WorkSheets.Add;
            ExcelObj.Sheets[1].Name := Copy(TmpFileNm, 1, Pos('.', TmpFileNm) - 1);

            ExcelObj.Application.DisplayAlerts := False;

            for QryCol := ExcelObj.Sheets.Count downto 2 do
                ExcelObj.Sheets[QryCol].Delete;

            ExcelObj.Application.DisplayAlerts := True;

            with Query do
            begin
                DisableControls;
                Curr_Pos := GetBookmark;

                if Option = 1 then
                begin
                    liCol := 0;
                    for QryCol := 0 to FieldCount - 1 do
                    begin
                        if Fields[QryCol].Visible then
                        begin
                            Inc(liCol);
                            Xls_Add(1, liCol, Fields[QryCol].DisplayLabel);
                        end;
                    end;
                end;
                First;

                while not Eof do
                begin
                    Inc(QryRow);
                    liCol := 0;
                    for QryCol := 0 to FieldCount - 1 do
                    begin
                        if Fields[QryCol].Visible then
                        begin
                            Inc(liCol);
                            Xls_Add(QryRow, liCol, Fields[QryCol].Value);
                        end;
                    end;
                    Next;
                end;

                GotoBookmark(Curr_Pos);
                FreeBookmark(Curr_Pos);
                EnableControls;
            end;

            ExcelObj.Sheets[1].SaveAs(SaveDlg.FileName); //2005-01-24
            ExcelObj.Application.Quit; // Excel 종료
            ExcelObj := '';

            if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);
        except
            ShowMessage('자료 생성중 Error가 발생하였습니다.');
            ExcelObj.Application.Quit; // Excel 종료
            ExcelObj := '';
            Result := False;
            Exit;
        end;
    except
        ShowMessage('Excel 프로그램이 없습니다.');
        ExcelObj := '';
        Result := False;
    end;

    SaveDlg.Free;
end;

function DBGridToExcel(DBGrid: TDBGrid; Option: Integer; File_nm: string): Boolean;
var
    ExcelObj: Variant;
    TmpFileNm: string;
    Curr_Pos: TBookmark;
    QryRow, QryCol: LongInt;
    liCol: Integer;

    procedure Xls_Add(Row, Col: LongInt; Text: string);
    begin
        ExcelObj.Cells[Row, Col].Formula := Text;
    end;
begin
    Result := True;
    if Option = 1 then
        QryRow := 1
    else
        QryRow := 0;
    liCol := 0;
    SaveDlg := TSaveDialog.Create(Application);
     //2005-01-24  SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';

    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := ExtractFileName(SaveDlg.FileName);

    try
        ExcelObj := CreateOLEObject('Excel.Application');

        try
            ExcelObj.WorkBooks.Add;
            ExcelObj.WorkSheets.Add;
            ExcelObj.Sheets[1].Name := Copy(TmpFileNm, 1, Pos('.', TmpFileNm) - 1);

            ExcelObj.Application.DisplayAlerts := False;

            for QryCol := ExcelObj.Sheets.Count downto 2 do
                ExcelObj.Sheets[QryCol].Delete;
            ExcelObj.Application.DisplayAlerts := True;

            with DBGrid do
            begin
                DataSource.DataSet.DisableControls;
                Curr_Pos := DataSource.DataSet.GetBookmark;

                if Option = 1 then
                begin
                    liCol := 0;
                    for QryCol := 0 to Columns.Count - 1 do
                    begin
                        if Columns[QryCol].Visible then
                        begin
                            Inc(liCol);
                            Xls_Add(1, liCol, Columns[QryCol].Title.Caption);
                        end;
                    end;
                end;

                DataSource.DataSet.First;

                while not DataSource.DataSet.Eof do
                begin
                    Inc(QryRow);
                    liCol := 0;
                    for QryCol := 0 to Columns.Count - 1 do
                    begin
                        if Columns[QryCol].Visible then
                        begin
                            Inc(liCol);
                            Xls_Add(QryRow, liCol, Columns[QryCol].Field.AsString);
                        end;
                    end;
                    DataSource.DataSet.Next;
                end;

                DataSource.DataSet.GotoBookmark(Curr_Pos);
                DataSource.DataSet.FreeBookmark(Curr_Pos);
                DataSource.DataSet.EnableControls;
            end;

            ExcelObj.Sheets[1].SaveAs(SaveDlg.FileName);

            ExcelObj.Application.Quit; // Excel 종료
            ExcelObj := '';
            if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);
        except
            ShowMessage('자료 생성중 Error가 발생하였습니다.');
            ExcelObj.Application.Quit; // Excel 종료
            ExcelObj := '';
            Result := False;
            Exit;
        end;
    except
        ShowMessage('Excel 프로그램이 없습니다.');
        ExcelObj := '';
        Result := False;
    end;

    SaveDlg.Free;
end;

function DBGridEhToExcel(DBGrid: TDBGridEh; Option: Integer; File_nm: string): Boolean;
var
    ExcelObj: Variant;
    TmpFileNm: string;
    Curr_Pos: TBookmark;
    QryRow, QryCol: LongInt;

    procedure Xls_Add(Row, Col: LongInt; Text: string);
    begin
        ExcelObj.Cells[Row, Col].Formula := Text;
    end;
begin
    Result := True;
    if Option = 1 then
        QryRow := 1
    else
        QryRow := 0;

    SaveDlg := TSaveDialog.Create(Application);
     //  SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';

    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := ExtractFileName(SaveDlg.FileName);

    try
        ExcelObj := CreateOLEObject('Excel.Application');

        try
            ExcelObj.WorkBooks.Add;
            ExcelObj.WorkSheets.Add;
            ExcelObj.Sheets[1].Name := Copy(TmpFileNm, 1, Pos('.', TmpFileNm) - 1);

            ExcelObj.Application.DisplayAlerts := False;
            for QryCol := ExcelObj.Sheets.Count downto 2 do
                ExcelObj.Sheets[QryCol].Delete;
            ExcelObj.Application.DisplayAlerts := True;

            with DBGrid do
            begin
                DataSource.DataSet.DisableControls;
                Curr_Pos := DataSource.DataSet.GetBookmark;

                if Option = 1 then
                begin
                    for QryCol := 0 to Columns.Count - 1 do
                    begin
                        Xls_Add(1, QryCol + 1, Columns[QryCol].Title.Caption);
                    end;
                end;

                DataSource.DataSet.First;
                while not DataSource.DataSet.Eof do
                begin
                    Inc(QryRow);
                    for QryCol := 0 to FieldCount - 1 do
                    begin
                        Xls_Add(QryRow, QryCol + 1, Columns[QryCol].Field.AsString);
                    end;
                    DataSource.DataSet.Next;
                end;
                DataSource.DataSet.GotoBookmark(Curr_Pos);
                DataSource.DataSet.FreeBookmark(Curr_Pos);
                DataSource.DataSet.EnableControls;
            end;

            ExcelObj.Sheets[1].SaveAs(SaveDlg.FileName);
            ExcelObj.Application.Quit; // Excel 종료
            ExcelObj := '';
            if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);
        except
            ShowMessage('자료 생성중 Error가 발생하였습니다.');
            ExcelObj.Application.Quit; // Excel 종료
               //      ExcelObj := unAssigned;
            ExcelObj := '';
            Result := False;
            Exit;
        end;
    except
        ShowMessage('Excel 프로그램이 없습니다.');
          //    ExcelObj := unAssigned;
        ExcelObj := '';
        Result := False;
    end;

    SaveDlg.Free;
end;

function QryToTxt_XLS(Query: TDataSet; Option: Integer; File_nm: string): Boolean;
var
    Curr_Pos: TBookmark;
    TxtFile: TextFile;
    Col: Integer;
    TmpFileNm: string;
begin
    Result := True;

    SaveDlg := TSaveDialog.Create(Application);
    SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';

    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := Copy(SaveDlg.FileName, 1, Pos('.', SaveDlg.FileName) - 1);

    try
        AssignFile(TxtFile, ExtractFilePath(saveDlg.FileName) + TmpFileNm + '.xls');
        Rewrite(TxtFile);

        with Query do
        begin
            DisableControls;

            if Option = 1 then
            begin
                for Col := 0 to FieldCount - 1 do
                begin
                    if Fields[Col].Visible then
                        Write(TxtFile, Fields[Col].DisplayLabel + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
            end;

            Curr_Pos := GetBookmark;
            First;
            while not Eof do
            begin
                for Col := 0 to FieldCount - 1 do
                begin
                    if Fields[Col].Visible then
                        Write(TxtFile, Fields[Col].AsString + Char(VK_TAB));
                end;

                Write(TxtFile, #13);
                Next;
            end;

            GotoBookmark(Curr_Pos);
            FreeBookmark(Curr_Pos);
            EnableControls;
        end;

        CloseFile(TxtFile);
        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);
    except
        ShowMessage('자료 생성중 Error가 발생하였습니다.');
        Result := False;
    end;

    SaveDlg.Free;
end;

function DBGridToTxt_XLS(DBGrid: TDBGrid; Option: Integer; File_nm: string): Boolean;
var
     //  ExcelObj, TmpVar: Variant;
    Curr_Pos: TBookmark;
    TxtFile: TextFile;
    Col: Integer;
    TmpFileNm: string;
     //  S:String;
begin
    Result := True;

    SaveDlg := TSaveDialog.Create(Application);
    SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';

    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := Copy(SaveDlg.FileName, 1, Pos('.', SaveDlg.FileName) - 1);

    try
        AssignFile(TxtFile, saveDlg.FileName);
          //AssignFile(TxtFile, ExtractFilePath(saveDlg.FileName) + TmpFileNm + '.xls');
        Rewrite(TxtFile);

        with DBGrid do
        begin
            DataSource.DataSet.DisableControls;

            if Option = 1 then
            begin
                for Col := 0 to Columns.Count - 1 do
                begin
                    if Columns[Col].Visible then
                        Write(TxtFile, Columns[Col].Title.Caption + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
            end;

            Curr_Pos := DataSource.DataSet.GetBookmark;
            DataSource.DataSet.First;
            while not DataSource.DataSet.Eof do
            begin
                for Col := 0 to Columns.Count - 1 do
                begin
                    if Columns[Col].Visible then
                        Write(TxtFile, Columns[Col].Field.AsString + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
                DataSource.DataSet.Next;
            end;

            DataSource.DataSet.GotoBookmark(Curr_Pos);
            DataSource.DataSet.FreeBookmark(Curr_Pos);
            DataSource.DataSet.EnableControls;
        end;

        CloseFile(TxtFile);
        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);
    except
        ShowMessage('자료 생성중 Error가 발생하였습니다.');
        Result := False;
    end;

    SaveDlg.Free;
end;

function DBGridEhToTxt_XLS(DBGrid: TDBGridEh; Option: Integer; File_nm: string): Boolean;
var
    Curr_Pos: TBookmark;
    TxtFile: TextFile;
    li_Col: Integer;
    TmpFileNm: string;
begin
    Result := True;

    SaveDlg := TSaveDialog.Create(Application);
    SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';

    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := Copy(SaveDlg.FileName, 1, Pos('.', SaveDlg.FileName) - 1);

    try
        AssignFile(TxtFile, ExtractFilePath(saveDlg.FileName) + TmpFileNm + '.xls');
        Rewrite(TxtFile);

        with DBGrid do
        begin
            DataSource.DataSet.DisableControls;

            if Option = 1 then
            begin
                for li_Col := 0 to Columns.Count - 1 do
                begin
                    Write(TxtFile, Columns[li_Col].Title.Caption + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
            end;

            Curr_Pos := DataSource.DataSet.GetBookmark;
            DataSource.DataSet.First;

            while not DataSource.DataSet.Eof do
            begin
                for li_Col := 0 to Columns.Count - 1 do
                begin
                    Write(TxtFile, Columns[li_Col].Field.AsString + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
                DataSource.DataSet.Next;
            end;

            DataSource.DataSet.GotoBookmark(Curr_Pos);
            DataSource.DataSet.FreeBookmark(Curr_Pos);
            DataSource.DataSet.EnableControls;
        end;
        CloseFile(TxtFile);
        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);

    except
        ShowMessage('자료 생성중 Error가 발생하였습니다.');
        Result := False;
    end;
    SaveDlg.Free;
end;

(*2005-01*)

function getCombo_CODE(aComboBox: TComboBox): string;
begin
    Result := '';
    if aComboBox.Items.IndexOf(aComboBox.Text) > -1 then
        Result := TLabel(aComboBox.Items.Objects[aComboBox.Items.IndexOf(aComboBox.Text)]).Caption;
end;

function getCombo_CODE(aComboBox: TComboBox; aCODE_NAME: string): string;
begin
    Result := '';
    if aComboBox.Items.IndexOf(aCODE_NAME) > -1 then
        Result := TLabel(aComboBox.Items.Objects[aComboBox.Items.IndexOf(aCODE_NAME)]).Caption;
end;

procedure setCombo_CODE(aComboBox: TComboBox; aCODE: string);
var
    liInx: Integer;
begin
    for liInx := 0 to aComboBox.Items.Count - 1 do
    begin
        if TLabel(aComboBox.Items.Objects[liInx]).Caption = aCODE then
        begin
            aComboBox.ItemIndex := liInx;
            Break;
        end;
    end;
end;

function ExtractCd(aString: string): string;
begin
    Result := Copy(aString, 1, Pos('-', aString) - 2);
end;

function ExtractNm(aString: string): string;
begin
    Result := Copy(aString, Pos('-', aString) + 1, (Length(aString) - Pos('-', aString)));
end;

procedure addCombo_CODE(aComboBox: TComboBox; aCODE_NAME, aCODE: string);
var
    liInx: Integer;
begin
    liInx := aComboBox.Items.AddObject(aCODE_NAME, TLabel.Create(nil));
    TLabel(aComboBox.Items.Objects[liInx]).Caption := aCODE;
end;


procedure getMTR_INFO(var aDATASET: TADoQuery;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = '';
    aVENDOR: string = '';
    aPRC_CONT_YN: string = '';
    aBUY_REQ_YN: string = ''
    );
var
    lsDTE, bf_DTE: string;
begin
    lsDTE := aDTE;
    if aDTE = '' then
        lsDTE := FormatDateTime('YYYY-MM-DD', date);
    if aDTE <> '' then
        bf_DTE := IntToStr(StrToInt(Copy(aDTE, 1, 4)) - 1) + Copy(aDTE, 5, 10)
    else
        bf_DTE := IntToStr(StrToInt(Copy(lsDTE, 1, 4)) - 1) + Copy(lsDTE, 5, 10);

    with aDATASET do
    begin
        Close;
        SQL.Clear;
        SQL.Text := SQL.Text
            + #13#10 + '    select                                                                                        '
            + #13#10 + '           A.ASSET_CLS                                                            ASSET_CLS       '
            + #13#10 + '          ,A.MTR_CD                                                               MTR_CD          '
            + #13#10 + '          ,A.MTR_SUBCD                                                            MTR_SUBCD       '
            + #13#10 + '          ,A.MGT_DEPT                                                             MGT_DEPT        '
            + #13#10 + '          ,A.ACCT_CD                                                              ACCT_CD         '
            + #13#10 + '          ,A.EDI_NO                                                               EDI_NO          '
            + #13#10 + '          ,A.FEECD                                                                FEECD           '
            + #13#10 + '          ,A.VENDOR_CD                                                            VENDOR_CD       '
            + #13#10 + '          ,A.MAKER_CD                                                             MAKER_CD        '
            + #13#10 + '          ,A.MTR_NM_KOR                                                           MTR_NM_KOR      '
            + #13#10 + '          ,A.SZ                                                                   SZ              '
            + #13#10 + '          ,A.UNT                                                                  UNT             '
            + #13#10 + '          ,A.CASE_UNT                                                             CASE_UNT        '
            + #13#10 + '          ,A.AFTER_MTR_YN                                                         AFTER_MTR_YN    '
            + #13#10 + '          ,rtrim(A.DEL_DTE)                                                       DEL_DTE         '
            + #13#10 + '          ,''N''                                                                  EZTRAN          '
               ///EZ 관련 정보 확인...
        + #13#10 + '          ,isnull(A.CONV_QTY    , 1)                                              CONV_QTY        '
            + #13#10 + '          ,isnull(A.LST_PRC     , 0)                                              LST_PRC         '
            + #13#10 + '          ,isnull(A.PREORDER_YN , ''N'')                                          PREORDER_YN     '

        + #13#10 + '          ,isnull(B.MON_AVR_USE , 0)                                              MON_AVR_USE     '
            + #13#10 + '          ,isnull(B.PROT_STCK   , 0)                                              PROT_STCK       '
            + #13#10 + '          ,isnull(B.SOME_STCK   , 0)                                              SOME_STCK       '
            + #13#10 + '          ,isnull(B.USE_UNT     ,A.UNT)                                           CONV_UNT        '
            + #13#10 + '          ,isnull(                                                                                '
            + #13#10 + '            (select B_M_STCK_QTY                                                                  '
            + #13#10 + '              from GEMTSTDT  BB                                                                   '
            + #13#10 + '             where BB.ASSET_CLS = A.ASSET_CLS                                                     '
            + #13#10 + '               and BB.MTR_CD    = A.MTR_CD                                                        '
            + #13#10 + '               and BB.MTR_SUBCD = A.MTR_SUBCD                                                     '
            + #13#10 + '               and BB.DTE       = (select max(DTE)                                                '
            + #13#10 + '                                    from GEMTSTDT C                                               '
            + #13#10 + '                                   where C.ASSET_CLS = BB.ASSET_CLS                               '
            + #13#10 + '                                     and C.MTR_CD    = BB.MTR_CD                                  '
            + #13#10 + '                                     and C.MTR_SUBCD = BB.MTR_SUBCD                               '
            + #13#10 + '                                     and C.DTE       <= ''' + lsDTE + ''' ) ),0)   B_M_STCK_QTY   '
            + #13#10 + '          ,isnull(                                                                                '
            + #13#10 + '            (select AVE_PRC                                                                       '
            + #13#10 + '              from GEMAVPRT  BB                                                                   '
            + #13#10 + '             where BB.ASSET_CLS = A.ASSET_CLS                                                     '
            + #13#10 + '               and BB.MTR_CD    = A.MTR_CD                                                        '
            + #13#10 + '               and BB.MTR_SUBCD = A.MTR_SUBCD                                                     '
            + #13#10 + '               and BB.OCC_DTE       = (select max(OCC_DTE)                                        '
            + #13#10 + '                                    from GEMAVPRT C                                               '
            + #13#10 + '                                   where C.ASSET_CLS = BB.ASSET_CLS                               '
            + #13#10 + '                                     and C.MTR_CD    = BB.MTR_CD                                 '
            + #13#10 + '                                     and C.MTR_SUBCD = BB.MTR_SUBCD                               '
            + #13#10 + '                                     and C.OCC_DTE  <= ''' + lsDTE + ''' ) ),0)    AVE_PRC        '
            + #13#10 + '     from GEMTCDIT A   , GEMDPSRT B                                                               '
            + #13#10 + '    where A.ASSET_CLS = ''' + aASSET_CLS +
            '''                                                        '
            + #13#10 + '      and A.MTR_CD    = ''' + aMTR_CD +
            '''                                                        '
            + #13#10 + '      and A.MTR_SUBCD = ''' + aMTR_SUBCD +
            '''                                                        ';
        if Trim(aMGT_DEPT) <> '' then
            SQL.Text := SQL.Text
                + #13#10 + '      and A.MGT_DEPT  like isnull(rtrim(''' + aMGT_DEPT +
                '''), ''%'')                                '; //관리부서
        if Trim(aVENDOR) <> '' then
            SQL.Text := SQL.Text
                + #13#10 + '      and A.VENDOR_CD like isnull(rtrim(''' + aVENDOR + '''), ''%'')                         ';
          //거래처

        if Trim(aPRC_CONT_YN) <> '' then
            SQL.Text := SQL.Text
                + #13#10 + '      and A.PRC_CONT_YN like isnull(rtrim(''' + aPRC_CONT_YN +
                '''), ''%'')                           '; //구매요구여부

        if Trim(aBUY_REQ_YN) <> '' then
            SQL.Text := SQL.Text
                + #13#10 + '      and A.BUY_REQ_YN  like isnull(rtrim(''' + aBUY_REQ_YN +
                '''), ''%'')                           '; //단가계약여부
        SQL.Text := SQL.Text
            + #13#10 + '      and B.ASSET_CLS = A.ASSET_CLS                                                               '
            + #13#10 + '      and B.MTR_CD    = A.MTR_CD                                                                  '
            + #13#10 +
            '      and B.MTR_SUBCD = A.MTR_SUBCD                                                               ';
        SQLWriter(aDATASET);
        Open;
    end;
end;

procedure getMTR_INFO2(var aDATASET: TADoQuery;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = '';
    aVENDOR: string = '';
    aPRC_CONT_YN: string = '';
    aBUY_REQ_YN: string = ''
    );
var
    lsDTE, bf_DTE: string;
begin
    lsDTE := aDTE;
    if aDTE = '' then
        lsDTE := FormatDateTime('YYYY-MM-DD', date);
    if aDTE <> '' then
        bf_DTE := IntToStr(StrToInt(Copy(aDTE, 1, 4)) - 1) + Copy(aDTE, 5, 10)
    else
        bf_DTE := IntToStr(StrToInt(Copy(lsDTE, 1, 4)) - 1) + Copy(lsDTE, 5, 10);

    with aDATASET do
    begin
        Close;
        SQL.Clear;
        SQL.Text := SQL.Text
            + #13#10 + '    select                                                                                        '
            + #13#10 + '           A.ASSET_CLS                                                            ASSET_CLS       '
            + #13#10 + '          ,A.MTR_CD                                                               MTR_CD          '
            + #13#10 + '          ,A.MTR_SUBCD                                                            MTR_SUBCD       '
            + #13#10 + '          ,A.MGT_DEPT                                                             MGT_DEPT        '
            + #13#10 + '          ,A.ACCT_CD                                                              ACCT_CD         '
            + #13#10 + '          ,A.EDI_NO                                                               EDI_NO          '
            + #13#10 + '          ,A.FEECD                                                                FEECD           '
            + #13#10 + '          ,A.VENDOR_CD                                                            VENDOR_CD       '
            + #13#10 + '          ,A.MAKER_CD                                                             MAKER_CD        '
            + #13#10 + '          ,A.MTR_NM_KOR                                                           MTR_NM_KOR      '
            + #13#10 + '          ,A.SZ                                                                   SZ              '
            + #13#10 + '          ,A.UNT                                                                  UNT             '
            + #13#10 + '          ,A.CASE_UNT                                                             CASE_UNT        '
            + #13#10 + '          ,A.AFTER_MTR_YN                                                         AFTER_MTR_YN    '
            + #13#10 + '          ,rtrim(A.DEL_DTE)                                                       DEL_DTE         '
            + #13#10 + '          ,''N''                                                                  EZTRAN          '
            + #13#10 + '          ,isnull(A.CONV_QTY    , 1)                                              CONV_QTY        '
            + #13#10 + '          ,isnull(A.LST_PRC     , 0)                                              LST_PRC1         ' /////EZ 관련 정보 확인...
            + #13#10 + '          ,isnull(C.MAYB_PRC     , 0)                                              LST_PRC         ' /////EZ 관련 정보 확인...
            + #13#10 + '          ,isnull(A.PREORDER_YN , ''N'')                                          PREORDER_YN     '
            + #13#10 + '           ,isnull(                                                                               '
            + #13#10 + '             (select SUM(TOUT_SUM_QTY - BACK_PUTIN_SUM_QTY + BACK_POUT_SUM_QTY + ADJ_SUM_QTY)     '
            + #13#10 + '               from GEMTSTDT  BB                                                                  '
            + #13#10 + '              where BB.ASSET_CLS = A.ASSET_CLS                                                    '
            + #13#10 + '                and BB.MTR_CD    = A.MTR_CD                                                       '
            + #13#10 + '                and BB.MTR_SUBCD = A.MTR_SUBCD                                                    '
            + #13#10 + '                and (BB.DTE  >= ''' + bf_DTE + ''' AND BB.DTE  <= ''' + lsDTE + ''' )),0)   MON_AVR_USE1      '
            + #13#10 + '           , C.REQ_QTY   MON_AVR_USE      '
            + #13#10 + '          ,isnull(B.PROT_STCK   , 0)                                              PROT_STCK       '
            + #13#10 + '          ,isnull(B.SOME_STCK   , 0)                                              SOME_STCK       '
            + #13#10 + '          ,isnull(B.USE_UNT     ,A.UNT)                                           CONV_UNT        '
            + #13#10 + '          ,isnull(                                                                                '
            + #13#10 + '            (select B_M_STCK_QTY                                                                  '
            + #13#10 + '              from GEMTSTDT  BB                                                                   '
            + #13#10 + '             where BB.ASSET_CLS = A.ASSET_CLS                                                     '
            + #13#10 + '               and BB.MTR_CD    = A.MTR_CD                                                        '
            + #13#10 + '               and BB.MTR_SUBCD = A.MTR_SUBCD                                                     '
            + #13#10 + '               and BB.DTE       = (select max(DTE)                                                '
            + #13#10 + '                                    from GEMTSTDT C                                               '
            + #13#10 + '                                   where C.ASSET_CLS = BB.ASSET_CLS                               '
            + #13#10 + '                                     and C.MTR_CD    = BB.MTR_CD                                  '
            + #13#10 + '                                     and C.MTR_SUBCD = BB.MTR_SUBCD                               '
            + #13#10 + '                                     and C.DTE       <= ''' + lsDTE + ''' ) ),0)   B_M_STCK_QTY   '
            + #13#10 + '          ,isnull(                                                                                '
            + #13#10 + '            (select AVE_PRC                                                                       '
            + #13#10 + '              from GEMAVPRT  BB                                                                   '
            + #13#10 + '             where BB.ASSET_CLS = A.ASSET_CLS                                                     '
            + #13#10 + '               and BB.MTR_CD    = A.MTR_CD                                                        '
            + #13#10 + '               and BB.MTR_SUBCD = A.MTR_SUBCD                                                     '
            + #13#10 + '               and BB.OCC_DTE       = (select max(OCC_DTE)                                        '
            + #13#10 + '                                    from GEMAVPRT C                                               '
            + #13#10 + '                                   where C.ASSET_CLS = BB.ASSET_CLS                               '
            + #13#10 + '                                     and C.MTR_CD    = BB.MTR_CD                                  '
            + #13#10 + '                                     and C.MTR_SUBCD = BB.MTR_SUBCD                               '
            + #13#10 + '                                     and C.OCC_DTE  <= ''' + lsDTE + ''' ) ),0)    AVE_PRC        '
            + #13#10 + '     from GEMTCDIT A   , GEMDPSRT B, GEBRDEST_INJAE  C                                             '
            + #13#10 + '    where A.ASSET_CLS = ''' + aASSET_CLS + '''                                                    '
            + #13#10 + '      and A.MTR_CD    = ''' + aMTR_CD + '''                                                       '
            + #13#10 + '      and A.MTR_SUBCD = ''' + aMTR_SUBCD + '''                                                    ';
        if Trim(aMGT_DEPT) <> '' then
            SQL.Text := SQL.Text
                + #13#10 + '      and A.MGT_DEPT  like isnull(rtrim(''' + aMGT_DEPT + '''), ''%'')                        '; //관리부서
        if Trim(aVENDOR) <> '' then
            SQL.Text := SQL.Text
                + #13#10 + '      and A.VENDOR_CD like isnull(rtrim(''' + aVENDOR + '''), ''%'')                          ';
          //거래처
        //if Trim(aPRC_CONT_YN) <> '' then
        //    SQL.Text := SQL.Text
        //        + #13#10 + '      and A.PRC_CONT_YN like isnull(rtrim(''' + aPRC_CONT_YN + '''), ''%'')   '; //구매요구여부

        //if Trim(aBUY_REQ_YN) <> '' then
        //    SQL.Text := SQL.Text
        //        + #13#10 + '      and A.BUY_REQ_YN  like isnull(rtrim(''' + aBUY_REQ_YN + '''), ''%'')                    '; //단가계약여부
        SQL.Text := SQL.Text
            + #13#10 + '      and B.ASSET_CLS = A.ASSET_CLS                                                               '
            + #13#10 + '      and B.MTR_CD    = A.MTR_CD                                                                  '
            + #13#10 + '      and B.MTR_SUBCD = A.MTR_SUBCD                                                               '
            + #13#10 + '      and C.ASSET_CLS = A.ASSET_CLS                                                               '
            + #13#10 + '      and C.MTR_CD    = A.MTR_CD                                                                  '
            + #13#10 + '      and C.MTR_SUBCD = A.MTR_SUBCD                                                               ';
        SQLWriter(aDATASET);
        Open;
    end;
end;

procedure getUSE_MTR_INFO(var aDATASET: TADOQUERY;
    aUSE_DEPT_CD: string;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = ''
    );
var
    lsDTE: string;
begin
    lsDTE := aDTE;
    if aDTE = '' then
        lsDTE := FormatDateTime('YYYY-MM-DD', date);

    with aDATASET do
    begin
        Close;
        SQL.Clear;
        SQL.Text := SQL.Text
            + #13#10 + '    select                                                                                        '
            + #13#10 + '           A.ASSET_CLS                                     ASSET_CLS       '
            + #13#10 + '          ,A.MTR_CD                                        MTR_CD          '
            + #13#10 + '          ,A.MTR_SUBCD                                     MTR_SUBCD       '
            + #13#10 + '          ,A.MGT_DEPT                                      MGT_DEPT        '
            + #13#10 + '          ,A.ACCT_CD                                       ACCT_CD         '
            + #13#10 + '          ,A.EDI_NO                                        EDI_NO          '
            + #13#10 + '          ,A.FEECD                                         FEECD           '
            + #13#10 + '          ,A.VENDOR_CD                                     VENDOR_CD       '
            + #13#10 + '          ,A.MAKER_CD                                      MAKER_CD        '
            + #13#10 + '          ,A.MTR_NM_KOR                                    MTR_NM_KOR      '
            + #13#10 + '          ,A.SZ                                            SZ              '
            + #13#10 + '          ,A.UNT                                           UNT             '
            + #13#10 + '          ,A.CASE_UNT                                      CASE_UNT        '
            + #13#10 + '          ,isnull(A.CONV_QTY    , 1)                       CONV_QTY        '
            + #13#10 + '          ,isnull(A.LST_PRC     , 0)                       LST_PRC         '
            + #13#10 + '          ,isnull(A.PREORDER_YN , ''N'')                   PREORDER_YN     '
            + #13#10 + '          ,isnull(B.MON_AVR_USE , 0)                       MON_AVR_USE     '
            + #13#10 + '          ,isnull(B.PROT_STCK   , 0)                       PROT_STCK       '
            + #13#10 + '          ,isnull(B.SOME_STCK   , 0)                       SOME_STCK       '
            + #13#10 + '          ,isnull(                                         '
            + #13#10 + '            (select B_M_STCK_QTY                           '
            + #13#10 + '              from GEUSDLDT  BB                            '
            + #13#10 + '             where BB.ASSET_CLS = A.ASSET_CLS              '
            + #13#10 + '               and BB.MTR_CD    = A.MTR_CD                 '
            + #13#10 + '               and BB.MTR_SUBCD = A.MTR_SUBCD              '
            //+ #13#10 + '               and BB.USE_DEPT_CD = B.MANA_DEPT_CD         '
            { DONE : 2009-04-28 관리부서 -> 사용부서로 변경: 물품청구 등록(GE1101S1) setUSER_MTR_INFO 물품코드에 대해 사용부서 단위, 현재고량 조회 }
            + #13#10 + '               and BB.USE_DEPT_CD = B.USE_DEPT_CD         '    (*  *)
            + #13#10 + '               and BB.DTE       = (select max(DTE)            '
            + #13#10 + '                                    from GEUSDLDT C        '
            + #13#10 + '                                   where C.ASSET_CLS = BB.ASSET_CLS      '
            + #13#10 + '                                     and C.MTR_CD    = BB.MTR_CD         '
            + #13#10 + '                                     and C.MTR_SUBCD = BB.MTR_SUBCD      '
            + #13#10 + '                                     and C.USE_DEPT_CD = BB.USE_DEPT_CD  '
            + #13#10 + '                                     and C.DTE       <= ''' + lsDTE + ''' ) ),0)      B_M_STCK_QTY    '
            + #13#10 + '     from GEMTCDIT A   , GEUSDSTT B            '
            + #13#10 + '    where B.ASSET_CLS = ''' + aASSET_CLS + '''                                                        '
            + #13#10 + '      and B.MTR_CD    = ''' + aMTR_CD + '''                                                        '
            + #13#10 + '      and B.MTR_SUBCD = ''' + aMTR_SUBCD + '''                                                        '
            + #13#10 + '      and B.USE_DEPT_CD = ''' + aUSE_DEPT_CD + '''                                                    '
            + #13#10 + '      and A.MGT_DEPT  like isnull(rtrim(''' + aMGT_DEPT + '''), ''%'')                                ' //관리부서
            + #13#10 + '      and A.ASSET_CLS = B.ASSET_CLS                                                               '
            + #13#10 + '      and A.MTR_CD    = B.MTR_CD                                                                  '
            + #13#10 + '      and A.MTR_SUBCD = B.MTR_SUBCD                                                               ';
            SQLWriter(aDATASET);
        Open;
    end;
end;

//병동 비품 현황 조회

procedure getUSE_MTR_INFO3(var aDATASET: TADOQUERY;
    aUSE_DEPT_CD: string;
    aASSET_CLS: string;
    aMTR_CD: string;
    aMTR_SUBCD: string;
    aMGT_DEPT: string = '';
    aDTE: string = ''
    );
var
    lsDTE: string;
begin
    lsDTE := aDTE;
    if aDTE = '' then
        lsDTE := FormatDateTime('YYYY-MM-DD', date);

    with aDATASET do
    begin
        Close;
        SQL.Clear;
        SQL.Text := SQL.Text
            + #13#10 + '    select                                                                                        '
            + #13#10 + '           A.ASSET_CLS                                     ASSET_CLS       '
            + #13#10 + '          ,A.MTR_CD                                        MTR_CD          '
            + #13#10 + '          ,A.MTR_SUBCD                                     MTR_SUBCD       '
            + #13#10 + '          ,A.MGT_DEPT                                      MGT_DEPT        '
            + #13#10 + '          ,A.ACCT_CD                                       ACCT_CD         '
            + #13#10 + '          ,A.EDI_NO                                        EDI_NO          '
            + #13#10 + '          ,A.FEECD                                         FEECD           '
            + #13#10 + '          ,A.VENDOR_CD                                     VENDOR_CD       '
            + #13#10 + '          ,A.MAKER_CD                                      MAKER_CD        '
            + #13#10 + '          ,A.MTR_NM_KOR                                    MTR_NM_KOR      '
            + #13#10 + '          ,A.SZ                                            SZ              '
            + #13#10 + '          ,A.UNT                                           UNT             '
            + #13#10 + '          ,A.CASE_UNT                                      CASE_UNT        '
            + #13#10 + '          ,isnull(A.CONV_QTY    , 1)                       CONV_QTY        '
            + #13#10 + '          ,isnull(A.LST_PRC     , 0)                       LST_PRC         '
            + #13#10 + '          ,isnull(A.PREORDER_YN , ''N'')                   PREORDER_YN     '
            + #13#10 + '          ,isnull(B.MON_AVR_USE , 0)                       MON_AVR_USE     '
            + #13#10 + '          ,isnull(B.PROT_STCK   , 0)                       PROT_STCK       '
            + #13#10 + '          ,isnull(B.SOME_STCK   , 0)                       SOME_STCK       '
            + #13#10 + '          ,isnull(C.B_M_STCK_QTY  , 0)                     B_M_STCK_QTY    '
{
            + #13#10 + '          ,isnull(                                         '
            + #13#10 + '            (select B_M_STCK_QTY                           '
            + #13#10 + '              from GEEMMLDT  BB                            '
            + #13#10 + '             where BB.ASSET_CLS = A.ASSET_CLS              '
            + #13#10 + '               and BB.MTR_CD    = A.MTR_CD                 '
            + #13#10 + '               and BB.MTR_SUBCD = A.MTR_SUBCD              '
            + #13#10 + '               and BB.USE_DEPT_CD = B.MANA_DEPT_CD         '
            + #13#10 + '               and BB.DTE       = (select max(DTE)            '
            + #13#10 + '                                    from GEEMMLDT C        '
            + #13#10 + '                                   where C.ASSET_CLS = BB.ASSET_CLS      '
            + #13#10 + '                                     and C.MTR_CD    = BB.MTR_CD         '
            + #13#10 + '                                     and C.MTR_SUBCD = BB.MTR_SUBCD      '
            + #13#10 + '                                     and C.USE_DEPT_CD = BB.USE_DEPT_CD  '
            + #13#10 + '                                     and C.DTE       <= ''' + lsDTE + ''' ) ),0)      B_M_STCK_QTY    '
}
            + #13#10 + '     from GEMTCDIT A   , GEUSDSTT B,                                                                  '
            + #13#10 + '          (SELECT * FROM GEEMMLDT A                                                                   '
            + #13#10 + '           WHERE A.ASSET_CLS = ' + QuotedStr(aASSET_CLS) + '                                          '
            + #13#10 + '           and A.MTR_CD    = ' + QuotedStr(aMTR_CD) + '                                               '
            + #13#10 + '           and A.MTR_SUBCD = ' + QuotedStr(aMTR_SUBCD) + '                                            '
            + #13#10 + '           AND A.DTE  = (SELECT MAX(DTE) FROM GEEMMLDT BB                                             '
            + #13#10 + '                         WHERE A.ASSET_CLS = BB.ASSET_CLS                                             '
            + #13#10 + '                           AND A.MTR_CD = BB.MTR_CD                                                   '
            + #13#10 + '                           AND A.MTR_SUBCD = BB.MTR_SUBCD                                             '
            + #13#10 + '                           AND A.WARD_CD   = BB.WARD_CD                                               '
            + #13#10 + '                           AND DTE <= ' + QuotedStr(lsDTE) + ')                                       '
            + #13#10 + '           AND WARD_CD = ' + QuotedStr(aUSE_DEPT_CD) + '                                              '
            + #13#10 + '           ) C                                                                                        '
            + #13#10 + '    where B.ASSET_CLS = ''' + aASSET_CLS + '''                                                        '
            + #13#10 + '      and B.MTR_CD    = ''' + aMTR_CD + '''                                                        '
            + #13#10 + '      and B.MTR_SUBCD = ''' + aMTR_SUBCD + '''                                                        '
            + #13#10 + '      and B.USE_DEPT_CD = ''' + aUSE_DEPT_CD + '''                                                    '
            + #13#10 + '      and A.MGT_DEPT  like isnull(rtrim(''' + aMGT_DEPT + '''), ''%'')                                ' //관리부서
            + #13#10 + '      and A.ASSET_CLS = B.ASSET_CLS                                                               '
            + #13#10 + '      and A.MTR_CD    = B.MTR_CD                                                                  '
            + #13#10 + '      and A.MTR_SUBCD = B.MTR_SUBCD                                                               '
            + #13#10 + '      and A.ASSET_CLS *= C.ASSET_CLS                                                              '
            + #13#10 + '      and A.MTR_CD    *= C.MTR_CD                                                                 '
            + #13#10 + '      and A.MTR_SUBCD *= C.MTR_SUBCD                                                              ';
            SQLWriter(aDATASET);
        Open;
    end;
end;


procedure DBGridSort(AColumn: TColumn);
var
    sFieldName: string;
begin
    try
        if AColumn.Field.FieldKind = fkLookup then
            sFieldName := AColumn.Field.KeyFields
        else
            sFieldName := AColumn.FieldName;

        with TADODataSet(AColumn.Grid.DataSource.DataSet) do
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



function Round5_Up_Date(nValue: double): double;
var
    mValue, iResult: Double;
begin
    iResult := 0;
    if nValue > 0 then
    begin
        mValue := Trunc(nValue * 1000000) mod 10;
        if mValue >= 5 then
            iResult := Trunc(nValue * 100000) + 1
        else
            iResult := Trunc(nValue * 100000);
        Result := (iResult / 100000);
    end
    else
        Result := 0;
     //ShowMessage(FloattoStr(nValue) + '       ' +  FloatToStr(iResult/100000) );
end;




{*******************************************************************************
    함수명 : CDSToExcel
    개  요 : Client Data Set의 자료를 엑셀로 저장한다.
*******************************************************************************}

procedure CDSToExcel(ADBG: TDBGrid; AddNewKind: TXSLADDType = ADDBook);
var
    Col: integer;
    sFieldName, sFieldCaption: string;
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

    CDSToExcel(TADOQuery(ADBG.DataSource.DataSet), AddNewKind);
end;

procedure CDSToExcel(ACDS: TADOQuery; AddNewKind: TXSLADDType = ADDBook);
var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    sColumnName: string;
begin
    oldExist := True;

     //엑셀을 실행
    try
        XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
    except
    end;

    if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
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
                    Fields[i - 1].Visible := False;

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
                            else if Fields[j - 1].DataType = ftFloat then
                                XArr[jj] := FormatFloat('#,##0.00', Fields[j - 1].AsFloat)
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

function DeleteComma(sString: string): string;
var
    sSrc: string;
begin
    sSrc := Trim(sString);
    while Pos(',', sSrc) <> 0 do
    begin
        sSrc := Copy(sSrc, 1, Pos(',', sSrc) - 1) + Copy(sSrc, Pos(',', sSrc) + 1, Length(sSrc));
    end;
    Result := sSrc;
end;

procedure APProval_Ini_ReadingSection;
var
    GAINI: TIniFile;
begin
    try
        GAINI := TIniFile.Create('..\cfg\GE.INI');

          // 계라인 설정
        if not GaIni.SectionExists('APPROVALA') then
        begin
            GaIni.WriteString('APPROVALA', '계', '');
            GaIni.WriteString('APPROVALA', '계장', '');
            GaIni.WriteString('APPROVALA', '과장', '');
            GaIni.WriteString('APPROVALA', '부장', '');
            GaIni.WriteString('APPROVALA', '원장', '');

            st_ApprovalA.Add('계');
            st_ApprovalA.Add('계장');
            st_ApprovalA.Add('과장');
            st_ApprovalA.Add('부장');
            st_ApprovalA.Add('원장');
        end
        else
        begin
            GAINI.ReadSection('APPROVALA', st_ApprovalA);
        end;
    finally
        GAINI.Free;
    end;
end;


function DeleteSpace(sString: string): string;
var
    sSrc: string;
begin
    sSrc := Trim(sString);
    while Pos(' ', sSrc) <> 0 do
    begin
        sSrc := Copy(sSrc, 1, Pos(' ', sSrc) - 1) + Copy(sSrc, Pos(' ', sSrc) + 1, Length(sSrc));
    end;
    Result := sSrc;
end;





end.

