//------------------------------------------------------------------------------
// 프로그램명 : 채용면접실기성적관리(GA2400S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, ExtCtrls, Mask, Spin, DBGrids, Db, DBClient,
  DBCtrls, DBGridEH, Variants, ADODB;

type
  TGA2400S = class(TForm)
    Panel3: TPanel;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label10: TLabel;
    Label1: TLabel;
    Label11: TLabel;
    SpinYr: TSpinEdit;
    SpinWorkAt: TSpinEdit;
    DBLCBoxJob: TDBLookupComboBox;
    DBLCBoxField: TDBLookupComboBox;
    DBLCBoxPos: TDBLookupComboBox;
    DS1: TDataSource;
    DBGrid2: TDBGrid;
    bbt_find: TBitBtn;
    CDSet005: TADOQuery;
    CDSet005CCD: TStringField;
    CDSet005CODEGUBN: TStringField;
    CDSet005CODNAME: TStringField;
    CDSet005ETC: TStringField;
    CDSet005SORT: TBCDField;
    CDSet005YN: TStringField;
    DS005: TDataSource;
    CDSet1: TADOQuery;
    CDSet1LuSCHOOL: TStringField;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1EXMNO: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1FIELD_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN_BIRTH: TStringField;
    CDSet1LST_SCHOOL_NM: TStringField;
    CDSet1SUBJECT_CD: TStringField;
    CDSet1BOHUN_YN: TStringField;
    CDSet1ADDPTS: TBCDField;
    CDSet1NEC_SBJT_CD: TStringField;
    CDSet1ENG_SBJT_CD: TStringField;
    CDSet1SELECT_SBJT_CD: TStringField;
    CDSet1EXM_RSLT_NEC: TBCDField;
    CDSet1EXM_RSLT_ENG: TBCDField;
    CDSet1EXM_RSLT_SELECT: TBCDField;
    CDSet1EXM_TOTAL: TBCDField;
    CDSet1EXM_AVR: TBCDField;
    CDSet1EXM_RKNG: TBCDField;
    CDSet1EXM_PASS: TStringField;
    CDSet1FACE_TEST_T: TBCDField;
    CDSet1PRAC_TEST_T: TBCDField;
    CDSet1INTV_TEST_T: TBCDField;
    CDSet1INTV_TEST_AVR: TBCDField;
    CDSet1INTV_TEST_RKNG: TBCDField;
    CDSet1INTV_TEST_PASS: TStringField;
    CDSet1PTEST_PASSYN: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet2: TADOQuery;
    CDSet2NM1: TStringField;
    CDSet2NM2: TStringField;
    CDSet2NM3: TStringField;
    CDSet2NM4: TStringField;
    CDSet2NM5: TStringField;
    CDSet2NM6: TStringField;
    CDSet3: TADOQuery;
    CDSet4: TADOQuery;
    CDSet4RECTNO: TBCDField;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_sajung: TBitBtn;
    Panel2: TPanel;
    bbn_EXCEL: TBitBtn;
    CDSet1PTS_1: TStringField;
    CDSet1PTS_2: TStringField;
    CDSet1PTS_3: TStringField;
    CDSet1PTS_4: TStringField;
    CDSet1PTS_5: TStringField;
    CDSet1PTS_6: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_sajungClick(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBLCBoxJobClick(Sender: TObject);
    procedure DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA2400S: TGA2400S;

implementation

uses
    GA8640B,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}
var
    DBGrid: TDBGrid;

procedure TGA2400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2400S := nil;
   Action := caFree;
end;

procedure TGA2400S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2400S.bbt_printClick(Sender: TObject);
begin
  //출력할 자료가 없으면 빠져나간다.
  if CDSet1.RecordCount = 0 then Exit;

  GA8640R := TGA8640R.create(Application);

  GA8640R.QuickRep1.preview;
  GA8640R.Free;
end;

procedure TGA2400S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0) of
        mrYes    : Post;
        mrCancel : CanClose := False;
      end;
end;

procedure TGA2400S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet005.Active := False;    // 채용직종만 조회
    CDSet005.Active := True;

    with GADMCOS do begin
      CDSet001.Active := False;    // 채용직종만 조회
      CDSet001.Active := True;

      CDSet006.Active := False;    // 채용직종만 조회
      CDSet006.Active := True;
    end;

    //조회버튼만 남기고 Disable시킨다.
    bbt_save.Enabled   := False;
    bbt_print.Enabled  := False;
    bbt_Sajung.Enabled := False;
    //년도에 최초 Focus를 둔다.
    SpinYr.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2400S.bbt_findClick(Sender: TObject);
var
  sNM, sString : String;    // 수험자 성명을 담을 임의변수
  i   : Integer;   // Loop Control Value
begin
  //직종,직급이 선택되지 않았을 경우, message를 주고 빠져나온다.
  if (DBLCBoxJob.Text = '') then
  begin
    ShowMessage('직종을 선택하십시오.');
    DBLCBoxJob.SetFocus;
    Exit;
  end;

  if (DBLCBoxPos.Text = '') then
  begin
    ShowMessage('직급을 선택하십시오.');
    DBLCBoxPos.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    // ----------- 2차시험 배점률 (계를 계산할 때) -----------
    //  보건(34),의공직(36) : 실기시험 3할, 면접시험 7할
    //  사무(31),간호(32),기술(35),전산직(37) : 면접시험 10할
    // -------------------------------------------------------
    if ( DBLCBoxJob.KeyValue = '34' ) or ( DBLCBoxJob.KeyValue = '36' ) then
      DBGrid := DBGrid1
    else
      DBGrid := DBGrid2;

    DBGrid.BringToFront;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAPINTRT01					|
    //	Description	: 해당 년도, 차수, 직종, 직급, 분야에 면접위원이 있는지 |
    //                를 조사하기 위해 실기면접시험위원테이블을 조회한다.
    //	Relational Table: GAPINTRT						|
    //--------------------------------------------------------------------------
    CDSet3.Close;
    CDSet3.SQL.Clear;

    sString := ' SELECT        '
              +'   YR,         '
              +'   EXP_WORKAT, '
              +'   JOBTYPE_CD, '
              +'   POSRK_CD,   '
              +'   FIELD_CD,   '
              +'   FLAG,       '
              +'   ID_1,       '
              +'   ID_2,       '
              +'   ID_3,       '
              +'   ID_4,       '
              +'   ID_5,       '
              +'   ID_6        '
              +' FROM GAPINTRT '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND	EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +' AND	JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';

    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString + ' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    sString := sString + ' AND FLAG = ''0'' ';

    CDSet3.SQL.Text := sString;
    CDSet3.Open;

    //위원이 아직 설정되어있지 않을 때, 다음을 실행한다.
    if CDSet3.IsEmpty then
    begin
      // 이전에 Title에 썼던 면접위원의 이름을 지운다.
      with DBGrid do begin
        Columns[4].Title.Caption := '면접위원1';
        Columns[5].Title.Caption := '면접위원2';
        Columns[6].Title.Caption := '면접위원3';
        Columns[7].Title.Caption := '면접위원4';
      end;
      //DBGrid를 깨끗이 지운다.
      CDSet1.Active := False;

      //데이타가 없으면 message를 준다.
      ShowMessage('면접위원이 지정되지 않았습니다. '+ #13#13 +
                  '채용면접실기위원관리 화면에서 ' + #13#13 +
                  '확인하십시오');
      Exit;
    end;

    sString := '';
    //----------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAINSAMT03					|
    //	Description	: 필기시험감독대상자를 직원테이블에서 조회해온다.	|
    //	Relational Table: GAINSAMT						|
    //----------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT '
              +'    MAX(CASE B.ID_1 WHEN A.ID THEN A.NM END) NM1, '
              +'    MAX(CASE B.ID_2 WHEN A.ID THEN A.NM END) NM2, '
              +'    MAX(CASE B.ID_3 WHEN A.ID THEN A.NM END) NM3, '
              +'    MAX(CASE B.ID_4 WHEN A.ID THEN A.NM END) NM4, '
              +'    MAX(CASE B.ID_5 WHEN A.ID THEN A.NM END) NM5, '
              +'    MAX(CASE B.ID_6 WHEN A.ID THEN A.NM END) NM6  '
              +' FROM GAINSAMT A, '
              +' (                '
              +'   SELECT         '
              +'      ID_1,       '
              +'      ID_2,       '
              +'      ID_3,       '
              +'      ID_4,       '
              +'      ID_5,       '
              +'      ID_6        '
              +'   FROM GAPINTRT  '
              +'   WHERE YR = ''' + SpinYr.Text + ''' '
              +'   AND EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +'   AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +'   AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';
    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString + ' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    sString := sString + ' AND FLAG = ''0'' ';
    sString := sString + ' ) B';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    //조회해온 면접시험위원의 이름을 Grid의 TiTle로 한다.
    with CDSet2 do begin
      with DBGrid do begin
        Columns[4].Title.Caption := FieldByName('NM1').Value;
        Columns[5].Title.Caption := FieldByName('NM2').Value;
        Columns[6].Title.Caption := FieldByName('NM3').Value;
        Columns[7].Title.Caption := FieldByName('NM4').Value;
      end;
    end;

    sString := '';
    //----------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATESTET2400					|
    //	Description	: 면접실기시험응시자를 조회한다.			|
    //	Relational Table: GATESTET						|
    //----------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GATESTET '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +' AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';
    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString + ' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    sString := sString + ' AND EXM_PASS = ''합격'' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('데이타가 없습니다.' + #13#13 +
                  '채용필기시험성적관리 화면에서' + #13#13 +
                  '합격으로 등록된 응시자가 있는지 ' + #13#13 +
                  '확인하세요. ');
    end
    else
    begin
      // DataSet에서 Prior나 Next를 사용하여 Cursor를 이동하는 경우,
      // Edit되지 않은 Record는 그냥 지나쳐버리므로 조회시 강제로 Edit을 시킨다.
      with CDSet1 do begin
        DisableControls;
        First;
        for i := 1 to RecordCount do
        begin
          // Record가 Edit된 것으로 DataSet이 인식하도록 NM을 지운 후, 다시 쓴다.
          sNM := FieldByName('NM').Value;
          Edit;
          FieldByName('NM').Clear;
          FieldByName('NM').Value := sNM;
          if not EOF then
            Next;
        end;
        EnableControls;
      end;


      //나머지 버튼을 Enable시킨다.
      bbt_save.Enabled   := True;
      bbt_print.Enabled  := True;
      bbt_Sajung.Enabled := True;
      //cursor를 기본 형태로 되돌린다.
      Screen.Cursor := crDefault;
      //테이타다 있으면 Focus를 Grid로 옮긴다.
      DBGrid.SetFocus;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2400S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.State = dsEdit then
  begin
    CDSet1.Post;
    ShowMessage('저장되었습니다');
  end
end;

procedure TGA2400S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  Abort;
end;

procedure TGA2400S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do begin
    // 재귀호출로 인해 Stack Overflow가 발생하는 것을 방지하기 위해
    // 속성 AutoCalcFields 를 False 로 한다.
    AutoCalcFields := False;

    // 면접에 모두 참석했으면 면접총점을 계산하고, 참석치 않으면 빈란으로 함
    if ( Trim(FieldByName('PTS_1').AsString) <> '' ) and
       ( Trim(FieldByName('PTS_2').AsString) <> '' ) and
       ( Trim(FieldByName('PTS_3').AsString) <> '' ) and
       ( Trim(FieldByName('PTS_4').AsString) <> '' ) then
      FieldByName('FACE_TEST_T').AsVariant := StrToFloat(FieldByName('PTS_1').AsVariant) +
                                              StrToFloat(FieldByName('PTS_2').AsVariant) +
                                              StrToFloat(FieldByName('PTS_3').AsVariant) +
                                              StrToFloat(FieldByName('PTS_4').AsVariant)
    else
    begin
      FieldByName('FACE_TEST_T').Clear;
      FieldByName('INTV_TEST_RKNG').AsVariant := 9999;
    end;

    // ----------- 2차시험 배점률 (계를 계산할 때) -----------
    //  보건(34),의공직(36) : 실기시험 3할, 면접시험 7할
    //  사무(31),간호(32),기술(35),전산직(37) : 면접시험 10할
    // -------------------------------------------------------
    if ( FieldByName('JOBTYPE_CD').Value = '34' ) or
       ( FieldByName('JOBTYPE_CD').Value = '36' ) then
    begin
      // 면접총점, 실기총점 모두 점수가 기입되었으면 계를 계산하고,
      // 하나라도 기입되지 않은 것이 있으면 빈란으로 둔다.
      if ( Trim(FieldByName('FACE_TEST_T').AsString) <> '' ) and
         ( Trim(FieldByName('PRAC_TEST_T').AsString) <> '' ) then
        FieldByName('INTV_TEST_T').AsVariant
                      := ((StrToFloat(FieldByName('FACE_TEST_T').AsVariant/4)) * 0.7 ) +
                         ( StrToFloat(FieldByName('PRAC_TEST_T').AsVariant) * 0.3 )
      else
        FieldByName('INTV_TEST_T').Clear;
    end
    else if ( FieldByName('JOBTYPE_CD').Value = '31' ) or
            ( FieldByName('JOBTYPE_CD').Value = '32' ) or
            ( FieldByName('JOBTYPE_CD').Value = '35' ) or
            ( FieldByName('JOBTYPE_CD').Value = '37' ) then
    begin
      // 면접총점이 기입되었으면 계를 계산하고, 그렇지 않으면 빈란으로 둔다.
      if ( Trim(FieldByName('FACE_TEST_T').AsString) <> '' ) then
        FieldByName('INTV_TEST_T').AsVariant := StrToFloat(FieldByName('FACE_TEST_T').AsVariant) / 4
      else
        FieldByName('INTV_TEST_T').Clear;
    end;
    showmessage(FieldByName('INTV_TEST_T').AsVariant);
    AutoCalcFields := True;
  end;
end;

procedure TGA2400S.bbt_sajungClick(Sender: TObject);
var
  i         : Integer;  // For loop control variable
  iCnt      : Integer;  // increment
  iRank     : Integer;  // 석차
  iPassRank : Integer;  // 마지막 합격등수
  iSajungNo : Integer;  // 모집인원수
  sPres1, sPres2, sPres3, sPres4, sPres5 : String;     // 현재값
  sNext1, sNext2, sNext3, sNext4, sNext5 : String;     // 다음값
  sString : String;
begin
  iCnt      := 1;
  iRank     := 1;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    //----------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GARECNOT03					|
    //	Description	: 면접실기시험합격예정자의 수를 채용인원테이블에서      |
    //                        조회한다.
    //	Relational Table: GARECNOT						|
    //----------------------------------------------------------------------------
    CDSet4.Close;
    CDSet4.SQL.Clear;

    sString := ' SELECT RECTNO FROM GARECNOT '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +' AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';

    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString + ' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' '
    else
      sString := sString + ' AND FIELD_CD = ''xxxx'' ';

    CDSet4.SQL.Text := sString;
    CDSet4.Open;

    if CDSet4.IsEmpty then
    begin
      ShowMessage('채용인원이 아직 확정되지않았습니다.' + #13 +
                  '채용인원등록 화면에서 확인하십시오');
      Exit;
    end
    else
      iSajungNo := CDSet4.FieldByName('RECTNO').Value;


    with CDSet1 do begin
      DisableControls;
      //동점자 사정기준 총점, 보훈여부, 면접시험, 필기시험, 연소자
      Last;
      for i := 1 to RecordCount do
      begin
        if FieldByName('INTV_TEST_T').AsString = '' then
        begin
          Edit;
          FieldByName('INTV_TEST_RKNG').Value := 9999;
          FieldByName('INTV_TEST_PASS').Value := '불합격';
          Inc(iCnt);
          if iCnt <= RecordCount then Prior;
        end
        else
        begin
          Edit;
          FieldByName('INTV_TEST_RKNG').Value := iRank;
          if iCnt < iSajungNo then
            FieldByName('INTV_TEST_PASS').Value := '합격'
          else if iCnt = iSajungNo then
          begin
            FieldByName('INTV_TEST_PASS').Value := '합격';
            iPassRank := iRank;
          end
          else
            if iRank = iPassRank then
              FieldByName('INTV_TEST_PASS').Value := '합격'
            else
              FieldByName('INTV_TEST_PASS').Value := '불합격';
          Inc(iCnt);
          if iCnt <= RecordCount then
          begin
            sPres1 := FieldByName('INTV_TEST_T').AsString;
            sPres2 := FieldByName('BOHUN_YN').AsString;
            sPres3 := FieldByName('FACE_TEST_T').AsString;
            sPres4 := FieldByName('EXM_TOTAL').AsString;
            sPres5 := FieldByName('SSN_BIRTH').AsString;
            Prior;
            sNext1 := FieldByName('INTV_TEST_T').AsString;
            sNext2 := FieldByName('BOHUN_YN').AsString;
            sNext3 := FieldByName('FACE_TEST_T').AsString;
            sNext4 := FieldByName('EXM_TOTAL').AsString;
            sNext5 := FieldByName('SSN_BIRTH').AsString;
            if ( sNext1 <> sPres1 ) or
               ( sNext2 <> sPres2 ) or
               ( sNext3 <> sPres3 ) or
               ( sNext4 <> sPres4 ) or
               ( sNext5 <> sPres5 ) then iRank := iCnt;
          end;
        end;
      end;
      EnableControls;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2400S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin

  //석차에 임시로 넣은 9999가 보이지 않게 한다.
  if CDSet1.FieldByName('INTV_TEST_RKNG').AsInteger <> 9999 then Exit;
  if Column.Field.FieldName <> 'INTV_TEST_RKNG' then Exit;

  DBGrid.Canvas.Brush.Color := clWhite;
  DBGrid.Canvas.FillRect(Rect);

end;

procedure TGA2400S.DBLCBoxJobClick(Sender: TObject);
var
   sKeyValue : String;
begin
   if (DBLCBoxJob.KeyValue <> null) then
   begin
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBoxJob.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active := True;
   end;
end;

procedure TGA2400S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxField.KeyValue := '';
end;

procedure TGA2400S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then exit;

  CDSToExcel(CDSet1);
end;


end.
