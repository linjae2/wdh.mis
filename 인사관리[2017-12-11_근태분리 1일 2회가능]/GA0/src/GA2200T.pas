//------------------------------------------------------------------------------
// 프로그램명 : 채용응시자관리(GA2200S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Mask, ExtCtrls, Spin, Grids, DBGrids,
  DBGridEH, DBCtrls, Db, Variants, ADODB;

type
  TGA2200S = class(TForm)
    Panel3: TPanel;
    Label4: TLabel;
    EditNm: TEdit;
    Label5: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    DBGridEH1: TDBGridEH;
    Label9: TLabel;
    MaskEditSn: TMaskEdit;
    Label12: TLabel;
    DBLCBoxJob: TDBLookupComboBox;
    Label13: TLabel;
    DBLCBoxField: TDBLookupComboBox;
    Label14: TLabel;
    DBLCBoxPos: TDBLookupComboBox;
    Label1: TLabel;
    SpinYr: TSpinEdit;
    Label10: TLabel;
    SpinWorkAt: TSpinEdit;
    DBLCBoxSchool: TDBLookupComboBox;
    DBLCBoxSubject: TDBLookupComboBox;
    DBLCBoxNec: TDBLookupComboBox;
    DBLCBoxSelect: TDBLookupComboBox;
    DBLCBoxEng: TDBLookupComboBox;
    Label2: TLabel;
    CBoxBohun: TComboBox;
    StatusBar1: TStatusBar;
    MaskEditNo: TMaskEdit;
    CBoxAddpts: TComboBox;
    DS1: TDataSource;
    bbt_input: TBitBtn;
    cbb_School: TComboBox;
    cbb_Subject: TComboBox;
    DS12: TDataSource;
    bbt_clear: TBitBtn;
    DS005: TDataSource;
    CDSet1: TADOQuery;
    CDSet1LuENG: TStringField;
    CDSet1LuSELECT: TStringField;
    CDSet1LuNEC: TStringField;
    CDSet1LuSUBJECT: TStringField;
    CDSet1LuSCHOOL: TStringField;
    CDSet1LuJOBTYPE: TStringField;
    CDSet1LuFIELD: TStringField;
    CDSet1LuPOSRK: TStringField;
    CDSet1Ca_NO: TIntegerField;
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
    CDSet12: TADOQuery;
    CDSet005: TADOQuery;
    CDSet005CCD: TStringField;
    CDSet005CODEGUBN: TStringField;
    CDSet005CODNAME: TStringField;
    CDSet005ETC: TStringField;
    CDSet005YN: TStringField;
    CDSet005SORT: TBCDField;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbn_EXCEL: TBitBtn;
    Panel2: TPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure SpinYrChange(Sender: TObject);
    procedure SpinWorkAtChange(Sender: TObject);
    procedure DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxJobClick(Sender: TObject);
    procedure DBLCBoxJobKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxPosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxSchoolEnter(Sender: TObject);
    procedure DBLCBoxSubjectEnter(Sender: TObject);
    procedure cbb_SchoolExit(Sender: TObject);
    procedure cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_SubjectExit(Sender: TObject);
    procedure cbb_SubjectKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGridEH1DblClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure DBLCBoxNecKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxSelectKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxEngKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CBoxBohunKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CBoxAddptsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
    st_SchoolCd : TStringList;
  public
    { Public declarations }
  end;

var
  GA2200S: TGA2200S;

implementation

uses
    GADMCOT,
    GA8602B,
    GA2210T,
    mUtils
    ;

{$R *.DFM}

procedure TGA2200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2200S := nil;
   Action := caFree;
end;

procedure TGA2200S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2200S.FormCreate(Sender: TObject);
begin
  st_SchoolCd := TStringList.Create;
end;

procedure TGA2200S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet005.Active := False;    // 채용직종만 조회
    CDSet005.Active := True;

    with GADMCOS do
    begin
      CDSet001.Active := False;
      CDSet001.Active := True;
      CDSet006.Active := False;
      CDSet006.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;
      CDSet023.Active := False;
      CDSet023.Active := True;
      CDSet025.Active := False;
      CDSet025.Active := True;
      CDSet026.Active := False;
      CDSet026.Active := True;
    end;

    //조회버튼만 남기고 Disable시킨다.
    bbt_input.Enabled  := False;
    bbt_delete.Enabled := False;
    bbt_save.Enabled   := False;
    bbt_print.Enabled  := False;
    bbn_EXCEL.Enabled  := False;
    //년도에 최초 Focus를 둔다.
    SpinYr.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2200S.bbt_deleteClick(Sender: TObject);
begin
  //만약 CDSet에 레코드가 없으면 Message없이 그냥 빠져 나간다.
  if CDSet1.RecordCount = 0 then Exit;

  //삭제 전 확인하는 MessgeBox를 보여준다.
  case MessageDlg('정말로 삭제하시겠습니까?', mtConfirmation,
           [mbYes, mbNo], 0) of
    mrYes :
    begin
      CDset1.Delete;
      ShowMessage('삭제되었습니다');
      exit;
    end;
  end;
end;

procedure TGA2200S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.State in [dsInsert, dsEdit] then
  begin
    CDSet1.Post;

    //값을 입력한 후, 입력사항을 빈란으로 만들어 사용자가 다음 레코드를
    //추가할 수 있도록 준비한다.
    MaskEditNo.Text         := '';
    EditNm.Text             := '';
    MaskEditSn.Text         := '';
    DBLCBoxSchool.KeyValue  := null;

    cbb_School.Clear;
    st_SchoolCd.Clear;


    DBLCBoxSubject.KeyValue := null;
    CBoxBohun.ItemIndex := CBoxBohun.Items.IndexOf('');
    CBoxAddpts.ItemIndex := CBoxAddpts.Items.IndexOf('');
    DBLCBoxSelect.KeyValue  := null;

    ShowMessage('저장하였습니다 !');
    MaskEditNo.SetFocus;
    MaskEditNo.SelectAll;
  end;
end;

procedure TGA2200S.bbt_printClick(Sender: TObject);
begin
   //출력할 자료가 없으면 빠져나간다.
   if CDSet1.IsEmpty then Exit;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     GA8602R := TGA8602R.create(Application);

     //화면에 있는 데이타를 미리보기에서 볼수 있도록
     //리포트의 타이틀에 들어갈 년도를 넘겨준다.
     GA8602R.QRLabelYr.Caption     := SpinYr.Text;
     GA8602R.QRLabelWorkAt.Caption := SpinWorkAt.Text;

     //Grid에 있는 내용을 미리보기에서 보기위해 CDSet1의 데이타를 리포트의 CDSet1
     //으로 통채로 copy한다.
     GA8602R.CDSet1.Clone(CDSet1);
     GA8602R.CDSet1.Open;

     Screen.Cursor := crDefault ;//모래시계끝
     GA8602R.QuickRep1.preview;
     GA8602R.Free;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA2200S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATESTET01					|
    //	Description	: 응시자테이블을 조회한다.				|
    //	Relational Table: GATESTET						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * '
              +' FROM GATESTET '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND EXP_WORKAT = ' + Trim(SpinWorkAt.Text) + ' ';
    if Trim(MaskEditNo.Text) <> '' then
      sString := sString +' AND EXMNO =	''' + IntToStr(StrToInt(MaskEditNo.Text)) + ''' ';
    if Trim(DBLCBoxJob.Text) <> '' then
      sString := sString +' AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' ';
    if Trim(DBLCBoxPos.Text) <> '' then
      sString := sString +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';
    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString +' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';
    if Trim(Editnm.Text) <> '' then
      sString := sString +' AND NM LIKE ''' + Editnm.Text + '%'' ';
    if Trim(MaskEditSn.Text) <> '' then
      sString := sString +' AND SSN_BIRTH = ''' + MaskEditSn.Text + ''' ';
    if Trim(DBLCBoxSchool.Text) <> '' then
      sString := sString +' AND LST_SCHOOL_NM = ''' + DBLCBoxSchool.KeyValue + ''' ';
    if Trim(DBLCBoxSubject.Text) <> '' then
      sString := sString +' AND SUBJECT_CD = ''' + DBLCBoxSubject.KeyValue + ''' ';
    if Trim(CBoxBohun.Text) <> '' then
      sString := sString +' AND BOHUN_YN = ''' + CBoxBohun.Text + ''' ';
    if Trim(CBoxAddpts.Text) <> '' then
      sString := sString +' AND	ADDPTS = ' + CBoxAddpts.Text + ' ';
    if Trim(DBLCBoxNec.Text) <> '' then
      sString := sString +' AND	NEC_SBJT_CD = ''' + DBLCBoxNec.KeyValue + ''' ';
    if Trim(DBLCBoxSelect.Text) <> '' then
      sString := sString +' AND	SELECT_SBJT_CD = ''' + DBLCBoxSelect.KeyValue + ''' ';
    if Trim(DBLCBoxEng.Text) <> '' then
      sString := sString +' AND	ENG_SBJT_CD = ''' + DBLCBoxEng.KeyValue + ''' ';

    sString := sString + ' ORDER BY YR, EXP_WORKAT, EXMNO';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    bbt_input.Enabled  := True;

    if CDSet1.RecordCount = 0 then
    begin
      bbt_delete.Enabled := False;
      bbt_print.Enabled  := False;
      bbn_EXCEL.Enabled  := False;
      bbt_save.Enabled   := False;
      ShowMessage('데이터가 없습니다.');
    end  
    else
    begin
      bbt_delete.Enabled := True;
      bbt_print.Enabled  := True;
      bbn_EXCEL.Enabled  := True;
      bbt_save.Enabled   := True;
      DBGridEH1.SetFocus;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2200S.bbt_inputClick(Sender: TObject);
begin
   //추가할 레코드의 항목들이 모두 입력되었는지를 조사한다.
   //만약 빈 항목이 있으면 message를 주고 빠져나온다.
   if Trim(DBLCBoxJob.Text) = '' then
   begin
     ShowMessage('직종을 입력하십시오.');
     DBLCBoxJob.SetFocus;
     exit;
   end;

   if Trim(DBLCBoxPos.Text) = '' then
   begin
     ShowMessage('직급을 입력하십시오.');
     DBLCBoxPos.SetFocus;
     exit;
   end;

   if Trim(MaskEditNo.Text) = '' then
   begin
     ShowMessage('수험번호를 입력하십시오.');
     MaskEditNo.SetFocus;
     exit;
   end;

   if Trim(EditNm.Text) = '' then
   begin
     ShowMessage('성명을 입력하십시오.');
     EditNm.SetFocus;
     exit;
   end;

   if Trim(MaskEditSn.Text) = '' then
   begin
     ShowMessage('성년월일를 입력하십시오.');
     MaskEditSn.SetFocus;
     exit;
   end;

   if Trim(DBLCBoxSchool.Text) = '' then
   begin
     ShowMessage('학교명을 입력하십시오..');
     DBLCBoxSchool.SetFocus;
     exit;
   end;

   if Trim(DBLCBoxSubject.Text) = '' then
   begin
     ShowMessage('전공학과를 입력하십시오..');
     DBLCBoxSubject.SetFocus;
     exit;
   end;

   if Trim(DBLCBoxSubject.Text) = '' then
   begin
     ShowMessage('전공학과를 입력하십시오..');
     DBLCBoxSubject.SetFocus;
     exit;
   end;

   //추가하려는 레코드의 Key값을 조사하여 이미 존재하는 것이면 수정할 것인지
   //물어본다. 만약 Yes로 대답하면 기 존재하는 데이타를 지워버린다. (이후에
   //새로운 값을 저장할 수 있도록)
   if CDSet1.Locate('JOBTYPE_CD', DBLCBoxJob.KeyValue, []) then
   begin
     if CDSet1.Locate('FIELD_CD', DBLCBoxField.KeyValue, []) then
     begin
       if CDSet1.Locate('POSRK_CD', DBLCBoxPos.KeyValue, []) then
       begin
         if CDSet1.Locate('EXMNO', MaskEditNo.Text, []) then
         begin
           ShowMessage('이미 데이터가 존재합니다.');
           Exit;
         end;
       end;  
     end;
   end;  

   //Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
   //ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   with CDSet1 do
   begin
      //먼저 한 라인을 추가한다.
      Append;
      //추가된 라인에 들어갈 값들을 입력한다.
      FieldByName('YR').Value             := SpinYr.Text;
      FieldByName('EXP_WORKAT').Value     := SpinWorkAt.Text;
      FieldByName('JOBTYPE_CD').Value     := DBLCBoxJob.KeyValue;
      FieldByName('FIELD_CD').Value       := DBLCBoxField.KeyValue;
      FieldByName('POSRK_CD').Value       := DBLCBoxPos.KeyValue;
      FieldByName('EXMNO').Value          := Trim(MaskEditNo.Text);
      FieldByName('NM').Value             := EditNm.Text;
      FieldByName('SSN_BIRTH').Value      := MaskEditSn.Text;
      FieldByName('LST_SCHOOL_NM').Value  := DBLCBoxSchool.KeyValue;
      FieldByName('SUBJECT_CD').Value     := DBLCBoxSubject.KeyValue;
      FieldByName('BOHUN_YN').Value       := CBoxBohun.Text;
      if ( Trim(CBoxAddpts.Text) = '' ) then
         FieldByName('ADDPTS').Value         := '0'
      else
         FieldByName('ADDPTS').Value      := CBoxAddpts.Text;
      FieldByName('NEC_SBJT_CD').Value    := DBLCBoxNec.KeyValue;
      FieldByName('SELECT_SBJT_CD').Value := DBLCBoxSelect.KeyValue;
      FieldByName('ENG_SBJT_CD').Value    := DBLCBoxEng.KeyValue;

      bbt_save.Enabled   := True;
      //(주의) 조회시 비어있고, 최초의 테이타를 넣을 때, 미리보기에서 볼수없다.
      //그래서 Post를 해 주면 보임.
//      Post;
   end;
end;

procedure TGA2200S.SpinYrChange(Sender: TObject);
begin
  //년도가 바뀌면 Grid를 빈란으로 초기화한다.
  CDSet1.Active := False;
  //조회버튼만 남기고 Disable시킨다.
  bbt_input.Enabled  := False;
  bbt_delete.Enabled := False;
  bbt_save.Enabled   := False;
  bbt_print.Enabled  := False;

  //조회조건을 초기화한다.
  DBLCBoxJob.KeyValue     := null;
  DBLCBoxField.KeyValue   := null;
  DBLCBoxPos.KeyValue     := null;
  MaskEditNo.Text         := '';
  EditNm.Text             := '';
  MaskEditSn.Text         := '';
  DBLCBoxSchool.KeyValue  := null;
  DBLCBoxSubject.KeyValue := null;
  CBoxBohun.Text          := '';
  CBoxAddpts.Text         := '';
  DBLCBoxNec.KeyValue     := null;
  DBLCBoxSelect.KeyValue  := null;
  DBLCBoxEng.KeyValue     := null;
end;

procedure TGA2200S.SpinWorkAtChange(Sender: TObject);
begin
  //년도가 바뀌면 Grid를 빈란으로 초기화한다.
  CDSet1.Active := False;
  //조회버튼만 남기고 Disable시킨다.
  bbt_input.Enabled  := False;
  bbt_delete.Enabled := False;
  bbt_save.Enabled   := False;
  bbt_print.Enabled  := False;

  //조회조건을 초기화한다.
  DBLCBoxJob.KeyValue     := null;
  DBLCBoxField.KeyValue   := null;
  DBLCBoxPos.KeyValue     := null;
  MaskEditNo.Text         := '';
  EditNm.Text             := '';
  MaskEditSn.Text         := '';
  DBLCBoxSchool.KeyValue  := null;
  DBLCBoxSubject.KeyValue := null;
  CBoxBohun.Text          := '';
  CBoxAddpts.Text         := '';
  DBLCBoxNec.KeyValue     := null;
  DBLCBoxSelect.KeyValue  := null;
  DBLCBoxEng.KeyValue     := null;
end;

procedure TGA2200S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxField.KeyValue := '';
end;

procedure TGA2200S.DBLCBoxJobClick(Sender: TObject);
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

procedure TGA2200S.DBLCBoxJobKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxJob.KeyValue := '';
end;

procedure TGA2200S.DBLCBoxPosKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxPos.KeyValue := '';
end;

procedure TGA2200S.DBLCBoxSchoolEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (DBLCBoxSchool.Text <> '') then
      cbb_School.Text := DBLCBoxSchool.Text;

    cbb_School.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_School.SetFocus;
  end;

end;

procedure TGA2200S.DBLCBoxSubjectEnter(Sender: TObject);
begin
  if ((Sender as TDBLookupCombobox).ReadOnly = False) then
  begin
    if (DBLCBoxSubject.KeyValue <> null) then
      cbb_Subject.Text := DBLCBoxSubject.Text;

    cbb_Subject.Visible := True;
    (Sender as TDBLookupCombobox).Visible := False;
    cbb_Subject.SetFocus;
  end;
end;

procedure TGA2200S.cbb_SchoolExit(Sender: TObject);
begin
  if cbb_School.ItemIndex >= 0 then
  begin
    DBLCBoxSchool.KeyValue := st_SchoolCD[cbb_School.ItemIndex];
  end;

  cbb_School.Visible := False;
  DBLCBoxSchool.Visible := True;
end;

procedure TGA2200S.cbb_SchoolKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin

   if Key <> #13 then
      Exit;

   if Length(Trim(cbb_School.Text)) = 0 then
      Exit;

   if cbb_School.DroppedDown then
   begin
    //if find_School(cbb_School.ItemIndex) then
    //  cbb_School.DroppedDown := False;
   end
   else
   begin
     if (Length(Trim(cbb_School.Text)) > 0) and (Key = #13) then
     begin
       Try
         Screen.Cursor := crHourGlass;

         sText := cbb_School.Text+'%';
         cbb_School.Clear;
         st_SchoolCd.Clear;

         CDSet12.Close;
         CDSet12.SQL.Clear;

         //-------------------------------------------------------------------
         //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
         //	Description	: 공통코드테이블을 조회한다. 				|
         //	Relational Table: CCCODEST						|
         //-------------------------------------------------------------------
         sString := ' SELECT CCD, CODEGUBN, CODNAME, ETC '
                   +' FROM CCCODEST '
                   +' WHERE CODEGUBN = ''001'' '
                   +' AND CODNAME LIKE ''' + sText + ''' ';

         CDSet12.SQL.Text := sString;
         CDSet12.Open;

         CDSet12.First;
         While Not CDSet12.Eof do
         begin
           cbb_School.Items.Add(CDSet12.FieldByName('CODNAME').AsString);
           st_SchoolCd.Add(CDSet12.FieldByName('CCD').AsString);
           CDSet12.Next;
         end;

       finally
         Screen.Cursor := crDefault;
       end;
     end;

     if CDSet12.IsEmpty then
     begin
       cbb_School.Text := Copy(sText,1,Length(sText)-1);
       ShowMessage('검색대상이 없습니다 !');
       Exit;
     end;

     StrPCopy(S, cbb_School.Text);
     // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
     // index를 리턴한다
     with cbb_School do
     begin
       ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

       DBLCBoxSchool.KeyValue := st_SchoolCd[ItemIndex];
       cbb_School.Text := Items[ItemIndex];
       //find_School(ItemIndex);
     end;

     SendMessage(cbb_School.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

     Key := #0;

   end;
end;

procedure TGA2200S.cbb_SubjectExit(Sender: TObject);
begin
  if cbb_Subject.ItemIndex >= 0 then
  begin
    DBLCBoxSubject.KeyValue := st_SchoolCD[cbb_Subject.ItemIndex];
  end;

  cbb_Subject.Visible := False;
  DBLCBoxSubject.Visible := True;
end;

procedure TGA2200S.cbb_SubjectKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText, sString : String;
begin
  if Key <> #13 then
    Exit;

  if Length(Trim(cbb_Subject.Text)) = 0 then
    Exit;

  if cbb_Subject.DroppedDown then
  begin
    //if find_Subject(cbb_Subject.ItemIndex) then
    //  cbb_Subject.DroppedDown := False;
  end
  else
  begin
    if (Length(Trim(cbb_Subject.Text)) > 0) and (Key = #13) then
    begin
      Try
        Screen.Cursor := crHourGlass;

        sText := cbb_Subject.Text+'%';
        cbb_Subject.Clear;
        st_SchoolCd.Clear;

        //-------------------------------------------------------------------
        //	RPC Name	: gaa_sel_CCCODESTGASCHOLT				|
        //	Description	: 공통코드테이블을 조회한다. 				|
        //	Relational Table: CCCODEST						|
        //-------------------------------------------------------------------
        CDSet12.Close;
        CDSet12.SQL.Clear;

        sString := ' SELECT CCD, CODEGUBN, CODNAME, ETC '
                  +' FROM CCCODEST '
                  +' WHERE CODEGUBN = ''023'' '
                  +' AND CODNAME LIKE ''' + sText + ''' ';

        CDSet12.SQL.Text := sString;
        CDSet12.Open;

        CDSet12.First;
        While Not CDSet12.Eof do
        begin
          cbb_Subject.Items.Add(CDSet12.FieldByName('CODNAME').AsString);
          st_SchoolCd.Add(CDSet12.FieldByName('CCD').AsString);
          CDSet12.Next;
        end;

      finally
        Screen.Cursor := crDefault;
      end;

      if CDSet12.IsEmpty then
      begin
        cbb_Subject.Text := Copy(sText,1,Length(sText)-1);
        ShowMessage('검색대상이 없습니다 !');
        Exit;
      end;

      StrPCopy(S, cbb_Subject.Text);
      // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
      // index를 리턴한다
      with cbb_Subject do
      begin
        ItemIndex := Perform(LB_SELECTSTRING, 0, LongInt(@S));

        DBLCBoxSubject.KeyValue := st_SchoolCd[ItemIndex];
        cbb_Subject.Text := Items[ItemIndex];
        //find_Subject(ItemIndex);
      end;

      SendMessage(cbb_Subject.Handle, CB_SHOWDROPDOWN, Integer(True), 0);

      Key := #0;
    end;
  end;
end;

procedure TGA2200S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA2200S.DBGridEH1DblClick(Sender: TObject);
begin
   if (CDSet1.RecordCount = 0) then
   begin
      ShowMessage('수정할 응시자가 없습니다');
      Exit;
   end;

   //화면을 활성화
   GA2210S := TGA2210S.create(nil);
   try
     if GA2210S.showModal = mrOk then
     begin
     end;
   finally
      GA2210S.Free;
   end;

end;

procedure TGA2200S.bbt_clearClick(Sender: TObject);
begin
   MaskEditNo.Text         := '';
   EditNm.Text             := '';
   MaskEditSn.Text         := '';
   DBLCBoxJob.KeyValue     := '';
   DBLCBoxField.KeyValue   := '';
   DBLCBoxPos.KeyValue     := '';
   DBLCBoxSchool.KeyValue  := null;
   DBLCBoxSubject.KeyValue := null;
   CBoxBohun.ItemIndex     := CBoxBohun.Items.IndexOf('');
   CBoxAddpts.ItemIndex    := CBoxAddpts.Items.IndexOf('');
   DBLCBoxNec.KeyValue     := null;
   DBLCBoxSelect.KeyValue  := null;
   DBLCBoxEng.KeyValue     := null;
end;

procedure TGA2200S.DBLCBoxNecKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxNec.KeyValue := '';
end;

procedure TGA2200S.DBLCBoxSelectKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxSelect.KeyValue := '';
end;

procedure TGA2200S.DBLCBoxEngKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxEng.KeyValue := '';
end;

procedure TGA2200S.CBoxBohunKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     CBoxBohun.ItemIndex := CBoxBohun.Items.IndexOf('');
end;

procedure TGA2200S.CBoxAddptsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     CBoxAddpts.ItemIndex := CBoxAddpts.Items.IndexOf('');
end;

procedure TGA2200S.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = vk_F11)  then
  begin
    bbt_inputClick(Sender);
  end

end;

procedure TGA2200S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;


  CDSToExcel(CDSet1);

end;


end.
