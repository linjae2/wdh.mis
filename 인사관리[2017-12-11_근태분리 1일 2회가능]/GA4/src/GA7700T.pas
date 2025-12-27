//------------------------------------------------------------------------------
// 프로그램명 : 교수국외여행일정(GA7700S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, Grids, DBGridEH, Mask, StdCtrls, Buttons, ExtCtrls, Db, DBClient,
  DBGrids, DBCtrls, endbclient, ComCtrls,ADODB, Excels;

type
  TGA7700S = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    SpinEditYY: TSpinEdit;
    bbt_search: TBitBtn;
    ed_ID: TEdit;
    bbt_print: TBitBtn;
    DS1: TDataSource;
    DSnm: TDataSource;
    DSnmb: TDataSource;
    DBLCBox047: TDBLookupComboBox;
    Label2: TLabel;
    Panel5: TPanel;
    bbt_close: TBitBtn;
    ed_NAME: TEdit;
    Label3: TLabel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSetnm: TADOQuery;
    CDSetnmb: TADOQuery;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmbLu_DEPT_CD: TStringField;
    CDSetnmbLu_JOBTYPE_CD: TStringField;
    CDSetnmbLu_POSRK_CD: TStringField;
    CDSetnmbLu_JOB_CD: TStringField;
    CDSetnmbLu_BRANCH_CD: TStringField;
    CDSetnmbLu_ENTR_CLS_CD: TStringField;
    CDSetnmbID: TStringField;
    CDSetnmbNM: TStringField;
    CDSetnmbJOBTYPE_CD: TStringField;
    CDSetnmbPOSRK_CD: TStringField;
    CDSetnmbPYSTEP: TStringField;
    CDSetnmbJOB_CD: TStringField;
    CDSetnmbBRANCH_CD: TStringField;
    CDSetnmbCOST_UNT_CD: TStringField;
    CDSetnmbENTR_CLS_CD: TStringField;
    CDSetnmbPYSTEP_DTE: TStringField;
    CDSetnmbDEPT_CD: TStringField;
    CDSetnmbJIK_CD: TStringField;
    CDSetnmbLu_COST_UNT_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1APPR_SDTE: TStringField;
    CDSet1APPR_EDTE: TStringField;
    CDSet1PRPSE_CD: TStringField;
    CDSet1CNTRYNM: TStringField;
    CDSet1BUSI_YN: TStringField;
    CDSet1NMB: TStringField;
    CDSet1JOB_PROXY_ID: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_PRPSE_CD: TStringField;
    CDSet1POSRK_CDB: TStringField;
    CDSet1Lu_POSRK_CDB: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1REGIONNM: TStringField;
    bbt_insert: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    btn_EXCEL: TBitBtn;
    DBGrid1: TDBGrid;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet1POSRK_CD_1: TStringField;
    CDSet1DEPT_CD_1: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_insertClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBLCBox047KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_EXCELClick(Sender: TObject);
    procedure ed_NAMEChange(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_YR,m_ID,m_PRPSE_CD : String);
    procedure CDDataSet_CDSetnm_Open_Procedure(m_ID : String);
    procedure CDDataSet_CDSetnmb_Open_Procedure(m_ID : String);
  public
    { Public declarations }
  end;

var
  GA7700S: TGA7700S;

implementation

uses
    GA7150B,
    GA1001T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7700S := nil;
   Action := caFree;
end;

procedure TGA7700S.bbt_closeClick(Sender: TObject);
begin
   GA7700S.Close;
end;

procedure TGA7700S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      GADMCOS.CDSet005.Active := True;
      GADMCOS.CDSet007.Active := True;
      GADMCOS.CDSet009.Active := True;
      GADMCOS.CDSet010.Active := True;
      GADMCOS.CDSet011.Active := True;
      GADMCOS.CDSet047.Active := True;
      GADMCOS.CDSet099.Active := True;
      GADMCOS.CDSet_dept.Active := True;

      CDSet_Sysdate.Active := True;
      SpinEditYY.Text :=  CDSet_Sysdate.FieldByName('SYS_Y').AsString;
      CDSet_Sysdate.Active := False;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7700S.bbt_insertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시요 !');
    Exit;
  end;

  if Trim(ed_ID.Text) = '' then
  begin
    ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
    ed_NAME.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    CDDataSet_CDSetnm_Open_Procedure(ed_ID.Text);

    if CDSet1.Active then
    begin
      CDSet1.Append;
      CDSet1.FieldByName('ID').Value       := CDSetnm.FieldByName('ID').Value;
      CDSet1.FieldByName('NM').Value       := CDSetnm.FieldByName('NM').Value;
      CDSet1.FieldByName('POSRK_CD').Value := CDSetnm.FieldByName('POSRK_CD').Value;
      CDSet1.FieldByName('DEPT_CD').Value  := CDSetnm.FieldByName('DEPT_CD').Value;
      DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7700S.bbt_deleteClick(Sender: TObject);
begin
   if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
         mrYes :
         begin
            iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GATOURTT');
            if iResult = 'OK' then CDSet1.Delete;
            ShowMessage('삭제하였습니다.');
         end;
      end;
end;

procedure TGA7700S.bbt_saveClick(Sender: TObject);
begin
  // 변경된 레코드가 존재하면 저장되도록 설정.
  if ( CDSet1.State in [dsEdit, dsInsert] ) then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA7700S.bbt_searchClick(Sender: TObject);
begin
  CDDataSet_CDSet1_Open_Procedure(SpinEditYY.Text,Trim(ed_ID.Text),Trim(DBLCBox047.Text));

  if CDSet1.IsEmpty then
  begin
    ShowMessage('자료가 없습니다.');
    Exit;
  end;
end;

procedure TGA7700S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if Key = #13 then
   begin
     if (DBGrid1.SelectedIndex = 9) and (Length(DBGrid1.Fields[9].AsString) <> 0 ) then
     begin
       Try
         Screen.Cursor := crHourGlass;

         GA1001S := TGA1001S.Create(Self);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT '
                   +'    ID,	        '    //*Y*/	/*개인번호*/
                   +'    NM,		      '    //*성명*/
                   +'    SSN,		    '    //*주민등록번호*/
                   +'    JOBTYPE_CD,	'    //*현재직종코드*/
                   +'    POSRK_CD,	  '    //*현재직급코드*/
                   +'    DEPT_CD,    '
                   +'    RET_DTE     '
                   +' FROM GAINSAMT   '
                   +' WHERE NM LIKE ''' + Trim(DBGrid1.Fields[9].AsString)+'%''';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
           ShowMessage('동일명이 없습니다 !');
           GA1001S.Free;
           Exit;
         end;

         //동명이인이 없을경우 조회한다
         if ( GA1001S.CDSetnm.RecordCount = 1 ) then
         begin
           if CDSet1.State = dsEdit then
             CDSet1.Edit;

           CDDataSet_CDSetnmb_Open_Procedure(GA1001S.CDSetnm.FieldByName('ID').Value);
           CDSet1.FieldByName('JOB_PROXY_ID').Value := CDSetnmb.FieldByName('ID').Value;
           CDSet1.FieldByName('NMB').Value        := CDSetnmb.FieldByName('NM').Value;
           CDSet1.FieldByName('POSRK_CDB').Value  := CDSetnmb.FieldByName('POSRK_CD').Value;
           GA1001S.Free;
           bbt_save.SetFocus;
           Exit;
         end;
         //동명이인이 있을 경우 화면을 띄운다
         if GA1001S.ShowModal = mrOk then
         begin
           if CDSet1.State = dsEdit then
             CDSet1.Edit;

           CDDataSet_CDSetnmb_Open_Procedure(GA1001S.CDSetnm.FieldByName('ID').Value);
           CDSet1.FieldByName('JOB_PROXY_ID').Value := CDSetnmb.FieldByName('ID').Value;
           CDSet1.FieldByName('NMB').Value        := CDSetnmb.FieldByName('NM').Value;
           CDSet1.FieldByName('POSRK_CDB').Value  := CDSetnmb.FieldByName('POSRK_CD').Value;
           bbt_save.SetFocus;
           GA1001S.Free;
         end;

       finally
         Screen.Cursor := crDefault;
       end;
     end;
     SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
   end;
end;

procedure TGA7700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;

        mrCancel : CanClose := False;
    end;

end;

procedure TGA7700S.DBLCBox047KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    DBLCBox047.KeyValue := '';
end;

procedure TGA7700S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
     ShowMessage('출력할 내용이 없습니다 !');
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     GA7150R := TGA7150R.create(Application);
     GA7150R.QuickRep1.PreviewInitialState := wsMaximized;
     Screen.Cursor := crDefault ;//모래시계끝
     GA7150R.QuickRep1.Preview;
     GA7150R.Free;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GATOURTT7700:					|
//	Description	: 국외여행자를 조회한다.				|
//	Relational Table: GATOURTT						|
//------------------------------------------------------------------------------+
procedure TGA7700S.CDDataSet_CDSet1_Open_Procedure(m_YR,m_ID,m_PRPSE_CD : String);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작
    
    with CDSet1 do
    begin
      Close;
      Sql.Clear;
      sString := ' SELECT  A.* ,           '
                +'    B.NM	     NM,       '
                +'    B.POSRK_CD POSRK_CD, '
                +'    B.DEPT_CD	 DEPT_CD,  '
                +'    C.NM	     NMB,      '
                +'    C.POSRK_CD POSRK_CDB '
                +'  FROM GATOURTT A, GAINSAMT B, GAINSAMT C '
                +'  WHERE  A.ID = B.ID ';
          if Trim(m_ID) <> '' then
            sString := sString + ' AND  B.ID = ''' + m_ID + ''' ';

          sString := sString + ' AND  A.JOB_PROXY_ID *= C.ID ';
          if Trim(m_YR) <> '' then
            sString := sString + ' AND SUBSTRING(A.APPR_SDTE,1,4) = ''' + m_YR + ''' ';
          if Trim(m_PRPSE_CD) <> '' then
            sString := sString + ' AND A.PRPSE_CD = ''' + m_PRPSE_CD + ''' ';

      SQL.Text := sString;
      Open;
    end;

  Finally
    Screen.Cursor := crDefault ;//모래시계끝
  End;
end;

procedure TGA7700S.CDDataSet_CDSetnm_Open_Procedure(m_ID : String);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작
    
    with CDSetnm do
    begin
      Sql.Clear;
      Sql.Add('  SELECT * FROM  GAINSAMT ');
      Sql.Add('  WHERE 1 = 1  ');
      Sql.Add('  AND  ID = ''' + m_ID + ''' ');
      Open;
    end;

  Finally
    Screen.Cursor := crDefault ;//모래시계끝
  End;
end;

procedure TGA7700S.CDDataSet_CDSetnmb_Open_Procedure(m_ID : String);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작
    with CDSetnmb do
    begin
      Sql.Clear;
      Sql.Add('  SELECT * FROM  GAINSAMT ');
      Sql.Add('  WHERE ID = ''' + m_ID + ''' ');

      Open;
    end;

  Finally
    Screen.Cursor := crDefault ;//모래시계끝
  End;
end;

procedure TGA7700S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;

    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GATOURTT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GATOURTT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7700S.bbt_clearClick(Sender: TObject);
begin
  ed_NAME.Clear;
  ed_ID.Clear;
  DBLCBox047.KeyValue := '';  
  CDDataSet_CDSetnm_Open_Procedure('1');
  CDDataSet_CDSet1_Open_Procedure('0', '1', '');
  bbt_search.SetFocus;
end;

procedure TGA7700S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시요 !');
    Exit;
  end;

  if (Key = VK_Return) then
  begin
    if (Length(Trim(ed_NAME.Text)) = 0) then
    begin
      ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
      ed_NAME.SetFocus;
      exit;
    end;

    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Self);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +' FROM GAINSAMT   '
                +' WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%''';

      GA1001S.CDSetnm.SQL.Text := sString;
      GA1001S.CDSetnm.Open;

      if GA1001S.CDSetnm.IsEmpty then
      begin
        ShowMessage('동일명이 없습니다 !');
        GA1001S.Free;
        Exit;
      end;

      //동명이인이 없을경우 조회한다
      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
        ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
        Exit;
      end;
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
      end;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA7700S.btn_EXCELClick(Sender: TObject);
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
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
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
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7700S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
    ed_ID.Clear;
end;

end.
