//--------------------------------------------------------------------------------//
//  Form Id     : GE4606T1
//  Description : 불출일계부서관리
//  Remark      :
//  DATE        : 1999, 6, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4606T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
    DBCtrls,   variants,
  ADODB;

type
  TGE4606S1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbgd_Deliver: TDBGrid;
    DS_Deliver: TDataSource;
    bt_Delete: TBitBtn;
    bt_Save: TBitBtn;
    bt_append: TBitBtn;
    BitBtn5: TBitBtn;
    Panel3: TPanel;
    Label1: TLabel;
    Bbt_Search: TBitBtn;
    combx_MgtDept: TComboBox;
    Label2: TLabel;
    combx_Deliver: TComboBox;
    combx_Dept: TComboBox;
    SpeedButton1: TSpeedButton;
    CDSet_GetDeliver: TADOQuery;
    CDSet_Deliver: TADOQuery;
    CDSet_Cloned: TADOQuery;
    ADOQuery1: TADOQuery;
    CDSet_DeliverDELIVER: TStringField;
    CDSet_DeliverDEPT_CD: TStringField;
    CDSet_DeliverMGT_DEPT: TStringField;
    CDSet_DeliverLuDeptNm: TStringField;
    CDSet_DeliverLuMgtNm: TStringField;
    CDSet_DeliverStateFlg: TStringField;
    CDSet_Delivertest: TStringField;
    procedure BitBtn5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bt_SaveClick(Sender: TObject);
    procedure bt_DeleteClick(Sender: TObject);
    procedure bt_appendClick(Sender: TObject);
    procedure dbgd_DeliverTitleClick(Column: TColumn);
    procedure dbgd_DeliverColExit(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgd_DeliverKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure CDSet_DeliverNewRecord(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    { Private declarations }
    function IsCodeValid: Boolean;
    function IsDeptDup : Boolean;
    procedure GetDeliver;

  public
    { Public declarations }
  end;

var
  GE4606S1: TGE4606S1;

implementation

uses DBT1, DBT0, DBT3, GeFunc, GE8206T0;

{$R *.DFM}

procedure TGE4606S1.GetDeliver;
begin
   combx_Deliver.Items.Clear;
   with CDSet_GetDeliver do
   begin
     Close;
     with SQL do begin
     	Clear;
      ADD('	Select  Distinct                             ');
      ADD('	      		DELIVER,                     ');
      ADD('	      		'' DEPT_CD,                  ');
      ADD('	      		MGT_DEPT                     ');
      ADD('	from    GEDELIVR                             ');
      if Trim(combx_MgtDept.Text) <> '' then
	      ADD('	Where  MGT_DEPT = isnull('''+combx_MgtDept.Text+''', MGT_DEPT)                      ');
     end;
     Open;
     First;
     while not EOF do
     begin
       combx_Deliver.Items.Add(FieldByName('DELIVER').Value);
       Next;
     end;
   end;
end;

//사용자가 입력한 코드가 유효한지 여부를 체크하는 함수
function TGE4606S1.IsCodeValid: Boolean;
begin
  Result := False;

  if dbgd_Deliver.Fields[1].Text <> '' then
  begin
    if combx_Dept.Items.IndexOf(dbgd_Deliver.Fields[1].Text) = -1 then
    begin
      MessageDlg('존재하지 않는 부서코드입니다. 확인후 다시 입력하세요!!', mtWarning, [mbOK],0);
      SendMessage(dbgd_Deliver.handle, WM_KEYDOWN, VK_Right,1);
      PostMessage(dbgd_Deliver.Handle, WM_KeyDown, Vk_Left,0);
      exit;
    end;
  end;
  Result := True;
end;

function TGE4606S1.IsDeptDup : Boolean;
var
  sDept, sDeliver, DELIVER, DEPT_CD : String;
begin
  Result := False;
  if CDSet_Deliver.State = dsBrowse then exit;
  if not(CDSet_Deliver.Active) then exit;
  if (dbgd_Deliver.Fields[0].Text = '') then exit;

  with CDSet_Deliver do
  begin
    if RecordCount < 1 then Exit;
    sDeliver  := dbgd_Deliver.Fields[0].Text;
    sDept     := dbgd_Deliver.Fields[1].Text;
    CDSet_Cloned.Clone(CDSet_Deliver);
    if CDSet_Cloned.Locate('DELIVER, DEPT_CD', VarArrayOf([sDeliver,sDept]),[]) then
    begin
      ShowMessage('부서코드가 이미 존재합니다.!!');
      Cancel;
      dbgd_Deliver.SelectedIndex := 0;
      Result := True;
      exit;
    end
    else Result := False;
  end;
end;

procedure TGE4606S1.BitBtn5Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4606S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GE4606S1 := nil;
end;

procedure TGE4606S1.bt_SaveClick(Sender: TObject);
begin

	CDSet_Deliver.First;
  while not CDSet_Deliver.Eof do begin
  	if CDSet_Deliver.FieldByName('StateFlg').AsString = 'I' then begin
    	ADOQuery1.Close;
    	with ADOQuery1.SQL do begin
      	Clear;
        ADD('   Insert into GEDELIVR (         ');
        ADD('   			DELIVER,  ');
        ADD('   			DEPT_CD,  ');
        ADD('   			MGT_DEPT  ');
        ADD('   			)         ');
        ADD('   		Values(           ');
        ADD('   			rtrim('''+CDSet_Deliver.FieldByName('DELIVER').Value+'''), ');
        ADD('   			rtrim('''+CDSet_Deliver.FieldByName('DEPT_CD').Value+'''), ');
        ADD('   			rtrim('''+CDSet_Deliver.FieldByName('MGT_DEPT').Value+''')	');
        ADD('   		      )           ');
      end;
      ADOQuery1.ExecSQL;
    end else if CDSet_Deliver.FieldByName('StateFlg').AsString = 'E' then begin
    	ADOQuery1.Close;
    	with ADOQuery1.SQL do begin
        ADD('   Update GEDELIVR             ');
        ADD('    Set                        ');
        ADD('    	DELIVER  = rtrim('''+CDSet_Deliver.FieldByName('DELIVER').Value+'''), ');
        ADD('    	DEPT_CD  = rtrim('''+CDSet_Deliver.FieldByName('DEPT_CD').Value+'''), ');
        ADD('    	MGT_DEPT = rtrim('''+CDSet_Deliver.FieldByName('MGT_DEPT').Value+''') ');
        ADD('   Where   			');
        ADD('    	DELIVER  = '''+CDSet_Deliver.FieldByName('DELIVER_1').Value+'''    ');
        ADD('    And	DEPT_CD  = '''+CDSet_Deliver.FieldByName('DEPT_CD_1').Value+'''    ');
        ADD('    And	MGT_DEPT = '''+CDSet_Deliver.FieldByName('MGT_DEPT_1').Value+'''   ');
      end;
    end; // if end
      
	  CDSet_Deliver.Next;
  end;

{
  if CDSet_Deliver.State in [dsEdit, dsInsert] then CDSet_Deliver.Post;

   EP_Deliver.UpdateRPC.Params.ParamByName('I_MGT_DEPT').Value := CDSet_Deliver.FieldByName('MGT_DEPT').Value;
   EP_Deliver.UpdateRPC.Params.ParamByName('I_DELIVER').Value := CDSet_Deliver.FieldByName('DELIVER').Value;
   EP_Deliver.UpdateRPC.Params.ParamByName('I_DEPT_CD').Value := CDSet_Deliver.FieldByName('DEPT_CD').Value;

   if CDSet_Deliver.ApplyUpdates(0) = 0 then
   begin
    MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
    GetDeliver;
   end
   else
     MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK],0)
}
end;

procedure TGE4606S1.bt_DeleteClick(Sender: TObject);
begin
   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
   	ADOQuery1.Close;
    with ADOQuery1.SQL do begin
    	Clear;
      ADD('Delete GEDELIVR               ');
      ADD('   Where   			');
      ADD('    	DELIVER  = '''+CDSet_Deliver.FieldByName('DELIVER_1').Value+'''    ');
      ADD('    And	DEPT_CD  = '''+CDSet_Deliver.FieldByName('DEPT_CD_1').Value+'''    ');
      ADD('    And	MGT_DEPT = '''+CDSet_Deliver.FieldByName('MGT_DEPT_1').Value+'''   ');
    end;
    ADOQuery1.ExecSQL;
   end;
end;

procedure TGE4606S1.bt_appendClick(Sender: TObject);
begin
  CDSet_Deliver.Insert;
  CDSet_Deliver.Edit;  
//  CDSet_Deliver.FieldByName('StateFlg').Value := 'I';
//  CDSet_Deliver.FieldByName('MGT_DEPT').Value := combx_MgtDept.Text;
  dbgd_Deliver.SelectedIndex := 0;
end;

procedure TGE4606S1.dbgd_DeliverTitleClick(Column: TColumn);
begin
//   CDSet_Deliver.IndexFieldNames := Column.FieldName;
end;

procedure TGE4606S1.dbgd_DeliverColExit(Sender: TObject);
begin

  if dbgd_Deliver.SelectedIndex = 1 then
  begin
    if not(IsCodeValid) then exit;
  end;

end;

procedure TGE4606S1.Bbt_SearchClick(Sender: TObject);
var sAnd : String;
begin
   if combx_MgtDept.Text = '' then
   begin
     MessageDlg('관리부서를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;

   with CDSet_Deliver do
   begin
     Close;
     with SQL do begin
     	Clear;
      ADD('	Select                                       ');
      ADD('	      		DELIVER,                     ');
      ADD('	      		DEPT_CD,                     ');
      ADD('	      		MGT_DEPT,                     ');
      ADD('	          DELIVER  		DELIVER_1,                     ');
      ADD('	          DEPT_CD  		DEPT_CD_1,                     ');
      ADD('	          MGT_DEPT   	MGT_DEPT_1,                     ');
      ADD('	      		'' '' StateFlg                     ');
      ADD('	from    GEDELIVR                               ');
      ADD('	Where   DELIVER = isnull('''+combx_Deliver.Text+''', DELIVER)     ');
      ADD('	 And    MGT_DEPT = isnull('''+combx_MgtDept.Text+''', MGT_DEPT)  ');
     end;
//     EP_Deliver.SelectRPC.Params.ParamByName('I_MGT_DEPT').Value := combx_MgtDept.Text;
//     EP_Deliver.SelectRPC.Params.ParamByName('I_DELIVER').Value := combx_Deliver.Text;
     Open;
   end;
end;

procedure TGE4606S1.FormShow(Sender: TObject);
begin
   combx_MgtDept.Text := s_DeptCD;
end;

procedure TGE4606S1.dbgd_DeliverKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
   SendMessage(dbgd_Deliver.Handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE4606S1.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then  Bbt_SearchClick(Bbt_Search);
end;

procedure TGE4606S1.FormCreate(Sender: TObject);
begin
  { 관리부서 }
  with DM1.CDSet_MgtQry do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldByName('MGT_DEPT').Value);
      Next;
    end;
  end;

  {청구부서}
  with DM1.CDSet_Dept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_Dept.Items.Add(FieldByName('DEPT_CD').Value);
      Next;
    end;
  end;

end;

procedure TGE4606S1.combx_MgtDeptClick(Sender: TObject);
begin
  Bbt_SearchClick(Bbt_Search);
end;

procedure TGE4606S1.CDSet_DeliverNewRecord(DataSet: TDataSet);
begin
//   CDSet_Deliver.Insert;
//   CDSet_Deliver.Edit;
//   CDSet_Deliver.FieldByName('MGT_DEPT').Value := combx_MgtDept.Text;
//   CDSet_Deliver.FieldByName('DELIVER').Value  := combx_Deliver.Text;
end;


procedure TGE4606S1.FormActivate(Sender: TObject);
begin
   combx_Deliver.Items.Clear;
   with CDSet_GetDeliver do
   begin
     Close;
     with SQL do begin
     	Clear;
      ADD('	Select  Distinct                             ');
      ADD('	      		DELIVER,                     ');
      ADD('	      		'''' DEPT_CD,                  ');
      ADD('	      		MGT_DEPT                     ');
      ADD('	from    GEDELIVR                             ');
      if Trim(combx_MgtDept.Text) <> '' then
	      ADD('	Where  MGT_DEPT = '''+combx_MgtDept.Text+'''                      ');
     end;
     Open;
     First;
     while not EOF do
     begin
       combx_Deliver.Items.Add(FieldByName('DELIVER').Value);
       Next;
     end;
   end;
end;

procedure TGE4606S1.SpeedButton1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
  GE8206S0.ShowModal;
  GE8206S0.Free;
end;

end.
