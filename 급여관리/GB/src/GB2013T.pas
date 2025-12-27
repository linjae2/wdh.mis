unit GB2013T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,comobj, ActiveX,
  DB, ADODB, AdvObj;

type
  TGB2013S = class(TForm)
    GroupBox1: TGroupBox;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    DTPJ1: TDateTimePicker;
    Label3: TLabel;
    ed_ID: TEdit;
    StringGrid11: TAdvColumnGrid;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    AQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bt_closeClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2013S: TGB2013S;

implementation
uses mUtils,   comfunc,   GBDMT,   GASPLHT;

{$R *.dfm}

procedure TGB2013S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2013S := nil;
   Action := caFree;
end;

procedure TGB2013S.FormShow(Sender: TObject);
var
last_day :string;
begin
 GBDMS.CDSet_Sysdate.Active := True;
 DTPJ1.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
 GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB2013S.bt_closeClick(Sender: TObject);
begin
 close;
end;

procedure TGB2013S.bt_excelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
   i_fromdate,i_todate :string ;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
    i_fromdate := formatdatetime('yyyy/mm/dd', DTPJ1.Date)  ;

      sGrid := StringGrid11 ;

     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

           xlsheet.Name :=  i_fromdate +' 급여이체' ;

        xl.Visible := True;

        xlsheet.Cells[1, 3]:= '[서울특별시립장애인치과병원 입금의뢰서]';

        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
                if (jj=4)  then
               xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii] ;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
       // xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;
end;

procedure TGB2013S.bt_searchClick(Sender: TObject);
var
v_date :String;
k ,money : integer;
begin
   v_date  :=  DateToStr2(DTPJ1.Date) ;

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);

   StringGrid11.Cells[0,0] :='No.'      ;
   StringGrid11.Cells[1,0] :='이   름'  ;
   StringGrid11.Cells[2,0] :='은행명'   ;
   StringGrid11.Cells[3,0] :='계좌번호' ;
   StringGrid11.Cells[4,0] :=copy(v_date,5,2)+'월 급여 '    ;
   StringGrid11.Cells[5,0] :='종료일'   ;

    With AQuery Do Begin
    Close;
    SQL.Clear;
    SQl.Add('select b.NM                               ');
    SQl.Add('      ,isnull(c.KOR_NM,'''') KOR_NM       ');
    SQl.Add('      ,isnull(b.PY_BOOK_1,'''') PY_BOOK_1 ');
    SQl.Add('      ,a.NETINCOM                         ');
    SQl.Add('from GBMOSALT  a , GBSALBCT b             ');
    SQl.Add('    ,GBCCODET  c                          ');
    SQl.Add('where a.ID         =b.ID                  ');
    SQl.Add('and   c.LARGRP_CD = ''C''                 ');
    SQl.Add('and   b.PY_BNK_CD1 =c.SMAGRP_CD           ');
    SQl.Add('and   a.PY_DT      ='''+ v_date +'''      ');
    SQl.Add('and   isnull(a.NETINCOM,0) > 0            ');

    if trim(ed_ID.Text) <> '' then
     begin
     SQl.Add('    AND ((a.ID ='''+trim(ed_ID.Text)+''') OR   (a.NM ='''+trim(ed_ID.Text)+''') )  ');
     end;

    SQl.Add('order by  b.COST_UNT_CD,b.JOBTYPE_CD      ');

   // AQuery.SQL.SaveToFile('C:\GBSALBCT.TXT');
    Open;
    first;

     if AQuery.RecordCount <= 0 then
        StringGrid11.RowCount := 2
     else
        StringGrid11.RowCount :=  1;

    k:=1; money :=0;
     If AQuery.RecordCount > 0 Then
     Repeat
        StringGrid11.RowCount:=StringGrid11.RowCount + 1;
        StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(k)          ;
        StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').Value;
        StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('KOR_NM').Value;
        StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('PY_BOOK_1').Value;
        StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := FormatFloat('#,#0', AQuery.FieldByName('NETINCOM').Value);
        money :=money + AQuery.FieldByName('NETINCOM').Value ;
        Inc(k);
        AQuery.Next;
      Until AQuery.Eof;
   End;
      AQuery.Close;
      AQuery.Free;

   StringGrid11.RowCount :=StringGrid11.RowCount+1  ;
   StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := '총액';
   StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := FormatFloat('#,#0', money);

   StringGrid11.RowCount :=StringGrid11.RowCount+1  ;
   StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := '서울특별시립장애인치과병원장';

end;

procedure TGB2013S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bt_searchClick(sender);
  end;
end;

end.
