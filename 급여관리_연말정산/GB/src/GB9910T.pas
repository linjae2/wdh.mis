unit GB9910T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, ExtCtrls, DB, ADODB, Grids, DBGrids,
  Excels;

type
  TGB9910S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_clear: TBitBtn;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_NAME: TStringField;
    CDSet1POSRK_NAME: TStringField;
    AdvExcel1: TAdvExcel;
    CDSet1DEPT_NAME: TStringField;
    CDSet1COST_UNT_NAME: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1KOR_NM: TStringField;
    procedure bbt_clearClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_saveClick(Sender: TObject);
  private
    { Private declarations }
    procedure Open_CDSet_Procedure;
  public
    { Public declarations }
  end;

var
  GB9910S: TGB9910S;

implementation

uses mutils, GBDMT;

{$R *.dfm}

procedure TGB9910S.bbt_clearClick(Sender: TObject);
begin
    Open_CDSet_Procedure;
end;

procedure TGB9910S.Open_CDSet_Procedure;
begin
  with CDSet1 do
  begin
      Sql.Clear;
//      Sql.Add(' SELECT A.ID,A.NM,A.SSN,JOBTYPE_NAME,POSRK_NAME,DEPT_NAME,COST_UNT_NAME, C.KOR_NM, PY_BOOK_1,IN_HOSPI_DT,RET_DT FROM GBSALBCT A, GAINSAMT_VIEW B, GBCCODET C ');
//      Sql.Add(' WHERE A.ID = B.ID ');
//      Sql.Add(' AND (LTRIM(RTRIM(RET_DT)) IS NULL OR LTRIM(RTRIM(RET_DT)) < CONVERT(CHAR(8),GETDATE(),112) )  ');
//      Sql.Add(' AND C.LARGRP_CD = ''C'' ');
//      Sql.Add(' AND A.PY_BNK_CD1 = C.SMAGRP_CD ');

{
      Sql.Add(' SELECT ID,NM,SSN,B.CODNAME JOBTYPE_NAME,C.CODNAME POSRK_NAME,DEPT_NM,PY_BOOK_1 FROM GBSALBCT A,    ');
      Sql.Add(' (SELECT CCD,CODNAME FROM CCCODEST           ');
      Sql.Add(' WHERE CODEGUBN = ''005'' ) B,               ');
      Sql.Add(' (SELECT CCD,CODNAME FROM CCCODEST           ');
      Sql.Add(' WHERE CODEGUBN = ''007'' ) C,               ');
      Sql.Add(' (SELECT DEPT_CD,DEPT_NM FROM CCDEPART) D    ');
      Sql.Add(' WHERE A.JOBTYPE_CD *= B.CCD                 ');
      Sql.Add(' AND A.POSRK_CD *= C.CCD                     ');
      Sql.Add(' AND A.COST_UNT_CD *= D.DEPT_CD              ');
      Sql.Add(' AND LTRIM(RTRIM(RET_DT)) IS NULL            ');
}
//      Sql.Add(' ORDER BY DEPT_NAME,A.ID ');
      // GAINSAMT_VIEW 에서의 발령부서 및 소속부서 명칭의 필드 SIZE 가 적어 CCDEPART 에서 불러옴. 2008-11-11 김준열.. 
      Sql.Add('  SELECT A.ID,A.NM,A.SSN, F.JOBTYPE_NAME, F.POSRK_NAME, D.DEPT_NM AS DEPT_NAME, E.DEPT_NM AS COST_UNT_NAME, C.KOR_NM, PY_BOOK_1,IN_HOSPI_DT,RET_DT    ');
      Sql.Add(' FROM GBSALBCT A, GAINSAMT B, GBCCODET C, CCDEPART D, CCDEPART E, GAINSAMT_VIEW F                                      ');
      Sql.Add(' WHERE A.ID = B.ID                                                                                                     ');
      Sql.Add(' AND A.ID = F.ID                                                                                                       ');
      Sql.Add(' AND B.DEPT_CD = D.DEPT_CD                                                                                             ');
      Sql.Add(' AND B.COST_UNT_CD = E.DEPT_CD                                                                                         ');
      Sql.Add(' AND (LTRIM(RTRIM(RET_DT)) IS NULL OR LTRIM(RTRIM(RET_DT)) < CONVERT(CHAR(8),GETDATE(),112) )                          ');
      Sql.Add(' AND C.LARGRP_CD = ''C''                                                                                               ');
      Sql.Add(' AND A.PY_BNK_CD1 *= C.SMAGRP_CD                                                                                       ');
      Sql.Add(' ORDER BY DEPT_NAME,A.ID                                                                                               ');


      Open;
  end;
end;

procedure TGB9910S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;

procedure TGB9910S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB9910S := Nil;
    Action := CaFree;
end;

procedure TGB9910S.bbt_saveClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

end.
