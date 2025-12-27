//------------------------------------------------------------------------------
// 프로그램명 : 채용필기시험감독자관리(GA2600S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, Spin, Grids, DBGrids, ExtCtrls, ComCtrls,
  DBGridEH, DBCtrls, Db, Variants, ADODB;

type
  TGA2600S = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label11: TLabel;
    Label10: TLabel;
    DBGridEH1: TDBGridEH;
    DBGridEH2: TDBGridEH;
    Label5: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    SpinYr: TSpinEdit;
    SpinWorkAt: TSpinEdit;
    DTPDte: TDateTimePicker;
    bbt_find: TBitBtn;
    bbt_sel: TBitBtn;
    bbt_del: TBitBtn;
    bbt_input: TBitBtn;
    bbt_save: TBitBtn;
    DBLCBoxJob: TDBLookupComboBox;
    DBLCBoxPos: TDBLookupComboBox;
    DS1: TDataSource;
    DS2: TDataSource;
    bbt_delete: TBitBtn;
    bbt_spe: TBitBtn;
    Panel1: TPanel;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    ChBoxCls: TCheckBox;
    bbt_print2: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1LuDEPT_CD: TStringField;
    CDSet2: TADOQuery;
    CDSet2LuPOSRK: TStringField;
    CDSet2LuDEPT_CD: TStringField;
    CDSet2ROOM: TStringField;
    CDSet2YR: TStringField;
    CDSet2EXP_WORKAT: TBCDField;
    CDSet2EXAM_SPVR_ID: TStringField;
    CDSet2EXM_DTE: TStringField;
    CDSet2NM: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2SPVR_CLS: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    Panel2: TPanel;
    Panel3: TPanel;
    bbt_Insa_find: TBitBtn;
    bbn_EXCEL: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_Insa_findClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure SpinYrChange(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_selClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBoxJobClick(Sender: TObject);
    procedure bbt_print2Click(Sender: TObject);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure CDSet2BeforeDelete(DataSet: TDataSet);
    procedure bbn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA2600S: TGA2600S;

implementation

uses
    GA8660B,
    GA8665B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA2600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2600S := nil;
   Action := caFree;
end;

procedure TGA2600S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2600S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
  //출력할 자료가 없으면 빠져나간다.
  if CDSet2.IsEmpty then Exit;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8660R := TGA8660R.create(Application);

    With GA8660R do begin
      QRLabelYr.Caption     := GA2600S.SpinYr.Text;
      QRLabelWorkAt.Caption := GA2600S.SpinWorkAt.Text;
      QRLabelDte.Caption    := DateToStr(GA2600S.DTPDte.Date);

      //정감독으로 선택된 직원을 Query하여 CDSet1으로 한다.
      CDSet1.Close;
      CDSet1.SQL.Clear;

      sString := ' SELECT  A.*, '
                +'    B.NM	          NM,           '
                +'    B.DEPT_CD	      DEPT_CD,      '
                +'    B.POSRK_CD	    POSRK_CD      '
                +' FROM GATSPVRT A, GAINSAMT B '
                +' WHERE A.YR = ''' + SpinYr.Text + ''' '
                +' AND A.EXP_WORKAT = ' + SpinWorkAt.Text + ''
                +' AND A.EXM_DTE = ''' + DateToStr2(DTPDte.Date) + ''' '
                +' AND A.EXAM_SPVR_ID = B.ID'
                +' AND SPVR_CLS  = ''Y'' ';
      CDSet1.SQL.Text := sString;
      CDSet1.Open;

      //정감독의 수를 리포트에 쓴다.
      QRLabelJung.Caption := IntToStr(CDSet1.RecordCount);

      //정감독으로 선택된 직원을 Query하여 CDSet2로 한다.
      sString := '';
      CDSet2.Close;
      CDSet2.SQL.Clear;

      sString := ' SELECT  A.*, '
                +'    B.NM	          NM,           '
                +'    B.DEPT_CD	      DEPT_CD,      '
                +'    B.POSRK_CD	    POSRK_CD      '
                +' FROM GATSPVRT A, GAINSAMT B '
                +' WHERE A.YR = ''' + SpinYr.Text + ''' '
                +' AND	A.EXP_WORKAT = ' + SpinWorkAt.Text + ''
                +' AND	A.EXM_DTE = ''' + DateToStr2(DTPDte.Date) + ''' '
                +' AND	A.EXAM_SPVR_ID = B.ID'
                +' AND SPVR_CLS  IS NULL ';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

      //부감독의 수를 리포트에 쓴다.
      QRLabelBu.Caption   := IntToStr(CDSet2.RecordCount);

      //정감독의 레코드 수가 부감독의 레코드 수보다 클 때, QuickRep1의 DataSet을
      //정감독의 것(GA8660.CDSet1)으로 바꾼다.
      //그래야만 Record가 Truncation되는 것을 방지할 수 있다.
      if CDSet1.RecordCount > CDSet2.RecordCount then
        QuickRep1.DataSet := CDSet1;

       Screen.Cursor := crDefault ;//모래시계끝

       QuickRep1.preview;
       Free;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA2600S.bbt_Insa_findClick(Sender: TObject);
var
  sString : String;
begin
  //조회조건이 부족하면 조회조건을 선택하도록 Message를 준 후, 빠져나온다.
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
    //	RPC Name	: gaa_sel_GAINSAMT01					|
    //	Description	: 필기시험감독대상자를 직원테이블에서 조회해온다.	|
    //	Relational Table: GAINSAMT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT ID, NM, DEPT_CD, POSRK_CD '
              +' FROM GAINSAMT '
              +' WHERE JOBTYPE_CD = ''' + DBLCBoxJob.KeyValue + ''' '
              +' AND	POSRK_CD = ''' + DBLCBoxPos.KeyValue + ''' '
              +' AND RET_DTE IS NULL '
              +' AND SUSPN_FROM IS NULL';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
      ShowMessage('데아타가 없습니다.')
    else
    begin
      DBGridEH1.SetFocus;
      bbt_sel.Enabled := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2600S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATSPVRT01					|
    //	Description	: 시험감독자테이블을 조회한다.				|
    //	Relational Table: GATSPVRT						|
    //--------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT  A.*, '
              +'    B.NM	          NM,           '
              +'    B.DEPT_CD	      DEPT_CD,      '
              +'    B.POSRK_CD	    POSRK_CD      '
              +' FROM GATSPVRT A, GAINSAMT B '
              +' WHERE A.YR = ''' + SpinYr.Text + ''' '
              +' AND	A.EXP_WORKAT = ' + SpinWorkAt.Text + ''
              +' AND	A.EXM_DTE = ''' + DateToStr2(DTPDte.Date) + ''' '
              +' AND	A.EXAM_SPVR_ID = B.ID';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    CDSet2.Edit;

    if CDSet2.IsEmpty then
      ShowMessage('데아타가 없습니다.')
    else
      DBGridEH2.SetFocus;

    //버튼을 Enable시킨다.
    bbt_input.Enabled    := True;
    bbt_delete.Enabled   := True;
    bbt_save.Enabled     := True;
    bbt_print.Enabled    := True;
    bbt_print2.Enabled    := True;
    bbt_del.Enabled      := True;
    bbt_spe.Enabled      := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2600S.bbt_saveClick(Sender: TObject);
begin
  if CDSet2.State in [dsInsert, dsEdit] then
  begin
    CDSet2.Post;
    ShowMessage('저장되었습니다');
  end;
end;

procedure TGA2600S.SpinYrChange(Sender: TObject);
begin
  //년도가 바뀌면 Grid를 비운다.
  CDSet2.Active := False;

  //조회버튼만 남기고 Disable시킨다.
  bbt_input.Enabled    := False;
  bbt_delete.Enabled   := False;
  bbt_save.Enabled     := False;
  bbt_print.Enabled    := False;
  bbt_print2.Enabled    := False;
  bbt_del.Enabled      := False;
  bbt_spe.Enabled      := False;
end;

procedure TGA2600S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet2.IsEmpty then Exit;

  case MessageDlg('정말로 삭제하시겠습니까?', mtConfirmation,
           [mbYes, mbNo], 0) of
    mrYes :
    begin
      CDset2.Delete;
      ShowMessage('삭제되었습니다');
    end
  end;
end;

procedure TGA2600S.bbt_selClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then Exit;

  Try
    Screen.Cursor := crHourGlass;

    if CDSet2.State = dsInactive then
    begin
      ShowMessage('원하는 년도와 차수에 이미 선정된' + #13 +
                  '감독자가 있는지 조회 후 대상자를' + #13 +
                  '선정하세요');
      Exit;
    end;

    //대상자 중에서 선택한 사람을 감독자선정 Grid로 옮긴다.
    //이미 선정된 직원이 있으면 Message를 주고 빠져나온다.
    showmessage(CDSet1.FieldByName('ID').AsString);
    if CDSet2.Locate('EXAM_SPVR_ID', CDSet1.FieldByName('ID').AsString, []) then
    begin
      ShowMessage('이미 선정된 직원입니다.');
      Exit;
    end;

    //먼저 빈 레코드를 하나 추가한다.
    CDSet2.Append;

    CDSet2.FieldByName('EXAM_SPVR_ID').Value := CDSet1.FieldByName('ID').AsString;
    CDSet2.FieldByName('NM').Value           := CDSet1.FieldByName('NM').AsString;
    CDSet2.FieldByName('DEPT_CD').Value      := CDSet1.FieldByName('DEPT_CD').AsString;
    CDSet2.FieldByName('POSRK_CD').Value     := CDSet1.FieldByName('POSRK_CD').AsString;
    CDSet2.FieldByName('YR').Value           := SpinYr.Text;
    CDSet2.FieldByName('EXP_WORKAT').Value   := SpinWorkAt.Text;
    CDSet2.FieldByName('EXM_DTE').Value      := DateToStr2(DTPDte.Date);

    if  ChBoxCls.State =  cbchecked then
       CDSet2.FieldByName('SPVR_CLS').Value  := 'Y';

    CDSet2.Post;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2600S.bbt_inputClick(Sender: TObject);
begin
//새로운 페코드를 하나 추가한다.
  CDSet2.Append;
end;

procedure TGA2600S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  DTPDte.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  
  //조회버튼만 남기고 Disable시킨다.
  bbt_input.Enabled    := False;
  bbt_delete.Enabled   := False;
  bbt_save.Enabled     := False;
  bbt_print.Enabled    := False;
  bbt_print2.Enabled    := False;
  bbt_sel.Enabled      := False;
  bbt_del.Enabled      := False;
  bbt_spe.Enabled      := False;
end;

procedure TGA2600S.DBLCBoxJobClick(Sender: TObject);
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

procedure TGA2600S.bbt_print2Click(Sender: TObject);
var
  sString : String;
begin
  if CDSet2.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8665R := TGA8665R.create(Application);

    With GA8665R do begin
      QRLabelYr.Caption     := GA2600S.SpinYr.Text;
      QRLabelWorkAt.Caption := GA2600S.SpinWorkAt.Text;
      QRLabelDte.Caption    := DateToStr(GA2600S.DTPDte.Date);

      //정감독으로 선택된 직원을 Query하여 CDSet1으로 한다.
      CDSet1.Close;
      CDSet1.SQL.Clear;

      sString := ' SELECT  A.*, '
                +'    B.NM	          NM,           '
                +'    B.DEPT_CD	      DEPT_CD,      '
                +'    B.POSRK_CD	    POSRK_CD      '
                +' FROM GATSPVRT A, GAINSAMT B '
                +' WHERE A.YR = ''' + SpinYr.Text + ''' '
                +' AND A.EXP_WORKAT = ' + SpinWorkAt.Text + ''
                +' AND A.EXM_DTE = ''' + DateToStr2(DTPDte.Date) + ''' '
                +' AND A.EXAM_SPVR_ID = B.ID'
                +' AND SPVR_CLS  = ''Y'' ';
      CDSet1.SQL.Text := sString;
      CDSet1.Open;

      //정감독의 수를 리포트에 쓴다.
      QRLabelJung.Caption := IntToStr(CDSet1.RecordCount);

      //정감독으로 선택된 직원을 Query하여 CDSet2로 한다.
      sString := '';
      CDSet2.Close;
      CDSet2.SQL.Clear;

      sString := ' SELECT  A.*, '
                +'    B.NM	          NM,           '
                +'    B.DEPT_CD	      DEPT_CD,      '
                +'    B.POSRK_CD	    POSRK_CD      '
                +' FROM GATSPVRT A, GAINSAMT B '
                +' WHERE A.YR = ''' + SpinYr.Text + ''' '
                +' AND	A.EXP_WORKAT = ' + SpinWorkAt.Text + ''
                +' AND	A.EXM_DTE = ''' + DateToStr2(DTPDte.Date) + ''' '
                +' AND	A.EXAM_SPVR_ID = B.ID'
                +' AND SPVR_CLS  IS NULL ';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;
      //부감독의 수를 리포트에 쓴다.
      QRLabelBu.Caption  := IntToStr(CDSet2.RecordCount);

      //정감독의 레코드 수가 부감독의 레코드 수보다 클 때, QuickRep1의 DataSet을
      //정감독의 것(GA8660.CDSet1)으로 바꾼다.
      //그래야만 Record가 Truncation되는 것을 방지할 수 있다.
      if CDSet1.RecordCount > CDSet2.RecordCount then
        QuickRep1.DataSet := CDSet1;

      Screen.Cursor := crDefault ;//모래시계끝

      QuickRep1.preview;
      Free;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA2600S.CDSet2BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('EDIT_ID').Value := s_UserID;
    CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

    if CDSet2.State in [DsInsert] then
       iResult := FAllTableFieldInsertQuery_I(CDSet2,'GATSPVRT')
    else if CDSet2.State in [DsEdit] then
       iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GATSPVRT');

    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;  //모래시계끝
  end;
end;

procedure TGA2600S.CDSet2BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet2,'GATSPVRT');
    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2600S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet2.IsEmpty then   exit;


  CDSToExcel(CDSet2);
end;

end.
