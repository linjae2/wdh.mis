//------------------------------------------------------------------------------
// 프로그램명 : 부서별초과근무일일명령서입력(GA5400S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  Grids, DBGrids, StdCtrls, ComCtrls, Spin, Buttons, ExtCtrls, Mask,
  DBGridEH, DBCtrls, Db, Inifiles, ADODB, Excels, AdvCombo, ColCombo;

type
  TGA5400S = class(TForm)
    DS1: TDataSource;
    DSnm: TDataSource;
    Panel3: TPanel;
    GroupBox2: TGroupBox;
    Label13: TLabel;
    Label3: TLabel;
    DTP1: TDateTimePicker;
    Panel2: TPanel;
    Label1: TLabel;
    DTP2: TDateTimePicker;
    DS2: TDataSource;
    Label6: TLabel;
    RG1: TRadioGroup;
    DS3: TDataSource;
    Panel5: TPanel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    Panel4: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Memo1: TMemo;
    Edit1: TEdit;
    Edit2: TEdit;
    Panel8: TPanel;
    Panel11: TPanel;
    StatusBar1: TStatusBar;
    CDSet3: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    CDSet1: TADOQuery;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1DTE: TStringField;
    CDSet1REAPP_CLS: TStringField;
    CDSet1OT_NM: TStringField;
    CDSet1OT_WORKAT: TStringField;
    CDSet1OT_STM: TStringField;
    CDSet1OT_ETM: TStringField;
    CDSet1HOLI_STM: TStringField;
    CDSet1HOLI_ETM: TStringField;
    CDSet1NGT_STM: TStringField;
    CDSet1NGT_ETM: TStringField;
    CDSet1REM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSet2: TADOQuery;
    CDSet1OT_AMT: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1IN_FLAG: TStringField;
    CDSet1N_EVENING: TBCDField;
    CDSet1N_NIGTH: TBCDField;
    CDSet1N_BB: TBCDField;
    CDSet1N_CC: TBCDField;
    CDSet1N_CARRYOVER: TBCDField;
    CDSet1HOLI: TBCDField;
    CDSet1NGT: TBCDField;
    CDSet1NNGT: TBCDField;
    CDSet1TVAC: TBCDField;
    CDSet1OT: TBCDField;
    CDSet2OT: TBCDField;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    Label7: TLabel;
    ed_NAME: TEdit;
    ed_ID: TEdit;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    Memo2: TMemo;
    cb_deptcd: TColumnComboBox;
    StaticText1: TStaticText;
    CDSet1BB_STRING: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure DTP1Change(Sender: TObject);
    procedure DTP2Change(Sender: TObject);
    procedure CDSet1DTEChange(Sender: TField);
    procedure CDSet1HOLI_STMChange(Sender: TField);
    procedure CDSet1HOLI_ETMChange(Sender: TField);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1NGTChange(Sender: TField);
    procedure CDSet1BeforeClose(DataSet: TDataSet);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure RG1Click(Sender: TObject);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEChange(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure cb_deptcdChange(Sender: TObject);
    procedure CDSet1OT_ETMChange(Sender: TField);
    procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    gb_CurrDate,iResult : String;
    rc : integer;
    DS_Insert,DS_Edit  : Boolean;
    procedure CDDataSet_CDSetnm_Open_Procedure(m_sid : String);
    procedure CDDataSet_CDSet1_Open_Procedure(m_ID,m_DEPTCD,m_DTE1,m_DTE2 : String);
    procedure CDDataSet_CDSet2_Open_Procedure(m_ID,m_DTE : String);
  public
    { Public declarations }
  end;

var
  GA5400S: TGA5400S;

implementation

uses
    GA1000T,
    GA1001T,
    GA8890B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}


procedure TGA5400S.FormShow(Sender: TObject);
var
  GAINI   : TIniFile;
  sString, sString1 : String;
begin
  //st_DeptCd := TStringList.Create;

  //----------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_deptbranch1				      |
  //	Description	: 소속부서의 하위부서를 조회한다.		      |
  //	Relational Table: CCDEPART					      |
  //----------------------------------------------------------------------------+
  With CDSet3 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    //Sql.Add('  where DEPT_LEVEL IN (1,2) ');
    if Trim(s_UserDept) <> '' then
    Sql.Add('  WHERE SUP_DEPT_CD = ' + '''' + s_UserDept + ''' OR DEPT_CD = ' + '''' + s_UserDept + ''' ');
    Sql.Add('  ORDER BY DEPT_NM ');
    //Memo1.Text := Sql.Text;
    Open;

    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(FieldByName('DEPT_NM').AsString);
           Strings.Add(FieldByName('DEPT_CD').AsString);
      end;
      Next;
    end;
  end;

  cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept);
  
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  gb_CurrDate := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  //클라이언트 데이터셋을 활성화한다.
  Try
    GAINI := TIniFile.Create( '..\cfg\GA.INI');

    if GAINI.SectionExists('GA5400') then
    begin
      sString := GAINI.ReadString('GA5400', '업무내역', '');

      While Pos('★',sString) > 0 do
      begin
        sString1 := Copy(sString,1,Pos('★',sString)-1);
        sString := Copy(sString,Pos('★',sString)+2,Length(sString));
        Memo1.Lines.Add(sString1);
      end;

      Edit1.Text := GaIni.ReadString('GA5400', '근무장소', '');
      Edit2.Text := GaIni.ReadString('GA5400', '전화번호', '');
    end;


  finally
    GAINI.Free;
  end;
end;

procedure TGA5400S.CDDataSet_CDSetnm_Open_Procedure(m_sid : String);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    with CDSetnm do
    begin
      Close;
      Sql.Clear;
      sString := ' SELECT * FROM GAINSAMT '
               + ' WHERE ID = ''' + m_sid + ''' ';

      Sql.Text := sString;
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GASPWRKT5401:					|
//#|	Description	: 월 48 시간 체크					|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GASPWRKT						|
//#+------------------------------------------------------------------------------+
procedure TGA5400S.CDDataSet_CDSet2_Open_Procedure(m_ID,m_DTE : String);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    with CDSet2 do
    begin
      Close;
      Sql.Clear;
      sString := ' SELECT SUM(OT)	 OT  FROM GASPWRKT  '
                +' WHERE ID = ''' + m_ID + ''' '
                +' AND SUBSTRING(GASPWRKT.DTE,1,6) = ''' + Trim(m_DTE) + ''' ';

      Sql.Text := sString;          
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GASPWRKT5400:					|
//#|	Description	: 특근사항테이블을 조회한다.				|
//#|	Relational Table: GASPWRKT, GAINSAMT					|
//#+------------------------------------------------------------------------------+
procedure TGA5400S.CDDataSet_CDSet1_Open_Procedure(m_ID,m_DEPTCD,m_DTE1,m_DTE2 : String);
var
  sString : String;
begin
     Try
       Screen.Cursor := crSqlWait;

       with CDSet1 do
       begin
         Sql.Clear;
         sString := ' SELECT  A.*, B.NM NM '
                   +' FROM GASPWRKT A, GAINSAMT B, GBSALBCT C '
                   +' WHERE A.ID = B.ID '
                   +'   AND A.ID = C.ID '
                   +'   AND C.JOBTYPE1_CD = ''1'' ';

         if Trim(m_ID) <> '' then
           sString := sString + ' AND A.ID = ''' + Trim(m_ID) + ''' ';

         if Trim(m_DEPTCD) <> '' then
           sString := sString + ' AND A.DEPT_CD = ''' + Trim(m_DEPTCD) + ''' ';

         if Trim(m_DTE1) <> '' then
         begin
           sString := sString + ' AND (A.DTE >= ''' + Trim(m_DTE1) + ''' AND A.DTE <= ''' + Trim(m_DTE2) + ''' )';
           //sString := sString + ' AND A.DTE BETWEEN ''' + Trim(m_DTE1) + ''' AND ''' + Trim(m_DTE2) + ''' ';
         end;

         sString := sString + ' AND ( A.IN_FLAG IS NULL OR IN_FLAG != ''Y'' ) ';
         sString := sString + ' ORDER BY A.DTE, A.DEPT_CD,A.ID';

         Sql.Text := sString;
         Open;
       end;

     Finally
       Screen.Cursor := crDefault;
     end;
end;


procedure TGA5400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5400S := nil;
   Action := caFree;
end;

procedure TGA5400S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA5400S.bbt_printClick(Sender: TObject);
var
  i : Integer;
begin
  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
    ShowMessage('데이터가 존재하지 않습니다.' + #13
              + '데이터를 조회하신후 인쇄버튼을 누르세요!');
    Exit;
  end;

  if  CDSet1.State in [dsEdit, dsInsert] then
  begin
    ShowMessage('변경사항이 있습니다 !+'#13+'먼저, 저장을 하십시요...');
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8890R := TGA8890R.create(Application);
    GA8890R.QuickRep1.PreviewInitialState :=  wsMaximized;

    for i := st_Approval.Count-1 downto 0 do
    begin
      if i = st_Approval.Count-1 then
        GA8890R.QRlbl_5.Caption := st_Approval[i]
      else if i = st_Approval.Count-2 then
        GA8890R.QRlbl_4.Caption := st_Approval[i]
      else if i = st_Approval.Count-3 then
        GA8890R.QRlbl_3.Caption := st_Approval[i]
      else if i = st_Approval.Count-4 then
        GA8890R.QRlbl_2.Caption := st_Approval[i]
      else if i = st_Approval.Count-5 then
        GA8890R.QRlbl_1.Caption := st_Approval[i];
    end;

    if st_Approval.Count <> 5 then
    begin
      if st_Approval.Count = 4 then
      begin
        GA8890R.QRShp_1.Width := 0;
        GA8890R.QRlbl_1.Caption := '';
        GA8890R.QRlbl_1.Width := 0;
        GA8890R.QRLbl_6.Left := GA8890R.QRLbl_6.Left+60;
        GA8890R.QRShp_6.Left := GA8890R.QRShp_6.Left+60;
        GA8890R.QRShp_7.Left := GA8890R.QRShp_7.Left+60;
        GA8890R.QRShp_7.Width := GA8890R.QRShp_7.Width-60;
      end
      else if st_Approval.Count = 3 then
      begin
        GA8890R.QRShp_1.Width := 0;
        GA8890R.QRlbl_1.Caption := '';
        GA8890R.QRlbl_1.Width := 0;
        GA8890R.QRShp_2.Width := 0;
        GA8890R.QRlbl_2.Caption := '';
        GA8890R.QRlbl_2.Width := 0;

        GA8890R.QRLbl_6.Left := GA8890R.QRLbl_6.Left+120;
        GA8890R.QRShp_6.Left := GA8890R.QRShp_6.Left+120;
        GA8890R.QRShp_7.Left := GA8890R.QRShp_7.Left+120;
        GA8890R.QRShp_7.Width := GA8890R.QRShp_7.Width-120;
      end
      else if st_Approval.Count = 2 then
      begin
        GA8890R.QRShp_1.Width := 0;
        GA8890R.QRlbl_1.Caption := '';
        GA8890R.QRlbl_1.Width := 0;
        GA8890R.QRShp_2.Width := 0;
        GA8890R.QRlbl_2.Caption := '';
        GA8890R.QRlbl_2.Width := 0;
        GA8890R.QRShp_3.Width := 0;
        GA8890R.QRlbl_3.Caption := '';
        GA8890R.QRlbl_3.Width := 0;

        GA8890R.QRLbl_6.Left := GA8890R.QRLbl_6.Left+180;
        GA8890R.QRShp_6.Left := GA8890R.QRShp_6.Left+180;
        GA8890R.QRShp_7.Left := GA8890R.QRShp_7.Left+180;
        GA8890R.QRShp_7.Width := GA8890R.QRShp_7.Width-180;
      end;
    end;

    CDSet1.First;
    GA8890R.CDSet1.Clone(CDSet1);
    //GA8890R.QRlbl_dept.Caption := cbb_Dept.Text;
    GA8890R.QRlbl_dept.Caption := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,0];

    for i := 0 to Memo1.Lines.Count-1 do
      GA8890R.QRMemo1.Lines.Add(Memo1.Lines[i]);

    GA8890R.QRLabel4.Caption := Edit1.Text;
    GA8890R.QRLabel5.Caption := Edit2.Text;

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA8890R.QuickRep1.Preview;
      GA8890R.Close;
    end
    else if (Sender as TBitBtn).Tag = 2 then
    begin
      GA8890R.QuickRep1.Print;
      GA8890R.Close;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5400S.bbt_findClick(Sender: TObject);
begin
  with CDSet1 do
  begin
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                [mbYes,mbNo], 0 ) of
        mrYes :
        begin
          CDSet1.Post;

          if iResult = 'OK' then ShowMessage('저장 되었습니다 !');
        end;
      end;
  end;

  Try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    Screen.Cursor := crSqlWait;

    CDDataSet_CDSet1_Open_Procedure('',
                                    cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1],
                                    DateToStr2(DTP1.Date),
                                    DateToStr2(DTP2.Date));
    //결재구분별조회
    CDSet1.Filter := '';
    case RG1.ItemIndex of
    0: // 전체
     begin
       CDSet1.Filtered := False;
     end;
    1: // 미확인
     begin
       CDSet1.Filter := 'APPR_YN <> ''Y''';
       CDSet1.Filtered := True;
     end;
    2: // 확인
     begin
       CDSet1.Filter := 'APPR_YN = ''Y''';
       CDSet1.Filtered := True;
     end;
    end;

    if Sender =  bbt_find then
    begin
    if CDSet1.IsEmpty then
    begin
      pl_Wait2.Visible := False;
      ShowMessage('자료가 없습니다 !');
      Exit;
    end;
    end;

    DBGrid1.SelectedIndex := 1;
    DBGrid1.SetFocus;
    
  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5400S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  With CDSet1 do
  begin
    if FieldByName('APPR_YN').AsString = 'Y' then
    begin
      ShowMessage('확인된 초과근무는 삭제가 않됩니다 !');
      Exit;
    end;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  CDSet1.Delete;

  ShowMessage('삭제되었습니다 !');
end;

procedure TGA5400S.bbt_saveClick(Sender: TObject);
var
  GAINI: TIniFile;
  sString : String;
  i : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;

    if CDSet1.State in [DsEdit, DsInsert] then
    begin
      CDSet1.Post;
      
      ShowMessage('저장되었습니다 !');
    end;

    for i := 0 to Memo1.Lines.Count-1 do
    begin
      sString := sString+Memo1.Lines[i]+'★';
    end;

    GAINI := TIniFile.Create('..\cfg\GA.INI');
    GAINI.EraseSection('GA5400');
    GAINI.WriteString('GA5400', '업무내역',sString);
    GAINI.WriteString('GA5400', '근무장소',Edit1.Text);
    GAINI.WriteString('GA5400', '전화번호',Edit2.Text);

  finally
    GAINI.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5400S.bbt_inputClick(Sender: TObject);
begin 
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    bbt_find.SetFocus;
    Exit;
  end;

  if Trim(ed_NAME.Text) = '' then
  begin
    ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
    ed_NAME.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if Trim(ed_ID.Text) = '' then exit;

    CDDataSet_CDSetnm_Open_Procedure(ed_ID.Text);

    if CDSetnm.IsEmpty then
    begin
      ShowMessage('인사정보에 등록되지 않은 사번입니다 !');

      DBGrid1.SelectedIndex := 0;
      DBGrid1.SetFocus;
      Exit;
    end;

//    if CDSetnm.FieldByName('DEPT_CD').AsString <>  s_UserDept then
//    begin
//      if MessageDlg('소속부서가 틀립니다 !'+#13+'계속 입력하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
//      begin
//        DBGrid1.SelectedIndex := 0;
//        DBGrid1.SetFocus;
//        Exit;
//      end;
    //end;

    if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
    begin
      ShowMessage('퇴직처리된 사원입니다 !');
      Exit;
    end;

    if CDSet1.Locate('ID', ed_ID.Text, []) then
    begin
      if CDSet1.Locate('DTE', gb_CurrDate, []) then
      begin
        ShowMessage('이미 입력된 사항입니다 !');
        ed_NAME.Clear;
        ed_NAME.SetFocus;
        exit;
      end;
    end;

    CDSet1.Append;
    CDSet1.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
    CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;
    CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
    CDSet1.FieldByName('POSRK_CD').Value := CDSetnm.FieldByName('POSRK_CD').Value;
    CDSet1.FieldByName('DEPT_CD').Value := CDSetnm.FieldByName('DEPT_CD').Value;
  //     CDSet1.FieldByName('COST_UNT_CD').Value := st_DeptCd[cbb_Dept.ItemIndex];
    //CDSet1.FieldByName('COST_UNT_CD').Value := CDSetnm.FieldByName('COST_UNT_CD').Value;
    CDSet1.FieldByName('REAPP_CLS').Value := 'N';
    CDSet1.FieldByName('DTE').Value := gb_CurrDate;
    CDSet1.FieldByName('OT_WORKAT').Value := Edit1.Text;
    CDSet1.FieldByName('REM').Value := Edit2.Text;

  finally
    Screen.Cursor := crDefault;
  end;

  DBGrid1.SelectedIndex := 2;
  DBGrid1.SetFocus;
end;

procedure TGA5400S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA5400S.DTP1Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  if DTP1.Date > DTP2.Date then
  begin
    DTP2.Date := DTP1.Date;
  end;
end;

procedure TGA5400S.DTP2Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  if DTP1.Date > DTP2.Date then
  begin
    DTP1.Date := DTP2.Date;
  end;
end;

procedure TGA5400S.CDSet1DTEChange(Sender: TField);
var
  dDate,dSDate,dEDate : TDate;
begin
   if Length(CDSet1.FieldByName('DTE').AsString) >= 6 then
   begin
     CDDataSet_CDSet2_Open_Procedure(CDSet1.FieldByName('ID').Value,
                                     Copy(CDSet1.FieldByName('DTE').Value,1,6));
   end;
   
   if Length(CDSet1.FieldByName('DTE').AsString) = 8 then
   begin
     Try
       dDate := StrToDate(InsertBar(CDSet1.FieldByName('DTE').AsString));

       {if (dDate < DTP1.Date) or (dDate > DTP2.Date) then
       begin
            ShowMessage('조회조건의 특근일자범위를 벗어났습니다 !');
            CDSet1.FieldByName('DTE').AsString := DateToStr2(DTP1.Date);
            Exit;
       end;
       }
     except
       ShowMessage('올바른 날짜형식이 아닙니다 !');
       CDSet1.FieldByName('DTE').AsString := '';
       Exit;
     end;
   end;
end;

procedure TGA5400S.CDSet1HOLI_STMChange(Sender: TField);
var
  tSTime,tETime : TTime;
begin
  if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 0) or
     (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 0) then
  begin
    CDSet1.FieldByName('HOLI').AsString := '';
    Exit;
  end
  else
    CDSet1.FieldByName('HOLI').AsString := '1';

  if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 4) and
     (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 4) then
  begin
    tSTime := StrToTime(Copy(CDSet1.FieldByName('HOLI_STM').AsString,1,2) + ':' +
              Copy(CDSet1.FieldByName('HOLI_STM').AsString,3,2));
    tETime := StrToTime(Copy(CDSet1.FieldByName('HOLI_ETM').AsString,1,2) + ':' +
              Copy(CDSet1.FieldByName('HOLI_ETM').AsString,3,2));
    if tSTime + StrToTime('08:00') > tETime then
    begin
      tETime := tSTime + StrToTime('08:00');
      CDSet1.FieldByName('HOLI_ETM').AsString := FormatDateTime('hhmm',tETime);
    end;
  end;
end;

procedure TGA5400S.CDSet1HOLI_ETMChange(Sender: TField);
var
  tSTime,tETime : TTime;
begin
  if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 0) or
     (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 0) then
  begin
       CDSet1.FieldByName('HOLI').AsString := '';
       Exit;
  end
  else
       CDSet1.FieldByName('HOLI').AsString := '1';

  if (Length(Trim(CDSet1.FieldByName('HOLI_STM').AsString)) = 4) and
     (Length(Trim(CDSet1.FieldByName('HOLI_ETM').AsString)) = 4) then
  begin
    tETime := StrToTime(Copy(CDSet1.FieldByName('HOLI_ETM').AsString,1,2) + ':' +
              Copy(CDSet1.FieldByName('HOLI_ETM').AsString,3,2));
    tSTime := StrToTime(Copy(CDSet1.FieldByName('HOLI_STM').AsString,1,2) + ':' +
              Copy(CDSet1.FieldByName('HOLI_STM').AsString,3,2));
    if tETime - StrToTime('08:00') < tSTime then
    begin
      tSTime := tETime - StrToTime('08:00');
      CDSet1.FieldByName('HOLI_STM').AsString := FormatDateTime('hhmm',tSTime);
    end;
  end;
end;

procedure TGA5400S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : bbt_saveClick(Sender);
        mrCancel : CanClose := False;
    end;
end;

procedure TGA5400S.CDSet1NGTChange(Sender: TField);
begin
  if CDSet1NGT.Value = 0 then
  begin
    CDSet1NGT_STM.Value := '';
    CDSet1NGT_ETM.Value := '';
  end
  else
  begin
    CDSet1NGT_STM.Value := '2200';
    CDSet1NGT_ETM.Value := '0700';
  end;
end;

procedure TGA5400S.CDSet1BeforeClose(DataSet: TDataSet);
begin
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
          if iResult = 'OK' then
            ShowMessage('저장 되었습니다 !');
        end;
      end;
end;

procedure TGA5400S.CDSet1AfterEdit(DataSet: TDataSet);
begin
     DS_Edit   := True;
     DataSet.FieldByName('EDIT_ID').AsString := s_UserID;
end;

procedure TGA5400S.RG1Click(Sender: TObject);
begin
  if CDSet1.Active then CDSet1.Active := False;
end;

procedure TGA5400S.CDSet1AfterScroll(DataSet: TDataSet);
begin
  With CDSet1 do
  begin
    if FieldByName('APPR_YN').AsString = 'Y' then
         DBGrid1.Options := DBGrid1.Options - [dgEditing]
    else
         DBGrid1.Options := DBGrid1.Options + [dgEditing];
  end;
end;

procedure TGA5400S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
     if (Sender as TDBGrid).DataSource.DataSet.FieldByName('APPR_YN').AsString = 'Y' then
     begin
          if (DataCol = 1) or (DataCol = 0) then
          begin
               with (Sender as TDBGrid).Canvas do
               begin
                    Brush.Color := $0080FF00;
                    FillRect(Rect);
                    TextOut(Rect.Left,Rect.Top,Column.Field.Text);
                    //if (Column.Field.Tag = 1) and (Length(Column.Field.Text) > 0) then
                    //     TextOut(Rect.Left,Rect.Top,InsertBar(Column.Field.Text))
               end;
          end;
     end;
end;

procedure TGA5400S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo2.Visible = True then Memo2.Visible := False
          else Memo2.Visible := True;
     end;
end;

procedure TGA5400S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    Case CDSet1.FieldByName('N_BB').AsInteger of
      1 :
          begin
             CDSet1.FieldByName('OT').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
          end;
      2 :
          begin
             CDSet1.FieldByName('HOLI').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
          end;
      3 :
          begin
             CDSet1.FieldByName('NGT').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
          end;
      4 :
          begin
             CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
          end;
      5 :
          begin
             CDSet1.FieldByName('TVAC').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
          end;
      6 :
          begin
             CDSet1.FieldByName('N_CARRYOVER').AsInteger := CDSet1.FieldByName('N_CC').AsInteger;
          end;
    end;
    CDSet1.Post;
    if DS_Insert = True then
         iResult := FAllTableFieldInsertQuery_I(CDSet1,'GASPWRKT')
    else if DS_Edit = True then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GASPWRKT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
    DS_Insert := False;
    DS_Edit := False;
  end;
end;

procedure TGA5400S.CDSet1BeforeDelete(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GASPWRKT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5400S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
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

       GA1001S := TGA1001S.Create(Application);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT  ID ,'
                 +'    NM,	'    //*성명*/
                 +'    SSN,	'    //*주민등록번호*/
                 +'    JOBTYPE_CD,'    //*현재직종코드*/
                 +'    POSRK_CD,	'    //*현재직급코드*/
                 +'    DEPT_CD,   '
                 +'    RET_DTE    '
                 +' FROM GAINSAMT '
                 +' WHERE (NM = ''' + Trim(ed_NAME.Text)+''' '
                 +'    OR  ID = ''' + Trim(ed_NAME.Text)+''') ';
       if Trim(cb_deptcd.text) <> '' then
          sString := sString  + ' AND DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1])  + ''' ' ;
                 
       GA1001S.CDSetnm.SQL.Text := sString;
       memo2.Text := '';
       Memo2.Text := sString;
       GA1001S.CDSetnm.Open;

       if GA1001S.CDSetnm.IsEmpty then
       begin
         ShowMessage('동일명이 없습니다 !');
         GA1001S.Destroy;
         Exit;
       end;

       //동명이인이 없을경우 조회한다
       if ( GA1001S.CDSetnm.RecordCount = 1 ) then
       begin
         ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Destroy;
       end
       else
       begin
       //동명이인이 있을 경우 화면을 띄운다
           if GA1001S.ShowModal = mrOk then
           begin
             ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
             ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
             GA1001S.Destroy;
           end;
       end;
       bbt_findClick(NIL);
       bbt_inputClick(NIL);
     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA5400S.BitBtn1Click(Sender: TObject);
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


procedure TGA5400S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
    ed_ID.Clear;
end;

procedure TGA5400S.DBGrid1DblClick(Sender: TObject);
begin
(*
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
*)  
end;


procedure TGA5400S.cb_deptcdChange(Sender: TObject);
begin
  if CDSet1.Active then  CDSet1.Active := False;
end;

procedure TGA5400S.CDSet1OT_ETMChange(Sender: TField);
begin
   if StrToInt(CDSet1OT_STM.Value) < StrToInt(CDSet1OT_ETM.Value) then
   begin
      CDSet1.FieldByName('N_CC').AsFloat := StrToInt(Copy(CDSet1OT_ETM.Value,1,2)) - StrToInt(Copy(CDSet1OT_STM.Value,1,2));
   end;
end;

procedure TGA5400S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cb_deptcd.ItemIndex := -1;
end;

procedure TGA5400S.CDSet1CalcFields(DataSet: TDataSet);
begin
   Case CDSet1.FieldByName('N_BB').AsInteger of
      1 : CDSet1.FieldByName('BB_STRING').AsString :=  '시 간 외 근 무';
      2 : CDSet1.FieldByName('BB_STRING').AsString :=  '휴 일 근 무';
      3 : CDSet1.FieldByName('BB_STRING').AsString :=  '야 간 근 무';
      4 : CDSet1.FieldByName('BB_STRING').AsString :=  '통 상 야 근';
      5 : CDSet1.FieldByName('BB_STRING').AsString :=  '명 절 근 무';
      6 : CDSet1.FieldByName('BB_STRING').AsString :=  '야간가산일(간호부)';
      else
          CDSet1.FieldByName('BB_STRING').AsString :=  '';
   end;
end;

procedure TGA5400S.DBGrid1ColExit(Sender: TObject);
var
  nValue : Integer;
begin
  if DBGrid1.SelectedIndex = 5 then
  begin
         if StrToInt(CDSet1OT_STM.Value) < StrToInt(CDSet1OT_ETM.Value) then
         begin
            //CDSet1.FieldByName('N_CC').AsFloat
            nValue := StrToInt(Copy(CDSet1OT_ETM.Value,1,2)) - StrToInt(Copy(CDSet1OT_STM.Value,1,2));
            if ((CDSet1.FieldByName('N_BB').AsInteger = 2) and ( nValue < 8)) then // 휴일이고 8시간이 못되는경우
            begin
                ShowMessage('근무시간을 확인하시기 바랍니다.' + #13#13 + '휴일기본시간은 8시간입니다.');
                DBGrid1.SelectedIndex := 5;
                exit;
            end
            else if ((CDSet1.FieldByName('N_BB').AsInteger = 2) and ( nValue >= 8)) then // 휴일이고 8시간이 못되는경우
            begin
                CDSet1.FieldByName('N_CC').AsFloat := 1;
            end
            else if ((CDSet1.FieldByName('N_BB').AsInteger = 3) and ( nValue < 8)) then // 야간이고 8시간이 못되는경우
            begin
                ShowMessage('근무시간을 확인하시기 바랍니다.' + #13#13 + '야간 기본시간은 8시간입니다.' + #13#13
                          + '기본시간이 안되는경우 시간외로 처리됩니다.');
                CDSet1.FieldByName('N_BB').AsInteger := 1;
                CDSet1.FieldByName('N_CC').AsFloat := nValue;
            end
            else if ((CDSet1.FieldByName('N_BB').AsInteger = 3) and ( nValue >= 8)) then // 야간이고 8시간이 못되는경우
                CDSet1.FieldByName('N_CC').AsFloat := nValue
            else
                CDSet1.FieldByName('N_CC').AsFloat := nValue;
         end;
   end;
end;

procedure TGA5400S.CDSet1AfterInsert(DataSet: TDataSet);
begin
    if DataSet.State in [DsInsert] then DS_Insert := True;
end;

procedure TGA5400S.CDSet1AfterPost(DataSet: TDataSet);
begin
  DS_Insert := False;
  DS_Edit   := False;
end;

end.

