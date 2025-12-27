unit comfunc;

interface

uses Dialogs, DBTables, udMDO_Lib, SysUtils, Classes, StdCtrls, RzCmboBx, Forms,
     Graphics, Types, Grids, BaseGrid, AdvGrid, AdvCGrid, QuickRpt, Windows, Inifiles,
     DB, QRCtrls;

type
  TSugaCheck = (scSQLError, scCannotFind, scCannotUse, scInvalidInstat, scAOkay);
  TDrugInOut = (dcSQLError, dcCannotFind, dcCannotIn, dcCannotOut, dcAOkay);

var
   msg_error: string;

   LogInUser: TUser;
   MyPatient: TPatient;

function IsNullToDef(i_data, i_default: string): string;     

function Trunc_10(Amount: Real): Real;
   
function GetPatno(i_patno: string): string;

function getNowdate : String;
function getNowdatetime : TDateTime;
function Calc_Age(i_birthdate:String):String;
function Calc_Age2(i_birthdate:String):String;
function GetMeddeptList(Meddept,
                        MeddeptName: TObject): Integer;

function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
function GetOnlyDate(i_datetime: string): string;

procedure GetHospitalInformation;
//procedure SQLError(i_msg: string);                       overload;
//procedure SQLError(i_msg: string; i_errorcode: Integer); overload;

function NullToDefault(i_data, i_default: string): string;
function NullToZero(i_data: string): string;
function NullToOne(i_data: string): string;
function ZeroToOne(i_data: string): string;
function NullAndZeroToOne(i_data: string): string;

//function GetInstatCode(i_data: string): string;            overload;
//function GetInstatCode(i_data, i_inout: string): string;   overload;
//function GetInstatName(i_data: string): string;
//function GetInstatFullName(i_data: string): string;
{
function CheckIn(i_patno,
                 i_meddate,
                 i_meddept,
                 i_meddr: string): string;

function CheckOut(i_patno,
                  i_meddate,
                  i_meddept,
                  i_meddr: string): string;
}

procedure begin_work();
procedure commit_work();
procedure abort_work();

procedure check_work();

procedure DrawSexSymbol(ACanvas: TCanvas; APointX, APointY: Integer; i_sex: string);
procedure DrawSymbol(ACanvas: TCanvas; APointX, APointY: Integer; i_letter: string; i_light: Boolean = True);
procedure SetTriangle(var APoints: array of TPoint; ARect: TRect; i_corner: string; i_size: Integer = 5);
procedure SetBox(var APoints: array of TPoint;
                 ARect: TRect;
                 i_corner: string;
                 i_width: Integer = 5;
                 i_height: Integer = 3;
                 i_margin: Integer = 2);

function IsEmptyRow(i_grid: TAdvColumnGrid; ARow: Integer): Boolean;

function GetTeeth(i_position, i_tooth: string): string;
function CallTeeth(var i_teeth: TTeeth): Boolean;

function SugaGrpToSetItm(i_grp: string): string;

procedure grid_clear(i_grid: TAdvColumnGrid);

function CanBeOrder(i_sugacode, i_orddate, i_pattype, i_instat: string): TSugaCheck;
function IsCorrectInOut(i_sugacode, i_iotype: string): TDrugInOut;

function ConvInstatToOUT(i_instat: string): string;

function IsLab: Boolean;
    
//#####################################################################
//1.ÇÑÁÙ »èÁ¦ÈÄ ÀúÀå¾ÊÇÔ
//procedure DELETE(Sender: TObject;Row:Integer);
//2.ÇÑÁÙ¸¸ ºó»óÅÂ·Î ¹Ù²Û´Ù.
procedure Clear_One(Sender: TObject;Row:Integer);
//3.»õ·Î¿î ¶óÀÎÀ» Ãß°¡ÇÑ´Ù.
function  New_Record(Sender: TStringGrid):Integer;
//4.ÀüÃ¼¸¦ Áö¿î´Ù.
procedure Clear_Record(Sender:TStringGrid);
//5.ÇÑÁÙÀ» ¾ø¾Ö°í ³»¿ëÀ» ÀúÀå
procedure Cut_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//6.ÇÑÁÙÀÇ ³»¿ëÀ» ÀúÀå
procedure Copy_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//7.ÀúÀåµÈ ³»¿ëÀ» È­¸é¿¡ »Ñ¸°´Ù.
procedure Paste_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//8.ÆùÆ®¸¦ ÁöÁ¤µÈ »óÅÂ·Î ¹Ù²Û´Ù.
//procedure Font_Set(Sender:TObject);
//9.¿£Å×¶ó ¿À·ù¸¦ È®ÀÎÇÑ´Ù.
procedure RPC_ERROR(rpc_name:string;rows:Integer);
//10.StringGridÀÇ Á¦¸ñÀ» SettingÇÑ´Ù.
procedure ALLDrawCell(Sender:TObject;Col,Row:Integer;
Rect:TRect;State:TGridDrawState);
//11.ºó°ø°£À» 0À¸·Î Ã¤¿î´Ù.
function  MakeZeroStr(temp_int:integer;len:integer):string;
//12.stringgrid¿¡ ¸Ç ³¡¿¡ Ãß°¡//97.09.23 cka
procedure Append_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//13.»ý³â¿ùÀÏ·Î ³ªÀÌ °è»êÇÏ´Â ÇÔ¼ö (mdofpatd¿¡ ÀÖ´ø °É »­ 97.09.25)

function  MakeEnteraStr(temp_str:string):string;
//15.Delphi¿ë StringÀ¸·Î ¸¸µç´Ù.
function  MakeDelphiStr(temp_str:string):string;
//16.MessageBox¸¦ º¸ÀÎ´Ù.
function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
//17.RPC ERROR¸¦ CHECKÇÑ´Ù.
function IsError(rv:longint) : Boolean;
//18.ComboBox¿¡¼­ ÀÔ·ÂµÈ °ªÀ» CHECKÇÑ´Ù.
function ComboBoxExit(Sender: TObject) :Integer;
//19.¼ýÀÚ¸¸ ÀÔ·Â¹Þ´Â Edit Contirol ¿¡¼­ ÀÔ·ÂµÈ °ªÀ» CHECKÇÑ´Ù.
procedure NumberKeyPress(Sender: TObject; var Key: Char);
//20.
function PADDING(Source:String; tot_cnt:Integer; Padding_Char, Direction :Char) :String;
//21.·¹Æ÷Æ®¸¦ Ãâ·ÂÇÑ´Ù.
procedure QPRT_FUNC(Sender: TQuickREP);
//22.³¯Â¥¸¦ »ý¼ºÇÑ´Ù.
function  MakeDate(DateStr:String;mx,dx:Integer) :TDateTime;
//23.ColumnÀÏºÎ Á¦¿ÜÇÏ°í Copy
procedure Copy_Record_Skip(Sender:TStringGrid;SkipCol1,SkipCol2 :integer;var TEMP_REC:TStringList);
//24.Column ÀÏºÎ Á¦¿ÜÇÏ°í Cut
procedure Cut_Record_Skip(Sender:TStringGrid;SkipCol1,SkipCol2 :integer;var TEMP_REC:TStringList);
//25. '0'Ãß°¡
function ZeroPadding(InStr:String) :String;
//26. ¹ÙÄÚµåÇÁ¸°ÅÍ ¿¬°á È®ÀÎ
//function  Check_DT300(ComPort :TComm) : Boolean ;
//27.Á¶°Ç¿¡ ¸Â´Â È¯ÀÚÀÇ   Áø·á°ú¸¦ ³Ñ°ÜÁØ´Ù.
function ReturnDept:string;
//28.Á¶°Ç¿¡ ¸Â´Â »ç¿ëÀÚÀÇ Áø·á°ú¸¦ ³Ñ°ÜÁØ´Ù.
function ReturnUSDept:string;

function  Is_Null_Record(Sender: TObject;Row:Integer):Boolean;//external '..\dll\SOSDLL';
function kclsLeapYear(nYear:Integer):Boolean;
function  kcMonthDays(nMonth,nYear :Integer):Integer; //external '..\dll\SOSDLL';

//Àç°í°ü¸®-ºÎ¼­º° ¹°Ç° Ã»±¸ ³»¿ª
procedure Geb010_Call(var u_userid :String);external '..\dll\Gexdll';
//Àç°í°ü¸®-¹°Ç°Ã»±¸ ºÎ¼­Àå ½ÂÀÎ
procedure Geb020_Call(var u_userid :String);external '..\dll\Gexdll';
//Àç°í°ü¸®-»ç¿ë³»¿ªµî·Ï
procedure Geh110_Call(var u_userid :String);external '..\dll\Gexdll';
procedure PAYPRINT_CALL(var userid:string);far;external '..\dll\payprint';

//procedure BarPrint2(SpcId:String;PatName: String;Patno: String;
//                    SpcName: String;Tube: String;Meddept: String;
//                    Ward: String;Part: String;SpcQty: String);
procedure hangle_conv(var hangle: string);
//procedure WriteRawStringToPrinter(PrinterName:String; S:String);

procedure Data2QrpLink(Query: TQuery; QReport: TQuickRep);

function round_10(in_number : double):Integer;

//------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------

implementation

uses Udm, mdo_dta_common_1, uOcsLib, UResources, dMDOUMAIN, dMDOUMSGT, dMDOUTEET;

function round_10(in_number : double):Integer;
var
   i : Integer;
begin
   if in_number > 0 then
     i := 1
   else
     i := -1;

   in_number := Abs(in_number);

   if frac(in_number/10) >= 0.5 then
      Result := (trunc(in_number/10)+1)*10
   else
      Result := (trunc(in_number/10))*10;

   Result := Result*i;
end;

function GetOnlyDate(i_datetime: string): string;
begin
     result := Copy(i_datetime,1,10);
end;

function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
begin
     if i_condition then
        result := iv_true
     else
         result := iv_false;
end;

function GetMeddeptList(Meddept,
                        MeddeptName: TObject): Integer;
var
   rows, i: Integer;
   va_meddept, va_deptname: Variant;
begin
      rows := mdo_dta_mdofpatd_s12(G_HOSPTYPE,
                                   va_meddept,
                                   va_deptname);
      if rows < 0 then begin
         SQLError('mdo_dta_mdofpatd_s12');
         Result := -1;
         Exit;
      end;

      if Meddept is TComboBox then begin
         TComboBox(Meddept).Items.Clear;
         TComboBox(MeddeptName).Items.Clear;

         for i := 0 to rows - 1 do begin
             TComboBox(Meddept).Items.Add(va_meddept[i]);
             TComboBox(MeddeptName).Items.Add(va_deptname[i]);
         end;
      end

      else if Meddept is TRzComboBox then begin
           TRzComboBox(Meddept).Items.Clear;
           TRzComboBox(MeddeptName).Items.Clear;

           for i := 0 to rows - 1 do begin
               TRzComboBox(Meddept).Items.Add(va_meddept[i]);
               TRzComboBox(MeddeptName).Items.Add(va_deptname[i]);
           end;
      end

      else if Meddept is TListBox then begin
         TListBox(Meddept).Items.Clear;
         TListBox(MeddeptName).Items.Clear;

         for i := 0 to rows - 1 do begin
             TListBox(Meddept).Items.Add(va_meddept[i]);
             TListBox(MeddeptName).Items.Add(va_deptname[i]);
         end;
      end;

      Result := rows;
end;

procedure SQLError(i_msg: string);
begin
     MessageDlg('SQL Error in ' + i_msg + #13
              + '(' + msg_error + ')', mtError, [mbOk], 0);
end;

procedure GetHospitalInformation;
var
   rows: Integer;

   v_hospname,
   v_address: string;
begin
     //1. get hosptype
     G_HOSPTYPE := 'D0';


     //2. get hospital information
     rows := mdo_dta_aiediift_qry_01(G_HOSPTYPE,
                                     v_hospname,
                                     v_address);
     if rows < 0 then begin
        SQLError('mdo_dta_aiediift_qry_01');
        Exit;
     end;

     if rows = 0 then begin
        MessageDlg('µî·ÏµÈ º´¿ø Á¤º¸°¡ ¾ø½À´Ï´Ù.', mtInformation, [mbOk], 0);
        Exit;
     end;

     G_HOSPNAME := v_hospname;
     G_HOSPADDRESS := v_address;
end;

function getNowdate : String;
begin
     with DM.Query1 do
     begin
         Sql.Clear();
         Sql.Add(' select convert(char(10), getdate(), 111) +'' ''+ convert(char(8), getdate(), 108) sysdate ');
         try
             try
                 Open();
                 result := Fields[0].AsString;

             except on E: EDBEngineError do begin
                 msg_error := E.Message;
             end;
             end;
         finally
             Close();
         end;
     end;
end;


function getNowdatetime : TDateTime;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add(' select  getdate() sysdate');
          try
             try
                Open();
                result := Fields[0].AsDateTime;

             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := Now;
                    end;
             end;
         finally
                Close;
         end;
     end;
end;

function Calc_Age2(i_birthdate:String):String;
var
   Year,Month :Integer;
   v_Year,v_Month,v_Day: Word;
   i_Year,i_Month,i_Day,s_Year,s_Month,s_Day: integer;

   t_Year,t_Month,t_Day, temp : string;
begin
     DecodeDate(getNowdatetime, v_Year,v_Month, v_Day);

     t_Year := Copy(i_birthdate,1,4);
     i_Year  := StrToInt(t_Year);

     t_Month := Copy(i_birthdate,5,2);
     i_Month := StrToInt(t_Month);

     t_Day   := Copy(i_birthdate,7,2);
     i_Day   := StrToInt(t_Day);

     Year := v_Year - i_Year;

     if ( i_Month > v_Month ) or
        ( ( i_Month = v_Month ) and ( i_Day > v_Day ) ) then
     begin
         Dec(Year);
         v_Month := v_Month + 12 ;
     end;

     if i_Day <= v_Day then Month := v_Month - i_Month
     else                   Month := v_Month - i_Month - 1 ;

     Result := Format('%2s%-2s%2s%', [IntToStr(Year),'¼¼',IntToStr(Month)]);

     if ( Year = 0 ) and ( Month = 0 ) then
     begin
          temp := Formatdatetime('yyyymmdd', getNowdatetime);
          t_Year := Copy(temp,1,4);
          s_Year  := StrToInt(t_Year);

          t_Month := Copy(temp,5,2);
          s_Month := StrToInt(t_Month);

          t_Day   := Copy(temp,7,2);
          s_Day   := StrToInt(t_Day);

          Result := Format('%10s', [IntToStr( Trunc(EncodeDate(s_Year,s_Month,s_Day)) -Trunc(EncodeDate(i_Year,i_Month,i_Day)) ) + 'ÀÏ']);
     end;
end;

function NullToZero(i_data: string): string;
begin
     result := NullToDefault(i_data, '0');
end;

function NullToOne(i_data: string): string;
begin
     result := NullToDefault(i_data, '1');
end;

function ZeroToOne(i_data: string): string;
begin
     if i_data = '0' then
        result := '1'
     else
         result := i_data;
end;

function NullAndZeroToOne(i_data: string): string;
begin
     result := ZeroToOne(NullToZero(i_data));
end;

function NullToDefault(i_data, i_default: string): string;
begin
     if Trim(i_data) = '' then
        result := i_default
     else
         result := i_data;
end;

{function GetInstatCode(i_data: string): string;
begin
     if i_data = '±Þ¿©' then
        result := '1'
     else if i_data = 'º¸Çè100' then
          result := '2'
     else if i_data = 'ºñ±Þ¿©' then
          result := '3'
     else if i_data = '¿ø¿Ü±Þ¿©' then
          result := '4'
     else if i_data = '¿ø¿Üºñ±Þ¿©' then
          result := '5'
     else if i_data = '¿ø¿Üº¸Çè100' then
          result := '6'
     else
         result := '1';
end;

function GetInstatCode(i_data, i_inout: string): string;
begin
     if i_inout = '¿ø¿Ü' then
        i_data := i_data + i_inout;

     result := GetInstatCode(i_data);
end;
}

function CheckIn(i_patno,
                 i_meddate,
                 i_meddept,
                 i_meddr: string): string;
begin
     //
     result := '';
end;

function CheckOut(i_patno,
                  i_meddate,
                  i_meddept,
                  i_meddr: string): string;
begin
     //
     result := '';
end;

function GetPatno(i_patno: string): string;
var
   i: Integer;
   s: string;
begin
     s := i_patno;
     
     for i := 1 to 8 - Length(i_patno) do
         s := '0' + s;

     Result := s;
end;

{
function GetInstatName(i_data: string): string;
begin
     if (i_data = '1') or (i_data = '4') then
        result := '±Þ¿©'
     else if (i_data = '2') or (i_data = '6') then
          result := 'º¸Çè100'

     else if (i_data = '3') or (i_data = '5') then
          result := 'ºñ±Þ¿©'
     else
         result := '±Þ¿©';
end;

function GetInstatFullName(i_data: string): string;
begin
     if i_data = '1' then
        result := '±Þ¿©'
        
     else if i_data = '2' then
          result := 'º¸Çè100'

     else if i_data = '3' then
          result := 'ºñ±Þ¿©'

     else if i_data = '4' then
          result := '¿ø¿Ü±Þ¿©'

     else if i_data = '5' then
          result := '¿ø¿Üºñ±Þ¿©'

     else if i_data = '6' then
          result := '¿ø¿Üº¸Çè100'

     else
         result := '±Þ¿©';
end;
}
{
procedure SQLError(i_msg: string; i_errorcode: Integer);
begin
     //

end;
}

procedure begin_work();
begin
     commit_work();

     with DM.Database1 do
          StartTransaction();
end;

procedure commit_work();
begin
     with DM.Database1 do begin
          if not InTransaction then
             Exit;

          Commit();
     end;
end;

procedure abort_work();
begin
     with DM.Database1 do begin
          if not InTransaction then
             Exit;

          Rollback();
     end;
end;

procedure check_work();
begin
     with DM.Database1 do begin
          if not InTransaction then
             Exit;

          Rollback();
     end;
end;

procedure DrawSexSymbol(ACanvas: TCanvas; APointX, APointY: Integer; i_sex: string);
begin
     if i_sex = 'M' then begin
        ACanvas.Pen.Color := clBlue;
        ACanvas.Pen.Style := psSolid;

        //vertical line
        ACanvas.MoveTo(APointX + 4, APointY + 0);
        ACanvas.LineTo(APointX + 4, APointY + 6);

        //^ mark left
        ACanvas.MoveTo(APointX + 2, APointY + 2);
        ACanvas.LineTo(APointX + 4, APointY + 0);

        ACanvas.MoveTo(APointX + 4, APointY + 0);
        ACanvas.LineTo(APointX + 7, APointY + 3);

        //center line
        ACanvas.MoveTo(APointX + 1, APointY + 4);
        ACanvas.LineTo(APointX + 8, APointY + 4);

        //circle top        
        ACanvas.MoveTo(APointX + 3, APointY + 6);
        ACanvas.LineTo(APointX + 6, APointY + 6);

        //circle bottom
        ACanvas.MoveTo(APointX + 3, APointY + 9);
        ACanvas.LineTo(APointX + 6, APointY + 9);

        //circle left
        ACanvas.MoveTo(APointX + 2, APointY + 7);
        ACanvas.LineTo(APointX + 2, APointY + 9);

        //circle right
        ACanvas.MoveTo(APointX + 6, APointY + 7);
        ACanvas.LineTo(APointX + 6, APointY + 9);
     end

     else begin
          ACanvas.Pen.Color := clRed;
          ACanvas.Pen.Style := psSolid;

          //circle top
          ACanvas.MoveTo(APointX + 3, APointY);
          ACanvas.LineTo(APointX + 6, APointY);

          //circle bottom
          ACanvas.MoveTo(APointX + 3, APointY + 3);
          ACanvas.LineTo(APointX + 6, APointY + 3);

          //circle left
          ACanvas.MoveTo(APointX + 2, APointY + 1);
          ACanvas.LineTo(APointX + 2, APointY + 3);

          //circle right
          ACanvas.MoveTo(APointX + 6, APointY + 1);
          ACanvas.LineTo(APointX + 6, APointY + 3);

          //center line
          ACanvas.MoveTo(APointX + 1, APointY + 5);
          ACanvas.LineTo(APointX + 8, APointY + 5);

          //veritical line
          ACanvas.MoveTo(APointX + 4, APointY + 4);
          ACanvas.LineTo(APointX + 4, APointY + 9);
     end;
end;

procedure SetTriangle(var APoints: array of TPoint; ARect: TRect; i_corner: string; i_size: Integer = 5);
var
   cc: Integer;
begin
     if i_corner = 'LT' then
        cc := 0
     else if i_corner = 'RT' then
          cc := 1
     else if i_corner = 'RB' then
          cc := 2
     else if i_corner = 'LB' then
          cc := 3
     else
         cc := 4;

     case cc of
          //--------------------
          //right top corner
          //--------------------
          1: begin
                  APoints[0].X := ARect.Right - i_size;
                  APoints[0].Y := ARect.Top;

                  APoints[1].X := ARect.Right;
                  APoints[1].Y := ARect.Top;

                  APoints[2].X := ARect.Right;
                  APoints[2].Y := ARect.Top + i_size;
             end;


          //--------------------
          //right bottom corner
          //--------------------
          2: begin
                  APoints[0].X := ARect.Right;
                  APoints[0].Y := ARect.Bottom - i_size;

                  APoints[1].X := ARect.Right;
                  APoints[1].Y := ARect.Bottom;

                  APoints[2].X := ARect.Right - i_size;
                  APoints[2].Y := ARect.Bottom;
             end;


          //--------------------
          //left bottom corner
          //--------------------
          3: begin
                  APoints[0].X := ARect.Left;
                  APoints[0].Y := ARect.Bottom - i_size;

                  APoints[1].X := ARect.Left;
                  APoints[1].Y := ARect.Bottom;

                  APoints[2].X := ARect.Left + i_size;
                  APoints[2].Y := ARect.Bottom;
             end;

     //----------------------------
     //default and left top corner
     //----------------------------
     else
         APoints[0].X := ARect.Left;
         APoints[0].Y := ARect.Top;

         APoints[1].X := ARect.Left;
         APoints[1].Y := ARect.Top + i_size;

         APoints[2].X := ARect.Left + i_size;
         APoints[2].Y := ARect.Top;
     end;
end;

procedure SetBox(var APoints: array of TPoint;
                 ARect: TRect;
                 i_corner: string;
                 i_width: Integer = 5;
                 i_height: Integer = 3;
                 i_margin: Integer = 2);
var
   cc: Integer;
begin
     if i_corner = 'LT' then
        cc := 0
     else if i_corner = 'RT' then
          cc := 1
     else if i_corner = 'RB' then
          cc := 2
     else if i_corner = 'LB' then
          cc := 3
     else
         cc := 4;

     case cc of
          //--------------------
          //right top corner
          //--------------------
          1: begin
                  APoints[0].X := (ARect.Right - i_width) - i_margin;
                  APoints[0].Y := (ARect.Top) + i_margin;

                  APoints[1].X := (ARect.Right) - i_margin;
                  APoints[1].Y := (ARect.Top) + i_margin;

                  APoints[2].X := (ARect.Right) - i_margin;
                  APoints[2].Y := (ARect.Top + i_height) + i_margin;

                  APoints[2].X := (ARect.Right - i_width) - i_margin;
                  APoints[2].Y := (ARect.Top + i_height) + i_margin;

             end;


          //--------------------
          //right bottom corner
          //--------------------
          2: begin
                  APoints[0].X := (ARect.Right) - i_margin;
                  APoints[0].Y := (ARect.Bottom - i_height) - i_margin;

                  APoints[1].X := (ARect.Right) - i_margin;
                  APoints[1].Y := (ARect.Bottom) - i_margin;

                  APoints[2].X := (ARect.Right - i_width) - i_margin;
                  APoints[2].Y := (ARect.Bottom) - i_margin;

                  APoints[3].X := (ARect.Right - i_width) - i_margin;
                  APoints[3].Y := (ARect.Bottom - i_height) - i_margin;
             end;


          //--------------------
          //left bottom corner
          //--------------------
          3: begin
                  APoints[0].X := (ARect.Left) + i_margin;
                  APoints[0].Y := (ARect.Bottom - i_height) - i_margin;

                  APoints[1].X := (ARect.Left) + i_margin;
                  APoints[1].Y := (ARect.Bottom) - i_margin;

                  APoints[2].X := (ARect.Left + i_width) + i_margin;
                  APoints[2].Y := (ARect.Bottom) - i_margin;

                  APoints[3].X := (ARect.Left + i_width) + i_margin;
                  APoints[3].Y := (ARect.Bottom - i_height) - i_margin;
             end;

     //----------------------------
     //default and left top corner
     //----------------------------
     else
         APoints[0].X := (ARect.Left) + i_margin;
         APoints[0].Y := (ARect.Top) + i_margin;

         APoints[1].X := (ARect.Left) + i_margin;
         APoints[1].Y := (ARect.Top + i_height) + i_margin;

         APoints[2].X := (ARect.Left + i_width) + i_margin;
         APoints[2].Y := (ARect.Top) + i_margin;

         APoints[3].X := (ARect.Left + i_width) + i_margin;
         APoints[3].Y := (ARect.Top + i_height) + i_margin;
     end;
end;

function IsEmptyRow(i_grid: TAdvColumnGrid; ARow: Integer): Boolean;
var
   c: Integer;
begin
     Result := True;
     
     for c := i_grid.FixedCols to i_grid.ColCount - 1 do begin
         if i_grid.Cells[c, ARow] <> '' then begin
            Result := False;
            Break;
         end;
     end;
end;

procedure DrawSymbol(ACanvas: TCanvas; APointX, APointY: Integer; i_letter: string; i_light: Boolean = True);
begin
     ACanvas.Pen.Color := clBlue;
     ACanvas.Pen.Style := psSolid;

     //
     if i_letter = 'Ä¡½Ä' then begin
        if i_light then
           ACanvas.Font.Color := clRed
        else
            ACanvas.Pen.Color := clGray;
            
        ACanvas.Rectangle(APointX, APointY, APointX+24, APointY+9);

        ACanvas.Font.Name := 'Arial';
        ACanvas.Font.Size := 5;

        if i_light then
           ACanvas.Font.Color := clBlue
        else
            ACanvas.Font.Color := clGray;

        ACanvas.Font.Style  := [fsBold];
        ACanvas.TextOut(APointX+2, APointY+1, 'TOOTH');
     end

     {
     //¿¬µÎ»ö round rectangle
     else if i_letter = '¼Ò°ß' then begin
          ACanvas.Pen.Color := clBlack;
          if i_light then
             ACanvas.Brush.Color := clLime
          else
              ACanvas.Brush.Color := clGreen;
                        
          ACanvas.Brush.Style := bsSolid;
          ACanvas.RoundRect(APointX, APointY, APointX + 10, APointY + 6, 5, 3);
     end
     }
     //ÆÄ¶õ»ö round rectangle
     else if i_letter = 'ºñ°í' then begin
          ACanvas.Pen.Color := clBlack;
          ACanvas.Brush.Color := clBlue;
          ACanvas.Brush.Style := bsSolid;
          ACanvas.RoundRect(APointX, APointY, APointX + 10, APointY + 6, 5, 3);
     end

     //
     else if i_letter = '¿ø³»' then begin
     end

     //¿À·»Áö»ö round rectangle
     else if i_letter = '¸¶¾à' then begin
          ACanvas.Pen.Color := clBlack;
          ACanvas.Brush.Color := $000080FF;
          ACanvas.Brush.Style := bsSolid;
          ACanvas.RoundRect(APointX, APointY, APointX + 10, APointY + 6, 5, 3);
     end;
end;

function GetTeeth(i_position, i_tooth: string): string;
begin
     //À¯Ä¡
     if Length(i_tooth) = 20 then begin
        if i_position = 'TL' then
           result := Copy(i_tooth, 1, 5)
        else if i_position = 'TR' then
             result := Copy(i_tooth, 6, 5)
        else if i_position = 'BL' then
             result := Copy(i_tooth, 11, 5)
        else
            result := Copy(i_tooth, 16, 5);
     end
     
     //¿µ±¸Ä¡
     else begin
          if i_position = 'TL' then
             result := Copy(i_tooth, 1, 8)
          else if i_position = 'TR' then
               result := Copy(i_tooth, 9, 8)
          else if i_position = 'BL' then
               result := Copy(i_tooth, 17, 8)
          else
              result := Copy(i_tooth, 25, 8);
     end;
end;

function SugaGrpToSetItm(i_grp: string): string;
begin
     if (i_grp = 'DG1') or (i_grp = 'IJ1') then
        result := SET_DG
     else if (i_grp = 'BL1') or (i_grp = 'BL2') or (i_grp = 'BN1') or (i_grp = 'BN2') or (i_grp = 'BS1') then
          result := SET_EM
     else if (i_grp = 'BP1') or (i_grp = 'BP2') or (i_grp = 'BP3') then
          result := SET_BP
     else if i_grp = 'BR1' then
          result := SET_XR
     else
         result := SET_TR;
end;

procedure grid_clear(i_grid: TAdvColumnGrid);
begin
     i_grid.ClearNormalCells;
     i_grid.RowCount := 2;
end;

function CallTeeth(var i_teeth: TTeeth): Boolean;
begin
     {
     dMDOFTEET := TdMDOFTEET.Create(Application);

     try
        dMDOFTEET.Teeth := i_teeth;

        dMDOFTEET.ShowModal;

        if dMDOFTEET.Okay then begin
           i_teeth := dMDOFTEET.Teeth;
        end;
        result := dMDOFTEET.Okay;

     finally
            dMDOFTEET.Release;
     end;
     }
end;

function CanBeOrder(i_sugacode, i_orddate, i_pattype, i_instat: string): TSugaCheck;
var
   va_ordyn,
   va_instat1,
   va_instat2,
   va_instat3,
   va_instat4,
   va_instat5: Variant;

   my_instat: string;

   rows: Integer;
begin
     rows := mdo_dta_acsugamt_s090123_001(i_sugacode,
                                          i_orddate,
                                          va_ordyn,
                                          va_instat1,
                                          va_instat2,
                                          va_instat3,
                                          va_instat4,
                                          va_instat5);
     if rows < 0 then begin
        SQLError('mdo_dta_acsugamt_s090123_001');
        Result := scSQLError;
        Exit;
     end;
     if rows = 0 then begin
        Result := scCannotFind;
        Exit;
     end;

     if va_ordyn[0] <> 'Y' then begin
        Result := scCannotUse;
        Exit;
     end;

     i_pattype := Copy(i_pattype, 1, 1);

     //º¸Çè
     if i_pattype = '1' then
        my_instat := va_instat1[0]

     //º¸È£
     else if i_pattype = '2' then
          my_instat := va_instat2[0]

     //»êÀç
     else if i_pattype = '3' then
          my_instat := va_instat3[0]

     //ÀÚº¸
     else if i_pattype = '4' then
          my_instat := va_instat4[0]

     //ÀÏ¹Ý
     else if i_pattype = '5' then
          my_instat := va_instat5[0]

     //±âÅ¸
     else
         my_instat := va_instat1[0];

     //ºñ±Þ¿© Àü¿ë
     if (my_instat = '3') and ((i_instat <> '3') and (i_instat <> '5')) then begin
        Result := scInvalidInstat;
        Exit;
     end;

     Result := scAOkay;
end;

function ConvInstatToOUT(i_instat: string): string;
begin
     if i_instat = '1' then
        result := '4'
     else if i_instat = '2' then
          result := '6'
     else if i_instat = '3' then
          result := '5'
     else
         result := i_instat;
end;

function IsCorrectInOut(i_sugacode, i_iotype: string): TDrugInOut;
var
   rows: Integer;

   va_prescription_in_yn,
   va_prescription_out_yn: Variant;
begin
     rows := mdo_dta_sddrugmt_s090123_002(i_sugacode,
                                          va_prescription_in_yn,
                                          va_prescription_out_yn);
     if rows < 0 then begin
        Result := dcSQLError;
        SQLError('mdo_dta_sddrugmt_s090123_002');
        Exit;
     end

     else if rows = 0 then begin
          MessageBox(mtError, i_sugacode + ' ¼ö°¡ÄÚµåÀÇ ¾àÇ°Á¤º¸°¡ ¾ø½À´Ï´Ù.', '¼ö°¡´ã´çÀÚ¿¡°Ô ¹®ÀÇÇÏ¼¼¿ä.', False);
          Result := dcCannotFind;
          Exit;
     end;

     if (i_iotype = '¿ø³»') and (va_prescription_in_yn[0] <> 'Y') then begin
        Result := dcCannotIn;
        Exit;
     end;

     if (i_iotype = '¿ø¿Ü') and (va_prescription_out_yn[0] <> 'Y') then begin
        Result := dcCannotOut;
        Exit;
     end;

     Result := dcAOkay;
end;

function Trunc_10(Amount: Real): Real;
begin
  Result := Trunc(Amount / 10);

  Result := Result * 10;
end;

function kclsLeapYear(nYear:Integer):Boolean;
begin
     Result := (nYear mod 4 = 0 ) and ( (nYear mod 100 <> 0) or (nYear mod 400 = 0) ) ;
end;

function kcMonthDays(nMonth,nYear :Integer):Integer;
const DaysPerMonth : array[1..12] of Integer = (31,28,31,30,31,30,31,31,30,31,30,31);
begin
     Result := DaysPerMonth[nMonth];
     If (nMonth = 2) and kclsLeapYear(nYear) Then
         Inc(Result);
end;

function Is_Null_Record(Sender: TObject;Row:Integer):Boolean;
var col : integer;
    Is_Null:Boolean;
begin
     Is_Null := True ;
     for col := 0 to TStringGrid(Sender).ColCount -1 do
         If TStringGrid(Sender).Cells[col,Row] <> '' then
         begin
             Is_Null := False ;
         end;
     result := Is_Null;

end;

//1.ÇÑÁÙ »èÁ¦ÈÄ ÀúÀå¾ÊÇÔ
{
procedure DELETE(Sender: TObject; Row:Integer);
var MV_Row,col:Integer;
begin
    if (TStringGrid(Sender).RowCount-1) =  TStringGrid(Sender).FixedRows  then
    begin
        Clear_One(Sender,Row);
        TStringGrid(Sender).Tag := 0;
        Exit;
    end
    else
    begin
        // *** One Row Up  :Delete *** //
        for MV_Row  := TStringGrid(Sender).Row to TStringGrid(Sender).RowCount-1 do
        begin
            for col := 0 to TStringGrid(Sender).ColCount-1  do
            TStringGrid(Sender).Cells[col,MV_Row] := TStringGrid(Sender).Cells[col,MV_Row+1];
        end;
        TStringGrid(Sender).RowCount := TStringGrid(Sender).RowCount - 1;
    end;
end;
}
//2.ÇÑÁÙ¸¸ ºó»óÅÂ·Î ¹Ù²Û´Ù.
procedure Clear_One(Sender: TObject;Row:Integer);
var col : integer;
begin
     for col := 0 to TStringGrid(Sender).ColCount -1 do
         TStringGrid(Sender).Cells[col,Row] := '';
end;

//3.»õ·Î¿î ¶óÀÎÀ» Ãß°¡ÇÑ´Ù.
function New_Record(Sender: TStringGrid) :integer;
var Selected_Row, Shift_Row,j:Integer;
begin
     Selected_Row := Sender.Row;

     //ÀüÃ¼ record¸¦ ÇÑ°³ ´Ã¸°´Ù.
     Sender.RowCount := Sender.RowCount + 1 ;

     // *** One Row Down  :Insert *** //
     for Shift_Row  := Sender.RowCount  downto  Selected_Row+1 do
     begin
          for j := 0 to Sender.ColCount-1  do
              Sender.Cells[j,Shift_Row+1] := Sender.Cells[j,Shift_Row];
     end;

     // ** One Record Paste ** //
     For j := 0 to Sender.ColCount-1 do
         Sender.Cells[j,Selected_Row+1] := '';

     result := Selected_Row+1;
end;

//4.ÀüÃ¼¸¦ Áö¿î´Ù.
procedure Clear_Record(Sender: TStringGrid);
var u_col,u_row:Integer;
begin
     for u_row  := 1 to Sender.RowCount-1 do
         for u_col := 0 to Sender.ColCount-1  do
             Sender.Cells[u_col,u_Row] := '';
     Sender.RowCount := Sender.FixedRows + 1 ;
end;

//5.ÇÑÁÙÀ» ¾ø¾Ö°í ³»¿ëÀ» ÀúÀå
procedure Cut_Record(Sender: TStringGrid;var TEMP_REC:TStringList);
var Selected_Row,Shift_Row,j:Integer;
begin

     Selected_Row := Sender.Row;
     
     if Selected_Row = 0 then exit;

     TEMP_REC.Clear;
     
     for j := 0 to Sender.ColCount-1 do
         TEMP_REC.Add( Sender.Cells[j,Selected_Row] );


     if Sender.RowCount = 2 then
     begin
         for j := 0 to Sender.ColCount-1 do
             Sender.Cells[j,1] := '';
         exit;
     end;

     for Shift_Row  := Selected_Row+1  to Sender.RowCount do
     begin
         for j := 0 to Sender.ColCount-1 do
             Sender.Cells[j,Shift_Row-1] := Sender.Cells[j,Shift_Row];
     end;
     
     Sender.RowCount := Sender.RowCount - 1 ;
end;

//6.ÇÑÁÙÀÇ ³»¿ëÀ» ÀúÀå
procedure Copy_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
var Selected_Row,j:Integer;
begin
     Selected_Row := Sender.Row;
     
     if Selected_Row = 0 then exit;

     TEMP_REC.Clear;

     //ShowMessage(IntToStr(TStringGrid(Sender).ColCount));
     
     for j := 0 to TStringGrid(Sender).ColCount-1 do
         TEMP_REC.Add( Sender.Cells[j,Selected_Row] );
end;

//7.ÀúÀåµÈ ³»¿ëÀ» È­¸é¿¡ »Ñ¸°´Ù.
procedure Paste_Record(Sender:TStringGrid ; var TEMP_REC:TStringList);
var  Shift_Row,count,i,k,p:integer;
var  Selected_RowNo,Selected_RowCt,Selected_ColCt :integer;

begin
     //copyµÈ °ªÀÌ ÀÖ´ÂÁö È®ÀÎÇÑ´Ù.
     if TEMP_REC.count = 0 then exit;
     //ShowMessage(IntToStr(TEMP_REC.count));

     //ÀüÃ¼ Row¼ö¸¦ ÇÑ°³ ´Ã¸°´Ù.

     TStringGrid(Sender).RowCount := TStringGrid(Sender).RowCount + 1 ;

     Selected_RowNo := TStringGrid(Sender).Row;
     Selected_RowCt := TStringGrid(Sender).RowCount;
     Selected_ColCt := TStringGrid(Sender).ColCount;
     // *** One Row Down  :Insert *** //
     for Shift_Row := Selected_RowCt-1 downto  Selected_RowNo+1 do
     begin
         for i := 0 to Selected_ColCt-1  do
             TStringGrid(Sender).Cells[i,Shift_Row+1] :=
             TStringGrid(Sender).Cells[i,Shift_Row];
     end;

     // ** One Record Paste ** //

     for i := 0 to Selected_ColCt-1 do
     begin
         TStringGrid(Sender).Cells[i,(TStringGrid(Sender).Row)+1] := TEMP_REC[i];
     end;

     /////////////////////////////////////////////////////////////////////
     //°ªÀÌ Á¸ÀçÇÏ¸é¼­ ¸ÇÀ§°¡ NULL°ªÀÏ¶§ NULL RECORD Á¦°Å
     //1.NULLÀÌ ¾Æ´Ñ À§Ä¡¸¦ Ã£´Â´Ù.
     k := 0;
     for i := 1 to Selected_RowCt - 1 do
     begin
         k := k+1;
         if TStringGrid(Sender).Cells[1,i] <> '' then  break;
     end;

     //2.forÀÇ °¹¼ö¸¦ ±¸ÇÑ´Ù.
     count := Sender.RowCount - k;

     //3.¸ÇÀ§ºÎÅÍ Ã¤¿ö³Ö´Â´Ù.
     for p := 1  to count do
     begin
         for i := 0 to TStringGrid(Sender).ColCount-1 do
             TStringGrid(Sender).Cells[i,p] := TStringGrid(Sender).Cells[i,k];
             k := k+1;
     end;

     //4.ÃÖÁ¾RowCount¸¦ Á¤ÇÑ´Ù.
     TStringGrid(Sender).RowCount := count + 1;
     /////////////////////////////////////////////////////////////////////
end;

{
//8.ÆùÆ®¸¦ ÁöÁ¤µÈ »óÅÂ·Î ¹Ù²Û´Ù.
procedure Font_Set(Sender:TObject); //Form Show½Ã È£ÃâµÇ¾î ÁöÁ¤µÈ font style Àû¿ë
var i :Integer;
begin
     for i := 0 to TForm(Sender).ComponentCount-1 do
     begin
          if (TForm(Sender).Components[i] is TEdit) then   //Forms, StdCtrls
             TEdit(TForm(Sender).Components[i]).Font := mdoFMAIN.FontDialog1.Font

          else if (TForm(Sender).Components[i] is TMaskEdit) then //Mask
             TMaskEdit(TForm(Sender).Components[i]).Font := mdoFMAIN.FontDialog1.Font

          else if (TForm(Sender).Components[i] is TStringGrid) then
             TStringGrid(TForm(Sender).Components[i]).Font := mdoFMAIN.FontDialog1.Font

          else if (TForm(Sender).Components[i] is TComboBox) then
             TComboBox(TForm(Sender).Components[i]).Font := mdoFMAIN.FontDialog1.Font;
     end;

end;
}
//9.¿£Å×¶ó ¿À·ù¸¦ È®ÀÎÇÑ´Ù.
procedure RPC_ERROR(rpc_name:string;rows:Integer);
//var  msg :array [0..100] of char;
begin
    {
    if (dce_error(msg) <> 0 )then
    begin
        MessageDlg('RPC ERROR('+rpc_name+')!! : '+msg,mtError,[mbOk], 0);
        MessageBeep(30);
        Screen.Cursor := crDefault;
        exit;
    end;

    if rows < 0 then
    begin
        MessageDlg('DataBase Error('+rpc_name+') !!: '+IntToStr(rows), mtError,[mbOk], 0);
        MessageBeep(30);
        Screen.Cursor := crDefault;
        exit;
    end;
    }
end;


//10.StringGridÀÇ Á¦¸ñÀ» SettingÇÑ´Ù.
procedure ALLDrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
var StartPos_l,StartPos_t :Integer;
begin
   If gdFixed in State Then
   begin
      with (Sender as TStringGrid).Canvas do
      begin
         Font.Style := Font.Style +[fsBold];
         FillRect(Rect);
         StartPos_l := Rect.Left + trunc(( (Rect.Right - Rect.Left)-
         TextWidth((Sender as TStringGrid).Cells[Col,Row]) )/2);
         StartPos_t := Rect.Top + trunc(( (Rect.Bottom - Rect.Top)-
         TextHeight((Sender as TStringGrid).Cells[Col,Row]) )/2);
         TextOut(StartPos_l,StartPos_t,(Sender as TStringGrid).Cells[Col,Row]);
      end;
   end;
end;


//11.ºó°ø°£À» 0À¸·Î Ã¤¿î´Ù.
function MakeZeroStr(temp_int:integer;len:integer):string;
var i,k : integer;
    temp :string;
begin
    temp := '';
    k := length(IntToStr(temp_int));
    for i:=0 to len-k-1 do
        temp := temp + '0';
    temp := temp + IntToStr(temp_int);
    result := temp;
end;


//12.ÀúÀåµÈ ³»¿ëÀ» È­¸é¿¡ »Ñ¸°´Ù.
procedure Append_Record(Sender:TStringGrid ; var TEMP_REC:TStringList);
var  i:integer;
begin
     //copyµÈ °ªÀÌ ÀÖ´ÂÁö È®ÀÎÇÑ´Ù.
     if TEMP_REC.count = 0 then exit;

     //ÀüÃ¼ Row¼ö¸¦ ÇÑ°³ ´Ã¸°´Ù.
     if not Is_Null_Record(Sender,TStringGrid(Sender).RowCount-1 ) then
        TStringGrid(Sender).RowCount := TStringGrid(Sender).RowCount + 1 ;

     TStringGrid(Sender).Row := TStringGrid(Sender).RowCount-1;
 
     // ** One Record Paste ** //
     for i := 0 to TStringGrid(Sender).ColCount-1 do
     begin
         TStringGrid(Sender).Cells[i,(TStringGrid(Sender).Row)] := TEMP_REC[i];
     end;
         
end;

//13.»ý³â¿ùÀÏ·Î ³ªÀÌ °è»êÇÏ´Â ÇÔ¼ö
function Calc_Age(i_birthdate:String):String;
var Year,Month :Integer;
    v_Year,v_Month,v_Day: Word;
    i_Year,i_Month,i_Day,s_Year,s_Month,s_Day: integer;
    // 99.01.01 DecodeDate¿¡¼­ Month°¡ 13°ªÀÌ µé¾î¿È(EncodeDate¿¡¼­ ¿¡·¯¹ß»ý)
    // ½Å»ý¾ÆÀÇ°æ¿ì(1´Þ¹Ì¸¸) ¼öÁ¤

    t_Year,t_Month,t_Day, temp : string;
begin
     DecodeDate(getNowdatetime, v_Year,v_Month, v_Day);

     t_Year := Copy(i_birthdate,1,4);
     i_Year  := StrToInt(t_Year);

     t_Month := Copy(i_birthdate,5,2);
     i_Month := StrToInt(t_Month);

     t_Day   := Copy(i_birthdate,7,2);
     i_Day   := StrToInt(t_Day);

     Year := v_Year - i_Year;

     if ( i_Month > v_Month ) or
        ( ( i_Month = v_Month ) and ( i_Day > v_Day ) ) then
     begin
         Dec(Year);
         v_Month := v_Month + 12 ;
     end;

     if i_Day <= v_Day then Month := v_Month - i_Month
     else                   Month := v_Month - i_Month - 1 ;

     Result := Format('%2s%-2s%2s%-4s', [IntToStr(Year),'³â',IntToStr(Month),'°³¿ù']);

     if ( Year = 0 ) and ( Month = 0 ) then
     begin
          temp := Formatdatetime('yyyymmdd', getNowdatetime);
          t_Year := Copy(temp,1,4);
          s_Year  := StrToInt(t_Year);

          t_Month := Copy(temp,5,2);
          s_Month := StrToInt(t_Month);

          t_Day   := Copy(temp,7,2);
          s_Day   := StrToInt(t_Day);

          Result := Format('%10s', [IntToStr( Trunc(EncodeDate(s_Year,s_Month,s_Day)) -Trunc(EncodeDate(i_Year,i_Month,i_Day)) ) + 'ÀÏ']);
     end;

end;

//14.Entera¿ë StringÀ¸·Î ¸¸µç´Ù.
function  MakeEnteraStr(temp_str:string):string;
var i,k : longint;
begin
    k := length(temp_str);

    if k > 0 then
    begin
        for i := 1 to k do
           if temp_str[i] = #59  then temp_str[i] := #14;
    end;
    result := temp_str;
end;


//15.Delphi¿ë StringÀ¸·Î ¸¸µç´Ù.
function  MakeDelphiStr(temp_str:string):string;
var i,k : longint;
begin
    k := length(temp_str);

    if k > 0 then
    begin
        for i := 0 to k do
           if temp_str[i] = #14 then temp_str[i] := #59;
    end;
    result := temp_str;
end;


//16.MessageBox¸¦ º¸ÀÎ´Ù.
function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
var  i_text,i_caption : Array[0..100] of char;
begin
    strpcopy(i_text,Text);
    strpcopy(i_caption,Caption);
    result := Application.MessageBox(i_text,i_caption,Flags);
end;


//17.RPC ERROR¸¦ CHECKÇÑ´Ù.
function IsError(rv:longint) : Boolean;
begin
   {
   if dce_errnum <> 0 then
   begin
      rv := dce_error(msg);
      Screen.Cursor := crDefault;
      MyMessageBox(msg,'TCP Error',mb_OK);
      result := True;
      exit;
   end;

   if res < 0 then
   begin
      Screen.Cursor := crDefault;
      MyMessageBox('sql_error = ' + inttostr(res),'DB ERROR',mb_OK);
      result := True;
      exit;
   end;

   result := False;
   }
end;

//18.ComboBox¿¡¼­ ÀÔ·ÂµÈ °ªÀ» CHECKÇÑ´Ù.
function ComboBoxExit(Sender: TObject) :Integer;
begin
     result := TComboBox(Sender).Items.IndexOf(TComboBox(Sender).Text);
     if (TComboBox(Sender).Items.IndexOf(TComboBox(Sender).Text) = -1 ) then
         TComboBox(Sender).Text := '';
end;

//19.¼ýÀÚ¸¸ ÀÔ·Â¹Þ´Â Edit Contirol ¿¡¼­ ÀÔ·ÂµÈ °ªÀ» CHECKÇÑ´Ù.
procedure NumberKeyPress(Sender: TObject; var Key: Char);
begin
     if not ( (Key in ['0'..'9'])       or
              (Key = '-')               or
              (Key = '/')               or
              (Key = Char(VK_BACK))     or
              (Key = Char(VK_DELETE)) ) then
        Key := #0;
end;

//20.Ãâ·ÂÇÒ ¶§ ÀÏÁ¤ ±æÀÌÀÇ String ¸¸µé¾î ¾²Áö, ¹¹!
function PADDING(Source:String; tot_cnt:Integer; Padding_Char, Direction :Char) :String;
var loop_cnt, i:Integer;
    temp:String;
begin
     temp := '';
     if tot_cnt <= Length(Source) then
        temp := Copy(Source,1,tot_cnt)
     else
     begin
         loop_cnt := tot_cnt - Length(Source);
         Case Direction of
              'L' :begin
                        for i := 1 to loop_cnt do
                            temp := temp +Padding_Char;
                        temp := temp +Source;
                   end;
              'R' :begin
                        temp := temp +Source;
                        for i := 1 to loop_cnt do
                            temp := temp +Padding_Char;
                   end;
              'C' :begin
                        for i := 1 to Trunc(loop_cnt/2) do
                            temp := temp +Padding_Char;
                        temp := temp +Source;
                        for i := Trunc(loop_cnt/2)+1 to loop_cnt do
                            temp := temp +Padding_Char;
                   end;
         end;
     end;
     result := temp;
end;

//21.·¹Æ÷Æ®¸¦ Ãâ·ÂÇÑ´Ù.
procedure QPRT_FUNC(Sender: TQuickREP);
var ts_see : string;
    Ini :  TIniFile;
begin
    //Initial FileÀ» ÀÐ¾î¿Â´Ù.
    Ini      := TIniFile.Create('../cfg/OCS.INI');
    ts_see   := Ini.ReadString('PRINT','PREVIEW','YES');
    Ini.Free;     
    //ÀüÃ³¹æº¸±â ÀÏ °æ¿ì È­¸é¿¡ Ã³¹æÀ» º¸¿©ÁØ´Ù.
    if ts_see = 'YES' then Sender.Preview
    else                   Sender.Print;

    //QREPORT¸¦ MEMORY¿¡¼­ Áö¿î´Ù.
    Sender.Free;
end;


//22.³¯Â¥¸¦ »ý¼ºÇÑ´Ù.
function  MakeDate(DateStr:String;mx,dx:Integer) :TDateTime;
var yyyy,mm,dd :Word;
begin
     yyyy := StrToInt(Copy(DateStr,1,4));
     mm   := StrToInt(Copy(DateStr,mx,2));
     dd   := StrToInt(Copy(DateStr,dx,2));
     result := EncodeDate(yyyy,mm,dd);
end;


//23. ÃÖ´ë 2°³ÀÇ ColumnÀ» Á¦¿ÜÇÏ°í Copy.
procedure Copy_Record_Skip(Sender:TStringGrid;SkipCol1,SkipCol2 :integer;var TEMP_REC:TStringList);
var Selected_Row,j:Integer;
begin
     Selected_Row := Sender.Row;
     
     if Selected_Row = 0 then exit;

     TEMP_REC.Clear;

     //ShowMessage(IntToStr(TStringGrid(Sender).ColCount));
     
     for j := 0 to TStringGrid(Sender).ColCount-1 do
         if (j <> SkipCol1) and (j <> SkipCol2) then 
            TEMP_REC.Add( Sender.Cells[j,Selected_Row] )
         else
            TEMP_REC.Add( '')  ;
end;

//24. ÃÖ´ë 2°³ÀÇ ColumnÀ» Á¦¿ÜÇÏ°í Cut.
procedure Cut_Record_Skip(Sender:TStringGrid;SkipCol1,SkipCol2 :integer;var TEMP_REC:TStringList);
var Selected_Row,Shift_Row,j:Integer;
begin

     Selected_Row := Sender.Row;
     
     if Selected_Row = 0 then exit;

     TEMP_REC.Clear;
     
     for j := 0 to Sender.ColCount-1 do
         if (j <> SkipCol1) and (j <> SkipCol2) then 
            TEMP_REC.Add( Sender.Cells[j,Selected_Row] )
         else
            TEMP_REC.Add( '')  ;

     if Sender.RowCount = 2 then
     begin
         for j := 0 to Sender.ColCount-1 do
             Sender.Cells[j,1] := '';
         exit;
     end;

     for Shift_Row  := Selected_Row+1  to Sender.RowCount do
     begin
         for j := 0 to Sender.ColCount-1 do
             Sender.Cells[j,Shift_Row-1] := Sender.Cells[j,Shift_Row];
     end;
     
     Sender.RowCount := Sender.RowCount - 1 ;
end;

function ZeroPadding(InStr:String) :String;
begin
     if Copy(InStr,1,1) = '.' then    Result :='0'+ InStr
     else                             Result := InStr;
end;

{
procedure BarPrint2(SpcId:String;PatName: String;Patno: String;
                    SpcName: String;Tube: String;Meddept: String;
                    Ward: String;Part: String;SpcQty: String );
var NameData,DeptInfo: string;
var s_spcid1,s_spcId2,s_PatName:string;
var s_PatNo,s_Deptdata,s_Part:string;
var s_SpcName,s_Tube,s_SpcQty,s_Buff:string;
begin
    NameData := PatName;
    DeptInfo := Meddept + '/' + Ward;

    hangle_conv(NameData);
    hangle_conv(DeptInfo);

    // ¹ÙÄÚµå
    s_spcid1 := #27 + '%1' + #27 + 'H0510' + #27 + 'V0223' + 
                #27 + 'B101060' +  '*' + SpcId + '*';
    // °ËÃ¼¹øÈ£
    s_spcId2 := #27 + '%0' +#27 + 'H0580' + #27 + 'V0050' + #27 + 'M'+ Spcid;
    // È¯ÀÚÀÌ¸§
    s_PatName := #27 + '%0' +#27 + 'H0580' + #27 + 'V0070' + #27 +  NameData;
    // È¯ÀÚ¹øÈ£
    s_PatNo  :=  #27 + '%0' +#27 + 'H0580' + #27 + 'V0090' + #27 + 'M'+ Patno;
    s_Deptdata :=  #27 + '%0' +#27 + 'H0580' + #27 + 'V0110' + #27 + 'M'+ DeptInfo;
    // °Ë»çÆÄÆ®
    s_Part := #27 + '%0' +#27 + 'H0580' + #27 + 'V0130' + #27 + 'M'+ Part;
    // °ËÃ¼ÀÌ¸§
    s_SpcName := #27 + '%0' +#27 + 'H0580' + #27 + 'V0150' + #27 + 'M'+ SpcName;
    // ¿ë±âÄÚµå
    s_Tube := #27 + '%0' +#27 + 'H0580' + #27 + 'V0170' + #27 + 'M'+ 'T:'+ Tube;
    // Ã¤Ç÷·®
    s_SpcQty := #27 + '%0' +#27 + 'H0580' + #27 + 'V0190' + #27 + 'M'+ 'Q:' + SpcQty;
    // Ãâ·Â¼±ÅÃ ÇÊ¿ä

    // ÇÁ¸°Æ® ½ÃÀÛ
    s_Buff := #27'A';

    WriteRawStringToPrinter(BarPrinter_ini,  s_Buff);

    // °ËÃ¼ ¶óº§ ³»¿ë Ãâ·Â
    WriteRawStringToPrinter(BarPrinter_ini,s_spcid1);
    WriteRawStringToPrinter(BarPrinter_ini,s_spcId2);
    WriteRawStringToPrinter(BarPrinter_ini,s_PatName);
    WriteRawStringToPrinter(BarPrinter_ini,s_PatNo);
    WriteRawStringToPrinter(BarPrinter_ini,s_Deptdata);
    WriteRawStringToPrinter(BarPrinter_ini,s_Part);
    WriteRawStringToPrinter(BarPrinter_ini,s_SpcName);
    WriteRawStringToPrinter(BarPrinter_ini,s_Tube);
    WriteRawStringToPrinter(BarPrinter_ini,s_SpcQty);
    WriteRawStringToPrinter(BarPrinter_ini,s_Buff);

    // ÇÑÀå Ãâ·Â
    s_Buff := #27'Q1';
    WriteRawStringToPrinter(BarPrinter_ini,  s_Buff);

    // ÇÁ¸°Æ® Á¾·á
    s_Buff := #27'Z';
    WriteRawStringToPrinter(BarPrinter_ini,  s_Buff);
end;
}

procedure hangle_conv(var hangle: string);
var i: integer;
    chr_cnt: integer;
    bar : Char;
    pbar: string;
    hangle11 : array[0..100] of Char;
    cbar: string;
begin
    strpcopy(hangle11,hangle);
    chr_cnt := length(hangle);
    i := 0;
    while i < chr_cnt  do
    begin
       bar := hangle11[i];

       if (bar > #128) then
       begin
          inc(i);      // ¸íÁ¶: K2H  °íµñ: K1H
          cbar := 'K2H' + Format('%02x', [ord(bar) - 128]) + 
                  Format('%02x', [ord(hangle11[i])-128] );
       end
       else
          cbar := Format('M%s', [bar]);

       pbar := pbar + cbar;
       inc(i);
    end;
    hangle := pbar;
end;

{
procedure WriteRawStringToPrinter(PrinterName:String; S:String);
var
   Handle: THandle; //integer;
   N: Dword; //integer;
   DocInfo1: TDocInfo1;
begin
   if not OpenPrinter(PChar(PrinterName), Handle, nil) then
   begin
      MessageDlg('error ' + IntToStr(GetLastError),mtError,[mbYes],0);
      Exit;
   end;

   with DocInfo1 do
   begin
     pDocName := PChar('test doc');
     pOutputFile := nil;
     pDataType := 'RAW';
   end;

   StartDocPrinter(Handle, 1, @DocInfo1);
   StartPagePrinter(Handle);
   WritePrinter(Handle, PChar(S), Length(S), N);
   EndPagePrinter(Handle);
   EndDocPrinter(Handle);
   ClosePrinter(Handle);
end;
}

{
function  Check_DT300(ComPort :TComm) : Boolean ;
begin
     result :=   False;

     ComPort.DeviceName := 'COM2' ;                            // COMPORT := cpCOM2;
     try                                                     //COM PORT¿Í ¿¬°á
        ComPort.Open;                                          //if SerialPort1.OpenPort(cpCOM2) then
     except                                                  //else begin
        on E: ECommError do                                  //     showmessage('Couldn''t open port');
          MessageDlg('¹ÙÄÚµå ¿¬°á¿¡ ÀÌ»óÀÖ½À´Ï´Ù. Àü»êÁ¤º¸ÆÀÀ¸·Î ¿¬¶ôÇÏ½Ê½Ã¿ä.' + IntToStr(GetLastError),mtError,[mbYes],0);
          //showmessage();       //     exit;
     end;
                                                        //end;
     ComPort.SetDTRState(True);
     ComPort.SetRTSState(true);

     result :=  ComPort.DSR ;

     ComPort.Close;
end;
}
function ReturnDept:string;
begin    
     result := dMDOFMAIN.meddept;
    
    //if length(MDOFMAIN.ComboBoxORDSITE.Text) > 3 then
    //result := copy(MDOFMAIN.ComboBoxORDSITE.Text,1,3);

end;

function ReturnUSDept:string;
begin    
     result := dMDOFMAIN.meddept;

    //if length(MDOFMAIN.ComboBoxORDSITE.Text) > 3 then
    //result := copy(MDOFMAIN.ComboBoxORDSITE.Text,1,3);

end;

function IsLab: Boolean;
begin
     //
//     if MDOFMAIN.LabelMEDDEPT_USER.Caption = '34' then
/////////±âÁ¸ Áø·á°ú ±¸ºÐÀº »ç¿ëÀÚÀÇ º»°ú·Î Á¶È¸µÊ.
     if dMDOFMAIN.meddept = '34' then
        Result := True
     else
         Result := False;
end;

procedure Data2QrpLink(Query: TQuery; QReport: TQuickRep);
var
   OwnerForm: TForm;
   i: integer;
   iField: TField;
   iFieldName: string;
   iFieldCaption,ibfFieldCaption: string;
begin
   OwnerForm := TForm(QReport.Parent);

   QReport.DataSet := Query;
   ibfFieldCaption := '';

   for i := 0 to OwnerForm.ComponentCount - 1 do
   begin
      if OwnerForm.Components[i].ClassType = TQRDBText then
      begin
         TQRDBText(OwnerForm.Components[i]).DataSet := Query;

         iFieldName := OwnerForm.Components[i].Name;

         iField := dm.Query1.FindField(iFieldName);

         if IField <> nil then
         begin
            TQRDBText(OwnerForm.Components[i]).DataField := iField.FieldName;

            iFieldCaption := Trim(TQRDBText(OwnerForm.Components[i]).Hint);

            if SameText(iFieldCaption, EmptyStr) then
               iFieldCaption := iField.FieldName;

            if ibfFieldCaption <> iFieldCaption then
            begin
              iField.DisplayLabel := iFieldCaption;
              ibfFieldCaption := iFieldCaption;
            end;
         end;
      end;
   end;
end;

function IsNullToDef(i_data, i_default: string): string;
begin
     i_data := Trim(i_data);
     if i_data = '' then
        Result := i_default
     else
         Result := i_data;
end;

end.
