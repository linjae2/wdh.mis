unit GB5202T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, StdCtrls, Buttons, Db, DBClient, ComCtrls,ExtCtrls, Spin, ADODB;

type
  TGB5202S = class(TForm)
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    bbt_Query: TBitBtn;
    rg_GB: TRadioGroup;
    pn_ID: TPanel;
    Label85: TLabel;
    ed_ID: TEdit;
    pn_NM: TPanel;
    Label1: TLabel;
    ed_NM: TEdit;
    Label2: TLabel;
    sped_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_OK: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_CloseClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_OKClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure rg_GBClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    nYear : SmallInt;
    procedure CDDataSet_CDSet1_Open_Procedure(YEAR,NM,ID : String);
  public
    { Public declarations }
  end;

var
  GB5202S: TGB5202S;

implementation

uses mUtils, GBDMT, GB5200T, GASPLHT;

{$R *.DFM}

procedure TGB5202S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  nYear := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5202S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5202S := nil;
  Action := caFree;
end;

procedure TGB5202S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Escape Then
    bbt_CloseClick(Sender);
end;

procedure TGB5202S.bbt_QueryClick(Sender: TObject);
begin
  // 개인번호 조회
  if rg_GB.ItemIndex = 0 Then
  begin
    if Length(ed_ID.Text) <> 5 Then
    begin
      ShowMessage('개인번호를 제대로 입력하십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
    end;
    CDDataSet_CDSet1_Open_Procedure('','',ed_ID.Text);
  end
  // 성명조회
  else if rg_GB.ItemIndex = 1 Then
  begin
    if Length(ed_NM.Text) = 0 Then
    begin
      ShowMessage('성명을 입력하십시요!');
      ed_NM.SelectAll;
      ed_NM.SetFocus;
      exit;
    end;

    CDDataSet_CDSet1_Open_Procedure(sped_Year.Text,ed_NM.Text,'');
  end;


  if CDSet1.RecordCount < 1 Then
  begin
    ShowMessage('자료가 없습니다!');
    CDSet1.Active := False;
  end;
end;


procedure TGB5202S.bbt_OKClick(Sender: TObject);
begin
  GB5200S.ed_ID.Text      := CDSet1ID.AsString;
  GB5200S.dtp_DT.DateTime := StrToDate(InsertBar(CDSet1ADJMT_DT.AsString));
  GB5200S.bbt_QueryClick(Sender);
  Close;
end;

procedure TGB5202S.bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGB5202S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB5202S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_OKClick(Sender);
end;

procedure TGB5202S.DBGrid1TitleClick(Column: TColumn);
begin
  if Not Column.Field.Lookup Then
    CDSet1.IndexName := Column.Field.FieldName
  else
    ShowMessage('이 컬럼은 정렬이 되지 않습니다!');
end;

procedure TGB5202S.rg_GBClick(Sender: TObject);
begin
  if rg_GB.ItemIndex = 0 Then
  begin
    pn_NM.Visible := False;
    pn_ID.Visible := True;
    ed_ID.Text := '';
    ed_ID.SetFocus;
  end
  else if rg_GB.ItemIndex = 1 Then
  begin
    pn_ID.Visible := False;
    pn_NM.Visible := True;
    ed_NM.Text := '';
    ed_NM.SetFocus;
    sped_Year.Value := nYear;
  end;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5202                                |
#|      Description     : 년말정산테이블을 조회한다.                          |
#|      AUTHOR          : 김대현                                              |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5202S.CDDataSet_CDSet1_Open_Procedure(YEAR,NM,ID : String);
begin
  Try
    GASPLHS := TGASPLHS.Create(Application);
    GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;

    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT   /*개인번호*/    ID,         ');
      Sql.Add('           /*정산일자*/    ADJMT_DT,   ');
      Sql.Add('           /*직종코드*/    JOBTYPE_CD, ');
      Sql.Add('           /*성명*/        NM          ');
      Sql.Add('   FROM GBYRADJT                       ');
      Sql.Add('  WHERE 1       =          1         ');
      if Trim(YEAR) <> '' then
      Sql.Add('    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(YEAR) + ''',ADJMT_DT)||''%''  ');
      if Trim(NM) <> '' then
      Sql.Add('    AND NM LIKE ''%''||ISNULL(' + '''' + Trim(NM) + ''',NM)||''%''   ');
      if Trim(ID) <> '' then
      Sql.Add('    AND ID = ISNULL(' + '''' + Trim(ID) + ''',ID)                ');
      Sql.Add('  ORDER BY ADJMT_DT, CASE ' + '''' + Trim(ID) + ''' WHEN '''' THEN NM ELSE ID END  ');
      Open;
    end;
  Finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;
end;

end.
