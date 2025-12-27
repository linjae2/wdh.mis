//------------------------------------------------------------------------------
// 프로그램명 : 업적고과자 선정(GA6050S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6050T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, Spin, Db,
  DBClient, DBGrids, DBCtrls, ADODB;

type
  TGA6050S = class(TForm)
    DSh: TDataSource;
    DBGrid2: TDBGrid;
    DSnm: TDataSource;
    Panel1: TPanel;
    Label1: TLabel;
    se_Year: TSpinEdit;
    rg_1: TRadioGroup;
    StatusBar1: TStatusBar;
    CDSeth: TADOQuery;
    CDSethYR: TStringField;
    CDSethHALF: TStringField;
    CDSethID: TStringField;
    CDSethNM: TStringField;
    CDSethJOBTYPE_CD: TStringField;
    CDSethPOSRK_CD: TStringField;
    CDSethJOB_CD: TStringField;
    CDSethDEPT_CD: TStringField;
    CDSethCOST_UNT_CD: TStringField;
    CDSethTYPE_CD: TStringField;
    CDSethEV_ID1: TStringField;
    CDSethNM1: TStringField;
    CDSethEV_ID2: TStringField;
    CDSethNM2: TStringField;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSethT_PT1: TBCDField;
    CDSethT_PT2: TBCDField;
    CDSethT_COM_PT: TBCDField;
    CDSethT_COM_PT2: TBCDField;
    CDSethT_PT: TBCDField;
    CDSethABCD1: TStringField;
    CDSethABCD2: TStringField;
    CDSethEDIT_DTE: TStringField;
    CDSethEDIT_ID: TStringField;
    CDSethLu_JOB_CD: TStringField;
    CDSethLu_TYPE_CD: TStringField;
    CDSethLu_DEPT_CD: TStringField;
    CDSethLu_JOBTYPE_CD: TStringField;
    CDSethLu_POSRK_CD: TStringField;
    bbt_search: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    Label12: TLabel;
    DBLCBox099: TDBLookupComboBox;
    cbb_DEPT: TComboBox;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DEPTExit(Sender: TObject);
    procedure cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
    procedure CDSethEV_ID1Change(Sender: TField);
    procedure CDSethEV_ID2Change(Sender: TField);
    procedure CDSethBeforePost(DataSet: TDataSet);
    procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    st_DeptCd : TStringList;
    rc : integer;
    iResult : String;
  end;

var
  GA6050S: TGA6050S;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils
    , GASPLHT;

{$R *.DFM}

procedure TGA6050S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6050S := nil;
   Action := caFree;
end;

procedure TGA6050S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6050S.FormShow(Sender: TObject);
begin
   st_DeptCd := TStringList.Create;

   GADMCOS.CDSet099.Active := False;
   GADMCOS.CDSet099.Active := True;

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

      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      se_Year.Value := GADMCOS.CDSet_Sysdate.FieldValues['SYS_Y'];
      GADMCOS.CDSet_Sysdate.Active := False;
   end;
end;

procedure TGA6050S.bbt_searchClick(Sender: TObject);
var
  sString : String;
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAEVHAIT6000					|
    //	Description	: 반기별업적고과사항테이블을 조회한다.(고과자선정)	|
    //	Relational Table: GAEVHAIT						|
    //------------------------------------------------------------------------------+
    CDSeth.SQL.Clear;
    sString := ' SELECT A.*, '
              +'     B.NM NM, C.NM	NM1, D.NM NM2 '
              +' FROM GAEVHAIT A, GAINSAMT B, GAINSAMT C, GAINSAMT D '
              +' WHERE A.ID   = B.ID '
              +' AND A.EV_ID1 = C.ID '
              +' AND A.EV_ID2 = D.ID '
              +' AND A.YR = ' + '''' + IntToStr(se_Year.Value) + ''' ';

    if (DBLCBox099.Text) <> '' then
      sString := sString  +' AND  GAEVHAIT.DEPT_CD	= ''' + DBLCBox099.KeyValue + ''' ';

    if rg_1.ItemIndex = 0 then
      sString := sString  +' AND A.HALF = ''0'' '
    else
      sString := sString  +' AND A.HALF = ''1'' ';

    CDSeth.SQL.Text := sString;
    CDSeth.Open;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6050S.bbt_saveClick(Sender: TObject);
begin
  if CDSeth.State in [DsInsert,DsEdit] then
  begin
    CDSeth.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA6050S.DBLCBox099Enter(Sender: TObject);
begin
  if (Trim(DBLCBox099.Text) <> '') then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;

end;

procedure TGA6050S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox099.KeyValue := '';
end;

procedure TGA6050S.cbb_DEPTExit(Sender: TObject);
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

procedure TGA6050S.cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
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


procedure TGA6050S.CDSethEV_ID1Change(Sender: TField);
begin
   Try
     with CDSetnm do
     begin
       Sql.Clear;
       Sql.Add(' SELECT * FROM GAINSAMT ');
       Sql.Add(' WHERE ID =:ID_IN ');
       CDSetnm.Parameters.ParamByName('ID_IN').Value := CDSeth.FieldByName('EV_ID1').Value;
       Open;
     end;

     if CDSetnm.IsEmpty then
     begin
       ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
       Exit;
     end;

     if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
     begin
       ShowMessage('퇴직처리된 사원입니다 !');
       Exit;
     end;

     //인사사항조회
     CDSeth.FieldByName('NM1').Value := CDSetnm.FieldByName('NM').Value;

   Finally
   end;
end;

procedure TGA6050S.CDSethEV_ID2Change(Sender: TField);
begin
  Try
    with CDSetnm do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAINSAMT ');
      Sql.Add(' WHERE ID =:ID_IN ');
      CDSetnm.Parameters.ParamByName('ID_IN').Value := CDSeth.FieldByName('EV_ID1').Value;
      Open;
    end;
    if CDSetnm.IsEmpty then
    begin
      ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
      Exit;
    end;

    if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
    begin
      ShowMessage('퇴직처리된 사원입니다 !');
      Exit;
    end;

    //인사사항조회
    CDSeth.FieldByName('NM2').Value := CDSetnm.FieldByName('NM').Value;

  Finally
  end;
end;

procedure TGA6050S.CDSethBeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSeth.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSeth.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSeth.State in [DSEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSeth,'GAEVHAIT')
    else if CDSeth.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSeth,'GAEVHAIT');

    if iResult <> 'OK' then CDSeth.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA6050S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid2.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA6050S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSeth.IsEmpty then    exit;

  CDSToExcel(CDSeth);
end;


procedure TGA6050S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
