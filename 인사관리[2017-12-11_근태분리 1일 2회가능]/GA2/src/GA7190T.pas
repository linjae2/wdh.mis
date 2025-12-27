//------------------------------------------------------------------------------
// 프로그램명 : 전임의사 합격자 관리(GA7190S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7190T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGridEH, Spin, Mask, ComCtrls, Buttons, ExtCtrls,
  DBCtrls, Db, DBClient, DBGrids, ADODB, Excels;

type
  TGA7190S = class(TForm)
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Panel4: TPanel;
    DBNavigator1: TDBNavigator;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    sped_Year: TSpinEdit;
    Label1: TLabel;
    cbb_GUBUN: TComboBox;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1EXMNO: TStringField;
    CDSet1PY_YN: TStringField;
    CDSet1SDEPT_CLS: TStringField;
    CDSet1SUB_RESID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SEX_CLS: TStringField;
    CDSet1SSN: TStringField;
    CDSet1SCHOOL_CD: TStringField;
    CDSet1GSCHOOL_NM: TStringField;
    CDSet1DOC_LIC_DTE: TStringField;
    CDSet1MIL_DIS_DTE: TStringField;
    CDSet1APPOINT_DTE: TStringField;
    CDSet1BONYN: TStringField;
    CDSet1ASSESS_RSLT: TStringField;
    CDSet1Ca_SEX: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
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
    procedure FormCreate(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGrid1EditButtonClick(Sender: TObject);
    procedure sped_YearChange(Sender: TObject);
    procedure cbb_GUBUNChange(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure btn_EXCELClick(Sender: TObject);
  private
    st_DeptCd : TStringList;
    iResult : String;
    procedure ReadOnly_True;
    procedure ReadOnly_False;
    procedure CDDataSet_CDSet1_Open_Procedure(m_YR : String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7190S: TGA7190S;

implementation

uses
    GA7190B,
    GA0700T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7190S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA7190S := nil;
   Action := caFree;
end;

procedure TGA7190S.bbt_closeClick(Sender: TObject);
begin
   GA7190S.Close;
   GA7190S.Free;
end;

procedure TGA7190S.FormShow(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;
{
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
}
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  sped_Year.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
  GADMCOS.CDSet_Sysdate.Active := False;
  if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
end;

procedure TGA7190S.bbt_findClick(Sender: TObject);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes : begin
                  with CDSet1 do
                  begin
                    Post;
                  end;
                  ShowMessage('저장 되었습니다 !');
                  Exit;
                end;
    end;

   try
     pl_Wait2.Visible := True;
     Application.ProcessMessages;

     //년도
     CDDataSet_CDSet1_Open_Procedure(sped_Year.Text);

     if CDSet1.IsEmpty then
     begin
        pl_Wait2.Visible := False;
        ShowMessage('자료가 없습니다.');
        Exit;
     end;
     //CDSet1.IndexFieldNames := 'ID';

     DBGrid1.SelectedIndex := 0;
     DBGrid1.SetFocus;
   finally
     pl_Wait2.Visible := False;
   end;
end;

procedure TGA7190S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  With CDSet1 do
  begin
     iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAINAPPT');
     if iResult = 'OK' then Delete;
     ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA7190S.bbt_saveClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if CDSet1.State in [dsEdit, dsInsert] then
    begin
      CDSet1.Post;
      ShowMessage('저장되었습니다 !');
    end;

    bbt_find.SetFocus;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7190S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA7190S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : bbt_saveClick(Sender);
        mrCancel : CanClose := False;
    end;
    if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
end;

procedure TGA7190S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시요 !');
    Exit;
  end;

  CDSet1.Append;
  DBGrid1.SelectedIndex := 0;
  DBGrid1.SetFocus;
end;

procedure TGA7190S.bbt_printClick(Sender: TObject);
begin
  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA7190R := TGA7190R.create(Application);
    GA7190R.QuickRep1.PreviewInitialState := wsMaximized;
    GADMCOS.CDSet_Sysdate.Active := True;
    GA7190R.QRLabel1.Caption := sped_Year.Text + '년도 전임의사 합격자 사정(안) <의과계> - '+cbb_GUBUN.Text;
    GA7190R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA7190R.QuickRep1.Preview;
      GA7190R.Close;
    end
    else if (Sender as TBitBtn).Tag = 2 then
    begin
      GA7190R.QuickRep1.Print;
      GA7190R.Close;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA7190S.ReadOnly_True;
begin
  DBGrid1.Columns[1].ReadOnly := True;
  DBGrid1.Columns[5].ReadOnly := True;
  DBGrid1.Columns[6].ReadOnly := True;
  DBGrid1.Columns[7].ReadOnly := True;
  DBGrid1.Columns[8].ReadOnly := True;
  DBGrid1.Columns[9].ReadOnly := True;
end;

procedure TGA7190S.ReadOnly_False;
begin
  DBGrid1.Columns[1].ReadOnly := False;
  DBGrid1.Columns[5].ReadOnly := False;
  DBGrid1.Columns[6].ReadOnly := False;
  DBGrid1.Columns[7].ReadOnly := False;
  DBGrid1.Columns[8].ReadOnly := False;
  DBGrid1.Columns[9].ReadOnly := False;
end;

procedure TGA7190S.CDSet1BeforeClose(DataSet: TDataSet);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes :
        begin
          with CDSet1 do
          begin
            Post;
            ShowMessage('저장 되었습니다 !');
          end;
        end;
    end;
end;

procedure TGA7190S.CBox1Click(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA7190S.FormCreate(Sender: TObject);
begin
   try
     Screen.Cursor := crSqlWait;

     if GADMCOS.CDSet_Sysdate.Active = False then
       GADMCOS.CDSet_Sysdate.Active := True;

     sped_Year.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
     cbb_GUBUN.ItemIndex := 0;
     
   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA7190S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if Copy(DataSet.FieldByName('SSN').AsString,7,1) = '1' then
    DataSet.FieldByName('Ca_SEX').AsString := '남'
  else if Copy(DataSet.FieldByName('SSN').AsString,7,1) = '2' then
    DataSet.FieldByName('Ca_SEX').AsString := '여'
  else
    DataSet.FieldByName('Ca_SEX').AsString := '';
end;

procedure TGA7190S.DBGrid1EditButtonClick(Sender: TObject);
begin
  GA0700S := TGA0700S.Create(Self);

  if GA0700S.ShowModal = mrOk then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('SDEPT_CLS').AsString := GA0700S.CDSet_DEPT.FieldByName('DEPT_CD').AsString;
  end;

  GA0700S.Free;
end;

procedure TGA7190S.sped_YearChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA7190S.cbb_GUBUNChange(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    CDDataSet_CDSet1_Open_Procedure(sped_Year.Text);

    if CDSet1.IsEmpty then
    begin
      pl_Wait2.Visible := False;
      Screen.Cursor := crDefault;
      ShowMessage('자료가 없습니다.');
      Exit;
    end;
  finally
    Screen.Cursor := crDefault;
    pl_Wait2.Visible := False;
  end;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAFELLOT7190					|
//	Description	: 전임의응시자테이블을 조회한다.			|
//	Relational Table: GAFELLOT						|
//------------------------------------------------------------------------------+
procedure TGA7190S.CDDataSet_CDSet1_Open_Procedure(m_YR : String);
begin
  Try
    Screen.Cursor := crSqlWait;

    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAFELLOT ');
      Sql.Add(' WHERE  YR = ''' + m_YR + '''  ');

      if (cbb_GUBUN.Text <> '전체') then
      Sql.Add(' AND PY_YN = ''' + cbb_GUBUN.Text + '''');
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7190S.CDSet1BeforePost(DataSet: TDataSet);
begin
  CDSet1.Edit;
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
  CDSet1.FieldByName('YR').Value := sped_Year.Text;
  GADMCOS.CDSet_Sysdate.Active := False;
{
     if CDSet1.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAFELLOT')
     else if CDSet1.State in [DsEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAFELLOT');

     if iResult <> 'OK' then CDSet1.Cancel;
}
end;

procedure TGA7190S.btn_EXCELClick(Sender: TObject);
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
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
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
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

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
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;


end.
