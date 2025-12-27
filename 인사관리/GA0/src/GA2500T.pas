//------------------------------------------------------------------------------
// 프로그램명 : 채용합격자조회(GA2500S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, Mask, Spin, DBGrids, Db, DBClient,
  DBCtrls, Variants, ADODB;

type
  TGA2500S = class(TForm)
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
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    bbt_find: TBitBtn;
    CDSet005: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    BCDField1: TBCDField;
    StringField5: TStringField;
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
    Panel2: TPanel;
    Label6: TLabel;
    cbxIpass: TComboBox;
    Label8: TLabel;
    cbxPpass: TComboBox;
    bbn_EXCEL: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1TitleClick(Column: TColumn);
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
  GA2500S: TGA2500S;

implementation

uses
    GADMCOT,
    GA8670B,
    mUtils
    ;

{$R *.DFM}

procedure TGA2500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2500S := nil;
   Action := caFree;
end;

procedure TGA2500S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2500S.FormShow(Sender: TObject);
begin
   CDSet005.Active := False;    // 채용직종만 조회
   CDSet005.Active := True;

   SpinYr.SetFocus;
   bbt_print.Enabled  := False;
end;

procedure TGA2500S.bbt_findClick(Sender: TObject);
var
  sString : String;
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

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GATESTET04					|
    //	Description	: 합격자조회를 위해 응시자테이블을 조회한다.		|
    //	Relational Table: GATESTET						|
    //------------------------------------------------------------------------------+
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GATESTET '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND EXP_WORKAT = ' + SpinWorkAt.Text + ' '
              +' AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' ';

    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString + ' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    if cbxIpass.Text = '합격' then
      sString := sString + ' AND INTV_TEST_PASS = ''합격'' '
    else if cbxIpass.Text = '불합격' then
      sString := sString + ' AND INTV_TEST_PASS = ''불합격'' ';

    if cbxPpass.Text = '합격' then
      sString := sString + ' AND PTEST_PASSYN = ''Y'' '
    else if cbxPpass.Text = '불합격' then
      sString := sString + ' AND PTEST_PASSYN = ''N'' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      bbt_print.Enabled  := False;
      ShowMessage('데이타가 없습니다.');
    end
    else
    begin
      DBGrid1.SetFocus;
      bbt_print.Enabled  := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2500S.bbt_printClick(Sender: TObject);
begin
  //출력할 자료가 없으면 빠져나간다.
  if CDSet1.IsEmpty then
    Exit;

  GA8670R := TGA8670R.create(Application);

  GA8670R.qlbl_YR.Caption         :=  SpinYr.Text;
  GA8670R.qlbl_EXP_WORKAT.Caption :=  SpinWorkAt.Text;
  GA8670R.qlbl_JOBTYPE.Caption    :=  DBLCBoxJob.Text;
  GA8670R.qlbl_FIELD.Caption      :=  DBLCBoxField.Text;
  GA8670R.qlbl_POSRK.Caption      :=  DBLCBoxPos.Text;

  GA8670R.QuickRep1.preview;
  GA8670R.Free;
end;

procedure TGA2500S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  //석차에 임시로 넣은 9999가 보이지 않게 한다.
  if CDSet1.FieldByName('INTV_TEST_RKNG').AsString <> '9999' then Exit;
  if Column.Field.FieldName <> 'INTV_TEST_RKNG' then Exit;

  DBGrid1.Canvas.Brush.Color := clWhite;
  DBGrid1.Canvas.FillRect(Rect);
end;

procedure TGA2500S.DBGrid1TitleClick(Column: TColumn);
begin
{  if ( not Column.Field.Calculated ) and
     ( not Column.Field.Lookup     ) then
    CDSet1.IndexFieldNames := Column.Field.FieldName; }
end;

procedure TGA2500S.DBLCBoxJobClick(Sender: TObject);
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

procedure TGA2500S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBoxField.KeyValue := '';
end;

procedure TGA2500S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);
end;



end.
