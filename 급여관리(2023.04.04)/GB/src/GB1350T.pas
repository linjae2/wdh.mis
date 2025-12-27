unit GB1350T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin, Mask,Variants,
  DBCtrls, Db, ADODB;

type
  TGB1350S = class(TForm)
    Panel1: TPanel;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    bbt_Exit: TBitBtn;
    rg_Act_Cls: TRadioGroup;
    gbx_Ret_Mass: TGroupBox;
    Label3: TLabel;
    dtp_Ret_Dt: TDateTimePicker;
    bbt_Act_Ret: TBitBtn;
    gbx_Pro_Mass: TGroupBox;
    bbt_Act_Pro: TBitBtn;
    bbt_Query: TBitBtn;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    lbx_Error: TListBox;
    Svdlg_File: TSaveDialog;
    bbt_Delete: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    Memo1: TMemo;
    Exec_Query: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure bbt_Act_RetClick(Sender: TObject);
    procedure rg_Act_ClsClick(Sender: TObject);
    procedure bbt_Act_ProClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    gJobtype : String;
    procedure DataSelect_Procesure2;
    procedure DataSelect_Procesure1;
  public
    { Public declarations }
  end;

var
  GB1350S: TGB1350S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB1350S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1350S := nil;
  Action := caFree;
end;

procedure TGB1350S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1350S.Close;
end;

procedure TGB1350S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Ret_Dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB1350S.rg_Act_ClsClick(Sender: TObject);
begin
  lbx_Error.Clear;

  if rg_Act_Cls.ItemIndex = 0 then
  begin
    gbx_Ret_Mass.Visible := True;
    gbx_Pro_Mass.Visible := False;
  end
  else if rg_Act_Cls.ItemIndex = 1 then
  begin
    gbx_Ret_Mass.Visible := False;
    gbx_Pro_Mass.Visible := True;
  end;

  CDSet1.Active := False ;
end;

procedure TGB1350S.bbt_QueryClick(Sender: TObject);
var
  s_Dt : String;
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          if CDSet1.Active then
          CDSet1.Active := False;
          if rg_Act_Cls.ItemIndex = 0 then {조회조건을 일괄퇴직 선택시}
               DataSelect_Procesure1
          else if rg_Act_Cls.ItemIndex = 1 then  {일괄승급을 선택시}
               DataSelect_Procesure2;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('해당 자료가 없습니다');
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

//#+------------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCT1350_1                                |
//#|      Description     : 일괄퇴직 대상자를 조회한다.                           |
//#|      Relational Table: GBSALBCT                                              |
//#+------------------------------------------------------------------------------+
procedure TGB1350S.DataSelect_Procesure1;
begin
     with CDSet1 do
     begin
          memo1.Text := '';
          Sql.Clear;
          Sql.Add('  SELECT                                        ');
          Sql.Add('            K.ID                ID         ,    ');
          Sql.Add('            K.NM                NM         ,    ');
          Sql.Add('            K.COST_UNT_CD       COST_UNT_CD,    ');
          Sql.Add('            K.IN_HOSPI_DT       IN_HOSPI_DT,    ');
          Sql.Add('            K.JOBTYPE_CD        JOBTYPE_CD ,    ');
          Sql.Add('            K.POSRK_CD          POSRK_CD   ,    ');
          Sql.Add('            K.NEW_PYSTEP        NEW_PYSTEP      ');
          Sql.Add('    FROM  (                                     ');
          Sql.Add('              SELECT  A.ID                ID         ,   ');
          Sql.Add('                      A.NM                NM         ,   ');
          Sql.Add('                      A.COST_UNT_CD       COST_UNT_CD,   ');
          Sql.Add('                      A.IN_HOSPI_DT       IN_HOSPI_DT,   ');
          Sql.Add('                      A.JOBTYPE_CD        JOBTYPE_CD ,   ');
          Sql.Add('                      A.POSRK_CD          POSRK_CD   ,   ');
          Sql.Add('                      A.NEW_PYSTEP        NEW_PYSTEP     ');
          Sql.Add('                FROM GBSALBCT A                          ');
          Sql.Add('               WHERE ( ( A.RET_DT IS NULL ) OR  ( A.IN_HOSPI_DT < CONVERT(CHAR(8),GETDATE(),112)) ');
          Sql.Add('                                            AND ( A.RET_DT > CONVERT(CHAR(8),GETDATE(),112) ) )   ');
          Sql.Add('                 AND A.IN_HOSPI_DT = CONVERT(CHAR(4),GETDATE(),112)||''0301''  ');///* 입사일자가 3월1일인 사람들만 */
          Sql.Add('                 AND A.POSRK_CD IN ( ''15'',''25'' )      ');  //* 전임의  /* 인턴  */
          Sql.Add('              UNION                                                 ');
          Sql.Add('              SELECT  A.ID                ID         ,              ');
          Sql.Add('                      A.NM                NM         ,              ');
          Sql.Add('                      A.COST_UNT_CD       COST_UNT_CD,              ');
          Sql.Add('                      A.IN_HOSPI_DT       IN_HOSPI_DT,              ');
          Sql.Add('                      A.JOBTYPE_CD        JOBTYPE_CD ,              ');
          Sql.Add('                      A.POSRK_CD          POSRK_CD   ,              ');
          Sql.Add('                      A.NEW_PYSTEP        NEW_PYSTEP                ');
          Sql.Add('                FROM GBSALBCT A                                     ');
          Sql.Add('               WHERE ( ( A.RET_DT IS NULL ) OR  ( A.IN_HOSPI_DT < CONVERT(CHAR(8),GETDATE(),112)) ');
          Sql.Add('                                            AND ( A.RET_DT > CONVERT(CHAR(8),GETDATE(),112) ) )  ');
          Sql.Add('                 AND A.POSRK_CD IN ( ''21'', ''26'')     ');  ///* 레지던트4년  /* 레지던트4년(군)*/
          Sql.Add('              UNION                                          ');
          Sql.Add('              SELECT  A.ID                ID         ,       ');
          Sql.Add('                      A.NM                NM         ,       ');
          Sql.Add('                      A.COST_UNT_CD       COST_UNT_CD,       ');
          Sql.Add('                      A.IN_HOSPI_DT       IN_HOSPI_DT,       ');
          Sql.Add('                      A.JOBTYPE_CD        JOBTYPE_CD ,       ');
          Sql.Add('                      A.POSRK_CD          POSRK_CD   ,       ');
          Sql.Add('                      A.NEW_PYSTEP        NEW_PYSTEP         ');
          Sql.Add('                FROM GBSALBCT A                              ');
          Sql.Add('               WHERE ( ( A.RET_DT IS NULL ) OR ( A.IN_HOSPI_DT < CONVERT(CHAR(8),GETDATE(),112)) ');
          Sql.Add('                                            AND( A.RET_DT > CONVERT(CHAR(8),GETDATE(),112) ) )  ');
          Sql.Add('                 AND  A.POSRK_CD IN ( ''22'',''27'' )        ');
          Sql.Add('                 AND  A.COST_UNT_CD IN ( ''FM'',''OMFS'' )   ');
          Sql.Add('              UNION                                          ');
          Sql.Add('              SELECT  A.ID                ID         ,       ');
          Sql.Add('                      A.NM                NM         ,       ');
          Sql.Add('                      A.COST_UNT_CD       COST_UNT_CD,       ');
          Sql.Add('                      A.IN_HOSPI_DT       IN_HOSPI_DT,       ');
          Sql.Add('                      A.JOBTYPE_CD        JOBTYPE_CD ,       ');
          Sql.Add('                      A.POSRK_CD          POSRK_CD   ,       ');
          Sql.Add('                      A.NEW_PYSTEP        NEW_PYSTEP         ');
          Sql.Add('                FROM GBSALBCT A                              ');
          Sql.Add('               WHERE ( ( A.RET_DT IS NULL ) OR  ( A.IN_HOSPI_DT < CONVERT(CHAR(8),GETDATE(),112)) ');
          Sql.Add('                                            AND ( A.RET_DT > CONVERT(CHAR(8),GETDATE(),112) ) )  ');
          Sql.Add('                 AND A.JOBTYPE_CD IN ( ''16'',''96'')        ');
          Sql.Add('                 AND A.POSRK_CD IN (''23'',''28'')           ');
          Sql.Add('                 AND A.COST_UNT_CD <> ''OMFS''               ');
          Sql.Add('          ) K                                                ');
          memo1.Text := Sql.Text;
          Open;
     end;
end;


//#+------------------------------------------------------------------------------+
//#|      RPC Name        :                                   |
//#|      Description     : 연차정기승급대상자를 조회한다.                        |
//#|      Relational Table: GBSALBCT                                              |
//#+------------------------------------------------------------------------------+
procedure TGB1350S.DataSelect_Procesure2;
begin
     with CDSet1 do
     begin
          memo1.Text := '';
          Sql.Clear;
          Sql.Add('   SELECT                                             ');
          Sql.Add('           A.ID                ID         ,           ');
          Sql.Add('           A.NM                NM         ,           ');
          Sql.Add('           A.COST_UNT_CD       COST_UNT_CD,           ');
          Sql.Add('           A.IN_HOSPI_DT       IN_HOSPI_DT,           ');
          Sql.Add('           A.JOBTYPE_CD        JOBTYPE_CD ,           ');
          Sql.Add('           A.POSRK_CD          POSRK_CD   ,           ');
          Sql.Add('           A.NEW_PYSTEP        NEW_PYSTEP             ');
          Sql.Add('     FROM GBSALBCT A, GAINSAMT B                      ');
          Sql.Add('    WHERE ( ( A.RET_DT IS NULL ) OR ( A.IN_HOSPI_DT < CONVERT(CHAR(8),GETDATE(),112)  ');
          Sql.Add('                                 AND  A.RET_DT > CONVERT(CHAR(8),GETDATE(),112) ) )   ');
          Sql.Add('      AND ( LTRIM(RTRIM(A.JOBTYPE_CD)) IN (''15'') AND LTRIM(RTRIM(A.POSRK_CD)) IN (''24'',''23'',''22'')  ');
          Sql.Add('         OR LTRIM(RTRIM(A.JOBTYPE_CD)) IN (''95'') AND LTRIM(RTRIM(A.POSRK_CD)) IN (''29'',''28'',''27'')  ');
          Sql.Add('         OR LTRIM(RTRIM(A.JOBTYPE_CD)) IN (''16'') AND LTRIM(RTRIM(A.POSRK_CD)) IN (''24'',''23'')         ');
          Sql.Add('         OR LTRIM(RTRIM(A.JOBTYPE_CD)) IN (''96'') AND LTRIM(RTRIM(A.POSRK_CD)) IN (''29'',''28'') )       ');
          Sql.Add('      AND B.ID = A.ID                                                                                      ');
          Sql.Add('      AND ISNULL(LTRIM(RTRIM(B.ENTR_CLS_CD)),''NIL'') NOT IN (''40'',''41'',''42'',''28'',''29'', ');
          Sql.Add('                                                         ''30'',''31'',''32'',''33'',''48'',      ');
          Sql.Add('                                                         ''34'',''35'',''38'',''39'',''44'',      ');
          Sql.Add('                                                         ''45'',''61'',''62'')                    ');
          memo1.Text := Sql.Text;
          Open;
     end;
end;

procedure TGB1350S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecNo > 0 then
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
  else
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB1350S.DBGridEH1TitleClick(Column: TColumnEH);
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

procedure TGB1350S.bbt_Act_RetClick(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  iact_dt, iid_wk : String;
  Cnt,i,j : Integer;
  slText : TStringList;
begin
     if not CDSet1.Active then
     begin
          MessageDlg( '먼저 조회를 실시한 후 작업할 수 있습니다.',
                 mtWarning, [mbOK],0);
          Exit;
     end;
     if CDSet1.RecordCount <= 0 then
     begin
          MessageDlg( '변경할 자료가 존재하지 않습니다.',
                      mtWarning, [mbOK],0);
          Exit;
     end;
     if MessageDlg( '조회한 전공의들의 일괄퇴직 작업을'+#13+
                    '정말로 실시 하시겠습니까?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '일괄퇴직작업 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          iact_dt      := DateToStr2( dtp_Ret_Dt.Date ) ;
          iid_wk       := s_UserId;   //작업자 개인번호

          /// 저장화일 지정하기 ///
          Svdlg_File.Execute;
          ed_SaveFile.Text := ( Svdlg_File.FileName );

          GB1350S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

          {만약 저장할 화일명을 선택하지 않았다면}
          if Length(ed_SaveFile.Text) = 0 then
          begin
               ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                          '전공의 일괄퇴직 작업을 취소합니다.');
               Exit;
          end;

          Cnt := 0;

          if not CDSet1.IsEmpty then
          begin
               CDSet1.First;
               while not CDSet1.EOF do
               begin
                    Try
                         with Exec_Query do
                         begin
                              Sql.Clear;
                              Sql.Add('   UPDATE GBSALBCT           ');
                              Sql.Add('   SET   RET_DT    =  ' + '''' + Trim(iact_dt) + ''' ,  ');
                              Sql.Add('         EDIT_DT   =  CONVERT(CHAR(8),GETDATE(),112), ');
                              Sql.Add('         EDIT_ID   =  ' + '''' + Trim(s_UserId) + '''    ');
                              Sql.Add('   WHERE ID = ' + '''' + Trim(CDSet1ID.Text) + '''   ');
                              ExecSql;
                         end;
                    Except
                         on E: Exception  do
                         begin
                              lbx_Error.Items.Add(CDSet1ID.Text);
                         end;
                    end;
                    Inc(Cnt);
                    CDSet1.Next;
               end;
          end;

          if Cnt < 1 then
          begin
               MessageDlg('작업할 자료가 없습니다.'+#13+
                         '확인하십시요.',mtInformation,[mbOK],0);
               Exit;
          end;
          slText :=  TStringList.Create;
          slText.Add(lbx_Error.Items.Text);
          slText.SaveToFile(ed_SaveFile.Text);
          ShowMessage('작업결과를 파일로 저장하였습니다');
          sltext.Clear;
          sltext.Free;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB1350S.bbt_Act_ProClick(Sender: TObject);
var
  oerrmsg, tmp_POSRK_CD: String;
  Cnt,i,j : Integer;
  slText : TStringList;
begin
     if not CDSet1.Active then
     begin
          MessageDlg( '먼저 조회를 실시한 후 작업할 수 있습니다.',
                 mtWarning, [mbOK],0);
          Exit;
     end;

     if CDSet1.RecordCount <= 0 then
     begin
          MessageDlg( '변경할 자료가 존재하지 않습니다.',
                 mtWarning, [mbOK],0);
          Exit;
     end;
     if MessageDlg( '조회한 전공의들의 일괄승급 작업을'+#13+
                      '실시 하시겠습니까?',
                      mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;

     /// 저장화일 지정하기 ///
     Svdlg_File.Execute;
     ed_SaveFile.Text := ( Svdlg_File.FileName );

     GB1350S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

     {만약 저장할 화일명을 선택하지 않았다면}
     if Length(ed_SaveFile.Text) = 0 then
     begin
          ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                         '전공의 일괄퇴직 작업을 취소합니다.');
          Exit;
     end;

     Cnt := 0;

     Try
          Screen.Cursor := crHourGlass;
          if not CDSet1.IsEmpty then
          begin
               CDSet1.First;
               while not CDSet1.EOF do
               begin
                    tmp_POSRK_CD := '';
                    oerrmsg := '';

                    if (CDSet1.FieldByName('POSRK_CD').AsString = '22') or
                       (CDSet1.FieldByName('POSRK_CD').AsString = '27') then
                    begin
                         if (CDSet1.FieldByName('COST_UNT_CD').AsString = 'FM') or
                            (CDSet1.FieldByName('COST_UNT_CD').AsString = 'OMFS') then
                         begin
                              oerrmsg :=  '레지던트 3년 개인번호 ' + CDSet1.FieldByName('ID').AsString  + '  ' +
                                          '부서코드가 ' +  CDSet1.FieldByName('COST_UNT_CD').AsString  + ' 라서 SKIP';
                         end
                         else
                         begin
                              if (CDSet1.FieldByName('POSRK_CD').AsString = '22') then
                              begin
                                   tmp_POSRK_CD := '21';
                                   oerrmsg :=  '레지던트 3년 개인번호 ' + CDSet1.FieldByName('ID').AsString  + '  ' +
                                               '승급( '  + CDSet1.FieldByName('ID').AsString  + ' ) 처리';
                              end
                              else
                              begin
                                   tmp_POSRK_CD := '26';
                                   oerrmsg :=  '(군)레지던트 3년 개인번호 ' + CDSet1.FieldByName('ID').AsString  + '  ' +
                                               '승급( '  + CDSet1.FieldByName('ID').AsString  + ' ) 처리';
                              end;
                         end;
                    end
                    else  if (CDSet1.FieldByName('POSRK_CD').AsString = '24') or
                             (CDSet1.FieldByName('POSRK_CD').AsString = '29') then
                    begin
                         if (CDSet1.FieldByName('POSRK_CD').AsString = '24') then
                         begin
                              tmp_POSRK_CD := '23';
                              oerrmsg :=  '레지던트 1년 개인번호 ' + CDSet1.FieldByName('ID').AsString  + '  ' +
                                          '승급( '  + CDSet1.FieldByName('ID').AsString  + ' ) 처리';

                         end
                         else
                         begin
                              tmp_POSRK_CD := '28';
                              oerrmsg :=  '(군)레지던트 2년 개인번호 ' + CDSet1.FieldByName('ID').AsString  + '  ' +
                                          '승급( '  + CDSet1.FieldByName('ID').AsString  + ' ) 처리';
                         end;
                    end;
                    Try
                         with Exec_Query do
                         begin
                              Sql.Clear;
                              Sql.Add('  UPDATE GBSALBCT         ');
                              Sql.Add('   SET   POSRK_CD  =  ' + '''' + Trim(tmp_POSRK_CD) + ''' , ');
                              Sql.Add('         EDIT_DT   =  CONVERT(CHAR(8),GETDATE(),112) , ');
                              Sql.Add('         EDIT_ID   =  ' + '''' + Trim(s_UserId) + '''  ');
                              Sql.Add('   WHERE ID = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''    ');
                              ExecSql;
                              lbx_Error.Items.Add(oerrmsg)
                         end;
                    Except
                         on E: Exception  do
                         begin
                              oerrmsg := oerrmsg + ' Error ';
                              lbx_Error.Items.Add(oerrmsg)
                         end;
                    end;
                    Inc(Cnt);
                    CDSet1.Next;
               end;
          end;
     Finally
          Screen.Cursor := crDefault;
     end;
     if Cnt < 1 then
     begin
          MessageDlg('작업할 자료가 없습니다.'+#13+
                    '확인하십시요.',mtInformation,[mbOK],0);
          Exit;
     end;


     slText :=  TStringList.Create;
     slText.Add(lbx_Error.Items.Text);
     slText.SaveToFile(ed_SaveFile.Text);
     ShowMessage('작업결과를 파일로 저장하였습니다');
     sltext.Clear;
     sltext.Free;
end;

procedure TGB1350S.bbt_DeleteClick(Sender: TObject);
var  iResult : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('내용이 없습니다!');
    Exit;
  end;

  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    CDSet1.Delete;

    if CDSet1.RecordCount < 1 then
      bbt_Delete.Enabled := False;
  end;
end;

procedure TGB1350S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB1350S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := false;
end;

end.
