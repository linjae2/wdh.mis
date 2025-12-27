//------------------------------------------------------------------------------
// 프로그램명 : 임용후보자서열명부조회(GA2700S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, DBGridEH, DBCtrls, Db,
  Variants, ADODB;

type
  TGA2700S = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinYr: TSpinEdit;
    Label10: TLabel;
    DBLCBoxJob: TDBLookupComboBox;
    Label1: TLabel;
    DBLCBoxField: TDBLookupComboBox;
    Label11: TLabel;
    DBLCBoxPos: TDBLookupComboBox;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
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
    CDSet1D_RANK: TIntegerField;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1EXMNO: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1FIELD_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN_BIRTH: TStringField;
    CDSet1LST_SCHOOL_NM: TStringField;
    CDSet1INTV_TEST_RKNG: TBCDField;
    bbt_find: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    Panel2: TPanel;
    bbn_EXCEL: TBitBtn;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_printClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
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
  GA2700S: TGA2700S;

implementation

uses
    GA8680B,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA2700S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2700S := nil;
   Action := caFree;
end;

procedure TGA2700S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then Exit;

  Try
    Screen.Cursor := crHourGlass;

    Screen.Cursor := crHourGlass ;//모래시계시작
    GA8680R := TGA8680R.create(Application);

    //Grid에 있는 내용을 미리보기에서 보기위해 CDSet1의 데이타를 리포트의 CDSet1
    //으로 통채로 copy한다.
    GA8680R.CDSet1.Clone(CDSet1);
    GA8680R.CDSet1.Open;
    Screen.Cursor := crDefault ;//모래시계끝

    GA8680R.QuickRep1.preview;
    GA8680R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2700S.FormShow(Sender: TObject);
begin
   CDSet005.Active := False;    // 채용직종만 조회
   CDSet005.Active := True;

   SpinYr.SetFocus;
   bbt_print.Enabled  := False;
end;

procedure TGA2700S.bbt_findClick(Sender: TObject);
var
  i     : Integer;  // for문의 Control Varible
  iRank : Integer;  // 임용순위
  sString : String;
begin
  //변수 초기화
  iRank := 1;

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

    CDSet1.DisableControls;
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATESTET05					|
    //	Description	: 임용후보자조회를 위해 응시자테이블을 조회한다.	|
    //	Relational Table: GATESTET						|
    //--------------------------------------------------------------------------
    CDSet1.SQL.Clear;
    sString := ' SELECT             '
              +'   YR,              '
              +'   EXP_WORKAT,      '
              +'   EXMNO,           '
              +'   JOBTYPE_CD,      '
              +'   POSRK_CD,        '
              +'   FIELD_CD,        '
              +'   NM,              '
              +'   SSN_BIRTH,       '
              +'   LST_SCHOOL_NM,   '
              +'   INTV_TEST_RKNG,  '
              +'   100	D_RANK      '
              +' FROM GATESTET      '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' '
              +' AND INTV_TEST_PASS = ''Y'' ';

    if Trim(DBLCBoxField.Text) <> '' then
      sString := sString + ' AND FIELD_CD = ''' + DBLCBoxField.KeyValue + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    //데이타가 없으면 message를 준 후, 빠져나간다.
    if CDSet1.IsEmpty then
    begin
      CDSet1.EnableControls;
      bbt_print.Enabled  := False;
      ShowMessage('데이타가 없습니다.');
      Exit;
    end;

    //커서를 처음부터 EOF까지 하나씩 옮기면서 임용순서를 쓴다.
    with CDSet1 do begin
      First;
      for i := 0 to RecordCount - 1 do
      begin
        Edit;
        FieldByName('D_RANK').Value := iRank;
        if not EOF then
        begin
          Next;
          Inc(iRank);
        end
        else
          Exit;
      end;
    end;

    CDSet1.EnableControls;
    bbt_print.Enabled  := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2700S.DBLCBoxJobClick(Sender: TObject);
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

procedure TGA2700S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBoxField.KeyValue := '';
end;

procedure TGA2700S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then     exit;

  CDSToExcel(CDSet1);
end;


end.
