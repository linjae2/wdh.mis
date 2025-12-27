//--------------------------------------------------------------------------------//
//  Form Id     : GE8109S0
//  Description : 관리부서 별 계정과목 관리
//  Remark      :
//  DATE        : 1999, 6, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8109T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
     DBCtrls, ADODB, Variants;

type
  TGE8109S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DS_AcctCd: TDataSource;
    bt_Delete: TBitBtn;
    bt_Save: TBitBtn;
    bt_append: TBitBtn;
    BitBtn5: TBitBtn;
    Panel3: TPanel;
    Label1: TLabel;
    Bbt_Search: TBitBtn;
    combx_MgtDept: TComboBox;
    CDSet_AcctCd: TADOQuery;
    dbgd_AcctCd: TDBGrid;
    CDSet_Cloned: TADOQuery;
    ADOQuery1: TADOQuery;
    CDSet_AcctCdMGT_DEPT_CD: TStringField;
    CDSet_AcctCdACCT_CD: TStringField;
    CDSet_AcctCdASSET_CLS: TStringField;
    CDSet_AcctCdLu_Acct_nm: TStringField;
    CDSet_AcctCdStateFlag: TStringField;
    procedure BitBtn5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bt_SaveClick(Sender: TObject);
    procedure bt_DeleteClick(Sender: TObject);
    procedure bt_appendClick(Sender: TObject);
    procedure dbgd_AcctCdTitleClick(Column: TColumn);
    procedure dbgd_AcctCdColExit(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgd_AcctCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure CDSet_AcctCdNewRecord(DataSet: TDataSet);
    procedure CDSet_AcctCdAfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    function IsAcctCdDup : Boolean;

  public
    { Public declarations }
  end;

var
  GE8109S0: TGE8109S0;

implementation

uses DBT0, DBT1,DBT2, GeFunc,GeCommon;

{$R *.DFM}

function TGE8109S0.IsAcctCdDup : Boolean;
var
  sAcctCd, ACCT_CD : String;
begin
  Result := False;
  if CDSet_AcctCd.State = dsBrowse then exit;
  if not(CDSet_AcctCd.Active) then exit;
  if (dbgd_AcctCd.Fields[0].Text = '') then exit;

  with CDSet_AcctCd do
  begin
    sAcctCd  := dbgd_AcctCd.Fields[0].Text;
    CDSet_Cloned.Clone(CDSet_AcctCd);
    if CDSet_Cloned.Locate('ASSET_CLS; MGT_DEPT_CD; ACCT_CD',
                            VarArrayOf([CDSet_AcctCd.FieldByName('ASSET_CLS').AsString,
                            CDSet_AcctCd.FieldByName('MGT_DEPT_CD').AsString,
                            CDSet_AcctCd.FieldByName('ACCT_CD').AsString])  ,[]) then
    begin
      ShowMessage('계정과목코드가 이미 존재합니다.!!');
      Cancel;
      dbgd_AcctCd.SelectedIndex := 0;
      Result := True;
      exit;
    end
    else Result := False;
  end;
end;

procedure TGE8109S0.BitBtn5Click(Sender: TObject);
begin
   Close;
end;

procedure TGE8109S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GE8109S0 := nil;
end;

procedure TGE8109S0.bt_SaveClick(Sender: TObject);
var ii :integer;
begin
  CDSet_AcctCd.First;
  begin_work(ADOQuery1);
  with CDSet_AcctCd do
  begin
     while not EOF do
     begin
        if CDSet_AcctCd.FieldByName('StateFlag').Value = 'I' then
        begin
          try
            ADOQuery1.Close;
            ADOQuery1.Sql.Clear;
            ADOQuery1.sql.add(' INSERT INTO GEMGTACT(ASSET_CLS,MGT_DEPT_CD,ACCT_CD)					');
            ADOQuery1.sql.add(' VALUES( '''+CDSet_AcctCd.FieldByName('ASSET_CLS').Value+''',	');
            ADOQuery1.sql.add(' '''+combx_MgtDept.Text+''','''+CDSet_AcctCd.FieldByName('ACCT_CD').Value+''')');
            ADOQuery1.ExecSql;
          except
          on E: Exception do begin
             rollback_work(ADOQuery1);
             ShowMessage(E.Message);
             Exit;
           end;
          end;
        end else
        if CDSet_AcctCd.FieldByName('StateFlag').Value = 'E' then
        begin
          try
            ADOQuery1.Close;
            ADOQuery1.Sql.Clear;
            ADOQuery1.sql.add(' UpDate GEMGTACT SET    ' );
            ADOQuery1.sql.add('  ASSET_CLS = :I_ASSET_CLS ');
            ADOQuery1.sql.add(' Where MGT_DEPT_CD='''+combx_MgtDept.Text+''' ');
            ADOQuery1.sql.add('   and ACCT_CD    = '''+CDSet_AcctCd.FieldByName('ACCT_CD').Value+'''' );
            ADOQuery1.Parameters.ParamByName('I_ASSET_CLS').Value   := CDSet_AcctCd.FieldByName('ASSET_CLS').Value;
            ADOQuery1.ExecSql;
          except
          on E: Exception do begin
             rollback_work(ADOQuery1);
             ShowMessage(E.Message);
             Exit;
           end;
          end;
        end;
        CDSet_AcctCd.Edit;
        CDSet_AcctCd.FieldByName('StateFlag').Value := '';
        CDSet_AcctCd.Next;
     end;
     commit_work(ADOQuery1);
     MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0)
  end;
end;

procedure TGE8109S0.bt_DeleteClick(Sender: TObject);
begin
   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      try
        ADOQuery1.Close;
        ADOQuery1.Sql.Clear;
        ADOQuery1.sql.add(' DELETE FROM GEMGTACT 												' );
        ADOQuery1.sql.add(' Where MGT_DEPT_CD='''+combx_MgtDept.Text+'''' );
        ADOQuery1.sql.add('   and ACCT_CD    = '''+CDSet_AcctCd.FieldByName('ACCT_CD').Value+'''' );
        ADOQuery1.sql.add('  AND  ASSET_CLS  = '''+CDSet_AcctCd.FieldByName('ASSET_CLS').Value+'''' );
        ADOQuery1.ExecSql;
      except
      on E: Exception do begin
         DM0.ADOConnection1.RollbackTrans;
         ShowMessage(E.Message);
         Exit;
       end;
      end;
      ShowMessage('삭제되었습니다.')
   end;
   CDSet_AcctCd.Close;
   CDSet_AcctCd.Open;
end;

procedure TGE8109S0.bt_appendClick(Sender: TObject);
begin
  CDSet_AcctCd.Append;
  dbgd_AcctCd.SelectedIndex := 0;
end;

procedure TGE8109S0.dbgd_AcctCdTitleClick(Column: TColumn);
begin
  // CDSet_AcctCd.IndexFieldNames := Column.FieldName;
end;

procedure TGE8109S0.dbgd_AcctCdColExit(Sender: TObject);
begin
  if dbgd_AcctCd.SelectedIndex = 0 then
  begin
    if IsAcctCdDup then exit;
    PostMessage(dbgd_AcctCd.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8109S0.Bbt_SearchClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;
   with CDSet_AcctCd do
   begin
     Filtered := False;
     Filter := '';
     Close;
     Open;
     if combx_MgtDept.Text <> 'ALL' then
     begin
       Filter := 'MGT_DEPT_CD = ''' + combx_MgtDept.Text + '''';
       Filtered := True;
     end;
   end;
end;

procedure TGE8109S0.FormShow(Sender: TObject);
begin
  combx_MgtDept.SetFocus;
end;

procedure TGE8109S0.dbgd_AcctCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
   SendMessage(dbgd_AcctCd.Handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE8109S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then  Bbt_SearchClick(Bbt_Search);

end;

procedure TGE8109S0.FormCreate(Sender: TObject);
begin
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

procedure TGE8109S0.combx_MgtDeptClick(Sender: TObject);
begin
  Bbt_SearchClick(Bbt_Search);
end;

procedure TGE8109S0.CDSet_AcctCdNewRecord(DataSet: TDataSet);
begin
   CDSet_AcctCd.Edit;
   CDSet_AcctCd.FieldByName('MGT_DEPT_CD').Value := combx_MgtDept.Text;
   CDSet_AcctCd.FieldByName('StateFlag').Value := 'I' ;
end;

procedure TGE8109S0.CDSet_AcctCdAfterEdit(DataSet: TDataSet);
begin
  with CDSet_AcctCd do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;
end;

end.
