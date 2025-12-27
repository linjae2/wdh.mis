unit GB1100T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
    DBCtrls, Db, DBGrids, ADODB, //sButtonControl, sCustomButton,
    AdvCombo,
    ColCombo, GradRoundBtn, BaseGrid, AdvGrid, RzPanel, RzRadGrp, AdvObj;

type
    TGB1100S = class(TForm)
        Panel1: TPanel;
        DS1: TDataSource;
        Panel2: TPanel;
        CDSet1: TADOQuery;
        CDSet1serial: TStringField;
        CDSet1LARGRP_CD: TStringField;
        CDSet1SMAGRP_CD: TStringField;
        CDSet1KOR_NM: TStringField;
        CDSet1REM: TStringField;
        CDSet1EDIT_DT: TStringField;
        CDSet1EDIT_ID: TStringField;
        DBGridEH1: TDBGridEH;
        AQuery: TADOQuery;
        DataSource1: TDataSource;
        AQuerySMAGRP_CD: TStringField;
        AQueryKOR_NM: TStringField;
        cb_Paycd: TColumnComboBox;
        Label7: TLabel;
        Image4: TImage;
        Pnl_gubn: TPanel;
        sg_Grid: TAdvStringGrid;
        Btn_New: TGradRoundBtn;
        GradRoundBtn3: TGradRoundBtn;
        GradRoundBtn4: TGradRoundBtn;
    CDSet1SORT1: TIntegerField;
    BitBtn5: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Save: TBitBtn;
    BitBtn7: TBitBtn;
    RzPanel3: TRzPanel;
    rg_Sele_Cond: TRzRadioGroup;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure rg_Sele_Cond1Click(Sender: TObject);
        procedure CDSet1BeforePost(DataSet: TDataSet);
        procedure CDSet1CalcFields(DataSet: TDataSet);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure dblcbx_Largrp_CdClick(Sender: TObject);
        procedure DBGridEH1TitleClick(Column: TColumnEH);
        procedure CDSet1NewRecord(DataSet: TDataSet);
        procedure FormShow(Sender: TObject);
        procedure DS1StateChange(Sender: TObject);
        procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
        procedure sBitBtn1Click(Sender: TObject);
        procedure cb_PaycdKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure sg_GridGetAlignment(Sender: TObject; ARow,
            ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
        procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
            Rect: TRect; State: TGridDrawState);
        procedure Btn_NewClick(Sender: TObject);
        procedure sg_GridCellValidate(Sender: TObject; ACol, ARow: Integer;
            var Value: string; var Valid: Boolean);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure rg_Sele_CondClick(Sender: TObject);
    private
      { Private declarations }
        iResult: string;
    public
      { Public declarations }
    end;

var
    GB1100S: TGB1100S;

implementation

uses GBDMT, GB1100B, GASPLHT, PCLASS2, mUtils;

{$R *.DFM}

procedure TGB1100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                [mbYes, mbNo, mbCancel], 0) of
                mrYes:
                    begin
                        ShowMessage('저장 성공');
                    end;
                mrCancel: CanClose := False;
            end;
end;

procedure TGB1100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   {코드관리화면이므로 종료할 때마다 다시 읽어오는 것으로}

    GB1100S := nil;
    Action := caFree;
end;

procedure TGB1100S.rg_Sele_Cond1Click(Sender: TObject);
begin
    if rg_Sele_Cond.ItemIndex = 1 then
    begin { '일부'를 선택하면}
        Pnl_gubn.Visible := True;
    end
    else
    begin { '전체'를 선택하면}
        Pnl_gubn.Visible := False;
        cb_Paycd.ItemIndex := -1;
        cb_Paycd.Text := '';
    end;
end;

procedure TGB1100S.CDSet1BeforePost(DataSet: TDataSet);
begin
    if (CDSet1LARGRP_CD.IsNull = True) or
        (CDSet1SMAGRP_CD.IsNull = True) then
    begin
        ShowMessage('필수입력항목 입력 누락');
        DBGridEH1.SelectedIndex := 1;
        DBGridEH1.SetFocus;
        Abort;
    end;
    GBDMS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
    GBDMS.CDSet_Sysdate.Active := False;

    CDSet1.FieldByName('EDIT_ID').AsString := s_UserId;
    if CDSet1.State in [dsInsert] then
        iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBCCODET')
    else if CDSet1.State in [dsEdit] then
        iResult := FAllTableFieldUpDateQuery_I(CDSet1, 'GBCCODET');
    if iResult <> 'OK' then
        CDSet1.Cancel;
end;

procedure TGB1100S.CDSet1NewRecord(DataSet: TDataSet);
begin
    if Trim(cb_Paycd.Text) = '' then
    begin
        DBGridEH1.SelectedIndex := 1;
        Exit;
    end
    else
    begin
      //CDSet1LARGRP_CD.Value := dblcbx_Largrp_Cd.KeyValue;
        DBGridEH1.SelectedIndex := 2;
    end;
end;

procedure TGB1100S.CDSet1CalcFields(DataSet: TDataSet);
begin
    if DataSet.RecNo > 0 then
        DataSet.FieldByName('serial').Value := DataSet.RecNo
    else
        DataSet.FieldByName('serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB1100S.dblcbx_Largrp_CdClick(Sender: TObject);
begin
    sBitBtn1Click(Sender);
end;

procedure TGB1100S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   {calculated 또는 Lookup된 column은 정렬이 안된다.}
    if not (Column.Field.Calculated or Column.Field.Lookup) then
    begin
      //CDSet1.IndexFieldNames := Column.Field.FieldName;
        DBGridEH1.ShowHint := False;
    end
    else
    begin
        DBGridEH1.ShowHint := True;
        DBGridEH1.Hint := '정렬이 안됩니다.';
    end;
end;

procedure TGB1100S.FormShow(Sender: TObject);
begin
    with AQuery do
    begin
        Sql.BeginUpdate;
        Sql.Clear;
        Sql.Add(' SELECT SMAGRP_CD,KOR_NM  FROM GBCCODET ');
        Sql.Add('WHERE LARGRP_CD = ''0'' ');
        Sql.Add('ORDER BY LARGRP_CD    ');
        Sql.EndUpdate;
        Open;
        if RecordCount > 0 then
        begin
            cb_Paycd.ComboItems.Clear;
            First;
            while not Eof do
            begin
                with cb_Paycd.ComboItems.Add do
                begin
                    Strings.Add(FieldByName('KOR_NM').AsString);
                    Strings.Add(FieldByName('SMAGRP_CD').AsString);
                end;
                Next;
            end;
        end;
    end;
    cb_Paycd.ItemIndex := -1;
    cb_Paycd.Text := '';
end;

procedure TGB1100S.DS1StateChange(Sender: TObject);
begin
    if CDSet1.State in [DsEdit, DsInsert] then
    begin
        CDSet1EDIT_DT.ReadOnly := False;
        CDSet1EDIT_ID.ReadOnly := False;
    end
    else
    begin
        CDSet1EDIT_DT.ReadOnly := True;
        CDSet1EDIT_ID.ReadOnly := True;
    end;
end;

procedure TGB1100S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
        SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB1100S.sBitBtn1Click(Sender: TObject);
var
    nRow: Integer;
begin
    AutoClearGrid2(sg_Grid);
    try
      /// Select 추가....
        with CDSet1 do
        begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GBCCODET ');
            if (Trim(cb_Paycd.Text) <> '') then
            begin
                Sql.Add(' WHERE LARGRP_CD LIKE ' + '''' + Trim(cb_Paycd.ColumnItems[cb_Paycd.ItemIndex, 1]) + ''' ');
            end;
            Sql.Add(' ORDER BY  LARGRP_CD,SMAGRP_CD ');
            Open;
            if RecordCount < 1 then
            begin
                ShowMessage('해당 자료가 없습니다');
            end
            else
            begin
                bbt_Preview.Enabled := True;
                bbt_Print.Enabled := True;
                bbt_Delete.Enabled := True;
                bbt_Save.Enabled := True;
                nRow := 1;
                First;
                while not Eof do
                begin
                    with sg_Grid do
                    begin
                        Cells[1, nRow] := FieldByName('LARGRP_CD').AsString;
                        Cells[2, nRow] := FieldByName('SMAGRP_CD').AsString;
                        Cells[3, nRow] := FieldByName('KOR_NM').AsString;
                        Cells[4, nRow] := FieldByName('REM').AsString;
                        Cells[5, nRow] := InsertBar(FieldByName('EDIT_DT').AsString);
                        Cells[6, nRow] := FieldByName('EDIT_ID').AsString;
                        Cells[7, nRow] := '';
                    end;
                    Inc(nRow);
                    sg_Grid.RowCount := nRow;
                    Next;
                end;
                sg_Grid.ColWidths[7] := 0;
            end;
        end;
    finally
    end;
end;

procedure TGB1100S.cb_PaycdKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if key = VK_DELETE then
    begin
        cb_Paycd.ItemIndex := -1;
        cb_Paycd.Text := '';
    end;
end;

procedure TGB1100S.sg_GridGetAlignment(Sender: TObject; ARow,
    ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if ARow = 0 then
        HAlign := taCenter
    else
    begin
        case ACol of
            1, 2, 5, 6: HAlign := taCenter;
            3, 4: HAlign := taLeftJustify;
        end;
    end;

end;

procedure TGB1100S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
    Rect: TRect; State: TGridDrawState);
var
    StartPos_l, StartPos_t: integer;
begin
    if ARow > 0 then
    begin
        with sg_Grid.Canvas do
        begin
            if ACol <= 2 then
            begin
                if ACol <= 2 then
                    Brush.Color := clSilver
                else
                    Brush.Color := clWindow;
            end;
            if Trim(sg_Grid.Cells[7, ARow]) <> '' then
                Brush.Color := $00AFFCF7
            else
                Brush.Color := clWhite;
            FillRect(Rect);
            StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
        end;
    end;
end;

procedure TGB1100S.Btn_NewClick(Sender: TObject);
begin
    if rg_Sele_Cond.ItemIndex <> 1 then
    begin
        ShowMessage('코드 구분별로 추가 입력이 가능합니다.');
        Exit;
    end;
    sg_Grid.RowCount := MaxRow_Return(sg_Grid) + 1;
    sg_Grid.AddRow;
    sg_Grid.SelectRange(3, 3, sg_Grid.RowCount - 1, sg_Grid.RowCount - 1);
    sg_Grid.Cells[1, sg_Grid.Row] := Trim(cb_Paycd.ColumnItems[cb_Paycd.ItemIndex, 1]);
    sg_Grid.Cells[2, sg_Grid.Row] := IntToStr(StrToInt(sg_Grid.Cells[2, sg_Grid.Row - 1]) + 1);
    sg_Grid.Cells[7, sg_Grid.Row] := 'I';
end;

procedure TGB1100S.sg_GridCellValidate(Sender: TObject; ACol,
    ARow: Integer; var Value: string; var Valid: Boolean);
begin
    sg_Grid.Cells[7, ARow] := 'E';
end;

procedure TGB1100S.BitBtn5Click(Sender: TObject);
var
    nRow: Integer;
begin
    AutoClearGrid2(sg_Grid);
    try
      /// Select 추가....
        with CDSet1 do
        begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GBCCODET ');
            if (Trim(cb_Paycd.Text) <> '') then
            begin
                Sql.Add(' WHERE LARGRP_CD LIKE ' + '''' + Trim(cb_Paycd.ColumnItems[cb_Paycd.ItemIndex, 1]) + ''' ');
            end;
            Sql.Add(' ORDER BY  LARGRP_CD,SMAGRP_CD ');
            Open;
            if RecordCount < 1 then
            begin
                ShowMessage('해당 자료가 없습니다');
            end
            else
            begin
                bbt_Preview.Enabled := True;
                bbt_Print.Enabled := True;
                bbt_Delete.Enabled := True;
                bbt_Save.Enabled := True;
                nRow := 1;
                First;
                while not Eof do
                begin
                    with sg_Grid do
                    begin
                        Cells[1, nRow] := FieldByName('LARGRP_CD').AsString;
                        Cells[2, nRow] := FieldByName('SMAGRP_CD').AsString;
                        Cells[3, nRow] := FieldByName('KOR_NM').AsString;
                        Cells[4, nRow] := FieldByName('REM').AsString;
                        Cells[5, nRow] := InsertBar(FieldByName('EDIT_DT').AsString);
                        Cells[6, nRow] := FieldByName('EDIT_ID').AsString;
                        Cells[7, nRow] := '';
                    end;
                    Inc(nRow);
                    sg_Grid.RowCount := nRow;
                    Next;
                end;
                sg_Grid.ColWidths[7] := 0;
            end;
        end;
    finally
    end;
end;

procedure TGB1100S.BitBtn7Click(Sender: TObject);
begin
    Close;
end;

procedure TGB1100S.bbt_PreviewClick(Sender: TObject);
var
    s_CodeNm: string;
begin
    Screen.Cursor := crSQLWait;
    GB1100R := TGB1100R.Create(Application);
    GB1100R.QuickRep1.PreviewInitialState := wsMaximized;

   {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB1100R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
    Screen.Cursor := crArrow;

    if rg_Sele_Cond.ItemIndex = 0 then
    begin
        s_CodeNm := '전체'
    end
    else
    begin
        s_CodeNm := Trim(cb_Paycd.ColumnItems[cb_Paycd.ItemIndex, 0]) + '   ' +
            Trim(cb_Paycd.ColumnItems[cb_Paycd.ItemIndex, 1]);
    end;
    GB1100R.qrlb_CodeNm.Caption := s_CodeNm;

    if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
        GB1100R.QuickRep1.Preview
    else
        GB1100R.QuickRep1.Print;
    GB1100R.Close;

end;

procedure TGB1100S.bbt_InsertClick(Sender: TObject);
begin
    if Pnl_gubn.Visible = False then
    begin
        ShowMessage('조회조건을 선택한 후 입력하십시요.');
        Exit;
    end;
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
    CDSet1.Append;
    CDSet1.FieldByName('LARGRP_CD').AsString := Trim(cb_Paycd.ColumnItems[cb_Paycd.ItemIndex, 1]);
    DBGridEH1.SelectedIndex := 1;
    DBGridEH1.SetFocus;
end;

procedure TGB1100S.bbt_DeleteClick(Sender: TObject);
begin
    if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
    begin
        iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBCCODET');
        if iResult = 'OK' then
            CDSet1.Delete;
        if CDSet1.RecordCount < 1 then
        begin
            bbt_Delete.Enabled := False;
            bbt_Print.Enabled := False;
            bbt_Preview.Enabled := False;
        end
    end;

end;

procedure TGB1100S.bbt_SaveClick(Sender: TObject);
begin
    case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
        mrYes:
            begin
                CDSet1.Post;
            end;
        mrNo: CDSet1.CanCel;
    end;
end;

procedure TGB1100S.rg_Sele_CondClick(Sender: TObject);
begin
    if rg_Sele_Cond.ItemIndex = 1 then
    begin { '일부'를 선택하면}
        Pnl_gubn.Visible := True;
    end
    else
    begin { '전체'를 선택하면}
        Pnl_gubn.Visible := False;
        cb_Paycd.ItemIndex := -1;
        cb_Paycd.Text := '';
    end;
end;

end.

