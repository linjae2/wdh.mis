unit SMRUCOMM;


interface
//uses SysUtils,Windows,Messages,Grids,Graphics,ODET3020, Dialogs, Forms,
//     StdCtrls, Controls,Mask,Classes,Controls,ComCtrls,StdCtrls,
//     Buttons,Grids,ExtCtrls,Mask;

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, Grids, ExtCtrls, Mask;
     

//#####################################################################
//#####################################################################
// 'YYYYMMDD'로 된 두날짜간 날짜 차이를 총일수로
function FromToDATE(Fdate,Tdate:String):String;
function FromToDays(Fdate,Tdate:String):Integer;
//JULIAN DAY를 구한다.
function Julian_Day(i_Date :string): Integer;
//윤년여부
function kclsLeapYear(nYear:Integer):Boolean;
//월별일수
function kcMonthDays(nMonth,nYear :Integer):Integer;
//Grid의 화면상태를 중앙으로 정렬한다.
procedure ALLDrawCell(Sender: TObject; Col, Row: Integer;
Rect: TRect; State: TGridDrawState);
//엔테라 오류를 확인한다.
//procedure RPC_ERROR(rpc_name:string;rows:Integer);
//빈 레코드를 확인한다.
function  Is_Null_Record(Sender: TObject;Row:Integer):Boolean;
//폰트를 지정된 상태로 바꾼다.
procedure Font_Set(Sender:TObject);
//한줄 삭제후 저장않함
procedure DELETE(Sender: TObject;Row:Integer);     
//한줄만 빈상태로 바꾼다.
procedure Clear_One(Sender: TObject;Row:Integer);  
//새로운 라인을 추가한다.
function  New_Record(Sender: TStringGrid):Integer; 
//전체를 지운다.
procedure Clear_Record(Sender:TStringGrid);        
//한줄을 없애고 내용을 저장
procedure Cut_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//한줄의 내용을 저장 
procedure Copy_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//저장된 내용을 화면에 뿌린다.
procedure Paste_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//원하는 String길이로 앞에 0를 채운다.
function  MakeZeroStr(temp_int:integer;kkk:integer):string;
//ComboBox에서 입력된 값을 CHECK한다.
function ComboBoxExit(Sender: TObject) :Integer;

implementation
uses SMRUMAIN;

// string('yyyymmdd')으로 된 두 날짜간 날짜 차이를 총일수로
function FromToDATE(Fdate,Tdate:String):String;
begin
     Result := FloatToStr( StrToDate(Copy(Tdate,1,4)+'-'+
                                     Copy(Tdate,5,2)+'-'+
                                     Copy(Tdate,7,2)) -
                           StrToDate(Copy(Fdate,1,4)+'-'+
                                     Copy(Fdate,5,2)+'-'+
                                     Copy(Fdate,7,2)));
end;


function FromToDays(Fdate,Tdate:String):Integer;
var  i,diff :integer;
begin
     diff := 0;
     diff := Julian_Day(Tdate) -Julian_Day(Fdate);
     If (StrToInt(Copy(Tdate,1,4)) > StrToInt(Copy(Fdate,1,4)) ) Then begin
        For i := StrToInt(Copy(Fdate,1,4)) To StrToInt(Copy(Tdate,1,4)) -1 do
            diff :=  diff + Julian_Day(IntToStr(i)+'1231');
     end;
     Result := diff;
end;


function Julian_Day(i_Date :string): Integer;
var Days ,i:Integer;
begin
     Days := 0;
     for  i := 1  to  StrToInt(Copy(i_Date,5,2))-1 do
          Days := Days + kcMonthDays(i,StrToInt(Copy(i_Date,1,4)) ) ;
     Days := Days + StrToInt(Copy(i_Date,7,2));
     result := Days;
end;


//윤년 여부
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

{
procedure RPC_ERROR(rpc_name:string; rows:Integer);
var  msg :array [0..100] of char;
begin
     If (dce_error(msg) <> 0 )then begin
           MessageDlg('RPC ERROR('+rpc_name+')!! : '+msg, mtInformation,
                  [mbOk], 0);
           exit;
     end;

     if rows < 0 then begin
       MessageDlg('DataBase Error('+rpc_name+') !!: '+IntToStr(rows), mtInformation,
                  [mbOk], 0);
       exit;
     end;
end;
}

procedure Clear_One(Sender: TObject;Row:Integer);
var col : integer;
begin
     for col := 0 to TStringGrid(Sender).ColCount -1 do
         TStringGrid(Sender).Cells[col,Row] := '';
end;

procedure DELETE(Sender: TObject;Row:Integer);
var MV_Row,col:Integer;
begin
     If (TStringGrid(Sender).RowCount-1) =  TStringGrid(Sender).FixedRows  then begin
        Clear_One(Sender,Row);
        TStringGrid(Sender).Tag := 0;
        Exit;
     end
     else begin


          // *** One Row Up  :Delete *** //
          for MV_Row  := TStringGrid(Sender).Row to TStringGrid(Sender).RowCount-1 do
          begin
               for col := 0 to TStringGrid(Sender).ColCount-1  do
                   TStringGrid(Sender).Cells[col,MV_Row] := TStringGrid(Sender).Cells[col,MV_Row+1];
          end;
          TStringGrid(Sender).RowCount := TStringGrid(Sender).RowCount - 1;
          
     end;
end;

function Is_Null_Record(Sender: TObject;Row:Integer):Boolean;
var col : integer;
    Is_Null:Boolean;
begin
     Is_Null := True ;
     for col := 0 to TStringGrid(Sender).ColCount -1 do
         If TStringGrid(Sender).Cells[col,Row] <> '' then
             Is_Null := False ;
     result := Is_Null;
end;

procedure Font_Set(Sender:TObject); //Form Show시 호출되어 지정된 font style 적용
var i :Integer;
begin
     for i := 0 to TForm(Sender).ComponentCount-1 do
     begin
          if (TForm(Sender).Components[i] is TEdit) then   //Forms, StdCtrls
             TEdit(TForm(Sender).Components[i]).Font := SMRFMAIN.FontDialog1.Font

          else if (TForm(Sender).Components[i] is TMaskEdit) then //Mask
             TMaskEdit(TForm(Sender).Components[i]).Font := SMRFMAIN.FontDialog1.Font

          else if (TForm(Sender).Components[i] is TStringGrid) then
             TStringGrid(TForm(Sender).Components[i]).Font := SMRFMAIN.FontDialog1.Font

          else if (TForm(Sender).Components[i] is TComboBox) then
             TComboBox(TForm(Sender).Components[i]).Font := SMRFMAIN.FontDialog1.Font;
     end;

end;

procedure Clear_Record(Sender: TStringGrid);
var u_Rectangle:TRect;
    u_col,u_row:Integer;
begin

     for u_row  := 1 to Sender.RowCount do
         for u_col := 0 to Sender.ColCount-1  do
             Sender.Cells[u_col,u_Row] := '';
end;


function New_Record(Sender: TStringGrid) :integer;
var Selected_Row, Shift_Row,i,j:Integer;
begin
     Selected_Row := Sender.Row;

     //전체 record를 한개 늘린다.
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


procedure Paste_Record(Sender:TStringGrid ; var TEMP_REC:TStringList);
var  Shift_Row,count,i,k,p:integer;
var  Selected_RowNo,Selected_RowCt,Selected_ColCt :integer;

begin
     //copy된 값이 있는지 확인한다.
     if TEMP_REC.count = 0 then exit;
     //ShowMessage(IntToStr(TEMP_REC.count));

     //전체 Row수를 한개 늘린다.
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
     //값이 존재하면서 맨위가 NULL값일때 NULL RECORD 제거
     //1.NULL이 아닌 위치를 찾는다.
     k := 0;
     for i := 1 to Selected_RowCt - 1 do
     begin
         k := k+1;
         if TStringGrid(Sender).Cells[0,i] <> '' then  break;
     end;

     //2.for의 갯수를 구한다.
     count := Sender.RowCount - k;

     //3.맨위부터 채워넣는다.
     for p := 1  to count do
     begin
         for i := 0 to TStringGrid(Sender).ColCount-1 do
             TStringGrid(Sender).Cells[i,p] := TStringGrid(Sender).Cells[i,k];
             k := k+1;
     end;

     //4.최종RowCount를 정한다.
     TStringGrid(Sender).RowCount := count + 1;
     /////////////////////////////////////////////////////////////////////


     end;


procedure Copy_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
var Selected_Row,i,j:Integer;
begin
     Selected_Row := Sender.Row;
     
     if Selected_Row = 0 then exit;

     TEMP_REC.Clear;

     //ShowMessage(IntToStr(TStringGrid(Sender).ColCount));
     
     for j := 0 to TStringGrid(Sender).ColCount-1 do
         TEMP_REC.Add( Sender.Cells[j,Selected_Row] );
end;


procedure Cut_Record(Sender: TStringGrid;var TEMP_REC:TStringList);
var Selected_Row_Count,Selected_Row,Shift_Row,i,j:Integer;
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


function  MakeZeroStr(temp_int:integer;kkk:integer):string;
var i,k : integer;
    temp :string;
begin
    temp := '';
    k := length(IntToStr(temp_int));
    for i:=0 to kkk-k-1 do 
        temp := temp + '0';
    temp := temp + IntToStr(temp_int);
    result := temp;
end;

//ComboBox에서 입력된 값을 CHECK한다.
function ComboBoxExit(Sender: TObject) :Integer;
begin
     result := TComboBox(Sender).Items.IndexOf(TComboBox(Sender).Text);
     if (TComboBox(Sender).Items.IndexOf(TComboBox(Sender).Text) = -1 ) then
         TComboBox(Sender).Text := '';
end;

end.
