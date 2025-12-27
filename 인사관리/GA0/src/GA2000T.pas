//------------------------------------------------------------------------------
// 프로그램명 : 채용인원등록(GA2000S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, Spin, Buttons, ExtCtrls, Grids, DBGrids, Db, 
  DBCtrls, DBGridEH, ComCtrls, Variants, ADODB;

type
  TGA2000S = class(TForm)
    Panel3: TPanel;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinYr: TSpinEdit;
    Label3: TLabel;
    SpinWorkAt: TSpinEdit;
    GroupBox2: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    SpinNo: TSpinEdit;
    SpinPassNo: TSpinEdit;
    DBLCBoxJob: TDBLookupComboBox;
    DBLCBoxPos: TDBLookupComboBox;
    DBLCBoxField: TDBLookupComboBox;
    StatusBar1: TStatusBar;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1LuJOBTYPE: TStringField;
    CDSet1LuFIELD: TStringField;
    CDSet1LuPOSRK: TStringField;
    CDSet1CalPASSCOUNT: TIntegerField;
    Panel2: TPanel;
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbn_EXCEL: TBitBtn;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1FIELD_CD: TStringField;
    CDSet1RECTNO: TBCDField;
    CDSet1EXM_PASSNO: TBCDField;
    CDSet1RSLT_REM: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure SpinYrChange(Sender: TObject);
    procedure SpinWorkAtChange(Sender: TObject);
    procedure DBLCBoxJobClick(Sender: TObject);
    procedure DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure bbn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA2000S: TGA2000S;

implementation

uses
    GADMCOT,
    GA8601B,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA2000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2000S := nil;
   Action := caFree;
end;

procedure TGA2000S.bbt_closeClick(Sender: TObject);
begin
  close;
end;

procedure TGA2000S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet006.Active := False;
      CDSet006.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;
    end;

    //조회버튼만 남기고 Disable시킨다.
    bbt_input.Enabled    := False;
    bbt_delete.Enabled   := False;
    bbt_save.Enabled     := False;
    bbt_print.Enabled    := False;
    //입력사항은 최초에 Disable시키다.
    DBLCBoxJob.Enabled   := False;
    DBLCBoxField.Enabled := False;
    DBLCBoxPos.Enabled   := False;
    SpinNo.Enabled       := False;
    SpinPassNo.Enabled   := False;
    //Color를 회색으로 가져간다.
    DBLCBoxJob.Color     := clSilver;
    DBLCBoxField.Color   := clSilver;
    DBLCBoxPos.Color     := clSilver;
    SpinNo.Color         := clSilver;
    SpinPassNo.Color     := clSilver;
    //년도에 최초 Focus를 둔다.
    SpinYr.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2000S.bbt_inputClick(Sender: TObject);
begin
//추가할 레코드의 항목들이 모두 입력되었는지를 조사한다.
//만약 빈 항목이 있으면 message를 주고 빠져나온다.
  if ( DBLCBoxJob.Text = '' ) then
  begin
    ShowMessage('직종을 선택하십시오');
    DBLCBoxJob.SetFocus;
    Exit;
  end;

  if ( DBLCBoxPos.Text = '' ) then
  begin
    ShowMessage('직급을 선택하십시오');
    DBLCBoxPos.SetFocus;
    Exit;
  end;

//추가하려는 레코드의 Key값을 조사하여 이미 존재하는 것이면 수정할 것인지
//물어본다. 만약 Yes로 대답하면 기 존재하는 데이타를 지워버린다. (이후에
//새로운 값을 저장할 수 있도록)
  if CDSet1.Locate('YR', SpinYr.Text, []) then
  begin
    if CDSet1.Locate('EXP_WORKAT', SpinWorkAt.Text, []) then
    begin
      if CDSet1.Locate('JOBTYPE_CD', DBLCBoxJob.KeyValue, []) then
      begin
        if CDSet1.Locate('FIELD_CD', '**', []) then
        begin
          if CDSet1.Locate('POSRK_CD', DBLCBoxPos.KeyValue, []) then
          begin
            MessageDlg('이미 데이타가 존재합니다.',  mtconfirmation, [mbOk], 0);
            Exit;
          end;
        end
        else
        begin
          if CDSet1.Locate('FIELD_CD', DBLCBoxField.KeyValue, []) then
          begin
            if CDSet1.Locate('POSRK_CD', DBLCBoxPos.KeyValue, []) then
            begin
              MessageDlg('이미 데이타가 존재합니다.',  mtconfirmation, [mbOk], 0);
              Exit;
            end;
          end;
        end;
      end;
    end;    
  end;

//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
  with CDSet1 do
  begin
    //먼저 한 라인을 추가한다.
    Append;
    //추가된 라인에 들어갈 값들을 입력한다.
    FieldByName('YR').Value         := SpinYr.Text;
    FieldByName('EXP_WORKAT').Value := SpinWorkAt.Text;
    FieldByName('JOBTYPE_CD').Value := DBLCBoxJob.KeyValue;
    if ( DBLCBoxField.Text <> '' ) then
      FieldByName('FIELD_CD').Value := DBLCBoxField.KeyValue
    else
      FieldByName('FIELD_CD').Value := '****';

    FieldByName('POSRK_CD').Value   := DBLCBoxPos.KeyValue;
    FieldByName('RECTNO').Value     := SpinNo.Text;
    FieldByName('EXM_PASSNO').Value := SpinPassNo.Text;

    //(주의) 조회시 비어있고, 최초의 테이타를 넣을 때, 미리보기에서 볼수없다.
    //그래서 Post를 해 주면 보임.
//    Post;
  end;

//값을 입력한 후, 입력사항을 빈란으로 만들어 사용자가 다음 레코드를
//추가할 수 있도록 준비한다.
  DBLCBoxJob.KeyValue   := null;
  DBLCBoxField.KeyValue := null;
  DBLCBoxPos.KeyValue   := null;
end;

procedure TGA2000S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  if SpinYr.Text = '' then
  begin
    MessageDlg('년도를 입력하십시오.!', mtWarning, [mbOk], 0);
    SpinYr.SetFocus;
    Exit;
  end;

  if SpinWorkAt.Text = '' then
  begin
    MessageDlg('차수를 입력하십시오.!', mtWarning, [mbOk], 0);
    SpinWorkAt.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GARECNOT01					|
    //	Description	: 채용인원테이블을 조회한다.				|
    //	Relational Table: GARECNOT						|
    //------------------------------------------------------------------------------+
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GARECNOT  '
              +' WHERE YR = ''' + SpinYr.Text + ''' '
              +' AND	EXP_WORKAT = ' + SpinWorkAt.Text + ' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    //나머지 버튼을 Enable시킨다.
    bbt_input.Enabled    := True;
    bbt_delete.Enabled   := True;
    bbt_save.Enabled     := True;
    bbt_print.Enabled    := True;

    //입력사항을 Enable시키다.
    DBLCBoxJob.Enabled   := True;
    DBLCBoxField.Enabled := True;
    DBLCBoxPos.Enabled   := True;
    SpinNo.Enabled       := True;
    SpinPassNo.Enabled   := True;
    //Color를 흰색으로 가져간다.
    DBLCBoxJob.Color     := clWhite;
    DBLCBoxField.Color   := clWhite;
    DBLCBoxPos.Color     := clWhite;
    SpinNo.Color         := clWhite;
    SpinPassNo.Color     := clWhite;

    if CDSet1.IsEmpty then
      ShowMessage('데아타가 없습니다.')
    else
      DBGridEH1.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2000S.bbt_deleteClick(Sender: TObject);
begin
//만약 CDSet에 레코드가 없으면 Message없이 그냥 빠져 나간다.
  if CDSet1.RecordCount = 0 then Exit;

  //삭제 전 확인하는 MessgeBox를 보여준다.
  case MessageDlg('정말로 삭제하시겠습니까?', mtConfirmation,
           [mbYes, mbNo], 0) of
    mrYes : CDset1.Delete;
  end;
end;

procedure TGA2000S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.State in [DsInsert,DsEdit] then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA2000S.CDSet1CalcFields(DataSet: TDataSet);
begin
  //채용인원과 필기시험합격자배수를 곱하여 합격자수를 구한다.
  with CDSet1 do
    FieldByName('CalPASSCOUNT').Value :=
      FieldByName('RECTNO').Value * FieldByName('EXM_PASSNO').Value
end;

procedure TGA2000S.bbt_printClick(Sender: TObject);
begin
   //출력할 자료가 없으면 빠져나간다.
  if CDSet1.IsEmpty then Exit;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8601R := TGA8601R.create(Application);

    GA8601R.QRLabelYr.Caption     := SpinYr.Text;
    GA8601R.QRLabelWorkAt.Caption := SpinWorkAt.Text;
    GA8601R.CDSet1.Clone(CDSet1);
    GA8601R.CDSet1.Open;

    Screen.Cursor := crDefault ;//모래시계끝
    GA8601R.QuickRep1.preview;
    GA8601R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA2000S.SpinYrChange(Sender: TObject);
begin
  //년도가 바뀌면 Grid를 빈란으로 초기화한다.
  CDSet1.Active := False;

  //조회버튼만 남기고 Disable시킨다.
  bbt_input.Enabled     := False;
  bbt_delete.Enabled    := False;
  bbt_save.Enabled      := False;
  bbt_print.Enabled     := False;

  //조회조건을 초기화한다.
  DBLCBoxJob.KeyValue   := null;
  DBLCBoxField.KeyValue := null;
  DBLCBoxPos.KeyValue   := null;
  SpinNo.Text           := '1';
  SpinPassNo.Text       := '1';

end;

procedure TGA2000S.SpinWorkAtChange(Sender: TObject);
begin
  //차수가 바뀌면 Grid를 빈란으로 초기화한다.
  CDSet1.Active := False;
  //조회버튼만 남기고 Disable시킨다.
  bbt_input.Enabled     := False;
  bbt_delete.Enabled    := False;
  bbt_save.Enabled      := False;
  bbt_print.Enabled     := False;

  //조회조건을 초기화한다.
  DBLCBoxJob.KeyValue   := null;
  DBLCBoxField.KeyValue := null;
  DBLCBoxPos.KeyValue   := null;
  SpinNo.Text           := '1';
  SpinPassNo.Text       := '1';

end;

procedure TGA2000S.DBLCBoxJobClick(Sender: TObject);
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

procedure TGA2000S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBoxField.KeyValue := '';
end;

procedure TGA2000S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_ID').Value  := s_UserId;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GARECNOT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GARECNOT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2000S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GARECNOT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA2000S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);
end;



end.
