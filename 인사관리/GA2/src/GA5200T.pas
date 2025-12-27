//------------------------------------------------------------------------------
// 프로그램명 : 근태사항관리(GA5200S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, Spin, Grids, DBGrids, Buttons, ExtCtrls,
  DBGridEH, DBCtrls, Db, DBClient, Provider, EntProv, endbclient,
  eprovider, Variants, ADODB;

type
  TGA5200S = class(TForm)
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    DBLCBox099: TDBLookupComboBox;
    ed_ID: TEdit;
    CBoxID: TCheckBox;
    cbb_Dept: TComboBox;
    Panel4: TPanel;
    bbt_input: TBitBtn;
    RG1: TRadioGroup;
    Label4: TLabel;
    Label5: TLabel;
    DBLCBox003: TDBLookupComboBox;
    DS3: TDataSource;
    rg_1: TRadioGroup;
    SaveDialog1: TSaveDialog;
    BitBtn1: TBitBtn;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    DBNavigator1: TDBNavigator;
    BitBtn2: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1SDTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1Lu_RSN_CD: TStringField;
    CDSet1YN: TStringField;
    CDSet1RSN_CD: TStringField;
    CDSet1REM: TStringField;
    CDSet1CLS_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1Ca_RecNo: TIntegerField;
    CDSet1EDIT_ID: TStringField;
    CDSet3: TADOQuery;
    CDSet3DTE: TStringField;
    CDSet3CLS_CD: TStringField;
    CDSet3CODNAME: TStringField;
    CDSet3ID: TStringField;
    CDSet3SDTE: TStringField;
    CDSetnm: TADOQuery;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSet1OCC_DTE: TStringField;
    CDSet1MONY: TBCDField;
    CDSet1BOKJI_YN: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1DTE_CNT: TBCDField;
    CDSet1CNT: TIntegerField;
    Memo1: TMemo;
    CDSet1ACPTNO: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_inputClick(Sender: TObject);
    procedure DBLCBox003KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBLCBox003Click(Sender: TObject);
    procedure DTP1Change(Sender: TObject);
    procedure DTP2Change(Sender: TObject);
    procedure RG1Click(Sender: TObject);
    procedure CBoxIDClick(Sender: TObject);
    procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure BitBtn2Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    gb_SDTE,gb_EDTE,iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD : String);
    procedure CDDataSet_CDSet3_Open_Procedure(m_ID,m_CLS_CD,m_SDTE : String);
    procedure CDDataSet_CDSetnm_Open_Procedure(m_ID : String);
  public
    chk_Modify : Boolean;
    { Public declarations }
  end;

var
  GA5200S: TGA5200S;

implementation

uses
    GA5201T,
    GADMCOT,
    mUtils,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA5200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5200S := nil;
   Action := caFree;
end;

procedure TGA5200S.bbt_closeClick(Sender: TObject);
begin
   GA5200S.Close;
   GA5200S.Free;
end;

procedure TGA5200S.bbt_findClick(Sender: TObject);
var  m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD : String;
begin
  try
    with CDSet1 do
      if  ( State in [dsEdit, dsInsert] ) then
        case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                        [mbYes,mbNo], 0 ) of
          mrYes :
          begin
            with CDSet1 do
            begin
                 Post;
            end;
            ShowMessage('저장 되었습니다 !');
            Exit;
          end;
    end;

    if (rg_1.ItemIndex = 1) then
    begin
      if (DBLCBox099.KeyValue = '') or (DBLCBox099.KeyValue = NULL) then
      begin
        ShowMessage('소속부서를 선택하세요 !');
        DBLCBox099.SetFocus;
        Exit;
      end;
    end;

    m_DEPT_CD := '';
    m_SDTE := '';
    m_EDTE := '';
    m_ID := '';
    m_CLS_CD := '';
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    m_SDTE := DateToStr2(DTP1.Date);
    m_EDTE := DateToStr2(DTP2.Date);

    // 조회조건 소속부서
    if (rg_1.ItemIndex = 0) then
         m_DEPT_CD := ''
    else
        m_DEPT_CD := Trim(DBLCBox099.KeyValue);
    //개인별조회
    if (CBoxID.State = cbUnchecked) then
         m_ID := ''
    else
        m_ID := Trim(ed_ID.Text);

    //근태구분전체일경우
    if not ((Trim(DBLCBox003.Text) = '%') or (Trim(DBLCBox003.Text) = '') or (Trim(DBLCBox003.Text) = '')) then
      m_CLS_CD := Trim(DBLCBox003.KeyValue)
    else
      m_CLS_CD :=  '';

    CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD);
    //결재구분별조회
    case RG1.ItemIndex of
    0: // 전체
         begin
         CDSet1.Filtered := False;
         end;
    1: // 미확인
          begin
         CDSet1.Filter := 'YN = ''''';
         CDSet1.Filtered := True;
         end;
    2: // 발려
         begin
         CDSet1.Filter := 'YN = ''N''';
         CDSet1.Filtered := True;
         end;
    3: // 결재
         begin
         CDSet1.Filter := 'YN = ''Y''';
         CDSet1.Filtered := True;
         end;
    end;
    if (CDSet1.IsEmpty) then//and ((Sender as TBitBtn).Tag = 1) then
    begin
      pl_Wait2.Visible := False;
      ShowMessage('자료가 없습니다.');
      Exit;
    end;
    DBGrid1.SelectedRows.CurrentRowSelected := True;
    DBGrid1.SetFocus;
    
  finally
     pl_Wait2.Visible := False;
     Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA5200S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then  Exit;

  Try
    Screen.Cursor := crHourGlass;

    CDDataSet_CDSet3_Open_Procedure(Trim(CDSet1.FieldByName('ID').AsString),
                                    Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                    Trim(CDSet1.FieldByName('SDTE').AsString));
    if Not CDSet3.IsEmpty then
    begin
      While Not eof do
        CDSet3.Delete;
    end;

    With CDSet1 do
      Delete;

    ShowMessage('삭제되었습니다 !');

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5200S.bbt_saveClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    With CDSet1 do
    begin
       Post;
       ShowMessage('저장되었습니다 !');
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5200S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  // 현 시스템의 일자를 가져온다.
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);

//클라이언트 데이터셋을 활성화한다.
  CDSetnm.Active := True;
  if GADMCOS.CDSet003r.Active = False then GADMCOS.CDSet003r.Active := true;
  if GADMCOS.CDSet003.Active = False then GADMCOS.CDSet003.Active := true;
  if GADMCOS.CDSet007.Active = False then GADMCOS.CDSet007.Active := true;
  if GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := true;
  if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := true;
end;

procedure TGA5200S.FormCreate(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;

  //----------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: CCDEPART
  //----------------------------------------------------------------------
  if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
  With GADMCOS.CDSet099 do
  begin
    First;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;
end;

procedure TGA5200S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
  
  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA5200S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
var
  S : array[0..255] of Char;
  sText : String;
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
    begin
      Exit;
    end;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      sText := cbb_Dept.Text;
      StrPCopy(S, sText);
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA5200S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA5200S.DBGrid1CellClick(Column: TColumn);
begin
  if (UpperCase(Column.FieldName) = 'YN') then
    DBGrid1.ReadOnly := False
  else
    DBGrid1.ReadOnly := True;
end;

procedure TGA5200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : bbt_saveClick(Sender);
        mrCancel : CanClose := False;
    end;
    
  if GADMCOS.CDSet003r.Active = true then GADMCOS.CDSet003r.Active := False;
  if GADMCOS.CDSet003.Active = true then GADMCOS.CDSet003.Active := False;
  if GADMCOS.CDSet007.Active = true then GADMCOS.CDSet007.Active := False;
  if GADMCOS.CDSet005.Active = true then GADMCOS.CDSet005.Active := False;
  if GADMCOS.CDSet_dept.Active = true then GADMCOS.CDSet_dept.Active := False;
end;

procedure TGA5200S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시요 !');
    Exit;
  end;

  try
    with CDSet1 do
      if  ( State in [dsEdit, dsInsert] ) then
        case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                        [mbYes,mbNo], 0 ) of
          mrYes :
          begin
            with CDSet1 do
            begin
                 Post;
            end;
            ShowMessage('저장 되었습니다 !');
            Exit;
          end;
    end;

    if (rg_1.ItemIndex = 1) then
    begin
      if (DBLCBox099.KeyValue = '') or (DBLCBox099.KeyValue = NULL) then
      begin
        ShowMessage('소속부서를 선택하세요 !');
        DBLCBox099.SetFocus;
        Exit;
      end;
    end;

  finally
     Screen.Cursor := crDefault ;//모래시계끝
  end;

  chk_Modify := False;
  GA5201S := TGA5201S.Create(Self);
  GA5201S.ShowModal;
  GA5201S.Free;

  if chk_Modify then
    bbt_findClick(Sender);
end;

procedure TGA5200S.DBLCBox003KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox003.KeyValue := '';
  end;
end;

procedure TGA5200S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_RecNo').AsInteger := DataSet.RecNo;
end;

procedure TGA5200S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('변환할 내용이 없습니다 !');
    Exit;
  end;
  {
  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;
  }
  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label6.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    //AdvExcel1.StartTable;
//    AdvExcel1.NewSheet(Sheet,'');     // new sheet 를 한장더..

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
          //AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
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

          if (Fields[iCol].tag = 2) then
//            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else
            //AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
    CDSet1.EnableControls;
    //AdvExcel1.EndTable;
    //AdvExcel1.Disconnect;
    ShowMessage('자료변환 되었습니다 !');
  end;

end;

procedure TGA5200S.DBGrid1DblClick(Sender: TObject);
begin
  try
    with CDSet1 do
      if  ( State in [dsEdit, dsInsert] ) then
        case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                        [mbYes,mbNo], 0 ) of
          mrYes :
          begin
            with CDSet1 do
              Post;

            ShowMessage('저장 되었습니다 !');
            Exit;
        end;
    end;

    if (rg_1.ItemIndex = 1) then
    begin
      if (DBLCBox099.KeyValue = '') or (DBLCBox099.KeyValue = NULL) then
      begin
        ShowMessage('소속부서를 선택하세요 !');
        DBLCBox099.SetFocus;
        Exit;
      end;
    end;

    chk_Modify := False;
    Screen.Cursor := crHourGlass;
    GA5201S := TGA5201S.Create(Self);

    GA5201S.NewChk := False;
    GA5201S.CDDataSet_CDSetnm_Open_Procedure(Trim(CDSet1.FieldByName('ID').AsString));


    GA5201S.CDDataSet_CDSet1_Open_Procedure(Trim(DBLCBox099.KeyValue),
                                            Trim(CDSet1.FieldByName('SDTE').AsString),
                                            Trim(CDSet1.FieldByName('EDTE').AsString),
                                            Trim(CDSet1.FieldByName('ID').AsString),
                                            Trim(CDSet1.FieldByName('YN').AsString));
                                            


    GA5201S.CDDataSet_CDSet3_Open_Procedure2(Trim(CDSet1.FieldByName('ID').AsString),
                                            Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                            Trim(CDSet1.FieldByName('SDTE').AsString),
                                            Trim(CDSet1.FieldByName('EDTE').AsString));
    Screen.Cursor := crDefault;

    GA5201S.ShowModal;
    GA5201S.Free;

  finally
     Screen.Cursor := crDefault ;//모래시계끝
  end;

  if chk_Modify then
    bbt_findClick(Sender);
end;

procedure TGA5200S.DBLCBox003Click(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA5200S.DTP1Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA5200S.DTP2Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA5200S.RG1Click(Sender: TObject);
begin
    case RG1.ItemIndex of
    0: // 전체
         begin
         CDSet1.Filtered := False;
         end;
    1: // 미확인
          begin
         CDSet1.Filter := 'YN = ''''';
         CDSet1.Filtered := True;
         end;
    2: // 발려
         begin
         CDSet1.Filter := 'YN = ''N''';
         CDSet1.Filtered := True;
         end;
    3: // 결재
         begin
         CDSet1.Filter := 'YN = ''Y''';
         CDSet1.Filtered := True;
         end;
    end;
end;

procedure TGA5200S.CBoxIDClick(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA5200S.ed_IDKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (CBoxID.Checked) and (Length(ed_ID.Text)> 0) then
    bbt_findClick(Sender); 
end;

procedure TGA5200S.CDSet1AfterEdit(DataSet: TDataSet);
begin
  DataSet.FieldByName('EDIT_ID').AsString := s_UserID;;
end;

procedure TGA5200S.BitBtn2Click(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('결재할 대상이 없습니다 !');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    With CDSet1 do
    begin
      //결재구분별조회
      case RG1.ItemIndex of
      1: // 미확인
           begin
           CDSet1.Filtered := False;
           end;
      2: // 발려
           begin
           CDSet1.Filtered := False;
           end;
      end;

      First;
      DisableControls;
      while not eof do
      begin
        Edit;
        FieldByName('YN').AsString := 'Y';
        Next;
      end;

      //결재구분별조회
      case RG1.ItemIndex of
      1: // 미확인
           begin
           CDSet1.Filtered := True;
           end;
      2: // 발려
           begin
           CDSet1.Filtered := True;
           end;
      end;

      EnableControls;
    end;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSAT5200					|
//#|	Description	: 근태현황을 조회한다.					|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSAT, GAINSAMT					|
//#+------------------------------------------------------------------------------+
procedure TGA5200S.CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD : String);
begin
     Try
          Screen.Cursor := crSqlWait;
          with CDSet1 do
          begin
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT GAWRKSAT.* , ');
               Sql.Add('         GAINSAMT.NM	NM, ');
               Sql.Add('         ISNULL(C.CNT,0)	CNT ');
               Sql.Add('  FROM GAWRKSAT, GAINSAMT,( SELECT ID,CLS_CD,SDTE, COUNT(ID) CNT FROM GAWRKSDT GROUP BY ID,CLS_CD,SDTE ) C   ');
               Sql.Add('  WHERE ( GAWRKSAT.ID = GAINSAMT.ID )               ');
               Sql.Add('  AND ( GAWRKSAT.ID *= C.ID )                       ');
               Sql.Add('  AND ( GAWRKSAT.CLS_CD *= C.CLS_CD )               ');
               Sql.Add('  AND ( GAWRKSAT.SDTE *= C.SDTE )                   ');
               if Trim(m_DEPT_CD) <> '' then
               Sql.Add('  AND ( ISNULL(GAWRKSAT.DEPT_CD,''NIL'') = ISNULL(' + '''' + m_DEPT_CD + ''', ISNULL(GAWRKSAT.DEPT_CD,''NIL'')))  ');
               if (Trim(m_SDTE) <> '') and (Trim(m_EDTE) <> '') then
               Sql.Add('  AND ( GAWRKSAT.SDTE BETWEEN ' + '''' + m_SDTE + ''' AND ' + '''' + m_EDTE + ''' )       ');
               if Trim(m_ID) <> '' then
               Sql.Add('  AND ( GAWRKSAT.ID = ISNULL(' + '''' + m_ID + ''', GAWRKSAT.ID) )               ');
               if Trim(m_CLS_CD) <> '' then
               Sql.Add('  AND ( GAWRKSAT.CLS_CD = ISNULL(' + '''' + m_CLS_CD + ''', GAWRKSAT.CLS_CD) )   ');
               Sql.Add('  ORDER BY GAWRKSAT.SDTE,GAWRKSAT.DEPT_CD,GAINSAMT.NM   ');
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          Screen.Cursor := crDefault;
     End;
end;



//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSDT5100					|
//#|	Description	: 근태사항일별테이블을 조회한다.			|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSDT						|
//#+------------------------------------------------------------------------------+
procedure TGA5200S.CDDataSet_CDSet3_Open_Procedure(m_ID,m_CLS_CD,m_SDTE : String);
begin
     Try
       Screen.Cursor := crSqlWait;

       with CDSet3 do
       begin
         Sql.Clear;
         Sql.Add('  SELECT   ');
		     Sql.Add('      A.ID		ID,               ');
		     Sql.Add('      A.SDTE	SDTE,             ');
		     Sql.Add('      A.DTE	DTE,              ');
		     Sql.Add('      A.CLS_CD	CLS_CD,           ');
		     Sql.Add('      A.EDIT_ID	EDIT_ID,          ');
		     Sql.Add('      B.CODNAME	CODNAME           ');
         Sql.Add('  FROM GAWRKSDT A, CCCODEST B     ');
         Sql.Add('  WHERE  1   =   1  ');
         if Trim(m_ID) <> '' then
         Sql.Add('   AND  (A.ID = '+ '''' + m_ID + ''' )');
         Sql.Add('   AND  (B.CODEGUBN = ''003'')');
         if Trim(m_CLS_CD) <> '' then
         Sql.Add('   AND  (A.CLS_CD = ' + '''' + m_CLS_CD + ''')');
         Sql.Add('   AND  (A.CLS_CD *= B.CCD) ');
         if Trim(m_SDTE) <> '' then
         Sql.Add('   AND  (A.SDTE = ' + '''' + m_SDTE + ''' )');;
         Open;
       end;
       
     Finally
       Screen.Cursor := crDefault;
     End;
end;


procedure TGA5200S.CDDataSet_CDSetnm_Open_Procedure(m_ID : String);
begin
     Try
          Screen.Cursor := crSqlWait;
          with CDSetnm do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  * FROM GAINSAMT ');
               Sql.Add('  WHERE  1   =   1  ');
               if Trim(m_ID) <> '' then
               Sql.Add('   AND  (ID = '+ '''' + m_ID + ''' )');
               Open;
          end;
     Finally
          Screen.Cursor := crDefault;
     End;
end;

procedure TGA5200S.CDSet1BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
     //CDSet1.FieldByName('YR').Value := SpinEditYY.Text;
     GADMCOS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAWRKSAT')
     else if CDSet1.State in [DsEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAWRKSAT');
     if iResult <> 'OK' then CDSet1.Cancel;
end;

procedure TGA5200S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
