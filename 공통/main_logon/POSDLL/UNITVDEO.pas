unit UNITVDEO;

interface

uses
  Windows,  Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs,  ComCtrls, StdCtrls, Buttons, Grids,    ExtCtrls, Mask,
  {ODET3020,} WinTypes, WinProcs, MPlayer, IniFiles, Quickrpt;

type
  TVideoPanel = class(TPanel)
    MP: TMediaPlayer;
    constructor Create(AOwner: TWinControl; Media: TMediaPlayer);
    procedure Open;
    end;

//#####################################################################
//1.한줄 삭제후 저장않함
procedure DELETE(Sender: TObject;Row:Integer);     
//2.한줄만 빈상태로 바꾼다.
procedure Clear_One(Sender: TObject;Row:Integer);  
//3.새로운 라인을 추가한다.
function  New_Record(Sender: TStringGrid):Integer; 
//4.전체를 지운다.
procedure Clear_Record(Sender:TStringGrid);        
//5.한줄을 없애고 내용을 저장
procedure Cut_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//6.한줄의 내용을 저장 
procedure Copy_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//7.저장된 내용을 화면에 뿌린다.
procedure Paste_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//9.엔테라 오류를 확인한다.
function RPC_ERROR(rpc_name:string;rows:Integer): Boolean;
//10.StringGrid의 제목을 Setting한다.
procedure ALLDrawCell(Sender:TObject;Col,Row:Integer;
Rect:TRect;State:TGridDrawState);
//11.빈공간을 0으로 채운다.
function  MakeZeroStr(temp_int:integer;len:integer):string;
//12.stringgrid에 맨 끝에 추가//97.09.23 cka
procedure Append_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
//14.Entera용 String으로 만든다.
function  MakeEnteraStr(temp_str:string):string;
//15.Delphi용 String으로 만든다.
function  MakeDelphiStr( S: string):string;
//16.MessageBox를 보인다.
function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
//17.RPC ERROR를 CHECK한다.
function IsError(rv:longint) : Boolean;

//#####################################################################
//18.ComboBox에서 입력된 값을 CHECK한다.
function ComboBoxExit(Sender: TObject) :Integer;
//19.숫자만 입력받는 Edit Contirol 에서 입력된 값을 CHECK한다.
procedure NumberKeyPress(Sender: TObject; var Key: Char);
//20.
function PADDING(Source:String; tot_cnt:Integer; Padding_Char, Direction :Char) :String;
//21.생년월일로 나이 계산하는 함수 
function Calc_Age(i_birthdate:String):String;
//22.레포트를 출력한다.
procedure QPRT_FUNC(Sender: TQuickREP);
//##############################################################################
function  Is_Null_Record(Sender: TObject;Row:Integer):Boolean;external 'SOSDLL';
//##############################################################################

var res : Longint;
    rv : integer;
    msg: array[0..200] of char;

implementation

uses POSUMAIN;

constructor TVideoPanel.Create(AOwner: TWinControl; Media: TMediaPlayer);
begin
  {Create standard TPanel}
  inherited Create(AOwner);
  {Set the parent}
  Parent := AOwner;
  {Save a reference to the MediaPlayer component}
  MP := Media;
  {Make sure no OnClick method is assigned}
  MP.OnClick := nil;
  {No need to display yet}
  Visible := False;
end;

procedure TVideoPanel.Open;
var
  fw, fh, fl, ft, pw, ph, pl: integer;
begin
  MP.DeviceType := dtAutoSelect;
  {Call the MediaPlayer Open method}
  try
    MP.Open;
  except
    messagedlg('Could not open the video file', mtwarning, [mbok], 0);
    exit;
  end;
  {Assign ourself as the video display window}
  MP.Display := Self;
  {Adjust display position to allow bevel to show,
   and request default video size be set.}
  MP.DisplayRect := Rect(2, 2, 0, 0);
  {Adjust panel size to accommodate video size}
  pw := MP.DisplayRect.Right + 4;
  ph := MP.DisplayRect.Bottom + 4;
  {If width less then MediaPlayer component then center under it}
  if pw < MP.Width then pl := MP.Left + (MP.Width - pw) div 2
  {Otherwise align with left edge of MediaPlayer component}
  else pl := MP.Left;
  {Resize form to accommodate sized panel}
  fw := pw + pl * 2;
  fh := MP.Top + MP.Height + ph + 30;
  ft := (Screen.Height - fh) div 2;
  fl := (Screen.Width - fw) div 2;
  {Assign calculated values to the form and panel}
  Parent.ClientWidth := fw;
  Parent.ClientHeight := fh;
  Parent.SetBounds(fl, ft, Parent.Width, Parent.Height);
  Self.SetBounds(pl, MP.Top + MP.Height + 20, pw, ph);
  {now display it - ready for video}
  Visible := True;
end;

//1.한줄 삭제후 저장않함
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

//2.한줄만 빈상태로 바꾼다.
procedure Clear_One(Sender: TObject;Row:Integer);
var col : integer;
begin
     for col := 0 to TStringGrid(Sender).ColCount -1 do
         TStringGrid(Sender).Cells[col,Row] := '';
end;

//3.새로운 라인을 추가한다.
function New_Record(Sender: TStringGrid) :integer;
var Selected_Row, Shift_Row,j:Integer;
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

//4.전체를 지운다.
procedure Clear_Record(Sender: TStringGrid);
var u_col,u_row:Integer;
begin
     for u_row  := 1 to Sender.RowCount-1 do
         for u_col := 0 to Sender.ColCount-1  do
             Sender.Cells[u_col,u_Row] := '';
end;

//5.한줄을 없애고 내용을 저장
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

//6.한줄의 내용을 저장
procedure Copy_Record(Sender:TStringGrid;var TEMP_REC:TStringList);
var Selected_Row,j:Integer;
begin
     Selected_Row := Sender.Row;

     if Selected_Row = 0 then exit;

     TEMP_REC.Clear;

     for j := 0 to TStringGrid(Sender).ColCount-1 do
         TEMP_REC.Add( Sender.Cells[j,Selected_Row] );
end;

//7.저장된 내용을 화면에 뿌린다.
procedure Paste_Record(Sender:TStringGrid ; var TEMP_REC:TStringList);
var  Shift_Row,count,i,k,p:integer;
var  Selected_RowNo,Selected_RowCt,Selected_ColCt :integer;
begin
     //copy된 값이 있는지 확인한다.
     if TEMP_REC.count = 0 then exit;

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


//9.엔테라 오류를 확인한다.
function RPC_ERROR(rpc_name:string; rows:Integer): Boolean;
var  msg :array [0..100] of char;
begin
  Result := False;
     {
     If (dce_error(msg) <> 0 )then begin
           MessageDlg('RPC ERROR('+rpc_name+')!! : '+msg, mtInformation,
                  [mbOk], 0);
           exit;
        end;
     }

     if rows < 0 then begin
       Application.MessageBox(PChar('sql_error = ' + inttostr(res) + chr(13) + msg_error{s_errmsg}),
                   PChar('DB ERROR: ' + rpc_name), MB_OK+MB_ICONERROR);

       {
       MessageDlg('DataBase Error('+rpc_name+') !!: '+IntToStr(rows), mtInformation,
                  [mbOk], 0);
       }
       Result := True;
       exit;
     end;
end;


//10.StringGrid의 제목을 Setting한다.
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


//11.빈공간을 0으로 채운다.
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


//12.저장된 내용을 화면에 뿌린다.
procedure Append_Record(Sender:TStringGrid ; var TEMP_REC:TStringList);
var  i:integer;
begin
     //copy된 값이 있는지 확인한다.
     if TEMP_REC.count = 0 then exit;

     //전체 Row수를 한개 늘린다.
     if not Is_Null_Record(Sender,TStringGrid(Sender).RowCount-1 ) then
        TStringGrid(Sender).RowCount := TStringGrid(Sender).RowCount + 1 ;

     TStringGrid(Sender).Row := TStringGrid(Sender).RowCount-1;

     // ** One Record Paste ** //
     for i := 0 to TStringGrid(Sender).ColCount-1 do
     begin
         TStringGrid(Sender).Cells[i,(TStringGrid(Sender).Row)] := TEMP_REC[i];
     end;

end;


//14.Entera용 String으로 만든다.
function  MakeEnteraStr(temp_str:string):string;
var i,k : longint;
begin
    k := length(temp_str);
    
    if k > 0 then 
    begin
        for i := 0 to k do 
        if temp_str[i] = #39  then temp_str[i] := #129;
    end;
    
    result := temp_str;
end;


//15.Delphi용 String으로 만든다.
function  MakeDelphiStr( S: string):string;
var
  i,k : longint;
  temp_str: String;
begin
    temp_str := S;
    
    k := length(temp_str);
    
    if k > 0 then 
    begin
        for i := 0 to k do 
        if temp_str[i] = #129 then temp_str[i] := #39;
    end;
         
    result := temp_str;
end;


//16.MessageBox를 보인다.
function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
var  i_text,i_caption : Array[0..100] of char;
begin
    strpcopy(i_text,Text);
    strpcopy(i_caption,Caption);
    result := Application.MessageBox(i_text,i_caption,Flags);
end;


//17.RPC ERROR를 CHECK한다.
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
   }

   if rv < 0 then
   begin
      Screen.Cursor := crDefault;
      MyMessageBox('sql_error = ' + inttostr(res),'DB ERROR',mb_OK);
      result := True;
      exit;
   end;

   result := False;
end;

//18.ComboBox에서 입력된 값을 CHECK한다.
function ComboBoxExit(Sender: TObject) :Integer;
begin
     result := TComboBox(Sender).Items.IndexOf(TComboBox(Sender).Text);
     if (TComboBox(Sender).Items.IndexOf(TComboBox(Sender).Text) = -1 ) then
         TComboBox(Sender).Text := '';
end;

//19.숫자만 입력받는 Edit Contirol 에서 입력된 값을 CHECK한다.
procedure NumberKeyPress(Sender: TObject; var Key: Char);
begin
     if not ( (Key in ['0'..'9']) or
              (Key = Char(VK_BACK)) or 
              (Key = Char(VK_DELETE)) ) then
        Key := #0;
end;
                             
//20.출력할 때 일정 길이의 String 만들어 쓰지, 뭐!
function PADDING(Source:String; tot_cnt:Integer; Padding_Char, Direction :Char) :String;
var str_len,loop_cnt, i:Integer;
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

//21.생년월일로 나이 계산하는 함수
function Calc_Age(i_birthdate:String):String;
var Year,Month,rows :Integer;
var now_date: string;
begin
     now_date := FormatDateTime('yyyymmddhh:mm:ss',Now);
     Year := StrToInt(Copy(now_date,1,4)) -
             StrToInt(Copy(i_birthdate,1,4));

     If ( StrToInt(Copy(i_birthdate,5,2)) <= StrToInt(Copy(now_date,5,2)) ) Then
          Month:= StrToInt(Copy(now_date,5,2)) -
                  StrToInt(Copy(i_birthdate,5,2))
     else  begin
          Year := Year -1;
          Month := StrToInt(Copy(now_date,5,2)) -
                  StrToInt(Copy(i_birthdate,5,2)) +12;
     end;
     
     If Year < 10 Then
        Result := ' '+ IntToStr(Year) +'년'
     else
        Result := IntToStr(Year) +'년';

     If Month < 10 Then
        Result := Result+' '+IntToStr(Month) +'개월'
     else
        Result := Result+IntToStr(Month) +'개월'
end;


//22.레포트를 출력한다.
procedure QPRT_FUNC(Sender: TQuickREP);
{
var Sections, ts_see : TstringList;
    Ini : TIniFile;
}
begin
  with TIniFile.Create('..\cfg\ocs.ini') do begin
    try
      if AnsiUpperCase(ReadString('PRINT', 'PREVIEW', 'YES')) = 'YES' then
        Sender.Preview()
      else
        Sender.Print();
    finally
      Free;
    end;
  end;
{
    //Buffer의 방을 잡는다.
    Sections := TStringList.Create;
    ts_see   := TstringList.Create;
    //Initial File을 읽어온다.
    Ini      := TIniFile.Create('..\cfg\ocs.ini');
    Sections.LoadFromFile('..\cfg\ocs.ini');
    Ini.ReadSectionValues ('PRINT',ts_see);
    Screen.Cursor := CrDefault;
    Sender.Preview;
    Sections.Free;
    ts_see.Free;
    Ini.Free;
    Sender.Free;
}
end;


end.
