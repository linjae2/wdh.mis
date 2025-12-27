// 프로그램명 : 연간근태현황(GA5300S)
unit GA5300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, DBGridEH,
  DBCtrls, Db, DBClient, ComCtrls, ADODB, Variants,  AdvCombo,
  ColCombo;

type
  TGA5300S = class(TForm)
    dbgd_1: TDBGrid;
    DS1: TDataSource;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    SpinEditYY: TSpinEdit;
    rg_1: TRadioGroup;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBNavigator1: TDBNavigator;
    bbt_find: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1DTE01: TIntegerField;
    CDSet1DTE02: TIntegerField;
    CDSet1DTE03: TIntegerField;
    CDSet1DTE04: TIntegerField;
    CDSet1DTE05: TIntegerField;
    CDSet1DTE06: TIntegerField;
    CDSet1DTE07: TIntegerField;
    CDSet1DTE08: TIntegerField;
    CDSet1DTE09: TIntegerField;
    CDSet1DTE10: TIntegerField;
    CDSet1DTE11: TIntegerField;
    CDSet1DTE12: TIntegerField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1CLS_CD: TStringField;
    bbt_excel: TBitBtn;
    ed_NAME: TEdit;
    Label10: TLabel;
    ed_ID: TEdit;
    ed_DEPT_NM: TEdit;
    DBLCBox003: TDBLookupComboBox;
    Label3: TLabel;
    RG2: TRadioGroup;
    StaticText1: TStaticText;
    Memo1: TMemo;
    cb_deptcd: TColumnComboBox;
    CDSet3: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    DS3: TDataSource;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure dbgd_1DblClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ed_NAMEChange(Sender: TObject);
    procedure bbt_excelClick(Sender: TObject);
    procedure DBLCBox003KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);

  private
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5300S: TGA5300S;

implementation

uses
    GA1001T, GA5310T, GA5820T, GADMCOT, mUtils    ;

{$R *.DFM}


procedure TGA5300S.FormShow(Sender: TObject);
begin

  //----------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: CCDEPART
  //----------------------------------------------------------------------
  With CDSet3 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL                 ');
    Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1        ');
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

  with GADMCOS do
  begin
    // 직종
    CDSet005.Active := False;
    CDSet005.Active := True;
    // 직급
    CDSet007.Active := False;
    CDSet007.Active := True;
    // 근태구분
    CDSet003.Active := False;
    CDSet003.Active := True;
    // 근태사유
    CDSet003r.Active := False;
    CDSet003r.Active := True;
    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    // 현 시스템의 일자를 가져온다.
    SpinEditYY.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
  end;

  cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept);
  ed_NAME.SetFocus ;
end;

procedure TGA5300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5300S := nil;
   Action := caFree;
end;

procedure TGA5300S.bbt_closeClick(Sender: TObject);
begin
   GA5300S.Close;
   GA5300S.Free;
end;

procedure TGA5300S.bbt_findClick(Sender: TObject);
var
  sString,m_CLS_CD : String;
begin
  try
    if (rg_1.ItemIndex = 1) then
    begin
      if (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) = NULL) then
      begin
        MessageDlg('소속부서를 선택하세요 !', mtWarning, [mbOk], 0);
        Exit;
      end;
    end;
    //근태구분전체일경우
    if not ((Trim(DBLCBox003.Text) = '%') or (Trim(DBLCBox003.Text) = '') or (Trim(DBLCBox003.Text) = '')) then
      m_CLS_CD := Trim(DBLCBox003.KeyValue)
    else
      m_CLS_CD :=  '';

    pl_Wait2.Visible := True;
    Application.ProcessMessages;
    Screen.Cursor := crHourGlass ;//모래시계시작

    //--------------------------------------------------------------------------
    // Description	: 연간근태현황을 조회한다.
    // Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;
    CDSet1.SQL.Add( ' SELECT                                                          ' );
    CDSet1.SQL.Add( '    C.DEPT_CD      DEPT_CD,                                      ' );
    CDSet1.SQL.Add( '    C.JOBTYPE_CD   JOBTYPE_CD,                                   ' );
    CDSet1.SQL.Add( '    C.POSRK_CD     POSRK_CD,                                     ' );
    CDSet1.SQL.Add( '    C.NM           NM,                                           ' );
    CDSet1.SQL.Add( '    C.ID           ID,                                           ' );
    CDSet1.SQL.Add( '    B.CLS_CD       CLS_CD,                                       ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''01'' THEN 1 END) DTE01, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''02'' THEN 1 END) DTE02, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''03'' THEN 1 END) DTE03, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''04'' THEN 1 END) DTE04, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''05'' THEN 1 END) DTE05, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''06'' THEN 1 END) DTE06, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''07'' THEN 1 END) DTE07, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''08'' THEN 1 END) DTE08, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''09'' THEN 1 END) DTE09, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''10'' THEN 1 END) DTE10, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''11'' THEN 1 END) DTE11, ' );
    CDSet1.SQL.Add( '    SUM(CASE SUBSTRING(B.DTE,5,2) WHEN ''12'' THEN 1 END) DTE12  ' );
    CDSet1.SQL.Add( ' FROM GAWRKSAT A, GAWRKSDT B, GAINSAMT C, GBSALBCT D             ' );
    CDSet1.SQL.Add( ' WHERE A.ID = B.ID                                               ' );
    CDSet1.SQL.Add( ' AND C.ID   = B.ID                                               ' );
    CDSet1.SQL.Add( ' AND C.ID   = D.ID                                               ' );
    CDSet1.SQL.Add( ' AND A.SDTE = B.SDTE                                             ' );
    CDSet1.SQL.Add( ' AND SUBSTRING(B.DTE,1,4) = ''' + SpinEditYY.Text + '''          ');
    if (rg_1.ItemIndex = 1) then
       CDSet1.SQL.Add('  AND C.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ');
    if Trim(ed_ID.Text) <> '' then
       CDSet1.SQL.Add(' AND C.ID = ''' + ed_ID.Text + ''' ');
    if Trim(m_CLS_CD) <> '' then
       CDSet1.SQL.Add(' AND A.CLS_CD = ''' + m_CLS_CD + ''' ');
    if RG2.ItemIndex = 0 then
    else if RG2.ItemIndex = 1 then  // 의료직
        CDSet1.SQL.Add(' AND D.JOBTYPE_CD in  (''16'', ''17'')              ')
    else if RG2.ItemIndex = 2 then  // 사무직
        CDSet1.SQL.Add(' AND D.JOBTYPE_CD in  (''31'',''35'',''37'',''41'') ')
    else if RG2.ItemIndex = 3 then // 간호보건직
        CDSet1.SQL.Add(' AND D.JOBTYPE_CD in  ( ''32'',''34'',''39'')       ');

    //2013.06.14 ㅇ여기는 결재완료를 안했기 때문에 일단은 조건에 막는다-start
    //CDSet1.SQL.Add(' AND A.YN = ''Y''                                                  ');
    //2013.06.14 ㅇ여기는 결재완료를 안했기 때문에 일단은 조건에 막는다-end

    CDSet1.SQL.Add(' GROUP BY C.ID, B.CLS_CD, C.DEPT_CD, C.JOBTYPE_CD, C.POSRK_CD, C.NM');

    memo1.Text := CDSet1.SQL.Text;
    CDSet1.Open;

    //해당자료가 없을시 메시지
    if CDSet1.IsEmpty then
    begin
      pl_Wait2.Visible := False;
      MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
    end;

  finally
    pl_Wait2.Visible := False;

    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA5300S.dbgd_1DblClick(Sender: TObject);
begin
   //해당월이 아닌 셀을 더블클릭했을 때 exit
   if (dbgd_1.SelectedIndex-5) < 1 then
     Exit;
   //해당월이 0인 셀을 더블클릭했을 때 exit
   if dbgd_1.Columns[dbgd_1.SelectedIndex].Field.AsString = '0' then
     Exit;

   //근태상세현황 화면을 활성화
   GA5310S := TGA5310S.create(nil);

   try
     GA5310S.showModal;

   finally
     GA5310S.Free;
   end;
end;

procedure TGA5300S.bbt_printClick(Sender: TObject);
begin
  if GA5820S = nil then
  begin
   GA5820S := TGA5820S.create(Application); //화면을 활성화
   GA5820S.show
  end
  else
  begin
    GA5820S.WindowState := wsNormal;
    GA5820S.Show;
  end;
end;

procedure TGA5300S.rg_1Click(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA5300S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
   begin
     if ( Length(Trim(ed_NAME.Text)) = 0 ) then
     begin
       ShowMessage('성명을 입력후 Enter키를 누르십시오.');
       ed_NAME.SetFocus;
       exit;
     end;
       
     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT          '
                 +'    ID,	        '    //*Y*/	/*개인번호*/
                 +'    NM,		      '    //*성명*/
                 +'    SSN,		      '    //*주민등록번호*/
                 +'    JOBTYPE_CD,	'    //*현재직종코드*/
                 +'    POSRK_CD,	  '    //*현재직급코드*/
                 +'    DEPT_CD,     '
                 +'    RET_DTE      '
                 +'FROM GAINSAMT    '
                 +'WHERE NM = ''' + Trim(ed_NAME.Text)+ ''' '
                 +'   OR ID = ''' + Trim(ed_NAME.Text)+ ''' ';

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
          ed_DEPT_NM.Text := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
          GA1001S.Free;
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
          ed_DEPT_NM.Text := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
          GA1001S.Free;
       end;

       bbt_findClick(Sender);
       
     finally
       Screen.Cursor := crDefault;
     end;
     
   end;
end;

procedure TGA5300S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
  begin
    ed_ID.Clear;
    ed_DEPT_NM.Clear;
  end;
end;

procedure TGA5300S.bbt_excelClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  CDSToExcel(CDSet1);
end;

procedure TGA5300S.DBLCBox003KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox003.KeyValue := '';
  end;
end;

procedure TGA5300S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
