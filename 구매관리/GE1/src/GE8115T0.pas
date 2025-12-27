{==============================================================================
   화일이름 : GE8115T0.PAS
   작 성 일 : 1999년 07월 31일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 공통관리 재고 물품분류 관리
   수정이력 :
      수정일자 :
      수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE8115T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
      DBCtrls,     variants,
  ADODB;

type
  TGE8115S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbgd1: TDBGrid;
    DS1: TDataSource;
    bbtDelete: TBitBtn;
    bbtSave: TBitBtn;
    bbtNew: TBitBtn;
    bbtExit: TBitBtn;
    Label7: TLabel;
    spb1: TSpeedButton;
    combx_Dept: TComboBox;
    stx_DeptNm: TStaticText;
    bbtSearch: TBitBtn;
    DS_Dept: TDataSource;
    spbDept1: TSpeedButton;
    CDS_Dept: TADOQuery;
    CDSet1: TADOQuery;
    CDSet_Cloned: TADOQuery;
    ADOQuery6: TADOQuery;
    CDSet1MGT_DEPT: TStringField;
    CDSet1MTR_FRCT_CLS: TStringField;
    CDSet1MTR_FRCT_NM: TStringField;
    CDSet1flag: TStringField;
    CDSet1MTR_FRCT_CLS_1: TStringField;
    CDSet1MTR_FRCT_NM_1: TStringField;
    procedure bbtExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtSaveClick(Sender: TObject);
    procedure bbtDeleteClick(Sender: TObject);
    procedure bbtNewClick(Sender: TObject);
    procedure dbgd1TitleClick(Column: TColumn);
    procedure spb1Click(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure combx_DeptClick(Sender: TObject);
    procedure combx_DeptChange(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure dbgd1ColExit(Sender: TObject);
    procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure Dup_check;
    function IsDup : Boolean;

  public
    { Public declarations }
  end;

var
  GE8115S0: TGE8115S0;
  add_type: boolean;

implementation

//uses DBT7, GE8206T0, GeFunc;
uses DBT0,   GeFunc, GE8206T0, GeCommon, DBT1;

{$R *.DFM}

procedure TGE8115S0.bbtExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE8115S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM1.CDSet_OnlyMgtDept.Active := False;
  CDS_Dept.Active   := False;

  action := cafree;
  GE8115S0 := nil;
  GE8206S0 := nil;
end;

//관리부서 코드추가
procedure TGE8115S0.FormCreate(Sender: TObject);
begin

  // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    combx_Dept.Clear ;
    Close;
    Open;
    First;
    while not EOF do
    begin
      combx_Dept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;

end;

procedure TGE8115S0.bbtSaveClick(Sender: TObject);
begin
	if combx_Dept.Text = '' then
  	begin
      MessageDlg('관리부서를 선택하세요!!!', mtInformation, [mbOK],0);
      exit;
    end;
  CDSet1.First;
  begin_work(ADOQuery6);
  with CDSet1 do begin
    while not EOF do begin
      if CDSet1.FieldByName('flag').Value = 'I' then
      begin
        try
          ADOQuery6.Close;
          ADOQuery6.SQL.Clear;
          ADOQuery6.SQL.Add('insert into GESTMTST(MGT_DEPT,MTR_FRCT_CLS,MTR_FRCT_NM) ');
          ADOQuery6.SQL.Add('values (:MGT_DEPT, :MTR_FRCT_CLS, rtrim('''+CDSet1.FieldByName('MTR_FRCT_NM').AsString+'''))' );
          ADOQuery6.Parameters.ParamByName('MGT_DEPT').Value := combx_Dept.Text;
          ADOQuery6.Parameters.ParamByName('MTR_FRCT_CLS').Value := CDSet1.FieldByName('MTR_FRCT_CLS').AsString;
          ADOQuery6.ExecSQL;
        except
          on E: Exception do begin
             rollback_work(ADOQuery6);
             ShowMessage(E.Message);
             Exit;
           end;
        end;
      CDSet1.Edit;
      CDSet1.FieldByName('flag').Value := '';
      end else
      if CDSet1.FieldByName('flag').Value = 'U' then
      begin
        try
          ADOQuery6.Close;
          ADOQuery6.SQL.Clear;
          ADOQuery6.SQL.Add('update GESTMTST set MTR_FRCT_NM = '''+CDSet1.FieldByName('MTR_FRCT_NM').AsString+''', ');
          ADOQuery6.SQL.Add('MTR_FRCT_CLS = '''+CDSet1.FieldByName('MTR_FRCT_CLS').AsString+''' ');
          ADOQuery6.SQL.Add('where MGT_DEPT = :MGT_DEPT and MTR_FRCT_CLS = '''+CDSet1.FieldByName('MTR_FRCT_CLS_1').AsString+''' ');
          ADOQuery6.Parameters.ParamByName('MGT_DEPT').Value := combx_Dept.Text;
          ADOQuery6.ExecSQL;
        except
          on E: Exception do begin
             rollback_work(ADOQuery6);
             ShowMessage(E.Message);
             Exit;
           end;
        end;
      CDSet1.Edit;
      CDSet1.FieldByName('flag').Value := '';
      end;
      CDSet1.Next;
    end;
    commit_work(ADOQuery6);
    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0)
  end;

  CDSet1.Close;
  CDSet1.Parameters.ParamByName('I_MGT_DEPT').Value := combx_Dept.Text;
  CDSet1.Open;
//  add_type := false;
end;

procedure TGE8115S0.bbtDeleteClick(Sender: TObject);
begin
	if combx_Dept.Text = '' then
	  begin
      MessageDlg('관리부서를 선택하세요!!!', mtInformation, [mbOK],0);
      exit;
    end;

  if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
      try
        ADOQuery6.Close;
        ADOQuery6.SQL.Clear;
        ADOQuery6.SQL.Add('delete GESTMTST ');
        ADOQuery6.SQL.Add('where MGT_DEPT   = '''+combx_Dept.Text+'''');
        ADOQuery6.SQL.Add('AND MTR_FRCT_CLS = '''+CDSet1.FieldByName('MTR_FRCT_CLS').AsString+'''');
        ADOQuery6.ExecSQL;
      except
          MessageDlg('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK],0);
          exit;
      end;
      CDSet1.Close;
      CDSet1.Parameters.ParamByName('I_MGT_DEPT').Value := combx_Dept.Text;
      CDSet1.Open;
    end;
end;

procedure TGE8115S0.bbtNewClick(Sender: TObject);
begin
  CDSet1.Append;
  dbgd1.SelectedIndex := 0;
end;

procedure TGE8115S0.Dup_check;
var
   sMgtDept, sMtrfrctcls, MGT_DEPT ,MTR_FRCT_CLS : String;
begin
   sMgtDept    := combx_Dept.Text;
   sMtrfrctcls := CDSet1.FieldByName('MTR_FRCT_CLS').AsString;

    CDSet_Cloned.Clone(CDSet1);
   if  CDSet_Cloned.Locate('MGT_DEPT;MTR_FRCT_CLS',
                            VarArrayOf([sMgtDept,sMtrfrctcls]),[]) then  // true시 자료 존재
   begin
      ShowMessage('코드가 이미 존재합니다.!!');
      CDSet1.Edit;
      CDSet1.ClearFields;
      CDSet1.Delete;
      exit;
   end;
end;

procedure TGE8115S0.dbgd1TitleClick(Column: TColumn);
begin
//   CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE8115S0.spb1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0,GE8206S0);
  GE8206S0.ShowModal;
  combx_Dept.Text    := sDeptCd;
  stx_DeptNm.Caption := sDeptNm;
end;

// 조회버튼 클릭시
procedure TGE8115S0.bbtSearchClick(Sender: TObject);
begin
	if combx_Dept.Text = '' then
  begin
      MessageDlg('관리부서를 선택하세요!!!', mtInformation, [mbOK],0);
      exit;
  end;
  CDSet1.Close;
  CDSet1.Parameters.ParamByName('I_MGT_DEPT').Value := combx_Dept.Text;
  CDSet1.Open;
end;


procedure TGE8115S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then stx_DeptNm.Caption := GetDeptNm(combx_Dept.Text)
end;

procedure TGE8115S0.CDSet1BeforePost(DataSet: TDataSet);
begin
   CDSet1.FieldByName('MGT_DEPT').Value:= combx_Dept.Text;
end;

procedure TGE8115S0.combx_DeptClick(Sender: TObject);
begin
  stx_DeptNm.Caption := GetDeptNm(combx_Dept.Text);
end;

procedure TGE8115S0.combx_DeptChange(Sender: TObject);
begin
  CDS_Dept.Close;
  CDS_Dept.Parameters.ParamByName('var1').Value := combx_Dept.Text;
  CDS_Dept.Open;

  stx_DeptNm.Caption := CDS_Dept.Fields[0].AsString;

  CDSet1.Close;
  CDSet1.Parameters.ParamByName('I_MGT_DEPT').Value := combx_Dept.Text;
  CDSet1.Open;

end;

procedure TGE8115S0.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.Edit;
   CDSet1.FieldByName('MGT_DEPT').Value := combx_Dept.Text;
   CDSet1.FieldByName('Flag').Value := 'I' ;
end;

procedure TGE8115S0.CDSet1AfterEdit(DataSet: TDataSet);
begin
  with CDSet1 do
  begin
    if FieldByName('flag').Value <>  'I' then
       FieldByName('flag').Value := 'U' ;
  end;
end;

procedure TGE8115S0.dbgd1ColExit(Sender: TObject);
begin
  if dbgd1.SelectedIndex = 0 then
  begin
    if IsDup then exit;
//    PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_TAB,0);
  end;
end;

function TGE8115S0.IsDup : Boolean;
var
  var_MTR_FRCT_CLS, ACCT_CD : String;
begin
  Result := False;
  if CDSet1.State = dsBrowse then exit;
  if not(CDSet1.Active) then exit;
  if (CDSet1.Fields[0].Text = '') then exit;

  with CDSet1 do
  begin
    var_MTR_FRCT_CLS  := dbgd1.Fields[0].Text;
    CDSet_Cloned.Clone(CDSet1);
    if CDSet_Cloned.Locate('MTR_FRCT_CLS', var_MTR_FRCT_CLS,[]) then
    begin
      ShowMessage('코드가 이미 존재합니다.!!');
      Cancel;
      dbgd1.SelectedIndex := 0;
      Result := True;
      exit;
    end
    else Result := False;
  end;
end;

procedure TGE8115S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
   SendMessage(dbgd1.Handle, WM_KEYDOWN, VK_TAB,0);
end;

end.
