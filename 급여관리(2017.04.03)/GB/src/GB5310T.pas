unit GB5310T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGridEH, Spin, Mask,
  DBCtrls, Db, DBClient, ADODB;

type
  TGB5310S = class(TForm)
    bbt_Query: TBitBtn;
    DBGridEH1: TDBGridEH;
    Panel1: TPanel;
    DS1: TDataSource;
    bbt_Exit: TBitBtn;
    Label7: TLabel;
    rg_Jobtype: TRadioGroup;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    rg_Condition: TRadioGroup;
    Label1: TLabel;
    dtp_Adjmt_Dt: TDateTimePicker;
    GroupBox1: TGroupBox;
    spbt_SaveFile: TSpeedButton;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    Svdlg_File: TSaveDialog;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    Memo1: TMemo;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    gJobtype : String; {직종 판단용 변수}
    procedure CDDataSet_CDSet1_Open_procedure(s_YM,s_DT,gJobtype : String);
  public
    { Public declarations }
  end;

var
  GB5310S: TGB5310S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB5310S.FormShow(Sender: TObject);
begin
  {system time을 급여지급년월에 현재월과 전월을 보여주기 위한 작업임}
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     sped_Mon.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString);
     dtp_Adjmt_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB5310S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5310S := nil;
  Action := caFree;
end;

procedure TGB5310S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5310S.Close;
end;

procedure TGB5310S.bbt_QueryClick(Sender: TObject);
var
  s_YM : string;
  s_DT : String;
  s_Condition : String;
begin
  {직종판단함수 Call}
  gJobtype := JobType1Check(rg_JobType.ItemIndex);

  {비교할 급여지급년월 받아오기}
  s_YM := YmToYmm( sped_Year.Text, sped_Mon.Text );
  s_DT := DateToStr2( dtp_Adjmt_Dt.Date );

  CDDataSet_CDSet1_Open_procedure(s_YM,s_DT,gJobtype);

  if CDSet1.RecordCount < 1 then
  begin
    ShowMessage('해당 자료가 없습니다.');
  end;

end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT5310                                |
#|      Description     : 월별급여테이블과 연말정산테이블의 차이를 조회한다.  |
#|                              -GB5310T에서 필요함.                          |
#|      Relational Table: GBMOSALT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5310S.CDDataSet_CDSet1_Open_procedure(s_YM,s_DT,gJobtype : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          With CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT    /*개인번호*/   C.ID             ID,          ');
               Sql.Add('            /*성명*/       C.NM             NM,          ');
               Sql.Add('            /*주민번호*/   C.SSN            SSN,         ');
               Sql.Add('            /*직종*/       C.JOBTYPE_CD     JOBTYPE_CD,  ');
               Sql.Add('            /*직급*/       C.POSRK_CD       POSRK_CD,    ');
               Sql.Add('            /*호봉*/       C.NEW_PYSTEP     NEW_PYSTEP,  ');
               Sql.Add('            /*부서*/       C.COST_UNT_CD    COST_UNT_CD, ');
               Sql.Add('            /*입사일자*/   C.IN_HOSPI_DT    IN_HOSPI_DT, ');
               Sql.Add('            /*퇴직일자*/   C.RET_DT         RET_DT       ');
               Sql.Add('    FROM GBSALBCT C, (                                   ');
               if rg_Condition.ItemIndex = 0 then
               begin
                    Sql.Add('    SELECT ID FROM GBMOSALT    ');
                    Sql.Add('    WHERE PY_DT LIKE ' + '''' + Trim(s_YM) + '%'' ');
                    Sql.Add('      AND ID NOT IN (                         ');
                    Sql.Add('        SELECT ID FROM GBYRADJT    ');
                    Sql.Add('        WHERE ADJMT_DT = ' + '''' + Trim(s_DT) + ''' )');
               end
               else
               begin
                    Sql.Add('    SELECT B.ID FROM GBYRADJT B   ');
                    Sql.Add('    WHERE B.ADJMT_DT = ' + '''' + Trim(s_DT) + ''' ');
                    Sql.Add('    AND ID NOT IN (                       ');
                    Sql.Add('        SELECT A.ID FROM GBMOSALT A   ');
                    Sql.Add('        WHERE A.PY_DT LIKE ' + '''' + Trim(s_YM) + '%'') ');
               end;
               Sql.Add('         )  B                                            ');
               Sql.Add('   WHERE C.ID = B.ID                                     ');
               if Trim(gJobtype) <> '' then
               Sql.Add('     AND C.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''', C.JOBTYPE1_CD ) ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;


procedure TGB5310S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated 된 column은 정렬이 안된다.}
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB5310S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
  if not CDSet1.Active then
  begin
    MessageDlg('조회 후 저장할 수 있습니다.',mtWarning,[mbOK],0);
    Exit;
  end;

  Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
  Svdlg_File.Filter := 'Text files (*.txt)|*.txt';
  Svdlg_File.FilterIndex := 1;

  if Svdlg_File.Execute then
  begin
    if (pos('.txt', Svdlg_File.FileName ) > 0 ) or
       (pos('.TXT', Svdlg_File.FileName ) > 0 ) then
    begin
      s_FileName := Svdlg_File.FileName;
    end
    else
    begin
      s_FileName := Svdlg_File.FileName+'.txt';
    end;

    ed_SaveFile.Text := s_FileName ;

    Try
         GASPLHS := TGASPLHS.Create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 저장 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;

         AssignFile( outfile, s_FileName );
         rewrite(outfile);

         {DBGridEH1의 타이틀을 저장주기 위해}
         for i_col := 1 to DBGridEH1.Columns.Count do
         begin
           s_writeln := s_writeln +
                        DBGridEH1.Columns.Items[i_col-1].Title.Caption+ ';';
                             {각 title들의 구분자는 세미콜론이다.}
         end;
         writeln(outfile, s_writeln );

         {ClientDataSet의 첫번째 Row로 이동}
         CDSet1.First;
         for i_row := 1 to CDSet1.RecordCount  do
         begin
           s_writeln := ''; {행 내용의 초기화}
           for i_col := 1 to DBGridEH1.Columns.Count do
           begin
             s_writeln := s_writeln +
                          DBGridEH1.Fields[i_col-1].AsString + ';';
                             {각 field들의 구분자는 세미콜론이다.}
           end;
           writeln(outfile, s_writeln );
           {ClientDataSet의 Row를 증가}
           CDSet1.Next;
         end;
         CloseFile(outfile);
    Finally
          GASPLHS.Hide;
          GASPLHS.Free;
    end;

    {작업 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
    MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
    CDSet1.First;
  end;
end;

procedure TGB5310S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB5310S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

end.
