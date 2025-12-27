//------------------------------------------------------------------------------
// 프로그램명 : 근무상황점검표조회(근태집계)(GA5800S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA5800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Grids, DBGridEH, Mask, Spin, Buttons, ExtCtrls,
  DBCtrls, Db, DBClient, DBGrids, Variants, ADODB, AdvCombo,
  ColCombo;

type
  TGA5800S = class(TForm)
    dbgd_1: TDBGrid;
    DS1: TDataSource;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label14: TLabel;
    Panel4: TPanel;
    rg_2: TRadioGroup;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBNavigator1: TDBNavigator;
    CDSet1: TADOQuery;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1DTE21: TIntegerField;
    CDSet1DTE22: TIntegerField;
    CDSet1DTE04: TIntegerField;
    CDSet1DTE02: TIntegerField;
    CDSet1DTE01: TIntegerField;
    CDSet1DTE07: TIntegerField;
    CDSet1DTE23: TIntegerField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Ca_No: TIntegerField;
    Panel1: TPanel;
    cb_deptcd: TColumnComboBox;
    CDSet4: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    Memo1: TMemo;
    rg_1: TRadioGroup;
    Panel3: TPanel;
    Label1: TLabel;
    SDTE: TDateTimePicker;
    Label2: TLabel;
    EDTE: TDateTimePicker;
    BitBtn1: TBitBtn;
    bbt_print: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    CDSet1DTE30: TIntegerField;
    CDSet1DTE24: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rg_2Click(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure dbgd_1DblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5800S: TGA5800S;

implementation

uses
    GA1000T,
    GA8895B,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}


procedure TGA5800S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;

    //----------------------------------------------------------------------
    // Description	: 공통부서테이블을 조회한다.(인사사용만)
    // Relational Table: CCDEPART
    //----------------------------------------------------------------------
  With CDSet4 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL ');
    Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
    Open;

    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(Fields[1].AsString);
           Strings.Add(Fields[0].AsString);
           //Strings.Add(FieldByName('DEPT_NM').AsString);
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
      // 현재날짜
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      SDTE.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      EDTE.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;
    cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept)

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5800S := nil;
   Action := caFree;
end;

procedure TGA5800S.bbt_closeClick(Sender: TObject);
begin
   GA5800S.Close;
   GA5800S.Free;
end;

procedure TGA5800S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
//파라미터의 대입
   if (rg_2.ItemIndex = 1) then
   begin
     if (Trim(cb_deptcd.Text) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) = '') then
     begin
       MessageDlg('소속부서를 선택하세요.', mtWarning, [mbOk], 0);
       Exit;
     end;
   end;

   try
     pl_Wait2.Visible := True;
     Application.ProcessMessages;

     {월의 자릿수가 1자리면서 값이 10보다 작을때 앞에 '0'을 붙여주기 위해}
     //if ( Length(SpinEditMM.Text) = 1 ) and ( SpinEditMM.Value < 10 )then
     //  SpinEditMM.Text := '0'+SpinEditMM.Text;

     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAWRKSDT5800					|
     //	Description	: 근무상황점검표(근태집계)를 조회한다.			|
     //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT				|
     //-------------------------------------------------------------------------
     with CDSet1 do
     begin
      Sql.Clear;
{//2014.02.18까지 사용본 -start
      Sql.Add(' SELECT A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD,                     ');
      Sql.Add( '     A.POSRK_CD POSRK_CD, A.NM NM, A.ID ID,                            ');
      Sql.Add( '     ISNULL(SUM(DTE01),0)	DTE01,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE02),0)	DTE02,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE03),0)	DTE03,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE04),0)	DTE04,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE05),0)	DTE05,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE06),0)	DTE06,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE07),0)	DTE07,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE08),0)	DTE08,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE09),0)	DTE09,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE10),0)	DTE10,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE11),0)	DTE11,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE12),0)	DTE12,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE13),0)	DTE13,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE14),0)	DTE14,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE15),0)	DTE15,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE16),0)	DTE16                                        ');
      Sql.Add( ' FROM                                                                  ');
      Sql.Add( ' ( SELECT A.*,B.NM,B.JOBTYPE_CD,B.POSRK_CD,B.COST_UNT_CD DEPT_CD FROM  ');
      Sql.Add( ' (                                                                     ');
      Sql.Add( '  SELECT GAWRKSAT.ID ID,                                               ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''01'' THEN 1 END)	DTE01,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''02'' THEN 1 END)	DTE02,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''03'' THEN 1 END)	DTE03,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''04'' THEN 1 END)	DTE04,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''05'' THEN 1 END)	DTE05,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''06'' THEN 1 END)	DTE06,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''07'' THEN 1 END)	DTE07,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''08'' THEN 1 END)	DTE08,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''09'' THEN 1 END)	DTE09,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''10'' THEN 1 END)	DTE10,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''11'' THEN 1 END)	DTE11,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''12'' THEN 1 END)	DTE12,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''18'' THEN 1 END)	DTE13,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''19'' THEN 1 END)	DTE14,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''20'' THEN 1 END)	DTE15,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''21'' THEN 1 END)	DTE16          ');
      Sql.Add( '  FROM GAWRKSAT, GAWRKSDT                                              ');
      Sql.Add( '  WHERE GAWRKSAT.ID = GAWRKSDT.ID                                      ');
      Sql.Add( '  AND GAWRKSAT.SDTE = GAWRKSDT.SDTE                                    ');
//2014.02.18까지 사용본 -end}

      Sql.Add(' SELECT A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD,                     ');
      Sql.Add( '     A.POSRK_CD POSRK_CD, A.NM NM, A.ID ID,                            ');
      Sql.Add( '     ISNULL(SUM(DTE21),0)	DTE21,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE22),0)	DTE22,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE04),0)	DTE04,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE02),0)	DTE02,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE01),0)	DTE01,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE07),0)	DTE07,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE23),0)	DTE23,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE30),0)	DTE30,                                       ');
      Sql.Add( '     ISNULL(SUM(DTE24),0)	DTE24                                        ');
      Sql.Add( ' FROM                                                                  ');
      Sql.Add( ' ( SELECT A.*,B.NM,B.JOBTYPE_CD,B.POSRK_CD,B.COST_UNT_CD DEPT_CD FROM  ');
      Sql.Add( ' (                                                                     ');
      Sql.Add( '  SELECT GAWRKSAT.ID ID,                                               ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''21'' THEN 1 END)	DTE21,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''22'' THEN 1 END)	DTE22,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''04'' THEN 1 END)	DTE04,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''02'' THEN 1 END)	DTE02,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''01'' THEN 1 END)	DTE01,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''07'' THEN 1 END)	DTE07,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''23'' THEN 1 END)	DTE23,         ');
      Sql.Add( '      0                                               	DTE30,         ');
      Sql.Add( '      SUM(CASE GAWRKSDT.CLS_CD WHEN ''24'' THEN 1 END)	DTE24          ');
      Sql.Add( '  FROM GAWRKSAT, GAWRKSDT                                              ');
      Sql.Add( '  WHERE GAWRKSAT.ID = GAWRKSDT.ID                                      ');
      Sql.Add( '  AND GAWRKSAT.SDTE = GAWRKSDT.SDTE                                    ');

     if ( rg_2.ItemIndex = 1 ) then
       Sql.Add(' AND GAWRKSAT.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ');

     Sql.Add(' AND (GAWRKSDT.DTE >= ''' + Trim(DateToStr2(SDTE.Date)) + ''' AND GAWRKSDT.DTE <= ' + '''' + Trim(DateToStr2(EDTE.Date)) + ''') ');

     Sql.Add(' GROUP BY GAWRKSAT.ID ) A, GBSALBCT B ');
     Sql.Add(' WHERE A.ID = B.ID ');

     if ( rg_1.ItemIndex <> 0 ) then
     begin

        if rg_1.ItemIndex = 1 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''16'', ''17'', ''20'', ''21'', ''22'',''23'')')
        else if rg_1.ItemIndex = 2 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''31'',''37'',''35'')')
        else if rg_1.ItemIndex = 3 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''32'',''33'',''34'',''36'',''39'',''43'')');
     end;


     Sql.Add('  AND B.RET_DT IS NULL                            ');
     Sql.Add('  AND SUBSTRING(RTRIM(B.JOBTYPE_CD),1,1) <> ''6''');
     Sql.Add(' UNION ');
{//2014.02.18까지 사용본 -start
     Sql.Add(' SELECT  A.ID ID, ');
     Sql.Add('     0	DTE01, 0 DTE02, 0	DTE03, 0	DTE04, ');
     Sql.Add('     0	DTE05, 0 DTE06, 0	DTE07, 0	DTE08, ');
     Sql.Add('     0	DTE09, 0 DTE10, 0	DTE11, 0	DTE12, ');
     Sql.Add('     0	DTE13, 0 DTE14, 0 DTE15, 0  DTE16, ');
     Sql.Add('     A.NM  NM,A.JOBTYPE_CD JOBTYPE_CD,     ');
     Sql.Add('     A.POSRK_CD POSRK_CD,A.DEPT_CD DEPT_CD ');
//2014.02.18까지 사용본 -end }
     Sql.Add(' SELECT  A.ID ID, ');
     Sql.Add('     0	DTE21, ');
     Sql.Add('     0	DTE22, ');
     Sql.Add('     0	DTE04, ');
     Sql.Add('     0	DTE02, ');
     Sql.Add('     0	DTE01, ');
     Sql.Add('     0	DTE07, ');
     Sql.Add('     0	DTE23, ');
     Sql.Add('     0	DTE30, ');
     Sql.Add('     0	DTE24, ');
     Sql.Add('     A.NM  NM,A.JOBTYPE_CD JOBTYPE_CD,     ');
     Sql.Add('     A.POSRK_CD POSRK_CD,A.DEPT_CD DEPT_CD ');
     Sql.Add(' FROM GAINSAMT A, GBSALBCT B ');
     Sql.Add(' WHERE RET_DTE IS NULL ');
     Sql.Add('   AND A.ID = B.ID ');
     Sql.Add('   AND SUBSTRING(RTRIM(B.JOBTYPE_CD),1,1) <> ''6''');
     Sql.Add('   AND B.JOBTYPE_CD <> ''01'''); //원장님 제외

     if rg_2.ItemIndex = 1 then
     begin
       Sql.Add(' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ');
     end;

     if ( rg_1.ItemIndex <> 0 ) then
     begin
        if rg_1.ItemIndex = 1 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''16'', ''17'', ''20'', ''21'', ''22'',''23'')')
        else if rg_1.ItemIndex = 2 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''31'',''37'',''35'')')
        else if rg_1.ItemIndex = 3 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''32'',''33'',''34'',''36'',''39'',''43'')');
     end;

     Sql.Add(' GROUP BY A.ID,A.DEPT_CD ');
//2014.02.18 시간외 일수를 추가해달라는 황세미쌤의 요청으로 추가 -start
     Sql.Add(' UNION ');
     Sql.Add(' SELECT  A.ID ID, ');
     Sql.Add('     0	DTE21, ');
     Sql.Add('     0	DTE22, ');
     Sql.Add('     0	DTE04, ');
     Sql.Add('     0	DTE02, ');
     Sql.Add('     0	DTE01, ');
     Sql.Add('     0	DTE07, ');
     Sql.Add('     0	DTE23, ');
     Sql.Add('     COUNT(*) DTE30, ');
     Sql.Add('     0	DTE24, ');
     Sql.Add('     A.NM  NM,A.JOBTYPE_CD JOBTYPE_CD,     ');
     Sql.Add('     A.POSRK_CD POSRK_CD,A.DEPT_CD DEPT_CD ');
     Sql.Add(' FROM GAINSAMT A, GBSALBCT B, GASPWRKT C ');
     Sql.Add(' WHERE RET_DTE IS NULL ');
     Sql.Add('   AND A.ID = B.ID ');
     Sql.Add('   AND SUBSTRING(RTRIM(B.JOBTYPE_CD),1,1) <> ''6''');
     Sql.Add('   AND B.JOBTYPE_CD <> ''01'''); //원장님 제외
     Sql.Add('   AND A.ID = C.ID ');
     Sql.Add('   AND (C.DTE >= ''' + Trim(DateToStr2(SDTE.Date)) + ''' AND C.DTE <= ' + '''' + Trim(DateToStr2(EDTE.Date)) + ''') ');

     if rg_2.ItemIndex = 1 then
     begin
       Sql.Add(' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ');
     end;

     if ( rg_1.ItemIndex <> 0 ) then
     begin
        if rg_1.ItemIndex = 1 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''16'', ''17'', ''20'', ''21'', ''22'',''23'')')
        else if rg_1.ItemIndex = 2 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''31'',''37'',''35'')')
        else if rg_1.ItemIndex = 3 then
           Sql.Add(' AND B.JOBTYPE_CD IN (''32'',''33'',''34'',''36'',''39'',''43'')');
     end;

     Sql.Add(' GROUP BY A.ID,A.DEPT_CD ');
//2014.02.18 시간외 일수를 추가해달라는 황세미쌤의 요청으로 추가 -end


     Sql.Add(' ) A ');
     Sql.Add(' GROUP BY A.DEPT_CD , A.JOBTYPE_CD , A.POSRK_CD , A.NM , A.ID ');
     Sql.Add(' ORDER BY A.DEPT_CD, A.ID ');
     Memo1.Text := '';
     Memo1.Text := CDSet1.SQL.Text;
     CDSet1.Active:= True;
     end;

     if CDSet1.IsEmpty then
     begin
       pl_Wait2.Visible := False;
       MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
     end;

   finally
     pl_Wait2.Visible := False;
   end;
end;

procedure TGA5800S.rg_2Click(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA5800S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    MessageDlg('출력할 내용이 없습니다 !', mtWarning, [mbOk], 0);
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8895R := TGA8895R.create(Application);

    with GA8895R do
    begin
      QRlbl_yr.Caption := '조회 기간 : ' + InsertBar(DateToStr2(SDTE.Date)) + '부터 ' + InsertBar(DateToStr2(EDTE.Date)) + ' 까지 '; 
      //QRlbl_mon.Caption := IntToSTr(SpinEditMM.Value);
      QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                        +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                        +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault ;//모래시계끝
        QuickRep1.Preview;
        Free;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
        QuickRep1.Print;
        Free;
      end;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA5800S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_No').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA5800S.BitBtn1Click(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;
  CDSToExcel(CDSet1);
end;


procedure TGA5800S.dbgd_1DblClick(Sender: TObject);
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

procedure TGA5800S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;

end;

end.
