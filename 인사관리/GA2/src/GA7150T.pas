//------------------------------------------------------------------------------
// 프로그램명 : 레지던트전형관리(GA7150S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7150T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Grids, DBGridEH, Buttons, ExtCtrls, DBGrids, Db,
  DBClient, ComCtrls, DBCtrls,ADODB, Variants, Excels;

type
  TGA7150S = class(TForm)
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    SaveDialog1: TSaveDialog;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinEditYY: TSpinEdit;
    bbt_search: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    BitBtn1: TBitBtn;
    Panel2: TPanel;
    DBNavigator1: TDBNavigator;
    Pnl_Progress: TPanel;
    PBar1: TProgressBar;
    stic_Text: TStaticText;
    DS2: TDataSource;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1SDEPT_CLS: TStringField;
    CDSet1Lu_SDEPT_CLS: TStringField;
    CDSet1MIL_CLS: TStringField;
    CDSet1EXMNO: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1SCHOOL: TStringField;
    CDSet1MED_CLG_RSLT: TFloatField;
    CDSet1CONV_PTS: TFloatField;
    CDSet1INTERN_RSLT: TFloatField;
    CDSet1SUBTPTS: TFloatField;
    CDSet1INTERN_CONV_PTS: TFloatField;
    CDSet1EXM_PTS: TFloatField;
    CDSet1DOC_ADDPTS: TFloatField;
    CDSet1INTV_RSLT: TFloatField;
    CDSet1REAL_PTS: TFloatField;
    CDSet1T_PT: TFloatField;
    CDSet1SDEPT_RKNG: TIntegerField;
    CDSet1TOTAL_RKNG: TIntegerField;
    CDSet1INTERN_HOSPI: TStringField;
    CDSet1APPLY2: TStringField;
    CDSet1Lu_APPLY2: TStringField;
    CDSet1ASSESS_RSLT: TStringField;
    CDSet1Ca_ASSESS_RSLT: TStringField;
    CDSet1GRAD_YR: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet2: TADOQuery;
    CDSet2SDEPT_CLS: TStringField;
    CDSet2EXMNO: TStringField;
    CDSet2T_PT: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtnExcel1Click(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure btn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7150S: TGA7150S;

implementation

uses
    GA7540B,
    GADMCOT,
    mUtils,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA7150S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7150S := nil;
   Action := caFree;
end;

procedure TGA7150S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7150S.FormCreate(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
end;

procedure TGA7150S.bbt_searchClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GARESAPT7150					|
    //	Description	: 레지던트응시자테이블을 조회한다.			|
    //	Relational Table: GARESAPT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := ' SELECT * FROM GARESAPT '
              +' WHERE YR = ''' + IntToStr(SpinEditYY.Value) + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  //해당자료가 없을시 메시지
    if CDSet1.IsEmpty then
    begin
      ShowMessage('자료가 없습니다.');
      Exit;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7150S.bbt_saveClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crSQLWait;
    // 변경된 레코드가 존재하면 저장되도록 설정.
    if (CDSet1.State in [dsEdit, dsInsert]) then
    begin
      CDSet1.Post;
      ShowMessage('저장하였습니다 !');
    end;

  finally
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA7150S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                end;
        mrCancel : CanClose := False;
    end;

end;

procedure TGA7150S.BitBtnExcel1Click(Sender: TObject);
var
  sFileName : String;
begin
  try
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
      //if Pos('.XLS',UpperCase(sFileName)) <= 0 then
      //  sFileName := sFileName+'.xls';
      //BitBtnExcel1.SaveFileName := sFileName;
      //BitBtnExcel1.SheetName := '인턴전형';
      //BitBtnExcel1.SheetCount := 1;
    end;
  finally
    CDSet1.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA7150S.bbt_PreviewClick(Sender: TObject);
begin
  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

    Screen.Cursor := crHourGlass ;//모래시계시작

    if CDSet1.IsEmpty then
    begin
       pl_Wait2.Visible := False;
       ShowMessage('자료가 없습니다.');
       Exit;
    end;

    GA7540R := TGA7540R.create(Application);
    GA7540R.QRLabel1.Caption :=  SpinEditYY.Text+'년도 레지던트 선발 채점표';
    GA7540R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                         +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                         +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

    Screen.Cursor := crDefault ;//모래시계끝
    GA7540R.QuickRep1.preview;
    GA7540R.Close;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
    pl_Wait2.Visible := False;
  end;

end;

procedure TGA7150S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('ASSESS_RSLT').AsString = 'Y' then
    DataSet.FieldByName('Ca_ASSESS_RSLT').AsString := '합격'
  else if DataSet.FieldByName('ASSESS_RSLT').AsString = 'N' then
    DataSet.FieldByName('Ca_ASSESS_RSLT').AsString := '불합격'
  else
    DataSet.FieldByName('Ca_ASSESS_RSLT').AsString := '';
end;


procedure TGA7150S.BitBtn1Click(Sender: TObject);
var
  Cnt : Integer;
  fT_PT : Real;
  cmp_Dept, sString : String;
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

      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GARESAPT7151					|
      //	Description	: 레지던트석차를 조회한다.				|
      //	Relational Table: GARESAPT						|
      //------------------------------------------------------------------------
      CDSet2.Close;
      CDSet2.SQL.Clear;
      sString := ' SELECT * FROM GARESAPT '
                +' WHERE YR = ''' + IntToStr(SpinEditYY.Value) + ''' '
                +' ORDER BY T_PT DESC';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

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
          CDSet1.FieldByName('TOTAL_RKNG').AsInteger := Cnt;
        end;
        PBar1.Position := PBar1.Position+1;
        Next;
      end;

      sString := '';
      CDSet2.Close;
      CDSet2.SQL.Clear;
      sString := ' SELECT * FROM GARESAPT '
                +' WHERE YR = ''' + IntToStr(SpinEditYY.Value) + ''' '
                +' AND MIL_CLS = ''군'' '
                +' ORDER BY SDEPT_CLS, T_PT DESC';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

      PBar1.Max := RecordCount;
      PBar1.Position := 0;
      Application.ProcessMessages;
      First;
      Cnt := 1;
      fT_PT := FieldByName('T_PT').AsFloat;
      cmp_Dept := FieldByName('SDEPT_CLS').AsString;
      While not eof do
      begin
        if cmp_Dept <> FieldByName('SDEPT_CLS').AsString then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          cmp_Dept := FieldByName('SDEPT_CLS').AsString;
          Cnt := 1;
        end;

        if fT_PT > FieldByName('T_PT').AsFloat then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          Inc(Cnt);
        end;

        if CDSet1.Locate('EXMNO', FieldByName('EXMNO').AsString, []) then
        begin
          CDSet1.Edit;
          CDSet1.FieldByName('SDEPT_RKNG').AsInteger := Cnt;
        end;
        PBar1.Position := PBar1.Position+1;
        Next;
      end;

      sString := '';
      CDSet2.Close;
      CDSet2.SQL.Clear;
      sString := ' SELECT * FROM GARESAPT '
                +' WHERE YR = ''' + IntToStr(SpinEditYY.Value) + ''' '
                +' AND MIL_CLS = ''비'' '
                +' ORDER BY SDEPT_CLS, T_PT DESC';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

      PBar1.Max := RecordCount;
      PBar1.Position := 0;
      Application.ProcessMessages;
      First;
      Cnt := 1;
      fT_PT := FieldByName('T_PT').AsFloat;
      cmp_Dept := FieldByName('SDEPT_CLS').AsString;
      While not eof do
      begin
        if cmp_Dept <> FieldByName('SDEPT_CLS').AsString then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          cmp_Dept := FieldByName('SDEPT_CLS').AsString;
          Cnt := 1;
        end;

        if fT_PT > FieldByName('T_PT').AsFloat then
        begin
          fT_PT := FieldByName('T_PT').AsFloat;
          Inc(Cnt);
        end;

        if CDSet1.Locate('EXMNO', FieldByName('EXMNO').AsString, []) then
        begin
          CDSet1.Edit;
          CDSet1.FieldByName('SDEPT_RKNG').AsInteger := Cnt;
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

procedure TGA7150S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('YR').Value := SpinEditYY.Value ;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GARESAPT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GARESAPT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7150S.btn_EXCELClick(Sender: TObject);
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

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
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

