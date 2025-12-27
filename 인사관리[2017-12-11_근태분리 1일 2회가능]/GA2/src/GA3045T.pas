//------------------------------------------------------------------------------
// 프로그램명 : 전공의 일괄 퇴직(GA3045S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA3045T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, ComCtrls, Grids, DBGrids, Buttons, ExtCtrls, DBCtrls, Db,
  DBClient, Variants, ADODB, Excels, AdvCombo, ColCombo;

type
  TGA3045S = class(TForm)
    GroupBox1: TGroupBox;
    DTP1: TDateTimePicker;
    Label1: TLabel;
    DBGrid1: TDBGrid;
    DSsrch: TDataSource;
    Pnl_Progress: TPanel;
    PBar1: TProgressBar;
    stic_Text: TStaticText;
    Label9: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    cbx_Dept_cd: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq2: TPanel;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    bbt_process: TBitBtn;
    StatusBar1: TStatusBar;
    CDSetsrch: TADOQuery;
    CDSetsrchID: TStringField;
    CDSetsrchNM: TStringField;
    CDSetsrchDEPT_CD: TStringField;
    CDSetsrchLu_DEPT_CD: TStringField;
    CDSetsrchJOBTYPE_CD: TStringField;
    CDSetsrchLu_JOBTYPE_CD: TStringField;
    CDSetsrchLu_POSRK_CD: TStringField;
    CDSetsrchPOSRK_CD: TStringField;
    CDSetsrchIN_DTE: TStringField;
    CDSetsrchCOST_UNT_CD: TStringField;
    CDSetsrchLu_COST_UNT_CD: TStringField;
    CDSetsrchCa_POSRK_CD: TStringField;
    CDSetsrchPYSTEP: TStringField;
    CDSetsrchJOB_CD: TStringField;
    btn_EXCEL: TBitBtn;
    GET_SEQ: TADOQuery;
    GET_SEQSEQ: TIntegerField;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    AdvExcel1: TAdvExcel;
    CDSetsrchRET_DTE: TStringField;
    bbt_Delete: TBitBtn;
    Label2: TLabel;
    cb_jobtype: TColumnComboBox;
    ADOQuery1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_processClick(Sender: TObject);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
  private
    { Private declarations }
    SeqCaption, SeqName,Index_String : String;  {출력순서를 받기위한 변수}
    procedure CDDataSet_CDSetsrch_Open_Procedure;
  public
    { Public declarations }
  end;

var
  GA3045S: TGA3045S;

implementation

uses
    GA1000T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA3045S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3045S := nil;
   Action := caFree;
end;

procedure TGA3045S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := True;
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  GADMCOS.CDSet_Sysdate.Active := False;

   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  CCD , CODNAME FROM CCCODEST ');
      Sql.Add('  WHERE CODEGUBN = ''007'' ');
      Sql.Add('  AND YN <> ''N''   ');
      Sql.Add('  AND SUBSTRING(CCD,1,2) IN (''15'',''21'',''22'',''23'',''24'',''25'') ');
      Sql.Add('  ORDER BY CCD, CODNAME  ');
      Open;

      cb_jobtype.ComboItems.Clear;
      First;
      while not Eof do
      begin
         with cb_jobtype.ComboItems.Add do
         begin
            Strings.Add(FieldByName('CODNAME').AsString);
            Strings.Add(FieldByName('CCD').AsString);
         end;
         Next;
      end;
   end;

end;

procedure TGA3045S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3045S.bbt_findClick(Sender: TObject);
begin
  CDDataSet_CDSetsrch_Open_Procedure;

  if CDSetsrch.IsEmpty then
  begin
    ShowMessage('자료가 없습니다.');
    Exit;
  end;
end;

procedure TGA3045S.bbt_processClick(Sender: TObject);
var
  wQuery : TADOQuery;
  wRc    : Integer;
begin
  if CDSetsrch.IsEmpty then
  begin
    ShowMessage('퇴직처리할 내용이 없습니다 !');
    Exit;
  end;

  case MessageDlg('일괄 퇴직 처리하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrNo : Exit;
  end;

  Try
    Pnl_Progress.Visible := True;
    PBar1.Position := 0;
    PBar1.Max := CDSetsrch.RecordCount;

    sysDelay(1);

    if CDSetsrch.State in [dsEdit, dsInsert] then CDSetsrch.Post;

    with CDSetsrch do
    begin
      Try
        wQuery := TADOQuery.Create(Application);
        wQuery.Connection := GADMCOS.ADOConn;
        wRc := begin_work(wQuery);

        First;
        DisableControls;
        while Not Eof do
        begin
          if Length(FieldByName('RET_DTE').AsString) = 8 then
          begin
            ShowMessage('이미 퇴직처리된 사항입니다. 확인하시기 바랍니다.');
            exit;
          end;
             
          GET_SEQ.SQL.Clear;
          GET_SEQ.SQL.Text := ' SELECT MAX(SEQ) SEQ FROM GAAPOINT '
                             +' WHERE ID = ''' + FieldByName('ID').AsString + ''' '
                             +'   AND DTE = ''' + DateToStr2(DTP1.Date) + ''' ';

          GET_SEQ.Open;

          wQuery.SQL.Clear;
          wQuery.SQL.Text := ' INSERT INTO GAAPOINT( '
                            +' ID, SEQ, DTE, CLS_CD, JOBTYPE_CD,  '
                            +' POSRK_CD, PYSTEP, BLN_CD, '
                            +' WKAT_CD, JOB_CD, EDIT_DTE, EDIT_ID  ) '
                            +' VALUES ( '
                            + '  RTRIM('''+ FieldByName('ID').AsString + ''') '
                            + '  , ' + IntToStr(GET_SEQ.FieldByName('SEQ').AsInteger + 1) +  ''
                            + '  , RTRIM('''+ DateToStr2(DTP1.Date) + ''') '
                            + '  , ''44'' '
                            + '  , RTRIM('''+ FieldByName('JOBTYPE_CD').AsString + ''') '
                            + '  , RTRIM('''+ FieldByName('POSRK_CD').AsString  + ''') '
                            + '  , RTRIM('''+ FieldByName('PYSTEP').AsString + ''') '
                            + '  , RTRIM('''+ FieldByName('DEPT_CD').AsString + ''') '
                            + '  , RTRIM('''+ FieldByName('COST_UNT_CD').AsString + ''') '
                            + '  , RTRIM('''+ FieldByName('JOB_CD').AsString + ''') '
                            + '  , CONVERT(VARCHAR(8), GETDATE(), 112) '
                            + '  , RTRIM('''+ s_UserID + ''')) ';

//          if Length(FieldByName('RET_DTE').AsString) = 8 then
//            Continue;

          wQuery.ExecSQL;

          wQuery.SQL.Clear;
          wQuery.SQL.Text := ' EXEC PRC_GAAPOINT '
                            +' ''' + FieldByName('ID').AsString + ''' ';
          wQuery.ExecSQL;

          Next;
          PBar1.Position := PBar1.Position + 1;
        end;

      except
        on E: Exception do begin
           wRc := rollback_work(wQuery );
           Pnl_Progress.Visible := False;
           Screen.Cursor := crDefault;
           ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
      end;
    end;

    wRc := commit_work(wQuery);

  finally
    CDSetsrch.EnableControls;
    Pnl_Progress.Visible := False;
  end;
end;

procedure TGA3045S.cbx_Dept_cdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;

  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];

  Index_String := '';
  for i :=1 to 4 do
  begin
        if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
             Index_String := Index_String + arr_Pn[i ,2] + ','
        else
             Index_String := Index_String + arr_Pn[i ,2];
  end;

end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAINSAMT3045					|
//	Description	: 전공의 일괄퇴직자를 조회한다.				|
//	Relational Table: GAINSAMT						|
//------------------------------------------------------------------------------+
procedure TGA3045S.CDDataSet_CDSetsrch_Open_Procedure;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    With CDSetsrch do
    begin
      Sql.Clear;
      Sql.Add('   SELECT   ID, NM, DEPT_CD, JOBTYPE_CD, POSRK_CD, IN_DTE,    ');
      Sql.Add('   		COST_UNT_CD, PYSTEP, JOB_CD, RET_DTE FROM GAINSAMT     ');
      Sql.Add('   WHERE  RET_DTE IS NULL ');
      Sql.Add('     AND ( IN_DTE < CONVERT(CHAR(8),GETDATE(),112)) ');//AND  RET_DTE > CONVERT(CHAR(8),GETDATE(),112) ) ) ');
      Sql.Add('     AND ( RTRIM(RET_DTE) IS NULL ) ');
      Sql.Add('     AND ((RTRIM(JOBTYPE_CD) IN (''15'') AND RTRIM(POSRK_CD) = ''21'' )  ');
      Sql.Add('      OR  (RTRIM(JOBTYPE_CD) IN (''95'') AND RTRIM(POSRK_CD) = ''26'' )  ');
      Sql.Add('      OR  (RTRIM(JOBTYPE_CD) IN (''16'') AND RTRIM(POSRK_CD) = ''22'' )  ');
      Sql.Add('      OR  (RTRIM(JOBTYPE_CD) IN (''16'') AND RTRIM(POSRK_CD) = ''25'' )  ');  //인턴포함
//      Sql.Add('      OR  (RTRIM(DEPT_CD) IN (''11DA'',''11CA'',''11AA'') AND RTRIM(JOBTYPE_CD) IN (''16'') AND RTRIM(POSRK_CD) = ''23'' ) ');
      Sql.Add('      OR  (RTRIM(JOBTYPE_CD) IN (''96'') AND RTRIM(POSRK_CD) = ''27'' ) ) ');
      Sql.Add('   AND RTRIM(ENTR_CLS_CD) NOT IN (''40'',''41'',''42'',''28'',''29'', ');
      Sql.Add('   								         ''30'',''31'',''32'',''33'',''48'', ');
      Sql.Add('   									       ''34'',''35'',''38'',''39'',''44'', ');
      Sql.Add('   									       ''45'',''61'',''62'')           ');
      if Trim(cb_jobtype.Text) <> '' then
      Sql.Add('   AND POSRK_CD = ' + QuotedStr(Trim(cb_jobtype.ColumnItems[cb_jobtype.ItemIndex, 1])) + ' ');
      if Index_String <> '' then
      Sql.Add('   ORDER BY ' + Index_String );
      Open;
    end;
  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA3045S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSetsrch.IsEmpty then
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

    with CDSetsrch do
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
    CDSetsrch.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA3045S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSetsrch.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSetsrch.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSetsrch.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3045S.bbt_DeleteClick(Sender: TObject);
begin
    if CDSetsrch.Active = False then Exit;
    CDSetsrch.Delete;
end;

end.
