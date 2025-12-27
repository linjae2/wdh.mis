//--------------------------------------------------------------------------------//
//  Form Id     : GE8116S0
//  Description : 관리부서 별 관리물품 관리
//  Remark      :
//  DATE        : 2002.05.16
//  AUTHOR      : 김 동 석
//--------------------------------------------------------------------------------//
unit GE8116T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
      DBCtrls, ADODB ;

type
  TGE8116S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbgd_AcctCd: TDBGrid;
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
    CDSet_Cloned: TADOQuery;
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
    procedure CDSet_AcctCdNewRecord(DataSet: TDataSet);
    procedure CDSet_AcctCdAfterEdit(DataSet: TDataSet);

  private
    { Private declarations }
    function IsAcctCdDup : Boolean;

  public
    { Public declarations }
  end;

var
  GE8116S0: TGE8116S0;

implementation

uses DBT0, DBT1, GeFunc, GECommon;

{$R *.DFM}

function TGE8116S0.IsAcctCdDup : Boolean;
var
  sSmrt, STR_MTR : String;

  begin
  Result := False;
  if CDSet_AcctCd.State = dsBrowse then exit;
  if not(CDSet_AcctCd.Active) then exit;
  if (dbgd_AcctCd.Fields[0].Text = '') then exit;

  with CDSet_AcctCd do
  begin
    sSmrt  := dbgd_AcctCd.Fields[0].Text;
    CDSet_Cloned.Clone(CDSet_AcctCd);
    if CDSet_Cloned.Locate('STR_MTR', sSmrt,[]) then
    begin
      ShowMessage('시작물품코드가 이미 존재합니다.!!');
      Cancel;
      dbgd_AcctCd.SelectedIndex := 0;
      Result := True;
      exit;
    end
    else Result := False;
  end;
end;

procedure TGE8116S0.BitBtn5Click(Sender: TObject);
begin
   Close;
end;

procedure TGE8116S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GE8116S0 := nil;
end;

procedure TGE8116S0.bt_SaveClick(Sender: TObject);
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
begin
   try
      try
         ADOQuery9 := TADOQuery.Create(Application);
         ADOQuery9.Connection := DM0.ADOConnection1;
         llRc := begin_work(ADOQuery9);
         if CDSet_AcctCd.State in [dsEdit, dsInsert] then CDSet_AcctCd.Post;
         with ADOQuery9 do
         begin
            CDSet_AcctCd.DisableControls;
            CDSet_AcctCd.First;
            while Not CDSet_AcctCd.Eof do
            begin
               if CDSet_AcctCd.FieldByName('StateFlag').AsString = 'I' then
               begin
                  SQL.Clear;
                  lsStep := '시작물품코드[' + CDSet_AcctCd.FieldByName('STR_MTR'  ).AsString + ']등록 ';
                  SQL.Text := ' INSERT INTO GEMGTMFT(  ASSET_CLS                                                '
                            + '                       ,MGT_DEPT                                                 '
                            + '                       ,STR_MTR                                                  '
                            + '                      )                                                          '
                            + '               VALUES (                                                          '
                            + '                       ''' + CDSet_AcctCd.FieldByName('ASSET_CLS').AsString + ''''
                            + '                      ,''' + CDSet_AcctCd.FieldByName('MGT_DEPT' ).AsString + ''''
                            + '                      ,''' + CDSet_AcctCd.FieldByName('STR_MTR'  ).AsString + ''''
                            + '                      )                                                          ';
                  ExecSQL;
               end
               else if CDSet_AcctCd.FieldByName('StateFlag').AsString = 'E' then
               begin
                  SQL.Clear;
                  lsStep := '시작물품코드[' + CDSet_AcctCd.FieldByName('OLD_STR_MTR').AsString + ']수정 ';
                  SQL.Text := ' UPDATE  GEMGTMFT                                                               '
                            + '   SET  ASSET_CLS   = ''' + CDSet_AcctCd.FieldByName('ASSET_CLS').AsString + ''''
                            + '       ,MGT_DEPT    = ''' + CDSet_AcctCd.FieldByName('MGT_DEPT' ).AsString + ''''
                            + '       ,STR_MTR     = ''' + CDSet_AcctCd.FieldByName('STR_MTR'  ).AsString + ''''
                            + ' WHERE  ASSET_CLS   = ''' + CDSet_AcctCd.FieldByName('OLD_ASSET_CLS').AsString + ''''
                            + '   AND  MGT_DEPT    = ''' + CDSet_AcctCd.FieldByName('OLD_MGT_DEPT' ).AsString + ''''
                            + '   AND  STR_MTR     = ''' + CDSet_AcctCd.FieldByName('OLD_STR_MTR'  ).AsString + '''' ;
                  ExecSQL;
               end;
               CDSet_AcctCd.Next;
            end;
         end;
         llRc := commit_work(ADOQuery9);
      
         MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
         Bbt_SearchClick(Sender);
      except
         on E: Exception do
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
   finally
      CDSet_AcctCD.EnableControls;
   end;
end;

procedure TGE8116S0.bt_DeleteClick(Sender: TObject);
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
begin
   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin

         SQL.Clear;
         lsStep := '시작물품코드[' + CDSet_AcctCd.FieldByName('OLD_STR_MTR').AsString + ']삭제 ';
         SQL.Text := ' delete from  GEMGTMFT                                                          '
                   + ' WHERE  ASSET_CLS   = ''' + CDSet_AcctCd.FieldByName('OLD_ASSET_CLS').AsString + ''''
                   + '   AND  MGT_DEPT    = ''' + CDSet_AcctCd.FieldByName('OLD_MGT_DEPT' ).AsString + ''''
                   + '   AND  STR_MTR     = ''' + CDSet_AcctCd.FieldByName('OLD_STR_MTR'  ).AsString + '''' ;

         ExecSQL;
      end;
      llRc := commit_work(ADOQuery9);
      
      MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      Bbt_SearchClick(Sender);
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
end;

procedure TGE8116S0.bt_appendClick(Sender: TObject);
begin
  CDSet_AcctCd.Append;
  dbgd_AcctCd.SelectedIndex := 0;
end;

procedure TGE8116S0.dbgd_AcctCdTitleClick(Column: TColumn);
begin
//   CDSet_AcctCd.IndexFieldNames := Column.FieldName;
end;

procedure TGE8116S0.dbgd_AcctCdColExit(Sender: TObject);
begin
  if dbgd_AcctCd.SelectedIndex = 0 then
  begin
    if IsAcctCdDup then exit;
// 2002.05.16 2번째 칼럼으로 가지 않아서 막음
//    PostMessage(dbgd_AcctCd.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8116S0.Bbt_SearchClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;
   with CDSet_AcctCd do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT  A.MGT_DEPT    MGT_DEPT            '
                + '        ,A.ASSET_CLS   ASSET_CLS           '
                + '        ,A.STR_MTR     STR_MTR             '
                + '        ,B.DEPT_NM     DEPT_NM             '
                + '        ,A.MGT_DEPT    OLD_MGT_DEPT        '
                + '        ,A.ASSET_CLS   OLD_ASSET_CLS       '
                + '        ,A.STR_MTR     OLD_STR_MTR         '
                + '        ,convert(varchar,'''')  StateFlag    '
                + ' FROM    GEMGTMFT A                        '
                + '        ,CCDEPART B                        '
                + ' WHERE   A.MGT_DEPT   = B.DEPT_CD          '
                + '   AND   A.MGT_DEPT   like isnull(rtrim(''' + Trim(combx_MgtDept.Text) + '''), ''%'') ';

     Open;
   end;
end;

procedure TGE8116S0.FormShow(Sender: TObject);
begin
  combx_MgtDept.SetFocus;
end;

procedure TGE8116S0.dbgd_AcctCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
   SendMessage(dbgd_AcctCd.Handle, WM_KEYDOWN, VK_TAB,0);

end;

procedure TGE8116S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then  Bbt_SearchClick(Bbt_Search);

end;

procedure TGE8116S0.FormCreate(Sender: TObject);
begin
{  with DM1.CDSet_MgtQry do
  begin
    if not(Active) then Open;
    First;
    combx_MgtDept.Items.Add('ALL');
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldByName('MGT_DEPT').Value);
      Next;
    end;
  end;
  2000-12-14 화면생성시 관리부서combobox에 관리부서별계정과목테이블에 관리부서가
           입력되어있어야 하나. 물품정보테이블에 등록된 관리부서가 나옴.. -->수정

}
   //관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_onlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

end;

procedure TGE8116S0.CDSet_AcctCdNewRecord(DataSet: TDataSet);
begin
   CDSet_AcctCd.Edit;
   CDSet_AcctCd.FieldByName('MGT_DEPT').Value := combx_MgtDept.Text;
   CDSet_AcctCd.FieldByName('StateFlag').Value := 'I';
end;

procedure TGE8116S0.CDSet_AcctCdAfterEdit(DataSet: TDataSet);
begin
   if CDSet_AcctCd.FieldByName('StateFlag').Value = 'I' then Exit;
   CDSet_AcctCd.Edit;
   CDSet_AcctCd.FieldByName('StateFlag').Value := 'E';
end;

end.
