//------------------------------------------------------------------------------
// 프로그램명 : 인턴전형관리(GA7100S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Grids, DBGridEH, Buttons, ExtCtrls, DBGrids, Db,Variants,
  DBClient, ComCtrls, DBCtrls, ADODB, Excels;

type
  TGA7100S = class(TForm)
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    SaveDialog1: TSaveDialog;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBNavigator1: TDBNavigator;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinEditYY: TSpinEdit;
    bbt_search: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    Panel2: TPanel;
    DS2: TDataSource;
    BitBtn1: TBitBtn;
    Pnl_Progress: TPanel;
    PBar1: TProgressBar;
    stic_Text: TStaticText;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1EXMNO: TStringField;
    CDSet1MIL_CLS: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1SCHOOL: TStringField;
    CDSet1GRAD_YR: TStringField;
    CDSet1Ca_ASSESS_RSLT: TStringField;
    CDSet2: TADOQuery;
    CDSet2YR: TStringField;
    CDSet2EXMNO: TStringField;
    CDSet2NM: TStringField;
    CDSet2SSN: TStringField;
    CDSet2SCHOOL: TStringField;
    CDSet2GRAD_YR: TStringField;
    CDSet2T_PT: TFloatField;
    CDSet1MED_CLG_RSLT: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1ADDPTS2: TBCDField;
    CDSet1CONV_PTS: TBCDField;
    CDSet1NT_PTS: TBCDField;
    CDSet1NT_CONV: TBCDField;
    CDSet1REAL_PTS: TBCDField;
    CDSet1ADDPTS: TBCDField;
    CDSet1INTV_RSLT: TBCDField;
    CDSet1T_PT: TBCDField;
    CDSet1RKNG_GRP: TBCDField;
    CDSet1RKNG_TOTAL: TBCDField;
    CDSet1ASSESS_RSLT: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    bbt_print: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure BitBtnExcel1Click(Sender: TObject);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure btn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_YR : String);
    procedure CDDataSet_CDSet2_Open_Procedure(m_YR,m_MIL_CLS : String);
  public
    { Public declarations }
  end;

var
  GA7100S: TGA7100S;

implementation

uses
    GA7550B,
    PCLASS2,
    GADMCOT,    
    mUtils
    ;

{$R *.DFM}

procedure TGA7100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7100S := nil;
   Action := caFree;
end;

procedure TGA7100S.bbt_closeClick(Sender: TObject);
begin
   GA7100S.Close;
//   GA7100S.Free;
end;

procedure TGA7100S.FormCreate(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then
       GADMCOS.CDSet_Sysdate.Active := True;

  SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GADMCOS.CDSet_Sysdate.Active := False;
end;

procedure TGA7100S.bbt_searchClick(Sender: TObject);
begin
   CDDataSet_CDSet1_Open_Procedure(SpinEditYY.Text);

   if CDSet1.IsEmpty then
   begin
     ShowMessage('자료가 없습니다.');
     Exit;
   end;
end;

procedure TGA7100S.bbt_saveClick(Sender: TObject);
begin
   // 변경된 레코드가 존재하면 저장되도록 설정.
  if ( CDSet1.State in [dsEdit, dsInsert] ) then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다 !');
  end;
end;

procedure TGA7100S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('YR').Value := SpinEditYY.Value ;
end;

procedure TGA7100S.BitBtnExcel1Click(Sender: TObject);
var
  sFileName : String;
begin  try
    if CDSet1.IsEmpty then
    begin
      ShowMessage('변환할 내용이 없습니다 !');
      Exit;
    end;

    if SaveDialog1.Execute then { Display Save dialog box}
    begin
      CDSet1.DisableControls;
      pl_Wait2.Visible := True;
      Label17.Caption := '자료변환 중 입니다 !';
      sysDelay(1);

      sFileName := SaveDialog1.FileName;
      ShowMessage(sFileName);

    end;
    
  finally
    CDSet1.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA7100S.DBGrid1ColExit(Sender: TObject);
begin
   //CDSet1.FieldByName('NM').AsString

   if CDSet1.FieldByName('MED_CLG_RSLT').AsFloat > 99999 then
   begin
     ShowMessage('의대성적 값이 너무 큽니다');
     //CDSet1.UndoLastChange(True) ;
     Exit;
   end;

   if CDSet1.FieldByName('CONV_PTS').AsFloat > 99999 then
   begin
     ShowMessage('환산점수 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('NT_PTS').AsFloat > 99999 then
   begin
     ShowMessage('국시점수 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('NT_CONV').AsFloat > 99999 then
   begin
     ShowMessage('국시환산 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('REAL_PTS').AsFloat > 99999 then
   begin
     ShowMessage('실기점수 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('ADDPTS').AsFloat > 99999 then
   begin
     ShowMessage('공보의가점 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('INTV_RSLT').AsFloat > 99999 then
   begin
     ShowMessage('면접점수 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('T_PT').AsFloat > 99999 then
   begin
     ShowMessage('총점 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('RKNG_GRP').AsFloat > 999 then
   begin
     ShowMessage('군별석차 값이 너무 큽니다');
     Exit;
   end;

   if CDSet1.FieldByName('RKNG_TOTAL').AsFloat > 999 then
   begin
     ShowMessage('전체석차 값이 너무 큽니다');
     Exit;
   end;

end;

procedure TGA7100S.bbt_PreviewClick(Sender: TObject);
begin
  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

    Screen.Cursor := crHourGlass ;//모래시계시작
    if CDSet1.IsEmpty then
    begin
       Screen.Cursor := crDefault ;//모래시계끝
       pl_Wait2.Visible := False;
       ShowMessage('자료가 없습니다.');
       Exit;
    end;

    GA7550R := TGA7550R.create(Application);
    GA7550R.QuickRep1.PreviewInitialState := wsMaximized;
    GA7550R.QRLabel1.Caption :=  SpinEditYY.Text+'년도 인턴선발 채점표';
    GA7550R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                         +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                         +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

    Screen.Cursor := crDefault ;//모래시계끝
    GA7550R.QuickRep1.preview;
    GA7550R.Close;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA7100S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ASSESS_RSLT').AsString = 'Y' then
    DataSet.FieldByName('Ca_ASSESS_RSLT').AsString := '합격'
  else if DataSet.FieldByName('ASSESS_RSLT').AsString = 'N' then
    DataSet.FieldByName('Ca_ASSESS_RSLT').AsString := '불합격'
  else
    DataSet.FieldByName('Ca_ASSESS_RSLT').AsString := '';
end;

procedure TGA7100S.BitBtn1Click(Sender: TObject);
var
  Cnt : Integer;
  fT_PT : Real;
begin
  if CDSet1.IsEmpty then
    Exit;

  if MessageDlg('석차를 계산하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;
    
  try
    With CDSet2 do
    begin
      Screen.Cursor := crSqlWait;
      DisableControls;
      CDDataSet_CDSet2_Open_Procedure(SpinEditYY.Text,'');

      Pnl_Progress.Visible := True;
      PBar1.Max := RecordCount;
      PBar1.Position := 0;
      Application.ProcessMessages;
      First;
      Cnt := 1;
      fT_PT := FieldByName('T_PT').AsFloat;

      While not eof do
      begin
        if fT_PT > FieldByName('T_PT').AsFloat then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          Inc(Cnt);
        end;

        if CDSet1.Locate('EXMNO', FieldByName('EXMNO').AsString, []) then
        begin
          CDSet1.Edit;
          CDSet1.FieldByName('RKNG_TOTAL').AsInteger := Cnt;
        end;
        PBar1.Position := PBar1.Position+1;
        Next;
      end;

      CDDataSet_CDSet2_Open_Procedure(SpinEditYY.Text,'군');
      
      PBar1.Max := RecordCount;
      PBar1.Position := 0;
      Application.ProcessMessages;
      First;
      Cnt := 1;
      fT_PT := FieldByName('T_PT').AsFloat;

      While not eof do
      begin
        if fT_PT > FieldByName('T_PT').AsFloat then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          Inc(Cnt);
        end;

        if CDSet1.Locate('EXMNO', FieldByName('EXMNO').AsString, []) then
        begin
          CDSet1.Edit;
          CDSet1.FieldByName('RKNG_GRP').AsInteger := Cnt;
        end;
        PBar1.Position := PBar1.Position+1;
        Next;
      end;

      CDDataSet_CDSet2_Open_Procedure(SpinEditYY.Text,'비');
      PBar1.Max := RecordCount;
      PBar1.Position := 0;
      Application.ProcessMessages;
      First;
      Cnt := 1;
      fT_PT := FieldByName('T_PT').AsFloat;

      While not eof do
      begin
        if fT_PT > FieldByName('T_PT').AsFloat then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          Inc(Cnt);
        end;

        if CDSet1.Locate('EXMNO', FieldByName('EXMNO').AsString, []) then
        begin
          CDSet1.Edit;
          CDSet1.FieldByName('RKNG_GRP').AsInteger := Cnt;
        end;
        PBar1.Position := PBar1.Position+1;
        Next;
      end;
    end;

  finally
    Screen.Cursor := crDefault;
    CDSet1.EnableControls;
    CDSet1.First;
    Pnl_Progress.Visible := False;
  end;
end;

//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAINAPPT7100					|
//#|	Description	: 인턴응시자테이블을 조회한다.				|
//#|	Relational Table: GAINAPPT						|
//#+------------------------------------------------------------------------------+
procedure TGA7100S.CDDataSet_CDSet1_Open_Procedure(m_YR : String);
begin
  Try
    Screen.Cursor := crSqlWait;
    with CDSet1 do
    begin
         Sql.Clear;
         Sql.Add('  SELECT * FROM GAINAPPT ');
         Sql.Add('  WHERE  1   =    1  ');
         if Trim(m_YR) <> '' then
         Sql.Add('    AND  YR = ' + '''' + m_YR + '''  ');
         Sql.Add('  ORDER BY CONVERT(INTEGER, EXMNO)');
         Open;
    end;
    
  Finally
    Screen.Cursor := crDefault;
  End;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAINAPPT7101					|
//#|	Description	: 인턴응시자석차를 계산한다.				|
//#|	Relational Table: GAINAPPT						|
//#+------------------------------------------------------------------------------+
procedure TGA7100S.CDDataSet_CDSet2_Open_Procedure(m_YR,m_MIL_CLS : String);
begin
  Try
    Screen.Cursor := crSqlWait;

    with CDSet2 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT * FROM GAINAPPT ');
      Sql.Add('  WHERE  1   =    1  ');
      if Trim(m_YR) <> '' then
      Sql.Add('  AND  YR = ' + '''' + m_YR + '''  ');
      Sql.Add('  AND	MIL_CLS = ISNULL(' + '''' + m_MIL_CLS + ''',MIL_CLS) ');
      Sql.Add('  ORDER BY T_PT DESC ');
      Open;
    end;

  Finally
    Screen.Cursor := crDefault;
  End;
end;

procedure TGA7100S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAINAPPT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAINAPPT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7100S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA7100S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Fields[iCol].tag = 2) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;



end.
