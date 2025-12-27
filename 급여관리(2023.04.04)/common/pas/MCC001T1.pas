unit MCC001T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, ComCtrls, grids, odet3020, NumEdit, Math,
  Printers, WinSock, DBGrids, Db, DBClient, Clipbrd;

type
   TParms     = Array[1..10]  of Variant;
   TOutField  = Array[0..100] of Variant;
   TAlignType = Array[0..20] of TAlignment;
   TBuffer    = Array[0..200]  of Variant;
	TRpcKind   = (Sel, Ins, Upd, Del, Chk, Prc);

var
	RpcErrorMsg : array [0..256] of Char;
	Form_Showed : array [0..50] of String;
   RpcErrorNo  : Integer;
   g_Return    : longint;
   f_o         : TOutField;

	g_UserID    : String;   // 사용자 ID
   g_PassWd    : String;   // 비밀번호
   g_sHspCls   : String;   // 병원구분
   g_sTrtCls   : String;   // 주사/처치실 구분

   i_f1,  i_f2,  i_f3,  i_f4,  i_f5,  i_f6,  i_f7,  i_f8,  i_f9,  i_f10: String;
   o_f1,  o_f2,  o_f3,  o_f4,  o_f5,  o_f6,  o_f7,  o_f8,  o_f9,  o_f10: Variant;
   f_o1,  f_o2,  f_o3,  f_o4,  f_o5,  f_o6,  f_o7,  f_o8,  f_o9,  f_o10: Variant;
   f_o11,  f_o12,  f_o13,  f_o14,  f_o15,  f_o16,  f_o17,  f_o18,  f_o19,  f_o20: Variant;
   f_o21,  f_o22,  f_o23,  f_o24,  f_o25,  f_o26,  f_o27,  f_o28,  f_o29,  f_o30: Variant;
   f_o31,  f_o32,  f_o33,  f_o34,  f_o35,  f_o36,  f_o37,  f_o38,  f_o39,  f_o40: Variant;
   f_o41,  f_o42,  f_o43,  f_o44,  f_o45,  f_o46,  f_o47,  f_o48,  f_o49,  f_o50: Variant;
   f_o51,  f_o52,  f_o53,  f_o54,  f_o55,  f_o56,  f_o57,  f_o58,  f_o59,  f_o60: Variant;
   f_o61,  f_o62,  f_o63,  f_o64,  f_o65,  f_o66,  f_o67,  f_o68,  f_o69,  f_o70: Variant;
   f_o71,  f_o72,  f_o73,  f_o74,  f_o75,  f_o76,  f_o77,  f_o78,  f_o79,  f_o80: Variant;
   f_o81,  f_o82,  f_o83,  f_o84,  f_o85,  f_o86,  f_o87,  f_o88,  f_o89,  f_o90: Variant;
   f_o91,  f_o92,  f_o93,  f_o94,  f_o95,  f_o96,  f_o97,  f_o98,  f_o99,  f_o100: Variant;
   f_o101, f_o102,  f_o103,  f_o104,  f_o105,  f_o106,  f_o107,  f_o108,  f_o109,  f_o110: Variant;
   f_o111, f_o112,  f_o113,  f_o114,  f_o115,  f_o116,  f_o117,  f_o118,  f_o119,  f_o120: Variant;
   f_o121, f_o122,  f_o123,  f_o124,  f_o125,  f_o126,  f_o127,  f_o128,  f_o129,  f_o130: Variant;
   f_o131, f_o132,  f_o133,  f_o134,  f_o135,  f_o136,  f_o137,  f_o138,  f_o139,  f_o140: Variant;
   f_o141, f_o142,  f_o143,  f_o144,  f_o145,  f_o146,  f_o147,  f_o148,  f_o149,  f_o150: Variant;
   f_o151, f_o152,  f_o153,  f_o154,  f_o155,  f_o156,  f_o157,  f_o158,  f_o159,  f_o160: Variant;
   f_o161, f_o162,  f_o163,  f_o164,  f_o165,  f_o166,  f_o167,  f_o168,  f_o169,  f_o170: Variant;
   Parms       : TParms;

	procedure DateTimeSetting;

   function  IsDate(sDate: String): Boolean;
   function  IsTime(sTime: String): Boolean;
   function  IsAlpha(tEdit: TCustomEdit; i: Integer): Boolean;
	function  AgeProcess(sBirthDay, sFlag : String): String;

   procedure PanelClear(Panel: TPanel);
	procedure PanelColor(Panel: TPanel; cColor: TColor);
   procedure PanelEnable(Panel: TPanel; bTag: Boolean);
	procedure StringGridClear(sg: TStringGrid; iTitle, iRowCount, iRow: Integer);
// 이선규
   procedure groupClear(gr: TGroupBox);   // groupbox를 Clear하는 procedure
   procedure groupEnable(gr: TGroupBox; bTag: Boolean);
   procedure SetStringGrid(sg: TStringGrid; f: TOutField; row,s_col,e_col: Integer);

   function  AlignedText(Handle: HFont; sText: String; iWidth: Integer; taType: TAlignment): String;

   function  PatNoShow(CoordBbt : TWinControl): String;
	function  OpenCodeDlg(sGubun, sCode: String; CoordBbt: TWinControl): Boolean;
	function  CodeName(sGubun, sCode: String; CodeEdit: TCustomEdit): TParms;

   function  NumDataToEdit(eData:String): String;
   function  ReplaceChar(sData: String): String;

	function  RpcCallNoError(RpcKind	: TRpcKind;
				   			    RpcRet 	: longint;
                            RpcName	: string): Boolean;
	function  RpcErrorProcess(RpcRet	: longint;
   			 					  RpcName : string;
									  msg1	 	: string;
								     msg2	 	: string;
                             msg3	 	: string): Boolean;

   function  ButtonMessage(MessageNo: Integer): Integer;
   function  StatusMessage(MessageNo: Integer): String;
	procedure UserErrorProcess(sMsg : String; tEdit : TCustomEdit);

   procedure FunctionKey(Key : Word; tBtn: TWinControl);

   function MakePatNo(sPatNo: String): String;

   procedure QuickSortGrid(sGrid : TStringGrid; StartIdx, EndIdx,
                         SortIdx : Integer;Descending:Boolean);

   function  GetIPAddress: String;
   function  GetOrderName(
                sFeeGrp     ,                   // 수가그룹
                sInsCls     ,                   // 보험여부
                sOrdName    ,                   // 오더명
                sPutQty1    ,                   // 투여수량
                sPutQty2    ,                   // 2회차투여수량
                sPutQty3    ,                   // 3회차투여수량
                sPutQty4    ,                   // 4회차투여수량
                sPutQty5    ,                   // 5회차투여수량
                sPutUnt     ,                   // 투여단위
                sAdmnDtlRt  ,                   // 상세경로
                sMedCnt     ,                   // 기간별횟수
					 sTermType   ,                   // 기간단위
                sUsgName    ,                   // 용법명
                sBsDays     ,                   // 기본일수
                sMthdRmk    ,                   // 용법비고
                sDgijRmk    ,                   // 특기사항
                sPkgNo      ,                   // 약묶음번호
                sPkgMainYN  ,                   // 약묶음Main여부
                sAstYn      ,                   // AST 여부
                sOpChk      ,                   // 수술용여부
                sOpexDte    : String): String;  // 수술예정일

	function OpenEmpInf(iOpenMode: Integer; sJobType, sName: String;
   	                 CoordBbt: TWinControl): TParms;
   function StrToInt_NVL(sNumber: String): Integer;
   function strtofloat_NVL(sNumber: String): real;
   function AddZero(sText : string; iLen : Integer; sType : String):String;
implementation

uses MCC110T1, MCC120T1, MCC130T1, mcc_d_sel_c, sld000_c;

// 날짜형식 Setting
procedure DateTimeSetting;
var  DefaultLCID: LCID;
begin
     DefaultLCID     := GetThreadLocale;

     if DateSeparator   <> '-' then begin
        //SetLocaleInfo(DefaultLCID,LOCALE_SDATE,Pchar('-'));
        DateSeparator := '-' ;
     end;

     if ShortDateFormat <>  'yyyy-MM-dd' then begin
        //SetLocaleInfo(DefaultLCID,LOCALE_SSHORTDATE,Pchar('yyyy-MM-dd' ));
        ShortDateFormat :=  'yyyy-MM-dd' ;
     end;

     if LongDateFormat  <> 'yyyy''년'' M''월'' d''일''' then begin
        //SetLocaleInfo(DefaultLCID, LOCALE_SLONGDATE,Pchar('yyyy''년'' M''월'' d''일'''));
        LongDateFormat := 'yyyy''년'' M''월'' d''일''';
     end;

     if TimeSeparator <> ':'   then begin
        //SetLocaleInfo(DefaultLCID, LOCALE_STIME, Pchar(':'));
        TimeSeparator := ':';
     end;
{
     if TimeAMString <> '오전' then begin
        //SetLocaleInfo(DefaultLCID, LOCALE_S1159, Pchar('오전'));
        TimeAMString := '오전' ;
     end;

     if TimePMString <> '오후' then begin
        //SetLocaleInfo(DefaultLCID, LOCALE_S2359, Pchar('오후'));
        TimePMString := '오후';
     end;
}
     if GetLocaleStr(DefaultLCID, LOCALE_STIMEFORMAT, '') <> 'HH:mm:ss' then
     begin
          //SetLocaleInfo(DefaultLCID, LOCALE_STIMEFORMAT, Pchar('HH:mm:ss'));
          ShortTimeFormat := 'HH:mm';
          LongTimeFormat  := 'HH:mm:ss';
     end;
end;

//------- Function Key 사용
procedure FunctionKey(Key : Word; tBtn: TWinControl);
var
   PrinterSetupDialog1 : TPrinterSetupDialog;
   Formid, formname, sysid, descrpt : variant;
   rc, i     : LongInt;
   FormImage : TBitMap;
   strlst    : TStringList;
begin
(*
   if Key = vk_F1 then
      begin
      Screen.Cursor := crHourGlass;
      CCHELPS2 := TCCHELPS2.Create(Application);
      CCHELPS2.ed_formid.Text := Screen.ActiveForm.Name;
      CCHELPS2.ShowModal;
      Screen.Cursor := crDefault;
      end

   else if Key = vk_F2 then
      TButton(tBtn).Click

   else if Key = vk_F10 then
   	begin
      Screen.Cursor := crHourGlass;
      if not Assigned(CCHELPQP) then
         CCHELPQP := TCCHELPQP.Create(nil);

      if not CCHELPQP.Available then Exit;

      strlst := TStringList.Create;

      // sld000_c
      rc := cc_form_help_select(Screen.ActiveForm.Name,
                                Formid, Formname, SysId, descrpt);
      if RpcCallNoError(Sel, rc, 'cc_form_help_select') then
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
         cds_help.Active := True;
      end;

      // 활성화된 폼의 Image
      FormImage := Screen.ActiveForm.GetFormImage;
      Clipboard.Assign(FormImage);
      if FormImage.Width < 700 then
         CCHELPQP.Qrimg_1.Stretch := False;
      CCHELPQP.Qrimg_1.Picture.Assign(Clipboard);
      CCHELPQP.qrlb_form.Caption := '진료관리 (' + Screen.ActiveForm.Caption+ ')';
      Screen.Cursor := crDefault;
      //CCHELPQP.PreView;
      CCHELPQP.Print;
      CCHELPQP.Destroy;
      CCHELPQP := nil;

      FormImage.Free;
      strlst.Free;
      end

   else if Key = vk_F11 then
      begin
      PrinterSetupDialog1 := TPrinterSetupDialog.Create(application);
      if PrinterSetupDialog1.Execute then
         begin
         Screen.Cursor := crHourGlass;
         Screen.ActiveForm.PrintScale := poProportional;
         Screen.ActiveForm.Print;
         Screen.Cursor := crDefault;
         end;
      end;
*)      
end;

//------ 날짜의 정당성 여부 Check
function IsDate(sDate: String): Boolean;
var
   rc : LongInt;
begin
   TRY
   	if Length(sDate) = 8 then
	      sDate := Copy(sDate,1,4) + '-' + Copy(sDate,5,2) + '-' + Copy(sDate,7,2);
      StrToDate(sDate);
      Result := True;
   EXCEPT ON EConvertError Do
      Result := False;
   END;
end;

//------ 시간의 정당성 여부 Check
function IsTime(sTime: String): Boolean;
begin
   Result := False;

   if (Length(Trim(sTime)) = 4) or (Length(Trim(sTime)) = 5) then
      begin
         if Length(sTime) = 4 then
            sTime := Copy(sTime,1,2) + ':' + Copy(sTime,3,2);
         TRY
            StrToTime(sTime);
            Result := True;
         EXCEPT ON EConvertError Do
            Result := False;
         END;
      end
   else
     Result := False;;
end;

//------ Data Type Check
function IsAlpha(tEdit: TCustomEdit; i: Integer): Boolean;
const
   Alpha = ['A'..'Z', 'a'..'z'];
begin
   Result := True;

   if Not(tEdit.Text[i] in Alpha) then
      begin
      MessageDlg ('Date Type이 맞지 않습니다. 지정한 위치의 Data가 문자인지 확인하십시오요 !',mtWarning,[mbOk], 0);
      tEdit.SelStart  := i - 1;
      tEdit.SelLength := 1;
      Result := False;
      end;
end;

// 생년월일로 나이 계산하는 함수
function AgeProcess(sBirthDay, sFlag : String): String;
var
	iAge : Integer;
begin
	Result := '';

   if (sFlag = '1') or (sFlag = '2') then
		sBirthDay := '19' + sBirthDay
	else if (sFlag = '3') or (sFlag = '4') then
		sBirthDay := '20' + sBirthDay;

   iAge := StrToInt(Copy(DateToStr(Now),1,4)) - StrToInt(Copy(sBirthDay,1,4));

	if Copy(DateToStr(Now),6,5) < Copy(sBirthDay,6,5) then
      Dec(iAge);

	Result := IntToStr(iAge);
end;

//------ APF101S1 화면 Show(환자번호 조회)
function PatNoShow(CoordBbt : TWinControl): String;
var
	a_pos  :Tpoint;
begin
   a_pos := CoordBbt.ClientOrigin;

   MCC120S1 := TMCC120S1.Create(Application);

   if Screen.Height - a_pos.y < MCC120S1.Height  then
      MCC120S1.Top  := Screen.Height - MCC120S1.Height
   else
      MCC120S1.Top  := a_pos.y;

   if Screen.Width - (a_pos.x + CoordBbt.Width) < MCC120S1.Width then
      MCC120S1.Left := a_pos.x - MCC120S1.Width
   else
      MCC120S1.Left := a_pos.x + CoordBbt.Width;

   if MCC120S1.ShowModal = mrOK then
      Result := i_f1;
end;

function OpenCodeDlg(sGubun, sCode: String; CoordBbt: TWinControl): Boolean;
var
	a_pos  :Tpoint;
begin
   a_pos := CoordBbt.ClientOrigin;

   MCC110S1 := TMCC110S1.Create(Application);

   MCC110S1.p_sGubun := sGubun;
   MCC110S1.p_sCode  := sCode;

   if Screen.Height - a_pos.y < MCC110S1.Height  then
      MCC110S1.Top  := Screen.Height - MCC110S1.Height
   else
      MCC110S1.Top  := a_pos.y;

   if Screen.Width - (a_pos.x + CoordBbt.Width) < MCC110S1.Width then
      MCC110S1.Left := a_pos.x - MCC110S1.Width
   else
      MCC110S1.Left := a_pos.x + CoordBbt.Width;

   if MCC110S1.ShowModal = mrOK then
      Result := True;
end;

// sGubun = 'A' ---> 공통코드명 취득
function CodeName(sGubun, sCode: String; CodeEdit: TCustomEdit): TParms;
var
   rc   : LongInt;
   vRtn : array [1..10] of Variant;
begin
   Result[1] := '';
   Result[2] := '';
   Result[3] := '';
   Result[4] := '';

   if sGubun = 'A' then
      begin
      if TEdit(CodeEdit).MaxLength = Length(Trim(TEdit(CodeEdit).Text)) then
         begin
         // Server mcc_d_sel
			rc := mcc_select_refcode(
         			sCode                      ,  // 공통코드구분
                  Trim(TEdit(CodeEdit).Text) ,  // 코드
                  vRtn[1]                    ,  // 코드분류명
                  vRtn[2]                    ,  // 코드
                  vRtn[3]                    ,  // 코드명
                  vRtn[4]                    ); // 비고

         if RpcCallNoError(Sel, rc, 'mcc_d_sel : mcc_select_refcode') then
            Result[1] := Trim(vRtn[3][0]);
         end;
		end;         
end;

//------  StringGrid의 내용 지우기
procedure StringGridClear(sg: TStringGrid; iTitle, iRowCount, iRow: Integer);
var
   i, j: Integer;
begin
   for i := 0 to sg.ColCount + 30  do
      for j := iTitle to sg.RowCount - 1  do
         sg.Cells[i,j] := '';

   sg.RowCount := iRowCount;
   sg.Row := iRow;
end;

//Panel위에 쓰인 각각의 Component Clear
procedure PanelClear(panel: TPanel);
var
   i: Integer;
begin
   for i := 0 to Panel.ControlCount - 1 do
      begin
      if Panel.Controls[i].ClassType = TEdit then
         TEdit(Panel.Controls[i]).Text := ''
      else if Panel.Controls[i].ClassType = TMaskEdit then
         TMaskEdit(Panel.Controls[i]).Text := ''
      else if Panel.Controls[i].ClassType = TNumEdit then
         TNumEdit(Panel.Controls[i]).Value := 0
      else if (Panel.Controls[i].ClassType = TPanel) and
         	  ((TPanel(Panel.Controls[i]).Color = $00DADADA) or
               (TPanel(Panel.Controls[i]).Color = $00E0C2B4)) then
         TPanel(Panel.Controls[i]).Caption := ''
      else if Panel.Controls[i].ClassType = TMemo then
         TMemo(Panel.Controls[i]).Text := ''
      else if Panel.Controls[i].ClassType = TRichEdit then
         TRichEdit(Panel.Controls[i]).Text := ''
      else if Panel.Controls[i].ClassType = TCheckBox then
         TCheckBox(Panel.Controls[i]).Checked := False
      else if Panel.Controls[i].ClassType = TRadioButton then
         TRadioButton(Panel.Controls[i]).Checked := False
      else if Panel.Controls[i].ClassType = TComboBox then
         TComboBox(Panel.Controls[i]).ItemIndex := -1;
      end;
end;

//Panel위에 쓰인 각각의 Component Color를 반전
procedure PanelColor(Panel: TPanel; cColor: TColor);
var
   i: Integer;
begin
   for i := 0 to Panel.ControlCount - 1 do
      begin
      if Panel.Controls[i].ClassType = TEdit then
         TEdit(Panel.Controls[i]).Color := cColor
      else if Panel.Controls[i].ClassType = TMaskEdit then
         TMaskEdit(Panel.Controls[i]).Color := cColor
      else if Panel.Controls[i].ClassType = TNumEdit then
         TNumEdit(Panel.Controls[i]).Color := cColor
      else if Panel.Controls[i].ClassType = TMemo then
         TMemo(Panel.Controls[i]).Color := cColor
      else if Panel.Controls[i].ClassType = TRichEdit then
         TRichEdit(Panel.Controls[i]).Color := cColor
      else if Panel.Controls[i].ClassType = TComboBox then
         TComboBox(Panel.Controls[i]).Color := cColor;
      end;
end;

//Panel위에 쓰인 각각의 Component 사용여부를 반전
procedure PanelEnable(Panel: TPanel; bTag: Boolean);
var
   i: Integer;
begin
   for i := 0 to Panel.ControlCount - 1 do
      begin
      if Panel.Controls[i].ClassType = TEdit then
         TEdit(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TMaskEdit then
         TMaskEdit(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TNumEdit then
         TNumEdit(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TMemo then
         TMemo(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TRichEdit then
         TRichEdit(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TComboBox then
         TComboBox(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TRadioButton then
         TRadioButton(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TCheckBox then
         TCheckBox(Panel.Controls[i]).Enabled := bTag
      else if Panel.Controls[i].ClassType = TBitBtn then
         TBitBtn(Panel.Controls[i]).Enabled := bTag;
      end;
end;

function GetTextWidth(Handle: HFont; str: String): Integer;
var
  DC: HDC;
  SaveFont: HFont;
  TextSize: TSize;
begin
  DC := GetDC(0);
  SaveFont := SelectObject(DC, Handle);
  GetTextExtentPoint32(DC, PChar(str), Length(str), TextSize);
  SelectObject(DC, SaveFont);
  ReleaseDC(0, DC);

  Result := TextSize.cx;
end;

function MakeSpace(Handle: HFont; Width: Integer): String;
var
  SpaceWidth: Integer;
  i, cnt: Integer;

begin
  Result := '';
  SpaceWidth := GetTextWidth(Handle, ' ');

  cnt := (Width div SpaceWidth) - 1;
  for i := 0 to cnt do
  begin
    Result := Result + ' ';
  end;
end;

function AlignedText(Handle: HFont; sText: String; iWidth: Integer; taType: TAlignment): String;
begin
  case taType of
  taLeftJustify:
    Result := sText;

  taCenter:
    Result := MakeSpace(Handle, (iWidth - GetTextWidth(Handle, Trim(sText))) div 2) + Trim(sText);

  taRightJustify:
    Result := MakeSpace(Handle, iWidth - GetTextWidth(Handle, Trim(sText))) + TrimLeft(sText);
  end;
end;

//----- 숫자 3자리씩 ','를 붙인다
function NumDataToEdit(eData:String): String;
var
   Dt1,Dt2,Dt3:  string ;
   i,Ln,Idx:     integer;
begin
   if trim(eData) = '' then
      begin
         Result := '0';
         exit;
      end;

   i   := 1;
   Dt1 := '';
   Dt2 := '';
   Dt3 := '';

   while i < length(eData) + 1 do
      begin
         if copy(eData,i,1) = '.' then
            break;

         dt3 := dt3 + copy(eData,i,1);
         i   := i   + 1;
      end;

   i   := 1;
   Idx := length(Dt3);
   while i < length(Dt3) + 1 do
      begin
         Ln := i mod 3;
         dt1 := copy(Dt3,Idx,1);
         if Ln = 0 then
            begin
               if  (Idx-1 = 0) then
                    Dt2 := Dt1 + Dt2
               else if copy(Dt3,idx-1,1) = '-' then
                       Dt2 := Dt1 + Dt2
               else Dt2 := ',' + Dt1 + Dt2;
            end
         else Dt2 := Dt1 + Dt2;

         i   := i   + 1;
         Idx := Idx - 1;
      end;
    Result := Dt2;
end;

//----- 숫자의 ','를 null로 바꾼다.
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

procedure qsortGrid(sGrid : TStringGrid; StartIdx, EndIdx, SortIdx : Integer);
var
   x, y : Word;
   temp: string;
   tempRow : TStringList;
   ind : Word;
   fields, i : Word;
begin
    tempRow :=TStringList.Create;
    fields := sGrid.ColCount;
    if StartIdx < EndIdx then
       begin
       x:= StartIdx;
       y:= EndIdx;
       ind := (StartIdx+EndIdx) div 2;
       temp := sGrid.cells[SortIdx, ind];
       while x <= y do
          begin
          while sGrid.cells[SortIdx, x] < temp do
             Inc(x);
          while sGrid.cells[SortIdx, y] > temp do
             Dec(y);
          if x <= y then
             begin
             tempRow.Clear;
             if (sGrid.cells[SortIdx, y] <> sGrid.cells[SortIdx, x]) then
                begin
                for i := 0 to fields - 1 do
                   tempRow.Add(sGrid.cells[i, x]);
                   sGrid.rows[x] := sGrid.rows[y];
                for i := 0 to fields - 1 do
                   sGrid.cells[i, y] := tempRow.Strings[i];
             end;
             Inc(x);
             Dec(y);
             end;
          end;
       tempRow.Free;
       qsortGrid(sGrid, StartIdx, y, SortIdx);
       qsortGrid(sGrid, x, EndIdx, SortIdx);
       end;
end;

procedure QuickSortGrid(sGrid : TStringGrid; StartIdx, EndIdx, SortIdx : Integer;Descending:Boolean);
var
   j ,te: Word;
   sortGrid, tempGrid : TStringGrid;

   function UpString(Instring : string) : string;
   var
      tel : byte;
      outstring : string;
   begin
      OutString := InString;
      for tel := 1 to length(Instring) do
         OutString[tel] := upcase(OutString[tel]);
      UpString := OutString;
   end;

begin
   sortGrid := TStringGrid.Create(nil);
   sortGrid.RowCount := sGrid.RowCount;
   sortGrid.ColCount := 2;
   for j := StartIdx to EndIdx do
      begin
      sortGrid.Cells[0, j] := IntToStr(j);
      sortGrid.Cells[1, j] := sGrid.Cells[SortIdx, j];
      end;

   for j := StartIdx to EndIdx do
       SortGrid.Cells[1, j] := Uppercase(SortGrid.Cells[1, j]);

   qsortGrid(sortGrid, StartIdx, EndIdx, 1);

   tempGrid := TStringGrid.Create(nil);
   tempGrid.RowCount := sGrid.RowCount;
   tempGrid.ColCount := sGrid.ColCount;

   for j := StartIdx to EndIdx do
      try
      tempGrid.rows[j] :=sGrid.rows[StrToInt(sortGrid.Cells[0,j])];
      except on
         EConvertError do begin
            tempGrid.rows[j] :=sGrid.rows[j];
         end;
      end;

   for j := StartIdx to EndIdx do
      sGrid.rows[j] := tempGrid.rows[j];

   sortGrid.Free;

   if Descending then
      begin
      for j := EndIdx downto StartIdx do
         sGrid.rows[EndIdx-j+StartIdx] := tempGrid.rows[j];
      end;
   tempGrid.Free
end;

//----- Rpc Error Check(Entera,Oracle을 함께 처리)
function RpcCallNoError(RpcKind : TRpcKind;
							   RpcRet  : longint;
                        RpcName : string): Boolean;
var
   RpcOK, RpcErr	:	string;
	ret				:	longint;
begin
	ret := dce_error(RpcErrorMsg);
   if ret = 25 then              //   Dedicate Server 작업시 ERROR 처리
      begin
      g_Return := ret;
      Exit;
      end;

   RpcName := UpperCase(RpcName);
	if ret = DCE_NOERROR then
   	begin
      	RpcOK  := 'OCS:<000> ' + inttostr(RpcRet) + ' - OK';
      	RpcErr := 'ORA:<' + inttostr(RpcRet) + '> ' +
         							RpcName + ' 오류발생 하였습니다.';

   		case RpcKind of
				Sel: result := RpcErrorProcess(RpcRet, RpcName,
           						'',                                 // RpcRet(rc) < 0
                           'OCS:<001> 조회 자료가 없습니다.',  // RpcRet(rc) = 0
                           RpcOK);                             // RpcRet(rc) > 0
      		Ins: result := RpcErrorProcess(RpcRet, RpcName,
                       		'',                                 // RpcRet(rc) < 0
                           'OCS:<002> 추가한 자료가 없습니다.',// RpcRet(rc) = 0
                           RpcOK);                             // RpcRet(rc) > 0
         	Upd: result := RpcErrorProcess(RpcRet, RpcName,
   	      					'',                                 // RpcRet(rc) < 0
                           'OCS:<003> 수정한 자료가 없습니다.',// RpcRet(rc) = 0
                           RpcOK);                             // RpcRet(rc) > 0
           	Del: result := RpcErrorProcess(RpcRet, RpcName,
   	      					'',                                 // RpcRet(rc) < 0
                           'OCS:<004> 삭제한 자료가 없습니다.',// RpcRet(rc) = 0
                           RpcOK);                             // RpcRet(rc) > 0
	        	Chk: result := RpcErrorProcess(RpcRet, RpcName,
                           RpcErr,                             // RpcRet(rc) < 0
                           'OCS:<005> 점검 자료가 없습니다.',  // RpcRet(rc) = 0
                           RpcOK);                             // RpcRet(rc) > 0
	        	Prc: result := RpcErrorProcess(RpcRet, RpcName,
   	      					RpcErr,	                           // RpcRet(rc) < 0
                           'OCS:<006> 처리 자료가 없습니다.',  // RpcRet(rc) = 0
                           RpcOK);                             // RpcRet(rc) > 0
	         else
					result   := false;
         end
      end
   else
   	begin
      MessageDlg(StrPas(RpcErrorMsg) + #13 +
                 '(' + RpcName + ')' + '의료정보실로 문의하시기 바랍니다.',
                 mtError, [mbOk], 0);
      RpcErrorMsg := '';
      RpcErrorNo  := -1;
      result := false;
      end;
end;

function RpcErrorProcess(RpcRet  : longint;
								 RpcName : string;
								 msg1	   : string;
							    msg2	   : string;
                         msg3    : string): Boolean;
var
	ErrorInform : string;
begin
	if RpcRet < 0 then
   	begin
	   	ErrorInform := '입력자료를 확인하십시오.';
         StrCopy(RpcErrorMsg, Pchar(RpcName));
			case RpcRet of
         	-1403	:	StrCat(RpcErrorMsg, ' 찾는 조건의 자료가 없습니다.');
				-1		:	StrCat(RpcErrorMsg, ' 주요 항목이 존재하는 자료입니다.');
				-1400	:	StrCat(RpcErrorMsg, ' 필수 입력항목에 자료가 누락되었습니다.');
				-1401 :	StrCat(RpcErrorMsg, ' 입력내용이 항목길이를 초과하였습니다.');
				-1407	:	StrCat(RpcErrorMsg, ' 필수 입력항목에 자료가 누락되었습니다.');
				-1426 :	StrCat(RpcErrorMsg, ' 숫자항목에 숫자가 아닌 문자가 있습니다.');
				-1476 :	StrCat(RpcErrorMsg, ' 0(zero)으로 나눗셈을 하려고 합니다.');
				-1722 :	StrCat(RpcErrorMsg, ' 숫자항목에 숫자가 아닌 문자가 있습니다.');
				-1840 :	StrCat(RpcErrorMsg, ' 지정된 형태와 다른 날짜자료가 있습니다.');
				-1843 :	StrCat(RpcErrorMsg, ' 날짜형태에 합당하지 않은 자료가 있습니다.');
				-1858 :	StrCat(RpcErrorMsg, ' 날짜형태에 합당하지 않은 자료가 있습니다.');
				else
           		begin
            		if msg1 = '' then
               		begin
                     ErrorInform := '정보처리실로 문의하시기 바랍니다.';
                     StrCopy(RpcErrorMsg, 'ORA:<');
                     StrCat (RpcErrorMsg, Pchar(inttostr(RpcRet)));
                     StrCat (RpcErrorMsg, '> ');
                     StrCat (RpcErrorMsg, Pchar(RpcName));
                     StrCat (RpcErrorMsg, ' 오류발생 하였습니다.');
            	      end
      				else
         				StrCopy(RpcErrorMsg, Pchar(msg1));
            	end;
         end;

			MessageDlg(StrPas(RpcErrorMsg) + #13 + ErrorInform,
                    mtError, [mbOk], 0);
	      RpcErrorMsg := '';
      	RpcErrorNo  := RpcRet;
         result      := false;
      end
   else if RpcRet = 0 then
   	begin
         StrCopy(RpcErrorMsg, Pchar(msg2));
      	RpcErrorNo  := 0;
         result      := false;
      end
	else
     	begin
         StrCopy(RpcErrorMsg, Pchar(msg3));
        	RpcErrorNo  := RpcRet;
         result      := true
      end;
end;

//----- Message 처리와 Focus에 관한 Function
procedure UserErrorProcess(sMsg : String; tEdit : TCustomEdit);
begin
   MessageDlg ('OCS:<안내> ' + sMsg, mtWarning, [mbOk], 0);
   tEdit.SelectAll;
   if not tEdit.Focused  then  tEdit.SetFocus;
end;

//----- Button Click시 Message 처리(삭제, 취소등의 확인 작업)
function ButtonMessage(MessageNo: Integer): Integer;
begin
	case MessageNo of
      01 :  Result := MessageDlg('삭제하시겠습니까?',
                                 mtConfirmation, [mbYes, mbNo], 0);
      02 :  Result := MessageDlg('변경된 내용을 저장하고 종료하시겟습니까?',
                                 mtConfirmation, mbYesNoCancel,0);
    end;
end;

//----- Button Click후 Message 처리
function StatusMessage(MessageNo: Integer): String;
begin
	case MessageNo of
      01 :  Result := '등록되었습니다 !';
      02 :  Result := '수정되었습니다 !';
      03 :  Result := '삭제되었습니다 !';
      04 :  Result := '수정된 내용이 없습니다 !';
   end;
end;

function MakePatNo(sPatNo: String): String;
begin
	Result := FormatFloat('00000000', StrToInt(sPatNo));
end;

// IP Address 가져오기
function GetIPAddress: String;
var
   HostName : PChar;
   pHostEnt_ : PHostEnt;
   wVersionRequested : WORD;
   wsaData : TWSADATA;
   szAddr : String;
begin
   Result := '';
   wVersionRequested := MAKEWORD(1, 1);
   HostName := NIL;
   if WSAStartup(wVersionRequested, wsaData) <> 0 then exit;
   // HostName을 얻어오기위해 반드시 수행해야함.
   try
      HostName := AllocMem(255);
      if Winsock.gethostname(Hostname, 255) <> 0 then exit;
      pHostEnt_  := Winsock.gethostbyname(HostName);
      if pHostEnt_ = Nil then exit;
      szAddr := IntToStr(Ord((pHostEnt_^.h_addr_list^)^)) + '.';
      szAddr := szAddr + IntToStr(Ord((pHostEnt_^.h_addr_list^ +1)^)) + '.';
      szAddr := szAddr + IntToStr(Ord((pHostEnt_^.h_addr_list^ +2)^)) + '.';
      szAddr := szAddr + IntToStr(Ord((pHostEnt_^.h_addr_list^ +3)^));
      Result := szAddr;
   finally
      if HostName <> NIL then FreeMem(HostName);
   end;
end;

// Order Name 변환작업
function  GetOrderName(
             sFeeGrp     ,                   // 수가그룹
             sInsCls     ,                   // 보험여부
             sOrdName    ,                   // 오더명
             sPutQty1    ,                   // 투여수량
             sPutQty2    ,                   // 2회차투여수량
             sPutQty3    ,                   // 3회차투여수량
             sPutQty4    ,                   // 4회차투여수량
             sPutQty5    ,                   // 5회차투여수량
             sPutUnt     ,                   // 투여단위
             sAdmnDtlRt  ,                   // 상세경로
             sMedCnt     ,                   // 기간별횟수
             sTermType   ,                   // 기간단위
             sUsgName    ,                   // 용법명
             sBsDays     ,                   // 기본일수
             sMthdRmk    ,                   // 용법비고
             sDgijRmk    ,                   // 특기사항
             sPkgNo      ,                   // 약묶음번호
             sPkgMainYN  ,                   // 약묶음Main여부
             sAstYn      ,                   // AST 여부
             sOpChk      ,                   // 수술용여부
             sOpexDte    : String): String;  // 수술예정일
var
	sGetName : String;
begin
	Result   := '';
	sGetName := '';

   if sFeeGrp = 'DRG' then       // 투약
   	begin
      if sPkgNo <> '' then
      	begin
         if sPkgMainYN = 'Y' then sGetName := '◈' + sPkgNo + ' '
                             else sGetName := '◇' + sPkgNo + ' ';
			end;

  		sGetName := sGetName + Format('%-20s ', [sOrdName]);

      if sPutQty1 <> '' then sGetName := sGetName + ' (' + sPutQty1;
      if sPutQty2 <> '' then sGetName := sGetName + '-'  + sPutQty2;
      if sPutQty3 <> '' then sGetName := sGetName + '-'  + sPutQty3;
      if sPutQty4 <> '' then sGetName := sGetName + '-'  + sPutQty4;
      if sPutQty5 <> '' then sGetName := sGetName + '-'  + sPutQty5 + ')'
                        else sGetName := sGetName + ')';

 		sGetName := sGetName + sPutUnt;

      if sAdmnDtlRt <> '' then sGetName := sGetName + ' ' + sAdmnDtlRt;
      if sUsgName   <> '' then sGetName := sGetName + ' ' + sUsgName;
      if sMthdRmk   <> '' then sGetName := sGetName + ' ' + sMthdRmk;
      if sBsDays    <> '' then sGetName := sGetName + ' [' + sBsDays ;
      if      sTermType = '1'  then sGetName := sGetName + '일]'
      else if sTermType = '2'  then sGetName := sGetName + '주]'
      else if sTermType = '3'  then sGetName := sGetName + '월]';

      if sAstYn     = 'Y' then sGetName := sGetName + ' AST';
      if sInsCls    <> '' then sGetName := sGetName + ' [' + sInsCls + ']';
      if sDgijRmk   <> '' then sGetName := sGetName + ' *' + sDgijRmk;
      end
   else if sFeeGrp = 'BLD' then  // 수혈
   	begin
  		sGetName := sGetName + Format('%-20s ', [sOrdName]);
 		if sPutQty1 <> ''    then sGetName := sGetName + ' ' + sPutQty1;
		if sOpChk = '1'      then sGetName := sGetName + ' [예정수술용: ' + sOpexDte + ']'
		else if sOpChk = '2' then sGetName := sGetName + ' [응급수술용: ' + sOpexDte + ']';
      if sDgijRmk   <> ''  then sGetName := sGetName + ' *' + sDgijRmk;
      end
   else if sFeeGrp = 'DOT' then  // 처치
   	begin
  		sGetName := sGetName + Format('%-20s ', [sOrdName]);
 		if sPutQty1 <> '' then sGetName := sGetName + ' ' + sPutQty1;
 		if sMedCnt <> ''  then sGetName := sGetName + '/' + sMedCnt;
		if sPutUnt <> ''  then sGetName := sGetName + sPutUnt;
      if sDgijRmk <> '' then sGetName := sGetName + ' *' + sDgijRmk;
      end;

	Result := sGetName;
end;

//------ MCC130S1 화면 Show(사원 조회)
function OpenEmpInf(iOpenMode: Integer; sJobType, sName: String;
                    CoordBbt: TWinControl): TParms;
var
	a_pos  :Tpoint;
begin
   //iOpenMode = 1이면 버튼 Click경우
   //iOpenMode = 2이면 성명입력시 2건 이상인경우 PopUp Menu로 사용
   Result[1] :=  '';
   Result[2] :=  '';
   Result[3] :=  '';
   Result[4] :=  '';

   a_pos := CoordBbt.ClientOrigin;

   Screen.Cursor := crHourGlass;

   MCC130S1      := TMCC130S1.Create(Application);

   if Screen.Height - a_pos.y < MCC130S1.Height  then
      MCC130S1.Top  := Screen.Height - MCC130S1.Height
   else
      MCC130S1.Top  := a_pos.y;

   if Screen.Width - (a_pos.x + CoordBbt.Width) < MCC130S1.Width then
      MCC130S1.Left := a_pos.x - MCC130S1.Width
   else
      MCC130S1.Left := a_pos.x + CoordBbt.Width;

   MCC130S1.p_iOpenMode     := iOpenMode;
   MCC130S1.p_sJobType      := sJobType;
   MCC130S1.ed_EmpName.Text := sName;

   if iOpenMode = 1 then
   	MCC130S1.ShowModal
   else
   	begin
      MCC130S1.bbt_Select.Click;
      MCC130S1.pn_Key.Visible := False;
   	if MCC130S1.p_iCount > 1 then MCC130S1.ShowModal;
      end;

   Screen.Cursor := crDefault;

   if MCC130S1.p_iReturn = 1 then
      begin
      Result[1] :=  i_f1;
      Result[2] :=  i_f2;
      Result[3] :=  i_f3;
      Result[4] :=  i_f4;
      end;
end;

function StrToInt_NVL(sNumber: String): Integer;
begin
   if Trim(sNumber) = '' then
      Result := 0
   else
      Result := StrToInt(Trim(sNumber));
end;

function strtofloat_NVL(sNumber: String): real;
begin
   if Trim(sNumber) = '' then
      Result := 0
   else
      Result := StrTofloat(Trim(sNumber));
end;


procedure groupClear(gr: TGroupBox);
var
   i: Integer;
begin
   for i := 0 to gr.ControlCount - 1 do
      begin
      if gr.Controls[i].ClassType = TEdit then
         TEdit(gr.Controls[i]).Text := ''
      else if gr.Controls[i].ClassType = TMaskEdit then
         TMaskEdit(gr.Controls[i]).Text := ''
      else if (gr.Controls[i].ClassType = TPanel) and
            (TPanel(gr.Controls[i]).Color = $00DADADA) then
         TPanel(gr.Controls[i]).Caption := ''
      else if gr.Controls[i].ClassType = TMemo then
         TMemo(gr.Controls[i]).Text := ''
      else if gr.Controls[i].ClassType = TRichEdit then
         TRichEdit(gr.Controls[i]).Text := ''
      else if gr.Controls[i].ClassType = TCheckBox then
         TCheckBox(gr.Controls[i]).Checked := False
      else if gr.Controls[i].ClassType = TRadioButton then
         TRadioButton(gr.Controls[i]).Checked := False;
      end;
end;

procedure groupEnable(gr: TGroupBox; bTag: Boolean);
var
   i: Integer;
begin
   for i := 0 to gr.ControlCount - 1 do
      begin
      if gr.Controls[i].ClassType = TEdit then
         TEdit(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TMaskEdit then
         TMaskEdit(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TMemo then
         TMemo(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TRichEdit then
         TRichEdit(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TComboBox then
         TComboBox(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TRadioButton then
         TRadioButton(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TCheckBox then
         TCheckBox(gr.Controls[i]).Enabled := bTag
      else if gr.Controls[i].ClassType = TBitBtn then
         TBitBtn(gr.Controls[i]).Enabled := bTag;
      end;
end;

procedure SetStringGrid(sg: TStringGrid; f: TOutField; row,s_col,e_col: Integer);
var
   i: Integer;
   kk : String ;
begin
   for i := s_col to e_col do
         sg.Cells[i,row+1] := f[i][row];
end;

function  AddZero(sText : string; iLen : Integer; sType : String):String;
var
  i, iRealLen : Integer;
begin
  iRealLen := Length(sText);
  if iRealLen < iLen then
     for i := 0 to iLen-iRealLen-1 do
        begin
           if sType = 'S' then sText := sText + ' '
           else if sType = 'I' then  sText := '0' + sText;
        end;
  result := sText;
end;

end.

