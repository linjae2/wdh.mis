//------------------------------------------------------------------------------
// 프로그램명 : 기숙사관리(GA9700S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, ComCtrls, Mask, DBGrids,
  Db, DBClient, DBCtrls, Spin, ADODB;

type
  TGA9700S = class(TForm)
    dbgd_1: TDBGrid;
    DSnm: TDataSource;
    DS1: TDataSource;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label6: TLabel;
    Label18: TLabel;
    dbed_DEPT_CD: TDBEdit;
    dbed_NM: TDBEdit;
    dbed_ID: TDBEdit;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DS2: TDataSource;
    Label10: TLabel;
    se_Year: TSpinEdit;
    Label3: TLabel;
    se_Month: TSpinEdit;
    Label4: TLabel;
    CDSetnm: TADOQuery;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1RM_DTE: TStringField;
    CDSet1RM_MOC_CLS: TStringField;
    CDSet1RM_NO: TStringField;
    CDSet1RM_CLS: TStringField;
    CDSet1REM: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    CDSet2ID: TStringField;
    CDSet2RM_DTE: TStringField;
    CDSet2RM_MOC_CLS: TStringField;
    CDSet2RM_NO: TStringField;
    CDSet2RM_CLS: TStringField;
    CDSet2REM: TStringField;
    CDSet2Lu_COST_UNT_CD: TStringField;
    CDSet2Ca_BRTH: TStringField;
    CDSet2BRTH: TStringField;
    CDSet2BRTH_CLS: TStringField;
    CDSet2Ca_NO: TIntegerField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmLu_COST_UNT_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure dbgd_1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure combx_RM_CLSClick(Sender: TObject);
    procedure DTP1Change(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure dbed_IDChange(Sender: TObject);
    procedure dbed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9700S: TGA9700S;

implementation

uses
    GADMCOT,
    GA9700B,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA9700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9700S := nil;
   Action := caFree;
end;

procedure TGA9700S.bbt_closeClick(Sender: TObject);
begin
   GA9700S.Close;
   GA9700S.Free;
end;

procedure TGA9700S.FormCreate(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    CDSetnm.Close;
    CDSetnm.SQL.Clear;

    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''1'' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    with GADMCOS do
    begin
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      CDSet099.Active := False;
      CDSet099.Active := True;
      se_Year.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
      se_Month.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9700S.bbt_findClick(Sender: TObject);
var
  s_ID, sString, Year_Month : String;
begin
   try
     Screen.Cursor := crSqlWait;

     s_ID := Trim(dbed_ID.Text);

     CDSetnm.Close;
     CDSetnm.SQL.Clear;

     sString := ' SELECT * FROM GAINSAMT '
               +' WHERE ID = ''' + s_ID + ''' ';

     CDSetnm.SQL.Text := sString;
     CDSetnm.Open;

     if (CDSetnm.IsEmpty)  then
     begin
       ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
       dbed_ID.SelectAll;
       dbed_ID.SetFocus;
       Exit;
     end;

     if (CDSetnm.FieldByName('DEPT_CD').AsString <> 'NU') then
     begin
       Screen.Cursor := crDefault;
       ShowMessage('간호부직원이 아닙니다 !');
       dbed_ID.SelectAll;
       dbed_ID.SetFocus;
       Exit;
     end;

     if Length(se_Month.Text) = 1 then
       Year_Month := se_Year.Text + '0' + se_Month.Text
     else
       Year_Month := se_Year.Text + se_Month.Text;

     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GADORMIT9700					|
     //	Description	: 기숙사현황테이블을 조회한다.				|
     //	Relational Table: GADORMIT						|
     //-------------------------------------------------------------------------
     sString := '';
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' SELECT A.*, B.NM, B.DEPT_CD, B. COST_UNT_CD, '
               +'        B.BRTH, B.BRTH_CLS '
               +' FROM GADORMIT A, GAINSAMT B '
               +' WHERE A.ID =  B.ID '
               +' AND A.ID = ''' + s_ID + ''' ';


     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     dbgd_1.SelectedIndex := 0;
     dbgd_1.SetFocus;
     
   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA9700S.bbt_saveClick(Sender: TObject);
begin
  With CDSet1 do
  begin
    Post;
    ShowMessage('저장되었습니다 !');
  end;
end;

procedure TGA9700S.bbt_deleteClick(Sender: TObject);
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
    CDSet1.Delete;
    ShowMessage('삭제하였습니다 !');
  end;
end;

procedure TGA9700S.dbgd_1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
     Key := #0;
     with dbgd_1 do
     begin
       if (SelectedIndex = 0) then
       begin
         SelectedIndex := 3;
         Exit;
       end;

       if SelectedIndex = (FieldCount -1) then
         SelectedIndex := 0
       else
         SelectedIndex := SelectedIndex + 1;
     end;
   end;
end;

procedure TGA9700S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회가 않된 상태입니다 !');
    Exit;
  end;

  if CDSet1.Locate('ID', dbed_ID.Text, []) then
  begin

  end;

  CDSet1.Append;
  dbgd_1.SelectedIndex := 0;
  dbgd_1.SetFocus;
end;

procedure TGA9700S.combx_RM_CLSClick(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9700S.DTP1Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9700S.CDSet1IDChange(Sender: TField);
begin
{
  EPnm.SelectRPC.Params.ParamByName('iID').Value := CDSet1.FieldByName('ID').Value;
  //클라이언트 데이터셋을 초기화하기 위해 닫는다.
  CDSetnm.Active:= False;
  //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
  CDSetnm.Active:= True;
  //인사사항조회
  //CDSet1.FieldByName('ID').Value := CDSet1.FieldByName('INSAID').Value;
  CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;
  CDSet1.FieldByName('COST_UNT_CD').Value := CDSetnm.FieldByName('COST_UNT_CD').Value;

  if combx_RM_CLS.ItemIndex = 1 then
    CDSet1.FieldByName('RM_CLS').Value := '1인실'
  else if combx_RM_CLS.ItemIndex = 2 then
    CDSet1.FieldByName('RM_CLS').Value := '2인실';

  if CDSetnm.IsEmpty then
  begin
    ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
    CDSet1.Cancel;
    CDSet1.Append;

    dbgd_1.SelectedIndex := 0;
    dbgd_1.SetFocus;
    Exit;
  end;

  if (CDSetnm.FieldByName('DEPT_CD').AsString <> 'NU') then
  begin
    ShowMessage('간호부직원이 아닙니다 !');
    CDSet1.Cancel;
    CDSet1.Append;

    dbgd_1.SelectedIndex := 0;
    dbgd_1.SetFocus;
    Exit;
  end;

  if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
  begin
    ShowMessage('퇴직처리된 사원입니다 !');
    CDSet1.Cancel;
    CDSet1.Append;

    dbgd_1.SelectedIndex := 0;
    dbgd_1.SetFocus;
    Exit;
  end;
  }
end;

procedure TGA9700S.CDSet1NewRecord(DataSet: TDataSet);
begin
  if CDSetnm.Active = False then
  begin
    ShowMessage('개인번호를 조회하세요 !');
    CDSet1.Cancel;
    Exit;
  end;

  if CDSetnm.IsEmpty then
  begin
    ShowMessage('개인번호를 조회하세요 !');
    CDSet1.Cancel;
    Exit;
  end;

  DataSet.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
  DataSet.FieldByName('NM').AsString := CDSetnm.FieldByName('NM').AsString;
  DataSet.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
  DataSet.FieldByName('COST_UNT_CD').AsString := CDSetnm.FieldByName('COST_UNT_CD').AsString;
  DataSet.FieldByName('RM_DTE').AsString := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGA9700S.dbed_IDChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9700S.dbed_IDKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (length(dbed_ID.Text) > 0) then
  begin
     bbt_FindClick(Sender);
  end;
end;

procedure TGA9700S.bbt_PreviewClick(Sender: TObject);
var
  Year_Month, sString : String;
begin
   if (CDSet1.State in [dsEdit,dsInsert]) or (CDSet1.Modified) then
   begin
     ShowMessage('변경된 내용이 있습니다.'+#13+'먼저, 저장을 하세요 !');
     Exit;
   end;

  Try
    Screen.Cursor := crHourGlass;

    if Length(se_Month.Text) = 1 then
      Year_Month := se_Year.Text + '0' + se_Month.Text
    else
      Year_Month := se_Year.Text + se_Month.Text;
    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GADORMIT9700					|
    //	Description	: 기숙사현황테이블을 조회한다.				|
    //	Relational Table: GADORMIT						|
    //---------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT A.*, B.NM, B.DEPT_CD, B. COST_UNT_CD, '
              +'        B.BRTH, B.BRTH_CLS '
              +' FROM GADORMIT A, GAINSAMT B '
              +' WHERE A.ID =  B.ID '
              +' AND A.RM_DTE LIKE ''' + Year_Month + '%'' '
              +' ORDER BY A.RM_MOC_CLS, B.NM';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if CDSet2.IsEmpty then
    begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
    end;

    GA9700R := TGA9700R.create(Application);

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA9700R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9700R.QuickRep1.Print;

    GA9700R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9700S.CDSet2CalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('BRTH_CLS').AsString = '음' then
//    DataSet.FieldByName('Ca_BRTH').AsString := InsertBar(DataSet.FieldByName('BRTH').AsString)+' (음)'
  else
//    DataSet.FieldByName('Ca_BRTH').AsString := InsertBar(DataSet.FieldByName('BRTH').AsString);

  DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;    
end;

procedure TGA9700S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GADORMIT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GADORMIT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9700S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GADORMIT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;



end.
