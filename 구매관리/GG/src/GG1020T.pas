unit GG1020T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, Calendar, Menus, DBGrids, ComCtrls,
  Db, DBClient, Provider, EntProv, ADODB, eprovider;

type
  TGG1020S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Modify: TBitBtn;
    bbt_Insert: TBitBtn;
    DBGrid1: TDBGrid;
    combx_Dept: TComboBox;
    ed_deptnm: TEdit;
    DS_CD3: TDataSource;
    CDSET_CD2: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDSET_CD3: TADOQuery;
    CDSET_CD3CODEGUBN: TStringField;
    CDSET_CD3CCD: TStringField;
    CDSET_CD3CODNAME: TStringField;
    CDSET_CD3flag: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_InsertClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure combx_DeptClick(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ModifyClick(Sender: TObject);
    procedure CDSET_CD3NewRecord(DataSet: TDataSet);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSET_CD3AfterEdit(DataSet: TDataSet);
  private
    function IsCdDup : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1020S0: TGG1020S0;
implementation
uses GECommon,GGDMT;

{$R *.DFM}

function TGG1020S0.IsCdDup : Boolean;
var
  CCD, CD : String;
begin
  Result := False;
  if CDSet_CD3.State = dsBrowse then Exit;
  if not(CDSet_CD3.Active) then Exit;
  if (dbgrid1.Fields[0].Text = '') then Exit;

  with CDSet_CD3 do begin
    CCD := dbgrid1.Fields[0].Text;
    CDSet_Cloned.Clone(CDSet_CD3);
    if CDSet_Cloned.Locate('CCD', CCD,[]) then begin
      ShowMessage('코드가 이미 존재합니다.!!');
      Cancel;
      Dbgrid1.SelectedIndex := 0;
      Result := True;
      Exit;
    end else Result := False;
  end;
end;

procedure TGG1020S0.bbt_ExitClick(Sender: TObject);
begin
  GG1020S0.Close;
end;

procedure TGG1020S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1020S0 := nil;
  Action := caFree;
end;

procedure TGG1020S0.bbt_InsertClick(Sender: TObject);
begin
  if not(CDSet_CD3.Active) then Exit;
  begin
     CDSET_CD3.Append;
     DBGrid1.EditorMode := true;
     DBGrid1.SelectedIndex := 0;
     DBGrid1.SetFocus;
  end;
end;

procedure TGG1020S0.FormActivate(Sender: TObject);
begin
  {with CDSet_CD1 do
  begin
    combx_Dept.Clear;
    if not(Active) then Open;
    First;
    while not Eof do
    begin
      combx_Dept.Items.Add(FieldbyName('CODEGUBN').AsString); // 대분류공통코드
      Next;
    end;
  end;}
end;

procedure TGG1020S0.combx_DeptClick(Sender: TObject);
begin
  if combx_Dept.Text = '' then Exit;
  begin
     CDSet_CD2.Active := False;
     CDSet_CD2.Parameters.ParamByName('CODEGUBN').value := combx_Dept.Text;
     CDSet_CD2.Active := True;
     ed_deptnm.Text := CDSet_CD2.FieldByName('CODNAME').AsString;
  end;

  CDSet_CD3.Active := False;
  CDSet_CD3.Parameters.ParamByName('I_CODEGUBN').value := combx_Dept.Text;
  CDSet_CD3.Active := True;
end;

procedure TGG1020S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_DeptClick(Sender);
end;

procedure TGG1020S0.bbt_ModifyClick(Sender: TObject);
var ADOQuery9 : TADOQuery;
   llRc   : Integer;
begin
  if Length(Trim(combx_Dept.Text)) = 0 then
  begin
    ShowMessage('대분류코드가 입력되지 않았습니다');
    combx_Dept.SetFocus;
    Exit;
  end;

  CDSet_CD3.First;
  ADOQuery9 := TADOQuery.Create(Application);
  ADOQuery9.Connection := GGDMS.ADOConnection1 ;
  llRc := begin_work(ADOQuery9);

  with CDSet_CD3 do begin
    First;
    while not EOF do  begin
      if CDSet_CD3.FieldByName('flag').Value = 'I' then begin
        try
          ADOQuery9.Close;
          ADOQuery9.SQL.Clear;
          ADOQuery9.SQL.Add('insert into CCCODEST(CODEGUBN,CCD,CODNAME) ');
          ADOQuery9.SQL.Add('values(rtrim('''+CDSet_CD3.FieldByName('CODEGUBN').AsString+'''), ');
          ADOQuery9.SQL.Add(' rtrim('''+CDSet_CD3.FieldByName('CCD').AsString+'''), ');
          ADOQuery9.SQL.Add(' rtrim('''+CDSet_CD3.FieldByName('CODNAME').AsString+''')) ');
          ADOQuery9.ExecSQL;
        except
          on E: Exception do begin
             llRc := rollback_work(ADOQuery9);
             ShowMessage(E.Message);
             ADOQuery9.Destroy ;
             Exit;
           end;
        end;
      CDSet_CD3.Edit;
      CDSet_CD3.FieldByName('flag').Value := '';
      end else
      if CDSet_CD3.FieldByName('flag').Value = 'U' then  begin
        try
          ADOQuery9.Close;
          ADOQuery9.SQL.Clear;
          ADOQuery9.SQL.Add('update CCCODEST set CODNAME = Rtrim('''+CDSet_CD3.FieldByName('CODNAME').AsString+''') ');
          ADOQuery9.SQL.Add(' where CODEGUBN = Rtrim('''+CDSet_CD3.FieldByName('CODEGUBN').AsString+''') ');
          ADOQuery9.SQL.Add(' and CCD =  Rtrim('''+CDSet_CD3.FieldByName('CCD').AsString+''') ');
          ADOQuery9.ExecSQL;
        except
          on E: Exception do begin
             llRc := rollback_work(ADOQuery9);
             ShowMessage(E.Message);
             ADOQuery9.Destroy ;
             Exit;
           end;
        end;
      CDSet_CD3.Edit;
      CDSet_CD3.FieldByName('flag').Value := '';
      end;
      CDSet_CD3.Next;
    end;
    llRc := commit_work(ADOQuery9);
    ADOQuery9.Destroy ;
    CDSet_CD3.Refresh;
    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0)
  end;
end;

procedure TGG1020S0.CDSET_CD3NewRecord(DataSet: TDataSet);
begin
  CDSet_CD3.Edit;
  CDSet_CD3.FieldByName('CODEGUBN').value := combx_Dept.Text;
  CDSet_CD3.FieldByName('flag').Value      := 'I' ;
end;

procedure TGG1020S0.bbt_DeleteClick(Sender: TObject);
var ADOQuery9 : TADOQuery;
begin
  if CDSet_CD3.RecordCount = 0 then begin
      MessageDlg('삭제할 자료가 업습니다.', mtInformation, [mbOK],0);
      exit;
  end;

	if combx_Dept.Text = '' then begin
    ShowMessage('대분류코드가 입력되지 않았습니다');
    exit;
  end;
  
  ADOQuery9 := TADOQuery.Create(Application);
  ADOQuery9.Connection := GGDMS.ADOConnection1 ;
  if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      try
         ADOQuery9.Close;
         ADOQuery9.SQL.Clear;
         ADOQuery9.SQL.Add('delete from CCCODEST ');
         ADOQuery9.SQL.Add(' where CODEGUBN = Rtrim('''+CDSet_CD3.FieldByName('CODEGUBN').AsString+''') ');
         ADOQuery9.SQL.Add(' and CCD =  Rtrim('''+CDSet_CD3.FieldByName('CCD').AsString+''') ');
         ADOQuery9.ExecSQL;
      except
          MessageDlg('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK],0);
          ADOQuery9.Destroy ;
          exit;
      end;
      MessageDlg('삭제 성공.!!', mtInformation, [mbOK],0);
      ADOQuery9.Destroy ;
      CDSet_CD3.Close;
      CDSet_CD3.Open;
  end;
end;

procedure TGG1020S0.DBGrid1ColExit(Sender: TObject);
begin
  if dbgrid1.SelectedIndex = 0 then
  begin
    if IsCdDup then Exit;

    if dbgrid1.Fields[0].Text = '' then  begin
    CDSET_CD3.Cancel;
    end;

  end;
end;

procedure TGG1020S0.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then SendMessage(dbgrid1.Handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGG1020S0.CDSET_CD3AfterEdit(DataSet: TDataSet);
begin
  with CDSet_CD3 do begin
    if FieldByName('flag').Value <>  'I' then
       FieldByName('flag').Value := 'U' ;
  end;

end;

end.
