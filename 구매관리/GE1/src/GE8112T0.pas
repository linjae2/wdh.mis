//--------------------------------------------------------------------------------//
//  Form Id     : GE8112S0
//  Description : 관리부서별 거래처 관리
//  Remark      :
//  DATE        : 1999, 6, 5
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8112T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
      DBCtrls,     ADODB;

type
  TGE8112S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbgd_Vendor: TDBGrid;
    DS_Vendor: TDataSource;
    bbt_Delete: TBitBtn;
    Bbt_Save: TBitBtn;
    bbt_append: TBitBtn;
    BitBtn5: TBitBtn;
    Panel3: TPanel;
    Label1: TLabel;
    Bbt_Search: TBitBtn;
    combx_MgtDept: TComboBox;
    CDSet_Cloned: TADOTable;
    CDSet_Vendor: TADOQuery;
    CDSet_VendorMANA_DEPT_CD: TStringField;
    CDSet_VendorOLD_MANA_DEPT_CD: TStringField;
    CDSet_VendorVENDOR_CD: TStringField;
    CDSet_VendorStateFlag: TStringField;
    CDSet_VendorLuVendorNm: TStringField;
    procedure BitBtn5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_SaveClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_appendClick(Sender: TObject);
    procedure dbgd_VendorTitleClick(Column: TColumn);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbgd_VendorColExit(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure dbgd_VendorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_VendorAfterEdit(DataSet: TDataSet);
    procedure CDSet_VendorNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    function  IsVendorDup: Boolean;

  public
    { Public declarations }
  end;

var
  GE8112S0: TGE8112S0;

implementation

uses DBT0, DBT1, GeFunc, GeCommon;

{$R *.DFM}

function TGE8112S0.IsVendorDup: Boolean;
var
  sVendor, VENDOR_CD : String;
begin
  Result := False;
  if CDSet_Vendor.State = dsBrowse then exit;
  if not(CDSet_Vendor.Active) then exit;
  if (dbgd_Vendor.Fields[0].AsString = '') then exit;

  with CDSet_Vendor do
  begin
    sVendor := dbgd_Vendor.Fields[0].AsString ;
    CDSet_Cloned.Clone(CDSet_Vendor);
    if CDSet_Cloned.Locate('VENDOR_CD', sVendor,[]) then
    begin
      ShowMessage('거래처가 이미 존재합니다.!!');
      Cancel;
      PostMessage(dbgd_Vendor.Handle, WM_KEYDOWN, VK_HOME,0);
      Result := True;
      exit;
    end
    else Result := False;
  end;
end;

procedure TGE8112S0.BitBtn5Click(Sender: TObject);
begin
  Close;
end;

procedure TGE8112S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := cafree;
   GE8112S0 := nil;
end;

procedure TGE8112S0.Bbt_SaveClick(Sender: TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
begin

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := DM0.ADOConnection1 ;
   llRc := begin_work(lQuery);
   try
      with CDSet_Vendor do
      begin
         if State in [dsEdit, dsInsert] then Post;

         DisableControls ;
         First;

         While Not EOF do
         begin
            lQuery.SQL.Clear;

            if FieldByName('StateFlag').AsString = 'I' then
            begin
               lQuery.SQL.Text := ' insert into GEMDVNDT(MANA_DEPT_CD                                   '
                                + '                     , VENDOR_CD                                     '
                                + '                      )                                              '
                                + '              values (                                               '
                                + '                      rtrim('''+ FieldByName('MANA_DEPT_CD').AsString + ''')'
                                + '                     ,rtrim('''+ FieldByName('VENDOR_CD'   ).AsString + ''')'
                                + '                      )                                              ';
               lQuery.ExecSQL ;                                

            end
            else if FieldByName('StateFlag').AsString = 'E' then
            begin
               lQuery.SQL.Text := ' update GEMDVNDT                                                                '
                                + '    set  MANA_DEPT_CD = rtrim('''+ FieldByName('MANA_DEPT_CD').AsString  + ''') '
                                + '        ,VENDOR_CD    = rtrim('''+ FieldByName('VENDOR_CD'   ).AsString  + ''') '
                                + '  where  MANA_DEPT_CD = rtrim('''+ FieldByName('MANA_DEPT_CD').AsString  + ''') '
                                + '    and  VENDOR_CD    = rtrim('''+ FieldByName('OLD_VENDOR_CD').AsString + ''') ';
               lQuery.ExecSQL ;
            end;

            Next;
         end;
      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery );
         ShowMessage('저장중 에러가 발생했습니다.!!'+#13#10+ E.Message);
         lQuery.Destroy ;
         CDSet_Vendor.EnableControls ;
         Exit;
      end;
   end;
   CDSet_Vendor.EnableControls ;
   llRc := commit_work(lQuery );
   CDSet_Vendor.Refresh;
   lQuery.Destroy ;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);

	Bbt_SearchClick(Sender);
end;

procedure TGE8112S0.bbt_DeleteClick(Sender: TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
begin

   if (CDSet_Vendor.RecordCount = 0) then Exit;
   if MessageDlg('거래처를 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrNo then Exit;

   if CDSet_Vendor.FieldByName('StateFlag').AsString <> 'I' then
   begin
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := DM0.ADOConnection1 ;
      llRc := begin_work(lQuery);
      try

         lQuery.SQL.Clear ;
         lQuery.SQL.Text := ' delete                                                                 '
                          + '   from GEMDVNDT                                                        '
                          + '  where MANA_DEPT_CD   = '''+ CDSet_Vendor.FieldByName('MANA_DEPT_CD').AsString + ''''
                          + '    and VENDOR_CD      = '''+ CDSet_Vendor.FieldByName('OLD_VENDOR_CD').AsString + '''' ;
         lQuery.ExecSQL ;

     except
         on E: Exception do
         begin
            llRc := rollback_work(lQuery );
            ShowMessage('저장중 에러가 발생했습니다.!!'+#13#10+ E.Message);
            lQuery.Destroy ;
            Exit;
         end;
      end;

      llRc := commit_work(lQuery );
      lQuery.Destroy ;
   end;
   CDSet_Vendor.Delete;

   CDSet_Vendor.Close;
   CDSet_Vendor.Open;
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);

Bbt_SearchClick(Sender);
end;

procedure TGE8112S0.bbt_appendClick(Sender: TObject);
begin
  CDSet_Vendor.Append;
end;

procedure TGE8112S0.dbgd_VendorTitleClick(Column: TColumn);
begin
 {LCN
   CDSet_Vendor.IndexName := Column.FieldName;
}
end;

procedure TGE8112S0.combx_MgtDeptClick(Sender: TObject);
begin
  Bbt_SearchClick(Bbt_Search);
end;

procedure TGE8112S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_onlyMgtDept do
  begin
    combx_MgtDept.clear;
    CLose;
    Open;
    First;
    combx_MgtDept.Items.Add('ALL');
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldByName('MGT_DEPT_CD').Value);
      Next;
    end;
  end;

  DM1.CDSet_VendorNm.Active := False; // lookupcombobox 용
  DM1.CDSet_VendorNm.Active := True;


end;

procedure TGE8112S0.dbgd_VendorColExit(Sender: TObject);
begin
  if dbgd_Vendor.SelectedIndex = 0 then
  begin
    if IsVendorDup then exit;
    PostMessage(dbgd_Vendor.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8112S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then
    Bbt_SearchClick(Bbt_Search);
end;

procedure TGE8112S0.Bbt_SearchClick(Sender: TObject);
begin

  // 관리부서
  with CDSet_Vendor do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' select MANA_DEPT_CD  ,                   '
              + '        VENDOR_CD     ,                   '
              + '        VENDOR_CD   OLD_VENDOR_CD,        '
              + '        ''''  StateFlag                   '
              + '   from GEMDVNDT                          '
              + '  Where MANA_DEPT_CD= ''' + combx_MgtDept.Text + '''';

    Active := True;
  end;
end;

procedure TGE8112S0.dbgd_VendorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
     SendMessage(dbgd_Vendor.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8112S0.CDSet_VendorAfterEdit(DataSet: TDataSet);
begin
  with CDSet_Vendor do
  begin
    if FieldByName('StateFlag').AsString <>  'I' then
       FieldByName('StateFlag').AsString := 'E' ;
  end;
end;

procedure TGE8112S0.CDSet_VendorNewRecord(DataSet: TDataSet);
begin
   with  CDSet_Vendor do
   begin
      FieldByName('MANA_DEPT_CD').AsString :=combx_MgtDept.Text;
      FieldByName('StateFlag').AsString    := 'I' ;
   end;

end;

end.




