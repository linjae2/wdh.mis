//------------------------------------------------------------------------------
// 프로그램명 :  업적고과등급확정(GA6160S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6160T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Spin, Grids, DBGrids, Buttons, ExtCtrls, DBGridEH,
  ComCtrls, DBCtrls, Db, DBClient, ADODB;

type
  TGA6160S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Label1: TLabel;
    Label12: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cbb_DEPT: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    se_Year: TSpinEdit;
    DBLCBox055: TDBLookupComboBox;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox007: TDBLookupComboBox;
    rg_1: TRadioGroup;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1HALF: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1TYPE_CD: TStringField;
    CDSet1EV_ID1: TStringField;
    CDSet1EV_ID2: TStringField;
    CDSet1T_PT1: TBCDField;
    CDSet1T_PT2: TBCDField;
    CDSet1T_COM_PT: TBCDField;
    CDSet1T_COM_PT2: TBCDField;
    CDSet1T_PT: TBCDField;
    CDSet1ABCD1: TStringField;
    CDSet1ABCD2: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_TYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DEPTExit(Sender: TObject);
    procedure cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    st_DeptCd : TStringList;
    iResult : String;
  end;

var
  GA6160S: TGA6160S;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils,
    GASPLHT;


{$R *.DFM}

procedure TGA6160S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6160S := nil;
   Action := caFree;
end;

procedure TGA6160S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6160S.FormShow(Sender: TObject);
begin
   with GADMCOS do
   begin
     CDSet005.Active := False;
     CDSet005.Active := True;
     CDSet007.Active := False;
     CDSet007.Active := True;
     CDSet009.Active := False;
     CDSet009.Active := True;
     CDSet055.Active := False;
     CDSet055.Active := True;
     CDSet099.Active := False;
     CDSet099.Active := True;
     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;

     se_Year.Value := CDSet_Sysdate.FieldValues['SYS_Y'];
     CDSet_Sysdate.Active := False;
   end;

   st_DeptCd := TStringList.Create;
   With GADMCOS.CDSet099 do
   begin
     First;
     While Not Eof do
     begin
       cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
       st_DeptCd.Add(FieldByName('CCD').AsString);
       Next;
     end;
   end;

end;

procedure TGA6160S.DBLCBox099Enter(Sender: TObject);
begin
  if Trim(DBLCBox099.Text) <> '' then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;


end;

procedure TGA6160S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    DBLCBox099.KeyValue := '';

end;

procedure TGA6160S.cbb_DEPTExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;

end;

procedure TGA6160S.cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;

end;

procedure TGA6160S.bbt_findClick(Sender: TObject);
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GAEVHAIT6150					|
  //	Description	: 반기별업적고과자를 조회한다.(평가등급)		|
  //	Relational Table: GAEVHAIT						|
  //------------------------------------------------------------------------------+
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    With CDSet1  do
    begin
      Sql.Clear;
      Sql.Add('  SELECT	GAEVHAIT.*,          ');
      Sql.Add('  		GAINSAMT.NM    NM    ');
      Sql.Add('  FROM GAEVHAIT, GAINSAMT                             ');
      Sql.Add('  WHERE GAEVHAIT.ID = GAINSAMT.ID                     ');
      Sql.Add('  AND  GAEVHAIT.YR = ' + '''' + IntToStr(se_Year.Value) + '''   ');
      Sql.Add('  AND  GAEVHAIT.HALF = ' + '''' + IntToStr(rg_1.ItemIndex) + '''    ');
      if Trim(DBLCBox055.Text) <> '' then
      Sql.Add('  AND  GAEVHAIT.TYPE_CD = ''' + DBLCBox055.KeyValue + ''' ');
      if Trim(DBLCBox099.Text) <> '' then
      Sql.Add('  AND  GAEVHAIT.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
      if Trim(DBLCBox005.Text) <> '' then
      Sql.Add('  AND  GAEVHAIT.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
      if Trim(DBLCBox007.Text) <> '' then
      Sql.Add('  AND  GAEVHAIT.POSRK_CD = ''' + DBLCBox007.KeyValue + ''' ');
      Memo1.Text := '';
      Memo1.Text := Sql.Text;
      Open;
    end;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6160S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.State in [DsInsert,DsEdit] then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA6160S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DSEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAEVHAIT')
    else if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAEVHAIT');
      
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA6160S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA6160S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then    exit;

  CDSToExcel(CDSet1);
end;


procedure TGA6160S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
