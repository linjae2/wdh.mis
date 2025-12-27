unit MCC110T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, ComCtrls;

type
  TMCC110S1 = class(TForm)
    sgd_Field: TStringGrid;
    panel1: TPanel;
    StatusBar1: TStatusBar;
    bbt_Choice: TBitBtn;
    bbt_Exit: TBitBtn;
    procedure sgd_FieldDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ChoiceClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sgd_FieldMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure sgd_FieldMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure sgd_FieldKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    f_sSort : String;
  public
    { Public declarations }
    p_sGubun, p_sCode : String;
  end;

var
   MCC110S1: TMCC110S1;

implementation

uses odet3020, MCC001T1, mcc_d_sel_c;

{$R *.DFM}

procedure TMCC110S1.sgd_FieldDblClick(Sender: TObject);
begin
   if (sgd_Field.Cursor = crDefault) and (bbt_Choice.Enabled) then
      bbt_Choice.Click;
end;

procedure TMCC110S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
	Action := caFree;
end;

procedure TMCC110S1.FormShow(Sender: TObject);
var
	rc       : LongInt;
   i        : Integer;
   vTitle   ,          // 코드분류명
   vCode    ,          // 코드
   vCodName ,          // 코드명
   vEtc     : Variant; // 비고
begin
   bbt_Choice.Enabled := False;

   //공통코드 조회
   if p_sGubun = 'A' then
      begin
      with sgd_Field do
         begin
         Cells[0,0] := AlignedText(Font.Handle, 'Code' , ColWidths[0], taCenter);
         Cells[1,0] := AlignedText(Font.Handle, '명 칭', ColWidths[1], taCenter);
         end;

      // Server mcc_d_sel
      rc := mcc_select_refcode(
      			p_sCode  ,   // 공통코드분류
         		''       ,   // 공통코드
               vTitle   ,   // 코드분류명
               vCode    ,   // 코드
               vCodName ,   // 코드명
               vEtc     );  // 비고

      if RpcCallNoError(Sel, rc, 'mcc_d_sel : mcc_select_refcode') = False then Exit;

      Caption :=  Trim(vTitle[0]);

      with sgd_Field do
         begin
         RowCount := rc+1;
         for i := 0 to rc-1 do
            begin
            Cells[0,i+1] := AlignedText(Font.Handle, Trim(vCode[i]), ColWidths[0], taCenter);
            Cells[1,i+1] := ' ' + Trim(vCodName[i]);
            end;
         end;

      StatusBar1.SimpleText := '총 '+ IntToStr(rc) + '건 입니다.'
      end;

   bbt_Choice.Enabled := True;
end;

procedure TMCC110S1.bbt_ChoiceClick(Sender: TObject);
begin
	with sgd_Field do
   	begin
      i_f1 := Trim(Cells[0,Row]);
      i_f2 := Trim(Cells[1,Row]);
      end;
end;

procedure TMCC110S1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   FunctionKey(Key, MCC110S1);
end;

procedure TMCC110S1.sgd_FieldMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
   GridCoord:TGridCoord;
begin
   if Trim(sgd_Field.Cells[0,1]) = '' then Exit;

   with sgd_Field do
       begin
       GridCoord:= MouseCoord(X, Y);
       if GridCoord.Y = 0 then
          if f_sSort = 'Desc' then
             begin
             QuickSortGrid(sgd_Field, 1, RowCount-1, GridCoord.X, True);
             f_sSort := '';
             end
          else
             begin
             QuickSortGrid(sgd_Field, 1, RowCount-1, GridCoord.X, False);
             f_sSort := 'Desc';
             end;
       end;
end;

procedure TMCC110S1.sgd_FieldMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
   GridCoord:TGridCoord;
begin
   with sgd_Field do
      begin
      if Trim(Cells[0,1]) = '' then
         Cursor:= crDefault
      else
         begin
         GridCoord:= MouseCoord(X, Y);
         if GridCoord.Y = 0 then
            Cursor:= crHandPoint
         else
            Cursor:= crDefault;
         end;
      end;
end;

procedure TMCC110S1.sgd_FieldKeyPress(Sender: TObject; var Key: Char);
begin
	if Key = #13 then sgd_FieldDblClick(Sender);
end;

end.
