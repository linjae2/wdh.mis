unit GB5610T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, ComCtrls, //sButtonControl, sCustomButton,
  StdCtrls, ExtCtrls, Spin, DB, ADODB, RzPanel, RzRadGrp,
  Buttons;

type
  TGB5610S = class(TForm)
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    sg_Grid: TAdvStringGrid;
    aQuery: TADOQuery;
    sped_Year: TSpinEdit;
    Panel1: TPanel;
    ProgressBar1: TProgressBar;
    Label1: TLabel;
    bbt_Exit: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RzPanel3: TRzPanel;
    rg1: TRzRadioGroup;
    RzPanel1: TRzPanel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure bbt_ExitClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure Open_gbyradjmt_yeardata(nYear : String);
  public
    { Public declarations }
  end;

var
  GB5610S: TGB5610S;

implementation

{$R *.dfm}

uses GBDMT, mUtils,comfunc;

procedure TGB5610S.FormShow(Sender: TObject);
begin
  {system time을 지정진료년월에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;


procedure TGB5610S.Open_gbyradjmt_yeardata(nYear : String);
var
  nRow : Integer;
begin
  with aQuery do
  begin
    Sql.Clear;
    Sql.BeginUpdate;
    Sql.ADD('SELECT A.ID,A.NM,A.SSN,B.DEPT_NAME,COST_UNT_NAME,ISNULL(MATE_VAL,0) MATE_VAL,ISNULL(SPSE_VAL,0) SPSE_VAL  FROM GBYRADJMT A, GAINSAMT_VIEW B,GBSALBCT C ');
    Sql.ADD('WHERE  ADJMT_DT  LIKE ' + QuotedStr(nYear + '123%') + ' ');
    Sql.ADD('  AND A.ID  = B.ID ');
    Sql.ADD('  AND A.ID  = C.ID ');
    Sql.ADD('  AND C.JOBTYPE1_CD = ' + QuotedStr(IntToStr(rg1.ItemIndex + 1)) + ' ');
    Sql.ADD('  order by A.ID ');
    Sql.EndUpdate;
    Open;
    if RecordCount > 0 then
    begin
        sg_Grid.RemoveRows(1,sg_Grid.RowCount - 1);
        nRow := 1;
        First;
        While Not Eof do
        begin
          with sg_Grid do
          begin
             Cells[0,nRow] := IntToStr(nRow);
             Cells[1,nRow] := FieldByName('ID').AsString;
             Cells[2,nRow] := FieldByName('NM').AsString;
             Cells[3,nRow] := FieldByName('SSN').AsString;
             Cells[4,nRow] := FieldByName('DEPT_NAME').AsString;
             Cells[5,nRow] := FieldByName('COST_UNT_NAME').AsString;
             Cells[6,nRow] := FieldByName('MATE_VAL').AsString;
             Cells[7,nRow] := FieldByName('SPSE_VAL').AsString;
          end;
          Inc(nRow);
          sg_Grid.RowCount := nRow;
          Next;
        end;
    end;
    for nRow := 1 to sg_Grid.ColCount - 1 do
    begin
      AutoSizeGridColumnSync(sg_Grid,nRow);
    end;
  end;

end;
procedure TGB5610S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action :=  CaFree;
end;
procedure TGB5610S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
   if (ARow >= 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB5610S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGB5610S.BitBtn1Click(Sender: TObject);
begin
  Open_gbyradjmt_yeardata(sped_Year.Text);
end;

procedure TGB5610S.BitBtn2Click(Sender: TObject);
var
  nRow,nCol : Integer;
begin
  begin_work(aQuery);
  Panel1.Visible := True;
  ProgressBar1.Position := 0;
  ProgressBar1.Max := sg_Grid.RowCount - 1;
  for nRow := 1 to sg_Grid.RowCount - 1 do
  begin
    with aQuery do
    begin
      Try
      Sql.Clear;
      Sql.Add('UPDATE GBSALBCT SET ');
      Sql.Add(' SPSE = :SPSE    , ');
      Sql.Add(' DTAX_SPRT = :DTAX_SPRT ');
      Sql.Add(' WHERE ID = ' + QuotedStr(sg_Grid.Cells[1,nRow]) + ' ');
      Parameters.ParamByName('SPSE').Value := sg_Grid.Cells[6,nRow];
      Parameters.ParamByName('DTAX_SPRT').Value := StrToIntDef(Trim(sg_Grid.Cells[6,nRow]),0) + StrToIntDef(Trim(sg_Grid.Cells[7,nRow]),0);
      ExecSql;
      Except on E : Exception do
        begin
          ShowMessage('업데이트에 오류가 발생했습니다. 전산실에 문의하시기 바랍니다. ');
          rollback_work(aQuery);
          Panel1.Visible := False;
          Exit;
        end
      end;
    end;
    ProgressBar1.Position := ProgressBar1.Position + 1;
  end;
  commit_work(aQuery);
  ShowMessage('이관작업에 성공하였습니다.');
  Panel1.Visible := False;
end;

end.
