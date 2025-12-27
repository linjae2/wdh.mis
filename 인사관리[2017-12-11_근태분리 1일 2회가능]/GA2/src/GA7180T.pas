//------------------------------------------------------------------------------
// 프로그램명 : 임상실습생 월별수당관리(GA7180S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7180T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBClient, Grids,Variants,
  DBGrids, Spin, NumEdit, ComCtrls, ADODB, Excels;

type
  TGA7180S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    SpinEditYY: TSpinEdit;
    cbx_MM: TComboBox;
    DS2: TDataSource;
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1ID: TStringField;
    CDSet1YYMM: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1Ca_Mony: TCurrencyField;
    CDSet2: TADOQuery;
    CDSet1MONY: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1DTES: TBCDField;
    bbt_search: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_add: TBitBtn;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2RET_DTE: TStringField;
    CDSet2IN_DTE: TStringField;
    CDSet2DTES: TBCDField;
    CDSet2MONY: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_searchClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_addClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_YYMM : String);
    procedure CDDataSet_CDSet2_Open_Procedure(m_YYMM : String);
  public
    { Public declarations }
  end;

var
  GA7180S: TGA7180S;

implementation

uses
    GA1000T,
    GA7180B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7180S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7180S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7180S := nil;
   Action := caFree;
end;

procedure TGA7180S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;
   cbx_MM.ItemIndex := cbx_MM.Items.IndexOf(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString) ;
   SpinEditYY.Text  := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString ;
   GADMCOS.CDSet_Sysdate.Active := False;
   if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := True;
   bbt_search.SetFocus;
end;

procedure TGA7180S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
   CDSet1Ca_Mony.Value :=  CDSet1DTES.Value*CDSet1MONY.Value;
end;

procedure TGA7180S.bbt_searchClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if Length(cbx_MM.Text) = 1 then
      CDDataSet_CDSet1_Open_Procedure(SpinEditYY.Text + '0' + cbx_MM.Text)
    else
      CDDataSet_CDSet1_Open_Procedure(SpinEditYY.Text + cbx_MM.Text);

    bbt_add.Enabled := True;

    if CDSet1.RecordCount < 1 then
    begin
      ShowMessage('자료가 없습니다.');
//      bbt_add.Enabled := False;
      Exit;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7180S.bbt_saveClick(Sender: TObject);
begin
   // 변경된 레코드가 존재하면 저장되도록 설정.
   if ( CDSet1.State in [dsEdit, dsInsert] ) then
   begin
     CDSet1.Post;
     ShowMessage('저장하였습니다.');
   end;
end;

procedure TGA7180S.bbt_addClick(Sender: TObject);
begin
  if Length(cbx_MM.Text) = 1 then
    CDDataSet_CDSet2_Open_Procedure(SpinEditYY.Text + '0' + cbx_MM.Text)
  else
    CDDataSet_CDSet2_Open_Procedure(SpinEditYY.Text + cbx_MM.Text);

  if CDSet2.IsEmpty then
  begin
    ShowMessage('자료가 없습니다.');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet2.First;
    While Not CDSet2.EOF Do
    begin
      if CDset1.Locate('ID', CDSet2.FieldByName('ID').AsString, []) then
      begin
      end
      else
      begin
        CDSet1.Append;
        CDSet1.FieldByName('ID').Value      := CDSet2.FieldByName('ID').AsString;
        CDSet1.FieldByName('NM').Value      := CDSet2.FieldByName('NM').AsString;
        CDSet1.FieldByName('DEPT_CD').Value := CDSet2.FieldByName('DEPT_CD').AsString;
        CDSet1.FieldByName('DTES').Value    := CDSet2.FieldByName('DTES').AsString;
        CDSet1.FieldByName('MONY').Value    := CDSet2.FieldByName('MONY').AsString;
        CDSet1.FieldByName('YYMM').Value    := SpinEditYY.Text+cbx_MM.Text;
        CDSet1.Post;
      end;

      CDSet2.Next;
    end;

  Finally
    Screen.Cursor := crDefault ;//모래시계끝
  End;    
end;

procedure TGA7180S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :
          Post;
        mrCancel : CanClose := False;
    end;
    if GADMCOS.CDSet_dept.Active = True then GADMCOS.CDSet_dept.Active := False;
end;

procedure TGA7180S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
     ShowMessage('출력할 내용이 없습니다 !');
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     GA7180R := TGA7180R.create(Application);
     GA7180R.QuickRep1.PreviewInitialState := wsMaximized;
     GA7180R.QRLabelTitle.Caption := SpinEditYY.Text + ' 임상실습생 수당 지급 내역' ;
     GA7180R.QRLabelMM.Caption := SpinEditYY.Text +'.'+ cbx_MM.Text +'월분';

     Screen.Cursor := crDefault ;//모래시계끝
     GA7180R.QuickRep1.Preview;
     GA7180R.Free;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA7180S.CDSet1AfterPost(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('ID').AsString = '' then
   begin
      CDSet1.Delete;
   end;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAPRACMT					|
//	Description	: 임상실습생월별테이블을 조회한다.			|
//	Relational Table: GAPRACMT, GAINSABT					|
//------------------------------------------------------------------------------+
procedure TGA7180S.CDDataSet_CDSet1_Open_Procedure(m_YYMM : String);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT      A.* ,    ');
      Sql.Add('  	B.NM	     NM,      ');
      Sql.Add('  	B.DEPT_CD	DEPT_CD,  ');
      Sql.Add('  	B.RET_DTE	RET_DTE,  ');
      Sql.Add('  	B.IN_DTE	IN_DTE    ');
      Sql.Add(' FROM GAPRACMT A, GAINSABT B ');
      Sql.Add(' WHERE A.ID = B.ID    ');
      Sql.Add(' AND B.JOBTYPE_CD = ''Z03''');
      Sql.Add(' AND A.YYMM  = ' + '''' + m_YYMM + ''' ');
      Sql.Add(' AND (SUBSTRING(B.RET_DTE,1,6) >= ' + '''' + m_YYMM + ''' OR B.RET_DTE IS NULL) ');

      Open;
    end;

  Finally
    Screen.Cursor := crDefault ;//모래시계끝
  End;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAPRACMT7180					|
//	Description	: 임상실습생월별테이블을 조회한다.			|
//	Relational Table: GAPRACMT, GAINSABT					|
//------------------------------------------------------------------------------+
procedure TGA7180S.CDDataSet_CDSet2_Open_Procedure(m_YYMM : String);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    with CDSet2 do
    begin
      Close;
      Sql.Clear;
      sString := ' SELECT B.ID	ID, '
                +'    B.NM	    NM, '
                +'  	B.DEPT_CD	DEPT_CD, '
                +'  	B.RET_DTE	RET_DTE, '
                +'  	B.IN_DTE	IN_DTE,  '
                +' ISNULL(A.DTES, 0) DTES, '
                +' ISNULL(A.MONY, 0) MONY '
                +' FROM GAPRACMT A, GAINSABT B '
                +' WHERE A.ID =* B.ID    '
                +' AND B.JOBTYPE_CD = ''Z03'''
                +' AND (SUBSTRING(B.RET_DTE,1,6) >= ' + '''' + m_YYMM + ''' OR B.RET_DTE IS NULL)';

      SQL.Text := sString;
      Open;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA7180S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAPRACMT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAPRACMT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7180S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA7180S.btn_EXCELClick(Sender: TObject);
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
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;


end.
