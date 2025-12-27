unit GeFunc;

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
   Db,
   DBT3,
   DBT0,
   DBT1,
   GEPassword,
   GEPassword1,
   grids,
   clipbrd,
   ADODB,
   Variants,
   Menus,
   ShellAPI;

type
   TRpcKind = (Sel, Sel2, Ins, Upd, Del, Chk, Prc);
   TPchar = array[0..256] of char;
   TUpdateMode = (umInsert, umUpdate);            // 입고, 소급
   TTableName = (tnGEMTSTDT, tnGEEMMLDT, tnGEUSDLDT);

   TUserInfo = packed record
      s_UserId : string;
      s_PassWord : string;
      s_DeptCd : string;
      s_DeptNm : string;
      s_WkGrd : string;
      b_TaskShow : Boolean;
   end;

var
   uInfo : TUserInfo;

   RpcErrorMsg : TPchar;                          // 에러메세지
   RpcErrorNo : integer;                          // 에러번호
   TempStringLst : TStringList;

function BizInfo(date : string; var BIZSNO, PRESI, ADDR, PHONE1 : string) : string;
function EndDayCheck(EndDay, NowDay : TDateTime) : Boolean;
function FlagClear2(DataSet : TDataSet; FlagField, ConField : string) : Boolean; // 계산필드 모두 지우기     데이타셋,  필드명
function GetUserPass(AOwner : TComponent; nSec : Integer) : Boolean;
function GetUserPass1(AOwner : TComponent; nSec : Integer) : Boolean;
procedure RemoveBlank(DataSet : TADOQuery; NullField : string);
procedure sysDelay(aMs : Longint);
function DateZone(dNow : TDateTime; var dFrom, dTo : string) : string;
function fnCoKorLan_Mony(cMony : Currency) : string;
function LastDay(dNow : TDateTime) : TDateTime;   // 해당월의 마지막 일자를 구한다.
function EndDay(sDept, dDmdDate : string) : TDateTime; // 해당부서의 최종마감일을 찾는다.
function GetStck(eTName : TTableName; NowDate : TDateTime; const sParams : array of string; var fQty : Real; var cMony : Currency) : LongInt;
function GetDeptNm(DeptCode : string) : string;
function ConCatDept(Dept : string) : string;      // 부서코드를 5자리로 리턴하는 함수
function DeleteBar(Dept : string) : string;       // 부서코드에 '-'를 지우는 함수
procedure PutinData(DataSet : TDataSet; FieldName, Data : string);
procedure InsertFlag(DataSet : TDataSet; StateFlag : string); // StateFlag 입력 (조회버튼시...)
function StrToDate2(sNow : string) : TDateTime;
function DateToStr2(dNow : TDateTime) : string;
function SelectedSum(DataSet : TDataSet; ConditionField, Condition, FieldtoSum : string) : real; // 특정조건이 필드의 합만 구하는 루틴
function FlagClear(DataSet : TDataSet; FlagField : string) : Boolean; // 계산필드 모두 지우기     데이타셋,           필드명
function YCount(DataSet : TADOQUery; Field, Search : string) : Integer; // 특정 칼럼에 특정 String이 들어있는 레코드의 갯수
function GetDept(s_UserId : string) : string;
function GetHospFlg(s_UserId : string) : string;
function GetNumeric(cNum : string) : string;
function CheckHoliday(DateTime : TDateTime) : string;
function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue : string) : string;
// 해당날짜가 일요일이면 '일요일'이라는 문자열을,
// 공휴일이라면 '공휴일'이라는 문자열을,
// 평일은 '평일'이라는 문자열을 반환한다.
// The function 'CheckHoliday' is apppended by Bae, Byung Heon, on June 22nd, 2000

procedure AddTitle(DataSet : TADOQuery);
procedure PutData(DataSet : TADOQuery; s_Title : string);
procedure GridToExcel(AGrid : TStringGrid; s_Title : string);
procedure FunctionKey(Key : Word; tBtn : TWinControl);

function MsgChoice(nMsg : Integer) : string;
procedure SetDateTimeFormat;

(* GE25내의 GEFunc.pas내용 추가한것임 *)
function ShowClientWindow(FormClass : TFormClass; Reference : TForm) : Pointer;
function GetMakerNM(sMaker : string) : string;
function CheckMgtDept(sDept : string) : Boolean;  // 관리부서인지???
function CheckEM(sDept : string) : Boolean;       //// 병동인지???
function IsDigit(sData : string) : Boolean;
function CheckSunDay(hAwner : THandle; pCaption : PChar;
   dtDate : TDateTime) : TDateTime;
function GetB_M_Stck(sUseDept, sManaDept, sAsset, sCd, sSub, sDte : string) : Real;

procedure GetPersonInfo(sID : string);
procedure GetMgtDeptCD(slItem : TStrings);
procedure TaskState(bShow : Boolean; nState : Integer);

procedure BringToFrontWindow(aForm : TForm);
procedure ShowWait(nMsg : Integer); overload;
procedure ShowWait(nMsg : Integer; AOwner : TForm); overload;
procedure HideWait; overload;
procedure HideWait(AOwner : TForm); overload;
procedure SetUseExecute(AUserID : string; AMenu : TMenuItem);
procedure moveApplication(aExeName : string);

implementation

uses GEWait,
   GCCommon;

function BizInfo(date : string; var BIZSNO, PRESI, ADDR, PHONE1 : string) : string;
var
   ADOQuery8 : TADOQuery;
begin

   ADOQuery8 := TADOQuery.Create(Application);
   ADOQuery8.Connection := DM0.ADOConnection1;
   with ADOQuery8 do
   begin
      Close;
      SQL.Clear;
      with SQL do
      begin
         ADD('select BIZSNO, PRESI, ADDR, PHONE1	 		 ');
         ADD('from CCSNUDHT                           ');
         ADD('where :date between SDTE and EDTE   		 ');
      end;
      Parameters.ParamByName('date').Value := date;
      try
         Open;
         Result := FieldByName('BIZSNO').AsString;
         BIZSNO := FieldByName('BIZSNO').AsString;
         PRESI := FieldByName('PRESI').AsString;
         ADDR := FieldByName('ADDR').AsString;
         PHONE1 := FieldByName('PHONE1').AsString;
         SQL.Clear;
         Close;
      except

      end;
   end;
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
      002 : Result := '변경사항을 저장하고 있습니다.';
      003 : Result := '해당 자료를 삭제하고 있습니다.';
      004 : Result := '기초 자료를 설정하고 있습니다.';
      005 : Result := '납품지시 리스트를 생성하고 있습니다.';
      006 : Result := '단가와 재고량을 재계산하고 있습니다.';
      007 : Result := '출력할 자료를 조회하고 있습니다.';
      008 : Result := '선택된 자료를 읽고 있습니다.';
      009 : Result := '완료 중입니다.';
      010 : Result := '해당 자료를 읽어들이고 있습니다.';
      011 : Result := '약품별 세부항목을 조회＊셋팅하고 있습니다.';
      012 : Result := '엑셀파일로 저장하고 있습니다.';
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

procedure FunctionKey(Key : Word; tBtn : TWinControl);
var
   FormNm : string;
   FormLen : Integer;
   PrinterSetupDialog1 : TPrinterSetupDialog;
   Formid, formname, sysid, descrpt : variant;
   rc, i : LongInt;
   FormImage : TBitMap;
   strlst : TStringList;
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

function EndDayCheck(EndDay, NowDay : TDateTime) : Boolean;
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
  함 수 명 : GetUserPass
  함수개요 :
  인수     : AOwner  :
             nSec    :
  리턴값   : True/False
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function GetUserPass(AOwner : TComponent; nSec : Integer) : Boolean;
begin
   frmPassword := TfrmPassword.Create(AOwner);
   frmPassword.Tag := nSec;
   Result := (frmPassword.ShowModal = 2);         // mrCancel
   frmPassword.Free;
end;

{*******************************************************************************
  함 수 명 : GetUserPass1
  함수개요 :
  인수     : AOwner  :
             nSec    :
  리턴값   : True/False
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function GetUserPass1(AOwner : TComponent; nSec : Integer) : Boolean;
begin
   frmPassword1 := TfrmPassword1.Create(AOwner);
   frmPassword1.Tag := nSec;
   Result := (frmPassword1.ShowModal = 2);        // mrCancel
   frmPassword1.Free;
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

procedure RemoveBlank(DataSet : TADOQuery; NullField : string);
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

function DateZone(dNow : TDateTime; var dFrom, dTo : string) : string;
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

function fnCoKorLan_Mony(cMony : Currency) : string;
var
   sMony, sTmp : string;
   i, nLoop, nCnt : Integer;
   bOne, bTwo : Boolean;
begin
   sMony := CurrToStr(cMony);
   Result := '';
   sTmp := '';
   bOne := True;
   bTwo := True;
   nLoop := Length(sMony);
   nCnt := 0;

   if (nLoop > 12) then
      Exit;                                       // 12자리 이상은 계산하지 않는다.

   for i := nLoop downto 1 do
   begin                                          // 낮은자리부터 시작한다.
      Inc(nCnt);
      case sMony[i] of
         '1' : sTmp := '일';
         '2' : sTmp := '이';
         '3' : sTmp := '삼';
         '4' : sTmp := '사';
         '5' : sTmp := '오';
         '6' : sTmp := '육';
         '7' : sTmp := '칠';
         '8' : sTmp := '팔';
         '9' : sTmp := '구';
      else
         Continue;                                // 숫자가 아니면 통과
      end;

      case nCnt of                                // 자릿수에 따라
         2, 6, 10 : sTmp := sTmp + '십';
         3, 7, 11 : sTmp := sTmp + '백';
         4, 8, 12 : sTmp := sTmp + '천';
      end;

      if bOne then                                // '만'글자는 한번만
         case nCnt of
            5..8 :
               begin
                  sTmp := sTmp + '만';
                  bOne := False;
               end;
         end;

      if bTwo then                                // '억'글자도 한번만
         case nCnt of
            9..12 :
               begin
                  sTmp := sTmp + '억';
                  bTwo := False;
               end;
         end;

      Result := sTmp + Result;
   end;                                           { for i end }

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

function LastDay(dNow : TDateTime) : TDateTime;
var
   wYear, wMonth, wDay : Word;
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
  함 수 명 : EndDay
  함수개요 : 해당부서의 최종마감일을 찾는다.
  인수     : sDept : 부서코드
             dDmdDate : 비교날짜
  리턴값   : 최종마감일
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function EndDay(sDept, dDmdDate : string) : TDateTime;
begin
   with DM0.CDS182 do
   begin
      if not (Active) then
      begin
         Parameters.ParamByName('I_CODEGUBN').Value := '182';
         Open;
      end;

      Filter := 'CCD = ''' + sDept + '''';
      Filtered := True;
      try
         if (CompareText(dDmdDate, FieldByName('CODNAME').AsString) < 0) then
            Result := StrToDate(dDmdDate)
         else
            Result := StrToDate(FieldByName('CODNAME').AsString);
      except
         Result := StrToDate(Copy(dDmdDate, 1, 4) + '-01-01');
      end;
      Close;
   end;
end;

{*******************************************************************************
  함 수 명 : GetStck
  함수개요 : 재고량 구하기
  인수     : eTName  : 재고량구할 테이블
             NowDate : 조회기간의 시작일
             sParams : 데이타 순서
             var  fQty  : 재고량    in/out
             var  cMony : 재고금액  in/out
  리턴값   : 0
  작 성 일 :
  수 정 일 :
  수정내역 :
  특기사항 :
     tnGEMTSTDT : ASSET_CLS, MTR_CD, MTR_SUBCD
     tnGEEMMLDT : USE_DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD
     tnGEUSDLDT : USE_DPET_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD
*******************************************************************************}

function GetStck(eTName : TTableName; NowDate : TDateTime;
   const sParams : array of string;
   var fQty : Real; var cMony : Currency) : LongInt;
var
   sDateFrom, sDateTo, sNowMonth : string;
   lsEPSTDT, lsEPMLDT, lsEPDLDT : string;
begin
   Result := 0;
   sDateFrom := FormatDateTime('YYYY-01-00', NowDate);
   sDateTo := FormatDateTime('YYYY-MM-DD', (NowDate - 1));
   sNowMonth := FormatDateTime('YYYY-MM-%', (NowDate));

   (*물품재고현황월통계 ==전일재고==*)
   lsEPSTDT := ' select isnull(sum(B_M_STCK_QTY +                                                '
      + '                   (PUTIN_SUM_QTY + BACK_PUTIN_SUM_QTY) -                        '
      + '                   (TOUT_SUM_QTY + BACK_POUT_SUM_QTY + ADJ_SUM_QTY)), 0) TotStck '
      + '  from  GEMTSTDT                                                                 '
      + '  where ASSET_CLS     = :I_ASSET_CLS                                             '
      + '    and MTR_CD    = :I_MTR_CD                                                    '
      + '    and MTR_SUBCD = :I_MTR_SUBCD                                                 '
      + '    and DTE between :I_DTE_F and :I_DTE_T                                        '
      + '    and (   DTE like :I_DTE_ED                                                   '
      + '         or DTE like :I_DTE_ST                                                   '
      + '         or DTE like :I_DTE_NW    )                                              ';

   (*비상약품품목별월통계 == 전일재고 ==*)
   lsEPMLDT := ' select  isnull(sum(A.B_M_STCK_QTY + A.PUTIN_SUM_QTY + A.BACK_PUTIN_SUM_QTY          '
      + '                 - A.TOUT_SUM_QTY - A.BACK_POUT_SUM_QTY), 0)                 TotQty, '
      + '        isnull(sum((A.B_M_STCK_QTY + A.PUTIN_SUM_QTY + A.BACK_PUTIN_SUM_QTY          '
      + '                 - A.TOUT_SUM_QTY - A.BACK_POUT_SUM_QTY) * B.AVE_PRC), 0)    TotMony '
      + '  from  GEEMMLDT A, GEMAVPRT B                                                       '
      + ' where  B.ASSET_CLS   = A.ASSET_CLS                                                  '
      + '   and B.MTR_CD      = A.MTR_CD                                                      '
      + '   and B.MTR_SUBCD   = A.MTR_SUBCD                                                   '
      + '   and B.OCC_DTE     = (select max(C.OCC_DTE)                                        '
      + '                          from GEMAVPRT C                                            '
      + '                         where C.ASSET_CLS = A.ASSET_CLS                             '
      + '                           and C.MTR_CD    = A.MTR_CD                                '
      + '                           and C.MTR_SUBCD = A.MTR_SUBCD                             '
      + '                           and C.OCC_DTE   <= A.DTE                                  '
      + '                       )                                                             '
      + '   and A.USE_DEPT_CD = :USE_DEPT_CD                                                  '
      + '   and A.WARD_CD     = :WARD_CD                                                      '
      + '   and A.ASSET_CLS   = :ASSET_CLS                                                    '
      + '   and A.MTR_CD      = :MTR_CD                                                       '
      + '   and A.MTR_SUBCD   = :MTR_SUBCD                                                    '
      + '   and A.DTE     between :DTE_F and :DTE_T                                           '
      + '   and A.DTE     not like :DTE_32                                                    ';

   (*사용부서품목별월통계 == 전일재고 ==*)
   lsEPDLDT := ' select isnull(sum(B_M_STCK_QTY + PUTIN_SUM_QTY + BACK_PUTIN_SUM_QTY -                      '
      + '               (TOUT_SUM_QTY + BACK_POUT_SUM_QTY + ADJ_SUM_QTY + OCS_SUM_QTY)), 0) TotStck, '
      + '       convert(numeric(16,2),0)                                               TotMony       '
      + '  from GEUSDLDT                                                                             '
      + ' where USE_DEPT_CD  = :I_USE_DEPT_CD                                                        '
      + '   and MANA_DEPT_CD = :I_MANA_DEPT_CD                                                       '
      + '   and ASSET_CLS    = :I_ASSET_CLS                                                          '
      + '   and MTR_CD       = :I_MTR_CD                                                             '
      + '   and MTR_SUBCD    = :I_MTR_SUBCD                                                          '
      + '   and DTE between :I_DTE_F and :I_DTE_T                                                    '
      + '   and DTE not like :I_DTE_32                                                               ';

   with DM3.CDStock do
   begin
      SQL.Clear;
      case eTName of
         tnGEMTSTDT :
            begin
               (*물품재고현황월통계 ==전일재고==*)
               SQL.Text := lsEPSTDT;
               Parameters.ParamByName('I_ASSET_CLS').Value := sParams[0];
               Parameters.ParamByName('I_MTR_CD').Value := sParams[1];
               Parameters.ParamByName('I_MTR_SUBCD').Value := sParams[2];
               Parameters.ParamByName('I_DTE_F').Value := sDateFrom;
               Parameters.ParamByName('I_DTE_T').Value := sDateTo;
               Parameters.ParamByName('I_DTE_ED').Value := '%-00';
               Parameters.ParamByName('I_DTE_ST').Value := '%-32';
               Parameters.ParamByName('I_DTE_NW').Value := sNowMonth;
            end;
         tnGEEMMLDT :                             // 수량, 금액
            begin
               (*비상약품품목별월통계 == 전일재고 ==*)
               SQL.Text := lsEPMLDT;
               Parameters.ParamByName('USE_DEPT_CD').Value := sParams[0];
               Parameters.ParamByName('WARD_CD').Value := sParams[1];
               Parameters.ParamByName('ASSET_CLS').Value := sParams[2];
               Parameters.ParamByName('MTR_CD').Value := sParams[3];
               Parameters.ParamByName('MTR_SUBCD').Value := sParams[4];
               Parameters.ParamByName('DTE_F').Value := sDateFrom;
               Parameters.ParamByName('DTE_T').Value := sDateTo;
               Parameters.ParamByName('DTE_32').Value := '%-32';

            end;
         tnGEUSDLDT :                             // 수량, 금액 = 0
            begin
               (*사용부서품목별월통계 == 전일재고 ==*)
               SQL.Text := lsEPDLDT;
               Parameters.ParamByName('I_USE_DEPT_CD').Value := sParams[0];
               Parameters.ParamByName('I_MANA_DEPT_CD').Value := sParams[1];
               Parameters.ParamByName('I_ASSET_CLS').Value := sParams[2];
               Parameters.ParamByName('I_MTR_CD').Value := sParams[3];
               Parameters.ParamByName('I_MTR_SUBCD').Value := sParams[4];
               Parameters.ParamByName('I_DTE_F').Value := sDateFrom;
               Parameters.ParamByName('I_DTE_T').Value := sDateTo;
               Parameters.ParamByName('I_DTE_32').Value := '%-32';
            end;
      else
         Exit;
      end;
   end;

   with DM3.CDStock do
   begin
      Open;
      fQty := Fields[0].AsFloat;
      cMony := Fields[1].AsCurrency;
      Close;
   end;
end;

{*******************************************************************************
  함 수 명 : GetDept
  함수개요 : 사용자의 ID를 넘겨받은후 사용자의 부서코드를 리턴하는 함수
  인수     : s_UserId : 사용자 ID
  리턴값   : 부서코드
  작 성 일 :
  수 정 일 : 2002.06.04
  수정내역 : DEPT_CD 에서  TRT_DEPT 로 수정
  특기사항 : ge0, ge1 ->  DEPT_CD
             나머지는 ->  TRT_DEPT
*******************************************************************************}

function GetDept(s_UserId : string) : string;
var
   MutHandle0, MutHandle1 : THandle;
   sExeName : string;
begin
   Result := '';

   if s_UserId <> '' then
   begin
      DM1.CDSet_IdDept.Active := False;
      DM1.CDSet_IdDept.Parameters.ParamByName('I_WKPERS').value := s_UserId;
      DM1.CDSet_IdDept.Active := True;
      {2004-05-12 수정 LCN
          MutHandle0 := OpenMuTex(MUTEX_ALL_ACCESS, False, 'GE0');
          MutHandle1 := OpenMuTex(MUTEX_ALL_ACCESS, False, 'GE1');
          if (MutHandle0 <> 0) or (MutHandle1 <> 0) then
             Result := DM1.CDSet_IdDept.FieldByName('DEPT_CD').AsString
          else
             Result := DM1.CDSet_IdDept.FieldByName('TRT_DEPT').AsString;
      }
      sExeName := UpperCase(Application.ExeName);
      if (Pos('GE0.EXE', sExeName) > 0) or (Pos('GE1.EXE', sExeName) > 0) then
         Result := DM1.CDSet_IdDept.FieldByName('DEPT_CD').AsString
      else
         Result := DM1.CDSet_IdDept.FieldByName('TRT_DEPT').AsString;

   end;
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

function GetHospFlg(s_UserId : string) : string;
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

function DeleteBar(Dept : string) : string;
var
   index : Integer;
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

function GetDeptNm(DeptCode : string) : string;
begin
   Result := '';
   try

      if DeptCode <> '' then
      begin
         DM1.CDSet_Eqal.Active := False;
         DM1.CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := DeptCode;
         DM1.CDSet_Eqal.Active := True;
         Result := DM1.CDSet_Eqal.FieldByName('DEPT_NM').AsString;
      end;
   except
      Result := '';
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

function DateToStr2(dNow : TDateTime) : string;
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

function StrToDate2(sNow : string) : TDateTime;
var
   sDate : string;
begin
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

procedure PutinData(DataSet : TDataSet; FieldName, Data : string);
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

procedure InsertFlag(DataSet : TDataSet; StateFlag : string); // StateFlag 입력 (조회버튼시...)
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

function SelectedSum(DataSet : TDataSet; ConditionField, Condition, FieldtoSum : string) : real;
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

function YCount(DataSet : TADOQuery; Field, Search : string) : Integer;
var
   TempMark : TBookMark;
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

function FlagClear(DataSet : TDataSet; FlagField : string) : Boolean;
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
      Result := True;                             // true : error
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

function FlagClear2(DataSet : TDataSet; FlagField, ConField : string) : Boolean;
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
            Result := True;                       // true : error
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

procedure sysDelay(aMs : Longint);
var
   TickCount : LongInt;
begin
   aMs := aMs * 1000;
   TickCount := GetTickCount;
   while GetTickCount - TickCount < aMs do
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

function CheckHoliday(DateTime : TDateTime) : string;
var
   RegularHolidays : Variant;
   SpecialHolidays : Variant;
   i : integer;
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

function GetNumeric(cNum : string) : string;
var
   i : Integer;
begin
   Result := '';

   for i := 1 to Length(cNum) do
      case cNum[i] of
         '0'..'9' : Result := Result + cNum[i];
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

{*******************************************************************************
  함 수 명 : GridToExcel
  함수개요 : 스트링그리드를 Excel로 저장하기.
  인수     : AGrid : 해당 스트링 그리드
             s_Title : 파일명
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure GridToExcel(AGrid : TStringGrid; s_Title : string);
var
   iRow, iCol : Integer;
   sData : string;
   index : Integer;
   TempStringLst : TStringList;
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

function ShowClientWindow(FormClass : TFormClass; Reference : TForm) : Pointer;
begin
   if (Reference = nil) then
   begin
      LockWindowUpdate(Application.MainForm.Handle);
      Reference := FormClass.Create(Application);
      LockWindowUpdate(0);
      try
         if Application.Name = 'GE2' then
            Reference.ParentWindow := Application.MainForm.Handle
         else
            if Application.Name = 'GE3' then      //2003.06.02
            Reference.ParentWindow := Application.MainForm.Handle
         else
            if Application.Name = 'GE5' then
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
  함 수 명 : GetMakerNM
  함수개요 : 제조회사명 가져오기
  인수     : sMaker  : 제조회사 코드
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function GetMakerNM(sMaker : string) : string;
begin
   Result := '';
   try
      with DM0.CDMaker do
      begin
         Parameters.ParamByName('I_MAKER_CD').Value := sMaker;
         Open;
         Result := FieldByName('MAKER_NM').AsString;
         Close;
      end;
   except
      Result := '';
   end;
end;

{*******************************************************************************
  함 수 명 : CheckMgtDept
  함수개요 : 관리부서 여부 체크
  인수     : sDept : 부서코드
  리턴값   : True : 관리부서, False : Not 관리부서
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function CheckMgtDept(sDept : string) : Boolean;  // True : 관리부서다.
begin

   Result := False;
   try
      with DM3.CDAcctNM do
      begin
         Parameters.ParamByName('I_MGT_DEPT_CD').Value := sDept;
         Parameters.ParamByName('I_ASSET_CLS').Value := '1';

         Open;
         Result := (RecordCount > 0);
         Close;
      end;
   except
      Result := False;
   end;
end;

{*******************************************************************************
  함 수 명 : CheckEM
  함수개요 : 병동 여부 체크
  인수     : sDept : 부서코드
  리턴값   : True : 관리부서, False : Not 관리부서
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function CheckEM(sDept : string) : Boolean;
begin
   try
      with DM0.CDGee do
      begin
         Parameters.ParamByName('I_EM_DEPT_CD').Value := sDept;
         Open;

         Result := (RecordCount <= 0);
         Close;
      end;
   except
      Result := False;
   end;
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

function IsDigit(sData : string) : Boolean;
var
   i : Integer;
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

function CheckSunDay(hAwner : THandle; pCaption : PChar;
   dtDate : TDateTime) : TDateTime;
begin
   Result := dtDate;
   if (DayOfWeek(dtDate) = 1) then
   begin
      Result := dtDate + 1;
      //      MessageBox(hAwner, '일요일은 사용할 수 없습니다.', pCaption, mb_IconInformation);
   end;
end;

{*******************************************************************************
  함 수 명 : GetB_M_Stck
  함수개요 : 사용부서 현재고량 구하기
  인수     : sUserDept : 사용부서
             sManaDept : 관리부서
             sAsset    : 자산관리부서
             sCD       : 물품코드
             sSub      : 물품부코드
             sDte      : 기준일
  리턴값   : Real 현재고량
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

function GetB_M_Stck(sUseDept, sManaDept, sAsset, sCd, sSub, sDte : string) : Real;
begin
   Result := 0;
   try
      with DM3, CDStck do
      begin
         Parameters.ParamByName('USE_DEPT_CD').Value := sUseDept;
         Parameters.ParamByName('MANA_DEPT_CD').Value := sManaDept;
         Parameters.ParamByName('ASSET_CLS').Value := sAsset;
         Parameters.ParamByName('MTR_CD').Value := sCd;
         Parameters.ParamByName('MTR_SUBCD').Value := sSub;
         Parameters.ParamByName('DTE').Value := sDte;

         Open;
         if (RecordCount > 0) then
            Result := FieldByName('B_M_STCK_QTY').AsFloat;
         Close;
      end;
   except
      Result := 0;
   end;
end;

{*******************************************************************************
  함 수 명 : GetPersonInfo
  함수개요 : 사용자 정보 구해서 전역변수 설정
  인수     : sID : 사용자아이디
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure GetPersonInfo(sID : string);
begin
   try
      with DM0.CDInfo do
      begin
         Parameters.ParamByName('I_WKPERS').Value := sID;
         Open;
         s_Dept_CD := FieldByName('DEPT_CD').AsString;
         s_WkGrd := FieldByName('WK_GRD').AsString;
         Close;
      end;
   except
      s_Dept_CD := '';
      s_WkGrd := '';
   end;
end;

{*******************************************************************************
  함 수 명 : GetMgtDeptCD
  함수개요 : 관리부서리스트구하기
  인수     : sIItem :
  리턴값   : 없음
  작 성 일 :
  수 정 일 :
  수정내역 :
*******************************************************************************}

procedure GetMgtDeptCD(slItem : TStrings);
begin
   with DM3.CDDept do
   begin
      if Active then
         First
      else
         Open;
      while not (EOF) do
      begin
         slItem.Add(FieldByName('DEPT_CD').AsString);
         Next;
      end;
      Close;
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

procedure TaskState(bShow : Boolean; nState : Integer);
var
   hTaskBar : THandle;
   pTask : PChar;
begin
   if not (bShow) then
      Exit;

   pTask := StrAlloc(50);
   StrPCopy(pTask, 'Shell_TrayWnd');
   hTaskBar := FindWindow(pTask, nil);
   ShowWindow(hTaskBar, nState);
   StrDispose(pTask);
end;

function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue : string) : string;
var
   ADOQuery8 : TADOQuery;
begin
   try
      ADOQuery8 := TADOQuery.Create(Application);
      ADOQuery8.Connection := DM0.ADOConnection1;
      with ADOQuery8 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' Select ' + ArgReField
            + '   From ' + ArgTableName
            + '  Where ' + ArgFieldName
            + '           = ''' + ArgFieldValue + '''';
         try
            Open;
            Result := FieldByName(ArgReField).AsString;
            SQL.Clear;
            Close;
         except

         end;
      end;
   except
      Result := '';
   end;
end;

procedure ShowWait(nMsg : Integer);
begin
   ShowWait(nMsg, nil);                           //2004-08-19
end;

procedure ShowWait(nMsg : Integer; AOwner : TForm);
begin
   try
      Screen.Cursor := crHourGlass;
      if (FindWindow('TGEWaitFrm', nil) > 0) then
         Exit;                                    //'GEWaitFrm'
      if (AOwner <> nil) then
      begin
         EnableWindow(AOwner.Handle, False);
         EnableWindow(AOwner.ParentWindow, False);
      end;
      GEWaitFrm := TGEWaitFrm.Create(TComponent(AOwner));
      GEWaitFrm.lbl_Message.Caption := MsgChoice(nMsg);
      GEWaitFrm.Show;
      Application.ProcessMessages;
   except
   end;
end;

procedure HideWait;
begin
   HideWait(nil);                                 //2004-08-19

end;

procedure HideWait(AOwner : TForm);
begin
   try
      Screen.Cursor := crDefault;
      if (FindWindow('TGEWaitFrm', nil) <= 0) then
         Exit;                                    //'GEWaitFrm'
      GEWaitFrm.Free;
      if (AOwner <> nil) then
      begin
         EnableWindow(AOwner.Handle, True);
         EnableWindow(AOwner.ParentWindow, True);
      end;

   except
   end;
end;

procedure BringToFrontWindow(aForm : TForm);
begin
   if aForm.WindowState = wsMinimized then
      aForm.WindowState := wsNormal;
   BringWindowToTop(aForm.Handle);
end;

procedure SetUseExecute(AUserID : string; AMenu : TMenuItem);
var
   ADOQuery8 : TADOQuery;
   liInx : Integer;
   menuExe : TMenuItem;
begin
   try
      liInx := 1;
      ADOQuery8 := TADOQuery.Create(Application);
      ADOQuery8.Connection := DM0.ADOConnection1;
      with ADOQuery8 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select A.FILENAME, A.FILEDESC           '
            + '   from CCEXECUT  A                      '
            + '       ,CCEXUSRT  B                      '
            + '  where B.FILENAME  = A.FILENAME         '
            + '    and B.WKPERS    = ''' + AUserID + ''''
            + '  order by B.FILENAME                   ';
         Open;
         if RecordCount = 0 then
            Exit;
         AMenu.Clear;
         while not (EOF) do
         begin

            if Pos(FieldByName('FILENAME').AsString, Application.ExeName) <= 0 then
            begin
               menuExe := TmenuItem.Create(Application);

               menuExe.Caption := FieldByName('FILEDESC').AsString;
               menuExe.Name := FieldByName('FILENAME').AsString;
               menuExe.OnClick := AMenu.OnClick;
               Amenu.Add(menuExe);
            end;
            Next;
         end;
      end;
   except
   end;
end;

procedure moveApplication(aExeName : string);
var
   Pass_Str : string;
   hWndMe : Hwnd;
begin
   try
      // 만약 이전 instance를 찾았다면 전방(front)로 보낸다
      // 이전 application의 class and title로 찾는다
      hWndMe := FindWindow(PChar('TApplication'), PChar(aExeName));
      if (hWndMe <> 0) then
      begin
         BringWindowToTop(hWndMe);
         ShowWindow(hWndMe, SW_SHOWNORMAL);
         exit;
      end;

      Pass_Str := s_UserId + ' ' + s_PassWord + ' ';
      ShellExecute(Application.MainForm.Handle, 'open', PChar(aExeName + '.exe'), PChar(Pass_Str), '', SW_SHOW);
   finally
      hWndMe := 0;
   end;
end;

end.
