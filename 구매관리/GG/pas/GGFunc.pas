unit GGFunc;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, Provider, EntProv, StdCtrls, Buttons, ExtCtrls, ComCtrls, ccchelp2, ccchelpp, sld000_c, clipbrd;
//uses
 // Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
 // Db, DBClient, Provider, EntProv, odet3020,DModule3, DBT0, DBT1, GEPassword;
type
   TRpcKind = (Sel, Sel2, Ins, Upd, Del, Chk, Prc);
   TPchar   = array[0..256]   of char;
   TUpdateMode = (umInsert, umUpdate);  // 입고, 소급
   TTableName  = (tnGEMTSTDT, tnGEEMMLDT, tnGEUSDLDT);

var
  RpcErrorMsg : TPchar;   // 에러메세지
  RpcErrorNo  : integer;   // 에러번호

function ShowClientWindow(FormClass : TFormClass; Reference : TForm) : Pointer;
function DateToStr2(dNow : TDateTime) : String; //'19990101'
function StrToDate2(sNow : String) : TDateTime; //'1999-01-01'
function StrToDate3(sNow : String) : String;   //'1999-01-01'
function GetPsNm(s_UserId: String): String;        //사용자ID로 사용자명 가져오기
function GetDeptNm(s_DeptId: String): String;
function FlagClear(DataSet : TDataSet; FlagField : String) : Boolean;    // 계산필드 모두 지우기     데이타셋,           필드명
function ReplaceChar(sData: String): String;
procedure FunctionKey(Key : Word; tBtn: TWinControl);
function RpcCallNoError(RpcKind	: TRpcKind;  //rpc 구분자
                        RpcRet 	: longint;   //rpc 처리후 return 눅
                        RpcName	: string ;    //rpc name
                        var RpcErrorMsg: TPchar):Boolean;  external 'c:\snuh\dll\sup_comm.dll';
// 시스템환경 상태에서의 error 메세지만 처리 (이후는 프로그램머가 처리)
function RpcSystemNoError(RpcKind: TRpcKind;
 		   	  RpcRet : longint;
                          RpcName: string;
                          var RpcErrorMsg: TPchar):Boolean; external 'c:\snuh\dll\sup_comm.dll';
function RpcErrorProcess(RpcRet	: longint;
   			 RpcName : string;
                         var RpcErrorMsg: TPchar;
			     msg1: string;
			     msg2: string;
                             msg3: string):Boolean;  external 'c:\snuh\dll\sup_comm.dll'

implementation
uses GGDMT;

procedure FunctionKey(Key : Word; tBtn: TWinControl);
var
   FormNm  : String;
   FormLen : Integer;
   PrinterSetupDialog1 : TPrinterSetupDialog;
   Formid, formname, sysid, descrpt : variant;
   rc, i     : LongInt;
   FormImage : TBitMap;
   strlst    : TStringList;
begin
   // 도움말
   if Key = vk_F1 then
   begin
      Screen.Cursor := crHourGlass;
      if Screen.ActiveForm.FormStyle <> fsMDIChild then
      begin
         FormLen := Pos('_', tBtn.Name);
         if FormLen = 0 then
            FormNm := tBtn.Name
         else
            FormNm := Copy(tBtn.Name, 1, FormLen - 1);
      end
      else
         FormNm := Screen.ActiveForm.Name;

      // 업무화면 설명서
      CCHELPS2 := TCCHELPS2.Create(nil);
      CCHELPS2.ed_formid.Text := Screen.ActiveForm.Name;
      CCHELPS2.ShowModal;
      Screen.Cursor := crDefault;
   end
   // 사용자 설명서
   else if Key = vk_F10 then
   begin
      Screen.Cursor := crHourGlass;

      if not Assigned(CCHELPQP) then
         CCHELPQP := TCCHELPQP.Create(nil);

      strlst := TStringList.Create;

      //sld000_c
      rc := cc_form_help_select(Screen.ActiveForm.Name,
                                Formid, Formname, SysId, descrpt);


      if RpcCallNoError(Sel, rc, 'cc_form_help_select', RpcErrorMsg) then
         strlst.Text := descrpt[0];

      with CCHELPQP do
      begin
         cds_help.Active := False;
         with cds_help do
         begin
            CreateDataSet;
            for i := 0 to strlst.Count - 1 do
            begin
            Append;
            Fields[0].AsString := strlst.Strings[i];
            Post;
            end;
         end;
      end;
         // 활성화된 폼의 Image
      FormImage := Screen.ActiveForm.GetFormImage;
      Clipboard.Assign(FormImage);
      if FormImage.Width < 700 then
        CCHELPQP.Qrimg_1.Stretch := False;
      CCHELPQP.Qrimg_1.Picture.Assign(Clipboard);
//    CCHELPQP.qrlb_form.Caption := '원무관리 (' + Screen.ActiveForm.Name + ')';
      CCHELPQP.qrlb_form.Caption := Screen.ActiveForm.Caption;
      // copy(Screen.ActiveForm.Caption, 10,30) + '(' + Screen.ActiveForm.Name + ')';
      Screen.Cursor := crDefault;
      CCHELPQP.Preview;
      CCHELPQP.Destroy;
      CCHELPQP := nil;

      FormImage.Free;
      strlst.Free;
   end;
end;

function  DateToStr2(dNow : TDateTime) : String;
begin
   Result := DatetoStr(dNow);
   Delete(Result, 5, 1);
   Delete(Result, 7, 1);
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
      Reference := FormClass.Create(Application);
      try
         if Application.Name = 'GE2' then
            Reference.ParentWindow := Application.MainForm.Handle
         else if Application.Name = 'GE3' then  //2003.06.02
            Reference.ParentWindow := Application.MainForm.Handle
         else if Application.Name = 'GE5' then
            Reference.ParentWindow := Application.MainForm.Handle
         else Reference.ParentWindow := Application.MainForm.Handle ; //2001-12-14추가

      except
      end;
      Reference.FormStyle    := fsMDIChild;
   end else
      BringWindowToTop(Reference.Handle);

   Result := Reference;
end;



function StrToDate2(sNow : String) : TDateTime;
var
  sDate : String;
begin
  if sNow <> '' then
  begin
   sDate := sNow;
   Insert('-', sDate, 5);
   Insert('-', sDate, 8);
   Result := StrToDate(sDate);
  end;
end;


function StrToDate3(sNow : String) : String;
var
   sDate : String;
begin
  Result := '';
  if sNow <> '' then
  begin
   sDate := sNow;
   Insert('-', sDate, 5);
   Insert('-', sDate, 8);
   Result := sDate;
  end;
end;





function GetPsNm(s_UserId: String): String;
begin
  Result := '';
  if s_UserId <> '' then
  begin
    GGDMS.CDSET_PS.Active := False;
    GGDMS.CDSET_PS.Parameters.ParamByName('I_ID').value := s_UserId;
    GGDMS.CDSET_PS.Active := True;
    Result := GGDMS.CDSET_PS.FieldByName('NM').AsString;
  end;
end;


function GetDeptNm(s_DeptId: String): String;
begin
  Result := '';
  if s_DeptId <> '' then
  begin
      GGDMS.CDSET_DEPT.Active := False;
      GGDMS.CDSET_DEPT.Parameters.ParamByName('I_DEPTCD').value := s_DeptId;
      GGDMS.CDSET_DEPT.Active := True;
      Result := GGDMS.CDSET_DEPT.FieldByName('DEPT_NM').AsString;
  end;
end;

function FlagClear(DataSet : TDataSet; FlagField : String) : Boolean;
begin
   Result := False;
   with DataSet do begin
      DisableControls;
      First;
      while not(EOF) do begin
         Edit;
         Fields[FieldByName(FlagField).Index].Clear;
         try
            Post;
         except
            Result := True;  // true : error
         end;
         Next;
      end;
      EnableControls;
   end;
end;



//숫자의 ','를 null로 바꾼다.
function ReplaceChar(sData: String): String;
var
   sStr : string;
   i,str_len: integer;
begin
   if trim(sData) = '' then
      Result := '0'
   else
   begin
      i := 1;
      str_len := length(sData) + 1;
      while i < str_len   do
      begin
         if copy(sData,i,1) <> ',' then
            sStr := sStr + copy(sData,i,1);
         i := i + 1;
      end;
      result := sStr;
   end;
end;


end.
