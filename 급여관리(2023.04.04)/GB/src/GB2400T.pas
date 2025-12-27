unit GB2400T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
    DBCtrls, Db, DBClient, DBGrids, ADODB, BaseGrid, AdvGrid,
    //sButtonControl, sCustomButton,
    RzPanel, RzRadGrp;

type
    TGB2400S = class(TForm)
        Panel2: TPanel;
        DS1: TDataSource;
        Svdlg_File: TSaveDialog;
        DBGridEH1: TDBGridEH;
        Label5: TLabel;
        ed_SaveFile: TEdit;
        StatusBar1: TStatusBar;
        CDSet_List: TADOQuery;
        CDSet1: TADOQuery;
        stgd_Data: TAdvStringGrid;
        Comm_List: TPanel;
        Panel3: TPanel;
        StatusBar2: TStatusBar;
        RadioButton1: TRadioButton;
        RadioButton2: TRadioButton;
        FieldList_Grid: TAdvStringGrid;
        Search_1: TPanel;
        Label4: TLabel;
        Label42: TLabel;
        Label45: TLabel;
        mskYM: TMaskEdit;
        spbt_YM: TSpinButton;
        cbxList: TComboBox;
        dblcbx_Pycd: TDBLookupComboBox;
        dblcbx_Hospi_Cls: TDBLookupComboBox;
        Label1: TLabel;
        Memo1: TMemo;
    rg_File: TRzRadioGroup;
    RzPanel3: TRzPanel;
    rg_JobType: TRzRadioGroup;
    RzPanel1: TRzPanel;
    BitBtn2: TBitBtn;
    bbt_Query: TBitBtn;
    spbt_SaveFile: TBitBtn;
    bbt_Exit: TBitBtn;
    BitBtn1: TBitBtn;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_Exit1Click(Sender: TObject);
        procedure bbt_Query1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure CDSet1BeforeInsert(DataSet: TDataSet);
        procedure spbt_SaveFile1Click(Sender: TObject);
        procedure mskYMEnter(Sender: TObject);
        procedure mskYMKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure spbt_YMDownClick(Sender: TObject);
        procedure spbt_YMUpClick(Sender: TObject);
        procedure cbxListChange(Sender: TObject);
        procedure cbxListEnter(Sender: TObject);
        procedure cbxListKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dblcbx_PycdClick(Sender: TObject);
        procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dblcbx_Hospi_ClsClick(Sender: TObject);
        procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure DBGridEH1TitleClick(Column: TColumnEH);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
            Rect: TRect; State: TGridDrawState);
        procedure BitBtn21Click(Sender: TObject);
        procedure FieldList_GridCanEditCell(Sender: TObject; ARow,
            ACol: Integer; var CanEdit: Boolean);
        procedure FieldList_GridCheckBoxClick(Sender: TObject; ACol,
            ARow: Integer; State: Boolean);
        procedure FieldList_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
            Rect: TRect; State: TGridDrawState);
        procedure RadioButton1Click(Sender: TObject);
        procedure RadioButton2Click(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure rg_File1Click(Sender: TObject);
    private
      { Private declarations }
        procedure StringGrid_Data_Setting;
        procedure StrGrid_Setting_GBMOSALT;
        function Check_FleldCount: Integer;
    public
        i_ColStart, i_RowStart: integer;
      { Public declarations }
    end;

var
    GB2400S: TGB2400S;

implementation

uses mUtils, GBDMT, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB2400S.FormShow(Sender: TObject);
begin
    GBDMS.CDSet_Sysdate.Active := True;
    mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
        GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
    GBDMS.CDSet_Sysdate.Active := False;
    GBDMS.CDSet_Py_Kind.Active := True;
    GBDMS.CDSet101.Active := True;
    StrGrid_Setting_GBMOSALT;
    dblcbx_Pycd.KeyValue := '1';
    dblcbx_Hospi_Cls.KeyValue := '1';
end;

procedure TGB2400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB2400S := nil;
    Action := caFree;
end;

procedure TGB2400S.bbt_Exit1Click(Sender: TObject);
begin
   // 폼을 닫는다.
    Close;
end;

procedure TGB2400S.StringGrid_Data_Setting;
var
    i_Col, i_Row, i: Integer;
begin

    stgd_Data.ColCount := CDSet1.FieldCount + 1;
    stgd_Data.RowCount := CDSet1.RecordCount;

    stgd_Data.Cells[1, 0] := '개인번호';
    stgd_Data.Cells[2, 0] := '성    명';
    stgd_Data.Cells[3, 0] := '주민번호';
    stgd_Data.Cells[4, 0] := '직    종';
    stgd_Data.Cells[5, 0] := '직    급';
    stgd_Data.Cells[6, 0] := '부    서';

    i_Col := 1;
    for i_Row := 1 to FieldList_Grid.RowCount - 1 do
    begin
        if Trim(FieldList_Grid.Cells[4, i_Row]) = 'Y' then
        begin
            stgd_Data.Cells[i_Col + 6, 0] := Trim(FieldList_Grid.Cells[2, i_Row]);
            INC(i_Col);
         //stgd_Data.Cells[i_Col + 1,0] := DBGridEH1.Columns.Items[i_Col].Title.Caption;
        end;
    end;

    with CDSet1 do
    begin
        i_Row := 1;
        First;
        while not Eof do
        begin
            stgd_Data.Cells[0, i_Row] := IntToStr(i_Row);
            for i := 0 to FieldCount - 1 do
            begin
                if i < 6 then
                    stgd_Data.Cells[i + 1, i_Row] := Trim(Fields[i].AsString)
                else
                    stgd_Data.Cells[i + 1, i_Row] := FormatFloat('###,##0', Fields[i].AsFloat);
            end;
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
        end;
    end;
    for i := 0 to stgd_Data.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(stgd_Data, i)
    end;
end;

procedure TGB2400S.bbt_Query1Click(Sender: TObject);
var
    gJobtype: string;
    sDate: string;
    nRow, nCol, Field_Count: Integer;
begin
    if Comm_List.Visible = True then
        Comm_List.Visible := False;
   {조회 일자 받아오기}
    sDate := fnDateChk(1, mskYM, cbxList, CDSet_List);
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
    if sDate = '' then
        exit;

   (*#+----------------------------------------------------------------------------+
   #|      RPC Name        : gba_sel_GBMOSALT2400                                |
   #|      Description     : 급여데이타 저장받기                                 |
   #|      Relational Table: GBMOSALT                                            |
   #|      AUTHOR          : 권혁준                                              |
   #+----------------------------------------------------------------------------+*)
    with CDSet1 do
    begin
        try
            GASPLHS := TGASPLHS.create(Application);
            GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
            GASPLHS.Show;
            GASPLHS.Refresh;
            Sql.Clear;
            Sql.Add('   SELECT   /*개인번호            */        ID           , ');
            Sql.Add('            /*성명                */        NM           , ');
            Sql.Add('            /*주민번호            */        SSN          , ');
            Sql.Add('            /*직종                */        C.CODNAME JOBTYPE_NM   , ');
            Sql.Add('            /*직급                */        D.CODNAME POSRK_NAME   , ');
            Sql.Add('            /*부서                */        DEPT_NM      , ');

            nCol := 0;
            Field_Count := Check_FleldCount;
            for nRow := 1 to FieldList_Grid.RowCount - 1 do
            begin
                if Trim(FieldList_Grid.Cells[4, nRow]) = 'Y' then
                begin
                    if rg_File.ItemIndex > 0 then
                    begin
                        //if Trim(FieldList_Grid.Cells[5, nRow]) = 'S' then
                        begin
                            if (nCol <> Field_Count - 1) then
                                Sql.Add('   ' + Trim(FieldList_Grid.Cells[3, nRow]) + ', ')
                            else
                                Sql.Add('   ' + Trim(FieldList_Grid.Cells[3, nRow]) + '  ');
                        end;
                        INC(nCol);
                    end
                    else
                    begin
                        if (nCol <> Field_Count - 1) then
                            Sql.Add('   ' + Trim(FieldList_Grid.Cells[3, nRow]) + ', ')
                        else
                            Sql.Add('   ' + Trim(FieldList_Grid.Cells[3, nRow]) + '  ');
                        INC(nCol);
                    end;
                end;
            end;
            if rg_File.ItemIndex = 0 then
                Sql.Add('     FROM GBMOSALT A, CCDEPART B,                           ')
            else if rg_File.ItemIndex = 1 then
                Sql.Add('     FROM GBSASOCT A, CCDEPART B,                           ')
            else
                Sql.Add('     FROM GBCAMOSALT A, CCDEPART B,                         ');
            Sql.Add('     (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''005''AND YN IN (''Y'', ''y'')) C, ');
            Sql.Add('     (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''007''AND YN IN (''Y'', ''y'')) D  ');

            Sql.Add('    WHERE PY_DT       = ' + '''' + Trim(sDate) + '''   ');
            if Trim(dblcbx_Pycd.Text) <> '' then
                Sql.Add('      AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''' , PY_CD       ) ');
            if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                Sql.Add('      AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) +
                    ''' , HOSPI_CLS   ) ');
            if Trim(gJobtype) <> '' then
                Sql.Add('      AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
            Sql.Add('      AND A.COST_UNT_CD *= B.DEPT_CD                            ');
            Sql.Add('      AND A.JOBTYPE_CD  *= C.CCD                            ');
            Sql.Add('      AND A.POSRK_CD    *= D.CCD                            ');
            Memo1.Text := Sql.Text;
            Open;
        finally
            GASPLHS.Hide;
            GASPLHS.Free;
        end;
    end;
   {조회 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
    if CDSet1.RecordCount < 1 then {GBSALBCT에 직원 자료가 없다면}
    begin
        MessageDlg('급여기본정보에 해당 조건의 자료가 없습니다.' + #13 +
            '조회조건을 확인하신 후 조회하십시요.', mtWarning, [mbOK], 0);
        Exit;
    end;
    StringGrid_Data_Setting;
end;

procedure TGB2400S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
    MessageDlg('죄송합니다. 추가하실 수 없습니다. ' + #13 +
        '조회 후 PC로 저장만 가능합니다.', mtInformation, [mbOK], 0);
    Abort;
end;

procedure TGB2400S.spbt_SaveFile1Click(Sender: TObject);
var
    i_col, i_row, i: integer;
    outfile: TextFile;
    s_writeln, s_FileName: string;
begin
    if not CDSet1.Active then
    begin
        MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
        Exit;
    end;

    Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
    Svdlg_File.Filter := 'XLS files (*.xls)|*.xls';
    Svdlg_File.FilterIndex := 1;

    if Svdlg_File.Execute then
    begin
        s_FileName := Svdlg_File.FileName;
        stgd_Data.SaveToXLS(s_FileName + '.xls');
        MessageDlg('조회내용의 PC저장을 완료하였습니다.', mtInformation, [mbOK], 0);
        CDSet1.First;
    end;
end;

(* 지급월별로 급여내역을 확인하기 위한 일련의 function들 begin *)

procedure TGB2400S.mskYMEnter(Sender: TObject);
begin
     mskYM.SelStart := 7;
end;

procedure TGB2400S.mskYMKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
     if Key = vk_Return then
        prPayList(1, 1, 0, mskYM, cbxList, nil, CDSet_List)

     else if key = vk_Up then
          spbt_YMUpClick(Sender)

     else if key = vk_Down then
          spbt_YMDownClick(Sender);
end;

procedure TGB2400S.spbt_YMDownClick(Sender: TObject);
begin
     if ActiveControl.Name <> mskYM.Name then
        mskYM.SetFocus;

     prDateUpDn(-1, mskYM, cbxList, nil, dblcbx_Pycd, dblcbx_Hospi_Cls);

     if rg_File.ItemIndex = 0 then
        prPayList(1, 1, 0, mskYM, cbxList, nil, CDSet_List)
        
     else if rg_File.ItemIndex = 1 then
          prSasoList(1, 1, 0, mskYM, cbxList, nil, CDSet_List)

     else
         prChaList(1, 1, 0, mskYM, cbxList, nil, CDSet_List);
end;

procedure TGB2400S.spbt_YMUpClick(Sender: TObject);
begin
     if ActiveControl.Name <> mskYM.Name then
        mskYM.SetFocus;

     prDateUpDn(1, mskYM, cbxList, nil, dblcbx_Pycd, dblcbx_Hospi_Cls);

     if rg_File.ItemIndex = 0 then
        prPayList(1, 1, 0, mskYM, cbxList, nil, CDSet_List)

     else if rg_File.ItemIndex = 1 then
          prSasoList(1, 1, 0, mskYM, cbxList, nil, CDSet_List)
          
     else
         prChaList(1, 1, 0, mskYM, cbxList, nil, CDSet_List);
end;

procedure TGB2400S.cbxListChange(Sender: TObject);
begin
    if cbxList.Text <> '' then
    begin
        CDSet_List.RecNo := cbxList.ItemIndex + 1;

        dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
//        dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
//        rg_Jobtype.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
        rg_Jobtype.ItemIndex := JobType1_Idx_Check(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    end;
end;

procedure TGB2400S.cbxListEnter(Sender: TObject);
begin
   //prPayList(0, 1, 0, mskYM, cbxList, nil, CDSet_List);
    if (rg_File.ItemIndex = 0) or (rg_File.ItemIndex = 2) then
        prPayList(0, 1, 0, mskYM, cbxList, nil, CDSet_List)
    else if rg_File.ItemIndex = 1 then
        prSasoList(1, 1, 0, mskYM, cbxList, nil, CDSet_List)
    else
        prChaList(1, 1, 0, mskYM, cbxList, nil, CDSet_List);

end;

procedure TGB2400S.cbxListKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_delete then
        cbxList.ItemIndex := -1;
end;

procedure TGB2400S.dblcbx_PycdClick(Sender: TObject);
begin
    if CDSet_List.Active = True then
        if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value then
            cbxList.ItemIndex := -1;
end;

procedure TGB2400S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_delete then
        dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2400S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
    if CDSet_List.Active = True then
        if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value then
            cbxList.ItemIndex := -1;
end;

procedure TGB2400S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_delete then
        dblcbx_Hospi_Cls.KeyValue := '';
end; (* 지급월별로 급여내역을 확인하기 위한 일련의 function들 End *)

procedure TGB2400S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   {calculated된 column은 정렬이 안된다.}
    if not (Column.Field.Calculated or Column.Field.Lookup) then
    begin
      //prProgressAct( GB2400S, pn_Progress, ani_Sort, lb_Sort );
      //CDSet1.IndexFieldNames := Column.Field.FieldName;
        DBGridEH1.ShowHint := False;
      //prProgressStop( pn_Progress, ani_Sort, lb_Sort );
    end
    else
    begin
        DBGridEH1.ShowHint := True;
        DBGridEH1.Hint := '정렬이 안됩니다.';
    end;
end;

procedure TGB2400S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    GBDMS.CDSet_Py_Kind.Active := False;
    GBDMS.CDSet101.Active := False;
end;

procedure TGB2400S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
    Rect: TRect; State: TGridDrawState);
begin
    if (ARow >= 0) and (ACol <= 6) then
    begin
        StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
    end;

end;

procedure TGB2400S.BitBtn21Click(Sender: TObject);
begin
    if Comm_List.Visible = False then
        Comm_List.Visible := True
    else
        Comm_List.Visible := False;
end;

procedure TGB2400S.StrGrid_Setting_GBMOSALT;
var
    i, j: Integer;
begin
    FieldList_Grid.RowCount := 32;
    for i := 1 to FieldList_Grid.RowCount - 1 do
    begin
        for j := 1 to FieldList_Grid.ColCount - 1 do
        begin
            FieldList_Grid.Cells[j, i] := '';
        end;
    end;

    FieldList_Grid.Cells[0, 0] := '';
    FieldList_Grid.Cells[1, 0] := '';
    FieldList_Grid.Cells[2, 0] := '항 목';
   //FieldList_Grid.Cells[3,0]  := '항목필드';

    FieldList_Grid.Cells[5, 1] := 'S';  FieldList_Grid.Cells[2, 1]  := '본봉100%';                FieldList_Grid.Cells[4, 1]  := 'Y'; FieldList_Grid.Cells[3, 1]  := 'PYMT_HUND';
    FieldList_Grid.Cells[5, 2] := 'S';  FieldList_Grid.Cells[2, 2]  := '본봉';                    FieldList_Grid.Cells[4, 2]  := 'Y'; FieldList_Grid.Cells[3, 2]  := 'PYMT_BON';
    FieldList_Grid.Cells[5, 3] := 'S';  FieldList_Grid.Cells[2, 3]  := '상여금';                  FieldList_Grid.Cells[4, 3]  := 'Y'; FieldList_Grid.Cells[3, 3]  := 'BNS';

    FieldList_Grid.Cells[5, 4] := 'S';  FieldList_Grid.Cells[2, 4]  := '명절휴가비';              FieldList_Grid.Cells[4, 4]  := 'Y'; FieldList_Grid.Cells[3, 4]  := 'TVAC_BON';
    FieldList_Grid.Cells[5, 5] := 'S';  FieldList_Grid.Cells[2, 5]  := '여름휴가비';              FieldList_Grid.Cells[4, 5]  := 'Y'; FieldList_Grid.Cells[3, 5]  := 'STVAC_BON';
    FieldList_Grid.Cells[5, 6] := 'S';  FieldList_Grid.Cells[2, 6]  := '직책수당';                FieldList_Grid.Cells[4, 6]  := 'Y'; FieldList_Grid.Cells[3, 6]  := 'DUTY_ALW';
    FieldList_Grid.Cells[5, 7] := 'S';  FieldList_Grid.Cells[2, 7]  := '장애인진료수당';          FieldList_Grid.Cells[4, 7]  := 'Y'; FieldList_Grid.Cells[3, 7]  := 'OTH5_ALW';
    FieldList_Grid.Cells[5, 8] := 'S';  FieldList_Grid.Cells[2, 8]  := '장애인의날행사지원수당';  FieldList_Grid.Cells[4, 8]  := 'Y'; FieldList_Grid.Cells[3, 8]  := 'SDAY_ALW';
    FieldList_Grid.Cells[5, 9] := 'S';  FieldList_Grid.Cells[2, 9]  := '가족수당';                FieldList_Grid.Cells[4, 9]  := 'Y'; FieldList_Grid.Cells[3, 9]  := 'FAMLY_ALW';
    FieldList_Grid.Cells[5, 10] := 'S'; FieldList_Grid.Cells[2, 10] := '교통보조비';              FieldList_Grid.Cells[4, 10] := 'Y'; FieldList_Grid.Cells[3, 10] := 'TRAF_SPRT_M';
    FieldList_Grid.Cells[5, 11] := 'S'; FieldList_Grid.Cells[2, 11] := '휴일근무수당';            FieldList_Grid.Cells[4, 11] := 'Y'; FieldList_Grid.Cells[3, 11] := 'HOLI_ALW';
    FieldList_Grid.Cells[5, 12] := 'S'; FieldList_Grid.Cells[2, 12] := '시간외수당';              FieldList_Grid.Cells[4, 12] := 'Y'; FieldList_Grid.Cells[3, 12] := 'OT_ALW';
    FieldList_Grid.Cells[5, 13] := 'S'; FieldList_Grid.Cells[2, 13] := '야간근무수당';            FieldList_Grid.Cells[4, 13] := 'Y'; FieldList_Grid.Cells[3, 13] := 'NGT_ALW';
    FieldList_Grid.Cells[5, 14] := 'S'; FieldList_Grid.Cells[2, 14] := '단시간시간급';            FieldList_Grid.Cells[4, 14] := 'Y'; FieldList_Grid.Cells[3, 14] := 'PTM_PTMPY';
    FieldList_Grid.Cells[5, 15] := 'S'; FieldList_Grid.Cells[2, 15] := '통상임금';                FieldList_Grid.Cells[4, 15] := 'Y'; FieldList_Grid.Cells[3, 15] := 'NORMAL_SAL';
    FieldList_Grid.Cells[5, 16] := 'S'; FieldList_Grid.Cells[2, 16] := '급여총액';                FieldList_Grid.Cells[4, 16] := 'Y'; FieldList_Grid.Cells[3, 16] := 'PY_T_SUM';
    FieldList_Grid.Cells[5, 17] := 'G'; FieldList_Grid.Cells[2, 17] := '갑근세징수액';            FieldList_Grid.Cells[4, 17] := 'Y';
    FieldList_Grid.Cells[3, 17] := 'CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END  PAY_GATAX';
    FieldList_Grid.Cells[5, 18] := 'G'; FieldList_Grid.Cells[2, 18] := '급여주민세';     FieldList_Grid.Cells[4, 18] := 'Y';
    FieldList_Grid.Cells[3, 18] := 'CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END  PAY_RES_TAX';
    FieldList_Grid.Cells[5, 19] := 'G'; FieldList_Grid.Cells[2, 19] := '국민연금';       FieldList_Grid.Cells[4, 19] := 'Y'; FieldList_Grid.Cells[3, 19] := 'NPEN_MONY';
    FieldList_Grid.Cells[5, 20] := 'G'; FieldList_Grid.Cells[2, 20] := '의료보험료';     FieldList_Grid.Cells[4, 20] := 'Y'; FieldList_Grid.Cells[3, 20] := 'SPARE_2';
    FieldList_Grid.Cells[5, 21] := 'G'; FieldList_Grid.Cells[2, 21] := '장기요양보험료'; FieldList_Grid.Cells[4, 21] := 'Y'; FieldList_Grid.Cells[3, 21] := 'SPARE_1';

    FieldList_Grid.Cells[5, 22] := 'G'; FieldList_Grid.Cells[2, 22] := '고용보험'; FieldList_Grid.Cells[4, 22] := 'Y'; FieldList_Grid.Cells[3, 22] := 'EMP_INS';

    FieldList_Grid.Cells[5, 23] := 'G'; FieldList_Grid.Cells[2, 23] := '농어촌특별세'; FieldList_Grid.Cells[4, 23] := 'Y'; FieldList_Grid.Cells[3, 23] := 'RURAL_TAX';
    FieldList_Grid.Cells[5, 24] := 'G'; FieldList_Grid.Cells[2, 24] := '비과세';       FieldList_Grid.Cells[4, 24] := 'Y'; FieldList_Grid.Cells[3, 24] := 'EXEMPT';
    FieldList_Grid.Cells[5, 25] := 'G'; FieldList_Grid.Cells[2, 25] := '공제액계';     FieldList_Grid.Cells[4, 25] := 'Y'; FieldList_Grid.Cells[3, 25] := 'D_MONY_SUM';
    FieldList_Grid.Cells[5, 26] := 'S'; FieldList_Grid.Cells[2, 26] := '실수령액';     FieldList_Grid.Cells[4, 26] := 'Y'; FieldList_Grid.Cells[3, 26] := 'NETINCOM';
    FieldList_Grid.Cells[5, 27] := 'S'; FieldList_Grid.Cells[2, 27] := '연월차수당';   FieldList_Grid.Cells[4, 27] := 'Y'; FieldList_Grid.Cells[3, 27] := 'NOREST_ALW';
    FieldList_Grid.Cells[5, 28] := 'G'; FieldList_Grid.Cells[2, 28] := '기부금';       FieldList_Grid.Cells[4, 28] := 'Y'; FieldList_Grid.Cells[3, 28] := 'DONAT_MONY';
    FieldList_Grid.Cells[5, 29] := 'G'; FieldList_Grid.Cells[2, 29] := '산재보험';     FieldList_Grid.Cells[4, 29] := 'Y'; FieldList_Grid.Cells[3, 29] := 'INDI_INS';
    FieldList_Grid.Cells[5, 30] := 'S'; FieldList_Grid.Cells[2, 30] := '연차수당';     FieldList_Grid.Cells[4, 30] := 'Y'; FieldList_Grid.Cells[3, 30] := 'NPEN_DCSN';
    FieldList_Grid.Cells[5, 31] := 'G'; FieldList_Grid.Cells[2, 31] := '정산갑근';     FieldList_Grid.Cells[4, 31] := 'Y'; FieldList_Grid.Cells[3, 31] := 'RETCOM_ALW';
    FieldList_Grid.Cells[5, 32] := 'G'; FieldList_Grid.Cells[2, 32] := '정산주민';     FieldList_Grid.Cells[4, 32] := 'Y'; FieldList_Grid.Cells[3, 32] := 'RETCOM_D_MN';
   //FieldList_Grid.Cel5ls[2,89] := '1월갑근';           FieldList_Grid.Cells[4,89] := 'N';FieldList_Grid.Cells[3,89] := 'EM_DANG_ALW';
   //FieldList_Grid.Cel5ls[2,90] := '1월주민';           FieldList_Grid.Cells[4,90] := 'N';FieldList_Grid.Cells[3,90] := 'IM_DANG_ALW';

    for i := 1 to FieldList_Grid.RowCount - 1 do
    begin
        FieldList_Grid.AddCheckBox(1, i, True, True);
        if i <= 32 then
        begin
            FieldList_Grid.Cells[4, i] := 'Y';
            FieldList_Grid.SetCheckBoxState(1, i, True);
        end;
        FieldList_Grid.Cells[0, i] := IntToStr(i);
    end;
    for i := 1 to FieldList_Grid.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(FieldList_Grid, i);
    end;
    FieldList_Grid.ColWidths[3] := 0;
    FieldList_Grid.ColWidths[4] := 0;
    FieldList_Grid.ColWidths[5] := 0;
end;

{
procedure TGB2400S.StrGrid_Setting_GBMOSALT;
var
    i, j: Integer;
begin
    FieldList_Grid.RowCount := 93;
    for i := 1 to FieldList_Grid.RowCount - 1 do
    begin
        for j := 1 to FieldList_Grid.ColCount - 1 do
        begin
            FieldList_Grid.Cells[j, i] := '';
        end;
    end;

    FieldList_Grid.Cells[0, 0] := '';
    FieldList_Grid.Cells[1, 0] := '';
    FieldList_Grid.Cells[2, 0] := '항 목';
   //FieldList_Grid.Cells[3,0]  := '항목필드';

    FieldList_Grid.Cells[5, 1] := 'S'; FieldList_Grid.Cells[2, 1] := '본봉100%'; FieldList_Grid.Cells[4, 1] := 'Y'; FieldList_Grid.Cells[3, 1] := 'PYMT_HUND';
    FieldList_Grid.Cells[5, 2] := 'S'; FieldList_Grid.Cells[2, 2] := '본봉'; FieldList_Grid.Cells[4, 2] := 'Y'; FieldList_Grid.Cells[3, 2] := 'PYMT_BON';
    FieldList_Grid.Cells[5, 3] := 'S'; FieldList_Grid.Cells[2, 3] := '상여금'; FieldList_Grid.Cells[4, 3] := 'Y'; FieldList_Grid.Cells[3, 3] := 'BNS';
    FieldList_Grid.Cells[5, 4] := 'S'; FieldList_Grid.Cells[2, 4] := '특별상여금'; FieldList_Grid.Cells[4, 4] := 'Y'; FieldList_Grid.Cells[3, 4] := 'SPC_BNS';
    FieldList_Grid.Cells[5, 5] := 'S'; FieldList_Grid.Cells[2, 5] := '가계지원비'; FieldList_Grid.Cells[4, 5] := 'Y'; FieldList_Grid.Cells[3, 5] := 'PTRAIN_MN';
    FieldList_Grid.Cells[5, 6] := 'S'; FieldList_Grid.Cells[2, 6] := '효도휴가비'; FieldList_Grid.Cells[4, 6] := 'Y'; FieldList_Grid.Cells[3, 6] := 'TVAC_BON';
    FieldList_Grid.Cells[5, 7] := 'S'; FieldList_Grid.Cells[2, 7] := '대민업무지원비'; FieldList_Grid.Cells[4, 7] := 'Y'; FieldList_Grid.Cells[3, 7] := 'OTH1_ALW';
    FieldList_Grid.Cells[5, 8] := 'S'; FieldList_Grid.Cells[2, 8] := '업무보조비'; FieldList_Grid.Cells[4, 8] := 'Y'; FieldList_Grid.Cells[3, 8] := 'PRMT_ALW';
    FieldList_Grid.Cells[5, 9] := 'S'; FieldList_Grid.Cells[2, 9] := '직책수당'; FieldList_Grid.Cells[4, 9] := 'Y'; FieldList_Grid.Cells[3, 9] := 'DUTY_ALW';
    FieldList_Grid.Cells[5, 10] := 'S'; FieldList_Grid.Cells[2, 10] := '장기근속수당'; FieldList_Grid.Cells[4, 10] := 'Y'; FieldList_Grid.Cells[3, 10] := 'LTERM_ALW';
    FieldList_Grid.Cells[5, 11] := 'S'; FieldList_Grid.Cells[2, 11] := '가계보조수당'; FieldList_Grid.Cells[4, 11] := 'Y'; FieldList_Grid.Cells[3, 11] := 'LVSPRT_ALW';
    FieldList_Grid.Cells[5, 12] := 'S'; FieldList_Grid.Cells[2, 12] := '기술수당'; FieldList_Grid.Cells[4, 12] := 'Y'; FieldList_Grid.Cells[3, 12] := 'TECH_ALW';
    FieldList_Grid.Cells[5, 13] := 'S'; FieldList_Grid.Cells[2, 13] := '별정수당'; FieldList_Grid.Cells[4, 13] := 'Y'; FieldList_Grid.Cells[3, 13] := 'SPEC_ALW';
    FieldList_Grid.Cells[5, 14] := 'S'; FieldList_Grid.Cells[2, 14] := '위험수당'; FieldList_Grid.Cells[4, 14] := 'Y'; FieldList_Grid.Cells[3, 14] := 'DNGR_ALW';
    FieldList_Grid.Cells[5, 15] := 'S'; FieldList_Grid.Cells[2, 15] := '가족수당'; FieldList_Grid.Cells[4, 15] := 'Y'; FieldList_Grid.Cells[3, 15] := 'FAMLY_ALW';
    FieldList_Grid.Cells[5, 16] := 'S'; FieldList_Grid.Cells[2, 16] := '출납수당'; FieldList_Grid.Cells[4, 16] := 'Y'; FieldList_Grid.Cells[3, 16] := 'MNTR_ALW';
    FieldList_Grid.Cells[5, 17] := 'S'; FieldList_Grid.Cells[2, 17] := '급식보조비'; FieldList_Grid.Cells[4, 17] := 'Y'; FieldList_Grid.Cells[3, 17] := 'MEAL_SPRT_M';
    FieldList_Grid.Cells[5, 18] := 'S'; FieldList_Grid.Cells[2, 18] := '교통보조비'; FieldList_Grid.Cells[4, 18] := 'Y'; FieldList_Grid.Cells[3, 18] := 'TRAF_SPRT_M';
    FieldList_Grid.Cells[5, 19] := 'S'; FieldList_Grid.Cells[2, 19] := '중고학자금'; FieldList_Grid.Cells[4, 19] := 'Y'; FieldList_Grid.Cells[3, 19] := 'TEEN_FEE';
    FieldList_Grid.Cells[5, 20] := 'S'; FieldList_Grid.Cells[2, 20] := '대학학비보조'; FieldList_Grid.Cells[4, 20] := 'Y'; FieldList_Grid.Cells[3, 20] := 'UNIV_SPRT';
    FieldList_Grid.Cells[5, 21] := 'S'; FieldList_Grid.Cells[2, 21] := '비서수당'; FieldList_Grid.Cells[4, 21] := 'Y'; FieldList_Grid.Cells[3, 21] := 'SEC_ALW';
    FieldList_Grid.Cells[5, 22] := 'S'; FieldList_Grid.Cells[2, 22] := '대우수당'; FieldList_Grid.Cells[4, 22] := 'Y'; FieldList_Grid.Cells[3, 22] := 'DWOO_ALW';
    FieldList_Grid.Cells[5, 23] := 'S'; FieldList_Grid.Cells[2, 23] := '감사수당'; FieldList_Grid.Cells[4, 23] := 'Y'; FieldList_Grid.Cells[3, 23] := 'AUDT_ALW';
    FieldList_Grid.Cells[5, 24] := 'S'; FieldList_Grid.Cells[2, 24] := '휴일근무수당'; FieldList_Grid.Cells[4, 24] := 'Y'; FieldList_Grid.Cells[3, 24] := 'HOLI_ALW';
    FieldList_Grid.Cells[5, 25] := 'S'; FieldList_Grid.Cells[2, 25] := '시간외수당'; FieldList_Grid.Cells[4, 25] := 'Y'; FieldList_Grid.Cells[3, 25] := 'OT_ALW';
    FieldList_Grid.Cells[5, 26] := 'S'; FieldList_Grid.Cells[2, 26] := '야간근무수당'; FieldList_Grid.Cells[4, 26] := 'Y'; FieldList_Grid.Cells[3, 26] := 'NGT_ALW';
    FieldList_Grid.Cells[5, 27] := 'S'; FieldList_Grid.Cells[2, 27] := '통상야근수당'; FieldList_Grid.Cells[4, 27] := 'Y'; FieldList_Grid.Cells[3, 27] := 'NNGT_ALW';
    FieldList_Grid.Cells[5, 28] := 'S'; FieldList_Grid.Cells[2, 28] := '명절근무수당'; FieldList_Grid.Cells[4, 28] := 'Y'; FieldList_Grid.Cells[3, 28] := 'TVAC_WKALW';
    FieldList_Grid.Cells[5, 29] := 'S'; FieldList_Grid.Cells[2, 29] := '야간가산금'; FieldList_Grid.Cells[4, 29] := 'Y'; FieldList_Grid.Cells[3, 29] := 'COO_TRT_ALW';
    FieldList_Grid.Cells[5, 30] := 'S'; FieldList_Grid.Cells[2, 30] := '당직비'; FieldList_Grid.Cells[4, 30] := 'Y'; FieldList_Grid.Cells[3, 30] := 'ONWTCH_MN';
    FieldList_Grid.Cells[5, 31] := 'S'; FieldList_Grid.Cells[2, 31] := '감정수당'; FieldList_Grid.Cells[4, 31] := 'Y'; FieldList_Grid.Cells[3, 31] := 'OTHER_PY1';
    FieldList_Grid.Cells[5, 32] := 'S'; FieldList_Grid.Cells[2, 32] := '진료수당'; FieldList_Grid.Cells[4, 32] := 'Y'; FieldList_Grid.Cells[3, 32] := 'TRT_ALW';
    FieldList_Grid.Cells[5, 33] := 'S'; FieldList_Grid.Cells[2, 33] := '선택진료수당'; FieldList_Grid.Cells[4, 33] := 'Y'; FieldList_Grid.Cells[3, 33] := 'PRTRT_ALW';
    FieldList_Grid.Cells[5, 34] := 'S'; FieldList_Grid.Cells[2, 34] := '연구보조비'; FieldList_Grid.Cells[4, 34] := 'Y'; FieldList_Grid.Cells[3, 34] := 'RSRCH_ALW';
    FieldList_Grid.Cells[5, 35] := 'S'; FieldList_Grid.Cells[2, 35] := '국고교원보조'; FieldList_Grid.Cells[4, 35] := 'Y'; FieldList_Grid.Cells[3, 35] := 'NT_TEACH_S';
    FieldList_Grid.Cells[5, 36] := 'S'; FieldList_Grid.Cells[2, 36] := '정액교육지원비'; FieldList_Grid.Cells[4, 36] := 'Y'; FieldList_Grid.Cells[3, 36] := 'FX_EDU_S';
    FieldList_Grid.Cells[5, 37] := 'S'; FieldList_Grid.Cells[2, 37] := '교재연구비'; FieldList_Grid.Cells[4, 37] := 'Y'; FieldList_Grid.Cells[3, 37] := 'TEXT_RSRCH';
    FieldList_Grid.Cells[5, 38] := 'S'; FieldList_Grid.Cells[2, 38] := '교수직연구비'; FieldList_Grid.Cells[4, 38] := 'Y'; FieldList_Grid.Cells[3, 38] := 'PROF_RSRCH';
    FieldList_Grid.Cells[5, 39] := 'S'; FieldList_Grid.Cells[2, 39] := '교수직치과성과급'; FieldList_Grid.Cells[4, 39] := 'Y'; FieldList_Grid.Cells[3, 39] := 'PROF_DENBN';
    FieldList_Grid.Cells[5, 40] := 'S'; FieldList_Grid.Cells[2, 40] := '봉급조정수당'; FieldList_Grid.Cells[4, 40] := 'Y'; FieldList_Grid.Cells[3, 40] := 'LDR_ALW';
    FieldList_Grid.Cells[5, 41] := 'S'; FieldList_Grid.Cells[2, 41] := '차액보전금'; FieldList_Grid.Cells[4, 41] := 'Y'; FieldList_Grid.Cells[3, 41] := 'OTH_DR';
    FieldList_Grid.Cells[5, 42] := 'S'; FieldList_Grid.Cells[2, 42] := '보건수당'; FieldList_Grid.Cells[4, 42] := 'Y'; FieldList_Grid.Cells[3, 42] := 'OTH2_ALW';
    FieldList_Grid.Cells[5, 43] := 'G'; FieldList_Grid.Cells[2, 43] := '생휴공제'; FieldList_Grid.Cells[4, 43] := 'Y'; FieldList_Grid.Cells[3, 43] := 'OTH_D_MN2';
    FieldList_Grid.Cells[5, 44] := 'S'; FieldList_Grid.Cells[2, 44] := '단시간시간급'; FieldList_Grid.Cells[4, 44] := 'Y'; FieldList_Grid.Cells[3, 44] := 'PTM_PTMPY';
    FieldList_Grid.Cells[5, 45] := 'S'; FieldList_Grid.Cells[2, 45] := '단시간ＯＴ수당'; FieldList_Grid.Cells[4, 45] := 'Y'; FieldList_Grid.Cells[3, 45] := 'PTM_OTPY';
    FieldList_Grid.Cells[5, 46] := 'S'; FieldList_Grid.Cells[2, 46] := '기타지급'; FieldList_Grid.Cells[4, 46] := 'Y'; FieldList_Grid.Cells[3, 46] := 'OTHER_PY2';
    FieldList_Grid.Cells[5, 47] := 'S'; FieldList_Grid.Cells[2, 47] := '통상임금'; FieldList_Grid.Cells[4, 47] := 'Y'; FieldList_Grid.Cells[3, 47] := 'NORMAL_SAL';
    FieldList_Grid.Cells[5, 48] := 'S'; FieldList_Grid.Cells[2, 48] := '급여총액'; FieldList_Grid.Cells[4, 48] := 'Y'; FieldList_Grid.Cells[3, 48] := 'PY_T_SUM';
    FieldList_Grid.Cells[5, 49] := 'G'; FieldList_Grid.Cells[2, 49] := '갑근세징수액'; FieldList_Grid.Cells[4, 49] := 'Y';
    FieldList_Grid.Cells[3, 49] := 'CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END  PAY_GATAX';
    FieldList_Grid.Cells[5, 50] := 'G'; FieldList_Grid.Cells[2, 50] := '급여주민세'; FieldList_Grid.Cells[4, 50] := 'Y';
    FieldList_Grid.Cells[3, 50] := 'CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END  PAY_RES_TAX';
    FieldList_Grid.Cells[5, 51] := 'G'; FieldList_Grid.Cells[2, 51] := '국민연금'; FieldList_Grid.Cells[4, 51] := 'Y'; FieldList_Grid.Cells[3, 51] := 'NPEN_MONY';
    FieldList_Grid.Cells[5, 52] := 'G'; FieldList_Grid.Cells[2, 52] := '의료보험료'; FieldList_Grid.Cells[4, 52] := 'Y'; FieldList_Grid.Cells[3, 52] := 'CAREINS_MN';
    FieldList_Grid.Cells[5, 53] := 'G'; FieldList_Grid.Cells[2, 53] := '고용보험'; FieldList_Grid.Cells[4, 53] := 'Y'; FieldList_Grid.Cells[3, 53] := 'EMP_INS';
    FieldList_Grid.Cells[5, 54] := 'G'; FieldList_Grid.Cells[2, 54] := '교원공제금'; FieldList_Grid.Cells[4, 54] := 'Y'; FieldList_Grid.Cells[3, 54] := 'TEACH_MN';
    FieldList_Grid.Cells[5, 55] := 'G'; FieldList_Grid.Cells[2, 55] := '교원공제대출'; FieldList_Grid.Cells[4, 55] := 'Y'; FieldList_Grid.Cells[3, 55] := 'TEACH_LND';
    FieldList_Grid.Cells[5, 56] := 'G'; FieldList_Grid.Cells[2, 56] := '마을금고상환'; FieldList_Grid.Cells[4, 56] := 'Y'; FieldList_Grid.Cells[3, 56] := 'VILBNK_RPY';
    FieldList_Grid.Cells[5, 57] := 'G'; FieldList_Grid.Cells[2, 57] := '노조회비'; FieldList_Grid.Cells[4, 57] := 'Y'; FieldList_Grid.Cells[3, 57] := 'UNFEE_DED';
    FieldList_Grid.Cells[5, 58] := 'G'; FieldList_Grid.Cells[2, 58] := '주차요금'; FieldList_Grid.Cells[4, 58] := 'Y'; FieldList_Grid.Cells[3, 58] := 'PARKI_DED';
    FieldList_Grid.Cells[5, 59] := 'G'; FieldList_Grid.Cells[2, 59] := '정산예치금'; FieldList_Grid.Cells[4, 59] := 'Y'; FieldList_Grid.Cells[3, 59] := 'DEPOSIT';
    FieldList_Grid.Cells[5, 60] := 'G'; FieldList_Grid.Cells[2, 60] := '채권가압류'; FieldList_Grid.Cells[4, 60] := 'Y'; FieldList_Grid.Cells[3, 60] := 'CREDIT_FS';
    FieldList_Grid.Cells[5, 61] := 'G'; FieldList_Grid.Cells[2, 61] := '함춘회비'; FieldList_Grid.Cells[4, 61] := 'Y'; FieldList_Grid.Cells[3, 61] := 'HAMSU_DED';
    FieldList_Grid.Cells[5, 62] := 'G'; FieldList_Grid.Cells[2, 62] := '상조회비'; FieldList_Grid.Cells[4, 62] := 'Y'; FieldList_Grid.Cells[3, 62] := 'OTH_INLAB';
    FieldList_Grid.Cells[5, 63] := 'G'; FieldList_Grid.Cells[2, 63] := '의치과회비'; FieldList_Grid.Cells[4, 63] := 'Y'; FieldList_Grid.Cells[3, 63] := 'OTH_TENNIS';
    FieldList_Grid.Cells[5, 64] := 'G'; FieldList_Grid.Cells[2, 64] := '기타공제1'; FieldList_Grid.Cells[4, 64] := 'Y'; FieldList_Grid.Cells[3, 64] := 'OTH_D_MN1';
    FieldList_Grid.Cells[5, 65] := 'G'; FieldList_Grid.Cells[2, 65] := '농어촌특별세'; FieldList_Grid.Cells[4, 65] := 'Y'; FieldList_Grid.Cells[3, 65] := 'RURAL_TAX';
    FieldList_Grid.Cells[5, 66] := 'G'; FieldList_Grid.Cells[2, 66] := '비과세'; FieldList_Grid.Cells[4, 66] := 'Y'; FieldList_Grid.Cells[3, 66] := 'EXEMPT';
    FieldList_Grid.Cells[5, 67] := 'G'; FieldList_Grid.Cells[2, 67] := '공제액계'; FieldList_Grid.Cells[4, 67] := 'Y'; FieldList_Grid.Cells[3, 67] := 'D_MONY_SUM';
    FieldList_Grid.Cells[5, 68] := 'S'; FieldList_Grid.Cells[2, 68] := '실수령액'; FieldList_Grid.Cells[4, 68] := 'Y'; FieldList_Grid.Cells[3, 68] := 'NETINCOM';
    FieldList_Grid.Cells[5, 69] := 'S'; FieldList_Grid.Cells[2, 69] := '정액수당'; FieldList_Grid.Cells[4, 69] := 'Y'; FieldList_Grid.Cells[3, 69] := 'FXMN_ALW';
    FieldList_Grid.Cells[5, 70] := 'S'; FieldList_Grid.Cells[2, 70] := '기타수당'; FieldList_Grid.Cells[4, 70] := 'Y'; FieldList_Grid.Cells[3, 70] := 'OTH3_ALW';
    FieldList_Grid.Cells[5, 71] := 'S'; FieldList_Grid.Cells[2, 71] := '정근수당'; FieldList_Grid.Cells[4, 71] := 'Y'; FieldList_Grid.Cells[3, 71] := 'ATT_ALW';
    FieldList_Grid.Cells[5, 72] := 'S'; FieldList_Grid.Cells[2, 72] := '성과급'; FieldList_Grid.Cells[4, 72] := 'Y'; FieldList_Grid.Cells[3, 72] := 'INCNTIV';
    FieldList_Grid.Cells[5, 73] := 'S'; FieldList_Grid.Cells[2, 73] := '연월차수당'; FieldList_Grid.Cells[4, 73] := 'Y'; FieldList_Grid.Cells[3, 73] := 'NOREST_ALW';
    FieldList_Grid.Cells[5, 74] := 'G'; FieldList_Grid.Cells[2, 74] := '재형저축'; FieldList_Grid.Cells[4, 74] := 'Y'; FieldList_Grid.Cells[3, 74] := 'JAEH_SVG';
    FieldList_Grid.Cells[5, 75] := 'G'; FieldList_Grid.Cells[2, 75] := '근로자장기저축'; FieldList_Grid.Cells[4, 75] := 'Y'; FieldList_Grid.Cells[3, 75] := 'WKER_SVG';
    FieldList_Grid.Cells[5, 76] := 'G'; FieldList_Grid.Cells[2, 76] := '기숙사비'; FieldList_Grid.Cells[4, 76] := 'Y'; FieldList_Grid.Cells[3, 76] := 'DON_DED';
    FieldList_Grid.Cells[5, 77] := 'G'; FieldList_Grid.Cells[2, 77] := '발전후원회비'; FieldList_Grid.Cells[4, 77] := 'Y'; FieldList_Grid.Cells[3, 77] := 'LFUND_DED';
    FieldList_Grid.Cells[5, 78] := 'G'; FieldList_Grid.Cells[2, 78] := '간호협회비'; FieldList_Grid.Cells[4, 78] := 'Y'; FieldList_Grid.Cells[3, 78] := 'ASCN_DED';
    FieldList_Grid.Cells[5, 79] := 'G'; FieldList_Grid.Cells[2, 79] := '은행대출상환'; FieldList_Grid.Cells[4, 79] := 'Y'; FieldList_Grid.Cells[3, 79] := 'BNKLN_DED';
    FieldList_Grid.Cells[5, 80] := 'G'; FieldList_Grid.Cells[2, 80] := '기부금'; FieldList_Grid.Cells[4, 80] := 'Y'; FieldList_Grid.Cells[3, 80] := 'DONAT_MONY';
    FieldList_Grid.Cells[5, 81] := 'G'; FieldList_Grid.Cells[2, 81] := '산재보험'; FieldList_Grid.Cells[4, 81] := 'Y'; FieldList_Grid.Cells[3, 81] := 'INDI_INS';
    FieldList_Grid.Cells[5, 82] := 'S'; FieldList_Grid.Cells[2, 82] := '직무수당'; FieldList_Grid.Cells[4, 82] := 'Y'; FieldList_Grid.Cells[3, 82] := 'JOB_ALW';
    FieldList_Grid.Cells[5, 83] := 'S'; FieldList_Grid.Cells[2, 83] := '업무지원비'; FieldList_Grid.Cells[4, 83] := 'Y'; FieldList_Grid.Cells[3, 83] := 'SP_C_ALW';
    FieldList_Grid.Cells[5, 84] := 'S'; FieldList_Grid.Cells[2, 84] := '업무연구수당'; FieldList_Grid.Cells[4, 84] := 'Y'; FieldList_Grid.Cells[3, 84] := 'SP_P_ALW';
    FieldList_Grid.Cells[5, 85] := 'S'; FieldList_Grid.Cells[2, 85] := '별정전문직수당'; FieldList_Grid.Cells[4, 85] := 'Y'; FieldList_Grid.Cells[3, 85] := 'SP_E_ALW';
    FieldList_Grid.Cells[5, 86] := 'S'; FieldList_Grid.Cells[2, 86] := '연차수당'; FieldList_Grid.Cells[4, 86] := 'Y'; FieldList_Grid.Cells[3, 86] := 'NPEN_DCSN';
    FieldList_Grid.Cells[5, 87] := 'G'; FieldList_Grid.Cells[2, 87] := '정산갑근'; FieldList_Grid.Cells[4, 87] := 'Y'; FieldList_Grid.Cells[3, 87] := 'RETCOM_ALW';
    FieldList_Grid.Cells[5, 88] := 'G'; FieldList_Grid.Cells[2, 88] := '정산주민'; FieldList_Grid.Cells[4, 88] := 'Y'; FieldList_Grid.Cells[3, 88] := 'RETCOM_D_MN';
    FieldList_Grid.Cells[5, 89] := 'S'; FieldList_Grid.Cells[2, 89] := '토요진료'; FieldList_Grid.Cells[4, 89] := 'Y'; FieldList_Grid.Cells[3, 89] := 'UNFEE_MN';
    FieldList_Grid.Cells[5, 90] := 'S'; FieldList_Grid.Cells[2, 90] := '강당사용인건비'; FieldList_Grid.Cells[4, 90] := 'Y'; FieldList_Grid.Cells[3, 90] := 'BOOK_MAGA';
    FieldList_Grid.Cells[5, 91] := 'S'; FieldList_Grid.Cells[2, 91] := '보육수당'; FieldList_Grid.Cells[4, 91] := 'Y'; FieldList_Grid.Cells[3, 91] := 'HEALTH_ALW';
    FieldList_Grid.Cells[5, 92] := 'S'; FieldList_Grid.Cells[2, 92] := '전담수당'; FieldList_Grid.Cells[4, 92] := 'Y'; FieldList_Grid.Cells[3, 92] := 'JD_ALW';
   //FieldList_Grid.Cel5ls[2,89] := '1월갑근';           FieldList_Grid.Cells[4,89] := 'N';FieldList_Grid.Cells[3,89] := 'EM_DANG_ALW';
   //FieldList_Grid.Cel5ls[2,90] := '1월주민';           FieldList_Grid.Cells[4,90] := 'N';FieldList_Grid.Cells[3,90] := 'IM_DANG_ALW';

    for i := 1 to FieldList_Grid.RowCount - 1 do
    begin
        FieldList_Grid.AddCheckBox(1, i, True, True);
        if i <= 92 then
        begin
            FieldList_Grid.Cells[4, i] := 'Y';
            FieldList_Grid.SetCheckBoxState(1, i, True);
        end;
        FieldList_Grid.Cells[0, i] := IntToStr(i);
    end;
    for i := 1 to FieldList_Grid.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(FieldList_Grid, i);
    end;
    FieldList_Grid.ColWidths[3] := 0;
    FieldList_Grid.ColWidths[4] := 0;
    FieldList_Grid.ColWidths[5] := 0;
end;
}
procedure TGB2400S.FieldList_GridCanEditCell(Sender: TObject; ARow,
    ACol: Integer; var CanEdit: Boolean);
begin
    CanEdit := False;
    if (ARow > 0) and (ACol = 1) then
        CanEdit := True;
end;

procedure TGB2400S.FieldList_GridCheckBoxClick(Sender: TObject; ACol,
    ARow: Integer; State: Boolean);
begin
    if ARow > 0 then
    begin
        if State = True then
            FieldList_Grid.Cells[4, ARow] := 'Y'
        else
            FieldList_Grid.Cells[4, ARow] := 'N';
    end;
end;

procedure TGB2400S.FieldList_GridDrawCell(Sender: TObject; ACol,
    ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
    if (ARow >= 0) and ((ACol = 2)) then
    begin
        StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
    end;

end;

function TGB2400S.Check_FleldCount: Integer;
var
    nRow, iResult: Integer;
begin
    iResult := 0;
    for nRow := 1 to FieldList_Grid.RowCount - 1 do
    begin
        if FieldList_Grid.Cells[4, nRow] = 'Y' then
            INC(iResult);
    end;
    Result := iResult;
end;

procedure TGB2400S.RadioButton1Click(Sender: TObject);
var
    nRow: Integer;
begin
    for nRow := 1 to FieldList_Grid.RowCount - 1 do
    begin
        FieldList_Grid.Cells[4, nRow] := 'Y';
        FieldList_Grid.SetCheckBoxState(1, nRow, True);
    end;
end;

procedure TGB2400S.RadioButton2Click(Sender: TObject);
var
    nRow: Integer;
begin
    for nRow := 1 to FieldList_Grid.RowCount - 1 do
    begin
        FieldList_Grid.Cells[4, nRow] := 'N';
        FieldList_Grid.SetCheckBoxState(1, nRow, False);
    end;
    FieldList_Grid.Cells[4, 2] := 'Y';
    FieldList_Grid.SetCheckBoxState(1, 2, True);
end;

procedure TGB2400S.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (Key = VK_F12) then
    begin
        if Memo1.Visible = True then
            Memo1.Visible := False
        else
            Memo1.Visible := True;
    end;
end;

procedure TGB2400S.rg_File1Click(Sender: TObject);
begin
    cbxListEnter(cbxList);
end;

end.

