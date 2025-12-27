//------------------------------------------------------------------------------
// 프로그램명 : 주차차량 쿠폰관리(GA9420S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9420T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls, Spin,
  DBCtrls, ADODB;

type
  TGA9420S = class(TForm)
    Panel3: TPanel;
    bbt_find1: TBitBtn;
    DTP1: TDateTimePicker;
    DBGrid1: TDBGrid;
    Label12: TLabel;
    DS1: TDataSource;
    DS2: TDataSource;
    se_Year: TSpinEdit;
    Label1: TLabel;
    se_Month: TSpinEdit;
    Label2: TLabel;
    Label3: TLabel;
    ltbx_CarRegNo: TListBox;
    ltbx_Cnt: TListBox;
    BitBtn2: TBitBtn;
    DBNavigator1: TDBNavigator;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Ca_NM: TStringField;
    CDSet1CAR_REGNO: TStringField;
    CDSet1DTE: TStringField;
    CDSet1CNT: TStringField;
    CDSet1ID: TStringField;
    CDSet1CAR_NO: TStringField;
    CDSet1CAR_TYPE_NM: TStringField;
    CDSet1CAR_COLOR: TStringField;
    CDSet1NM: TStringField;
    CDSet1NEMP_DEPT_NM: TStringField;
    CDSet1NEMP_SSN: TStringField;
    CDSet1NEMP_TEL: TStringField;
    CDSet1REGDTE: TStringField;
    CDSet1DUE_DTE: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1INSA_NM: TStringField;
    CDSet1INSA_SSN: TStringField;
    CDSet1INTEL: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_POSRK_CD: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2CAR_REGNO: TStringField;
    CDSet2ID: TStringField;
    CDSet2CAR_NO: TStringField;
    CDSet2CAR_TYPE_NM: TStringField;
    CDSet2CAR_COLOR: TStringField;
    CDSet2NM: TStringField;
    CDSet2NEMP_DEPT_NM: TStringField;
    CDSet2NEMP_SSN: TStringField;
    CDSet2NEMP_TEL: TStringField;
    CDSet2REGDTE: TStringField;
    CDSet2DUE_DTE: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2INSA_NM: TStringField;
    CDSet2INSA_SSN: TStringField;
    CDSet2INTEL: TStringField;
    CDSet1NO: TBCDField;
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_input: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_find1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DTP1KeyPress(Sender: TObject; var Key: Char);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure CDSet1CAR_REGNOChange(Sender: TField);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1CNTChange(Sender: TField);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure se_YearChange(Sender: TObject);
    procedure se_MonthChange(Sender: TObject);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    nCnt : Integer;
    procedure ReadOnly_True;
    procedure ReadOnly_False;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9420S: TGA9420S;

implementation

uses
     GA9401T,
     GA9420B,
     GADMCOT,
     PCLASS2,
     mUtils
     ;

{$R *.DFM}


procedure TGA9420S.FormCreate(Sender: TObject);
var
  sDate : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      se_Year.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
      se_Month.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
    end;

    bbt_find1Click(Sender);

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA9420S.bbt_saveClick(Sender: TObject);
begin
  With CDSet1 do
  begin
    Post;
    ShowMessage('저장되었습니다 !');
  end;
end;

procedure TGA9420S.bbt_deleteClick(Sender: TObject);
var
  nIndex,Cnt : Integer;
  iResult : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  nIndex := ltbx_CarRegNo.Items.IndexOf(CDSet1.FieldByName('CAR_REGNO').AsString);
  if nIndex >= 0 then
  begin
    Cnt := StrToInt(ltbx_Cnt.Items[nIndex]);
    Cnt := Cnt-CDSet1.FieldByName('CNT').AsInteger;

    ltbx_Cnt.Items[nIndex] := IntToStr(Cnt);
  end;

  With CDSet1 do
  begin
    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAVEHCMT');

    if iResult = 'OK' then CDSet1.Delete;
    ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA9420S.bbt_find1Click(Sender: TObject);
var
  sDate, sString : String;
  nIndex,Cnt : Integer;
begin
  with CDSet1 do
  begin
    if (Modified) Or ( State in [dsEdit, dsInsert] ) then
    begin
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                       [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : bbt_saveClick(Sender);
          mrCancel : Exit;
        end;
    end;
  end;

  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    sDate := se_Year.Text;
    if (se_Month.Value < 10) then
      sDate := sDate+'0'+se_Month.Text
    else
      sDate := sDate+se_Month.Text;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCMT					|
    //	Description	: 차량쿠폰테이블을 조회한다.				|
    //	Relational Table: GAVEHCMT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT                            '
              +'    C.*,                           '
              +'    A.ID		ID,                    '
              +'    A.CAR_NO	CAR_NO,              '
              +'    A.CAR_TYPE_NM	CAR_TYPE_NM,     '
              +'    A.CAR_COLOR	CAR_COLOR,         '
              +'    A.NM		NM,			               '
              +'    A.NEMP_DEPT_NM	NEMP_DEPT_NM,  '
              +'    A.NEMP_SSN	NEMP_SSN,          '
              +'    A.NEMP_TEL	NEMP_TEL,          '
              +'    A.REGDTE	REGDTE,              '
              +'    A.DUE_DTE	DUE_DTE,             '
              +'    A.EDIT_DTE	EDIT_DTE,          '
              +'    A.EDIT_ID	EDIT_ID,             '
              +'    B.JOBTYPE_CD	JOBTYPE_CD,      '
              +'    B.POSRK_CD	POSRK_CD,          '
              +'    B.DEPT_CD	DEPT_CD,             '
              +'    B.NM		INSA_NM,               '
              +'    B.SSN		INSA_SSN,              '
              +'    B.INTEL		INTEL                '
              +'  FROM GAVEHCMT C, GAVEHCLT A, GAINSAMT B '
              +'  WHERE C.DTE LIKE ''' + sDate + '%'' '
              +'  AND C.CAR_REGNO *= A.CAR_REGNO '
              +'  AND A.ID *= B.ID               '
              +'  ORDER BY CONVERT(INTEGER, C.CAR_REGNO), C.DTE DESC';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    ltbx_CarRegNo.Clear;
    ltbx_Cnt.Clear;

    if (CDSet1.IsEmpty) and (Sender is TBitBtn) then
    begin
      ShowMessage('자료가 없습니다 !');
      Exit;
    end;

    with CDSet1 do
    begin
      DisableControls;

      While Not Eof do
      begin
        nIndex := ltbx_CarRegNo.Items.IndexOf(FieldByName('CAR_REGNO').AsString);
        if nIndex >= 0 then
        begin
          Cnt := StrToInt(ltbx_Cnt.Items[nIndex]);
          Cnt := FieldByName('CNT').AsInteger+Cnt;
          ltbx_Cnt.Items[nIndex] := IntToStr(Cnt);
        end
        else
        begin
          if Length(FieldByName('CNT').AsString) = 0 then
          begin
            ltbx_Cnt.Items.Add('0');
          end
          else
          begin
            ltbx_Cnt.Items.Add(FieldByName('CNT').AsString);
          end;
          ltbx_CarRegNo.Items.Add(FieldByName('CAR_REGNO').AsString);
        end;
        Next;
      end;
      First;
      EnableControls;
    end;

    sString := '';
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT                            '
              +'    C.*,                           '
              +'    A.ID		ID,                    '
              +'    A.CAR_NO	CAR_NO,              '
              +'    A.CAR_TYPE_NM	CAR_TYPE_NM,     '
              +'    A.CAR_COLOR	CAR_COLOR,         '
              +'    A.NM		NM,			               '
              +'    A.NEMP_DEPT_NM	NEMP_DEPT_NM,  '
              +'    A.NEMP_SSN	NEMP_SSN,          '
              +'    A.NEMP_TEL	NEMP_TEL,          '
              +'    A.REGDTE	REGDTE,              '
              +'    A.DUE_DTE	DUE_DTE,             '
              +'    A.EDIT_DTE	EDIT_DTE,          '
              +'    A.EDIT_ID	EDIT_ID,             '
              +'    B.JOBTYPE_CD	JOBTYPE_CD,      '
              +'    B.POSRK_CD	POSRK_CD,          '
              +'    B.DEPT_CD	DEPT_CD,             '
              +'    B.NM		INSA_NM,               '
              +'    B.SSN		INSA_SSN,              '
              +'    B.INTEL		INTEL                '
              +' FROM GAVEHCMT C, GAVEHCLT A, GAINSAMT B '
              +' WHERE C.DTE LIKE ''' + sDate + '%'' '
              +' AND C.DTE = ''' + DateToStr2(DTP1.Date) + ''' '
              +' AND C.CAR_REGNO *= A.CAR_REGNO    '
              +' AND A.ID *= B.ID                  '
              +' ORDER BY C.CAR_REGNO,C.DTE DESC';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    CDSet1.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9420S.DTP1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_find1Click(Sender);
  end;
end;

procedure TGA9420S.DTP1CloseUp(Sender: TObject);
begin
  bbt_find1Click(Sender);
end;

procedure TGA9420S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   try
     if Key = #13 then
     begin
       Key := #0;
       with TDBGrid(Sender) do
       begin
         if SelectedIndex = (FieldCount -1) then
           SelectedIndex := 0
         else if SelectedIndex = 1 then
           SelectedIndex := 0
         else
           SelectedIndex := SelectedIndex + 1;

         if (SelectedIndex = 1) and (Columns[1].ReadOnly) then
         begin
           SelectedIndex := 0;
         end;
       end;
     end;
   finally
   end;
end;

procedure TGA9420S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    Exit;
  end;

  CDSet1.Append;
  DBGrid1.SelectedIndex := 0;
  DBGrid1.SetFocus;
end;

procedure TGA9420S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  with CDSet1 do
  begin
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
    begin
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                       [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : bbt_saveClick(Sender);
          mrCancel : Exit;
        end;
    end;
  end;

  GA9420S := nil;
  Action := caFree;
end;

procedure TGA9420S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9420S.CDSet1CAR_REGNOChange(Sender: TField);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //----------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCMT9420					|
    //	Description	: 차량쿠폰테이블을 조회한다.				|
    //	Relational Table: GAVEHCMT						|
    //----------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT '
              +'    A.CAR_REGNO	CAR_REGNO,        '
              +'    A.ID		ID,                   '
              +'    A.CAR_NO	CAR_NO,             '
              +'    A.CAR_TYPE_NM	CAR_TYPE_NM,    '
              +'    A.CAR_COLOR	CAR_COLOR,        '
              +'    A.NM		NM,                   '
              +'    A.NEMP_DEPT_NM	NEMP_DEPT_NM, '
              +'    A.NEMP_SSN	NEMP_SSN,         '
              +'    A.NEMP_TEL	NEMP_TEL,         '
              +'    A.REGDTE	REGDTE,             '
              +'    A.DUE_DTE	DUE_DTE,            '
              +'    A.EDIT_DTE	EDIT_DTE,         '
              +'    A.EDIT_ID	EDIT_ID,            '
              +'    B.JOBTYPE_CD	JOBTYPE_CD,     '
              +'    B.POSRK_CD	POSRK_CD,         '
              +'    B.DEPT_CD	DEPT_CD,            '
              +'    B.NM		INSA_NM,              '
              +'    B.SSN		INSA_SSN,             '
              +'    B.INTEL		INTEL               '
              +' FROM GAVEHCLT A, GAINSAMT B      '
              +' WHERE A.CAR_REGNO = ''' + CDSet1.FieldByName('CAR_REGNO').Value + ''' '
              +' AND A.ID *= B.ID ';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if CDSet2.IsEmpty then
    begin
      ShowMessage('차량관리에 등록되지 않은 차량번호입니다 !');
      ReadOnly_True;
      CDSet1.Cancel;
      CDSet1.Append;

      DBGrid1.SelectedIndex := 0;
      DBGrid1.SetFocus;
      Exit;
    end;

    ReadOnly_False;

    //인사사항조회
    CDSet1.FieldByName('ID').Value         := CDSet2.FieldByName('ID').Value;
    CDSet1.FieldByName('JOBTYPE_CD').Value := CDSet2.FieldByName('JOBTYPE_CD').Value;
    CDSet1.FieldByName('CAR_NO').Value     := CDSet2.FieldByName('CAR_NO').Value;
    CDSet1.FieldByName('CAR_TYPE_NM').Value:= CDSet2.FieldByName('CAR_TYPE_NM').Value;
    CDSet1.FieldByName('CAR_COLOR').Value  := CDSet2.FieldByName('CAR_COLOR').Value;
    CDSet1.FieldByName('NM').Value         := CDSet2.FieldByName('NM').Value;
    CDSet1.FieldByName('INSA_NM').Value    := CDSet2.FieldByName('INSA_NM').Value;
    CDSet1.FieldByName('DTE').Value        := DateToStr2(DTP1.Date);
    CDSet1.FieldByName('REGDTE').Value     := CDSet2.FieldByName('REGDTE').Value;
    CDSet1.FieldByName('DUE_DTE').Value    := CDSet2.FieldByName('DUE_DTE').Value;

    with DBGrid1 do
    begin
      SelectedIndex := 1;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9420S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ID').AsString) > 0 then
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('INSA_NM').AsString;
  end
  else
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('NM').AsString;
  end;
end;

procedure TGA9420S.ReadOnly_True;
begin
  DBGrid1.Columns[1].ReadOnly := True;
  DBGrid1.Columns[2].ReadOnly := True;
  DBGrid1.Columns[3].ReadOnly := True;
end;

procedure TGA9420S.ReadOnly_False;
begin
  DBGrid1.Columns[1].ReadOnly := False;
  DBGrid1.Columns[2].ReadOnly := False;
  DBGrid1.Columns[3].ReadOnly := False;
end;

procedure TGA9420S.CDSet1CNTChange(Sender: TField);
var
  nIndex,Cnt : Integer;
begin
  try
    nIndex := ltbx_CarRegNo.Items.IndexOf(CDSet1.FieldByName('CAR_REGNO').AsString);
    if nIndex >= 0 then
    begin
      if nCnt <> CDSet1.FieldByName('CNT').AsInteger then
      begin
        Cnt := StrToInt(ltbx_Cnt.Items[nIndex])-nCnt;
        nCnt := CDSet1.FieldByName('CNT').AsInteger;
      end
      else
        Cnt := StrToInt(ltbx_Cnt.Items[nIndex]);

      Cnt := CDSet1.FieldByName('CNT').AsInteger+Cnt;

      if Cnt > 20 then
      begin
        ShowMessage('쿠폰 20장을 초과하였습니다 !');
      end;

      ltbx_Cnt.Items[nIndex] := IntToStr(Cnt);
    end
    else
    begin
      Cnt := CDSet1.FieldByName('CNT').AsInteger;

      if Cnt > 20 then
      begin
        ShowMessage('쿠폰 20장을 초과하였습니다 !');
      end;

      if Length(CDSet1.FieldByName('CNT').AsString) = 0 then
      begin
        ltbx_Cnt.Items.Add('0');
      end
      else
      begin
        ltbx_Cnt.Items.Add(CDSet1.FieldByName('CNT').AsString);
      end;
      ltbx_CarRegNo.Items.Add(CDSet1.FieldByName('CAR_REGNO').AsString);
    end;
    
  except
    ShowMessage('쿠폰갯수를 입력하세요 !');
    nCnt := 0;
  end;
end;

procedure TGA9420S.bbt_PreviewClick(Sender: TObject);
begin
  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9420R := TGA9420R.create(Application);

    GA9420R.QRLabel14.Caption := se_Year.Text;
    GA9420R.QRLabel16.Caption := se_Month.Text;
    GA9420R.QRLabel3.Caption := Copy(DateToStr2(DTP1.Date),7,2);

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;
    GA9420R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
    GADMCOS.CDSet_Sysdate.Active := False;
                                
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault;
      GA9420R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9420R.QuickRep1.Print;

    GA9420R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9420S.BitBtn2Click(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    Exit;
  end;

  GA9401S := TGA9401S.Create(Self);

  if GA9401S.ShowModal = mrOK then
  begin
    try
      Screen.Cursor := crSqlWait;

      ReadOnly_False;

      //인사사항조회
      CDSet1.Append;
      CDSet1.FieldByName('ID').Value         := GA9401S.CDSet1.FieldByName('ID').Value;
      CDSet1.FieldByName('JOBTYPE_CD').Value := GA9401S.CDSet1.FieldByName('JOBTYPE_CD').Value;
      CDSet1.FieldByName('CAR_REGNO').Value  := GA9401S.CDSet1.FieldByName('CAR_REGNO').Value;
      CDSet1.FieldByName('CAR_NO').Value     := GA9401S.CDSet1.FieldByName('CAR_NO').Value;
      CDSet1.FieldByName('CAR_TYPE_NM').Value:= GA9401S.CDSet1.FieldByName('CAR_TYPE_NM').Value;
      CDSet1.FieldByName('CAR_COLOR').Value  := GA9401S.CDSet1.FieldByName('CAR_COLOR').Value;
      CDSet1.FieldByName('NM').Value         := GA9401S.CDSet1.FieldByName('NM').Value;
      CDSet1.FieldByName('INSA_NM').Value    := GA9401S.CDSet1.FieldByName('INSANM').Value;
      CDSet1.FieldByName('DTE').Value        := DateToStr2(DTP1.Date);
      CDSet1.FieldByName('REGDTE').Value     := GA9401S.CDSet1.FieldByName('REGDTE').Value;
      CDSet1.FieldByName('DUE_DTE').Value    := GA9401S.CDSet1.FieldByName('DUE_DTE').Value;

      with DBGrid1 do
      begin
        SelectedIndex := 2;
        SetFocus;
      end;

    finally
      GA9401S.Free;
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA9420S.CDSet1AfterOpen(DataSet: TDataSet);
var
  nIndex,Cnt : Integer;
begin
{  ltbx_CarRegNo.Clear;
  ltbx_Cnt.Clear;

  with CDSet1 do
  begin
    While Not Eof do
    begin
      nIndex := ltbx_CarRegNo.Items.IndexOf(FieldByName('CAR_REGNO').AsString);
      if nIndex >= 0 then
      begin
        Cnt := StrToInt(ltbx_Cnt.Items[nIndex]);
        Cnt := FieldByName('CNT').AsInteger+Cnt;
        ltbx_Cnt.Items[nIndex] := IntToStr(Cnt);
      end
      else
      begin
        if Length(FieldByName('CNT').AsString) = 0 then
        begin
          ltbx_Cnt.Items.Add('0');
        end
        else
        begin
          ltbx_Cnt.Items.Add(FieldByName('CNT').AsString);
        end;
        ltbx_CarRegNo.Items.Add(FieldByName('CAR_REGNO').AsString);
      end;
      Next;
    end;
    First;
  end;
}  
end;

procedure TGA9420S.se_YearChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9420S.se_MonthChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9420S.CDSet1AfterScroll(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CNT').AsString = '' then
    nCnt := 0
  else
    nCnt := DataSet.FieldByName('CNT').AsInteger;

  if Length(DataSet.FieldByName('CAR_REGNO').AsString) > 0 then
    ReadOnly_False
  else
    ReadOnly_True;
end;

procedure TGA9420S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAVEHCMT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAVEHCMT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
