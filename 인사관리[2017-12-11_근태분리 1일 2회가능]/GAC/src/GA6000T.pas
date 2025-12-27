//------------------------------------------------------------------------------
// 프로그램명 : 능력고과자 선정(GA6000S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, Spin, Db,
  DBClient,  DBGrids, DBCtrls, Variants, ADODB;


type
  TGA6000S = class(TForm)
    DSy: TDataSource;
    DBGrid1: TDBGrid;
    DSnm: TDataSource;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSety: TADOQuery;
    CDSetyNM: TStringField;
    CDSetyNM1: TStringField;
    CDSetyNM2: TStringField;
    CDSetyYR: TStringField;
    CDSetyID: TStringField;
    CDSetyJOBTYPE_CD: TStringField;
    CDSetyPOSRK_CD: TStringField;
    CDSetyJOB_CD: TStringField;
    CDSetyDEPT_CD: TStringField;
    CDSetyCOST_UNT_CD: TStringField;
    CDSetyTYPE_CD: TStringField;
    CDSetyEV_ID1: TStringField;
    CDSetyEV_ID2: TStringField;
    CDSetyT_PT1: TBCDField;
    CDSetyT_PT2: TBCDField;
    CDSetyT_PT: TBCDField;
    CDSetyABCD1: TStringField;
    CDSetyABCD2: TStringField;
    CDSetyT_UP_PT: TBCDField;
    CDSetyEDIT_DTE: TStringField;
    CDSetyEDIT_ID: TStringField;
    CDSetyLu_JOB_CD: TStringField;
    CDSetyLu_TYPE_CD: TStringField;
    CDSetyLu_DEPT_CD: TStringField;
    CDSetyLu_JOBTYPE_CD: TStringField;
    CDSetyLu_POSRK_CD: TStringField;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    se_Year: TSpinEdit;
    Label1: TLabel;
    Label12: TLabel;
    DBLCBox099: TDBLookupComboBox;
    Label17: TLabel;
    DBLCBox005: TDBLookupComboBox;
    Label19: TLabel;
    DBLCBox007: TDBLookupComboBox;
    cbb_DEPT: TComboBox;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DEPTExit(Sender: TObject);
    procedure cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox007KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSetyEV_ID1Change(Sender: TField);
    procedure CDSetyEV_ID2Change(Sender: TField);
    procedure CDSetyBeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSetnm_Open(s_id : Variant);
  public
    { Public declarations }
    st_DeptCd : TStringList;
  end;

var
  GA6000S: TGA6000S;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils
    , GASPLHT;

{$R *.DFM}

procedure TGA6000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6000S := nil;
   Action := caFree;
end;

procedure TGA6000S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6000S.FormShow(Sender: TObject);
begin
   st_DeptCd := TStringList.Create;

   if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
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

   cbb_Dept.ItemIndex := 0;

   with GADMCOS do
   begin
     CDSet005.Active := False;
     CDSet005.Active := True;
     CDSet007.Active := False;
     CDSet007.Active := True;
     CDSet009.Active := False;
     CDSet009.Active := True;
     CDSet048.Active := False;
     CDSet048.Active := True;
     CDSet055.Active := False;
     CDSet055.Active := True;
     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;
     se_Year.Value := CDSet_Sysdate.FieldValues['SYS_Y'];
   end;

   DBLCBox099Enter(NIL);
end;

procedure TGA6000S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAEVYRIT6000					|
    //	Description	: 년도별능력고과사항테이블을 조회한다.(고과자선정)	|
    //	Relational Table: GAEVYRIT						|
    //------------------------------------------------------------------------------+
    CDSety.SQL.Clear;
    sString := ' SELECT  D.*, A.NM NM, B.NM NM1, C.NM NM2 '
              +' FROM GAEVYRIT D, GAINSAMT A, GAINSAMT B, GAINSAMT C '
              +' WHERE D.ID = A.ID    '
              +' AND  D.EV_ID1 = B.ID '
              +' AND  D.EV_ID2 = C.ID '
              +' AND  D.YR = ''' + se_Year.Text + ''' ';

    if Trim(DBLCBox099.Text) <> '' then
      sString := sString + ' AND D.DEPT_CD	= ''' + DBLCBox099.KeyValue + ''' ';
{
    if Trim(DBLCBox005.Text) <> '' then
      sString := sString + ' AND D.JOBTYPE_CD	= ''' + DBLCBox005.KeyValue + ''' ';

    if Trim(DBLCBox007.Text) <> '' then
      sString := sString + ' AND D.POSRK_CD	= ''' + DBLCBox007.KeyValue + ''' ';
}
    sString := sString + ' ORDER BY D.ID';
    CDSety.SQL.Text := sString;
    Memo1.Text := '';
    Memo1.Text := CDSety.SQL.Text;
    CDSety.Open;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6000S.bbt_saveClick(Sender: TObject);
begin
  if CDSety.State in [DsInsert,DsEdit] then
  begin
    CDSety.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA6000S.DBLCBox099Enter(Sender: TObject);
begin
  if Trim(DBLCBox099.Text) <> '' then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA6000S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA6000S.cbb_DEPTExit(Sender: TObject);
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

procedure TGA6000S.cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA6000S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA6000S.DBLCBox007KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox007.KeyValue := '';
end;

procedure TGA6000S.CDSetyEV_ID1Change(Sender: TField);
begin
     CDDataSet_CDSetnm_Open(CDSety.FieldByName('EV_ID1').Value);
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
     CDSety.FieldByName('NM1').Value := CDSetnm.FieldByName('NM').Value;
end;


procedure TGA6000S.CDDataSet_CDSetnm_Open(s_id : Variant);
begin
  Try
    Screen.Cursor := crHourGlass;

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAINSAMTNM					|
    //	Description	: 직원테이블을 조회한다.				|
    //	Relational Table: GAINSAMT						|
    //------------------------------------------------------------------------------+
    with CDSetnm do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAINSAMT ');
      Sql.Add(' WHERE ID = :IN_ID ');
      CDSetnm.Parameters.ParamByName('IN_ID').Value := Trim(s_id);
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA6000S.CDSetyEV_ID2Change(Sender: TField);
begin
  CDDataSet_CDSetnm_Open(CDSety.FieldByName('EV_ID2').Value);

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
  CDSety.FieldByName('NM2').Value := CDSetnm.FieldByName('NM').Value;
end;

procedure TGA6000S.CDSetyBeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSety.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSety.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSety.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSety,'GAEVYRIT')
    else if CDSety.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSety,'GAEVYRIT');

    if iResult <> 'OK' then CDSety.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA6000S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA6000S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSety.IsEmpty then     exit;

  CDSToExcel(CDSety);
end;


procedure TGA6000S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
