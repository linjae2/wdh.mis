//------------------------------------------------------------------------------
// 프로그램명 : 채용필기시험성적관리(GA2300S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls, Grids, Spin, DBGrids, DBGridEH,
  DBCtrls, Db, Variants, ADODB;

type
  TGA2300S = class(TForm)
    DS1: TDataSource;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    Label11: TLabel;
    SpinYr: TSpinEdit;
    SpinWorkAt: TSpinEdit;
    DBLCBoxJob: TDBLookupComboBox;
    DBLCBoxField: TDBLookupComboBox;
    DBLCBoxPos: TDBLookupComboBox;
    DBGridEH1: TDBGridEH;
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
    CDSet2: TADOQuery;
    CDSet2SAJUNGNO: TBCDField;
    Panel2: TPanel;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_sajung: TBitBtn;
    bbn_EXCEL: TBitBtn;
    Label10: TLabel;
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
    CDSet1LuSCHOOL: TStringField;
    CDSet1LuSELECT: TStringField;
    CDSet1LuENG: TStringField;
    CDSet1LuNEC: TStringField;
    CDSet1CaSBJT: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_FIELD_CD: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure bbt_sajungClick(Sender: TObject);
    procedure DBGridEH1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumnEH; State: TGridDrawState);
    procedure DBLCBoxJobClick(Sender: TObject);
    procedure DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure bbn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA2300S: TGA2300S;

implementation

uses
    GA8620B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA2300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2300S := nil;
   Action := caFree;
end;

procedure TGA2300S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2300S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet005.Active := False;    // 채용직종만 조회
    CDSet005.Active := True;

    with GADMCOS do
    begin
      CDSet001.Active := False;
      CDSet001.Active := True;
      CDSet005.Active := False;
      CDSet005.Active := True;
      CDSet006.Active := False;
      CDSet006.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;
      CDSet025.Active := False;
      CDSet025.Active := True;
      CDSet026.Active := False;
      CDSet026.Active := True;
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

procedure TGA2300S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then Exit;

  Try
    Screen.Cursor := crHourGlass;

    GA8620R := TGA8620R.create(Application);

    Screen.Cursor := crDefault;
    GA8620R.QuickRep1.preview;
    GA8620R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2300S.bbt_findClick(Sender: TObject);
var
  i   : Integer;
  sNM, sString : String;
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

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATESTET02					|
    //	Description	: 응시자테이블을 조회한다.				|
    //	Relational Table: GATESTET						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GATESTET '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +' AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';

    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString +' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    DBGridEH1.Columns[10].Font.Color := clWhite;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('자료가 없습니다');
      Exit;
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
      DBGridEH1.SetFocus;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0) of
        mrYes    : Post;
        mrCancel : CanClose := False;
      end;
end;

procedure TGA2300S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.State in [dsInsert, dsEdit] then
  begin
    CDSet1.Post;
    ShowMessage('저장되었습니다');
  end;
end;

procedure TGA2300S.CDSet1CalcFields(DataSet: TDataSet);
begin
  With CDSet1 do begin
    AutoCalcFields := False;

    //시험을 모두 쳤을 때 합계와 평균을 구한다.
//    if ( FieldByName('EXM_RSLT_NEC').AsVariant    <> 0 ) and
//       ( FieldByName('EXM_RSLT_ENG').AsVariant    <> 0 ) and
//       ( FieldByName('EXM_RSLT_SELECT').AsVariant <> 0 ) then
    if ( Trim(FieldByName('EXM_RSLT_NEC').AsString)    <> '' ) and
       ( Trim(FieldByName('EXM_RSLT_ENG').AsString)    <> '' ) and
       ( Trim(FieldByName('EXM_RSLT_SELECT').AsString) <> '' ) then
    begin
      //합계를 구한다.
      FieldByName('EXM_TOTAL').AsVariant := (FieldByName('ADDPTS').AsVariant * 3.0) +
                                         FieldByName('EXM_RSLT_NEC').AsVariant +
                                         FieldByName('EXM_RSLT_ENG').AsVariant +
                                         FieldByName('EXM_RSLT_SELECT').AsVariant;

      //평균을 구한다.
      FieldByName('EXM_AVR').AsVariant := FieldByName('EXM_TOTAL').AsVariant / 3.0 ;

      //시험은 모두 쳤어도 과락(40점 미만)이 있는지 조사한다.
      if ( FieldByName('EXM_RSLT_NEC').AsVariant    < 40 ) or
         ( FieldByName('EXM_RSLT_ENG').AsVariant    < 40 ) or
         ( FieldByName('EXM_RSLT_SELECT').AsVariant < 40 ) then
        FieldByName('EXM_PASS').AsString := '과락';

      //모두 40점 이상이면 EXM_PASS를 빈란으로 만든다.
      if ( FieldByName('EXM_RSLT_NEC').AsVariant    >= 40 ) and
         ( FieldByName('EXM_RSLT_ENG').AsVariant    >= 40 ) and
         ( FieldByName('EXM_RSLT_SELECT').AsVariant >= 40 ) then
        if (FieldByName('EXM_PASS').AsString = '과락') or
              (FieldByName('EXM_PASS').AsString = '결시') then
          FieldByName('EXM_PASS').Clear;

    end
    else
    //한과목이라도 점수란이 빈란(즉, 결시)일 경우
    begin
      FieldByName('EXM_RKNG').AsVariant := 9999;     //### 4월7일날 추가###//
      FieldByName('EXM_AVR').Clear;
      FieldByName('EXM_TOTAL').Clear;
      //하나라도 시험을 치지 않은 것이 있으면 결시이다.
      FieldByName('EXM_PASS').AsString := '결시';
    end;

    //시험과목명을 하나의 String으로 만든다.
    FieldByName('CaSBJT').AsString := FieldByName('LuNEC').AsString + ',' +
                                      FieldByName('LuENG').AsString + ',' +
                                      FieldByName('LuSELECT').AsString;

    // 사정을 할 때, 수정되지 않은 Record는 그냥 건너뛰기 때문에 미리
    // 석차에 9999를 넣어둔다.
    if FieldByName('EXM_RKNG').AsVariant = 0 then
      FieldByName('EXM_RKNG').AsVariant := 9999;

    AutoCalcFields := True;
  end;
end;

procedure TGA2300S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  abort;
end;

procedure TGA2300S.bbt_sajungClick(Sender: TObject);
var
  i, IntVar : Integer;             // i : Count변수,  IntVar : 하나씩 증가됨
  fPrev, fPres : real;             // fPrev : 비교시 쓰게되는 이전값,
                                   // fPres : 비교시 쓰게되는 현재값
  iRank, iSajungNo, iRankPrev : Integer;   // iRank : 등수, iSajungNo : 합격예정수
                                           // iRankPrev : 사정을 위해 이전 석차를 받아두는 곳
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GARECNOT02					|
    //	Description	: 필기시험합격예정자의 수를 채용인원테이블에서 조회한다.|
    //	Relational Table: GARECNOT						|
    //--------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT '
              +'    RECTNO * EXM_PASSNO SAJUNGNO '
              +'  FROM GARECNOT '
              +'  WHERE YR = ''' + SpinYr.Text + ''' '
              +'  AND	EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +'  AND	JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +'  AND	POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';
        if Trim(DBLCBoxField.Text) <> '' then
         sString := sString +' AND	FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if CDSet2.IsEmpty then
    begin
      ShowMessage('채용인원이 아직 확정되지않았습니다.' + #13 +
                  '채용인원등록 화면에서 확인하십시오');
      Exit;
    end;

    //계산하는 것을 보여주지 않음
    CDSet1.DisableControls;

    //초기값을 준다.
    IntVar    := 1;
    iRank     := 1;
    iSajungNo := CDSet2.FieldByName('SAJUNGNO').Value;

  {   CDSet1.First;
     CDSet1.Edit;
     While Not CDSet1.Eof do
     begin
        //면접실기시험결과를 초기화
        CDSet1.FieldByName('INTV_TEST_PASS').Value := '';
        CDSet1.Next;
     end;
  }
    with CDSet1 do begin
      //Cursor를 가장 큰 값(맨 마지막)으로 옮긴다.
      Last;
      //Edit mode로 전환한다.
      Edit;

      //맨처음의 석차를 매긴다.
      if  (FieldByName('EXM_PASS').Value = '결시') or
          (FieldByName('EXM_PASS').Value = '과락') then
        //결시나 과락이면 등수를 임시로 9999로 가져간다.
        CDSet1.FieldByName('EXM_RKNG').Value := 9999
      else
      begin
        FieldByName('EXM_RKNG').Value := 1;
        FieldByName('EXM_PASS').Value := '합격';
      end;

      //석차를 차례로 넣는다.
      for i := 1 to ( RecordCount - 1 ) do
      begin
        CDSet1.FieldByName('INTV_TEST_PASS').Value := '';
        //fPrev를 입력받음
        fPrev := FieldByName('EXM_TOTAL').AsFloat;
        //Cursor를 이전 레코드로 옮긴다.
        Prior;
        //fPres를 입력받음
        fPres := FieldByName('EXM_TOTAL').AsFloat;
        //Edit mode로 전환한다.
        Edit;
        //결시나 과락이 아닌 사람의 석차를 계산한다.
        if ( FieldByName('EXM_PASS').AsString <> '결시' ) and
           ( FieldByName('EXM_PASS').AsString <> '과락' ) then
        begin
          //IntVar를 하나 증가시킨다.
          Inc(IntVar);

          //계가 같은 사람이 있을 경우, 석차를 입력하는 Logic.
          if fPres = fPrev then
            CDSet1.FieldByName('EXM_RKNG').Value := iRank
          else
          begin
            //석차를 입력한다.
            FieldByName('EXM_RKNG').Value := IntVar;
            iRank := IntVar;
          end;

          //사정결과를 결정한다.
          if IntVar < iSajungNo then        // 사정대상자수(SajungNo)보다 적을 경우,
            CDSet1.FieldByName('EXM_PASS').Value := '합격'
          else if IntVar = iSajungNo then  // 사정대상자수(SajungNo)와 같은 경우
          begin
            CDSet1.FieldByName('EXM_PASS').Value := '합격';
            iRankPrev := iRank;
          end
          else               //사정대상자수(SajungNo)보다는 크지만 석차가 같은 경우
          begin
            if iRank = iRankPrev then
              CDSet1.FieldByName('EXM_PASS').Value := '합격'
            else
              CDSet1.FieldByName('EXM_PASS').Value := '불합격';
          end;
        end
        else
          //결시나 과락이면 등수를 임시로 9999로 가져간다.
          CDSet1.FieldByName('EXM_RKNG').Value := 9999;
      end;
    end;

    //사정결과를 보여준다.(조회시 흰색인 것을 다시 검정으로 바꿈)
    DBGridEH1.Columns[10].Font.Color := clWindowText;
    CDSet1.EnableControls;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2300S.DBGridEH1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumnEH;
  State: TGridDrawState);
begin
   //석차에 임시로 넣은 9999가 보이지 않도록 한다.
   if (CDSet1.FieldByName('EXM_RKNG').AsInteger <> 9999) then Exit;

   if (Column.Field.FieldName <> 'EXM_RKNG') then Exit;

   DBGridEH1.Canvas.Brush.Color := clWhite;
   DBGridEH1.Canvas.FillRect(Rect);
end;

procedure TGA2300S.DBLCBoxJobClick(Sender: TObject);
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

procedure TGA2300S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxField.KeyValue := '';
end;

procedure TGA2300S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GATESTET')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GATESTET');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;  //모래시계끝
  end;
end;

procedure TGA2300S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);
end;


end.
