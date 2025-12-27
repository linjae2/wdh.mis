unit GB3930T;

interface

uses
    Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
    Dialogs, ExtCtrls, ComCtrls, StdCtrls, Buttons, Grids, BaseGrid, AdvGrid,
    SERPCOMM, DB, ADODB, ComObj, Gauges, DBTables, CheckLst, Spin, Menus,
  AdvObj;

type
    TGB3930S = class(TForm)
        StatusBar1: TStatusBar;
        Panel1: TPanel;
        Panel2: TPanel;
        bbt_close: TBitBtn;
        bbt_save: TBitBtn;
        bbt_clear: TBitBtn;
        BitBtn1: TBitBtn;
        sg_grid: TAdvStringGrid;
        aQuery: TADOQuery;
        OpenDialog1: TOpenDialog;
        Memo1: TMemo;
        BitBtn2: TBitBtn;
        chkAllDelete: TCheckBox;
        BitBtn3: TBitBtn;
        PopupMenu1: TPopupMenu;
        N1: TMenuItem;
        N2: TMenuItem;
    Label66: TLabel;
        procedure bbt_closeClick(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure FormShow(Sender: TObject);
        procedure bbt_clearClick(Sender: TObject);
        procedure sg_gridGetAlignment(Sender: TObject; ARow,
            ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
        procedure BitBtn1Click(Sender: TObject);
        procedure bbt_saveClick(Sender: TObject);
        procedure BitBtn2Click(Sender: TObject);
        procedure sg_gridGetEditorType(Sender: TObject; ACol, ARow: Integer;
            var AEditor: TEditorType);
        procedure BitBtn3Click(Sender: TObject);
        procedure sg_gridKeyPress(Sender: TObject; var Key: Char);
        procedure sg_gridCanEditCell(Sender: TObject; ARow, ACol: Integer;
            var CanEdit: Boolean);
        procedure sg_gridCellValidate(Sender: TObject; ACol, ARow: Integer;
            var Value: string; var Valid: Boolean);
        procedure sg_gridGetEditMask(Sender: TObject; ACol, ARow: Integer;
            var Value: string);
        procedure sg_gridGetDisplText(Sender: TObject; ACol, ARow: Integer;
            var Value: string);
        procedure N1Click(Sender: TObject);
    private
      { Private declarations }
        procedure ClearStringGride;
        procedure StringGrid_Title_Setting;
        procedure Delete_ClearCalc(sid: string);
    public
      { Public declarations }
    end;

var
    GB3930S: TGB3930S;

implementation

uses mutils, GBDMT;

{$R *.dfm}

procedure TGB3930S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;

procedure TGB3930S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB3930S := nil;
    Action := caFree;
end;

procedure TGB3930S.ClearStringGride;
var
    i, j: Integer;
begin

    for i := 0 to sg_Grid.ColCount - 1 do
    begin
        for j := 1 to sg_Grid.RowCount - 1 do
        begin
            sg_Grid.Cells[i, j] := '';
        end;
    end;
    sg_Grid.Refresh;
end;

procedure TGB3930S.StringGrid_Title_Setting;
var
    i: Integer;
begin

    ClearStringGride;
    sg_Grid.FixedRows := 1;
    sg_Grid.ColCount := 9;
    sg_Grid.RowCount := 5;
    sg_Grid.Cells[1, 0] := '개인번호';
    sg_Grid.Cells[2, 0] := '성   명';
    sg_Grid.Cells[3, 0] := '시작일자';
    sg_Grid.Cells[4, 0] := '종료일자';
    sg_Grid.Cells[5, 0] := '후원회비';
    sg_Grid.Cells[6, 0] := '적용여부';
    sg_Grid.Cells[7, 0] := '등록일자';
    sg_Grid.Cells[8, 0] := '등록자';
    for i := 0 to sg_Grid.ColCount - 1 do
    begin
      //AutoSizeGridColumnSync(sg_Grid, i);
    end;
    sg_Grid.ColWidths[0] := 15;
end;

procedure TGB3930S.FormShow(Sender: TObject);
begin
    ClearStringGride;
   //StringGrid_Title_Setting;
end;

procedure TGB3930S.bbt_clearClick(Sender: TObject);
begin
    if sg_Grid.Row > 0 then
    begin
        if MessageDlg('전체 자료를 삭제하시겠습니까?.',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
        begin
            Delete_ClearCalc('');
            ClearStringGride;
            StringGrid_Title_Setting;
        end;
    end;
end;

procedure TGB3930S.sg_gridGetAlignment(Sender: TObject; ARow,
    ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if ARow = 0 then
        HAlign := taCenter
    else
    begin
        if ACol <> 5 then
            HAlign := taCenter
        else if ACol = 5 then
            HAlign := taRightJustify;
    end;
end;

procedure TGB3930S.BitBtn1Click(Sender: TObject);
var
    i: integer;
begin
    ClearStringGride;
    sg_Grid.ColCount := 9;
    if OpenDialog1.Execute then
    begin
        if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
            sg_Grid.LoadFromXLS(OpenDialog1.FileName)
        else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
            sg_Grid.LoadFromCSV(OpenDialog1.FileName);
    end;
    for i := 0 to sg_Grid.ColCount - 1 do
    begin
      //AutoSizeGridColumnSync(sg_Grid, i);

        if i > 11 then
            sg_Grid.ColWidths[i] := 0;
    end;
end;

//Panel1.Height := 70;
//Panel1.Height := 45;

procedure TGB3930S.bbt_saveClick(Sender: TObject);
var
    i, aCol, aRow, j, nliInx, liInx: integer;
    s_TableName, FileToFind, sFileName, index_String, sFieldName, s_YM, gJobtype: string;
    Chekc_Bool: Boolean;
begin
    s_TableName := '';
    if chkAllDelete.Checked then
    begin
        with aQuery do
        begin
            SQL.Clear;
            SQL.Add(' DELETE FROM  GBGIVEN');
            ExecSql;
        end;
    end;

    try
        for nliInx := 1 to sg_Grid.RowCount - 1 do
        begin
            if Trim(sg_Grid.Cells[1, nliInx]) <> '' then
            begin
                with aQuery do
                begin
                    SQL.Clear;
                    SQL.Add(' DELETE FROM  GBGIVEN');
                    SQL.Add(' WHERE 1 = 1 ');
                    SQL.Add('   AND ID = ' + QuotedStr(Trim(sg_Grid.Cells[1, nliInx])) + ' ');
                    SQL.Add('   AND GIVN_SDTE = ' + QuotedStr(DeleteBar(Trim(sg_Grid.Cells[3, nliInx]))) + ' ');
                    ExecSql;
                end;
                aQuery.SQL.Clear;
                aQuery.SQL.Add(' INSERT INTO  GBGIVEN (ID,GIVN_SDTE,GIVN_EDTE,GIVN_AMT,GIVN_FLG,EDIT_DTE,EDIT_ID)');
                aQuery.SQL.Add(' VALUES (                      ');
                for liInx := 1 to sg_Grid.ColCount - 3 do
                begin
                    if liInx <> 2 then
                    begin
                        sFieldName := Trim(sg_Grid.Cells[liInx, nliInx]);
                        case liInx of
                            3, 4: sFieldName := DeleteBar(sFieldName);
                        end;
                        if sFieldName <> '' then
                        begin
                            if liInx <> 5 then
                            begin
                                aQuery.SQL.Add(' ' + '''' + Trim(sFieldName) + ''' ,')
                            end
                            else
                            begin
                                if liInx <> 2 then
                                begin
                                    if Trim(sg_Grid.Cells[liInx, 0]) <> '' then
                                        aQuery.SQL.Add(sFieldName + ',')
                                    else
                                        aQuery.SQL.Add(' 0 ,');
                                end;
                            end;
                        end;
                    end;
                end;
                aQuery.SQL.Add(' CONVERT(CHAR(8),GETDATE(),112),' + '''' + Trim(s_UserID) + ''' )');
                Memo1.Lines.Text := aQuery.SQL.Text;
                aQuery.ExecSQL;
            end;
        end;
    except
        on E: Exception do
        begin
            Showmessage('실패!!...');
            Exit;
        end;
    end;
    Showmessage('완료...');
end;


procedure TGB3930S.BitBtn2Click(Sender: TObject);
var
    nCol, nRow: Integer;
    gJobtype, s_YM: string;
begin
    StringGrid_Title_Setting;

    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT A.ID,NM,GIVN_SDTE,GIVN_EDTE,GIVN_AMT,GIVN_FLG,A.EDIT_DTE,A.EDIT_ID FROM GBGIVEN A,GAINSAMT B ');
        Sql.Add('WHERE A.ID = B.ID ');
        Open;
        First;
        nRow := 1;
        while not Eof do
        begin
            for nCol := 1 to sg_Grid.ColCount - 1 do
            begin
                sg_Grid.Cells[nCol, nRow] := Fields[nCol - 1].AsString;
            end;
            INC(nRow);
            sg_Grid.RowCount := nRow;
            Next;
        end;
    end;

    for nCol := 0 to sg_Grid.ColCount - 1 do
    begin
      //AutoSizeGridColumnSync(sg_Grid, nCol);
    end;

end;

procedure TGB3930S.sg_gridGetEditorType(Sender: TObject; ACol,
    ARow: Integer; var AEditor: TEditorType);
begin
    if ARow > 0 then
    begin
        if (ACol = 6) then
        begin
            aEditor := edComboList;
            sg_grid.ClearComboString;
            sg_grid.AddComboString(' ');
            sg_grid.AddComboString('Y');
            sg_grid.AddComboString('N');
        end
    end;
end;

procedure TGB3930S.BitBtn3Click(Sender: TObject);
begin
    if MessageDlg('전체 자료를 삭제하시겠습니까?.',
        mtWarning, [mbYes, mbNo], 0) = mrYes then
    begin
        with aQuery do
        begin
            SQL.Clear;
            SQL.Add(' DELETE FROM  GBGIVEN');
            ExecSql;
            ClearStringGride;
            StringGrid_Title_Setting;
        end;
    end;
end;

procedure TGB3930S.sg_gridKeyPress(Sender: TObject; var Key: Char);
var
    nRow: Integer;
begin
    if Key = #13 then
    begin
        nRow := MaxRow_Return(sg_Grid);

        if sg_Grid.Col = sg_Grid.ColCount - 1 then
        begin
            if sg_Grid.Row = nRow then
            begin
                sg_Grid.AddRow;
                sg_Grid.SelectRange(1, 1, sg_Grid.RowCount - 1, sg_Grid.RowCount - 1);
            end
            else
            begin
                if Trim(sg_Grid.Cells[1, sg_Grid.Row + 1]) <> '' then
                    sg_Grid.SelectRange(1, 1, sg_Grid.Row + 1, sg_Grid.Row + 1)
                else
                    sg_Grid.SelectRange(1, 1, sg_Grid.Row, sg_Grid.Row);
            end;
        end
        else
        begin
            SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
        end;
    end;
end;

procedure TGB3930S.sg_gridCanEditCell(Sender: TObject; ARow, ACol: Integer;
    var CanEdit: Boolean);
begin
    if ARow > 0 then
    begin
        if ACol = 2 then CanEdit := False
        else CanEdit := True;
    end;
end;

procedure TGB3930S.sg_gridCellValidate(Sender: TObject; ACol,
    ARow: Integer; var Value: string; var Valid: Boolean);
begin
    if ARow > 0 then
    begin
        if ACol = 1 then
        begin
            with aQuery do
            begin
                Sql.Clear;
                Sql.Add('SELECT NM FROM GAINSAMT ');
                Sql.Add('WHERE ID = ' + QuotedStr(Trim(sg_Grid.Cells[1, ARow])) + ' ');
                Open;
                sg_Grid.Cells[2, ARow] := Fields[0].AsString;
                sg_Grid.SelectRange(2, 2, ARow, ARow);
            end;
        end;
    end;
end;

procedure TGB3930S.sg_gridGetEditMask(Sender: TObject; ACol, ARow: Integer;
    var Value: string);
begin
    case ACol of
        3, 4: Value := '0000-00-00;0;_';
    end;
end;

procedure TGB3930S.sg_gridGetDisplText(Sender: TObject; ACol,
    ARow: Integer; var Value: string);
begin
    if ARow > 0 then
    begin
        case ACol of
            3, 4: Value := InsertBar(Value);
        end;
    end;
end;

procedure TGB3930S.N1Click(Sender: TObject);
begin
    if sg_Grid.Row > 0 then
    begin
        if MessageDlg('해당 자료를 삭제하시겠습니까?.',
            mtWarning, [mbYes, mbNo], 0) = mrYes then
        begin
            Delete_ClearCalc(Trim(sg_Grid.Cells[1, sg_Grid.Row]));
            sg_Grid.RemoveRows(sg_Grid.Row, 1);
            sg_Grid.SelectRange(1, 1, sg_Grid.Row, sg_Grid.Row);
        end;
    end;
end;


procedure TGB3930S.Delete_ClearCalc(sid: string);
begin
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('DELETE FROM GBGIVEN ');
        if Trim(sid) <> '' then
            Sql.Add('WHERE ID = ' + QuotedStr(sid) + ' ');
        ExecSql;
    end;
end;


end.

