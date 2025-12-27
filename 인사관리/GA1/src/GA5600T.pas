// 프로그램명 : 부서별초과근무집계입력(GA5600S)
unit GA5600T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    StdCtrls, Grids, DBGridEH, Spin, Mask, ComCtrls, Buttons, ExtCtrls,
    DBCtrls, Db, DBClient, DBGrids, ADODB, AdvCombo, ColCombo;

type
    TGA5600S = class(TForm)
        DSnm: TDataSource;
        DBGrid1: TDBGrid;
        DS1: TDataSource;
        Panel2: TPanel;
        GroupBox1: TGroupBox;
        Label13: TLabel;
        Label2: TLabel;
        Panel4: TPanel;
        DBNavigator1: TDBNavigator;
        pl_Wait2: TPanel;
        Label17: TLabel;
        RG1: TRadioGroup;
        Label1: TLabel;
        Label3: TLabel;
        se_Year: TSpinEdit;
        se_Month: TSpinEdit;
        Panel8: TPanel;
        Panel11: TPanel;
        StatusBar1: TStatusBar;
        CDSet1: TADOQuery;
        CDSetnm: TADOQuery;
        CDSet1NM: TStringField;
        CDSet1DEPT_CD: TStringField;
        CDSet1ID: TStringField;
        CDSet1DTE: TStringField;
        CDSet1REAPP_CLS: TStringField;
        CDSet1JOBTYPE_CD: TStringField;
        CDSet1POSRK_CD: TStringField;
        CDSet1Lu_POSRK_CD: TStringField;
        CDSet1Lu_DEPT_CD: TStringField;
        CDSet1Lu_JOBTYPE_CD: TStringField;
        CDSet1COST_UNT_CD: TStringField;
        CDSet1APPR_YN: TStringField;
        CDSet1APPR_ID: TStringField;
        CDSet1Ca_No: TIntegerField;
        CDSet1IN_FLAG: TStringField;
        CDSet1EDIT_ID: TStringField;
        CDSet1OT: TBCDField;
        CDSet1HOLI: TBCDField;
        CDSet1NGT: TBCDField;
        CDSet1NNGT: TBCDField;
        CDSet1TVAC: TBCDField;
        CDSet1N_EVENING: TBCDField;
        CDSet1N_NIGTH: TBCDField;
        CDSet1N_BB: TBCDField;
        CDSet1N_CC: TBCDField;
        CDSet1N_CARRYOVER: TBCDField;
        CDSet1EDIT_DTE: TStringField;
        bbt_input: TBitBtn;
        bbt_delete: TBitBtn;
        bbt_save: TBitBtn;
        bbt_Preview: TBitBtn;
        bbt_print: TBitBtn;
        ed_NAME: TEdit;
        ed_ID: TEdit;
        BitBtn1: TBitBtn;
        Animate1: TAnimate;
        CDSet_Temp: TADOQuery;
        cb_deptcd: TColumnComboBox;
        CheckBox2: TCheckBox;
        Memo1: TMemo;
        CDSet1OT_NM: TStringField;
        CDSet1OT_AMT: TStringField;
        CDSet1OT_WORKAT: TStringField;
        CDSet1OT_STM: TStringField;
        CDSet1HOLI_STM: TStringField;
        CDSet1NGT_STM: TStringField;
        CDSet1OT_ETM: TStringField;
        CDSet1HOLI_ETM: TStringField;
        CDSet1NGT_ETM: TStringField;
        CDSet1REM: TStringField;
        CDSet1GW_STEP: TStringField;
        CDSet1GW_DOCID: TStringField;
        bbt_find: TBitBtn;
        bbt_close: TBitBtn;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_closeClick(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure bbt_findClick(Sender: TObject);
        procedure bbt_deleteClick(Sender: TObject);
        procedure bbt_saveClick(Sender: TObject);
        procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure bbt_inputClick(Sender: TObject);
        procedure bbt_printClick(Sender: TObject);
        procedure CDSet1BeforeClose(DataSet: TDataSet);
        procedure CBox1Click(Sender: TObject);
        procedure RG1Click(Sender: TObject);
        procedure se_YearChange(Sender: TObject);
        procedure se_MonthChange(Sender: TObject);
        procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
                                        DataCol: Integer; Column: TColumn; State: TGridDrawState);
        procedure CDSet1AfterScroll(DataSet: TDataSet);
        procedure se_MonthExit(Sender: TObject);
        procedure CDSet1BeforePost(DataSet: TDataSet);
        procedure CDSet1BeforeDelete(DataSet: TDataSet);
        procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure ed_NAMEChange(Sender: TObject);
        procedure BitBtn1Click(Sender: TObject);
        procedure DBGrid1DblClick(Sender: TObject);
        procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);

    private
    { Private declarations }
        iResult: string;
        procedure GA8891R_CDSet1_Open_Procedure;
        procedure CDSet1_Open_Procedure;
    public
    { Public declarations }
    end;

var
    GA5600S: TGA5600S;

implementation

uses
    GA1000T, GA1001T, GA8891B, GADMCOT, PCLASS2, mUtils  ;

{$R *.DFM}

procedure TGA5600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GA5600S := nil;
    Action  := caFree;
end;

procedure TGA5600S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;

procedure TGA5600S.FormShow(Sender: TObject);
begin
    with CDSet_Temp do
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
    cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);

    with GADMCOS do
    begin
        CDSet005.Active   := True;
        CDSet007.Active   := True;
        CDSet099.Active   := True;
        CDSet_dept.Active := True;
        CDSet_Sysdate.Active := True;

        se_Year.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
        se_Month.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
        CDSet_Sysdate.Active := False;
    end;
end;

procedure TGA5600S.bbt_findClick(Sender: TObject);
var
    Year_Month, sString: string;
begin
//    if (s_UserId <> '2009073') then
//    if (s_UserId <> '2015114') then           //2015.07.16
    if (s_UserId <> '2015114') and (s_UserId <> '2017147') then       //2016.02.22
    begin
        if (Trim(cb_deptcd.Text) = '') then
        begin
            ShowMessage('소속부서를 선택하세요 !');
            cb_deptcd.SetFocus;
            Exit;
        end;
    end;

    Year_Month := '';
    if Length(se_Month.Text) = 1 then
        Year_Month := se_Year.Text + '0' + se_Month.Text
    else
        Year_Month := se_Year.Text + se_Month.Text;

    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                [mbYes, mbNo], 0) of
                mrYes:
                    begin
                        with CDSet1 do
                        begin
                            Post;

                            if iResult = 'OK' then ShowMessage('저장 되었습니다 !');
                            Exit;
                        end;
                    end;
            end;

    try
        Screen.Cursor := crSqlWait;
        pl_Wait2.Visible := True;
        Application.ProcessMessages;
      //-----------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GASPWRKT5600:					|
      //	Description	: 특근사항테이블을 조회한다.				|
      //	Relational Table: GASPWRKT						|
      //-----------------------------------------------------------------------
        with CDSet1 do
        begin
            Close;
            Sql.Clear;
            sString :=   ' SELECT  A.*, B.NM	NM '
                       + ' FROM GASPWRKT A, GAINSAMT B '
                       + ' WHERE A.ID = B.ID '
                       + ' AND A.DTE LIKE ''' + Year_Month + '%'' ';
            if Trim(cb_deptcd.Text) <> '' then
                sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';
            if (CheckBox2.Checked = True) and (Trim(ed_ID.Text) <> '') then
                sString := sString + ' AND A.ID = ' + '''' + Trim(ed_ID.Text) + ''' ';
            if RG1.ItemIndex = 1 then
                sString := sString + ' AND APPR_YN <> ''Y'' '
            else if RG1.ItemIndex = 2 then
                sString := sString + ' AND APPR_YN = ''Y'' ';

            sString := sString + ' ORDER BY A.DTE, A.ID';
            Sql.Text := sString;
            Open;
        end;

        if CDSet1.IsEmpty then
        begin
            pl_Wait2.Visible := False;
            ShowMessage('자료가 없습니다.');
            Exit;
        end;

        DBGrid1.SelectedIndex := 0;
        DBGrid1.SetFocus;

    finally
        pl_Wait2.Visible := False;
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5600S.bbt_deleteClick(Sender: TObject);
begin
    if CDSet1.IsEmpty then
    begin
        ShowMessage('삭제할 내용이 없습니다 !');
        Exit;
    end;

    with CDSet1 do
    begin
        if FieldByName('APPR_YN').AsString = 'Y' then
        begin
            ShowMessage('확인된 초과근무는 삭제가 않됩니다 !');
            Exit;
        end;
    end;

    if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        Exit;

    CDSet1.Delete;
    ShowMessage('삭제되었습니다 !');
end;

procedure TGA5600S.bbt_saveClick(Sender: TObject);
begin
    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
        begin
            Post;
            if iResult = 'OK' then ShowMessage('저장되었습니다.');
        end;
end;

procedure TGA5600S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
    begin
        Key := #0;
        with DBGrid1 do
        begin
            if SelectedIndex = (FieldCount - 1) then
                SelectedIndex := 0
            else
                SelectedIndex := SelectedIndex + 1;

            if (SelectedIndex = 1) and (Columns[1].ReadOnly) then
            begin
                SelectedIndex := 0;
            end;
        end;
    end;
end;

procedure TGA5600S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                [mbYes, mbNo, mbCancel], 0) of
                mrYes: bbt_saveClick(Sender);
                mrCancel: CanClose := False;
            end;

    if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
end;

procedure TGA5600S.bbt_inputClick(Sender: TObject);
var
    mDate: TDate;
begin
    if CDSet1.Active = False then
    begin
        ShowMessage('조회작업을 먼저 하십시오 !');
        Exit;
    end;

    if Trim(ed_NAME.Text) = '' then
    begin
        ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
        ed_NAME.SetFocus;
        Exit;
    end;



    if (Trim(cb_deptcd.Text) = '') then
    begin
        ShowMessage('소속부서를 선택하세요 !');
        cb_deptcd.SetFocus;
        Exit;
    end;

    try
        Screen.Cursor := crHourGlass;

        if Trim(ed_ID.Text) = '' then exit;

        with CDSetnm do
        begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GAINSAMT ');
            Sql.Add(' WHERE ID = :ID');
            CDSetnm.Parameters.ParamByName('ID').Value := ed_ID.Text;
            Open;
        end;

        if CDSetnm.IsEmpty then
        begin
            ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
            Exit;
        end;

        if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
        begin
            ShowMessage('퇴직처리된 사원입니다 !');
            Exit;
        end;

        if Length(se_Month.Text) = 1 then
            mDate := kcMonthLastDate(se_Year.Text + '0' + se_Month.Text)
        else
            mDate := kcMonthLastDate(se_Year.Text + se_Month.Text);

        if CDSet1.Locate('ID', ed_ID.Text, []) then
        begin
            if CDSet1.Locate('DTE', DateToStr2(mDate), []) then
            begin
                ShowMessage('이미 입력된 사항입니다 !');
                ed_NAME.Clear;
                ed_NAME.SetFocus;
                exit;
            end;
        end;

        CDSet1.Append;
        CDSet1.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
        CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;
        CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
        CDSet1.FieldByName('POSRK_CD').Value    := CDSetnm.FieldByName('POSRK_CD').Value;
        CDSet1.FieldByName('DEPT_CD').Value     := CDSetnm.FieldByName('DEPT_CD').Value;
        CDSet1.FieldByName('COST_UNT_CD').Value := CDSetnm.FieldByName('COST_UNT_CD').Value;
        CDSet1.FieldByName('REAPP_CLS').Value   := 'N';
        CDSet1.FieldByName('DTE').Value         := DateToStr2(mDate);

        DBGrid1.SelectedIndex := 5;
        DBGrid1.SetFocus;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5600S.GA8891R_CDSet1_Open_Procedure;
var
    Year_Month: string;
begin
    Year_Month := '';
    if Length(se_Month.Text) = 1 then
        Year_Month := se_Year.Text + '0' + se_Month.Text
    else
        Year_Month := se_Year.Text + se_Month.Text;

    with GA8891R.CDSet1 do
    begin
        Sql.Clear;
        Sql.Add(' SELECT  A.*, B.* ');
        Sql.Add(' FROM GASPWRKT A, GAINSAMT_VIEW B ');
        Sql.Add(' WHERE A.ID = B.ID ');
        Sql.Add(' AND A.DTE LIKE ''' + Year_Month + '%'' ');
        if Trim(cb_deptcd.Text) <> '' then
            Sql.Add(' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
        if (CheckBox2.Checked = True) and (Trim(ed_ID.Text) <> '') then
            Sql.Add(' AND A.ID = ' + '''' + Trim(ed_ID.Text) + ''' ');
        if RG1.ItemIndex = 1 then
            Sql.Add(' AND APPR_YN <> ''Y'' ')
        else if RG1.ItemIndex = 2 then
            Sql.Add(' AND APPR_YN = ''Y'' ');
        Sql.Add(' ORDER BY A.ID , A.DTE');
        Memo1.Text := Sql.Text;
        Open;
    end;
end;


procedure TGA5600S.CDSet1_Open_Procedure;
var
    Year_Month: string;
begin
    Year_Month := '';
    if Length(se_Month.Text) = 1 then
        Year_Month := se_Year.Text + '0' + se_Month.Text
    else
        Year_Month := se_Year.Text + se_Month.Text;

    with CDSet1 do
    begin
        Sql.Clear;
        Sql.Add(' SELECT  A.*, B.* ');
        Sql.Add(' FROM GASPWRKT A, GAINSAMT_VIEW B ');
        Sql.Add(' WHERE A.ID = B.ID ');
        Sql.Add(' AND A.DTE LIKE ''' + Year_Month + '%'' ');
        if Trim(cb_deptcd.Text) <> '' then
            Sql.Add(' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
        if (CheckBox2.Checked = True) and (Trim(ed_ID.Text) <> '') then
            Sql.Add(' AND A.ID = ' + '''' + Trim(ed_ID.Text) + ''' ');
        if RG1.ItemIndex = 1 then
            Sql.Add(' AND APPR_YN <> ''Y'' ')
        else if RG1.ItemIndex = 2 then
            Sql.Add(' AND APPR_YN = ''Y'' ');
        Sql.Add(' ORDER BY A.ID , A.DTE');
        Memo1.Text := Sql.Text;
        Open;
    end;
end;

procedure TGA5600S.bbt_printClick(Sender: TObject);
var
    i: Integer;
    Year_Month: string;
begin
    if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
    begin
        ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
            + '데이터를 조회하신후 인쇄버튼을 누르세요!');
        Exit;
    end;

    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
        begin
            ShowMessage('변경사항이 있습니다 !+'#13 + '먼저, 저장을 하십시오...');
            Exit;
        end;

    try
        Screen.Cursor := crHourGlass; //모래시계시작

        GA8891R := TGA8891R.create(Application);
        GA8891R.QuickRep1.PreviewInitialState := wsMaximized;

        for i := st_Approval.Count - 1 downto 0 do
        begin
            if i = st_Approval.Count - 1 then
                GA8891R.QRlbl_5.Caption := st_Approval[i]
            else if i = st_Approval.Count - 2 then
                GA8891R.QRlbl_4.Caption := st_Approval[i]
            else if i = st_Approval.Count - 3 then
                GA8891R.QRlbl_3.Caption := st_Approval[i]
            else if i = st_Approval.Count - 4 then
                GA8891R.QRlbl_2.Caption := st_Approval[i]
            else if i = st_Approval.Count - 5 then
                GA8891R.QRlbl_1.Caption := st_Approval[i];
        end;

        if st_Approval.Count <> 5 then
        begin
            if st_Approval.Count = 4 then
            begin
                GA8891R.QRShp_1.Width := 0;
                GA8891R.QRlbl_1.Caption := '';
                GA8891R.QRlbl_1.Width := 0;
                GA8891R.QRLbl_6.Left  := GA8891R.QRLbl_6.Left + 60;
                GA8891R.QRShp_6.Left  := GA8891R.QRShp_6.Left + 60;
                GA8891R.QRShp_7.Left  := GA8891R.QRShp_7.Left + 60;
                GA8891R.QRShp_7.Width := GA8891R.QRShp_7.Width - 60;
            end
            else if st_Approval.Count = 3 then
            begin
                GA8891R.QRShp_1.Width   := 0;
                GA8891R.QRlbl_1.Caption := '';
                GA8891R.QRlbl_1.Width   := 0;
                GA8891R.QRShp_2.Width   := 0;
                GA8891R.QRlbl_2.Caption := '';
                GA8891R.QRlbl_2.Width   := 0;

                GA8891R.QRLbl_6.Left  := GA8891R.QRLbl_6.Left + 120;
                GA8891R.QRShp_6.Left  := GA8891R.QRShp_6.Left + 120;
                GA8891R.QRShp_7.Left  := GA8891R.QRShp_7.Left + 120;
                GA8891R.QRShp_7.Width := GA8891R.QRShp_7.Width - 120;
            end
            else if st_Approval.Count = 2 then
            begin
                GA8891R.QRShp_1.Width   := 0;
                GA8891R.QRlbl_1.Caption := '';
                GA8891R.QRlbl_1.Width   := 0;
                GA8891R.QRShp_2.Width   := 0;
                GA8891R.QRlbl_2.Caption := '';
                GA8891R.QRlbl_2.Width   := 0;
                GA8891R.QRShp_3.Width   := 0;
                GA8891R.QRlbl_3.Caption := '';
                GA8891R.QRlbl_3.Width   := 0;

                GA8891R.QRLbl_6.Left  := GA8891R.QRLbl_6.Left + 180;
                GA8891R.QRShp_6.Left  := GA8891R.QRShp_6.Left + 180;
                GA8891R.QRShp_7.Left  := GA8891R.QRShp_7.Left + 180;
                GA8891R.QRShp_7.Width := GA8891R.QRShp_7.Width - 180;
            end;
        end;


        GA8891R_CDSet1_Open_Procedure;

        GADMCOS.CDSet_Sysdate.Active := True;
        GA8891R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                               + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                               + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

        if (Sender as TBitBtn).Tag = 1 then
        begin
            Screen.Cursor := crDefault;
            GA8891R.QuickRep1.Preview;
        end
        else if (Sender as TBitBtn).Tag = 2 then
            GA8891R.QuickRep1.Print;

        GA8891R.Free;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5600S.CDSet1BeforeClose(DataSet: TDataSet);
begin
    with CDSet1 do
        if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                [mbYes, mbNo], 0) of
                mrYes: begin
                        with CDSet1 do
                        begin
                            Post;
                        end;
                        if iResult = 'OK' then ShowMessage('저장 되었습니다 !');
                    end;
            end;

end;

procedure TGA5600S.CBox1Click(Sender: TObject);
begin
    if CDSet1.Active then
       CDSet1.Active := False;
end;

procedure TGA5600S.RG1Click(Sender: TObject);
begin
    if CDSet1.Active then
       CDSet1.Active := False;
end;

procedure TGA5600S.se_YearChange(Sender: TObject);
begin
    if CDSet1.Active then
       CDSet1.Active := False;
end;

procedure TGA5600S.se_MonthChange(Sender: TObject);
begin
    if CDSet1.Active then
       CDSet1.Active := False;
end;

procedure TGA5600S.DBGrid1DrawColumnCell(Sender: TObject;
    const Rect: TRect; DataCol: Integer; Column: TColumn;
    State: TGridDrawState);
begin
    if (Sender as TDBGrid).DataSource.DataSet.FieldByName('APPR_YN').AsString = 'Y' then
    begin
        if (DataCol = 0) then
        begin
            with (Sender as TDBGrid).Canvas do
            begin
                Brush.Color := $0080FF00;
                FillRect(Rect);
                TextOut(Rect.Left, Rect.Top, Column.Field.Text);
            end;
        end;
    end;
end;

procedure TGA5600S.CDSet1AfterScroll(DataSet: TDataSet);
begin
    with CDSet1 do
    begin
        if FieldByName('APPR_YN').AsString = 'Y' then
        begin
            DBGrid1.Options := DBGrid1.Options - [dgEditing];
        end
        else
        begin
            DBGrid1.Options := DBGrid1.Options + [dgEditing];
        end
    end;
end;

procedure TGA5600S.se_MonthExit(Sender: TObject);
begin
    if Length(se_Month.Text) = 1 then
    begin
        se_Month.Text := '0' + se_Month.Text;
    end;
end;

procedure TGA5600S.CDSet1BeforePost(DataSet: TDataSet);
begin
    try
        Screen.Cursor := crHourGlass;

        GADMCOS.CDSet_Sysdate.Active := True;
        CDSet1.FieldByName('IN_FLAG').AsString := 'Y';
        CDSet1.FieldByName('EDIT_DTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
        CDSet1.FieldByName('EDIT_ID').Value    := s_UserId;

        GADMCOS.CDSet_Sysdate.Active := False;

        if CDSet1.State in [DsInsert] then
            iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GASPWRKT')
        else if CDSet1.State in [DsEdit] then
            iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GASPWRKT');

        if iResult <> 'OK' then CDSet1.Cancel;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5600S.CDSet1BeforeDelete(DataSet: TDataSet);
begin
    try
        Screen.Cursor := crHourGlass;

        iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GASPWRKT');
        if iResult <> 'OK' then CDSet1.Cancel;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5600S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
var
    sString: string;
begin
    if CDSet1.Active = False then
    begin
        ShowMessage('조회작업을 먼저 하십시오 !');
        Exit;
    end;

    if (Key = VK_Return) then
    begin
        if (Length(Trim(ed_NAME.Text)) = 0) then
        begin
            ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
            ed_NAME.SetFocus;
            exit;
        end;

        try
            Screen.Cursor := crHourGlass;

            GA1001S := TGA1001S.Create(Self);
            GA1001S.CDSetnm.Close;
            GA1001S.CDSetnm.SQL.Clear;

          sString := ' SELECT         '
                   + '    ID,	        ' //*Y*/	/*개인번호*/
                   + '    NM,		      ' //*성명*/
                   + '    SSN,		    ' //*주민등록번호*/
                   + '    JOBTYPE_CD,	' //*현재직종코드*/
                   + '    POSRK_CD,	  ' //*현재직급코드*/
                   + '    DEPT_CD,    '
                   + '    RET_DTE     '
                   + ' FROM GAINSAMT   '
                   + ' WHERE (NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
                   + '    OR ID LIKE ''' + Trim(ed_NAME.Text) + '%'') ';
            if Trim(cb_deptcd.text) <> '' then
                sString := sString + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';
            GA1001S.CDSetnm.SQL.Text := sString;
            GA1001S.CDSetnm.Open;

            if GA1001S.CDSetnm.IsEmpty then
            begin
                ShowMessage('동일명이 없습니다 !');
                GA1001S.Free;
                Exit;
            end;

      //동명이인이 없을경우 조회한다
            if (GA1001S.CDSetnm.RecordCount = 1) then
            begin
                ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
                ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                GA1001S.Free;
                Exit;
            end;
      //동명이인이 있을 경우 화면을 띄운다
            if GA1001S.ShowModal = mrOk then
            begin
                ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
                ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                GA1001S.Free;
            end;

        finally
            Screen.Cursor := crDefault;
        end;
    end;
end;

procedure TGA5600S.ed_NAMEChange(Sender: TObject);
begin
    if Length(Trim(ed_NAME.Text)) = 0 then
        ed_ID.Clear;
end;

procedure TGA5600S.BitBtn1Click(Sender: TObject);
var
    i: LongInt;
    iRow, iCol: integer;
    Cnt: Integer;
begin
    CDSet1_Open_Procedure;

    CDSToExcel(CDSet1);
end;

procedure TGA5600S.DBGrid1DblClick(Sender: TObject);
begin
    if CDSet1.IsEmpty then
        Exit;

    try
        Screen.Cursor := crHourGlass;

        if GA1000S = nil then
        begin
            GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

            GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
            GA1000S.bbt_findClick(Sender);
            GA1000S.show;
        end
        else
        begin
            GA1000S.WindowState := wsNormal;

            GA1000S.CDSetnm.Active := False;
            GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
            GA1000S.bbt_findClick(Sender);
            GA1000S.Show;
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA5600S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_DELETE then
    begin
        cb_deptcd.ItemIndex := -1;
        cb_deptcd.Text := '';
    end;
end;

end.

