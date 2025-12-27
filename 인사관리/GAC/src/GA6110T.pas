//------------------------------------------------------------------------------
// 프로그램명 : 능력고과등급확정(GA6110S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6110T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Spin, Grids, DBGrids, Buttons, ExtCtrls, DBGridEH,
  ComCtrls, DBCtrls, Db, DBClient, ADODB;

type
  TGA6110S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Label1: TLabel;
    Label12: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cbb_DEPT: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    se_Year: TSpinEdit;
    DBLCBox055: TDBLookupComboBox;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox007: TDBLookupComboBox;
    CDSet1: TADOQuery;
    CDSet1ABCD1: TStringField;
    CDSet1ABCD2: TStringField;
    CDSet1YR: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1TYPE_CD: TStringField;
    CDSet1EV_ID1: TStringField;
    CDSet1EV_ID2: TStringField;
    CDSet1T_PT1: TBCDField;
    CDSet1T_PT2: TBCDField;
    CDSet1T_UP_PT: TBCDField;
    CDSet1T_PT: TBCDField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_TYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DEPTExit(Sender: TObject);
    procedure cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    st_DeptCd : TStringList;
    rc : integer;
  end;

var
  GA6110S: TGA6110S;

implementation

uses
    GADMCOT,
    mUtils ,
    GASPLHT;


{$R *.DFM}

procedure TGA6110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6110S := nil;
   Action := caFree;
end;

procedure TGA6110S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6110S.FormShow(Sender: TObject);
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

     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;

     se_Year.Value := CDSet_Sysdate.FieldValues['SYS_Y'];
     CDSet_Sysdate.Active := False;
   end; 
end;

procedure TGA6110S.DBLCBox099Enter(Sender: TObject);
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

procedure TGA6110S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA6110S.cbb_DEPTExit(Sender: TObject);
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

procedure TGA6110S.cbb_DEPTKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA6110S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GAEVYRIT6100					|
  //	Description	: 년도별능력고과자를 조회한다.(평가등급)		|
  //	Relational Table: GAEVYRIT						|
  //------------------------------------------------------------------------------+
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    with CDSet1 do
    begin
      Close;
      Sql.Clear;
      sString := ' SELECT '
              +'      ISNULL(GAEVYRIT.T_PT1,0)  T_PT1,        '
              +'  		ISNULL(GAEVYRIT.T_PT2,0)  	T_PT2,      '
              +'  		ISNULL(GAEVYRIT.T_UP_PT,0)    T_UP_PT,  '
              +'  		ISNULL(GAEVYRIT.T_PT,0)       T_PT,     '
              +'  		GAEVYRIT.ABCD1   	          ABCD1,      '
              +'  		GAEVYRIT.ABCD2   	          ABCD2,      '
              +'  		GAEVYRIT.YR                   YR,       '
              +'  		GAEVYRIT.ID                   ID,       '
              +'  		GAINSAMT.NM    		     NM,         '
              +'  		GAEVYRIT.JOBTYPE_CD           JOBTYPE_CD, '
              +'  		GAEVYRIT.POSRK_CD             POSRK_CD,   '
              +'  		GAEVYRIT.JOB_CD               JOB_CD,     '
              +'  		GAEVYRIT.DEPT_CD              DEPT_CD,    '
              +'  		GAEVYRIT.COST_UNT_CD          COST_UNT_CD,'
              +'  		GAEVYRIT.TYPE_CD              TYPE_CD,    '
              +'  		GAEVYRIT.EV_ID1               EV_ID1,     '
              +'  		GAEVYRIT.EV_ID2               EV_ID2      '
              +'  FROM GAEVYRIT, GAINSAMT                            '
              +'  WHERE GAEVYRIT.ID = GAINSAMT.ID                    '
              +'  AND GAEVYRIT.YR = ' + '''' + IntToStr(se_Year.Value) + ''' ';
      if Trim(DBLCBox055.Text) <> '' then
        sString := sString + ' AND GAEVYRIT.TYPE_CD    = ''' + DBLCBox055.KeyValue + ''' ';
      if Trim(DBLCBox099.Text) <> '' then
        sString := sString + ' AND GAEVYRIT.DEPT_CD    = ''' + DBLCBox099.KeyValue + ''' ';
      if Trim(DBLCBox005.Text) <> '' then
        sString := sString + ' AND GAEVYRIT.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
      if Trim(DBLCBox007.Text) <> '' then
        sString := sString + ' AND GAEVYRIT.POSRK_CD   = ''' + DBLCBox007.KeyValue + ''' ';

      SQL.Text := sString;
      Open;
    end;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6110S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.State in [DsInsert,DsEdit] then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA6110S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);
end;



procedure TGA6110S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
