unit GB2109T;

interface

uses
    Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
    Dialogs, DB, ADODB, DBGrids, StdCtrls, ComCtrls, Grids, DBGridEH,
    AdvCombo, ColCombo, //sButtonControl, sCustomButton,
    ExtCtrls, Buttons, sButtonControl, sCustomButton; //, sBitBtn;

type
    TGB2109S = class(TForm)
        Panel: TPanel;
        bbt_Query: TsBitBtn;
        Panel1: TPanel;
        bbt_Print: TsBitBtn;
        DBGridEH1: TDBGridEH;
        StatusBar1: TStatusBar;
        Memo1: TMemo;
        DBGrid1: TDBGrid;
        DS1: TDataSource;
        CDSet1: TADOQuery;
        AQuery: TADOQuery;
        DataSource1: TDataSource;
        ADOQuery2: TADOQuery;
        CDSet1ID: TStringField;
        CDSet1NORMAL_SAL: TBCDField;
        CDSet1BNS: TBCDField;
        bbt_Save: TsBitBtn;
        bbt_Delete: TsBitBtn;
        bbt_Insert: TsBitBtn;
        sBitBtn1: TsBitBtn;
        CDSet1Calc_Name: TStringField;
        procedure FormShow(Sender: TObject);
        procedure bbt_QueryClick(Sender: TObject);
        procedure bbt_InsertClick(Sender: TObject);
        procedure bbt_DeleteClick(Sender: TObject);
        procedure bbt_SaveClick(Sender: TObject);
        procedure CDSet1AfterInsert(DataSet: TDataSet);
        procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
        procedure CDSet1BeforePost(DataSet: TDataSet);
        procedure DS1DataChange(Sender: TObject; Field: TField);
        procedure sBitBtn1Click(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure CDSet1CalcFields(DataSet: TDataSet);
        //    procedure sBitBtn1Click(Sender: TObject);
        //    procedure DS1StateChange(Sender: TObject);
        //    procedure DBGrid1ColEnter(Sender: TObject);
        //    procedure DBGrid1ColExit(Sender: TObject);

    private
        d_New_To_Old: double;
        s_SDCLS, iResult: string; {조회항목을 선택받는 변수}
        //      procedure PComboSetting_Routine;
            { Private declarations }
    public
        { Public declarations }
    end;

var
    GB2109S: TGB2109S;

implementation

uses GBDMT, GASPLHT, mUtils, GB7000B, PCLASS2, GB7000T, comfunc;

{$R *.dfm}

procedure TGB2109S.FormShow(Sender: TObject);
begin
    d_New_To_Old := 0;
    s_SDCLS := ''; {조회항목 코드를 'S'로}
    s_SDCLS := '';
    //   if Trim(s_SDCLS) <> '' then
    //      PComboSetting_Routine;
end;

procedure TGB2109S.bbt_QueryClick(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
        GASPLHS.Show;
        GASPLHS.Refresh;
        memo1.text := '';
        with CDSet1 do
        begin
            Sql.BeginUpdate;
            Sql.Clear;
            Sql.Add(' SELECT ID          , ');
            Sql.Add('        NORMAL_SAL  , ');
            Sql.Add('        BNS           ');
            Sql.Add(' FROM   GBMOSALT_FIX  ');
            //         if rg_Sele_Cond.ItemIndex = 1 then
            //         begin
            //            Sql.Add(' AND A.ITM_LAR_CD   = ' + Quotedstr(Trim(dblcbx_Cd.ColumnItems[dblcbx_Cd.ItemIndex, 1])) + ' ');
            //         end;
            //         if Trim(s_SDCLS) <> '' then
            //            Sql.Add(' AND A.ITM_LAR_CD  LIKE ' + '''' + Trim(s_SDCLS) + ''' || ''%'' ');
            //         Sql.Add(' ORDER BY A.ITM_LAR_CD, A.ITM_SMA_CD   ');
            sql.EndUpdate;
            memo1.text := Sql.text;
            open;
        end;
        Screen.Cursor := 0;

        if CDSet1.RecordCount < 1 then
        begin
            ShowMessage('해당 자료가 없습니다');
        end
        else
        begin
            bbt_Print.Enabled := True;
            bbt_Delete.Enabled := True;
            bbt_Save.Enabled := True;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGB2109S.bbt_InsertClick(Sender: TObject);
begin
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;

    CDSet1.Append;
    DBGridEH1.SelectedIndex := 1;
    DBGridEH1.SetFocus;
end;

procedure TGB2109S.bbt_DeleteClick(Sender: TObject);
begin
    if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
    begin
        iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBMOSALT_FIX');
        if iResult = 'OK' then
            CDSet1.Delete;

        if CDSet1.RecordCount < 1 then
        begin
            bbt_Delete.Enabled := False;
            bbt_Print.Enabled := False;
        end
    end;
end;

procedure TGB2109S.bbt_SaveClick(Sender: TObject);
begin
    case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
        mrYes:
            begin
                CDSet1.Post;
            end;
        mrNo: CDSet1.Cancel;
    end;
end;

procedure TGB2109S.CDSet1AfterInsert(DataSet: TDataSet);
begin
    CDSet1.FieldByName('ID').AsString := '';
    //   CDSet1.FieldByName('ID').AsString := Quotedstr(Trim(dblcbx_Cd.ColumnItems[dblcbx_Cd.ItemIndex, 1]));
end;

procedure TGB2109S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
        SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB2109S.CDSet1BeforePost(DataSet: TDataSet);
begin
    if (CDSet1ID.IsNull = True) then
    begin
        ShowMessage('필수입력항목 입력 누락');
        DBGridEH1.SelectedIndex := 1;
        DBGridEH1.SetFocus;
        Abort;
    end;
    {
       GBDMS.CDSet_Sysdate.Active := True;
       CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
       CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
       GBDMS.CDSet_Sysdate.Active := False;
    }
    if CDSet1.State in [dsInsert] then
        iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBMOSALT_FIX')
    else if CDSet1.State in [dsEdit] then
        iResult := FAllTableFieldUpDateQuery_I(CDSet1, 'GBMOSALT_FIX');
    if iResult <> 'OK' then
        CDSet1.Cancel;
end;

procedure TGB2109S.DS1DataChange(Sender: TObject; Field: TField);
begin
    //  DS1.Edit;
      //d_New_To_Old := CDSet1ITM_MN.Value;
end;
{
procedure TGB2109S.DS1StateChange(Sender: TObject);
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
}
{
procedure TGB2109S.DBGrid1ColEnter(Sender: TObject);
begin
   if DBGrid1.SelectedIndex = 4 then
      d_New_To_Old := CDSet1ID.Value;
end;
}

procedure TGB2109S.sBitBtn1Click(Sender: TObject);
begin
    Close;
end;

procedure TGB2109S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    {코드관리화면이므로 종료할 때마다 다시 읽어오는 것으로}
    GB2109S := nil;
    Action := caFree;
end;

procedure TGB2109S.CDSet1CalcFields(DataSet: TDataSet);
begin
    DataSet.FieldByName('Calc_Name').AsString := GetUserNameRetrun(DataSet.FieldByName('ID').AsString);
end;

end.

