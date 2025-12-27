unit GB0200T_1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DBCtrls, StdCtrls, ExtCtrls, Buttons, DB, ADODB,
  Grids, DBGrids, CheckLst;

type
  TGB0200S_1 = class(TForm)
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    rg_Sele_Cond: TRadioGroup;
    dblcbx_Dept_Cd: TDBLookupComboBox;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    Panel3: TPanel;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Panel4: TPanel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Panel5: TPanel;
    CheckListBox1: TCheckListBox;
    BitBtn7: TBitBtn;
    Edit_id: TEdit;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_NAME: TStringField;
    CDSet1POSRK_NAME: TStringField;
    CDSet1COST_NAME: TStringField;
    Edit1: TEdit;
    Memo1: TMemo;
    CheckListBox2: TCheckListBox;
    procedure FormShow(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure rg_Sele_CondClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn7Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Edit_idKeyPress(Sender: TObject; var Key: Char);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure CheckListBox1Click(Sender: TObject);
  private
    { Private declarations }
    procedure CDDataSet_CDSet1_Open_Procedure(ID,DEPT_CD,NM : String);
    procedure CDDataSet_CDSet1_Update_Procedure;
    Function  ProGram_Name_Return(PG_NAME : String) : String;
  public
    { Public declarations }
  end;

var
  GB0200S_1: TGB0200S_1;

implementation

uses GBDMT, GASPLHT, GB0200T;

{$R *.dfm}


procedure TGB0200S_1.FormShow(Sender: TObject);
begin
  with CDSet2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT FILENAME,FILEDESC FROM CCEXECUT ');
    Open;
    if CDSet2.RecordCount > 0 then
    begin
      CheckListBox1.Clear;
      CheckListBox2.Clear;
      While Not Eof do
      begin
        CheckListBox1.Items.Add(FieldByName('FILEDESC').AsString);
        CheckListBox2.Items.Add(FieldByName('FILENAME').AsString);
        Next;
      end;
    end;
    Close;
  end;
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
  if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
  //CDDataSet_CDSet1_Open_Procedure('@','');
end;

procedure TGB0200S_1.BitBtn4Click(Sender: TObject);
begin
  Close;
end;

procedure TGB0200S_1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB0200S_1 := Nil;
  Action := CaFree;
end;

procedure TGB0200S_1.BitBtn5Click(Sender: TObject);
var
  i : integer;
begin
  for i := 0 to  CheckListBox1.Items.Count - 1 do
  begin
      CheckListBox1.Checked[i] := True;
      CheckListBox2.Checked[i] := True;
  end;
end;

procedure TGB0200S_1.BitBtn6Click(Sender: TObject);
var
  i : integer;
begin
  for i := 0 to  CheckListBox1.Items.Count - 1 do
  begin
      CheckListBox1.Checked[i] := False;
      CheckListBox2.Checked[i] := False;
  end;
end;

procedure TGB0200S_1.rg_Sele_CondClick(Sender: TObject);
begin
  if rg_Sele_Cond.ItemIndex = 0 then
  begin
    dblcbx_Dept_Cd.Visible := True;
    Edit_id.Visible := False;
  end
  else
  begin
    dblcbx_Dept_Cd.Visible := False;
    Edit_id.Visible := True;
  end
end;


procedure TGB0200S_1.CDDataSet_CDSet1_Open_Procedure(ID,DEPT_CD,NM : String);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT ID,NM,JOBTYPE_CD,POSRK_CD,COST_UNT_CD FROM GAINSAMT ');
      Sql.Add(' WHERE 1   =   1  ');
      if Trim(ID) <> '' then
      Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
      if Trim(NM) <> '' then
      Sql.Add('   AND NM LIKE ' + '''' + Trim(NM) + '%'' ');
      if Trim(DEPT_CD) <> '' then
      Sql.Add('   AND DEPT_CD = ' + '''' + Trim(DEPT_CD) + ''' ');
      memo1.Text := '';
      memo1.Text := Sql.Text;
      Open;
    end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGB0200S_1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
  if GBDMS.CDSet098.Active = True then GBDMS.CDSet098.Active := False;
end;

procedure TGB0200S_1.BitBtn1Click(Sender: TObject);
begin
  if Trim(Edit1.Text) <> '' then
  begin
    with CDSet2 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT ID,RET_DTE FROM GAINSAMT ');
      Sql.Add('  WHERE ID = ' + '''' + Trim(Edit1.Text) + ''' ');
      Open;
      if (Trim(FieldByName('RET_DTE').AsString) <> '') OR (Trim(FieldByName('ID').AsString) = '') then
      begin
        ShowMessage('퇴직자이거나 존재하지않는 사번입니다.');
        exit;
      end;
    end;
    if CDSet1.Active = False then
      CDDataSet_CDSet1_Open_Procedure('$$','','');
    CDSet1.Append;
    CDSet1.FieldByName('ID').AsString := Trim(Edit1.Text);
    CDSet1.Post;
  end;
end;

procedure TGB0200S_1.BitBtn2Click(Sender: TObject);
begin
  CDSet1.Delete;
end;

procedure TGB0200S_1.BitBtn3Click(Sender: TObject);
begin
  CDSet1.Active := False;
end;

procedure TGB0200S_1.bbt_QueryClick(Sender: TObject);
begin
  if rg_Sele_Cond.ItemIndex = 0 then
    CDDataSet_CDSet1_Open_Procedure('',Trim(dblcbx_Dept_Cd.KeyValue),'')
  else if rg_Sele_Cond.ItemIndex = 1 then
    CDDataSet_CDSet1_Open_Procedure(Trim(Edit_id.Text),'','')
  else
    CDDataSet_CDSet1_Open_Procedure('','',Trim(Edit_id.Text));
end;

procedure TGB0200S_1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB0200S_1.BitBtn7Click(Sender: TObject);
begin
  case MessageDlg('현재 내용을 적용하시겠습니까??',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    CDDataSet_CDSet1_Update_Procedure;
              end;
    mrNo : Exit;
  end;
end;


procedure TGB0200S_1.CDDataSet_CDSet1_Update_Procedure;
var
  i : integer;
  Pro_name : String;
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 적용 중 입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    if CDSet1.RecordCount <= 0 then Exit;
    with CDSet1 do
    begin
      First;
      While Not Eof do
      begin
          /// 먼저 해당 사번에 대한 모든 자료를 지운다.
          with CDSet2 do
          begin
            Sql.Clear;
            Sql.Add('  DELETE FROM  CCEXUSRT     ');
            Sql.Add('  WHERE WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''  ');
            ExecSql;
          end;
          for i := 0 to  CheckListBox1.Count - 1 do
          begin
            if CheckListBox1.Checked[i] then
            begin
              //Pro_name := ProGram_Name_Return(Trim(CheckListBox1.Items.Strings[i]));
              Pro_name := Trim(CheckListBox2.Items.Strings[i]);
              Try
                with CDSet2 do
                begin
                  Sql.Clear;
                  Sql.Add('  INSERT INTO CCEXUSRT   ');
                  Sql.Add('  VALUES( ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' , ');
                  Sql.Add('  ' + '''' + Trim(Pro_name) + ''' , ');
                  Sql.Add('  ''N'' ,') ;
                  Sql.Add('  ' + '''' + Trim(s_UserId) + ''' , ');
                  Sql.Add('  CONVERT(CHAR(8),GETDATE(),112) ) ');
                  ExecSql;
                end;
              Except
                on E: Exception  do
                begin
                  with CDSet2 do
                  begin
                    Sql.Clear;
                    Sql.Add('  UPDATE CCEXUSRT     ');
                    Sql.Add('  SET FILENAME = ' + '''' + Trim(Pro_name) + '''  ');
                    Sql.Add('      EDIT_ID = ' + '''' + Trim(s_UserId) + '''  ');
                    Sql.Add('      EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112)  ');
                    Sql.Add('  WHERE WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''  ');
                    ExecSql;
                  end;
                end;
              end;
            end;
          end;  // for
        Next;
      end;
    end;
    Finally
      GASPLHS.Hide;
      GASPLHS.Free;
    end;
end;

Function TGB0200S_1.ProGram_Name_Return(PG_NAME : String) : String;
begin
  with CDSet2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT FILENAME FROM CCEXECUT ');
    Sql.Add(' WHERE FILEDESC LIKE ' + '''' + Trim(PG_NAME) + '%'' ');
    Open;
  end;
  Result := CDSet2.FieldByName('FILENAME').AsString;
end;



procedure TGB0200S_1.DBGrid1DblClick(Sender: TObject);
var
  i : integer;
begin
  if Trim(CDSet1.FieldByName('ID').AsString) <> '' then
  begin
    Try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중 입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      with CDSet2 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT A.FILEDESC FILEDESC FROM CCEXECUT A, CCEXUSRT B ');
        Sql.Add(' WHERE A.FILENAME = B.FILENAME ');
        Sql.Add('   AND B.WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''      ');
        memo1.Text := '';
        memo1.Text := Sql.Text;
        Open;
        While Not Eof do
        begin
          For i := 0 to  CheckListBox1.Count - 1 do
          begin
            if Trim(FieldByName('FILEDESC').AsString) = Trim(CheckListBox1.Items.Strings[i]) then
            begin
              CheckListBox1.Checked[i] := True;
              Break;
            end;
          end;
          Next;
        end;
      end;
    Finally
      GASPLHS.Hide;
      GASPLHS.Free;
    end;
  end;
end;

procedure TGB0200S_1.Edit_idKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_QueryClick(bbt_Query);
  end;
end;

procedure TGB0200S_1.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    BitBtn1Click(BitBtn1);
  end;
end;

procedure TGB0200S_1.CheckListBox1Click(Sender: TObject);
var
  i : integer;
begin
  for i := 0 to CheckListBox1.Count - 1 do
  begin
    if CheckListBox1.Checked[i] then
      CheckListBox2.Checked[i] := True
    else
      CheckListBox2.Checked[i] := False
  end;
end;

end.
