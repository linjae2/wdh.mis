unit GA6200T;

interface

uses
    Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
    Dialogs, ComCtrls, Spin, StdCtrls, Grids, BaseGrid, AdvGrid,DateUtils,
    GradRoundBtn, ExtCtrls, AdvCombo, ColCombo, DB, ADODB, DBGrids, AdvObj;

type
    TGA6200S = class(TForm)
        PageControl1: TPageControl;
        TabSheet1: TTabSheet;
        Panel5: TPanel;
        Label3: TLabel;
        btnsearch1: TGradRoundBtn;
        btnInsert1: TGradRoundBtn;
        btnDelete1: TGradRoundBtn;
        GradRoundBtn3: TGradRoundBtn;
        GradRoundBtn5: TGradRoundBtn;
        sg_Grid1: TAdvStringGrid;
        ListBox1: TListBox;
        TabSheet2: TTabSheet;
        Panel6: TPanel;
        GradRoundBtn1: TGradRoundBtn;
        btnDelete2: TGradRoundBtn;
        GradRoundBtn4: TGradRoundBtn;
        GradRoundBtn6: TGradRoundBtn;
        sg_Grid2: TAdvStringGrid;
        Memo3: TMemo;
        ListBox2: TListBox;
        StatusBar1: TStatusBar;
        DTP1: TDateTimePicker;
        Label1: TLabel;
        cb_deptcd: TColumnComboBox;
        aQuery: TADOQuery;
        Panel1: TPanel;
        Panel2: TPanel;
        Label2: TLabel;
        Label4: TLabel;
        Label5: TLabel;
        Label6: TLabel;
        Label7: TLabel;
        Label8: TLabel;
        Label9: TLabel;
        Label10: TLabel;
        Label11: TLabel;
        Label12: TLabel;
        Label13: TLabel;
        Label14: TLabel;
        Edit1: TEdit;
        Edit2: TEdit;
        Edit3: TEdit;
        Edit4: TEdit;
        Label15: TLabel;
        Edit5: TEdit;
        Label16: TLabel;
        Edit6: TEdit;
        Edit7: TEdit;
        Memo1: TMemo;
        bQuery: TADOQuery;
        Panel3: TPanel;
        Label17: TLabel;
        ProgressBar1: TProgressBar;
        GradRoundBtn2: TGradRoundBtn;
    GradRoundBtn7: TGradRoundBtn;
        procedure FormShow(Sender: TObject);
        procedure GradRoundBtn5Click(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure GradRoundBtn6Click(Sender: TObject);
        procedure sg_Grid1DrawCell(Sender: TObject; ACol, ARow: Integer;
            Rect: TRect; State: TGridDrawState);
        procedure btnsearch1Click(Sender: TObject);
        procedure sg_Grid1DblClickCell(Sender: TObject; ARow, ACol: Integer);
        procedure sg_Grid2DrawCell(Sender: TObject; ACol, ARow: Integer;
            Rect: TRect; State: TGridDrawState);
        procedure GradRoundBtn1Click(Sender: TObject);
        procedure btnDelete2Click(Sender: TObject);
        procedure Edit6KeyPress(Sender: TObject; var Key: Char);
        procedure GradRoundBtn4Click(Sender: TObject);
        procedure sg_Grid2CellValidate(Sender: TObject; ACol, ARow: Integer;
            var Value: string; var Valid: Boolean);
        procedure sg_Grid2GetEditorType(Sender: TObject; ACol, ARow: Integer;
            var AEditor: TEditorType);
        procedure GradRoundBtn3Click(Sender: TObject);
        procedure sg_Grid1CellValidate(Sender: TObject; ACol, ARow: Integer;
            var Value: string; var Valid: Boolean);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure btnDelete1Click(Sender: TObject);
        procedure sg_Grid1GetEditorType(Sender: TObject; ACol, ARow: Integer;
            var AEditor: TEditorType);
        procedure GradRoundBtn2Click(Sender: TObject);
    private
    { Private declarations }
        Base_Row : Integer;

        Base_Date, Appen_Date: string;
        function BaseApoint_SaveProcedure: Integer; //기본경력 저장..
        function AppendApoint_SaveProcedure: Integer; //초과경력 저장..
        function MasterApoint_SaveProcedure(KRow: Integer): Integer;
        procedure Grid_Setting_Procedure;
        procedure Grid_Setting_Procedure2;
        procedure GetInsaMaster_PersonReturn(sdept, sid: string);
        procedure GetInsaMaster_PersonReturn_Add(sdept, sid: string);
        procedure GetPersonData_GridDisplay(aid, adte: string);
        procedure GetPersonData_GridDisplay2(aid: string);
        procedure GetApplyDate_GridDisplay;
        function Open_CareApoint(sYear, sid: string): string;
        function Open_CareMApoint(sYear, sid: string): string;
        procedure GridSubTotal_CalcProcedure;
        function Search_YearCarrData(adept, sid: string): Integer;
        procedure GetPersonData_GridDisplay_2(sid, sYear: string);
        function Return_String_Value(sString: string): string;
        function Return_ID(sduty_cd: string): string;
    public
    { Public declarations }
    end;

var
    GA6200S: TGA6200S;

implementation

uses GADMCOT, mutils;

const
  Base_Sum = 11;
  Append_Sum = 17;

{$R *.dfm}


procedure TGA6200S.Grid_Setting_Procedure;
var
    nRow, nCol: Integer;
begin

    with sg_Grid1 do
    begin
        sg_Grid1.FixedRows := 2;
        for nRow := 0 to RowCount - 1 do
        begin
            for nCol := 0 to ColCount - 1 do
            begin
                Cells[nCol, nRow] := '';
            end;
        end;

        MergeCells(0, 0, 1, 2);
        Cells[0, 0] := '';
        MergeCells(1, 0, 5, 1);
        Cells[1, 0] := '피평정자';
        Cells[1, 1] := '소  속';
        Cells[2, 1] := '직  종';
        Cells[3, 1] := '직  급';
        Cells[4, 1] := '개인번호';
        Cells[5, 1] := '성  명';

        MergeCells(6, 0, 3, 1);
        Cells[6, 0] := '평 정 점';
        Cells[6, 1] := '기본경력';
        Cells[7, 1] := '초과경력';
        Cells[8, 1] := '총 점';

        MergeCells(9, 0, 2, 1);
        Cells[9, 0] := '평 정 자';
        Cells[9, 1] := '직  위';
        Cells[10, 1] := '성  명';

        MergeCells(11, 0, 2, 1);
        Cells[11, 0] := '확 인 자';
        Cells[11, 1] := '직  위';
        Cells[12, 1] := '성  명';
{
        for nCol := 0 to ColCount - 1 do
        begin
            AutoSizeGridColumnSync(sg_grid1, nCol);
        end;
}
    end;
end;


procedure TGA6200S.Grid_Setting_Procedure2;
var
    nRow, nCol: Integer;
begin

    with sg_Grid2 do
    begin
        sg_Grid2.FixedRows := 1;
        for nRow := 0 to RowCount - 1 do
        begin
            for nCol := 0 to ColCount - 1 do
            begin
                Cells[nCol, nRow] := '';
            end;
        end;

        //MergeCells(0, 0, 1, 2);
        Cells[0, 0] := '';
        Cells[1, 0] := '경력별';
        Cells[2, 0] := '직 종/직 급';
        Cells[3, 0] := '발령시작일';
        Cells[4, 0] := '발령종료일';
        Cells[5, 0] := '재직월수';
        Cells[6, 0] := '적용비율';
        Cells[7, 0] := '월평정점';
        Cells[8, 0] := '평 정 점';

    end;
end;

procedure TGA6200S.FormShow(Sender: TObject);
begin
    Base_Row := 11;
    //Append_Row := 17;
    Appen_Date := '19990101';
    PageControl1.TabIndex := 0;
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
        Sql.Add('  WHERE GA_YN IS NOT NULL ');
        Sql.Add('  ORDER BY DEPT_NM,SEQ1 ');
        Open;

        cb_deptcd.ComboItems.Clear;
        with cb_deptcd.ComboItems.Add do
        begin
            Strings.Add('전체');
            Strings.Add('%');
        end;
        First;
        while not Eof do
        begin
            with cb_deptcd.ComboItems.Add do
            begin
                Strings.Add(Fields[1].AsString);
                Strings.Add(Fields[0].AsString);
            end;
            Next;
        end;
    end;
   // 현 시스템의 일자를 가져온다.
    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
    DTP1.Date := EndOfTheMonth(DTP1.Date);
    cb_deptcd.ItemIndex := 0;
    Grid_Setting_Procedure;
    Grid_Setting_Procedure2;
end;

procedure TGA6200S.GradRoundBtn5Click(Sender: TObject);
begin
    Close;
end;

procedure TGA6200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    Action := CaFree;
end;

procedure TGA6200S.GradRoundBtn6Click(Sender: TObject);
begin
    Close;
end;


procedure TGA6200S.sg_Grid1DrawCell(Sender: TObject; ACol, ARow: Integer;
    Rect: TRect; State: TGridDrawState);
begin
    if (ACol > 0) then
        StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
end;


procedure TGA6200S.GetInsaMaster_PersonReturn(sdept, sid: string);
var
    nRow: Integer;
begin
    with aQuery do
    begin
        Sql.Clear;
        //Sql.Add('SELECT A.ID,A.NM,A.JOBTYPE_CD + ''/'' + B.JOBTYPE_NAME JOBTYPE_NAME,A.POSRK_CD + ''/'' + B.POSRK_NAME POSRK_NAME, ');
        //Sql.Add('  A.DEPT_CD + ''/'' + B.DEPT_NAME DEPT_NAME FROM GAINSAMT A, GAINSAMT_VIEW B,GBSALBCT C');
        Sql.Add('SELECT A.ID,A.NM, B.CODNAME JOBTYPE_NAME , E.CODNAME POSRK_NAME, ');
        Sql.Add('   D.DEPT_NM DEPT_NAME  FROM GAINSAMT A, GBSALBCT C,CCDEPART D, ');
        Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''005'') B, ');
        Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''007'') E  ');
        Sql.Add('WHERE A.ID = C.ID ');
        Sql.Add('  AND A.JOBTYPE_CD *= B.CCD ');
        Sql.Add('  AND A.POSRK_CD *= E.CCD ');
        Sql.Add('  AND A.DEPT_CD *= D.DEPT_CD ');
        Sql.Add('  AND RTRIM(A.RET_DTE) IS NULL ');
        Sql.Add('  AND C.JOBTYPE1_CD = ''1'' ');
        Sql.Add('  AND A.POSRK_CD IN (''33'',''34'',''35'',''36'') ');
        if Trim(sdept) <> '%' then
        begin
            Sql.Add('  AND A.DEPT_CD = :DEPT_CD ');
            Parameters.ParamByName('DEPT_CD').Value := sdept;
        end;
        if Trim(sid) <> '' then
        begin
            Sql.Add('  AND A.ID = :ID ');
            Parameters.ParamByName('ID').Value := sid;
        end;
        Sql.Add(' ORDER BY D.DEPT_NM,A.ID ');
        Open;
        sg_grid1.ClearRows(2, sg_Grid1.RowCount - 1);
        sg_Grid1.RowCount := 3;
        if RecordCount > 0 then
        begin
            nRow := 2;
            Panel3.Visible := True;
            Label17.Caption := '경력 평정내역을 조회 중 입니다.';
            ProgressBar1.Position := 0;
            ProgressBar1.Max := RecordCount;

            First;
            while not Eof do
            begin
                with bQuery do
                begin
                    Sql.Clear;
                    //Sql.Add('SELECT A.*,E.NM,A.JOBTYPE_CD + ''/'' + C.CODNAME  JOBTYPE_NAME,  A.POSRK_CD + ''/'' + D.CODNAME  POSRK_NAME, ');
                    //Sql.Add('           A.DEPT_CD + ''/''    + B.DEPT_NM  DEPT_NAME      FROM GACARRMT A, CCDEPART B,GAINSAMT E,');
                    Sql.Add('SELECT A.*,E.NM, C.CODNAME  JOBTYPE_NAME,   D.CODNAME  POSRK_NAME, ');
                    Sql.Add('           B.DEPT_NM  DEPT_NAME      FROM GACARRMT A, CCDEPART B,GAINSAMT E,');
                    Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''005'') C, ');
                    Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''007'') D  ');
                    Sql.Add('WHERE A.DEPT_CD *= B.DEPT_CD ');
                    Sql.Add('  AND A.POSRK_CD *= D.CCD ');
                    Sql.Add('  AND A.ID = E.ID ');
                    Sql.Add('  AND A.JOBTYPE_CD = C.CCD ');
                    Sql.Add('  AND A.ID = :ID ');
                    Sql.Add('  AND YEAR = :YEAR ');
                    Parameters.ParamByName('ID').Value := aQuery.FieldByName('ID').AsString;
                    Parameters.ParamByName('YEAR').Value := Copy(DateToStr2(DTP1.Date), 1, 4);
                    Open;
                end;
                if bQuery.RecordCount > 0 then
                begin
                    with sg_grid1 do
                    begin
                        Cells[1, nRow] := bQuery.FieldByName('DEPT_NAME').AsString;
                        Cells[2, nRow] := bQuery.FieldByName('JOBTYPE_NAME').AsString;
                        Cells[3, nRow] := bQuery.FieldByName('POSRK_NAME').AsString;
                        Cells[4, nRow] := aQuery.FieldByName('ID').AsString;
                        Cells[5, nRow] := bQuery.FieldByName('NM').AsString;
                        Cells[6, nRow] := bQuery.FieldByName('BASE_WORK').AsString;
                        Cells[7, nRow] := bQuery.FieldByName('EXCE_WORK').AsString;
                        Cells[8, nRow] := FloatToStr(StrToFloatDef(bQuery.FieldByName('BASE_WORK').AsString, 0) +
                            StrToFloatDef(bQuery.FieldByName('EXCE_WORK').AsString, 0));
                        Cells[9, nRow] := Return_Master_cd(bQuery.FieldByName('COMP_JOBY').AsString, '008', 'N');
                        Cells[10, nRow] := Return_Master_id(bQuery.FieldByName('COMP_ID').AsString);
                        Cells[11, nRow] := Return_Master_cd(bQuery.FieldByName('APLY_JOBY').AsString, '008', 'N');
                        Cells[12, nRow] := Return_Master_id(bQuery.FieldByName('APLY_ID').AsString);
                    end;
                end
                else
                begin
                    with sg_grid1 do
                    begin
                        Cells[1, nRow] := aQuery.FieldByName('DEPT_NAME').AsString;
                        Cells[2, nRow] := aQuery.FieldByName('JOBTYPE_NAME').AsString;
                        Cells[3, nRow] := aQuery.FieldByName('POSRK_NAME').AsString;
                        Cells[4, nRow] := aQuery.FieldByName('ID').AsString;
                        Cells[5, nRow] := aQuery.FieldByName('NM').AsString;
                    end;
                end;

                Inc(nRow);
                sg_Grid1.RowCount := nRow;
                ProgressBar1.Position := nRow;
                Application.ProcessMessages;
                Next;
            end;
            Panel3.Visible := False;
{
            for nRow := 0 to sg_grid1.ColCount - 1 do
            begin
                AutoSizeGridColumnSync(sg_grid1, nRow);
            end;
           }
        end;
    end;
end;



procedure TGA6200S.GetInsaMaster_PersonReturn_Add(sdept, sid: string);
var
    nRow, k: Integer;
begin
    nRow := 0;
    for k := 1 to sg_Grid1.RowCount - 1 do
    begin
        if Trim(sg_Grid1.Cells[4, k]) <> '' then
        begin
            INC(nRow);
        end;
    end;
    INC(nRow);
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT A.ID,A.NM,A.JOBTYPE_CD + ''/'' + B.JOBTYPE_NAME JOBTYPE_NAME,A.POSRK_CD + ''/'' + B.POSRK_NAME POSRK_NAME, ');
        Sql.Add('  A.DEPT_CD + ''/'' + B.DEPT_NAME DEPT_NAME FROM GAINSAMT A, GAINSAMT_VIEW B');
        Sql.Add('WHERE A.ID = B.ID ');
        Sql.Add('  AND RTRIM(A.RET_DTE) IS NULL ');
        if Trim(sdept) <> '' then
        begin
            Sql.Add('  AND A.DEPT_CD = :DEPT_CD ');
            Parameters.ParamByName('DEPT_CD').Value := sdept;
        end;
        if Trim(sid) <> '' then
        begin
            Sql.Add('  AND A.ID = :ID ');
            Parameters.ParamByName('ID').Value := sid;
        end;
        Open;
        if RecordCount > 0 then
        begin
            First;
            while not Eof do
            begin
                with sg_grid1 do
                begin
                    Cells[1, nRow] := FieldByName('DEPT_NAME').AsString;
                    Cells[2, nRow] := FieldByName('JOBTYPE_NAME').AsString;
                    Cells[3, nRow] := FieldByName('POSRK_NAME').AsString;
                    Cells[4, nRow] := FieldByName('ID').AsString;
                    Cells[5, nRow] := FieldByName('NM').AsString;
                end;
                Inc(nRow);
                sg_Grid1.RowCount := nRow;
                Next;
            end;
        end;
    end;
end;

procedure TGA6200S.btnsearch1Click(Sender: TObject);
begin
    // 먼저 존재하는지를 체크한다...
    GetInsaMaster_PersonReturn(Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]), Edit6.Text);
end;

function TGA6200S.Search_YearCarrData(adept, sid: string): Integer;
begin
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT A.* FROM GACARRDT A,GAINSAMT B');
        Sql.Add('WHERE A.ID = B.ID ');
        if Trim(adept) <> '' then
            Sql.Add('  AND B.DEPT_CD = :DEPT_CD ');
        if Trim(sid) <> '' then
            Sql.Add('  AND A.ID = :ID ');
        if Trim(adept) <> '' then
            Parameters.ParamByName('DEPT_CD').Value := adept;
        if Trim(sid) <> '' then
            Parameters.ParamByName('ID').Value := sid;
        Open;
    end;
end;


procedure TGA6200S.GetApplyDate_GridDisplay;
var
    nRow, ApplyIndex: Integer;
    bAppend: Boolean;
begin
    Appen_Date := Get_Add_YYYY(DateToStr2(DTP1.Date), '-4');
    bAppend := False;
    if (Appen_Date < Trim(Edit5.Text)) then
    begin
        with sg_Grid2 do
        begin
            for nRow := 1 to Base_Row - 1 do
            begin
                if Trim(Cells[2, nRow]) <> '' then
                    Cells[7, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[6, nRow]), DeleteBar(Cells[5, nRow])));
            end;

        end;
    end
    else
    begin
        for nRow := 1 to Base_Row - 1 do
        begin
            with sg_Grid2 do
            begin
                if Trim(Cells[2, nRow]) <> '' then
                begin
                    if (Appen_Date > DeleteBar(Cells[4, nRow])) and (bAppend = False) then
                    begin
                        bAppend := True;
                        Cells[7, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[6, nRow]), DeleteBar(Cells[5, nRow])))
                    end
                    else
                    begin
                        Cells[7, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[4, nRow]), DeleteBar(Cells[5, nRow])));
                    end;
                end;
            end;
        end;
    end;
end;



procedure TGA6200S.GetPersonData_GridDisplay(aid, adte: string);
var
    nRow, nRow2: Integer;
    bAppend: Boolean;
    acmt: Double;
    Bf_Date: string;
begin
    sg_Grid2.ClearRows(1, sg_Grid2.RowCount);
    sg_Grid2.FixedRows := 1;
    bAppend := False;

    Base_Date := Get_Add_DATE(Get_Add_YYYY(DateToStr2(DTP1.Date), '-4'), '+1');
    Appen_Date := Get_Add_DATE(Get_Add_YYYY(DateToStr2(DTP1.Date), '-8'), '+1');

    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('EXEC sp_work_array ' + QuotedStr(aid) + ' , ' + QuotedStr(Base_Date) + ' , ' + QuotedStr(Appen_Date) + ' ');
        Open;
        if RecordCount > 0 then
        begin
            nRow := 1;
            nRow2 := Base_Sum + 1;
            First;
            while not Eof do
            begin
                if aQuery.FieldByName('START_DTE').AsString >= Base_Date then
                begin
                    with sg_Grid2 do
                    begin
                        Cells[2, nRow] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                        Cells[3, nRow] := InsertBar(FieldByName('START_DTE').AsString);
                        if nRow = 1 then
                            Cells[4, nRow] := InsertBar(DateToStr2(DTP1.Date))
                        else
                            Cells[4, nRow] := InsertBar(Bf_Date);
                        Cells[5, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow]), DeleteBar(Cells[4, nRow])) + 1);
                        Cells[6, nRow] := '100';
                        Cells[7, nRow] := '0.5';
                        Cells[9, nRow] := 'A';
                        acmt := 0;
                        acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow], 0) *
                            StrToFloatDef(sg_Grid2.Cells[6, nRow], 0) *
                            StrToFloatDef(sg_Grid2.Cells[7, nRow], 0);
                        sg_Grid2.Cells[8, nRow] := FloattoStr(CeilFloat((acmt / 100),4));
                        Inc(nRow);
                        Bf_Date := Get_Add_DATE(FieldByName('START_DTE').AsString, '-1');
                    end
                end
                else
                begin
                    with sg_Grid2 do
                    begin
                        Cells[2, nRow2] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                        Cells[3, nRow2] := InsertBar(FieldByName('START_DTE').AsString);
                        Cells[4, nRow2] := InsertBar(Bf_Date);
                        Cells[5, nRow2] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow2]), DeleteBar(Cells[4, nRow2])) + 1);
                        Cells[6, nRow2] := '100';
                        Cells[7, nRow2] := '0.125';
                        Cells[9, nRow2] := 'B';
                        acmt := 0;
                        acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow2], 0) *
                            StrToFloatDef(sg_Grid2.Cells[6, nRow2], 0) *
                            StrToFloatDef(sg_Grid2.Cells[7, nRow2], 0);
                        sg_Grid2.Cells[8, nRow2] := FloattoStr(CeilFloat((acmt / 100),4));
                        Inc(nRow2);
                        Bf_Date := Get_Add_DATE(FieldByName('START_DTE').AsString, '-1');
                    end;
                end;
                Next;
            end;
        end;
    end;

{
        //Sql.Add('SELECT  JOBTYPE_CD + ''/'' + B.CODNAME JOBTYPE_NAME,POSRK_CD + ''/'' + C.CODNAME POSRK_NAME,START_DTE,END_DTE,                   ');
        Sql.Add('SELECT   B.CODNAME JOBTYPE_NAME, C.CODNAME POSRK_NAME,START_DTE,                                                                 ');
        Sql.Add('        CONVERT(CHAR(8), DATEADD(YY, -4, CONVERT(DATETIME, ' + QuotedStr(DateToStr2(DTP1.Date)) + ')), 112) BMIN_DTE,            ');
        Sql.Add('        CONVERT(CHAR(8), DATEADD(YY, -8, CONVERT(DATETIME, ' + QuotedStr(DateToStr2(DTP1.Date)) + ')), 112) AMIN_DTE FROM (      ');
        Sql.Add('SELECT JOBTYPE_CD,POSRK_CD,MIN(DTE) START_DTE FROM GAAPOINT                                                                      ');
        Sql.Add('WHERE ID  = :ID                                                                                                                  ');
        Sql.Add('GROUP BY JOBTYPE_CD,POSRK_CD ) A,                                                                                                ');
        Sql.Add('(SELECT * FROM CCCODEST WHERE CODEGUBN = ''005'') B,                                                                             ');
        Sql.Add('(SELECT * FROM CCCODEST WHERE CODEGUBN = ''007'') C                                                                              ');
        Sql.Add('WHERE A.JOBTYPE_CD *= B.CCD                                                                                                      ');
        Sql.Add('  AND A.POSRK_CD   *= C.CCD                                                                                                      ');
        Sql.Add(' ORDER BY START_DTE DESC                                                                                                         ');
        Parameters.ParamByName('ID').Value := aid;
        Open;

        if RecordCount > 0 then
        begin
            nRow := 1;
            nRow2 := 12;
            First;
            while not Eof do
            begin
                if aQuery.FieldByName('START_DTE').AsString > aQuery.FieldByName('BMIN_DTE').AsString then
                begin
                    with sg_Grid2 do
                    begin
                        Cells[2, nRow] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                        Cells[3, nRow] := InsertBar(FieldByName('START_DTE').AsString);
                        if nRow = 1 then
                            Cells[4, nRow] := InsertBar(DateToStr2(DTP1.Date))
                        else
                            Cells[4, nRow] := InsertBar(FieldByName('END_DTE').AsString);
                        Cells[5, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow]), DeleteBar(Cells[4, nRow])));
                        Cells[6, nRow] := '100';
                        Cells[7, nRow] := '0.5';
                        Cells[9, nRow] := 'A';
                        acmt := 0;
                        acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow], 0) *
                            StrToFloatDef(sg_Grid2.Cells[6, nRow], 0) *
                            StrToFloatDef(sg_Grid2.Cells[7, nRow], 0);
                        sg_Grid2.Cells[8, nRow] := FloatToStr(acmt / 100);
                        Inc(nRow);
                    end;
                end
                else
                begin
                    if (aQuery.FieldByName('START_DTE').AsString < aQuery.FieldByName('BMIN_DTE').AsString) and
                        (aQuery.FieldByName('START_DTE').AsString > aQuery.FieldByName('AMIN_DTE').AsString) then
                    begin
                        with sg_Grid2 do
                        begin
                            Cells[2, nRow] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                            Cells[3, nRow] := InsertBar(FieldByName('START_DTE').AsString);
                            if nRow = 1 then
                                Cells[4, nRow] := InsertBar(DateToStr2(DTP1.Date))
                            else
                                Cells[4, nRow] := InsertBar(FieldByName('BMIN_DTE').AsString);
                            Cells[5, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow]), DeleteBar(Cells[4, nRow])));
                            Cells[6, nRow] := '100';
                            Cells[7, nRow] := '0.5';
                            Cells[9, nRow] := 'A';
                            acmt := 0;
                            acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow], 0) *
                                StrToFloatDef(sg_Grid2.Cells[6, nRow], 0) *
                                StrToFloatDef(sg_Grid2.Cells[7, nRow], 0);
                            sg_Grid2.Cells[8, nRow] := FloatToStr(acmt / 100);
                            Inc(nRow);
                        end;
                        if aQuery.FieldByName('START_DTE').AsString < aQuery.FieldByName('AMIN_DTE').AsString then
                        begin
                            with sg_Grid2 do
                            begin
                                Cells[2, nRow2] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                                Cells[3, nRow2] := InsertBar(FieldByName('START_DTE').AsString);
                                Cells[4, nRow2] := InsertBar(FieldByName('BMIN_DTE').AsString);
                                Cells[5, nRow2] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow2]), DeleteBar(Cells[4, nRow2])));
                                Cells[6, nRow2] := '100';
                                Cells[7, nRow2] := '0.5';
                                Cells[9, nRow2] := 'A';
                                acmt := 0;
                                acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow2], 0) *
                                    StrToFloatDef(sg_Grid2.Cells[6, nRow2], 0) *
                                    StrToFloatDef(sg_Grid2.Cells[7, nRow2], 0);
                                sg_Grid2.Cells[8, nRow2] := FloatToStr(acmt / 100);
                                Inc(nRow2);
                            end;
                        end;
                    end
                    else if (aQuery.FieldByName('START_DTE').AsString < aQuery.FieldByName('AMIN_DTE').AsString) and
                        (aQuery.FieldByName('END_DTE').AsString > aQuery.FieldByName('AMIN_DTE').AsString) then
                    begin
                        with sg_Grid2 do
                        begin
                            Cells[2, nRow] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                            Cells[3, nRow] := InsertBar(FieldByName('BMIN_DTE').AsString);
                            if nRow = 1 then
                                Cells[4, nRow] := InsertBar(DateToStr2(DTP1.Date))
                            else
                                Cells[4, nRow] := InsertBar(FieldByName('END_DTE').AsString);
                            Cells[5, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow]), DeleteBar(Cells[4, nRow])));
                            Cells[6, nRow] := '100';
                            Cells[7, nRow] := '0.5';
                            Cells[9, nRow] := 'A';
                            acmt := 0;
                            acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow], 0) *
                                StrToFloatDef(sg_Grid2.Cells[6, nRow], 0) *
                                StrToFloatDef(sg_Grid2.Cells[7, nRow], 0);
                            sg_Grid2.Cells[8, nRow] := FloatToStr(acmt / 100);
                            Inc(nRow);
                        end;

                        with sg_Grid2 do
                        begin
                            Cells[2, nRow2] := FieldByName('JOBTYPE_NAME').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                            Cells[3, nRow2] := InsertBar(FieldByName('AMIN_DTE').AsString);
                            Cells[4, nRow2] := InsertBar(FieldByName('BMIN_DTE').AsString);
                            Cells[5, nRow2] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow2]), DeleteBar(Cells[4, nRow2])));
                            Cells[6, nRow2] := '100';
                            Cells[7, nRow2] := '0.5';
                            Cells[9, nRow2] := 'A';
                            acmt := 0;
                            acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow2], 0) *
                                StrToFloatDef(sg_Grid2.Cells[6, nRow2], 0) *
                                StrToFloatDef(sg_Grid2.Cells[7, nRow2], 0);
                            sg_Grid2.Cells[8, nRow2] := FloatToStr(acmt / 100);
                            Inc(nRow2);
                        end;
                    end;
                end;
                Next;
            end;
        end;


                if (Trim(aQuery.FieldByName('START_DTE').AsString) > Trim(aQuery.FieldByName('MIN_DTE').AsString)) or
                    ((aQuery.FieldByName('START_DTE').AsString < aQuery.FieldByName('MIN_DTE').AsString) and
                    (aQuery.FieldByName('END_DTE').AsString > aQuery.FieldByName('MIN_DTE').AsString)) then
                begin
                    if (Apply_Date < Trim(aQuery.FieldByName('START_DTE').AsString)) or
                        ((Apply_Date > Trim(aQuery.FieldByName('START_DTE').AsString)) and (Apply_Date <
                        Trim(aQuery.FieldByName('END_DTE').AsString)))
                        then
                    begin
                        with sg_Grid2 do
                        begin
                            Cells[2, nRow] := FieldByName('JOBTYPE_NAME').AsString;
                            Cells[3, nRow] := FieldByName('POSRK_NAME').AsString;
                            if (Apply_Date > Trim(aQuery.FieldByName('START_DTE').AsString)) then
                                Cells[4, nRow] := InsertBar(Apply_Date)
                            else
                                Cells[4, nRow] := InsertBar(FieldByName('START_DTE').AsString);

                            if nRow = 1 then
                                Cells[5, nRow] := InsertBar(DateToStr2(DTP1.Date))
                            else
                                Cells[5, nRow] := InsertBar(FieldByName('END_DTE').AsString);
                            //Cells[6, nRow2] := IntToStr(Get_Wrok_YYYY(DeleteBar(Cells[4, nRow]), DeleteBar(Cells[5, nRow])));
                            Cells[6, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[4, nRow]), DeleteBar(Cells[5, nRow])));
                            Cells[7, nRow] := '100';
                            Cells[8, nRow] := '0.5';
                            Cells[10, nRow] := 'A';
                            acmt := 0;
                            acmt := StrToIntDef(sg_Grid2.Cells[6, nRow], 0) *
                                StrToFloatDef(sg_Grid2.Cells[7, nRow], 0) *
                                StrToFloatDef(sg_Grid2.Cells[8, nRow], 0);
                            sg_Grid2.Cells[9, nRow] := FloatToStr(acmt / 100);

                        end;
                        Inc(nRow);
                    end
                    else
                    begin
                        with sg_Grid2 do
                        begin
                            Cells[2, nRow2] := FieldByName('JOBTYPE_NAME').AsString;
                            Cells[3, nRow2] := FieldByName('POSRK_NAME').AsString;
                            Cells[4, nRow2] := InsertBar(FieldByName('START_DTE').AsString);

                            if nRow2 = 12 then
                                Cells[5, nRow2] := InsertBar(Apply_Date)
                            else
                                Cells[5, nRow2] := InsertBar(FieldByName('END_DTE').AsString);
                            //Cells[6, nRow2] := IntToStr(Get_Wrok_YYYY(DeleteBar(Cells[4, nRow]), DeleteBar(Cells[5, nRow])));
                            Cells[6, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[4, nRow]), DeleteBar(Cells[5, nRow])));
                            Cells[10, nRow] := 'A';
                            Cells[7, nRow] := '100';
                            Cells[8, nRow] := '0.5';
                            Cells[10, nRow] := 'A';
                            acmt := 0;
                            acmt := StrToIntDef(sg_Grid2.Cells[6, nRow2], 0) *
                                StrToFloatDef(sg_Grid2.Cells[7, nRow2], 0) *
                                StrToFloatDef(sg_Grid2.Cells[8, nRow2], 0);
                            sg_Grid2.Cells[9, nRow2] := FloatToStr(acmt / 100);
                        end;
                        Inc(nRow2);
                    end;
                end;
                Next;
            end;
}
            //초과경력...
    GetPersonData_GridDisplay2(aid);
    with sg_Grid2 do
    begin
        Cells[2, Base_Sum] := '계';
        Cells[2, Append_Sum] := '계';
    end;
    Panel1.Width := sg_Grid2.ColWidths[1] - 1;
    Panel2.Width := sg_Grid2.ColWidths[1] - 1;
    sg_Grid2.ColWidths[9] := 0;
end;



procedure TGA6200S.GetPersonData_GridDisplay2(aid: string);
var
    nRow,i: Integer;
    acmt: Double;
begin
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GAWOIWKT      ');
        Sql.Add('WHERE ID  = :ID             ');
        Sql.Add(' ORDER BY CRR_SDTE DESC    ');
        Parameters.ParamByName('ID').Value := aid;
        Open;
        if RecordCount > 0 then
        begin
            for i := Base_Sum + 1 to Append_Sum - 1 do
            begin
              if Trim(sg_Grid2.Cells[3,i]) <> '' then
                nRow := i;
            end;
            //nRow := Base_Sum + 1;
            First;
            while not Eof do
            begin
                with sg_Grid2 do
                begin
                    Cells[2, nRow] := '';
                    Cells[3, nRow] := InsertBar(FieldByName('CRR_SDTE').AsString);
                    Cells[4, nRow] := InsertBar(FieldByName('CRR_EDTE').AsString);
                    Cells[5, nRow] := IntToStr(Get_Wrok_Month(DeleteBar(Cells[3, nRow]), DeleteBar(Cells[4, nRow])));
                    Cells[6, nRow] := FieldByName('CONV_RAT').AsString;
                    Cells[7, nRow] := '0.125';
                    Cells[9, nRow] := 'B';
                    acmt := 0;
                    acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow], 0) *
                        StrToFloatDef(sg_Grid2.Cells[6, nRow], 0) *
                        StrToFloatDef(sg_Grid2.Cells[7, nRow], 0);
                    sg_Grid2.Cells[8, nRow] := FloattoStr(CeilFloat((acmt / 100),4));

                end;
                Inc(nRow);
                Next;
            end;
            with sg_Grid2 do
            begin
                Cells[2, Base_Sum] := '계';
                Cells[2, Append_Sum] := '계';
            end;
            Panel1.Width := sg_Grid2.ColWidths[1] - 1;
            Panel2.Width := sg_Grid2.ColWidths[1] - 1;
            sg_Grid2.ColWidths[9] := 0;
        end;
    end;
end;



procedure TGA6200S.sg_Grid1DblClickCell(Sender: TObject; ARow,
    ACol: Integer);
begin
    if Trim(sg_Grid1.Cells[4, ARow]) <> '' then
    begin
        with aQuery do
        begin
            Sql.Clear;
            Sql.Add('SELECT A.*,B.IN_DTE FROM GAINSAMT_VIEW A,GAINSAMT B');
            Sql.Add('WHERE A.ID = :ID ');
            Sql.Add('  AND A.ID = B.ID ');
            Parameters.ParamByName('ID').Value := Trim(sg_Grid1.Cells[4, ARow]);
            Open;
            if RecordCount > 0 then
            begin
                Edit1.Text := FieldByName('ID').AsString;
                Edit2.Text := FieldByName('NM').AsString;
                Edit3.Text := FieldByName('JOBTYPE_NAME').AsString;
                Edit4.Text := FieldByName('POSRK_NAME').AsString;
                Edit5.Text := FieldByName('IN_DTE').AsString;
                PageControl1.TabIndex := 1;
            end;
        end;
        if Open_CareApoint(Copy(DateToStr2(DTP1.Date), 1, 4), sg_Grid1.Cells[4, sg_Grid1.Row]) = '' then
        begin
            GetPersonData_GridDisplay(Trim(sg_Grid1.Cells[4, ARow]), DateTostr2(DTP1.Date));
        end
        else
        begin
            GetPersonData_GridDisplay_2(Trim(sg_Grid1.Cells[4, ARow]), Copy(DateTostr2(DTP1.Date), 1, 4));
        end;
        GridSubTotal_CalcProcedure;
    end;
end;

procedure TGA6200S.sg_Grid2DrawCell(Sender: TObject; ACol, ARow: Integer;
    Rect: TRect; State: TGridDrawState);
begin
    if (ACol > 0) then
        StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
end;

procedure TGA6200S.GradRoundBtn1Click(Sender: TObject);
begin
    if Trim(Edit1.Text) <> '' then
    begin
        GetPersonData_GridDisplay(Trim(Edit1.Text), DateTostr2(DTP1.Date));
        GridSubTotal_CalcProcedure;
    end;

end;

procedure TGA6200S.btnDelete2Click(Sender: TObject);
var
    nRow, nCol, DeleteRow: Integer;
begin
    case MessageDlg('경력 평정내역 상세내역을 삭제하시겠습니까?' + #10#13#10#13 + '삭제하면 복구할 수 없습니다.',
        mtConfirmation, [mbYes, mbNo], 0) of
        mrNo: Exit;
    end;
    if sg_Grid2.Row > 0 then
    begin
        DeleteRow := sg_Grid2.Row;
        if Trim(sg_Grid2.Cells[2, sg_Grid2.Row]) <> '' then
        begin
            sg_Grid2.ClearRows(DeleteRow, 1);
            if Trim(sg_Grid2.Cells[2, DeleteRow + 1]) <> '' then
            begin
                if DeleteRow < Base_Sum then
                begin
                    for nRow := DeleteRow to Base_Sum do
                    begin
                        for nCol := 1 to sg_Grid2.ColCount - 1 do
                        begin
                            sg_Grid2.Cells[nCol, nRow] := sg_Grid2.Cells[nCol, nRow + 1];
                        end;
                    end;
                end;
                if DeleteRow > Base_Sum then
                begin
                    for nRow := DeleteRow to Append_Sum do
                    begin
                        for nCol := 1 to sg_Grid2.ColCount - 1 do
                        begin
                            sg_Grid2.Cells[nCol, nRow] := sg_Grid2.Cells[nCol, nRow + 1];
                        end;
                    end;
                end;
            end;
        end;
    end;
    sg_Grid2.Refresh;
end;

procedure TGA6200S.Edit6KeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        if Trim(Edit6.Text) <> '' then
        begin
            with aQuery do
            begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GAINSAMT');
                Sql.Add(' WHERE (ID = :ID ');
                Sql.Add('    OR  NM = :NM )');
                Parameters.ParamByName('ID').Value := Trim(Edit6.Text);
                Parameters.ParamByName('NM').Value := Trim(Edit6.Text);
                Open;
                if RecordCount > 0 then
                begin
                    Edit6.Text := FieldByName('ID').AsString;
                    Edit7.Text := FieldByName('NM').AsString;
                    GetInsaMaster_PersonReturn(Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]), Edit6.Text);
                end
                else
                begin
                    Edit6.Text := '';
                    Edit7.Text := '';
                end;
            end;
        end;
        Key := #0;
    end;
end;

function TGA6200S.BaseApoint_SaveProcedure: Integer;
var
    nRow: Integer;
    aDate: TDate;
    aYear: string;
begin
    aYear := '1999';
    aYear := Copy(DateToStr2(DTP1.Date), 1, 4);
    Result := 0;
    //기간 확인..
    try
        for nRow := 1 to Base_Row - 1 do
        begin
            if Trim(sg_Grid2.Cells[3, nRow]) <> '' then
                aDate := StrToDate(Trim(sg_Grid2.Cells[3, nRow]));
            if Trim(sg_Grid2.Cells[4, nRow]) <> '' then
                aDate := StrToDate(Trim(sg_Grid2.Cells[4, nRow]));
        end;
    except on E: Exception do
        begin
            ShowMessage('경력 기간 내역 부족으로 인하여 저장할 수 가 없습니다.');
            Result := -1;
            Exit;
        end;
    end;
    try
        with aQuery do
        begin
        //기존내역 삭제
            Sql.Clear;
            Sql.Add('DELETE FROM GACARRDT');
            Sql.Add('WHERE YEAR = :YEAR');
            Sql.Add('  AND ID   = :ID');
            Parameters.ParamByName('YEAR').Value := aYear;
            Parameters.ParamByName('ID').Value := Edit1.Text;
            ExecSql;
        end;
        Panel3.Visible := True;
        Label17.Caption := '기본 경력 평정내역을 저장 중 입니다.';
        ProgressBar1.Position := 0;
        ProgressBar1.Max := sg_Grid2.RowCount - 1;
        for nRow := 1 to Base_Row - 1 do
        begin
            if Trim(sg_Grid2.Cells[4, nRow]) <> '' then
            begin
                with aQuery do
                begin
                    Sql.Clear;
                    Sql.Add('INSERT INTO GACARRDT (');
                    Sql.Add('YEAR,ID,SEQ,JOB_TYPE,WORK_FDTE,WORK_EDTE, ');
                    Sql.Add('WORK_MMMM,APLY_RATE,APLY_VALE,EDIT_DT,EDIT_ID) ');
                    Sql.Add('VALUES (:YEAR,:ID,:SEQ,:JOBTYPE_CD,:WORK_FDTE,:WORK_EDTE, ');
                    Sql.Add(':WORK_MMMM,:APLY_RATE,:APLY_VALE,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID) ');
                    Parameters.ParamByName('YEAR').Value := aYear;
                    Parameters.ParamByName('ID').Value := Edit1.Text;
                    Parameters.ParamByName('SEQ').Value := nRow;
                    Parameters.ParamByName('JOBTYPE_CD').Value := Trim(sg_Grid2.Cells[2, nRow]);
                    Parameters.ParamByName('WORK_FDTE').Value := DeleteBar(Trim(sg_Grid2.Cells[3, nRow]));
                    Parameters.ParamByName('WORK_EDTE').Value := DeleteBar(Trim(sg_Grid2.Cells[4, nRow]));
                    Parameters.ParamByName('WORK_MMMM').Value := StrToFloatDef(Trim(sg_Grid2.Cells[5, nRow]), 0);
                    Parameters.ParamByName('APLY_RATE').Value := StrToFloatDef(Trim(sg_Grid2.Cells[6, nRow]), 0);
                    Parameters.ParamByName('APLY_VALE').Value := StrToFloatDef(Trim(sg_Grid2.Cells[7, nRow]), 0);
                    Parameters.ParamByName('EDIT_ID').Value := sUserID;
                    ExecSql;
                end;
            end;
            ProgressBar1.Position := nRow;
            Application.ProcessMessages;
        end;
    except on E: Exception do
        begin
            ShowMessage('기본경력 저장 중 오류가 발생하였습니다.');
            Result := -1;
            Panel3.Visible := False;
            Exit;
        end;
    end;
    Panel3.Visible := False;
end;


function TGA6200S.AppendApoint_SaveProcedure: Integer;
var
    nRow: Integer;
    aDate: TDate;
    aYear: string;
begin
    aYear := '1999';
    aYear := Copy(DateToStr2(DTP1.Date), 1, 4);
    Result := 0;
    //기간 확인..
    try
        for nRow := Base_Sum + 1 to Append_Sum - 1 do
        begin
            if Trim(sg_Grid2.Cells[3, nRow]) <> '' then
                aDate := StrToDate(Trim(sg_Grid2.Cells[3, nRow]));
            if Trim(sg_Grid2.Cells[4, nRow]) <> '' then
                aDate := StrToDate(Trim(sg_Grid2.Cells[4, nRow]));
        end;
    except on E: Exception do
        begin
            ShowMessage('경력 기간 내역 부족으로 인하여 저장할 수 가 없습니다.');
            Result := -1;
            Exit;
        end;
    end;
    try
        Panel3.Visible := True;
        ProgressBar1.Position := 0;
        Label17.Caption := '초과 경력 평정내역을 저장 중 입니다.';
        ProgressBar1.Max := sg_Grid2.RowCount - 1;
        for nRow := Base_Sum + 1 to Append_Sum - 1 do
        begin
            if Trim(sg_Grid2.Cells[4, nRow]) <> '' then
            begin
                with aQuery do
                begin
                    Sql.Clear;
                    Sql.Add('INSERT INTO GACARRDT (');
                    Sql.Add('YEAR,ID,SEQ,JOB_TYPE,WORK_FDTE,WORK_EDTE, ');
                    Sql.Add('WORK_MMMM,APLY_RATE,APLY_VALE,EDIT_DT,EDIT_ID) ');
                    Sql.Add('VALUES (:YEAR,:ID,:SEQ,:JOBTYPE_CD,:WORK_FDTE,:WORK_EDTE, ');
                    Sql.Add(':WORK_MMMM,:APLY_RATE,:APLY_VALE,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID) ');
                    Parameters.ParamByName('YEAR').Value := aYear;
                    Parameters.ParamByName('ID').Value := Edit1.Text;
                    Parameters.ParamByName('SEQ').Value := nRow;
                    Parameters.ParamByName('JOBTYPE_CD').Value := Trim(sg_Grid2.Cells[2, nRow]);
                    Parameters.ParamByName('WORK_FDTE').Value := DeleteBar(Trim(sg_Grid2.Cells[3, nRow]));
                    Parameters.ParamByName('WORK_EDTE').Value := DeleteBar(Trim(sg_Grid2.Cells[4, nRow]));
                    Parameters.ParamByName('WORK_MMMM').Value := StrToFloat(Trim(sg_Grid2.Cells[5, nRow]));
                    Parameters.ParamByName('APLY_RATE').Value := StrToFloat(Trim(sg_Grid2.Cells[6, nRow]));
                    Parameters.ParamByName('APLY_VALE').Value := StrToFloat(Trim(sg_Grid2.Cells[7, nRow]));
                    Parameters.ParamByName('EDIT_ID').Value := sUserID;
                    ExecSql;
                end;
                ProgressBar1.Position := nRow;
                Application.ProcessMessages;
            end;
        end;
    except on E: Exception do
        begin
            ShowMessage('초과경력 저장 중 오류가 발생하였습니다.');
            Result := -1;
            Panel3.Visible := False;
            Exit;
        end;
    end;
    Panel3.Visible := False;
end;


procedure TGA6200S.GradRoundBtn4Click(Sender: TObject);
var
    nRet: Integer;
begin
    begin_work(aQuery);
    nRet := MasterApoint_SaveProcedure(sg_Grid1.Row);
    if nRet < 0 then
    begin
        rollback_work(aQuery);
        Exit;
    end;
    nRet := BaseApoint_SaveProcedure;
    if nRet < 0 then
    begin
        rollback_work(aQuery);
        Exit;
    end;
    nRet := AppendApoint_SaveProcedure;
    if nRet < 0 then
    begin
        rollback_work(aQuery);
        Exit;
    end;
    commit_work(aQuery);
    ShowMessage('저장 완료하였습니다.');
end;


function TGA6200S.Open_CareApoint(sYear, sid: string): string;
begin
    Result := '';
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT A.ID FROM GACARRMT A,GACARRDT B ');
        Sql.Add('WHERE A.YEAR = :YEAR');
        Sql.Add('  AND A.ID   = :ID');
        Sql.Add('  AND A.ID   = B.ID');
        Sql.Add('  AND A.YEAR = B.YEAR');
        Parameters.ParamByName('YEAR').Value := sYear;
        Parameters.ParamByName('ID').Value := sid;
        Open;
        Result := Fields[0].AsString;
    end;
end;

procedure TGA6200S.GetPersonData_GridDisplay_2(sid, sYear: string);
var
    nRow: Integer;
    acmt: Double;
begin
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GACARRDT ');
        Sql.Add('WHERE YEAR = :YEAR');
        Sql.Add('  AND ID   = :ID');
        Parameters.ParamByName('ID').Value := sid;
        Parameters.ParamByName('YEAR').Value := sYear;
        Open;
        if RecordCount > 0 then
        begin
            First;
            while not Eof do
            begin
                nRow := FieldByName('SEQ').AsInteger;
                with sg_Grid2 do
                begin
                    Cells[2, nRow] := FieldByName('JOB_TYPE').AsString;
                    Cells[3, nRow] := InsertBar(FieldByName('WORK_FDTE').AsString);
                    Cells[4, nRow] := InsertBar(FieldByName('WORK_EDTE').AsString);
                    Cells[5, nRow] := FieldByName('WORK_MMMM').AsString;
                    Cells[6, nRow] := FieldByName('APLY_RATE').AsString;
                    Cells[7, nRow] := FieldByName('APLY_VALE').AsString;
                    Cells[9, nRow] := 'B';
                    acmt := 0;
                    acmt := StrToFloatDef(sg_Grid2.Cells[5, nRow], 0) *
                        StrToFloatDef(sg_Grid2.Cells[6, nRow], 0) *
                        StrToFloatDef(sg_Grid2.Cells[7, nRow], 0);
                    sg_Grid2.Cells[8, nRow] := FloattoStr(CeilFloat((acmt / 100),4));

                end;
                Next;
            end;
            with sg_Grid2 do
            begin
                Cells[2, Base_Sum] := '계';
                Cells[2, Append_Sum] := '계';
            end;
            Panel1.Width := sg_Grid2.ColWidths[1] - 1;
            Panel2.Width := sg_Grid2.ColWidths[1] - 1;
            sg_Grid2.ColWidths[9] := 0;
        end;
    end;
end;


function TGA6200S.Open_CareMApoint(sYear, sid: string): string;
begin
    Result := '';
    with aQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ID FROM GACARRMT ');
        Sql.Add('WHERE YEAR = :YEAR');
        Sql.Add('  AND ID   = :ID');
        Parameters.ParamByName('YEAR').Value := sYear;
        Parameters.ParamByName('ID').Value := sid;
        Open;
        Result := Fields[0].AsString;
    end;
end;




function TGA6200S.MasterApoint_SaveProcedure(KRow: Integer): Integer;
var
    nRow: Integer;
    aDate: TDate;
    aYear: string;
begin
    aYear := '1999';
    aYear := Copy(DateToStr2(DTP1.Date), 1, 4);
    Result := 0;
    Panel3.Visible := True;
    Label17.Caption := '경력 평정내역을 저장 중 입니다.';
    ProgressBar1.Position := 0;
    ProgressBar1.Max := sg_Grid1.RowCount - 1;
    try
        if KRow = 0 then
        begin
            for nRow := 2 to sg_Grid1.RowCount - 1 do
            begin
                if Trim(sg_Grid1.Cells[4, nRow]) <> '' then
                begin
                //기존내역 삭제
                    with aQuery do
                    begin
                        Sql.Clear;
                        Sql.Add('DELETE FROM GACARRMT');
                        Sql.Add('WHERE YEAR = :YEAR');
                        Sql.Add('  AND ID   = :ID');
                        Parameters.ParamByName('YEAR').Value := aYear;
                        Parameters.ParamByName('ID').Value := sg_Grid1.Cells[4, nRow];
                        ExecSql;
                        Sql.Clear;
                        Sql.Add('INSERT INTO GACARRMT (');
                        Sql.Add('YEAR,ID,DEPT_CD,JOBTYPE_CD,POSRK_CD,BASE_WORK,EXCE_WORK,COMP_JOBY,COMP_ID, ');
                        Sql.Add('APLY_JOBY,APLY_ID,EDIT_DT,EDIT_ID ) VALUES ( ');
                        Sql.Add(':YEAR,:ID,:DEPT_CD,:JOBTYPE_CD,:POSRK_CD,:BASE_WORK,:EXCE_WORK,:COMP_JOBY,:COMP_ID, ');
                        Sql.Add(':APLY_JOBY,:APLY_ID,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID )  ');
                        Parameters.ParamByName('YEAR').Value := aYear;
                        Parameters.ParamByName('ID').Value := Trim(sg_Grid1.Cells[4, nRow]);
                        Parameters.ParamByName('DEPT_CD').Value := Return_DeptCD(Trim(sg_Grid1.Cells[1, nRow]));
                        Parameters.ParamByName('JOBTYPE_CD').Value := Return_Master_cd(Trim(sg_Grid1.Cells[2, nRow]), '005', 'C');
                        Parameters.ParamByName('POSRK_CD').Value := Return_Master_cd(Trim(sg_Grid1.Cells[3, nRow]), '007', 'C');
                        Parameters.ParamByName('BASE_WORK').Value := StrToFloatDef(Trim(sg_Grid1.Cells[6, nRow]), 0);
                        Parameters.ParamByName('EXCE_WORK').Value := StrToFloatDef(Trim(sg_Grid1.Cells[7, nRow]), 0);
                        Parameters.ParamByName('COMP_JOBY').Value := Return_String_Value(Trim(sg_Grid1.Cells[9, nRow]));
                        Parameters.ParamByName('COMP_ID').Value := Return_String_Value(sg_Grid1.Cells[10, nRow]);
                        Parameters.ParamByName('APLY_JOBY').Value := Return_String_Value(Trim(sg_Grid1.Cells[11, nRow]));
                        Parameters.ParamByName('APLY_ID').Value := Return_String_Value(sg_Grid1.Cells[12, nRow]);
                        Parameters.ParamByName('EDIT_ID').Value := sUserID;
                        ExecSql;
                    end;
                    ProgressBar1.Position := nRow;
                    Application.ProcessMessages;
                end;
            end;
        end
        else
        begin
            if Trim(sg_Grid1.Cells[4, KRow]) <> '' then
            begin
                //기존내역 삭제
                with aQuery do
                begin
                    Sql.Clear;
                    Sql.Add('DELETE FROM GACARRMT');
                    Sql.Add('WHERE YEAR = :YEAR');
                    Sql.Add('  AND ID   = :ID');
                    Parameters.ParamByName('YEAR').Value := aYear;
                    Parameters.ParamByName('ID').Value := sg_Grid1.Cells[4, KRow];
                    ExecSql;
                    Sql.Clear;
                    Sql.Add('INSERT INTO GACARRMT (');
                    Sql.Add('YEAR,ID,DEPT_CD,JOBTYPE_CD,POSRK_CD,BASE_WORK,EXCE_WORK,COMP_JOBY,COMP_ID, ');
                    Sql.Add('APLY_JOBY,APLY_ID,EDIT_DT,EDIT_ID ) VALUES ( ');
                    Sql.Add(':YEAR,:ID,:DEPT_CD,:JOBTYPE_CD,:POSRK_CD,:BASE_WORK,:EXCE_WORK,:COMP_JOBY,:COMP_ID, ');
                    Sql.Add(':APLY_JOBY,:APLY_ID,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID )  ');
                    Parameters.ParamByName('YEAR').Value := aYear;
                    Parameters.ParamByName('ID').Value := Trim(sg_Grid1.Cells[4, KRow]);
                    Parameters.ParamByName('DEPT_CD').Value := Return_DeptCD(Trim(sg_Grid1.Cells[1, KRow]));
                    Parameters.ParamByName('JOBTYPE_CD').Value := Return_Master_cd(Trim(sg_Grid1.Cells[2, KRow]), '005', 'C');
                    Parameters.ParamByName('POSRK_CD').Value := Return_Master_cd(Trim(sg_Grid1.Cells[3, KRow]), '007', 'C');
                    Parameters.ParamByName('BASE_WORK').Value := StrToFloatDef(Trim(sg_Grid1.Cells[6, KRow]), 0);
                    Parameters.ParamByName('EXCE_WORK').Value := StrToFloatDef(Trim(sg_Grid1.Cells[7, KRow]), 0);
                    Parameters.ParamByName('COMP_JOBY').Value := Return_String_Value(Trim(sg_Grid1.Cells[9, KRow]));
                    Parameters.ParamByName('COMP_ID').Value := Return_String_Value(sg_Grid1.Cells[10, KRow]);
                    Parameters.ParamByName('APLY_JOBY').Value := Return_String_Value(Trim(sg_Grid1.Cells[11, KRow]));
                    Parameters.ParamByName('APLY_ID').Value := Return_String_Value(sg_Grid1.Cells[12, KRow]);
                    Parameters.ParamByName('EDIT_ID').Value := sUserID;
                    ExecSql;
                end;
                ProgressBar1.Position := sg_Grid1.RowCount - 1;
                Application.ProcessMessages;
            end;
        end;
    except on E: Exception do
        begin
            ShowMessage('!  경력평정표 저장 중 오류가 발생하였습니다. !');
            Panel3.Visible := False;
            Result := -1;
        end;
    end;
    Panel3.Visible := False;
end;



procedure TGA6200S.sg_Grid2CellValidate(Sender: TObject; ACol,
    ARow: Integer; var Value: string; var Valid: Boolean);
var
    acmt: Double;
begin
    acmt := 0;
    case ACol of
        7, 5, 6:
            begin
                acmt := StrToFloatDef(sg_Grid2.Cells[7, ARow], 0) *
                    StrToFloatDef(sg_Grid2.Cells[5, ARow], 0) *
                    StrToFloatDef(sg_Grid2.Cells[6, ARow], 0);
                sg_Grid2.Cells[8, ARow] := FloattoStr(CeilFloat((acmt / 100),4));
                GridSubTotal_CalcProcedure;
            end;
    end;
end;



procedure TGA6200S.GridSubTotal_CalcProcedure;
var
    nRow: Integer;
    nCalc1, nCalc2: Double;
begin
    nCalc1 := 0;
    for nRow := 1 to Base_Sum - 1 do
    begin
        nCalc1 := nCalc1 + StrToFloatDef(sg_Grid2.Cells[8, nRow], 0)
    end;
    sg_Grid2.Cells[8, Base_Sum] := FloatToStr(nCalc1);

    sg_Grid1.Cells[6, sg_Grid1.Row] := FloatToStr(nCalc1);

    nCalc2 := 0;
    for nRow := Base_Sum + 1 to Append_Sum - 1 do
    begin
        nCalc2 := nCalc2 + StrToFloatDef(sg_Grid2.Cells[8, nRow], 0)
    end;
    sg_Grid2.Cells[8, Append_Sum] := FloatToStr(nCalc2);

    sg_Grid1.Cells[7, sg_Grid1.Row] := FloatToStr(nCalc2);
    sg_Grid1.Cells[8, sg_Grid1.Row] := FloatToStr(nCalc1 + nCalc2);
end;


procedure TGA6200S.sg_Grid2GetEditorType(Sender: TObject; ACol,
    ARow: Integer; var AEditor: TEditorType);
begin
{
    if ARow > 0 then
    begin
        if (ARow <> Base_Row) and (ARow <> Append_Row) then
        begin
            if ACol = 2 then
            begin
                aEditor := edComboList;
                with aQuery do
                begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM CCCODEST');
                    Sql.Add(' WHERE CODEGUBN = ''005'' ');
                    Open;
                    sg_grid2.ClearComboString;
                    sg_grid2.AddComboString(' ');
                    First;
                    while not Eof do
                    begin
                        //sg_grid2.AddComboString(Trim(FieldByName('CCD').AsString) + '/' + Trim(FieldByName('CODNAME').AsString));
                        sg_grid2.AddComboString(Trim(FieldByName('CODNAME').AsString));
                        Next;
                    end;
                end;
            end
            else if ACol = 3 then
            begin
                aEditor := edComboList;
                with aQuery do
                begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM CCCODEST');
                    Sql.Add(' WHERE CODEGUBN = ''007'' ');
                    Open;
                    sg_grid2.ClearComboString;
                    sg_grid2.AddComboString(' ');
                    First;
                    while not Eof do
                    begin
                        //sg_grid2.AddComboString(Trim(FieldByName('CCD').AsString) + '/' + Trim(FieldByName('CODNAME').AsString));
                        sg_grid2.AddComboString(Trim(FieldByName('CODNAME').AsString));
                        Next;
                    end;
                end;
            end;
        end;
    end;
}
end;

procedure TGA6200S.GradRoundBtn3Click(Sender: TObject);
var
    nRet: Integer;
begin
    begin_work(aQuery);
    nRet := MasterApoint_SaveProcedure(0);
    if nRet < 0 then
    begin
        rollback_work(aQuery);
        Exit;
    end;
    commit_work(aQuery);
    ShowMessage('저장 완료하였습니다.');
end;

procedure TGA6200S.sg_Grid1CellValidate(Sender: TObject; ACol,
    ARow: Integer; var Value: string; var Valid: Boolean);
var
    acmt: Double;
    nCol: Integer;
    sString: string;
begin
    if (ARow > 0) and (Valid) then
    begin
        acmt := 0;
        case ACol of
            6, 7:
                begin
                    acmt := StrToFloatDef(sg_Grid1.Cells[6, ARow], 0) + StrToFloatDef(sg_Grid1.Cells[7, ARow], 0);
                    sg_Grid1.Cells[8, ARow] := FloattoStr(CeilFloat((acmt / 100),4));
                end;
            9, 11:
                begin
                    sString := Return_String_Value(Value);
                    sg_Grid1.Cells[ACol + 1, ARow] := Return_ID(sString);
                end;
        end;
{
        for nCol := 0 to sg_grid1.ColCount - 1 do
        begin
            AutoSizeGridColumnSync(sg_grid1, nCol);
        end;
       }
    end;
end;

procedure TGA6200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    GA6200S := nil;
end;

procedure TGA6200S.btnDelete1Click(Sender: TObject);
var
    aYear: string;
begin
    case MessageDlg('경력 평정내역을 삭제하시겠습니까?' + #10#13#10#13 + '삭제하면 복구할 수 없습니다.',
        mtConfirmation, [mbYes, mbNo], 0) of
        mrNo: Exit;
    end;
    if Trim(sg_Grid1.Cells[4, sg_Grid1.Row]) <> '' then
    begin
        try
            sg_Grid1.RemoveRows(sg_Grid1.Row, 1);
            sg_Grid1.Refresh;
            aYear := '2999';
            aYear := Copy(DateToStr2(DTP1.Date), 1, 4);
            begin_work(aQuery);
            with aQuery do
            begin
                Sql.Clear;
                Sql.Add('DELETE FROM GACARRMT');
                Sql.Add('WHERE YEAR = :YEAR');
                Sql.Add('  AND ID   = :ID');
                Parameters.ParamByName('YEAR').Value := aYear;
                Parameters.ParamByName('ID').Value := sg_Grid1.Cells[4, sg_Grid1.Row];
                ExecSql;
                Sql.Clear;
                Sql.Add('DELETE FROM GACARRDT');
                Sql.Add('WHERE YEAR = :YEAR');
                Sql.Add('  AND ID   = :ID');
                Parameters.ParamByName('YEAR').Value := aYear;
                Parameters.ParamByName('ID').Value := sg_Grid1.Cells[4, sg_Grid1.Row];
                ExecSql;
            end;
            Grid_Setting_Procedure2;
            if sg_Grid1.RowCount < 3 then sg_Grid1.RowCount := 5;
        except on E: Exception do
            begin
                rollback_work(aQuery);
                ShowMessage('!  경력평정표 삭제 중 오류가 발생하였습니다. !');
            end;
        end;
        commit_work(aQuery);
        ShowMessage('!  경력평정표 삭제 하였습니다. !');
    end;
end;


procedure TGA6200S.sg_Grid1GetEditorType(Sender: TObject; ACol,
    ARow: Integer; var AEditor: TEditorType);
begin
    if ARow > 0 then
    begin
        case ACol of
            9, 11:
                begin
                    aEditor := edComboList;
                    with aQuery do
                    begin
                        Sql.Clear;
                        Sql.Add(' SELECT A.DUTY_CD1 CCD,CODNAME FROM GAINSAMT A,  ');
                        Sql.Add(' (SELECT * FROM CCCODEST WHERE CODEGUBN = ''008'') B');
                        Sql.Add(' WHERE DEPT_CD = ''22BA'' ');
                        Sql.Add('   AND RTRIM(DUTY_CD1) IS NOT NULL ');
                        Sql.Add('   AND RTRIM(RET_DTE) IS NULL ');
                        Sql.Add('   AND A.DUTY_CD1 = CCD ');
                        Open;
                        sg_grid1.ClearComboString;
                        sg_grid1.AddComboString(' ');
                        First;
                        while not Eof do
                        begin
                            sg_grid1.AddComboString(Trim(FieldByName('CCD').AsString) + '/' + Trim(FieldByName('CODNAME').AsString));
                            Next;
                        end;
                    end;
                end;
        end;
    end;
end;


function TGA6200S.Return_String_Value(sString: string): string;
var
    List: TStringList;
    i: Integer;
    iResult: string;
begin
    List := TStringList.Create;
    Split(sString, '/', List);
    Memo1.Lines.Assign(List);
    List.Free;
    Result := Memo1.Lines.Strings[0];
end;





function TGA6200S.Return_ID(sduty_cd: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ID + ''/'' + NM NAME FROM GAINSAMT ');
        Sql.Add(' WHERE DUTY_CD1 = ' + QuotedStr(sduty_cd) + ' ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


procedure TGA6200S.GradRoundBtn2Click(Sender: TObject);
var
    aYear: string;
    nRow: Integer;
begin
    case MessageDlg('경력 평정내역을 삭제하시겠습니까?' + #10#13#10#13 + '삭제하면 복구할 수 없습니다.',
        mtConfirmation, [mbYes, mbNo], 0) of
        mrNo: Exit;
    end;
    aYear := '2999';
    aYear := Copy(DateToStr2(DTP1.Date), 1, 4);
    begin_work(aQuery);
    Panel3.Visible := True;
    Label17.Caption := '경력 평정내역을 삭제 중 입니다.';
    ProgressBar1.Position := 0;
    ProgressBar1.Max := sg_Grid1.RowCount - 1;
    try
        for nRow := 2 to sg_Grid1.RowCount - 1 do
        begin
            if Trim(sg_Grid1.Cells[4, nRow]) <> '' then
            begin
                with aQuery do
                begin
                    Sql.Clear;
                    Sql.Add('DELETE FROM GACARRMT');
                    Sql.Add('WHERE YEAR = :YEAR');
                    Sql.Add('  AND ID   = :ID');
                    Parameters.ParamByName('YEAR').Value := aYear;
                    Parameters.ParamByName('ID').Value := sg_Grid1.Cells[4, nRow];
                    ExecSql;
                    Sql.Clear;
                    Sql.Add('DELETE FROM GACARRDT');
                    Sql.Add('WHERE YEAR = :YEAR');
                    Sql.Add('  AND ID   = :ID');
                    Parameters.ParamByName('YEAR').Value := aYear;
                    Parameters.ParamByName('ID').Value := sg_Grid1.Cells[4, nRow];
                    ExecSql;
                end;
            end;
            ProgressBar1.Position := nRow;
        end;
    except on E: Exception do
        begin
            rollback_work(aQuery);
            ShowMessage('!  경력평정표 삭제 중 오류가 발생하였습니다. !');
            Panel3.Visible := False;
            Exit;
        end;
    end;
    commit_work(aQuery);
    ShowMessage('!  경력평정표 삭제 하였습니다. !');
    Panel3.Visible := False;
    Grid_Setting_Procedure;
    Grid_Setting_Procedure2;
end;

end.

