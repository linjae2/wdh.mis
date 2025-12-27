//--------------------------------------------------------------------------------//
//  Form Id     : GE8111S0
//  Description : 관리부서별 제조회사 관리
//  Remark      :
//  DATE        : 1999, 6, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8111T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
    DBCtrls,   ADODB;

type
  TGE8111S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbgd_Maker: TDBGrid;
    DS_Maker: TDataSource;
    bt_Delete: TBitBtn;
    bt_Save: TBitBtn;
    bt_append: TBitBtn;
    Bbt_Close: TBitBtn;
    Panel3: TPanel;
    Label1: TLabel;
    Bbt_Search: TBitBtn;
    combx_MgtDept: TComboBox;
    ADOQuery3: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDSet_Maker: TADOQuery;
    CDSet_MakerMGT_DEPT_CD: TStringField;
    CDSet_MakerMAKER_CD: TStringField;
    CDSet_MakerStateFlag: TStringField;
    CDSet_MakerLuMakerNm: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bt_SaveClick(Sender: TObject);
    procedure bt_DeleteClick(Sender: TObject);
    procedure bt_appendClick(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure dbgd_MakerColExit(Sender: TObject);
    procedure CDSet_Maker1NewRecord(DataSet: TDataSet);
    procedure dbgd_MakerKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_CloseClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_Maker1AfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    function  IsMakerDup: Boolean;

  public
    { Public declarations }
  end;

var
  GE8111S0: TGE8111S0;

implementation

uses DBT0, DBT1, GeFunc, GeCommon;

{$R *.DFM}

function TGE8111S0.IsMakerDup: Boolean;
var
  MAKER, MAKER_CD : String;
begin

  Result := False;
  if CDSet_Maker.State = dsBrowse then exit;
  if not(CDSet_Maker.Active) then exit;
  if (CDSet_Maker.Fields[0].Text = '') then exit;

  with CDSet_Maker do
  begin
    MAKER  := dbgd_Maker.Fields[0].Text;
    CDSet_Cloned.Clone(CDSet_Maker);
    if CDSet_Cloned.Locate('MAKER_CD', MAKER,[]) then
    begin
      ShowMessage('코드가 이미 존재합니다.!!');
      Cancel;
      dbgd_Maker.SelectedIndex := 0;
      Result := True;
      exit;
    end
    else Result := False;
  end;

end;

procedure TGE8111S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_MgtQry.Active := False;
   Action := cafree;
   GE8111S0 := nil;
end;

procedure TGE8111S0.bt_SaveClick(Sender: TObject);
begin
  CDSet_Maker.First;
  begin_work(ADOQuery3);
  with CDSet_Maker do
  begin
    while not EOF do
    begin
      if CDSet_Maker.FieldByName('StateFlag').Value = 'I' then
      begin
        try
          ADOQuery3.Close;
          ADOQuery3.SQL.Clear;
          ADOQuery3.SQL.Add('insert into GEMDMKRT(MGT_DEPT_CD,MAKER_CD) ');
          ADOQuery3.SQL.Add('values ('''+combx_MgtDept.Text+''',             ');
          ADOQuery3.SQL.Add(' rtrim('''+CDSet_Maker.FieldByName('MAKER_CD').AsString+''')) ');
          ADOQuery3.ExecSQL;
        except
          on E: Exception do begin
             rollback_work(ADOQuery3);
             ShowMessage(E.Message);
             Exit;
           end;
        end;
      CDSet_Maker.Edit;
      CDSet_Maker.FieldByName('StateFlag').Value := '';
      end else
      if CDSet_Maker.FieldByName('StateFlag').Value = 'U' then
      begin
        try
          ADOQuery3.Close;
          ADOQuery3.SQL.Clear;
          ADOQuery3.SQL.Add('update GEMDMKRT set MGT_DEPT_CD = '''+combx_MgtDept.Text+''', ');
          ADOQuery3.SQL.Add(' MAKER_CD = '''+CDSet_Maker.FieldByName('MAKER_CD').AsString+''' ');
          ADOQuery3.SQL.Add(' where MGT_DEPT_CD = '''+combx_MgtDept.Text+''' and ');
          ADOQuery3.SQL.Add(' MAKER_CD = '''+CDSet_Maker.FieldByName('MAKER_CD').AsString+''' ');
          ADOQuery3.ExecSQL;
        except
          on E: Exception do begin
             rollback_work(ADOQuery3);
             ShowMessage(E.Message);
             Exit;
           end;
        end;
      CDSet_Maker.Edit;
      CDSet_Maker.FieldByName('StateFlag').Value := '';
      end;
      CDSet_Maker.Next;
    end;
    commit_work(ADOQuery3);
    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0)
  end;

end;

procedure TGE8111S0.bt_DeleteClick(Sender: TObject);
begin
	if combx_MgtDept.Text = '' then Exit;
   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      try
        ADOQuery3.Close;
        ADOQuery3.Sql.Clear;
        ADOQuery3.sql.add(' DELETE FROM GEMDMKRT ' );
        ADOQuery3.sql.add(' Where MGT_DEPT_CD ='''+combx_MgtDept.Text+'''' );
        ADOQuery3.sql.add('   and MAKER_CD    = '''+CDSet_Maker.FieldByName('MAKER_CD').Value+'''' );
        ADOQuery3.ExecSql;
      except
      on E: Exception do begin
         ShowMessage(E.Message);
         Exit;
       end;
      end;
      ShowMessage('삭제되었습니다.')
   end;
   CDSet_Maker.Close;
//   CDSet_Maker.Parameters.ParamByName('I_MGT_DEPT_CD').Value := combx_MgtDept.Text;
   CDSet_Maker.Open;
end;

procedure TGE8111S0.bt_appendClick(Sender: TObject);
begin
  CDSet_Maker.Append;
  dbgd_Maker.SelectedIndex := 0;
end;

procedure TGE8111S0.Bbt_SearchClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;
   with CDSet_Maker do
   begin
     Filtered := False;
     Filter := '';
     Close;
     Open;
     Filter := 'MGT_DEPT_CD = ''' + combx_MgtDept.Text + '''';
     Filtered := True;
   end;

//   with CDSet_Maker do
//   begin
//     Close;
//     CDSet_Maker.Parameters.ParamByName('I_MGT_DEPT_CD').Value := combx_MgtDept.Text;
//     Open;
//   end;

end;

procedure TGE8111S0.dbgd_MakerColExit(Sender: TObject);
begin
  if dbgd_Maker.SelectedIndex = 0 then
  begin
    if IsMakerDup then exit;
    PostMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_TAB,0);
  end;
end;

procedure TGE8111S0.CDSet_Maker1NewRecord(DataSet: TDataSet);
begin
   CDSet_Maker.Edit;
   CDSet_Maker.FieldByName('MGT_DEPT_CD').Value := combx_MgtDept.Text;
   CDSet_Maker.FieldByName('StateFlag').AsString  := 'I' ;
end;

procedure TGE8111S0.dbgd_MakerKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
     SendMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8111S0.FormCreate(Sender: TObject);
begin
 	dbgd_Maker.Columns[1].ReadOnly := true;
  with DM1.CDSet_onlyMgtDept do
  begin
    combx_MgtDept.clear;
    Close;
    Open;
    First;
    combx_MgtDept.Items.Add('ALL');
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldByName('MGT_DEPT_CD').Value);
      Next;
    end;
  end;

end;

procedure TGE8111S0.Bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGE8111S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Bbt_SearchClick(Bbt_Search);
end;


procedure TGE8111S0.CDSet_Maker1AfterEdit(DataSet: TDataSet);
begin
  with CDSet_Maker do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'U' ;
  end;
end;

end.

