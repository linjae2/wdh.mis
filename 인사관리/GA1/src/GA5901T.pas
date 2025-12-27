// 프로그램명 : 년월차작업(GA5900S)
unit GA5901T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls, Mask, DBCtrls, ComCtrls, Buttons, Grids, DBGrids, Db,
    DBClient, DBGridEH, Spin, Variants, ADODB, BaseGrid, AdvGrid,
    AdvCombo, ColCombo, UltraGrid, sButtonControl, sCustomButton, Gauges,
    GradRoundBtn, ImgList, AdvObj;

type
    TGA5901S = class(TForm)
        DS2: TDataSource;
        PageControl1: TPageControl;
        TabSheet3: TTabSheet;
        Panel1: TPanel;
        GroupBox1: TGroupBox;
        Label13: TLabel;
        Label2: TLabel;
        Label1: TLabel;
        rg_1: TRadioGroup;
        se_Year: TSpinEdit;
        Panel4: TPanel;
        rg_2: TRadioGroup;
        CDSet2: TADOQuery;
        tmp_ALL: TADOQuery;
        tmp_ALLID: TStringField;
        tmp_ALLIN_DTE: TStringField;
        tmp_ALLRET_DTE: TStringField;
        tmp_ALLJOBTYPE_CD: TStringField;
        tmp_ALLPOSRK_CD: TStringField;
        tmp_ALLDEPT_CD: TStringField;
        tmp_ALLCOST_UNT_CD: TStringField;
        tmp_ALLPTM_WKTM: TBCDField;
        tmp_ALLDTE01: TIntegerField;
        tmp_ALLDTE02: TIntegerField;
        tmp_ALLDTE03: TIntegerField;
        tmp_ALLDTE04: TIntegerField;
        tmp_ALLDTE05: TIntegerField;
        tmp_ALLDTE06: TIntegerField;
        tmp_ALLDTE07: TIntegerField;
        tmp_ALLDTE08: TIntegerField;
        tmp_ALLDTE09: TIntegerField;
        tmp_ALLDTE10: TIntegerField;
        tmp_ALLDTE11: TIntegerField;
        tmp_ALLDTE12: TIntegerField;
        tmp_ALLYMVAC_USE: TIntegerField;
        tmp_ALLYRVAC_USE: TIntegerField;
        tmp_ALLWORK_TERM: TIntegerField;
        tmp_ALLYYYY: TStringField;
        tmp_UPDATE: TADOQuery;
        stgrid1: TAdvStringGrid;
        cb_deptcd: TColumnComboBox;
        Search_Query: TADOQuery;
        Temp_Query: TADOQuery;
        StatusBar1: TStatusBar;
        DataSource1: TDataSource;
        SaveDialog1: TSaveDialog;
        Memo1: TMemo;
        AllDelete: TCheckBox;
        Work_Year: TListBox;
        TabSheet1: TTabSheet;
        TabSheet2: TTabSheet;
        Panel5: TPanel;
        Label3: TLabel;
        Year1: TSpinEdit;
        Label4: TLabel;
        Panel6: TPanel;
        Label5: TLabel;
        Label6: TLabel;
        Year2: TSpinEdit;
        sg_Grid1: TAdvStringGrid;
        Memo2: TMemo;
        ListBox1: TListBox;
        sg_Grid2: TAdvStringGrid;
        Memo3: TMemo;
        ListBox2: TListBox;
        Panel11: TPanel;
        Panel12: TPanel;
        Panel13: TPanel;
        Panel14: TPanel;
        Panel15: TPanel;
        Panel16: TPanel;
        Label14: TLabel;
        Label15: TLabel;
        Label16: TLabel;
        Label17: TLabel;
        Panel17: TPanel;
        Panel18: TPanel;
        Panel19: TPanel;
        btnsearch1: TGradRoundBtn;
        ImageList1: TImageList;
        GradRoundBtn1: TGradRoundBtn;
        btnInsert1: TGradRoundBtn;
        GradRoundBtn2: TGradRoundBtn;
        btnDelete1: TGradRoundBtn;
        btnDelete2: TGradRoundBtn;
        GradRoundBtn3: TGradRoundBtn;
        GradRoundBtn4: TGradRoundBtn;
        GradRoundBtn5: TGradRoundBtn;
        GradRoundBtn6: TGradRoundBtn;
        GradRoundBtn7: TGradRoundBtn;
        GradRoundBtn8: TGradRoundBtn;
        GradRoundBtn9: TGradRoundBtn;
        GradRoundBtn10: TGradRoundBtn;
        GradRoundBtn11: TGradRoundBtn;
        GradRoundBtn12: TGradRoundBtn;
        GradRoundBtn13: TGradRoundBtn;
        GradRoundBtn14: TGradRoundBtn;
        Panel2: TPanel;
        Gauge1: TGauge;
        Panel3: TPanel;
        Label10: TLabel;
        Label12: TLabel;
        Animate1: TAnimate;
        GradRoundBtn15: TGradRoundBtn;
        GradRoundBtn16: TGradRoundBtn;
        procedure bbt_closeClick(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure BitBtn1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure cbb_DeptChange(Sender: TObject);
        procedure CDSet2CalcFields(DataSet: TDataSet);
        procedure CDSet1CalcFields(DataSet: TDataSet);
        procedure CDSet3CalcFields(DataSet: TDataSet);
        procedure cbx_Dept_cdClick(Sender: TObject);
        procedure stgrid1DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
        procedure stgrid2DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
        procedure stgrid1CanEditCell(Sender: TObject; ARow, ACol: Integer;var CanEdit: Boolean);
        procedure stgrid1CellValidate(Sender: TObject; ACol, ARow: Integer;  var Value: string; var Valid: Boolean);
        procedure sBitBtn5Click(Sender: TObject);
        procedure sBitBtn8Click(Sender: TObject);
        procedure stgrid1ClickSort(Sender: TObject; ACol: Integer);
        procedure FormKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
        procedure stgrid1GetAlignment(Sender: TObject; ARow, ACol: Integer;
                                      var HAlign: TAlignment; var VAlign: TVAlignment);
        procedure sg_Grid1GetAlignment(Sender: TObject; ARow, ACol: Integer;
                                      var HAlign: TAlignment; var VAlign: TVAlignment);
        procedure sg_Grid2GetAlignment(Sender: TObject; ARow, ACol: Integer;
                                      var HAlign: TAlignment; var VAlign: TVAlignment);
        procedure sg_Grid1GetEditMask(Sender: TObject; ACol, ARow: Integer;  var Value: string);
        procedure btnsearch1Click(Sender: TObject);
        procedure btnInsert1Click(Sender: TObject);
        procedure sg_Grid1CanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
        procedure btnDelete2Click(Sender: TObject);
        procedure GradRoundBtn3Click(Sender: TObject);
        procedure GradRoundBtn5Click(Sender: TObject);
        procedure GradRoundBtn7Click(Sender: TObject);
        procedure GradRoundBtn14Click(Sender: TObject);
        procedure GradRoundBtn13Click(Sender: TObject);
        procedure GradRoundBtn12Click(Sender: TObject);
        procedure GradRoundBtn11Click(Sender: TObject);
        procedure GradRoundBtn9Click(Sender: TObject);
        procedure sg_Grid1CellValidate(Sender: TObject; ACol, ARow: Integer;var Value: string; var Valid: Boolean);
        procedure sg_Grid2GetEditMask(Sender: TObject; ACol, ARow: Integer; var Value: string);
        procedure sg_Grid1KeyPress(Sender: TObject; var Key: Char);
        procedure GradRoundBtn15Click(Sender: TObject);
        procedure GradRoundBtn16Click(Sender: TObject);
        procedure GradRoundBtn8Click(Sender: TObject);
    private
        gbTimeCnt: Integer;
        vaID: Variant;
        ROWCNT: string;
        sFlag: string;
        SeqCaption, SeqName, Index_String: string; {출력순서를 받기위한 변수}

      { Private declarations }
        procedure Grid_Setting_Procedure;
        procedure Tab_Grid_Display(gubn: string);
        procedure Tab1_Display;
        procedure Tab2_Display;


        function year_month_compute: Boolean;
        function year_month_compute1: Boolean;
        function del_man_year(sa_ID: string): Boolean;
        function del_year: Boolean;
        procedure AllDelete_DataSet_Procedure;
        procedure prc_Clear_Var; //변수 clear
        procedure Clear_AdvString_Grid; //Grid clear
        function year_month_compute_2(SID: string): Boolean;
        function Month_Use_Day(SID, SDTE, EDTE, MAX_MONTH: string): Integer;
        procedure GetWork_Procedure;
        procedure Update_DataSet_Procedure(
                                            ID  ,
                                            CVAC,
                                            MVAC,
                                            UVAC,
                                            YRVAC_PYDY,
                                            YMVAC_PYDY: string);
        function Insert_DataSet_Procedure(
                                            ID  ,
                                            CVAC,        //보존
                                            MVAC,        //누진
                                            YRVAC_PYDY,  //연차
                                            UVAC,        //사용
                                            YMVAC_PYDY: string): Integer; //지급

      /// 근속 년수를 구하는 함수..
        function Fn_GetWorkYear_id(indte, Curdte: string): Integer;
      //보존일수 계산...
        function Calc_Repair_Day(sid: string; nCnt: Integer): string;
        function Calc_Repair_Day2(sid, syear: string): Integer;
        function year_month_man_compute(sa_ID: string): Integer;
        function Get_YearWorkRepaceDate(sid: string): Integer;
        function WorkYear_Setting(aIndte: string): Integer;
        procedure ChangeGrid_Update(sValue: string; sGrid: TAdvStringGrid);
        function GetWorkYearCnt_YYYYMM(Year, sgubn, rgubn, sIndte: string): Integer;

    public
      { Public declarations }
    end;

var
    GA5901S: TGA5901S;

const
    DeFault_YearValue  = 10;
    DeFault_MonthValue = 15;


implementation
uses
    GA1000T, GA1001T, GA0800T, GA8310B, GADMCOT, mUtils    ;

{$R *.DFM}

procedure TGA5901S.Grid_Setting_Procedure;
begin
    AutoClearGrid3(sg_Grid1);
    AutoClearGrid2(sg_Grid2);
end;



procedure TGA5901S.FormShow(Sender: TObject);
begin
    try
        Screen.Cursor := crHourGlass;
        PageControl1.ActivePageIndex := 0;
      //----------------------------------------------------------------------
      // Description	: 공통부서테이블을 조회한다.(인사사용만)
      // Relational Table: CCDEPART
      //----------------------------------------------------------------------
        with Search_Query do
        begin
            Sql.Clear;
            Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
            Sql.Add('  WHERE GA_YN IS NOT NULL ');
            Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
            Open;
            cb_deptcd.ComboItems.Clear;
            First;
            while not Eof do
            begin
                with cb_deptcd.ComboItems.Add do
                begin
                    Strings.Add(FieldByName('DEPT_NM').AsString);
                    Strings.Add(FieldByName('DEPT_CD').AsString);
                end;
                Next;
            end;
        end;

        with GADMCOS do
        begin
         // 직종
            CDSet005.Active := False;
            CDSet005.Active := True;
         // 직급
            CDSet008.Active := False;
            CDSet008.Active := True;

            CDSet_Sysdate.Active := True;

         // 현 시스템의 일자를 가져온다.
            se_Year.Text := CDSet_Sysdate.FieldByName('SYS_Y').Value;
            Year1.Text   := CDSet_Sysdate.FieldByName('SYS_Y').Value;
            Year2.Text   := CDSet_Sysdate.FieldByName('SYS_Y').Value;
        end;

        Clear_AdvString_Grid;
        Grid_Setting_Procedure;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5901S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;

procedure TGA5901S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GA5901S := nil;
    Action := caFree;
end;

procedure TGA5901S.BitBtn1Click(Sender: TObject);
begin
    try
      {
            tmp_UPDATE.SQL.Clear;
            tmp_UPDATE.SQL.Add('INSERT INTO GAPWKSTT( ');
            tmp_UPDATE.SQL.Add('        ID	    ,      ');
            tmp_UPDATE.SQL.Add('        YR	    ,      ');
            tmp_UPDATE.SQL.Add('        YMVAC_OCCR,   ');
            tmp_UPDATE.SQL.Add('        YRVAC_OCCR,   ');
            tmp_UPDATE.SQL.Add('        A_YRV_OCCR,   ');
            tmp_UPDATE.SQL.Add('        CMVAC_OCCR,   ');
            tmp_UPDATE.SQL.Add('        CRVAC_OCCR,   ');
            tmp_UPDATE.SQL.Add('        C_YRV_OCCR,   ');
            tmp_UPDATE.SQL.Add('        YMVAC_USE,    ');
            tmp_UPDATE.SQL.Add('        YRVAC_USE	,  ');
            tmp_UPDATE.SQL.Add('        A_YRV_USE,    ');
            tmp_UPDATE.SQL.Add('        YMVAC_PYDY,   ');
            tmp_UPDATE.SQL.Add('        YRVAC_PYDY,   ');
            tmp_UPDATE.SQL.Add('        A_YRV_PYDY,   ');
            tmp_UPDATE.SQL.Add('        EDIT_DTE,     ');
            tmp_UPDATE.SQL.Add('        EDIT_ID,      ');
            tmp_UPDATE.SQL.Add('        JOBTYPE_CD,   ');
            tmp_UPDATE.SQL.Add('        POSRK_CD,     ');
            tmp_UPDATE.SQL.Add('        DEPT_CD,      ');
            tmp_UPDATE.SQL.Add('        COST_UNT_CD,  ');
            tmp_UPDATE.SQL.Add('        TIME )        ');
            tmp_UPDATE.SQL.Add(' VALUES( ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + w_id + '''         )), ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + se_Year.Text + ''')), ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_ymvac_occr)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_yrvac_occr)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_a_yrv_occr)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_cmvac_occr)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_crvac_occr)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_c_yrv_occr)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_ymvac_use)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_yrvac_use)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_a_yrv_use)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_ymvac_pydy)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_yrvac_pydy)) + ' , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_a_yrv_pydy)) + ' , ');
            tmp_UPDATE.SQL.Add('  CONVERT(VARCHAR(8), GETDATE(), 112), ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + s_UserID + ''')) , ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + w_jobtype_cd + ''')) , ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + w_posrk_cd + ''')) , ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + w_dept_cd + ''')) , ');
            tmp_UPDATE.SQL.Add('  LTRIM(RTRIM(''' + w_cost_unt_cd + ''')) , ');
            tmp_UPDATE.SQL.Add('  ' + FloatToStr(Trunc(w_time)) + ' ');
            tmp_UPDATE.SQL.Add(')');
            //Memo1.Text := tmp_UPDATE.SQL.Text;
            tmp_UPDATE.ExecSQL;
      }

    except
        on E: Exception do
        begin
            Screen.Cursor := crDefault;
            Exit;
        end;
    end;
end;

procedure TGA5901S.cbb_DeptChange(Sender: TObject);
begin
    if CDSet2.Active then
       CDSet2.Active := False;
end;

procedure TGA5901S.CDSet2CalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('Ca_NO').Value := DataSet.RecNo;
end;

procedure TGA5901S.CDSet1CalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;
end;

procedure TGA5901S.CDSet3CalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA5901S.cbx_Dept_cdClick(Sender: TObject);
var
    i, j: Shortint;
    arr_Pn: array[1..4, 1..2] of string; {출력순서를 저장하는 배열}
begin
    SeqCaption := (Sender as TCheckBox).Caption;
    SeqName := (Sender as TCheckBox).Hint;

    if ((Sender as TCheckBox).Checked) then
    begin
      {선택된 출력순서를 배열에 저장}
        for i := 1 to 4 do
            if arr_Pn[i, 1] = '' then
            begin
                arr_Pn[i, 1] := SeqCaption;
                arr_Pn[i, 2] := SeqName;

                break;
            end;

        if i = 5 then
            (Sender as TCheckBox).Checked := False;
    end
    else
    begin
      {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
        for i := 1 to 4 do
            if arr_Pn[i, 1] = SeqCaption then
            begin
                for j := i to 3 do
                begin
                    arr_Pn[j, 1] := arr_Pn[j + 1, 1];
                    arr_Pn[j, 2] := arr_Pn[j + 1, 2];
                end;

                arr_Pn[4, 1] := '';
                arr_Pn[4, 2] := '';

                break;
            end;
    end;
end;

//------------------------------------------------------------------------------
//  해당년도의 년월차 TABLE을 삭제한다.
//------------------------------------------------------------------------------

function TGA5901S.del_year: Boolean;
var
    sString: string;
begin
    try
        Screen.Cursor := crHourGlass;
        Result := False;

        Search_Query.Close;
        Search_Query.SQL.Clear;
        Search_Query.SQL.Add(' DELETE FROM GAPWKSTT ');
        Search_Query.SQL.Add(' WHERE YR = ' + '''' + Trim(se_Year.Text) + ''' ');
        Search_Query.ExecSQL;
        Result := True;

    finally
        Screen.Cursor := crDefault;
    end;
end;

//------------------------------------------------------------------------------
//  해당년도의 개인별 년월차 TABLE을 삭제한다.
//------------------------------------------------------------------------------

function TGA5901S.del_man_year(sa_ID: string): Boolean;
var
    sString: string;
    wRc: Integer;
begin
    try
        Screen.Cursor := crHourGlass;
        try
            tmp_UPDATE.Close;
            tmp_UPDATE.SQL.Clear;
            tmp_UPDATE.SQL.Add(' DELETE FROM GAPWKSTT ');
            tmp_UPDATE.SQL.Add(' WHERE YR = ' + '''' + Trim(se_Year.Text) + ''' ');
            tmp_UPDATE.SQL.Add('   AND ID = ' + '''' + Trim(sa_ID) + ''' ');
            tmp_UPDATE.ExecSQL;

        except
            on E: Exception do
            begin
                Screen.Cursor := crDefault;
                ShowMessage('삭제 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    finally
        Screen.Cursor := crDefault;
    end;
end;

//------------------------------------------------------------------------------
// 전체 년월차계산                                                       *
//------------------------------------------------------------------------------

function TGA5901S.year_month_compute: Boolean;
var
    f: Double;
    chki: Double;
begin
    try
        Screen.Cursor := crHourGlass;

        Result := False;
        tmp_ALL.SQL.Clear;
        tmp_ALL.SQL.Add(' SELECT A.ID,                                     ');
        tmp_ALL.SQL.Add('   A.IN_DTE,                                      ');
        tmp_ALL.SQL.Add('   A.RET_DTE,                                     ');
        tmp_ALL.SQL.Add('   A.JOBTYPE_CD,                                  ');
        tmp_ALL.SQL.Add('   A.POSRK_CD,                                    ');
        tmp_ALL.SQL.Add('   A.DEPT_CD,                                     ');
        tmp_ALL.SQL.Add('   A.COST_UNT_CD,                                 ');
        tmp_ALL.SQL.Add('   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE01,0) WHEN 0 THEN 0 ELSE 1 END DTE01 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE02,0) WHEN 0 THEN 0 ELSE 1 END DTE02 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE03,0) WHEN 0 THEN 0 ELSE 1 END DTE03 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE04,0) WHEN 0 THEN 0 ELSE 1 END DTE04 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE05,0) WHEN 0 THEN 0 ELSE 1 END DTE05 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE06,0) WHEN 0 THEN 0 ELSE 1 END DTE06 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE07,0) WHEN 0 THEN 0 ELSE 1 END DTE07 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE08,0) WHEN 0 THEN 0 ELSE 1 END DTE08 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE09,0) WHEN 0 THEN 0 ELSE 1 END DTE09 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE10,0) WHEN 0 THEN 0 ELSE 1 END DTE10 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE11,0) WHEN 0 THEN 0 ELSE 1 END DTE11 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE12,0) WHEN 0 THEN 0 ELSE 1 END DTE12 , ');
        tmp_ALL.SQL.Add('   C.CNT YMVAC_USE,		                            ');
      //*사용월차*/
        tmp_ALL.SQL.Add('   E.CNT YRVAC_USE,		                            ');
      //*사용년차*/
        tmp_ALL.SQL.Add('   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' +
            se_Year.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year.Text +
            ''', 102))) WORK_TERM, ');
        tmp_ALL.SQL.Add('   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
        tmp_ALL.SQL.Add(' FROM                                             ');
        tmp_ALL.SQL.Add(' (                                                ');
        tmp_ALL.SQL.Add('    SELECT                                        ');
        tmp_ALL.SQL.Add('        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
        tmp_ALL.SQL.Add('    FROM GAINSAMT                                 ');
        tmp_ALL.SQL.Add('    WHERE ID IN                                   ');
        tmp_ALL.SQL.Add('    (                                             ');
        tmp_ALL.SQL.Add('        SELECT ID                                 ');
        tmp_ALL.SQL.Add('          FROM  GAINSAMT                          ');
        tmp_ALL.SQL.Add('          WHERE	1 = 1 ');
        tmp_ALL.SQL.Add('          AND  JOBTYPE_CD IN (''02'',''04'',''14'',''31'',''32'',''33'',''34'',''35'',''36'',''37'',    ');
        tmp_ALL.SQL.Add('            ''38'',''40'',''43'',''44'',''71'',''72'',''73'',''74'',''75'',''76'',''77'',               ');
        tmp_ALL.SQL.Add('            ''81'',''48'',''46'',''47'',''97'')                                                         ');
        tmp_ALL.SQL.Add('        AND  RTRIM(RET_DTE) IS NULL                                    ');
      //tmp_ALL.SQL.Add( '        AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year.Text + ''')                                   ');
        tmp_ALL.SQL.Add('        AND IN_DTE <= ''' + IntToStr(se_Year.Value + 1) + '''  ');
        tmp_ALL.SQL.Add('        AND ID NOT IN                                                                                   ');
        tmp_ALL.SQL.Add('        (                                                                                               ');
        tmp_ALL.SQL.Add('            SELECT B.ID                                                                                 ');
        tmp_ALL.SQL.Add('            FROM GAAPOINT A,                                                                            ');
        tmp_ALL.SQL.Add('            (SELECT ID, MAX(DTE) DTE FROM GAAPOINT WHERE DTE <= ''' + se_Year.Text + '''   ');
        tmp_ALL.SQL.Add('             AND ID IN ( SELECT ID FROM GAINSAMT WHERE BLN_DTE >= ''' + se_Year.Text + '''  ');
        tmp_ALL.SQL.Add('                             AND RTRIM(RET_DTE) IS NULL) ');
        tmp_ALL.SQL.Add('                             GROUP BY ID  ) B             ');
        tmp_ALL.SQL.Add('            WHERE A.BLN_CD = ''BOH''  ');
        tmp_ALL.SQL.Add('            AND A.ID  = B.ID          ');
        tmp_ALL.SQL.Add('            AND A.DTE = B.DTE         ');
        tmp_ALL.SQL.Add('        )            ');
        tmp_ALL.SQL.Add('     )               ');
        tmp_ALL.SQL.Add(' ) A,                '); //* 인사기본정보의 사번 */
        tmp_ALL.SQL.Add(' (                   ');
        tmp_ALL.SQL.Add('    SELECT           ');
        tmp_ALL.SQL.Add('        A.ID,        ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
        tmp_ALL.SQL.Add('    FROM (SELECT DISTINCT GAWRKSDT.*   ');
        tmp_ALL.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                                      ');
      //tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE >= ''' + se_Year.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year.Text + '0701''  ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.DTE LIKE ''' + se_Year.Text +
            '%''          ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') ');
      //*병가  결근 휴직 정직 대기 */
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        tmp_ALL.SQL.Add('    ) A GROUP BY ID                                 ');
        tmp_ALL.SQL.Add(' ) B,                                                 ');
      //* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
        tmp_ALL.SQL.Add(' (                                                    ');
        tmp_ALL.SQL.Add('    SELECT                                            ');
        tmp_ALL.SQL.Add('        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ');
        tmp_ALL.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                            ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''03''                    ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''  ');
      //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year.Text + '0701''  ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        tmp_ALL.SQL.Add('    GROUP BY GAWRKSDT.ID                              ');
        tmp_ALL.SQL.Add(' ) C,                                                 ');
      //* 근태일수 테이블의 사용월차 횟수 */
        tmp_ALL.SQL.Add(' (                                                    ');
        tmp_ALL.SQL.Add('    SELECT                                            ');
        tmp_ALL.SQL.Add('          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%'' ');
      //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year.Text + '0701''  ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                          ');
        tmp_ALL.SQL.Add('    GROUP BY GAWRKSDT.ID                             ');
        tmp_ALL.SQL.Add(' ) E                                                 ');
      //* 근태일수 테이블의 사용년차 횟수*/
        tmp_ALL.SQL.Add(' WHERE A.ID *= B.ID                                  ');
        tmp_ALL.SQL.Add(' AND	 A.ID *= C.ID                                  ');
        tmp_ALL.SQL.Add(' AND	 A.ID *= E.ID                                  ');
        tmp_ALL.SQL.Add(' UNION ALL  ');
        tmp_ALL.SQL.Add(' SELECT A.ID,                                     ');
        tmp_ALL.SQL.Add('   A.IN_DTE,                                      ');
        tmp_ALL.SQL.Add('   A.RET_DTE,                                     ');
        tmp_ALL.SQL.Add('   A.JOBTYPE_CD,                                  ');
        tmp_ALL.SQL.Add('   A.POSRK_CD,                                    ');
        tmp_ALL.SQL.Add('   A.DEPT_CD,                                     ');
        tmp_ALL.SQL.Add('   A.COST_UNT_CD,                                 ');
        tmp_ALL.SQL.Add('   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE01,0) WHEN 0 THEN 0 ELSE 1 END DTE01 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE02,0) WHEN 0 THEN 0 ELSE 1 END DTE02 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE03,0) WHEN 0 THEN 0 ELSE 1 END DTE03 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE04,0) WHEN 0 THEN 0 ELSE 1 END DTE04 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE05,0) WHEN 0 THEN 0 ELSE 1 END DTE05 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE06,0) WHEN 0 THEN 0 ELSE 1 END DTE06 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE07,0) WHEN 0 THEN 0 ELSE 1 END DTE07 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE08,0) WHEN 0 THEN 0 ELSE 1 END DTE08 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE09,0) WHEN 0 THEN 0 ELSE 1 END DTE09 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE10,0) WHEN 0 THEN 0 ELSE 1 END DTE10 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE11,0) WHEN 0 THEN 0 ELSE 1 END DTE11 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE12,0) WHEN 0 THEN 0 ELSE 1 END DTE12 , ');
        tmp_ALL.SQL.Add('   C.CNT YMVAC_USE,		                            ');
      //*사용월차*/
        tmp_ALL.SQL.Add('   E.CNT YRVAC_USE,		                            ');
      //*사용년차*/
        tmp_ALL.SQL.Add('   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' +
            se_Year.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year.Text +
            ''', 102))) WORK_TERM, ');
        tmp_ALL.SQL.Add('   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
        tmp_ALL.SQL.Add(' FROM                                             ');
        tmp_ALL.SQL.Add(' (                                                ');
        tmp_ALL.SQL.Add('    SELECT                                        ');
        tmp_ALL.SQL.Add('        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
        tmp_ALL.SQL.Add('    FROM GAINSAMT                                 ');
        tmp_ALL.SQL.Add('    WHERE ID IN                                   ');
        tmp_ALL.SQL.Add('    (                                             ');
        tmp_ALL.SQL.Add('        SELECT ID                                 ');
        tmp_ALL.SQL.Add('          FROM  GAINSAMT                          ');
        tmp_ALL.SQL.Add('          WHERE	1 = 1 ');
        tmp_ALL.SQL.Add('          AND  JOBTYPE_CD IN (''61'')             ');
        tmp_ALL.SQL.Add('          AND RET_DTE IS NULL                     ');
      //tmp_ALL.SQL.Add( '        AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year.Text + '09'')                                 ');
        tmp_ALL.SQL.Add('        AND IN_DTE <= ''' + IntToStr(se_Year.Value + 1) + '''   ');
        tmp_ALL.SQL.Add('     )               ');
        tmp_ALL.SQL.Add(' ) A,                '); //* 인사기본정보의 사번 */
        tmp_ALL.SQL.Add(' (                   ');
        tmp_ALL.SQL.Add('    SELECT           ');
        tmp_ALL.SQL.Add('        A.ID,        ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
        tmp_ALL.SQL.Add('    FROM (SELECT DISTINCT GAWRKSDT.*   ');
        tmp_ALL.SQL.Add('    FROM GAWRKSDT,GAWRKSAT             ');
      //tmp_ALL.SQL.Add( '    WHERE GAWRKSDT.DTE >= ''' + se_Year.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year.Text + '0701''  ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''  ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') ');
      //*병가  결근 휴직 정직 대기 */
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        tmp_ALL.SQL.Add('    ) A GROUP BY ID                                 ');
        tmp_ALL.SQL.Add(' ) B,                                                 ');
      //* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
        tmp_ALL.SQL.Add(' (                                                    ');
        tmp_ALL.SQL.Add('    SELECT                                            ');
        tmp_ALL.SQL.Add('        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ');
        tmp_ALL.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                            ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''03''                    ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''  ');
      //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year.Text + '0701''  ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        tmp_ALL.SQL.Add('    GROUP BY GAWRKSDT.ID                              ');
        tmp_ALL.SQL.Add(' ) C,                                                 ');
      //* 근태일수 테이블의 사용월차 횟수 */
        tmp_ALL.SQL.Add(' (                                                    ');
        tmp_ALL.SQL.Add('    SELECT                                            ');
        tmp_ALL.SQL.Add('          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%'' ');
      //tmp_ALL.SQL.Add( '    AND GAWRKSDT.DTE >= ''' + se_Year.Text + '0101'' AND GAWRKSDT.DTE < ''' + se_Year.Text + '0701''  ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                          ');
        tmp_ALL.SQL.Add('    GROUP BY GAWRKSDT.ID                             ');
        tmp_ALL.SQL.Add(' ) E                                                 ');
      //* 근태일수 테이블의 사용년차 횟수*/
        tmp_ALL.SQL.Add(' WHERE A.ID *= B.ID                                  ');
        tmp_ALL.SQL.Add(' AND	 A.ID *= C.ID                                  ');
        tmp_ALL.SQL.Add(' AND	 A.ID *= E.ID                                  ');
        tmp_ALL.Open;
        Result := True;

    finally
        Screen.Cursor := crDefault;
    end;
end;

function TGA5901S.year_month_compute1: Boolean;
var
    f: Double;
    chki: Double;
begin
    try
        Screen.Cursor := crHourGlass;

        Result := False;
        tmp_ALL.SQL.Clear;
        tmp_ALL.SQL.Add(' SELECT A.ID,                                     ');
        tmp_ALL.SQL.Add('   A.IN_DTE,                                      ');
        tmp_ALL.SQL.Add('   A.RET_DTE,                                     ');
        tmp_ALL.SQL.Add('   A.JOBTYPE_CD,                                  ');
        tmp_ALL.SQL.Add('   A.POSRK_CD,                                    ');
        tmp_ALL.SQL.Add('   A.DEPT_CD,                                     ');
        tmp_ALL.SQL.Add('   A.COST_UNT_CD,                                 ');
        tmp_ALL.SQL.Add('   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE01,0) WHEN 0 THEN 0 ELSE 1 END DTE01 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE02,0) WHEN 0 THEN 0 ELSE 1 END DTE02 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE03,0) WHEN 0 THEN 0 ELSE 1 END DTE03 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE04,0) WHEN 0 THEN 0 ELSE 1 END DTE04 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE05,0) WHEN 0 THEN 0 ELSE 1 END DTE05 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE06,0) WHEN 0 THEN 0 ELSE 1 END DTE06 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE07,0) WHEN 0 THEN 0 ELSE 1 END DTE07 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE08,0) WHEN 0 THEN 0 ELSE 1 END DTE08 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE09,0) WHEN 0 THEN 0 ELSE 1 END DTE09 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE10,0) WHEN 0 THEN 0 ELSE 1 END DTE10 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE11,0) WHEN 0 THEN 0 ELSE 1 END DTE11 , ');
        tmp_ALL.SQL.Add('   CASE ISNULL(DTE12,0) WHEN 0 THEN 0 ELSE 1 END DTE12 , ');
        tmp_ALL.SQL.Add('   C.CNT YMVAC_USE,		                            ');
      //*사용월차*/
        tmp_ALL.SQL.Add('   E.CNT YRVAC_USE,		                            ');
      //*사용년차*/
        tmp_ALL.SQL.Add('   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' +
            se_Year.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year.Text +
            ''', 102))) WORK_TERM, ');
        tmp_ALL.SQL.Add('   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
        tmp_ALL.SQL.Add(' FROM                                             ');
        tmp_ALL.SQL.Add(' (                                                ');
        tmp_ALL.SQL.Add('    SELECT                                        ');
        tmp_ALL.SQL.Add('        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
        tmp_ALL.SQL.Add('    FROM GAINSAMT                                 ');
        tmp_ALL.SQL.Add('    WHERE ID IN                                   ');
        tmp_ALL.SQL.Add('    (                                             ');
        tmp_ALL.SQL.Add('        SELECT ID                                 ');
        tmp_ALL.SQL.Add('          FROM  GAINSAMT                          ');
        tmp_ALL.SQL.Add('          WHERE	1 = 1 ');
        tmp_ALL.SQL.Add('          AND  JOBTYPE_CD IN (''61'')                                                  ');
        tmp_ALL.SQL.Add('        AND (RET_DTE IS NULL OR RET_DTE >= ''' +
            se_Year.Text + '09'')                                 ');
        tmp_ALL.SQL.Add('        AND IN_DTE <= ''' +
            IntToStr(StrToInt(se_Year.Text)
            + 1) + '''                                 ');
        tmp_ALL.SQL.Add('     )               ');
        tmp_ALL.SQL.Add(' ) A,                '); //* 인사기본정보의 사번 */
        tmp_ALL.SQL.Add(' (                   ');
        tmp_ALL.SQL.Add('    SELECT           ');
        tmp_ALL.SQL.Add('        A.ID,        ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
        tmp_ALL.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
        tmp_ALL.SQL.Add('    FROM (SELECT DISTINCT GAWRKSDT.*   ');
        tmp_ALL.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                                      ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.DTE LIKE ''' + se_Year.Text +
            '%''          ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') ');
      //*병가  결근 휴직 정직 대기 */
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        tmp_ALL.SQL.Add('    ) A GROUP BY ID                                 ');
        tmp_ALL.SQL.Add(' ) B,                                                 ');
      //* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
        tmp_ALL.SQL.Add(' (                                                    ');
        tmp_ALL.SQL.Add('    SELECT                                            ');
        tmp_ALL.SQL.Add('        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ');
        tmp_ALL.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                            ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''03''                    ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''  ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        tmp_ALL.SQL.Add('    GROUP BY GAWRKSDT.ID                              ');
        tmp_ALL.SQL.Add(' ) C,                                                 ');
      //* 근태일수 테이블의 사용월차 횟수 */
        tmp_ALL.SQL.Add(' (                                                    ');
        tmp_ALL.SQL.Add('    SELECT                                            ');
        tmp_ALL.SQL.Add('          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
        tmp_ALL.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%'' ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
        tmp_ALL.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
        tmp_ALL.SQL.Add('    AND GAWRKSAT.YN = ''Y''                          ');
        tmp_ALL.SQL.Add('    GROUP BY GAWRKSDT.ID                             ');
        tmp_ALL.SQL.Add(' ) E                                                 ');
      //* 근태일수 테이블의 사용년차 횟수*/
        tmp_ALL.SQL.Add(' WHERE A.ID *= B.ID                                  ');
        tmp_ALL.SQL.Add(' AND	 A.ID *= C.ID                                  ');
        tmp_ALL.SQL.Add(' AND	 A.ID *= E.ID                                  ');

        tmp_ALL.Open;
        Result := True;

    finally
        Screen.Cursor := crDefault;
    end;
end;

//------------------------------------------------------------------------------
// 전체 년월차계산                                                       *
//------------------------------------------------------------------------------

function TGA5901S.year_month_compute_2(SID: string): Boolean;
var
    f: Double;
    chki: Double;
begin
    try
        Search_Query.SQL.Clear;
        Search_Query.SQL.Add(' SELECT A.ID,                                     ');
        Search_Query.SQL.Add('   A.IN_DTE,                                      ');
        Search_Query.SQL.Add('   A.RET_DTE,                                     ');
        Search_Query.SQL.Add('   A.JOBTYPE_CD,                                  ');
        Search_Query.SQL.Add('   A.POSRK_CD,                                    ');
        Search_Query.SQL.Add('   A.DEPT_CD,                                     ');
        Search_Query.SQL.Add('   A.COST_UNT_CD,                                 ');
        Search_Query.SQL.Add('   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');
        Search_Query.SQL.Add('    DTE01 , ');
        Search_Query.SQL.Add('    DTE02 , ');
        Search_Query.SQL.Add('    DTE03 , ');
        Search_Query.SQL.Add('    DTE04 , ');
        Search_Query.SQL.Add('    DTE05 , ');
        Search_Query.SQL.Add('    DTE06 , ');
        Search_Query.SQL.Add('    DTE07 , ');
        Search_Query.SQL.Add('    DTE08 , ');
        Search_Query.SQL.Add('    DTE09 , ');
        Search_Query.SQL.Add('    DTE10 , ');
        Search_Query.SQL.Add('    DTE11 , ');
        Search_Query.SQL.Add('    DTE12 , ');
        Search_Query.SQL.Add('   C.CNT YMVAC_USE,		                            ');
      //*사용월차*/
        Search_Query.SQL.Add('   E.CNT YRVAC_USE,		                            ');
      //*사용년차*/
        Search_Query.SQL.Add('   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, '''
            + se_Year.Text + ''', 102), CONVERT(DATETIME, ''' + se_Year.Text +
            ''', 102))) WORK_TERM, ');
        Search_Query.SQL.Add('   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY       ');
        Search_Query.SQL.Add(' FROM                                             ');
        Search_Query.SQL.Add(' (                                                ');
        Search_Query.SQL.Add('    SELECT                                        ');
        Search_Query.SQL.Add('        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
        Search_Query.SQL.Add('    FROM GAINSAMT                                 ');
        Search_Query.SQL.Add('    WHERE ID IN                                   ');
        Search_Query.SQL.Add('    (                                             ');
        Search_Query.SQL.Add('        SELECT ID                                 ');
        Search_Query.SQL.Add('          FROM  GAINSAMT                          ');
        Search_Query.SQL.Add('          WHERE	((DEPT_CD <> ''BOH'') OR (DEPT_CD = ''BOH'' AND BLN_DTE > ''' +
            se_Year.Text + '''))');
        Search_Query.SQL.Add('          AND  JOBTYPE_CD IN (''02'',''04'',''14'',''31'',''32'',''33'',''34'',''35'',''36'',''37'',   ');
        Search_Query.SQL.Add('            ''38'',''40'',''43'',''71'',''72'',''73'',''74'',''75'',''76'',''77'',               ');
        Search_Query.SQL.Add('            ''81'',''48'',''46'',''47'',''97'',''61'')                                                  ');
        Search_Query.SQL.Add('        AND (RET_DTE IS NULL OR RET_DTE >= ''' +
            se_Year.Text + ''')                                   ');
        Search_Query.SQL.Add('        AND IN_DTE <= ''' + se_Year.Text +
            '''                                                         ');
        Search_Query.SQL.Add('        AND ID = ' + '''' + Trim(SID) + ''' ');
        Search_Query.SQL.Add('        AND ID NOT IN                                                                                   ');
        Search_Query.SQL.Add('        (                                                                                               ');
        Search_Query.SQL.Add('            SELECT B.ID                                                                                 ');
        Search_Query.SQL.Add('            FROM GAAPOINT A,                                                                            ');
        Search_Query.SQL.Add('                 (SELECT ID, MAX(DTE) DTE FROM GAAPOINT WHERE DTE <= ''' + se_Year.Text +
            '''          ');
        Search_Query.SQL.Add('                  AND ID IN ( SELECT ID FROM GAINSAMT WHERE BLN_DTE >= ''' + se_Year.Text
            +
            ''' AND RET_DTE IS NULL) ');
        Search_Query.SQL.Add('                  GROUP BY ID         ');
        Search_Query.SQL.Add('                      ) B             ');
        Search_Query.SQL.Add('            WHERE A.BLN_CD = ''BOH''  ');
        Search_Query.SQL.Add('            AND A.ID  = B.ID          ');
        Search_Query.SQL.Add('            AND A.DTE = B.DTE         ');
        Search_Query.SQL.Add('        )            ');
        Search_Query.SQL.Add('     )               ');
        Search_Query.SQL.Add(' ) A,                '); //* 인사기본정보의 사번 */
        Search_Query.SQL.Add(' (                   ');
        Search_Query.SQL.Add('    SELECT           ');
        Search_Query.SQL.Add('        A.ID, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
        Search_Query.SQL.Add('        SUM(CASE SUBSTRING(A.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
        Search_Query.SQL.Add('    FROM ( SELECT DISTINCT GAWRKSDT.*   ');
        Search_Query.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                                      ');
        Search_Query.SQL.Add('    WHERE GAWRKSDT.DTE >= ''' + se_Year.Text +
            '0701'' AND GAWRKSDT.DTE <= ''' + se_Year.Text + '1231''  ');
      //Search_Query.SQL.Add( '    WHERE GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''          ');
        Search_Query.SQL.Add('    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'') ');
      //*병가  결근 휴직 정직 대기 */
        Search_Query.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        Search_Query.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        Search_Query.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        Search_Query.SQL.Add('    AND GAWRKSAT.YN = ''Y'' ) A GROUP BY ID                               ');
        Search_Query.SQL.Add(' ) B,                                                 ');
      //* 근태일수 테이블의 병가,결근에 대한 월차발생 여부 */
        Search_Query.SQL.Add(' (                                                    ');
        Search_Query.SQL.Add('    SELECT                                            ');
        Search_Query.SQL.Add('        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT           ');
        Search_Query.SQL.Add('    FROM GAWRKSDT,GAWRKSAT                            ');
        Search_Query.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''03''                    ');
      //Search_Query.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''  ' );
        Search_Query.SQL.Add('    AND GAWRKSDT.DTE >= ''' + se_Year.Text +
            '0701'' AND GAWRKSDT.DTE <= ''' + se_Year.Text + '1231''  ');
        Search_Query.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                     ');
        Search_Query.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD             ');
        Search_Query.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                 ');
        Search_Query.SQL.Add('    AND GAWRKSAT.YN = ''Y''                           ');
        Search_Query.SQL.Add('    GROUP BY GAWRKSDT.ID                              ');
        Search_Query.SQL.Add(' ) C,                                                 ');
      //* 근태일수 테이블의 사용월차 횟수 */
        Search_Query.SQL.Add(' (                                                    ');
        Search_Query.SQL.Add('    SELECT                                            ');
        Search_Query.SQL.Add('          GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKSAT ');
        Search_Query.SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''04''                   ');
      //Search_Query.SQL.Add( '    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%'' ');
        Search_Query.SQL.Add('    AND GAWRKSDT.DTE >= ''' + se_Year.Text +
            '0701'' AND GAWRKSDT.DTE <= ''' + se_Year.Text + '1231''  ');
        Search_Query.SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                    ');
        Search_Query.SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD            ');
        Search_Query.SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                ');
        Search_Query.SQL.Add('    AND GAWRKSAT.YN = ''Y''                          ');
        Search_Query.SQL.Add('    GROUP BY GAWRKSDT.ID                             ');
        Search_Query.SQL.Add(' ) E                                                 ');
      //* 근태일수 테이블의 사용년차 횟수*/
        Search_Query.SQL.Add(' WHERE A.ID *= B.ID                                  ');
        Search_Query.SQL.Add(' AND	 A.ID *= C.ID                                  ');
        Search_Query.SQL.Add(' AND	 A.ID *= E.ID                                  ');
        Search_Query.Open;
    finally
        Screen.Cursor := crDefault;
    end;
end;

// 월단위 근태사용 내역 확인 갯수 확인

function TGA5901S.Month_Use_Day(SID, SDTE, EDTE, MAX_MONTH: string): Integer;
var
    iResult, i: Integer;
begin
    iResult := 0;
    with Temp_Query do
    begin
        Sql.Clear;
        Sql.Add('   SELECT  GAWRKSDT.ID  ID,                                   ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ');
        Sql.Add('      SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ');
        Sql.Add('   FROM GAWRKSDT, GAWRKSAT                                                ');
        Sql.Add('   WHERE GAWRKSDT.DTE >= ''' + Trim(SDTE) +
            '''  AND  GAWRKSDT.DTE < ''' + Trim(EDTE) + '''     ');
        Sql.Add('   AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'')  		      ');
      //병가  결근 휴직 정직 대기 */
        Sql.Add('   AND GAWRKSDT.ID = ''' + SID +
            '''                                     ');
        Sql.Add('   AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD                                  ');
        Sql.Add('   AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                                      ');
        Sql.Add('   AND GAWRKSAT.YN = ''Y''                                                ');
        Sql.Add('   GROUP BY GAWRKSDT.ID                                                   ');
        Open;
        for i := 1 to StrToInt(MAX_MONTH) do
        begin
            iResult := iResult + Fields[i].AsInteger;
        end;
    end;

end;

//------------------------------------------------------------------------------
// 전역변수 초기화
//------------------------------------------------------------------------------

procedure TGA5901S.Prc_Clear_Var;
begin
end;

procedure TGA5901S.stgrid1DrawCell(Sender: TObject; ACol, ARow: Integer;
    Rect: TRect; State: TGridDrawState);
begin
   // 가운데 정렬
    if (ARow > 0) then
    begin
        if (ACol in [9, 11]) then
        begin
            with TStringGrid(Sender).Canvas do
            begin
                Brush.Color := $00E4E6E1;
                FillRect(Rect);
                TextOut(Rect.Left + 2, Rect.Top + 2, stgrid1.Cells[ACOL, AROW]);
            //Brush.Color:=clBLUE;
            end;
        end;
    end;
end;

procedure TGA5901S.Clear_AdvString_Grid;
var
    nCol, nRow: Integer;
begin
    stgrid1.RowCount := 5;
    for nCol := 0 to stgrid1.ColCount - 1 do
    begin
        for nrow := 1 to stgrid1.RowCount - 1 do
        begin
            stgrid1.Cells[nCol, nRow] := '';
        end;
    end;
    stgrid1.FixedCols := 5;
    stgrid1.FixedRows := 1;
end;

procedure TGA5901S.stgrid2DrawCell(Sender: TObject; ACol, ARow: Integer;
    Rect: TRect; State: TGridDrawState);
begin
   // 가운데 정렬
    if (ARow >= 0) and ((ACol >= 0)) then
    begin
        StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
    end;
end;

procedure TGA5901S.stgrid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
    var CanEdit: Boolean);
begin
    CanEdit := False;
    if (ARow > 0) then
    begin
        case ACol of
            6, 7, 8, 10: CanEdit := True;
        end;
    end;
end;

procedure TGA5901S.stgrid1CellValidate(Sender: TObject; ACol,
    ARow: Integer; var Value: string; var Valid: Boolean);
begin
    if Valid then
    begin
        if (ARow > 0) then
        begin
            case ACol of
                6, 7, 8:
                    begin
                        stgrid1.Cells[9, ARow]  := FormatFloat('###,##0', StrToInt(DeleteComma(stgrid1.Cells[7, ARow])) +
                                                                          StrToInt(DeleteComma(stgrid1.Cells[8, ARow])));
                        stgrid1.Cells[11, ARow] := FormatFloat('###,##0', StrToInt(DeleteComma(stgrid1.Cells[6, ARow])) +
                                                                          StrToInt(DeleteComma(stgrid1.Cells[9, ARow])) -
                                                                          StrToInt(DeleteComma(stgrid1.Cells[10, ARow])));
                    end;
                10:
                    begin
                        stgrid1.Cells[11, ARow] := FormatFloat('###,##0', StrToInt(DeleteComma(stgrid1.Cells[6, ARow])) +
                                                                          StrToInt(DeleteComma(stgrid1.Cells[9, ARow])) -
                                                                          StrToInt(DeleteComma(stgrid1.Cells[10, ARow])));
                    end;
            end;
        end;
    end;
end;

procedure TGA5901S.Update_DataSet_Procedure(
    ID,
    CVAC,
    MVAC,
    UVAC,
    YRVAC_PYDY,
    YMVAC_PYDY: string);
begin
    with Search_Query do
    begin
        Sql.Clear;
        Sql.Add(' UPDATE GAPWKSTT SET ');
        Sql.Add(' YMVAC_OCCR  = ' + Trim(MVAC) + ', '); //누진일수
        Sql.Add(' YMVAC_USE  = ' + Trim(UVAC) + ', '); //사용일수
        Sql.Add(' YMVAC_PYDY  = ' + Trim(YMVAC_PYDY) + ', '); //연차일수
        Sql.Add(' YRVAC_PYDY  = ' + Trim(YRVAC_PYDY) + ', '); //연차일수
        Sql.Add(' CMVAC_OCCR  = ' + Trim(CVAC) + ' '); //보존일수
        Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('   AND YR = ' + '''' + Trim(se_Year.Text) + ''' ');
        ExecSql;
    end;
end;

procedure TGA5901S.AllDelete_DataSet_Procedure;
begin
    with Search_Query do
    begin
        Sql.Clear;
        Sql.Add(' DELETE GAPWKSTT ');
        Sql.Add(' WHERE YR = ' + '''' + Trim(se_Year.Text) + ''' ');
        ExecSql;
    end;
end;

function TGA5901S.Insert_DataSet_Procedure(
    ID  ,
    CVAC,         //보존
    MVAC,         //누진
    YRVAC_PYDY,  //연차
    UVAC,        //사용
    YMVAC_PYDY: string): Integer; //지급
var
    iResult: Integer;
begin
    iResult := 1;
    try
        with Search_Query do
        begin
            if AllDelete.Checked = False then
            begin
                Sql.Clear;
                Sql.Add(' DELETE FROM GAPWKSTT  ');
                Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
                Sql.Add('   AND YR = ' + '''' + Trim(se_Year.Text) + ''' ');
                ExecSql;
            end;

            Sql.Clear;
            Sql.Add(' INSERT INTO GAPWKSTT (ID,YR,CMVAC_OCCR,YMVAC_OCCR,YMVAC_USE,YRVAC_PYDY,YMVAC_PYDY, ');
            Sql.Add('   JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,EDIT_DTE,EDIT_ID ) VALUES (   ');
            Sql.Add('   :ID,:YR,:CMVAC_OCCR,:YMVAC_OCCR,:YMVAC_USE,:YRVAC_PYDY,:YMVAC_PYDY, ');
            Sql.Add('   :JOBTYPE_CD,:POSRK_CD,:DEPT_CD,:COST_UNT_CD,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ) ');
            Parameters.ParamByName('ID').Value := ID;
            Parameters.ParamByName('YR').Value := Trim(se_Year.Text);
            Parameters.ParamByName('CMVAC_OCCR').Value := StrToFloatDef(CVAC, 0);        //보존
            Parameters.ParamByName('YMVAC_OCCR').Value := StrToFloatDef(MVAC, 0);        //누진
            Parameters.ParamByName('YMVAC_USE').Value := StrToFloatDef(UVAC, 0);         //사용
            Parameters.ParamByName('YRVAC_PYDY').Value := StrToFloatDef(YRVAC_PYDY, 0);  //연차
            Parameters.ParamByName('YMVAC_PYDY').Value := StrToFloatDef(YMVAC_PYDY, 0);  //지급
            with Temp_Query do
            begin
                Sql.Clear;
                Sql.Add('SELECT A.JOBTYPE_CD,A.POSRK_CD,A.DEPT_CD,B.COST_UNT_CD FROM GAINSAMT A, GBSALBCT B');
                Sql.Add('WHERE A.ID = B.ID ');
                Sql.Add('  AND A.ID = ' + QuotedStr(ID) + ' ');
                Open;
            end;
            Parameters.ParamByName('JOBTYPE_CD').Value := Temp_Query.Fields[0].AsString;
            Parameters.ParamByName('POSRK_CD').Value := Temp_Query.Fields[1].AsString;
            Parameters.ParamByName('DEPT_CD').Value := Temp_Query.Fields[2].AsString;
            Parameters.ParamByName('COST_UNT_CD').Value := Temp_Query.Fields[3].AsString;
            Parameters.ParamByName('EDIT_ID').Value := s_UserId;
            ExecSql;
        end;
    except
        on E: Exception do
        begin
            try
                with Search_Query do
                begin
                    Sql.Clear;
                    Sql.Add(' UPDATE GAPWKSTT SET ');
                    Sql.Add(' YMVAC_OCCR  = ' + Trim(MVAC) + ', '); //누진일수
                    Sql.Add(' YMVAC_USE  = ' + Trim(UVAC) + ', '); //사용일수
                    Sql.Add(' YRVAC_PYDY  = ' + Trim(YRVAC_PYDY) + ', '); //연차일수
                    Sql.Add(' YMVAC_PYDY  = ' + Trim(YMVAC_PYDY) + ', '); //연차일수
                    Sql.Add(' CMVAC_OCCR  = ' + Trim(CVAC) + ' '); //보존일수
                    Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
                    Sql.Add('   AND YR = ' + '''' + Trim(se_Year.Text) + ''' ');
                    ExecSql;
                end;
            except
                on E: Exception do
                begin
                    iResult := -1;
                end;
            end;
        end;
    end;
    Result := iResult;
end;

function TGA5901S.Fn_GetWorkYear_id(indte, Curdte: string): Integer;
var
    aQuery: TADOQuery;
    iResult: Integer;
begin
    iResult := 0;
    aQuery := TADOQuery.Create(Application);
    aQuery.Connection := GADMCOS.ADOConn;
    try
        with aQuery do
        begin
            Sql.Clear;
            Sql.Add(' SELECT DATEDIFF(YY, convert(datetime, ' + QuotedStr(indte) + '), convert(datetime, ' +
                QuotedStr(Curdte) + ')) ');
            Open;
            iResult := Fields[0].AsInteger;
        end;
    finally
        aQuery.Destroy;
    end;
    Result := iResult;
end;

function TGA5901S.WorkYear_Setting(aIndte: string): Integer;
var
    i, j, iResult: Integer;
begin
    Work_Year.Clear;
    iResult := 0;
    if Copy(aIndte, 1, 4) = '0101' then
        j := StrToInt(Copy(aIndte, 1, 4))
    else
        j := StrToInt(Copy(aIndte, 1, 4)) + 1;

    for i := j to se_Year.Value do
    begin
        Work_Year.Items.Add(IntToStr(i));
    end;
    iResult := Trunc(Work_Year.Items.Count / 2);
    Result := iResult;
end;

function TGA5901S.Calc_Repair_Day2(sid, syear: string): Integer;
var
    iResult: Integer;
begin
    iResult := 0;
    with Search_Query do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ID, CMVAC_OCCR FROM GAPWKSTT WHERE  1 = 1 ');
        Sql.Add('      AND YR = ' + QuotedStr(syear) + '   ');
        Sql.Add('      AND ID = ' + QuotedStr(sid) + '   ');
        Open;
        if ReCordCount > 0 then
            iResult := Search_Query.FieldByName('CMVAC_OCCR').AsInteger;
    end;
    Result := iResult;
end;

function TGA5901S.Get_YearWorkRepaceDate(sid: string): Integer;
var
    iResult: Integer;
begin
    iResult := 0;
    with Search_Query do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ISNULL(RTRIM(CLNC_ACT_YN),''0'') FROM GAINSAMT WHERE  1 = 1 ');
        Sql.Add('      AND ID = ' + QuotedStr(sid) + '   ');
        Open;
        if ReCordCount > 0 then
            iResult := Search_Query.Fields[0].AsInteger;
    end;
    Result := iResult;
end;

function TGA5901S.Calc_Repair_Day(sid: string; nCnt: Integer): string;
var
    iResult: string;
    nnCnt: Integer;
begin
    iResult := '0';
    nnCnt := 0;
    if nCnt > 1 then
    begin
        nnCnt := Trunc((nCnt + 1) / 2);
        nnCnt := nnCnt + 6;
        if nnCnt >= 22 then
            nnCnt := 22;
    end;
    iResult := IntToStr(nnCnt);
    Result := iResult;
end;

procedure TGA5901S.sBitBtn5Click(Sender: TObject);
var
    nRow, nFoct: Integer;
begin
    nFoct := stgrid1.Row;
    if stgrid1.RowCount > 1 then
    begin
        stgrid1.RemoveRows(stgrid1.Row, 1);
        for nRow := 1 to stgrid1.RowCount - 1 do
        begin
            stgrid1.Cells[0, nRow] := IntToStr(nRow);
        end;
    end;
    if stgrid1.RowCount > 1 then
    begin
        stgrid1.FixedCols := 1;
        stgrid1.FixedRows := 1;
        if nFoct >= stgrid1.RowCount then
            nFoct := stgrid1.RowCount - 1;
        stgrid1.SelectRange(1, 1, nFoct, nFoct);
        stgrid1.SetFocus;
    end;
end;


procedure TGA5901S.sBitBtn8Click(Sender: TObject);
begin
end;

//------------------------------------------------------------------------------
//  개인별 년월차계산
//------------------------------------------------------------------------------

function TGA5901S.year_month_man_compute(sa_ID: string): Integer;
var
    sString: string;
begin
    try
        Screen.Cursor := crHourGlass;

        Result := 0;
        with Temp_Query do
        begin
            Sql.BeginUpdate;
            SQL.Clear;
            SQL.Add(' SELECT ');
            SQL.Add('   A.ID,                                          ');
            SQL.Add('   A.IN_DTE,                                      ');
            SQL.Add('   A.RET_DTE,                                     ');
            SQL.Add('   A.JOBTYPE_CD,                                  ');
            SQL.Add('   A.POSRK_CD,                                    ');
            SQL.Add('   A.DEPT_CD,                                     ');
            SQL.Add('   A.COST_UNT_CD,                                 ');
            SQL.Add('   ISNULL(A.PTM_WKTM,0) PTM_WKTM,                 ');

            SQL.Add('   ACNT YMVAC_TSE,		                                      '); // 사용월차*/
            SQL.Add('   BCNT YMVAC_USE,		                                      '); // 사용월차*/
            SQL.Add('   CCNT YRVAC_USE,		                                      '); // 사용년차*/
            SQL.Add('   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME, ''' + se_Year.Text +
                ''', 102), CONVERT(DATETIME, ''' + se_Year.Text + ''', 102))) WORK_TERM, ');
            SQL.Add('   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY                 ');
            SQL.Add(' FROM                                                       ');
            SQL.Add(' (                                                          ');
            SQL.Add('   SELECT ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,PTM_WKTM ');
            SQL.Add('   FROM  GAINSAMT                                           ');
            SQL.Add('   WHERE  ID = ''' + sa_ID + '''                            ');
            SQL.Add('     AND RET_DTE IS NULL  ');
            SQL.Add('     AND (RET_DTE IS NULL OR RET_DTE >= ''' + se_Year.Text + ''') ');
            SQL.Add(' ) A,         ');

            SQL.Add(' ( SELECT ID, SUM(ACNT) ACNT,SUM(BCNT) BCNT, SUM(CCNT) CCNT FROM     ');
            SQL.Add('  (                                                                  ');
            SQL.Add('    SELECT  GAWRKSDT.ID, COUNT(GAWRKSDT.ID) ACNT, 0 BCNT, 0 CCNT     ');
            SQL.Add('    FROM GAWRKSDT, GAWRKSAT                                          ');
            SQL.Add('    WHERE GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''                ');
            SQL.Add('    AND GAWRKSDT.CLS_CD IN (''01'',''05'',''13'',''14'',''15'')      ');
            SQL.Add('    AND GAWRKSDT.ID = ''' + sa_ID + '''                              ');
            SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD                            ');
            SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                                ');
            SQL.Add('    AND ISNULL(GAWRKSAT.YN,''N'') = ''Y'' GROUP BY GAWRKSDT.ID       ');
            SQL.Add('    UNION ALL                                                        ');
            SQL.Add('    SELECT GAWRKSDT.ID, 0 ACNT, COUNT(GAWRKSDT.ID) BCNT, 0 CCNT      ');
            SQL.Add('    FROM GAWRKSDT,GAWRKSAT                                           ');
            SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''03''                                   ');
            SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''                  ');
            SQL.Add(' 	  AND GAWRKSDT.ID = ''' + sa_ID + '''                              ');
            SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                                    ');
            SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD                            ');
            SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                                ');
            SQL.Add('    AND ISNULL(GAWRKSAT.YN,''N'') = ''Y''                            ');
            SQL.Add('    GROUP BY GAWRKSDT.ID                                             ');
            SQL.Add('    UNION ALL                                                        ');
            SQL.Add('    SELECT GAWRKSDT.ID, 0 ANT,0 BCNT, COUNT(GAWRKSDT.ID) CCNT        ');
            SQL.Add('    FROM GAWRKSDT,GAWRKSAT                                           ');
            SQL.Add('    WHERE GAWRKSDT.CLS_CD = ''04''                                   ');
            SQL.Add('    AND GAWRKSDT.DTE LIKE ''' + se_Year.Text + '%''                  ');
            SQL.Add('    AND GAWRKSDT.ID = ''' + sa_ID + '''                              ');
            SQL.Add('    AND GAWRKSDT.ID = GAWRKSAT.ID                                    ');
            SQL.Add('    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD                            ');
            SQL.Add('    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE                                ');
            SQL.Add('    AND ISNULL(GAWRKSAT.YN,''N'') = ''Y''                            ');
            SQL.Add('    GROUP BY GAWRKSDT.ID                                             ');
            SQL.Add(' ) AP GROUP BY ID ) B                                                ');
            SQL.Add(' WHERE 1 = 1                                                         ');
            SQL.Add(' AND A.ID   *= B.ID                                                  ');
            Sql.EndUpdate;
            Memo1.Text := Sql.Text;
            Open;
        end;
        Result := 1;
    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5901S.stgrid1ClickSort(Sender: TObject; ACol: Integer);
var
    nRow: Integer;
begin
    for nRow := 1 to stgrid1.RowCount - 1 do
    begin
        stgrid1.Cells[0, nRow] := IntToStr(nRow);
    end;
end;

procedure TGA5901S.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
        if Memo1.Visible then
            Memo1.Visible := False
        else
            Memo1.Visible := True;
    end;
end;

procedure TGA5901S.stgrid1GetAlignment(Sender: TObject; ARow,
    ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if (ARow >= 0) and ((ACol <= 21)) then
    begin
        HAlign := taCenter;
    end;
end;

procedure TGA5901S.sg_Grid1GetAlignment(Sender: TObject; ARow,
    ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if (ARow >= 1) and ((ACol <= 21)) then
    begin
        HAlign := taCenter;
    end;
end;

procedure TGA5901S.sg_Grid2GetAlignment(Sender: TObject; ARow,
    ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    HAlign := taCenter;
end;


procedure TGA5901S.Tab_Grid_Display(gubn: string);
var
    sYear: string;
begin
    if gubn = 'B' then
        AutoClearGrid3(sg_Grid1)
    else
        AutoClearGrid2(sg_Grid2);

    if PageControl1.TabIndex = 0 then sYear := Year1.Text
    else if PageControl1.TabIndex = 1 then sYear := Year2.Text;
    with Temp_Query do
    begin
        Sql.Clear;
        Sql.Add('SELECT * FROM GAWORKDAY ');
        Sql.Add('WHERE WORK_GUBN = ' + QuotedStr(gubn) + ' ');
        Sql.Add('  AND WORK_YEAR = ' + QuotedStr(sYear) + ' ');
        Open;
        if RecordCount > 0 then
        begin
            if gubn = 'B' then
            begin
                AutoClearGrid3(sg_Grid1);
                Tab1_Display;
            end
            else
            begin
                AutoClearGrid2(sg_Grid2);
                Tab2_Display;
            end;
        end;
    end;
end;

procedure TGA5901S.Tab1_Display;
var
    nRow: Integer;
begin
    with Temp_Query do
    begin
        if Active = False then Active := True;
        nRow := 2;
        First;
        while not Eof do
        begin
            with sg_Grid1 do
            begin
                Cells[1, nRow] := FieldByName('YEAR').AsString;
                Cells[2, nRow] := InsertBar(FieldByName('INDTE1').AsString);
                Cells[3, nRow] := InsertBar(FieldByName('INDTE2').AsString);
                Cells[4, nRow] := FieldByName('WORK_BFMM').AsString;
                Cells[5, nRow] := FieldByName('WORK_BFYY').AsString;
                Cells[6, nRow] := IntToStr(FieldByName('WORK_BFMM').AsInteger + FieldByName('WORK_BFYY').AsInteger);
                Cells[7, nRow] := FieldByName('YEAR_CNT').AsString;
                Cells[8, nRow] := IntToStr(StrToInt(Cells[6, nRow]) - FieldByName('YEAR_CNT').AsInteger);
            end;
            Inc(nRow);
            sg_Grid1.RowCount := nRow;
            Next;
        end;
    end;
end;

procedure TGA5901S.Tab2_Display;
var
    nRow: Integer;
begin
    with Temp_Query do
    begin
        if Active = False then Active := True;
        nRow := 1;
        First;
        while not Eof do
        begin
            with sg_Grid2 do
            begin
                Cells[1, nRow] := FieldByName('YEAR').AsString;
                Cells[2, nRow] := InsertBar(FieldByName('INDTE1').AsString);
                Cells[3, nRow] := InsertBar(FieldByName('INDTE2').AsString);
                Cells[4, nRow] := FieldByName('YEAR_CNT').AsString;
                Cells[5, nRow] := FieldByName('COMMANT').AsString;
            end;
            Inc(nRow);
            sg_Grid2.RowCount := nRow;
            Next;
        end;
    end;
end;


procedure TGA5901S.sg_Grid1GetEditMask(Sender: TObject; ACol,
    ARow: Integer; var Value: string);
begin
    case ACol of
        2, 3: Value := '0000-00-00;1;_';
    end;
end;

procedure TGA5901S.btnsearch1Click(Sender: TObject);
begin
    if PageControl1.TabIndex = 0 then
        Tab_Grid_Display('B')
    else if PageControl1.TabIndex = 1 then
        Tab_Grid_Display('Y');
end;

procedure TGA5901S.btnInsert1Click(Sender: TObject);
var
    nRow: Integer;
begin
    if PageControl1.TabIndex = 0 then
    begin
        nRow := Grid_MaxRow_Return3(sg_Grid1, 2) + 1;
        sg_Grid1.AddRow;
        sg_Grid1.Cells[1, sg_Grid1.RowCount - 1] := IntToStr(StrToIntDef(sg_Grid1.Cells[1, sg_Grid1.RowCount - 2], 0) + 1);
        sg_Grid1.SelectRange(2, 2, sg_Grid1.RowCount - 1, sg_Grid1.RowCount - 1);
    end
    else if PageControl1.TabIndex = 1 then
    begin
        nRow := Grid_MaxRow_Return3(sg_Grid2, 1) + 1;
        sg_Grid2.AddRow;
        sg_Grid2.Cells[1, sg_Grid2.RowCount - 1] := IntToStr(StrToIntDef(sg_Grid2.Cells[1, sg_Grid2.RowCount - 2], 0) + 1);
        sg_Grid2.SelectRange(2, 2, sg_Grid2.RowCount - 1, sg_Grid2.RowCount - 1);
    end;
end;

procedure TGA5901S.sg_Grid1CanEditCell(Sender: TObject; ARow,
    ACol: Integer; var CanEdit: Boolean);
begin
    case ACol of
        6, 8: CanEdit := False
    else
        CanEdit := True;
    end;
end;

procedure TGA5901S.btnDelete2Click(Sender: TObject);
begin
    if MessageDlg('현재 선택된 자료를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
        if PageControl1.TabIndex = 0 then
        begin
            if sg_Grid1.RowCount > 2 then
            begin
                sg_Grid1.RemoveRows(sg_Grid1.Row, 1);
            end;
        end
        else if PageControl1.TabIndex = 1 then
        begin
            if sg_Grid1.RowCount > 1 then
            begin
                sg_Grid2.RemoveRows(sg_Grid2.Row, 1);
            end;
        end;
    end;
end;

procedure TGA5901S.GradRoundBtn3Click(Sender: TObject);
var
    nValue: string;
begin
    if MessageDlg('현재 선택된 자료를 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
        if PageControl1.TabIndex = 0 then
        begin
            nValue := 'B';
            ChangeGrid_Update(nValue, sg_Grid1);
        end
        else if PageControl1.TabIndex = 1 then
        begin
            nValue := 'Y';
            ChangeGrid_Update(nValue, sg_Grid2);
        end;
    end;
end;

procedure TGA5901S.ChangeGrid_Update(sValue: string; sGrid: TAdvStringGrid);
var
    nRow, StartRow: Integer;
    sYear: string;
begin
    if sValue = 'B' then StartRow := 2
    else if sValue = 'Y' then StartRow := 1;

    if sValue = 'B' then sYear := Year1.Text
    else if sValue = 'Y' then sYear := Year2.Text;

    with Temp_Query do
    begin
        Sql.Clear;
        Sql.Add('DELETE FROM GAWORKDAY ');
        Sql.Add(' WHERE WORK_GUBN = ' + QuotedStr(sValue) + ' ');
        Sql.Add('  AND WORK_YEAR  = ' + QuotedStr(sYear) + ' ');
        ExecSql;
    end;

    for nRow := StartRow to sGrid.RowCount - 1 do
    begin
        with Temp_Query do
        begin
            Sql.Clear;
            Sql.Add(' INSERT INTO GAWORKDAY (  WORK_GUBN ');
            Sql.Add('                         ,WORK_YEAR ');
            Sql.Add('                         ,YEAR      ');
            Sql.Add('                         ,INDTE1    ');
            Sql.Add('                         ,INDTE2    ');
            if sValue = 'B' then
            begin
                Sql.Add('                         ,WORK_BFMM ');
                Sql.Add('                         ,WORK_BFYY ');
            end;
            Sql.Add('                         ,YEAR_CNT  ');
            Sql.Add('                         ,COMMANT ) ');
            Sql.Add(' VALUES                (  :WORK_GUBN ');
            Sql.Add('                         ,:WORK_YEAR ');
            Sql.Add('                         ,:YEAR      ');
            Sql.Add('                         ,:INDTE1    ');
            Sql.Add('                         ,:INDTE2    ');
            if sValue = 'B' then
            begin
                Sql.Add('                         ,:WORK_BFMM ');
                Sql.Add('                         ,:WORK_BFYY ');
            end;
            Sql.Add('                         ,:YEAR_CNT  ');
            Sql.Add('                         ,:COMMANT ) ');
            Parameters.ParamByName('WORK_GUBN').Value := sValue;
            Parameters.ParamByName('WORK_YEAR').Value := sYear;
            Parameters.ParamByName('YEAR').Value := StrToIntDef(sGrid.Cells[1, nRow], 1);
            Parameters.ParamByName('INDTE1').Value := DeleteBar(sGrid.Cells[2, nRow]);
            Parameters.ParamByName('INDTE2').Value := DeleteBar(sGrid.Cells[3, nRow]);
            if sValue = 'B' then
            begin
                Parameters.ParamByName('WORK_BFMM').Value := StrToIntDef(sGrid.Cells[4, nRow], 0);
                Parameters.ParamByName('WORK_BFYY').Value := StrToIntDef(sGrid.Cells[5, nRow], 0);
            end;
            if sValue = 'Y' then
            begin
                Parameters.ParamByName('COMMANT').Value := sGrid.Cells[5, nRow];
                Parameters.ParamByName('YEAR_CNT').Value := StrToIntDef(sGrid.Cells[4, nRow], 0);
            end
            else
            begin
                Parameters.ParamByName('COMMANT').Value := '';
                Parameters.ParamByName('YEAR_CNT').Value := StrToIntDef(sGrid.Cells[7, nRow], 0);
            end;
            Memo2.Text := Sql.Text;
            ExecSql;
        end;
    end;
end;

procedure TGA5901S.GradRoundBtn5Click(Sender: TObject);
begin
    Close;
end;

procedure TGA5901S.GradRoundBtn7Click(Sender: TObject);
var
    s_Deptcd, s_jobtypecd: string;
    nRow: Integer;
begin
    Clear_AdvString_Grid;
    s_Deptcd := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1];
    s_jobtypecd := IntToStr(rg_2.itemIndex);
    with Search_Query do
    begin
        Sql.Clear;
        Sql.Add('SELECT A.ID,A.NM,A.IN_DTE,DEPT_NAME FROM GAINSAMT A, GAINSAMT_VIEW B,GBSALBCT C');
        Sql.Add('WHERE 1   =  1 ');
        Sql.Add('  AND A.ID = B.ID ');
        Sql.Add('  AND A.ID = C.ID ');
        Sql.Add('  AND RTRIM(A.RET_DTE) IS NULL ');
        if rg_1.ItemIndex > 0 then
        begin
            if Trim(s_Deptcd) <> '' then
            begin
                Sql.Add('  AND A.DEPT_CD = ' + QuotedStr(s_Deptcd) + ' ');
            end;
        end;
        if Trim(s_jobtypecd) <> '0' then
        begin
            if s_jobtypecd = '3' then
                s_jobtypecd := '4';
            Sql.Add('  AND C.JOBTYPE1_CD = ' + QuotedStr(s_jobtypecd) + ' ');
        end
        else
            Sql.Add('  AND C.JOBTYPE1_CD <> ''3'' ');
        Sql.Add(' AND A.JOBTYPE_CD NOT IN (''16'',''93'',''94'',''95'') ');
        Sql.Add(' ORDER BY A.IN_DTE ');
        //Sql.Add(' ORDER BY A.ID ');
        Open;
        if RecordCount > 0 then
        begin
            nRow := 1;
            First;
            while not Eof do
            begin
                with stgrid1 do
                begin
                    Cells[0, nRow] := IntToStr(nRow);
                    Cells[1, nRow] := '';
                    Cells[2, nRow] := Fields[0].AsString;
                    Cells[3, nRow] := Fields[1].AsString;
                    Cells[4, nRow] := Copy(Fields[2].AsString, 1, 4) + '-' + Copy(Fields[2].AsString, 5, 2) + '-' + Copy(Fields[2].AsString, 7, 2);
                    Cells[5, nRow] := Fields[3].AsString;
                    Cells[6, nRow] := '0';
                    Cells[7, nRow] := '0';
                    Cells[8, nRow] := '0';
                    Cells[9, nRow] := '0';
                    Cells[10, nRow] := '0';
                    Cells[11, nRow] := '0';
                end;
                Inc(nRow);
                stgrid1.RowCount := nRow;
                Next;
            end;
        end;
    end;
end;

procedure TGA5901S.GetWork_Procedure;
var
    nRow, nCnt: Integer;
    CurDte, Indte: string;
    nTemp1, nTemp2, nWorkYear: integer;
    nTemp4: Double;
begin
    if MessageDlg(se_Year.Text + '년도에 해당하는 년월차 작업을 하시겠습니까 ?',
        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        Exit;
    if stgrid1.RowCount > 1 then
    begin
        Panel2.Visible := True;
        Animate1.Active := True;
        Label12.Caption := '연월차 계산 중입니다.!!!';
        Gauge1.Visible := True;
        Gauge1.Progress := 0;
        Gauge1.MaxValue := stgrid1.RowCount - 1;
        if AllDelete.Checked then
            AllDelete_DataSet_Procedure;

        for nRow := 1 to stgrid1.RowCount - 1 do
        begin
            if Trim(stgrid1.Cells[2, nRow]) <> '' then
            begin
                with stgrid1 do
                begin
                    CurDte := '';
                    Indte  := '';
                    CurDte := IntToStr(se_Year.Value) + '1231';
                    Indte  := DeleteBar(Cells[4, nRow]);
                    nCnt   := 0;
                    nCnt   := Get_Wrok_Month(Indte, CurDte);
                    if Copy(Indte, 7, 2) < Copy(CurDte, 7, 2) then
                        nCnt := nCnt + 1;
                    nTemp1 := 0;
                    nTemp2 := 0;
                    nWorkYear := 0;
                    nWorkYear := Trunc(nCnt / 12);

                    //보존일수 가져우기
                    nTemp2 := 0;
                    nTemp2 := Get_YearWorkRepaceDate(Trim(stgrid1.Cells[2, nRow]));
                    Cells[6, nRow] := FormatFloat('###,##0', nTemp2);

                    if nWorkYear > 0 then
                    begin
                       //연차일수
                        Cells[8, nRow] := '15';
                        nTemp2 := WorkYear_Setting(DeleteBar(Cells[4, nRow]));

                        nTemp2 := 15 + WorkYear_Setting(DeleteBar(Cells[4, nRow]));

                        if nTemp2 > 25 then
                            nTemp2 := 25;
                        //합계..
                        Cells[9, nRow] := FormatFloat('###,##0', nTemp2);
                    end
                    else
                    begin
                       //8할 이상 체크해서 이상이면 15개...
                        nTemp1 := 0;
                        nTemp1 := Get_Wrok_Date(Indte, CurDte);
                        if nTemp1 > (365 * 0.8) then
                        begin
                            nTemp2 := 15;
                            Cells[8, nRow] := '15';
                            Cells[9, nRow] := Cells[8, nRow];
                        end
                        else
                        begin
                            if Copy(Indte, 7, 2) <> '01' then nCnt := nCnt - 1;
                            nTemp4 := (nCnt / 12) * 15;
                            nTemp2 := StrToInt(CeilFloatStr(nTemp4, 1));
                            Cells[8, nRow] := IntToStr(nTemp2);
                            Cells[9, nRow] := Cells[8, nRow];
                        end;
                    end;

               //누진일수
                    nTemp1 := nTemp2 - StrToInt(Cells[8, nRow]);
                    if nTemp1 < 0 then
                        nTemp1 := 0;
                    Cells[7, nRow] := FormatFloat('###,##0', nTemp1);

                    year_month_man_compute(Trim(Cells[2, nRow]));

               //사용일수
                    Cells[10, nRow] := FormatFloat('###,##0', Temp_Query.FieldByName('YMVAC_USE').AsFloat +
                        Temp_Query.FieldByName('YRVAC_USE').AsFloat);

               //지급일수
                    Cells[11, nRow] := IntToStr(StrToIntDef(Cells[6, nRow], 0) + StrToIntDef(Cells[9, nRow], 0) -
                        StrToIntDef(Cells[10, nRow], 0));
                end;
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Application.ProcessMessages;
            Panel2.Refresh;
        end;
        Panel2.Visible := False;
        ShowMessage('완료하였습니다.');
    end;
end;

procedure TGA5901S.GradRoundBtn14Click(Sender: TObject);
var
    cnt, cnt1, nRow: Integer;
    sCls, sDTE, sAPP_CLS, sAPP_DTE, sAPP_EDTE, sString, sString1, sString2, s_Deptcd, cmp_ID: string;
begin
    if (rg_1.ItemIndex = 1) then
    begin
        if (cb_deptcd.Text = '') then
        begin
            ShowMessage('소속부서를 선택하세요 !');
            Exit;
        end;
    end;

    try
        Clear_AdvString_Grid;
        s_Deptcd := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1];

        Application.ProcessMessages;

        Screen.Cursor := crHourGlass; //모래시계시작
        with CDSet2 do
        begin
            Sql.Clear; //보존    누진       연차일수   사용일수
            Sql.Add('SELECT A.ID,B.NM,B.IN_HOSPI_DT,COST_UNT_NAME,CMVAC_OCCR,YMVAC_OCCR,YRVAC_PYDY,YMVAC_USE,YMVAC_PYDY FROM GAPWKSTT A,GBSALBCT B, GAINSAMT_VIEW C');
            Sql.Add('WHERE 1 = 1 ');
            Sql.Add('  AND A.ID = B.ID ');
            Sql.Add('  AND A.ID = C.ID ');
            Sql.Add('  AND YR = ' + QuotedStr(se_Year.Text) + '  ');
            if rg_1.ItemIndex > 0 then
            begin
                if Trim(s_Deptcd) <> '' then
                begin
                    Sql.Add('  AND A.DEPT_CD = ' + QuotedStr(s_Deptcd) + ' ');
                end;
            end
            else
                Sql.Add('  AND B.JOBTYPE1_CD <> ''3'' ');
            Sql.Add(' ORDER BY B.IN_HOSPI_DT ');
            Memo1.Text := Sql.Text;
            Open;
            if RecordCount > 0 then
            begin
                nRow := 1;
                First;
                while not Eof do
                begin
                    with stgrid1 do
                    begin
                        Cells[0, nRow]  := IntToStr(nRow);
                        Cells[1, nRow]  := '';
                        Cells[2, nRow]  := Fields[0].AsString;
                        Cells[3, nRow]  := Fields[1].AsString;
                        Cells[4, nRow]  := Copy(Fields[2].AsString, 1, 4) + '-' + Copy(Fields[2].AsString, 5, 2) + '-' +
                                           Copy(Fields[2].AsString, 7, 2);
                        Cells[5, nRow]  := Fields[3].AsString;

                        Cells[6, nRow]  := FieldByName('CMVAC_OCCR').AsString;
                        Cells[7, nRow]  := FieldByName('YMVAC_OCCR').AsString;
                        Cells[8, nRow]  := FieldByName('YRVAC_PYDY').AsString;
                        Cells[9, nRow]  := IntToStr(StrToIntDef(Cells[7, nRow], 0) + StrToIntDef(Cells[8, nRow], 0));
                        Cells[10, nRow] := FieldByName('YMVAC_USE').AsString;
                        Cells[11, nRow] := FieldByName('YMVAC_PYDY').AsString;
                    end;
                    Inc(nRow);
                    stgrid1.RowCount := nRow;
                    Next;
                end;
            end;

        end;

        if stgrid1.RowCount > 1 then
            stgrid1.RowCount := stgrid1.RowCount - 1;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5901S.GradRoundBtn13Click(Sender: TObject);
var
    nCol, nRow, nRec: Integer;
begin
    Gauge1.Visible := True;
    Gauge1.Progress := 0;
    Gauge1.MaxValue := stgrid1.RowCount - 1;
    Panel2.Visible := True;
    Animate1.Active := True;
    Label12.Caption := '자료저장중입니다.!!!';

    for nRow := 1 to stgrid1.RowCount - 1 do
    begin
        if Trim(stgrid1.Cells[0, nRow]) <> '' then
        begin
            nRec := 0;
            nRec := Insert_DataSet_Procedure(
                                              stgrid1.Cells[2, nRow],
                                              stgrid1.Cells[6, nRow],
                                              stgrid1.Cells[7, nRow],
                                              stgrid1.Cells[8, nRow],
                                              stgrid1.Cells[10, nRow],
                                              stgrid1.Cells[11, nRow]);
        end;
        if nRec < 0 then
        begin
            ShowMessage('자료 저장시 오류가 발생하였습니다. 전산실에 문의 하시기 바랍니다.');
            Break;
            Exit;
        end;
        Gauge1.Progress := nRow;
        Application.ProcessMessages;
        Panel2.Refresh;
    end;
    Gauge1.Visible := False;
    Panel2.Visible := False;
    ShowMessage('저장완료하였습니다.');
end;


procedure TGA5901S.GradRoundBtn12Click(Sender: TObject);
var
    strGA8310R: string;
begin
    if (CDSet2.IsEmpty) then
    begin
        ShowMessage('데이터가 존재하지 않습니다.' + #13
            + '데이터를 조회하신후 인쇄버튼을 누르세요!');
        Exit;
    end;

    try
        Screen.Cursor := crHourGlass; //모래시계시작

        GA8310R := TGA8310R.create(Application);
        GA8310R.QRLabel9.Caption := '근태년도 : ' + se_Year.Text + '년';
        GA8310R.QRLabelDate.Caption :=
                      GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value + '년 ' +
                      GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value + '월 ' +
                      GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value + '일';


      //조회조건을 찍는다.
        strGA8310R := '조회조건 : ';
        if (rg_1.ItemIndex = 0) then
            strGA8310R := strGA8310R + '전체'
        else
            strGA8310R := strGA8310R + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,
                0];

        if rg_2.ItemIndex = 0 then
            strGA8310R := strGA8310R + ' 일반직'
        else
            strGA8310R := strGA8310R + ' 단시간';

        GA8310R.qrl_Condition.Caption := strGA8310R;

        if rg_2.ItemIndex = 0 then
        begin
            GA8310R.QRLabel49.Enabled := False;
            GA8310R.QRLabel61.Enabled := False;
            GA8310R.QRShape13.Enabled := False;
            GA8310R.QRShape1.Enabled  := False;
        end;

        Screen.Cursor := crDefault;
        GA8310R.QuickRep1.Preview;
        GA8310R.Close;
    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5901S.GradRoundBtn11Click(Sender: TObject);
begin
    if stgrid1.RowCount < 0 then
        Exit;
    if SaveDialog1.Execute then
    begin
        stgrid1.SaveToXLS(SaveDialog1.FileName);
    end;
end;

procedure TGA5901S.GradRoundBtn9Click(Sender: TObject);
var
    nRow, nFoct: Integer;
begin
    nFoct := stgrid1.Row;
    if stgrid1.RowCount > 1 then
    begin
        stgrid1.RemoveRows(stgrid1.Row, 1);
        for nRow := 1 to stgrid1.RowCount - 1 do
        begin
            stgrid1.Cells[0, nRow] := IntToStr(nRow);
        end;
    end;
    if stgrid1.RowCount > 1 then
    begin
        stgrid1.FixedCols := 1;
        stgrid1.FixedRows := 1;
        if nFoct >= stgrid1.RowCount then
            nFoct := stgrid1.RowCount - 1;
        stgrid1.SelectRange(1, 1, nFoct, nFoct);
        stgrid1.SetFocus;
    end;
end;

procedure TGA5901S.sg_Grid1CellValidate(Sender: TObject; ACol,
    ARow: Integer; var Value: string; var Valid: Boolean);
begin
    case ACol of
        4, 5: begin
                sg_Grid1.Cells[6, ARow] := IntToStr(StrToIntDef(sg_Grid1.Cells[4, ARow], 0) + StrToIntDef(sg_Grid1.Cells[5, ARow], 0));
            end;
        7: begin
                sg_Grid1.Cells[8, ARow] := IntToStr(StrToIntDef(sg_Grid1.Cells[6, ARow], 0) - StrToIntDef(sg_Grid1.Cells[7, ARow], 0));
            end;
    end;
end;

procedure TGA5901S.sg_Grid2GetEditMask(Sender: TObject; ACol,
    ARow: Integer; var Value: string);
begin
    case ACol of
        2, 3: Value := '0000-00-00;1;_';
    end;
end;

procedure TGA5901S.sg_Grid1KeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
        SendMessage(TAdvStringGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA5901S.GradRoundBtn15Click(Sender: TObject);
var
    nRow, nYear, nYear_Value: Integer;
begin
    AutoClearGrid2(sg_Grid2);
    nYear := Year2.Value;
    for nRow := 1 to 25 do
    begin
        sg_Grid2.Cells[1, nRow] := IntToStr(nRow);
        sg_Grid2.Cells[2, nRow] := IntToStr(nYear - nRow) + '-01-02';
        sg_Grid2.Cells[3, nRow] := IntToStr(nYear - (nRow - 1)) + '-01-01';

        if (nRow mod 2) <= 0 then
            nYear_Value := Trunc(nRow / 2) + 15 - 1
        else nYear_Value := Trunc(nRow / 2) + 15;

        if nYear_Value >= 25 then
            sg_Grid2.Cells[4, nRow] := '25'
        else
            sg_Grid2.Cells[4, nRow] := IntToStr(nYear_Value);

        sg_Grid2.RowCount := nRow;
    end;
end;

procedure TGA5901S.GradRoundBtn16Click(Sender: TObject);
var
    nRow, nYear, nYear_Value: Integer;
begin
    AutoClearGrid3(sg_Grid1);
    nYear := Year1.Value;
    for nRow := 1 to 27 do
    begin
        sg_Grid1.Cells[1, nRow + 1] := IntToStr(nRow);
        sg_Grid1.Cells[2, nRow + 1] := IntToStr(nYear - nRow) + '-01-02';
        sg_Grid1.Cells[3, nRow + 1] := IntToStr(nYear - (nRow - 1)) + '-01-01';
        sg_Grid1.Cells[4, nRow + 1] := '12';
        sg_Grid1.Cells[5, nRow + 1] := IntToStr(DeFault_YearValue + (nRow - 1));
        sg_Grid1.Cells[6, nRow + 1] := IntToStr(DeFault_YearValue + (nRow - 1) + 12);


        if (nRow mod 2) <= 0 then
            nYear_Value := Trunc(nRow / 2) + 15 - 1
        else nYear_Value := Trunc(nRow / 2) + 15;

        if nYear_Value >= 25 then
            sg_Grid1.Cells[7, nRow + 1] := '25'
        else
            sg_Grid1.Cells[7, nRow + 1] := IntToStr(nYear_Value);

        sg_Grid1.Cells[8, nRow + 1] := IntToStr(StrToIntDef(sg_Grid1.Cells[6, nRow + 1], 0) - StrToIntDef(sg_Grid1.Cells[7, nRow + 1], 0));

        sg_Grid1.RowCount := nRow + 1;
    end;
end;

procedure TGA5901S.GradRoundBtn8Click(Sender: TObject);
var
    nRow, nCnt: Integer;
    CurDte, Indte: string;
    nTemp1, nTemp2, nWorkYear: integer;
    nTemp4: Double;
begin
    if MessageDlg(se_Year.Text + '년도에 해당하는 년월차 작업을 하시겠습니까 ?',
        mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        Exit;
    if stgrid1.RowCount > 1 then
    begin
        Panel2.Visible := True;
        Animate1.Active := True;
        Label12.Caption := '연월차 계산 중입니다.!!!';
        Gauge1.Visible := True;
        Gauge1.Progress := 0;
        Gauge1.MaxValue := stgrid1.RowCount - 1;
        if AllDelete.Checked then
            AllDelete_DataSet_Procedure;

        for nRow := 1 to stgrid1.RowCount - 1 do
        begin
            if Trim(stgrid1.Cells[2, nRow]) <> '' then
            begin
                with stgrid1 do
                begin
                    Cells[6, nRow]  := IntToStr(GetWorkYearCnt_YYYYMM(se_Year.Text,'B','B',DeleteBar(stgrid1.Cells[4,nRow])));
                    Cells[7, nRow]  := IntToStr(GetWorkYearCnt_YYYYMM(se_Year.Text,'B','N',DeleteBar(stgrid1.Cells[4,nRow])));
                    Cells[8, nRow]  := IntToStr(GetWorkYearCnt_YYYYMM(se_Year.Text,'B','Y',DeleteBar(stgrid1.Cells[4,nRow])));
                    Cells[9, nRow]  := IntToStr(StrToInt(Cells[6, nRow]) + StrToInt(Cells[7, nRow]) + StrToInt(Cells[8, nRow]));
                    Cells[10, nRow] := '';
                    Cells[11, nRow] := '';
                    Cells[12, nRow] := '';
                end;
            end;
            Gauge1.Progress := Gauge1.Progress + 1;
            Application.ProcessMessages;
            Panel2.Refresh;
        end;
        Panel2.Visible := False;
        Animate1.Active := False;
        ShowMessage('완료하였습니다.');
    end;
end;

//-------------------------------------------------------------------------------//
//   Year : 연월차 연차(B/Y)  sGubn :연차보전/연차일수 구분
//   rgubn : 누진(N)/연차(Y)/보전(B)일수 구분  sIndte : 입사일자
//-------------------------------------------------------------------------------//

function TGA5901S.GetWorkYearCnt_YYYYMM(Year, sgubn, rgubn, sIndte: string): Integer;
var
    aQuery: TADOQuery;
    iResult: Integer;
    sDate: string;
begin
    try
        iResult := 1;
        with Temp_Query do
        begin
            Sql.Clear;
            Sql.Add('SELECT ISNULL(MIN(INDTE1),''19990101'') FROM  GAWORKDAY            ');
            Sql.Add('WHERE WORK_GUBN  =  ' + QuotedStr(sgubn) + '  ');
            Sql.Add(' AND  WORK_YEAR  = ' + QuotedStr(Year) + '    ');
            Open;
            sDate := Fields[0].AsString;
            if sDate < sIndte then
            begin
                Sql.Clear;
                Sql.Add('SELECT * FROM  GAWORKDAY                  ');
                Sql.Add('WHERE WORK_GUBN  =  ' + QuotedStr(sgubn) + ' ');
                Sql.Add(' AND  WORK_YEAR  = ' + QuotedStr(Year) + ' ');
                Sql.ADD(' AND  (INDTE1 >= ' + QuotedStr(sIndte) + '  AND  INDTE2 <= ' + QuotedStr(sIndte) + ' ) ');
                Open;
            end
            else
            begin
                Sql.Clear;
                Sql.Add('SELECT * FROM  GAWORKDAY                     ');
                Sql.Add('WHERE WORK_GUBN  =  ' + QuotedStr(sgubn) + ' ');
                Sql.Add(' AND  WORK_YEAR  = ' + QuotedStr(Year) + '   ');
                Sql.ADD(' AND  INDTE1 = ' + QuotedStr(sDate) + '      ');
                Open;
            end;
            if RecordCount > 0 then
            begin
                if rgubn = 'N' then
                    iResult := StrToIntDef(FieldByName('WORK_BFMM').AsString,0)
                else if rgubn = 'Y' then
                    iResult := StrToIntDef(FieldByName('WORK_BFYY').AsString,0)
                else if rgubn = 'B' then
                    iResult := StrToIntDef(FieldByName('YEAR_CNT').AsString,0);
            end;
        end;
    except on E: Exception do
        begin
            iResult := -1;
        end;
    end;
    Result := iResult;
end;
end.

