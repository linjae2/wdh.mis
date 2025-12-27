unit GBG2100T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, Buttons, Grids, BaseGrid, AdvGrid,
  SERPCOMM, DB, ADODB, ComObj, Gauges, DBTables, CheckLst;

type
  TGBG2100S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    lb_Id: TLabel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_clear: TBitBtn;
    BitBtn1: TBitBtn;
    AdvStringGrid1: TAdvStringGrid;
    ADOQuery1: TADOQuery;
    OpenDialog1: TOpenDialog;
    LBSheet: TListBox;
    Gauge1: TGauge;
    ADOTable1: TADOTable;
    Field_StringList: TCheckListBox;
    FieldType_List: TListBox;
    lstIndex: TListBox;
    Memo1: TMemo;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure AdvStringGrid1GetAlignment(Sender: TObject; ARow,
      ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
  private
    { Private declarations }
    procedure ClearStringGride;
    procedure StringGrid_Title_Setting;
    procedure FNExcelToStrGrid(sFileName: String; svGrid: TAdvStringGrid);
    procedure bbtInsertData;
    procedure getTableColumnInfo;
  public
    { Public declarations }
  end;

var
  GBG2100S: TGBG2100S;

implementation

uses mutils, GBDMT;

{$R *.dfm}

procedure TGBG2100S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;


procedure TGBG2100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GBG2100S := nil;
  Action := caFree;
end;

procedure TGBG2100S.ClearStringGride;
var
  i,j : Integer;
begin

  AdvStringGrid1.ColCount := 13;
  AdvStringGrid1.RowCount := 5;
  For i := 0 to AdvStringGrid1.ColCount - 1 do
  begin
    For j := 0 to AdvStringGrid1.RowCount - 1 do
    begin
      AdvStringGrid1.Cells[i,j] := '';
    end;
  end;
end;



procedure TGBG2100S.StringGrid_Title_Setting;
var
  i : Integer;
begin

  AdvStringGrid1.FixedRows := 1;
  //AdvStringGrid1.FixedCols := 1;
  AdvStringGrid1.Cells[ 0, 0] := '개인번호';
  AdvStringGrid1.Cells[ 1, 0] := '이    름';
  AdvStringGrid1.Cells[ 2, 0] := '주민번호';
  AdvStringGrid1.Cells[ 3, 0] := '의료보험번호';
  AdvStringGrid1.Cells[ 4, 0] := '직종코드';
  AdvStringGrid1.Cells[ 5, 0] := '부서코드';
  AdvStringGrid1.Cells[ 6, 0] := '근무지코드';
  AdvStringGrid1.Cells[ 7, 0] := '입사일자';
  AdvStringGrid1.Cells[ 8, 0] := '퇴직일자';
  AdvStringGrid1.Cells[ 9, 0] := '등록일자';
  AdvStringGrid1.Cells[10, 0] := '작성자';
  AdvStringGrid1.Cells[11, 0] := '직급코드';
  AdvStringGrid1.Cells[12, 0] := '작성일자';
  //AdvStringGrid1.Cells[13, 0] := '개인번호';
  For i := 0 to AdvStringGrid1.ColCount - 1 do
  begin
    AutoSizeGridColumnSync(AdvStringGrid1,i);
  end;
end;

procedure TGBG2100S.FormShow(Sender: TObject);
begin
  ClearStringGride;
  StringGrid_Title_Setting;
end;

procedure TGBG2100S.bbt_clearClick(Sender: TObject);
begin
  ClearStringGride;
  StringGrid_Title_Setting;
  exit;
  if OpenDialog1.Execute then
  begin
    AdvStringGrid1.LoadFromCSV(OpenDialog1.FileName);
  end;

end;

procedure TGBG2100S.AdvStringGrid1GetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ARow = 0 then
      HAlign :=  taCenter;
end;


procedure TGBG2100S.BitBtn1Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
  begin
    //FNExcelToStrGrid(OpenDialog1.FileName,AdvStringGrid1);
    AdvStringGrid1.LoadFromCSV(OpenDialog1.FileName);
    //StringGrid_Title_Setting;
  end;
end;




procedure TGBG2100S.FNExcelToStrGrid(sFileName: String; svGrid: TAdvStringGrid);
const
  Cols = 10;
  Rows = 20;
var
  XL, WorkBK, worksheet: Variant;
  idx, jdx, XLRows, XLCols: Integer;
begin
  try
    //엑셀을 실행
    XL := CreateOLEObject('Excel.Application');
  except
    ShowMessage('Excel이 설치되어 있지 않습니다!!!');
    Exit;
  end;
  XL.Visible := false;
  XL.WorkBooks.Open(sFileName);
  WorkBK := XL.WorkBooks.item[1]; //워크 쉬트 설정
  XLRows := XL.ActiveSheet.UsedRange.Rows.Count;     // 총 Rows 수 구하기.
  XLCols := XL.ActiveSheet.UsedRange.Columns.Count;  // 총 Columns 수 구하기.

  showmessage(inttostr(XLRows));
  Gauge1.MaxValue := XLRows * XLCols;
  Gauge1.MinValue := 0;
  Gauge1.Progress := 0;
  LBSheet.Items.Clear;

  // 워크시트의 시트의 갯수에 따른 쉬트명 얻어오기
  For idx := 1 to WorkBK.WorkSheets.Count do
  Begin
    WorkSheet := WorkBK.WorkSheets.Item[idx];
    LBSheet.Items.Add(WorkSheet.Name);
    //ShowMessage(WorkSheet.Name);
  End;
  // 워크시트의 시트의 갯수에 따른 쉬트명 얻어오기

  // 선택된 쉬트....
  WorkSheet := WorkBK.WorkSheets.Item[LBSheet.Items.Strings[0]];

  ClearStringGride;
  StringGrid_Title_Setting;

  For idx := 1 to XLRows  do
  begin
    svGrid.RowCount := idx;
    //if idx = 100 then exit;
    For jdx := 1 to XLCols do
    begin
      svGrid.Cells[jdx, idx] := WorkSheet.Cells[idx + 1, jdx];
      Gauge1.Progress := Gauge1.Progress + jdx;
    end;
    Gauge1.Progress := Gauge1.Progress + idx;
  end;
  XL.WorkBooks.Close;
  XL.quit;
  XL := unassigned;
  XL.Free;
end;


//Panel1.Height := 70;
//Panel1.Height := 45;
procedure TGBG2100S.bbt_saveClick(Sender: TObject);
var
     i,aCol,aRow,j, aIndex : integer;
     s_TableName,FileToFind,sFileName,index_String,Lockup_string : String;
     Chekc_Bool : Boolean;
begin
     aIndex := 0;
     s_TableName := '';

     if Not(ADOTable1.Active) then
     begin
        getTableColumnInfo;
     end;
     Try
         Gauge1.MinValue := 0;
         Gauge1.MaxValue := AdvStringGrid1.RowCount;
         ADOQuery1.Close;
         ADOQuery1.SQL.Clear ;
         ADOQuery1.SQL.Add( ' delete  from GAINSAMT_OTHER '  );
         ADOQuery1.SQL.Add( ' WHERE GUBN = ''SNU'' ');
         ADOQuery1.ExecSQL;

         for aRow := 1 to  AdvStringGrid1.RowCount - 1 do
         begin
              AdvStringGrid1.Row    := aRow;
              AdvStringGrid1.TopRow := aRow;
              Try
                 bbtInsertData;
              Except
                   on E: Exception  do
                   begin
                        //Break;
                   end;
              end;
              Gauge1.Progress := aRow;
         end;
         Gauge1.Progress := 0;
         Gauge1.Repaint;
     Except
          on E: Exception  do begin
               //Table1.Close;
               //Exit;
          end;
     end;
     Showmessage('완료...');
end;



procedure TGBG2100S.bbtInsertData;
var
   liInx : Integer;
   aCol  : Integer;
   sFieldName, sFieldType, sValue, sComma : String;
begin
   ADOQuery1.SQL.Clear ;
   ADOQuery1.SQL.Add( ' insert into ' + ADOTable1.TableName  );
   ADOQuery1.SQL.Add( ' (                      ');
   for liInx := 0 to Field_StringList.Items.Count-1 do
   begin
      sFieldName := Field_StringList.Items.Strings[liInx] ;
      sComma := ' ,';
      if liInx = (Field_StringList.Items.Count-1) then
         sComma := ') ';
      ADOQuery1.SQL.Add(  sFieldName + sComma );
   end;
   ADOQuery1.SQL.Add( ' values (                      ');


   for liInx := 0 to Field_StringList.Items.Count - 1 do
   begin
         if liInx = 1 then
         begin
          ADOQuery1.SQL.Add('rtrim(''SNU''),');
         end
         else
         begin
             sFieldName := Field_StringList.Items.Strings[liInx] ;
             sFieldType := FieldType_List.Items.Strings[liInx] ;
             aCol := AdvStringGrid1.Rows[0].IndexOf(sFieldName);
             sValue := '';
             if aCol >= 0 then
                sValue := StringReplace(Trim(AdvStringGrid1.Cells[aCol, AdvStringGrid1.Row]), '''', '''''',[rfReplaceAll]);

             sComma := ' ,';
             if liInx = (Field_StringList.Items.Count-1) then
             sComma := ') ';


             if sFieldType = 'STRING' then
             begin
                ADOQuery1.SQL.Add('rtrim(''' + sValue + ''')' + sComma );
             end
             else if sFieldType = 'NUMERIC' then
             begin
                if sValue = '' then sValue := '0';
                ADOQuery1.SQL.Add( sValue  + sComma);
             end
             else if sFieldType = 'DATE' then
             begin
                ADOQuery1.SQL.Add('  convert(datetime,''' + sValue + ''')' + sComma );
             end;
         end;
   end;
   Memo1.Lines.Text := ADOQuery1.SQL.Text ;
   ADOQuery1.ExecSQL ;
end;


procedure TGBG2100S.getTableColumnInfo;
var
   j : Integer;
begin
   (*테이블에 대한 컬럼..인덱스정보 표시*)
   if ADOTable1.Active = False then ADOTable1.Active := True;
   Field_StringList.Items.Clear;
   FieldType_List.Items.Clear;
   lstIndex.Items.Clear;
   for j := 0 to ADOTable1.FieldCount - 1 do
   begin
        if Trim(ADOTable1.FieldList.Fields[j].DisplayName) <> '' then
        begin
           Field_StringList.Items.Add(Trim(ADOTable1.FieldList.Fields[j].DisplayName));
           case ADOTable1.Fields.Fields[j].DataType of
            ftString  :  FieldType_List.Items.Add('STRING');
            ftDate, ftTime, ftDateTime  :  FieldType_List.Items.Add('DATE');
            else         FieldType_List.Items.Add('NUMERIC');
           end;
        end;
   end;
   ADOTable1.GetIndexNames(lstIndex.Items);
end;


end.
