//------------------------------------------------------------------------------
// 프로그램명 : 부서별근태입력및경조비신청(GA5100S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5100T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Spin, DBCtrls, Db, Grids, shellapi,
   DBGrids, NumEdit, checklst, Calendar, ADODB, OleCtrls, SHDocVw;

type
   TGA5100S = class(TForm)
      DSnm: TDataSource;
      DS1: TDataSource;
      DS2: TDataSource;
      DS3: TDataSource;
      DS8840: TDataSource;
      DS8880: TDataSource;
      Panel2: TPanel;
      bbt_find2: TBitBtn;
      Label11: TLabel;
      DTP4: TDateTimePicker;
      Label16: TLabel;
      DTP5: TDateTimePicker;
      bbt_Print4: TBitBtn;
      bbt_Preview3: TBitBtn;
      RG1: TRadioGroup;
      DBGrid2: TDBGrid;
      Panel3: TPanel;
      bbt_Clear: TBitBtn;
      bbt_close: TBitBtn;
      Panel10: TPanel;
      Panel1: TPanel;
      GroupBox1: TGroupBox;
      Label85: TLabel;
      Label10: TLabel;
      Label21: TLabel;
      Bevel1: TBevel;
      Label12: TLabel;
      dbed_INTEL: TDBEdit;
      dbed_DEPT: TDBEdit;
      dbed_ID: TDBEdit;
      pl_Input: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label19: TLabel;
      Label9: TLabel;
      Label13: TLabel;
      Label5: TLabel;
      Label4: TLabel;
      Label3: TLabel;
      Label8: TLabel;
      DTP2: TDateTimePicker;
      dblcbx_003: TDBLookupComboBox;
      dblcbx_003r: TDBLookupComboBox;
      dbed_OCC_DTE: TDBEdit;
      CListBox1: TCheckListBox;
      bbt_inserDate: TBitBtn;
      DBEdit5: TDBEdit;
      dbed_REM: TDBEdit;
      Panel4: TPanel;
      Edit1: TEdit;
      bbt_Find: TBitBtn;
      bbt_input: TBitBtn;
      bbt_Preview4: TBitBtn;
      bbt_print: TBitBtn;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      Panel9: TPanel;
      Panel5: TPanel;
      Bevel3: TBevel;
      Label6: TLabel;
      Label7: TLabel;
      Label15: TLabel;
      SpinEditYY: TSpinEdit;
      SpinEditMM: TSpinEdit;
      GroupBox2: TGroupBox;
      bbt_print2: TBitBtn;
      bbt_Preview: TBitBtn;
      GroupBox4: TGroupBox;
      bbt_Preview2: TBitBtn;
      bbt_print3: TBitBtn;
      Panel6: TPanel;
      Edit2: TEdit;
      Label20: TLabel;
      DTP1: TDateTimePicker;
      StatusBar1: TStatusBar;
      Panel7: TPanel;
      Panel11: TPanel;
      Panel8: TPanel;
      Panel12: TPanel;
      CDSetnm: TADOQuery;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSetnmDEPT_CD: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmINTEL: TStringField;
      CDSetnmLu_DEPT_CD: TStringField;
      CDSetnmLu_JOBTYPE_CD: TStringField;
      CDSetnmLu_POSRK_CD: TStringField;
      CDSetnmRET_DTE: TStringField;
      CDSetnmCOST_UNT_CD: TStringField;
      CDSet1: TADOQuery;
      CDSet1Lu_CLS_CD: TStringField;
      CDSet1Lu_RSN_CD: TStringField;
      CDSet1Lu_JOBTYPE_CD: TStringField;
      CDSet1Lu_DEPT_CD: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet2: TADOQuery;
      CDSet2ID: TStringField;
      CDSet2NM: TStringField;
      CDSet2JOBTYPE_CD: TStringField;
      CDSet2POSRK_CD: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2SDTE: TStringField;
      CDSet2EDTE: TStringField;
      CDSet2CLS_CD: TStringField;
      CDSet2RSN_CD: TStringField;
      CDSet2REM: TStringField;
      CDSet2YN: TStringField;
      CDSet2Lu_CLS_CD: TStringField;
      CDSet2Lu_RSN_CD: TStringField;
      CDSet2Lu_DEPT_CD: TStringField;
      CDSet2Lu_JOBTYPE_CD: TStringField;
      CDSet2Lu_POSRK_CD: TStringField;
      CDSet2OCC_DTE: TStringField;
      CDSet2Ca_No: TIntegerField;
      CDSet2COST_UNT_CD: TStringField;
      CDSet2DTE_CNT: TBCDField;
      CDSet2MONY: TBCDField;
      CDSet2BOKJI_YN: TStringField;
      CDSet2EDIT_DTE: TStringField;
      CDSet2EDIT_ID: TStringField;
      CDSet3: TADOQuery;
      CDSet3DTE: TStringField;
      CDSet3CLS_CD: TStringField;
      CDSet3CODNAME: TStringField;
      CDSet3ID: TStringField;
      CDSet3SDTE: TStringField;
      CDSet3EDIT_ID: TStringField;
      CDSet3EDIT_DTE: TStringField;
      CDSet8840: TADOQuery;
      CDSet8840DEPT_CD: TStringField;
      CDSet8840JOBTYPE_CD: TStringField;
      CDSet8840POSRK_CD: TStringField;
      CDSet8840NM: TStringField;
      CDSet8840ID: TStringField;
      CDSet8840DTE01: TIntegerField;
      CDSet8840DTE02: TIntegerField;
      CDSet8840DTE03: TIntegerField;
      CDSet8840DTE04: TIntegerField;
      CDSet8840DTE05: TIntegerField;
      CDSet8840DTE06: TIntegerField;
      CDSet8840DTE07: TIntegerField;
      CDSet8840DTE08: TIntegerField;
      CDSet8840DTE09: TIntegerField;
      CDSet8840DTE10: TIntegerField;
      CDSet8840DTE11: TIntegerField;
      CDSet8840DTE12: TIntegerField;
      CDSet8840Lu_POSRK_CD: TStringField;
      CDSet8840Lu_JOBTYPE_CD: TStringField;
      CDSet8840Lu_DEPT_CD: TStringField;
      CDSet8880: TADOQuery;
      CDSet8880DEPT_CD: TStringField;
      CDSet8880POSRK_CD: TStringField;
      CDSet8880NM: TStringField;
      CDSet8880ID: TStringField;
      CDSet8880DTE01: TIntegerField;
      CDSet8880DTE02: TIntegerField;
      CDSet8880DTE03: TIntegerField;
      CDSet8880DTE04: TIntegerField;
      CDSet8880DTE05: TIntegerField;
      CDSet8880DTE06: TIntegerField;
      CDSet8880DTE07: TIntegerField;
      CDSet8880DTE08: TIntegerField;
      CDSet8880DTE09: TIntegerField;
      CDSet8880DTE10: TIntegerField;
      CDSet8880DTE11: TIntegerField;
      CDSet8880DTE12: TIntegerField;
      CDSet8880Lu_POSRK_CD: TStringField;
      CDSet8880Lu_DEPT_CD: TStringField;
      CDSet8880Ca_MON_YN: TStringField;
      CDSet8880IN_DTE: TStringField;
      CDSet8880RET_DTE: TStringField;
      CDSet2A_YN: TStringField;
      CDSet2A_ID: TStringField;
      CDSet2B_YN: TStringField;
      CDSet2B_ID: TStringField;
      CDSet2WORD_YN: TStringField;
      CDSet2TRIP_PURPOSE: TStringField;
      CDSet2TRIP_PLACE: TStringField;
      CDSet2TRIP_CAR: TStringField;
      CDSet2TRIP_COST: TStringField;
      CDSet2ACPTNO: TStringField;
      CDSet1NM: TStringField;
      CDSet1ID: TStringField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1CLS_CD: TStringField;
      CDSet1RSN_CD: TStringField;
      CDSet1REM: TStringField;
      CDSet1A_YN: TStringField;
      CDSet1A_ID: TStringField;
      CDSet1B_YN: TStringField;
      CDSet1B_ID: TStringField;
      CDSet1YN: TStringField;
      CDSet1DTE_CNT: TBCDField;
      CDSet1ACPTNO: TStringField;
      CDSet1OCC_DTE: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1BOKJI_YN: TStringField;
      CDSet1EDIT_DTE: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1WORD_YN: TStringField;
      CDSet1TRIP_PURPOSE: TStringField;
      CDSet1TRIP_PLACE: TStringField;
      CDSet1TRIP_CAR: TStringField;
      CDSet1TRIP_COST: TStringField;
      dbed_SDTE: TDBEdit;
      DTP3: TDateTimePicker;
      dbed_EDTE: TDBEdit;
      DTP6: TDateTimePicker;
      Memo1: TMemo;
      CDSet8880DTE13: TIntegerField;
      CDSet8880DTE14: TIntegerField;
      CDSet8880DTE15: TIntegerField;
      CDSet8880DTE16: TIntegerField;
      CDSet8840DTE13: TIntegerField;
      CDSet8840DTE14: TIntegerField;
      CDSet8840DTE15: TIntegerField;
      CDSet8840DTE16: TIntegerField;
      CDSet8840COST_UNT_CD: TStringField;
      CDSet8880JOBTYPE_CD: TStringField;
      CDSet8880COST_UNT_CD: TStringField;
      CDSet8840Lu_COST_UNT_CD: TStringField;
      CDSet8880Lu_COST_UNT_CD: TStringField;
      ExecQuery: TADOQuery;
      CDSet2PY_BOOK_1: TStringField;
      dbeb_NM: TEdit;
      BitBtn1: TBitBtn;
      ADOCommand1: TADOCommand;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure bbt_print2Click(Sender: TObject);
      procedure bbt_print3Click(Sender: TObject);
      procedure dblcbx_003Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_find2Click(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_inserDateClick(Sender: TObject);
      procedure CDSet8880CalcFields(DataSet: TDataSet);
      procedure CListBox1ClickCheck(Sender: TObject);
      procedure dblcbx_003rClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DTP4Change(Sender: TObject);
      procedure DTP5Change(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure me_YYMMChange(Sender: TObject);
      procedure me_YYMMKeyPress(Sender: TObject; var Key: Char);
      procedure dbed_SDTEExit(Sender: TObject);
      procedure dbed_EDTEExit(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CListBox1DrawItem(Control: TWinControl; Index: Integer;
         Rect: TRect; State: TOwnerDrawState);
      procedure CDSet1SDTEChange(Sender: TField);
      procedure CDSet1EDTEChange(Sender: TField);
      procedure bbt_Print4Click(Sender: TObject);
      procedure bbt_FindClick(Sender: TObject);
      procedure DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure bbt_ClearClick(Sender: TObject);
      procedure DBGrid2DblClick(Sender: TObject);
      procedure DTP2Enter(Sender: TObject);
      procedure DTP3Enter(Sender: TObject);
      procedure DTP6Enter(Sender: TObject);
      procedure DTP2Change(Sender: TObject);
      procedure DTP3Change(Sender: TObject);
      procedure DTP6Change(Sender: TObject);
      procedure RG1Click(Sender: TObject);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure DBGrid2CellClick(Column: TColumn);
      procedure DBGrid2Exit(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet2BeforePost(DataSet: TDataSet);
      procedure CDSet3BeforePost(DataSet: TDataSet);
      procedure dbed_IDKeyPress(Sender: TObject; var Key: Char);
      procedure dbeb_NMChange(Sender: TObject);
      procedure dbeb_NMKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn1Click(Sender: TObject);
   private
          { Private declarations }
      gb_ID: string;
      gb_SDate, gb_EDate: TDate;
      NewChk: Boolean;
      gb_ACPTNO, iResult: string;
      Rc: integer;
      function Insert_GAWRKSDT(ID,
         SDTE,
         DTE,
         CLS_CD,
         EDIT_ID: string): Integer;
      function Delete_GAWRKSAT(Date_String, ID: string): Integer;
      function Delete_GAWRKSDT(Date_String, ID: string): Integer;
      function Return_Value_ACPTNO(Year_String: string): string;
      procedure CDDataCDSetnm_OpenProcedure(m_sID: string);
      procedure CDDataSet1_OpenProcedure(m_sID, m_sSDTE, m_sCLS_CD: string);
      procedure CDDataSet2_OpenProcedure(m_sID, m_sDEPT_CD, m_sSDTE1, m_sSDTE2: string);
      procedure CDDataSet3_OpenProcedure(m_sID, m_sCLS_CD, m_sSDTE: string);
   public
          { Public declarations }
   end;

var
   GA5100S: TGA5100S;

function kcMonthDays(nMonth, nYear: Integer): Integer;
function kcIsLeapYear(nYear: Integer): Boolean;

implementation

uses
   GA1001T,
   GA8840B,
   GA5102T,
   GA8871B,
   GA0800T,
   GADMCOT,
   PCLASS2,
   mUtils
   , GA8870_1B, GA8840_1B, GA8880_1B;

{$R *.DFM}

procedure TGA5100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GA5100S := nil;
end;

procedure TGA5100S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5100S.FormShow(Sender: TObject);
begin
   if GADMCOS.CDSet_Sysdate.Active = False then GADMCOS.CDSet_Sysdate.Active := True;

   if GADMCOS.CDSet003.Active = False then GADMCOS.CDSet003.Active := True;
   if GADMCOS.CDSet003r.Active = False then GADMCOS.CDSet003r.Active := True;

   DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP5.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
   SpinEditMM.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value);

   GADMCOS.CDSet_Sysdate.Active := False;
   with CDSetnm do
   begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAINSAMT ');
      Sql.Add(' WHERE ID = ''1'' ');
      Open;
   end;

   dbeb_NM.SetFocus;
end;

procedure TGA5100S.bbt_print2Click(Sender: TObject);
var
   sDteString, sString: string;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      ShowMessage('변경사항이 있습니다 !+'#13 + '먼저, 저장을 하십시요...');
      Exit;
   end;

   if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
      SpinEditMM.Text := '0' + SpinEditMM.Text;

   try
      Screen.Cursor := crSqlWait;

      sDteString := '';
      sDteString := SpinEditYY.Text + SpinEditMM.Text;

      Application.ProcessMessages;

          //------------------------------------------------------------------------------+
          //	RPC Name	: gaa_sel_GAWRKSDT8840R					|
          //	Description	: 근무상황점검표를 조회한다.				|
          //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT				|
          //------------------------------------------------------------------------------+
      with CDSet8840 do
      begin
         Sql.Clear;
         Sql.Add('SELECT B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID,B.COST_UNT_CD,SEQ_LEBEL, ');
         Sql.Add('                 ISNULL(DTE01,0 ) DTE01,                    ');
         Sql.Add('                 ISNULL(DTE02,0 ) DTE02,                    ');
         Sql.Add('                 ISNULL(DTE03,0 ) DTE03,                    ');
         Sql.Add('                 ISNULL(DTE04,0 ) DTE04,                    ');
         Sql.Add('                 ISNULL(DTE05,0 ) DTE05,                    ');
         Sql.Add('                 ISNULL(DTE06,0 ) DTE06,                    ');
         Sql.Add('                 ISNULL(DTE07,0 ) DTE07,                    ');
         Sql.Add('                 ISNULL(DTE08,0 ) DTE08,                    ');
         Sql.Add('                 ISNULL(DTE09,0 ) DTE09,                    ');
         Sql.Add('                 ISNULL(DTE10,0 ) DTE10,                    ');
         Sql.Add('                 ISNULL(DTE11,0 ) DTE11,                    ');
         Sql.Add('                 ISNULL(DTE12,0 ) DTE12,                     ');
         Sql.Add('                 ISNULL(DTE13,0 ) DTE13,                    ');
         Sql.Add('                 ISNULL(DTE14,0 ) DTE14,                    ');
         Sql.Add('                 ISNULL(DTE15,0 ) DTE15,                    ');
         Sql.Add('                 ISNULL(DTE16,0 ) DTE16                     ');
         Sql.Add('                                                            ');
         Sql.Add('FROM (                                                      ');
         Sql.Add('            SELECT                                          ');
         Sql.Add('                 A.ID             ID,                       ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''01'' THEN 1 ELSE 0 END),0 ) DTE01,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''02'' THEN 1 ELSE 0 END),0 ) DTE02,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''03'' THEN 1 ELSE 0 END),0 ) DTE03,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''04'' THEN 1 ELSE 0 END),0 ) DTE04,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''05'' THEN 1 ELSE 0 END),0 ) DTE05,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''06'' THEN 1 ELSE 0 END),0 ) DTE06,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''07'' THEN 1 ELSE 0 END),0 ) DTE07,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''08'' THEN 1 ELSE 0 END),0 ) DTE08,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''09'' THEN 1 ELSE 0 END),0 ) DTE09,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''10'' THEN 1 ELSE 0 END),0 ) DTE10,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''11'' THEN 1 ELSE 0 END),0 ) DTE11,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''12'' THEN 1 ELSE 0 END),0 ) DTE12,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''13'' THEN 1 ELSE 0 END),0 ) DTE13,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''14'' THEN 1 ELSE 0 END),0 ) DTE14,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''15'' THEN 1 ELSE 0 END),0 ) DTE15,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''16'' THEN 1 ELSE 0 END),0 ) DTE16   ');
         Sql.Add('            FROM  GAWRKSAT A, GAWRKSDT B                                            ');
         Sql.Add('              WHERE A.SDTE = B.SDTE                                                 ');
         Sql.Add('              AND A.ID = B.ID                                                       ');
         Sql.Add('              AND A.CLS_CD = B.CLS_CD                                               ');
         Sql.Add('             AND B.DTE LIKE ''' + sDteString + '%'' ');
         Sql.Add(' GROUP BY A.ID                                                                      ');
         Sql.Add(' ) A , (SELECT A.DEPT_CD, A.JOBTYPE_CD, A.POSRK_CD, A.NM, A.ID,A.COST_UNT_CD,       ');
         Sql.Add('         CASE A.JOBTYPE_CD WHEN ''34'' THEN 1                                       ');
         Sql.Add('                           WHEN ''32'' THEN 2                                       ');
         Sql.Add('                           WHEN ''31'' THEN 3                                       ');
         Sql.Add('                           WHEN ''40'' THEN 4 ELSE 5 END SEQ_LEBEL                  ');
         Sql.Add('  FROM GAINSAMT A,GBSALBCT B  ');
         Sql.Add('       WHERE  A.ID = B.ID                                                              ');
         Sql.Add('       AND (RET_DTE IS NULL OR RET_DTE LIKE ''' + sDteString + '%'' )');
         Sql.Add('      AND  JOBTYPE1_CD = ''1'' ');

               //if (s_UserId <> '02374') and (s_UserId <> '51778') then
         if (s_UserId <> 'D0013') and (s_UserId <> 'D0038') then
         begin
            if (Trim(s_UserDept) <> '22BA') then
               Sql.Add('   AND A.DEPT_CD = ''' + s_UserDept + ''' ')
            else
            begin
               Sql.Add('   AND A.DEPT_CD IN  (''' + s_UserDept + ''' )');
               Sql.Add('   UNION ');
               Sql.Add('    SELECT A.DEPT_CD, A.JOBTYPE_CD, A.POSRK_CD, A.NM, A.ID,A.COST_UNT_CD,5 SEQ_LEBEL  FROM GAINSAMT A,GBSALBCT B  ');
               Sql.Add('    WHERE  A.ID = B.ID                                                              ');
               Sql.Add('    AND (RET_DTE IS NULL OR RET_DTE LIKE ''' + sDteString + '%'' )');
               Sql.Add('   AND  JOBTYPE1_CD = ''1'' ');
               Sql.Add('   AND  A.ID = ''33011'' '); //정호규부장님 추가..
            end;
         end
               //else if (s_UserId = '02374') or (s_UserId = '51778') then
         else if (s_UserId = 'D0013') or (s_UserId = 'D0038') then
         begin
            Sql.Add('  AND A.DEPT_CD IN (SELECT DISTINCT DEPT_CD FROM CCDEPART ');
            Sql.Add('                     WHERE ( DEPT_CD = ''' + s_UserDept + ''' ');
            Sql.Add('                       OR  SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'')) ');
            Sql.Add('                      and DEPT_NM NOT LIKE ''%과'' ');
            Sql.Add('                      AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )');
         end;
               //         Sql.Add('       AND (NOT LIKE ''US001'' OR NOT LIKE ''GE0%'' OR NOT LIKE ''GC0%'') ')
         Sql.Add(') B                                                                                 ');
         Sql.Add('WHERE B.ID *= A.ID                                                                  ');
         if Lebel_Up_DeptName(s_UserDept) = '11AO' then
            Sql.Add('ORDER BY SEQ_LEBEL, B.DEPT_CD DESC, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID ,B.COST_UNT_CD')
         else
            Sql.Add('ORDER BY B.DEPT_CD DESC, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID ,B.COST_UNT_CD');
         memo1.text := Sql.Text;
         Open;
      end;

      if CDSet8840.IsEmpty then
      begin
         Screen.Cursor := crDefault;
         ShowMessage('자료가 없습니다.');
         CDSet8840.Active := False;
         Exit;
      end;

          //정규직근무상황점검표인쇄
      GA8840_1R := TGA8840_1R.create(Application);
      GA8840_1R.QuickRep1.PreviewInitialState := wsMaximized;

      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      GA8840_1R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
      GADMCOS.CDSet_Sysdate.Active := False;

      GA8840_1R.QRLabelYYMM.Caption := SpinEditYY.Text
         + '년 ' + SpinEditMM.Text;
          //본과의 "년""월"
      GA8840_1R.QRLabelYYMMs.Caption := '본과의 ' + SpinEditYY.Text
         + '년 ' + SpinEditMM.Text;

      if s_UserDept = '14AA' then
         GA8840_1R.QRLabelDept.Caption := '발신 : 약무계장  (인)'
      else
         GA8840_1R.QRLabelDept.Caption := '발신 : ' + Return_Dept_Name(ExecQuery, s_UserDept) + '장  (인)';
          //GA8840_1R.QRLabelDept.Caption := '발신 : '+ s_UserDeptNm + '장 (인)';

      Screen.Cursor := crDefault;
      if (Sender as TBitBtn).Tag = 1 then
      begin
         GA8840_1R.QuickRep1.Preview;
         GA8840_1R.Close;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
         GA8840_1R.QuickRep1.Print;
         GA8840_1R.Close;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.bbt_print3Click(Sender: TObject);
var
   sString, sDteString: string;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      ShowMessage('변경사항내용이 있습니다 !+'#13 + '먼저, 저장을 하십시요...');
      Exit;
   end;

   try
      Application.ProcessMessages;
      Screen.Cursor := crHourGlass;

      if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
         SpinEditMM.Text := '0' + SpinEditMM.Text;

      sDteString := '';
      sDteString := SpinEditYY.Text + SpinEditMM.Text;

          //------------------------------------------------------------------------------+
          //	RPC Name	: gaa_sel_GAWRKSDT8880R					|
          //	Description	: 시간제근무상황점검표를 조회한다.			|
          //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT 				|
          //------------------------------------------------------------------------------+
      with CDSet8880 do
      begin
         Sql.Clear;
               (*
                     sString := ' SELECT A.DEPT_CD	DEPT_CD, A.POSRK_CD	POSRK_CD, A.NM		NM, A.ID	ID,   '
                               +'   	    IN_DTE, RET_DTE, DTE01, DTE02, DTE03, DTE04, DTE05, DTE06, DTE07,  '
                               +'   	    DTE08, DTE09, DTE10, DTE11, DTE12 FROM     '
                               +' (                                                 '
                               +'    SELECT  DEPT_CD, POSRK_CD, NM, ID, '
                               +'         SUM(DTE01)	DTE01, SUM(DTE02)	DTE02, SUM(DTE03)	DTE03,  '
                               +'         SUM(DTE04)	DTE04, SUM(DTE05)	DTE05, SUM(DTE06)	DTE06,  '
                               +'         SUM(DTE07)	DTE07, SUM(DTE08)	DTE08, SUM(DTE09)	DTE09,  '
                               +'         SUM(DTE10)	DTE10, SUM(DTE11)	DTE11, SUM(DTE12)	DTE12   '
                               +'      FROM                  '
                               +'      (                     '
                               +'           SELECT           '
                               +'                GAINSAMT.DEPT_CD	DEPT_CD,  '
                               +'                GAINSAMT.POSRK_CD	POSRK_CD, '
                               +'                GAINSAMT.NM	NM,             '
                               +'                GAINSAMT.ID	ID,             '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''01'' THEN 1 ELSE 0 END),0 )	DTE01, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''02'' THEN 1 ELSE 0 END),0 )	DTE02, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''03'' THEN 1 ELSE 0 END),0 )	DTE03, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''04'' THEN 1 ELSE 0 END),0 )	DTE04, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''05'' THEN 1 ELSE 0 END),0 )	DTE05, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''06'' THEN 1 ELSE 0 END),0 )	DTE06, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''07'' THEN 1 ELSE 0 END),0 )	DTE07, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''08'' THEN 1 ELSE 0 END),0 )	DTE08, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''09'' THEN 1 ELSE 0 END),0 )	DTE09, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''10'' THEN 1 ELSE 0 END),0 )	DTE10, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''11'' THEN 1 ELSE 0 END),0 )	DTE11, '
                               +'                ISNULL(SUM(CASE GAWRKSDT.CLS_CD WHEN  ''12'' THEN 1 ELSE 0 END),0 )	DTE12  '
                               +'           FROM GAWRKSAT, GAINSAMT, GAWRKSDT   '
                               +'           WHERE GAWRKSDT.ID = GAINSAMT.ID     '
                               +'           AND  GAWRKSAT.ID = GAINSAMT.ID      '
                               +'           AND  GAWRKSAT.SDTE = GAWRKSDT.SDTE  '
                               +'           AND  GAWRKSDT.DTE LIKE ''' + sDteString + '%'' ';
                     if s_UserDept <> '' then
                       sString := sString +'  AND  GAINSAMT.DEPT_CD = ''' + s_UserDept + ''' ';

                     sString := sString +'  AND  GAINSAMT.JOBTYPE_CD = ''61'' ';
                     sString := sString +'  GROUP BY GAINSAMT.ID, GAINSAMT.NM, GAINSAMT.DEPT_CD, GAINSAMT.POSRK_CD ';
                     sString := sString +'  UNION           ';
                     sString := sString +'  SELECT          ';
                     sString := sString +'      DEPT_CD, POSRK_CD, NM, ID, ';
                     sString := sString +'      0	DTE01, 0	DTE02, 0	DTE03, 0	DTE04, ';
                     sString := sString +'      0	DTE05, 0	DTE06, 0	DTE07, 0	DTE08, ';
                     sString := sString +'      0	DTE09, 0	DTE10, 0	DTE11, 0	DTE12  ';
                     sString := sString +'  FROM GAINSAMT   ';
                     sString := sString +'  WHERE JOBTYPE_CD = ''61'' ';
                     if s_UserDept <> '' then
                       sString := sString +'  AND DEPT_CD = ''' + s_UserDept + ''' ';
                     sString := sString +'  AND ( RET_DTE IS NULL OR RET_DTE LIKE ' + '''' + sDteString + '%'' ) ';
                     sString := sString +') A  ';
                     sString := sString +'  GROUP BY ID, NM, DEPT_CD, POSRK_CD  ';
                     sString := sString +'  ) A, CCCODEST B , GAINSAMT C ';
                     sString := sString +'  WHERE  A.POSRK_CD = B.CCD    ';
                     sString := sString +'  AND    A.ID = C.ID           ';
                     sString := sString +'  AND    B.CODEGUBN = ''007''  ';
                     sString := sString +'  ORDER BY B.SORT, B.CCD, A.ID ';
               *)

         Sql.Add('SELECT B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID, B.COST_UNT_CD, IN_DTE, RET_DTE, ');
         Sql.Add('                 ISNULL(DTE01,0 ) DTE01,                    ');
         Sql.Add('                 ISNULL(DTE02,0 ) DTE02,                    ');
         Sql.Add('                 ISNULL(DTE03,0 ) DTE03,                    ');
         Sql.Add('                 ISNULL(DTE04,0 ) DTE04,                    ');
         Sql.Add('                 ISNULL(DTE05,0 ) DTE05,                    ');
         Sql.Add('                 ISNULL(DTE06,0 ) DTE06,                    ');
         Sql.Add('                 ISNULL(DTE07,0 ) DTE07,                    ');
         Sql.Add('                 ISNULL(DTE08,0 ) DTE08,                    ');
         Sql.Add('                 ISNULL(DTE09,0 ) DTE09,                    ');
         Sql.Add('                 ISNULL(DTE10,0 ) DTE10,                    ');
         Sql.Add('                 ISNULL(DTE11,0 ) DTE11,                    ');
         Sql.Add('                 ISNULL(DTE12,0 ) DTE12,                     ');
         Sql.Add('                 ISNULL(DTE13,0 ) DTE13,                    ');
         Sql.Add('                 ISNULL(DTE14,0 ) DTE14,                    ');
         Sql.Add('                 ISNULL(DTE15,0 ) DTE15,                    ');
         Sql.Add('                 ISNULL(DTE16,0 ) DTE16                     ');
         Sql.Add('                                                            ');
         Sql.Add('FROM (                                                      ');
         Sql.Add('            SELECT                                          ');
         Sql.Add('                 A.ID             ID,                       ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''01'' THEN 1 ELSE 0 END),0 ) DTE01,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''02'' THEN 1 ELSE 0 END),0 ) DTE02,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''03'' THEN 1 ELSE 0 END),0 ) DTE03,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''04'' THEN 1 ELSE 0 END),0 ) DTE04,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''05'' THEN 1 ELSE 0 END),0 ) DTE05,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''06'' THEN 1 ELSE 0 END),0 ) DTE06,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''07'' THEN 1 ELSE 0 END),0 ) DTE07,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''08'' THEN 1 ELSE 0 END),0 ) DTE08,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''09'' THEN 1 ELSE 0 END),0 ) DTE09,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''10'' THEN 1 ELSE 0 END),0 ) DTE10,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''11'' THEN 1 ELSE 0 END),0 ) DTE11,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''12'' THEN 1 ELSE 0 END),0 ) DTE12,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''13'' THEN 1 ELSE 0 END),0 ) DTE13,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''14'' THEN 1 ELSE 0 END),0 ) DTE14,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''15'' THEN 1 ELSE 0 END),0 ) DTE15,  ');
         Sql.Add('                 ISNULL(SUM(CASE B.CLS_CD WHEN  ''16'' THEN 1 ELSE 0 END),0 ) DTE16   ');
         Sql.Add('            FROM  GAWRKSAT A, GAWRKSDT B                                            ');
         Sql.Add('              WHERE A.SDTE = B.SDTE                                                 ');
         Sql.Add('              AND A.ID = B.ID                                                       ');
         Sql.Add('              AND A.CLS_CD = B.CLS_CD                                               ');
         Sql.Add('             AND B.DTE LIKE ''' + sDteString + '%'' ');
         Sql.Add(' GROUP BY A.ID                                                                      ');
         Sql.Add(') A , (SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, NM, ID,COST_UNT_CD,IN_DTE, RET_DTE FROM GAINSAMT   ');
         Sql.Add('       WHERE  1   =  1                                                              ');
         Sql.Add('       AND JOBTYPE_CD = ''61'' ');
         Sql.Add('       AND (RET_DTE IS NULL OR RET_DTE LIKE ''' + sDteString + '%'' )');

               //if (s_UserId <> '02374') and (s_UserId <> '51778') then
         if (s_UserId <> 'D0013') and (s_UserId <> 'D0038') then
         begin
            if (s_UserDept <> '') then
               Sql.Add('   AND DEPT_CD = ''' + s_UserDept + ''' ');
         end
               //else if (s_UserId = '02374') or (s_UserId = '51778') then
         else if (s_UserId = 'D0013') or (s_UserId = 'D0038') then
         begin
            Sql.Add('  AND DEPT_CD IN (SELECT DISTINCT DEPT_CD FROM CCDEPART ');
            Sql.Add('                     WHERE ( DEPT_CD = ''' + s_UserDept + ''' ');
            Sql.Add('                       OR  SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'')) ');
            Sql.Add('                      and DEPT_NM NOT LIKE ''%과'' ');
            Sql.Add('                      AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )');
         end;
               //         Sql.Add('       AND (NOT LIKE ''US001'' OR NOT LIKE ''GE0%'' OR NOT LIKE ''GC0%'') ')
         Sql.Add(') B                                                                                 ');
         Sql.Add('WHERE B.ID *= A.ID                                                                  ');
         Sql.Add('ORDER BY B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID,B.COST_UNT_CD');

               //      SQL.Text := sString;
         memo1.Text := '';
         memo1.Text := SQL.Text;
         Open;
      end;

      if CDSet8880.IsEmpty then
      begin
         Screen.Cursor := crDefault;
         ShowMessage('자료가 없습니다.');
         CDSet8880.Active := False;
         Exit;
      end;

          //단시간근무자근무상황표인쇄
      GA8880_1R := TGA8880_1R.create(Application);
      GA8880_1R.QuickRep1.PreviewInitialState := wsMaximized;

      if s_UserDept = '14AA' then
         GA8880_1R.QRLabelDept.Caption := '발신 : 약무계장  (인)'
      else
         GA8880_1R.QRLabelDept.Caption := '발신 : ' + Return_Dept_Name(ExecQuery, s_UserDept) + '장  (인)';
      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      GA8880_1R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
      GADMCOS.CDSet_Sysdate.Active := False;

      GA8880_1R.QRLabelYYMM.Caption := SpinEditYY.Text
         + '년 ' + SpinEditMM.Text;
          //본과의 "년""월"
      GA8880_1R.QRLabelYYMMs.Caption := '본과의 ' + SpinEditYY.Text
         + '년 ' + SpinEditMM.Text;

      if (Sender as TBitBtn).Tag = 3 then
      begin
         Screen.Cursor := crDefault;
         GA8880_1R.QuickRep1.Preview;
      end
      else if (Sender as TBitBtn).Tag = 4 then
         GA8880_1R.QuickRep1.Print;

      GA8880_1R.Close;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.dblcbx_003Click(Sender: TObject);
var
   sKeyValue: string;
begin
   if CDSet1.Active = False then
      Exit;

   GADMCOS.CDSet003r.Active := False;

     //근태구분콤보에서 직종코드를 얻어온다.
   if (Trim(dblcbx_003.Text) = '') then
      sKeyValue := ''
   else
      sKeyValue := dblcbx_003.KeyValue;

     //근태구분에 대한 근태사유만 선택한다.
   GADMCOS.CDSet003r.Filter := 'CLS_CD = ''' + sKeyValue + ''''; // 직급
   GADMCOS.CDSet003r.Filtered := True;
   GADMCOS.CDSet003r.Active := True;

   if dblcbx_003.KeyValue = '02' then
   begin
      dbed_OCC_DTE.Enabled := True;
      DTP2.Enabled := True;
          //dblcbx_003r.KeyValue := '0302';
      CDSet1.Edit;
      CDSet1.FieldByName('RSN_CD').AsString := '0302';
   end
   else
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('OCC_DTE').AsString := '';

      dbed_OCC_DTE.Enabled := False;
      DTP2.Enabled := False;

      if dblcbx_003.KeyValue = '03' then
      begin
               //dblcbx_003r.KeyValue := '0302';
         CDSet1.Edit;
         CDSet1.FieldByName('RSN_CD').AsString := '0302';
      end
      else if dblcbx_003.KeyValue = '08' then
      begin
               //dblcbx_003r.KeyValue := '0802';
         CDSet1.Edit;
         CDSet1.FieldByName('RSN_CD').AsString := '0802';
      end;
   end;
end;

procedure TGA5100S.bbt_find2Click(Sender: TObject);
var
   sID, sDate, sDept_String: string;
begin

   if ((Sender as TBitBtn).Tag <> 1) and (RG1.ItemIndex = 0) and (dbed_ID.text = '') then
   begin
      showmessage('성명을 입력한후 Enter 키를 누르십시오.!');
      CDSet2.Active := False;
      dbeb_NM.SetFocus;
      exit;
   end;

   try
      Application.ProcessMessages;

      Screen.Cursor := crSqlWait;
          //------------------------------------------------------------------------------+
          //	RPC Name	: gaa_sel_GAWRKSAT5100					|
          //	Description	: 부서의 근태및 경조현황을 조회한다.			|
          //	Relational Table: GAINSAMT, GAWRKSAT	 				|
          //------------------------------------------------------------------------------+
      if RG1.ItemIndex = 0 then
         sDept_String := ''
      else
      begin
         sDept_String := s_UserDept;
      end;
          //CDDataSet2_OpenProcedure(Trim(CDSetnm.FieldByName('ID').AsString),
      CDDataSet2_OpenProcedure(Trim(dbed_ID.Text),
         sDept_String,
         DateToStr2(DTP4.Date),
         DateToStr2(DTP5.Date));
      if (Sender is TBitBtn) then
         if UpperCase((Sender as TBitBtn).Name) <> 'BBT_FIND2' then Exit;

      if CDSet2.IsEmpty then
      begin
         if ((Sender as TBitBtn).Tag <> 1) then
            ShowMessage('조회조건에 대한 입력사항이 없습니다 !');
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.bbt_saveClick(Sender: TObject);
var
   del_Cnt, nIndex, i, j, iCount: integer;
   sString, sDate: string;
   dSDate, dEDate: TDate;
   chk: Boolean;
begin
     //입력항목체크
   if CDSet1.State in [DsEdit, DSInsert] then
   begin
      if (Trim(dbed_ID.Text) = '') or (dbeb_NM.Text = '') then
      begin
         ShowMessage('직원을 선택하십시요.');
         dbed_ID.SelectAll;
         dbed_ID.SetFocus;
         Exit;
      end;

      if (Trim(dblcbx_003.Text) = '') then
      begin
         ShowMessage('근태구분을 선택하십시요.');
         dblcbx_003.SetFocus;
         Exit;
      end;

      if (Trim(dblcbx_003r.KeyValue) = '') then
      begin
         ShowMessage('근태사유을 선택하십시요.');
         dblcbx_003r.SetFocus;
         Exit;
      end;
          //저장할려는 일자 자료가  결재 완료 여부를 확인후 미결재시 입력 가능하도록  20050901 최진호...
      if s_UserID <> 'D0006' then
      begin
         if (Insert_Checking(Copy(dbed_SDTE.Text, 1, 6)+ '10') <> 0) then
         begin
            ShowMessage('이미 결재 완료된 기간입니다. 인사과에 연락후 처리하시기 바랍니다.');
            Exit;
         end;
      end;

      try
         Screen.Cursor := crHourGlass;

         dSDate := 0;
         dEDate := 0;

         try
            if Trim(dbed_SDTE.Text) <> '' then
               dSDate := StrToDate2(dbed_SDTE.Text);

         except
            ShowMessage('입력형식이 틀립니다 !');
            dbed_SDTE.SetFocus;
            Exit;
         end;

         try
            if Trim(dbed_EDTE.Text) <> '' then
               dEDate := StrToDate2(dbed_EDTE.Text);

         except
            ShowMessage('입력형식이 틀립니다 !');
            dbed_EDTE.SetFocus;
            Exit;
         end;

         if (dSDate = 0) or (dEDate = 0) then
         begin
            ShowMessage('기간이 입력되지 않았습니다 !');
            dbed_SDTE.SetFocus;
            Exit;
         end;

         if dSDate > dEDate then
            CDSet1.FieldByName('SDTE').AsString := DateToStr2(dEDate);

               //체크된 날짜의 수를 구한다.
         iCount := 0;
         for i := 0 to CListBox1.Items.Count - 1 do
         begin
            if (CListBox1.State[i] = cbChecked) then
            begin
               INC(iCount);
            end;
         end;

               //날짜가 0 일경우
         if (iCount = 0) then
         begin
            ShowMessage('근태일자를 선택하십시요.');
            Exit;
         end;

         if CDSet1.FieldByName('DTE_CNT').AsInteger = 0 then
         begin
            ShowMessage('기간을 선택하십시요.');
            Exit;
         end;

         if not NewChk then
         begin
            chk := False;
            if not CDSet3.IsEmpty then chk := True;
            Rc := Delete_GAWRKSDT(CDSet3.FieldByName('SDTE').AsString, Trim(dbed_ID.Text));
                    (*
                          With CDSet3 do
                          begin
                            chk := False;
                            if not IsEmpty then   chk := True;
                            First;
                            While not eof do
                            begin
                              iResult := FAllTableFieldDeleteQuery_I(CDSet3,'GAWRKSDT');
                              if iResult = 'OK' then Delete;
                              Next;
                            end;
                          end;
                    *)
         end;

         sString := '';
         j := Trunc(dEDate - dSDate);

         for i := 0 to CListBox1.Items.Count - 1 do
         begin
            if (CListBox1.State[i] = cbChecked) then
            begin
               sDate := Copy(CListBox1.Items[i], 1, 4) +
                  Copy(CListBox1.Items[i], 6, 2) +
                  Copy(CListBox1.Items[i], 9, 2);
               sString := sString + '''' + sDate + '''' + ',';
            end;
         end;

         sString := Copy(sString, 1, Length(sString) - 1);

               //------------------------------------------------------------------------------+
               //	RPC Name	: gaa_sel_GAWRKSDT5100					|
               //	Description	: 근태사항일별테이블을 조회한다.			|
               //	Relational Table: GAWRKSDT						|
               //------------------------------------------------------------------------------+
         CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
            Trim(dblcbx_003.KeyValue),
            Trim(sString));

         if not CDSet3.IsEmpty then
         begin
            GA5102S := TGA5102S.Create(Self);
            GA5102S.DBGrid1.DataSource := GA5100S.DS3;
            GA5102S.ShowModal;

            with CDSet3 do
            begin
               del_Cnt := 0;
               while not eof do
               begin
                  nIndex := CListBox1.Items.IndexOf(InsertBar(FieldByName('DTE').AsString));
                  if nIndex >= 0 then
                  begin
                     CListBox1.State[nIndex] := cbUnChecked;
                     Inc(del_Cnt);
                  end;
                  Next;
               end;
            end;
            GA5102S.Free;

            if NewChk then
            begin
               CDSet1.Edit;
               CDSet1.FieldByName('DTE_CNT').AsInteger := CDSet1.FieldByName('DTE_CNT').AsInteger - del_Cnt;
               Exit;
            end;
         end;

         with CDSet1 do
         begin
            if del_Cnt > 0 then
            begin
               Edit;
               FieldByName('DTE_CNT').AsInteger := FieldByName('DTE_CNT').AsInteger - del_Cnt;
            end;
            Post;
         end;

               //근태사항일별 입력 (체크된 날짜만 근태사항 일별테이블에 입력한다)
         for i := 0 to CListBox1.Items.Count - 1 do
         begin
            if (CListBox1.State[i] = cbChecked) then
            begin
               Rc := Insert_GAWRKSDT(Trim(dbed_ID.Text),
                  Trim(DateToStr2(dSDate)),
                  Trim(DateToStr2(StrToDate(CListBox1.Items.Strings[i]))),
                  dblcbx_003.KeyValue,
                  Trim(s_UserID));
            end;
         end;
               //경조비 자료 급여쪽으로 저장.
         if Trim(CDSet1.FieldByName('OCC_DTE').AsString) <> '' then
         begin
            with ExecQuery do
            begin
               Sql.Clear;
               Sql.ADD(' INSERT INTO GBKJFEET ');
               Sql.ADD(' SELECT A.ID,SDTE KJO_WEEK,SUBSTRING(RSN_CD,3,2) KJO_CD,ITM_MN,NULL,NULL, ');
               Sql.ADD(' A.DEPT_CD,PY_BOOK_1,NULL,NULL,CONVERT(CHAR(8),GETDATE(),112),');
               Sql.ADD(' ''' + Trim(s_UserID) + '''');
               Sql.ADD(' ,NULL from  GAWRKSAT A, ');
               Sql.ADD(' (SELECT ITM_SMA_CD,ITM_MN FROM GBPYNMMT ');
               Sql.ADD('   WHERE  ITM_LAR_CD = ''E3'') B, GBSALBCT C ');
               Sql.ADD(' WHERE A.ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''      ');
               Sql.ADD(' AND SUBSTRING(RSN_CD,3,2) = ITM_SMA_CD ');
               Sql.ADD(' AND A.ID = C.ID                        ');
               Sql.ADD(' AND OCC_DTE = ''' + Trim(CDSet1.FieldByName('OCC_DTE').AsString) + '''      ');
               ExecSql;
            end;
         end;
         ShowMessage('저장되었습니다 !');
               (*
                   With CDSet3 do
                   begin
                     //근태사항일별 입력 (체크된 날짜만 근태사항 일별테이블에 입력한다)
                     for i := 0 to CListBox1.Items.Count - 1 do
                     begin
                       if (CListBox1.State[i] = cbChecked) then
                       begin
                         Append;
                         //개인번호를 받아온다.
                         FieldByName('ID').Value :=  dbed_ID.Text;
                         //시작일자를 받아온다.
                         FieldByName('SDTE').Value := DateToStr2(dSDate);
                         //근태일자를 받아온다.
                         FieldByName('DTE').Value
                              := DateToStr2(StrToDate(CListBox1.Items.Strings[i]));
                         //근태구분을 받아온다.
                         FieldByName('CLS_CD').Value := dblcbx_003.KeyValue;
                         FieldByName('EDIT_ID').Value := s_UserID;
                         Post;
                       end;
                     end;
                   end;
               *)

         CDDataSet2_OpenProcedure(Trim(dbed_ID.Text),
            Trim(CDSetnm.FieldByName('DEPT_CD').AsString),
            DateToStr2(DTP4.Date),
            DateToStr2(DTP5.Date));

         gb_ACPTNO := CDSet2ACPTNO.Text;

               //------------------------------------------------------------------------------+
               //	RPC Name	: gaa_sel_GAWRKSDT5100					|
               //	Description	: 근태사항일별테이블을 조회한다.			|
               //	Relational Table: GAWRKSDT						|
               //------------------------------------------------------------------------------+
         sString := '';
         sString := sString + '''' + CDSet1.FieldByName('SDTE').Value + '''';
         CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
            Trim(dblcbx_003.KeyValue),
            sString);
         Screen.Cursor := crDefault;
         CListBox1.Clear;

         if NewChk then
            CDDataSet1_OpenProcedure(CDSet1.FieldByName('ID').AsString,
               CDSet1.FieldByName('SDTE').AsString,
               CDSet1.FieldByName('CLS_CD').AsString);

         NewChk := False;

         dbed_ID.SelectAll;
         dbed_ID.SetFocus;

      finally
         Screen.Cursor := crDefault;
      end;
   end
   else
   begin
      ShowMessage('현재는 추가 진행작업 상황이 아닙니다. ' + #13#13 + '추가 버튼을 누르신 후 작업을 진행하시기 바랍니다');
      Exit;
   end;
end;



procedure TGA5100S.CDDataCDSetnm_OpenProcedure(m_sID: string);
begin
   try
      Screen.Cursor := crSqlWait;
      with CDSetnm do
      begin
         Sql.Clear;
         Sql.Add(' SELECT * FROM GAINSAMT ');
         Sql.Add(' WHERE ID = :ID ');
         Parameters.ParamByName('ID').Value := Trim(m_sID);
         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSAT					|
//#|	Description	: 근태사항테이블을 조회한다.				|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSAT						|
//#+------------------------------------------------------------------------------+

procedure TGA5100S.CDDataSet1_OpenProcedure(m_sID, m_sSDTE, m_sCLS_CD: string);
var
   sString: string;
begin
   try
      Screen.Cursor := crSqlWait;
      with CDSet1 do
      begin
         Sql.Clear;
         sString := ' SELECT A.NM	NM, B.* '
            + ' FROM GAINSAMT A, GAWRKSAT B '
            + ' WHERE A.ID = B.ID ';

         if Trim(m_sID) <> '' then
            sString := sString + ' AND B.ID = ''' + Trim(m_sID) + ''' ';

         if Trim(m_sCLS_CD) <> '' then
            sString := sString + ' AND B.CLS_CD = ''' + Trim(m_sCLS_CD) + ''' ';

         if Trim(m_sSDTE) <> '' then
            sString := sString + ' AND B.SDTE LIKE ''' + Trim(m_sSDTE) + ''' ';

         sString := sString + ' ORDER BY B.SDTE DESC';

         Sql.Text := sString;

         Open;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;


//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAWRKSAT5100					|
//	Description	: 부서의 근태및 경조현황을 조회한다.			|
//	Relational Table: GAINSAMT, GAWRKSAT	 				|
//------------------------------------------------------------------------------+

procedure TGA5100S.CDDataSet2_OpenProcedure(m_sID, m_sDEPT_CD, m_sSDTE1, m_sSDTE2: string);
var
   sString: string;
begin
   try
      Screen.Cursor := crSqlWait;

      with CDSet2 do
      begin
         Sql.Clear;
         sString := ' SELECT  A.ID ID, A.NM	NM, B.*,C.PY_BOOK_1 '
            + ' FROM GAINSAMT A, GAWRKSAT B , GBSALBCT C'
            + ' WHERE A.ID = B.ID '
            + '   AND A.ID *= C.ID ';

         if Trim(m_sID) <> '' then
            sString := sString + ' AND B.ID = ''' + Trim(m_sID) + ''' ';


               //if (s_UserId <> '02374') and (s_UserId <> '51778') then
         if (s_UserId <> 'D0013') and (s_UserId <> 'D0038') then
         begin
            if Trim(m_sDEPT_CD) <> '' then
               sString := sString + ' AND B.DEPT_CD =''' + Trim(m_sDEPT_CD) + ''' ';
         end
               //else if (s_UserId = '02374') or (s_UserId = '51778') then
         else if (s_UserId = 'D0013') or (s_UserId = 'D0038') then
         begin
            if Trim(m_sDEPT_CD) <> '' then
            begin
               sString := sString + ' AND B.DEPT_CD IN ( SELECT DISTINCT DEPT_CD FROM CCDEPART '
                  + '     WHERE ( DEPT_CD = ''' + s_UserDept + ''' '
                  + '       OR  SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'')) '
                  + '      and DEPT_NM NOT LIKE ''%과'' '
                  + '      AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )'
            end;
         end;


         sString := sString + ' AND (B.SDTE >= ''' + Trim(m_sSDTE1) + ''' AND B.SDTE <= ''' + Trim(m_sSDTE2) + ''' )';
         sString := sString + ' ORDER BY  SDTE DESC, ID ASC';

         Sql.Text := sString;
         memo1.Text := Sql.Text;
         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;


//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAWRKSDT5100					|
//	Description	: 근태사항일별테이블을 조회한다.			|
//	AUTHOR		: 야정호					        |
//	Relational Table: GAWRKSDT						|
//------------------------------------------------------------------------------+

procedure TGA5100S.CDDataSet3_OpenProcedure(m_sID, m_sCLS_CD, m_sSDTE: string);
begin
   try
      Screen.Cursor := crSqlWait;
      with CDSet3 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT    A.*,   ');
         Sql.Add('	    	     B.CODNAME	CODNAME ');
         Sql.Add('FROM GAWRKSDT A, CCCODEST B  ');
         Sql.Add('WHERE  1   =   1             ');
         if Trim(m_sID) <> '' then
            Sql.Add('  AND (A.ID = ' + '''' + Trim(m_sID) + '''' + ')');
         Sql.Add('  AND (B.CODEGUBN = ''003'') ');
         if Trim(m_sCLS_CD) <> '' then
            Sql.Add('  AND (A.CLS_CD = ' + '''' + Trim(m_sCLS_CD) + '''' + ')');
         if Trim(m_sSDTE) <> '' then
            Sql.Add('  AND (A.CLS_CD *= B.CCD) AND (A.SDTE IN (' + Trim(m_sSDTE) + '))');
               //Memo1.text := Sql.text;
         Open;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.bbt_inserDateClick(Sender: TObject);
var
   i: integer;
   dSDate, dEDate: TDate;
begin
   if CDSet1.Active = False then
      Exit;

   dSDate := 0;
   dEDate := 0;

   try
      if dbed_SDTE.Text <> '' then
      begin
         dSDate := StrToDate2(dbed_SDTE.Text);
      end;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

   try
      if dbed_EDTE.Text <> '' then
      begin
         dEDate := StrToDate2(dbed_EDTE.Text);
      end;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_EDTE.SetFocus;
      Exit;
   end;

   if (dSDate = 0) or (dEDate = 0) then
   begin
      ShowMessage('기간을 입력하세요 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

     //날짜첵크
   if Trunc(dEDate - dSDate) + 1 < 0 then
   begin
      ShowMessage('시작일자가 종료일자보다 클수 없습니다.');
      dbed_SDTE.Text;
      Exit;
   end;

     //체크리스트박스를 클리어한다.
   CListBox1.Items.Clear;
     //두날짜사이의 날짜를 보여준다.
     //시작일자부터 종료일자 까지 Items 을 Add
   for i := 0 to Trunc(dEDate - dSDate) do
   begin
      CListBox1.Items.Add(DateToStr(dSDate + i));
      CListBox1.Checked[i] := True;
   end;

   CDSet1.Edit;
   CDSet1.FieldByName('DTE_CNT').AsInteger := i;
end;

procedure TGA5100S.CDSet8880CalcFields(DataSet: TDataSet);
var
   yy, mm, dd: Integer;
begin
     //단시간근무자근무상황표인쇄의 "월"차발생여부
   if (CDSet8880.FieldByName('DTE05').AsInteger > 0) or
      (CDSet8880.FieldByName('DTE01').AsInteger > 0) then
      CDSet8880Ca_MON_YN.Value := '무'
   else
   begin
      CDSet8880Ca_MON_YN.Value := '유';

      if (Length(SpinEditMM.Text) = 1) and (SpinEditMM.Value < 10) then
         SpinEditMM.Text := '0' + SpinEditMM.Text;

      if (Copy(CDSet8880.FieldByName('IN_DTE').AsString, 1, 6) = SpinEditYY.Text + SpinEditMM.Text) then
      begin
         if (Copy(CDSet8880.FieldByName('IN_DTE').AsString, 7, 2) = '01') then
            CDSet8880Ca_MON_YN.Value := '유'
         else
            CDSet8880Ca_MON_YN.Value := '무';
      end;

      if (Copy(CDSet8880.FieldByName('RET_DTE').AsString, 1, 6) = SpinEditYY.Text + SpinEditMM.Text) then
      begin
         yy := StrToInt(Copy(CDSet8880.FieldByName('RET_DTE').AsString, 1, 4));
         mm := StrToInt(Copy(CDSet8880.FieldByName('RET_DTE').AsString, 5, 2));
         dd := StrToInt(Copy(CDSet8880.FieldByName('RET_DTE').AsString, 7, 2));

         if (dd = kcMonthDays(mm, yy)) then
            CDSet8880Ca_MON_YN.Value := '유'
         else
            CDSet8880Ca_MON_YN.Value := '무';
      end;
   end;
end;

procedure TGA5100S.CListBox1ClickCheck(Sender: TObject);
var
   i, iCount: integer;
begin
     //체크된 날짜의 수를 구한다.
   iCount := 0;
   for i := 0 to CListBox1.Items.Count - 1 do
   begin
      if (CListBox1.State[i] = cbChecked) then
      begin
         iCount := iCount + 1
      end;
   end;
     //날짜가 0 일경우
   if (iCount = 0) then
   begin
      ShowMessage('근태일자를 선택하십시요.');
   end;

     //체크된 날짜의 수를 구하여 보여준다.
     //두날짜사이의 일수를 얻는다.
   CDSet1.Edit;
   CDSet1.FieldByName('DTE_CNT').AsInteger := iCount;
end;

procedure TGA5100S.dblcbx_003rClick(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   if (Length(Trim(dblcbx_003.Text)) = 0) or (Trim(dblcbx_003.Text) = '') then
   begin
      ShowMessage('근태구분을 선택하세요 !');
      Exit;
   end;

   if CDSet1.FieldByName('CLS_CD').AsString = '02' then
   begin
      if GADMCOS.CDSet003r.FieldByName('MONY').AsInteger <> 0 then
      begin
         ShowMessage('청가기간은 ' + GADMCOS.CDSet003r.FieldByName('KYUNGJO_NM').AsString + '이고 ' + #13 +
            '경조비는 ' + InsertComma(GADMCOS.CDSet003r.FieldByName('MONY').AsString) + '입니다 !');
         dbed_OCC_DTE.Text := DateToStr2(DTP1.Date);
         DTP2.Date := DTP1.date;
      end
      else
      begin
         dbed_OCC_DTE.Text := '';
      end;
   end;
end;

procedure TGA5100S.CDSet1NewRecord(DataSet: TDataSet);
begin
   if (CDSetnm.IsEmpty) or (Length(Trim(CDSetnm.FieldByName('NM').AsString)) = 0) then
   begin
      ShowMessage('개인번호를 조회하세요 !');
      CDSet1.Active := False;
          //CDSet1.Cancel;
      Exit;
   end;
     {
       if CDSetnm.FieldByName('ID').AsString <> s_UserId then
       begin
         ShowMessage('로그인한 개인번호와 틀립니다 !');
         CDSet1.Cancel;
         Exit;
       end;
     }
   DataSet.FieldByName('ID').AsString := dbed_ID.Text;
   DataSet.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
   DataSet.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
   DataSet.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
   DataSet.FieldByName('COST_UNT_CD').AsString := CDSetnm.FieldByName('COST_UNT_CD').AsString;
   DataSet.FieldByName('EDIT_ID').Value := s_UserID;
   NewChk := True;
end;

procedure TGA5100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: bbt_saveClick(Sender);
            mrCancel: CanClose := False;
         end;

   if GADMCOS.CDSet003.Active = True then GADMCOS.CDSet003.Active := False;
   if GADMCOS.CDSet003r.Active = True then GADMCOS.CDSet003r.Active := False;
end;

procedure TGA5100S.DTP4Change(Sender: TObject);
begin
   if DTP4.Date > DTP5.Date then
   begin
      DTP5.Date := DTP4.Date;
   end;
end;

procedure TGA5100S.DTP5Change(Sender: TObject);
begin
   if DTP4.Date > DTP5.Date then
   begin
      DTP4.Date := DTP5.Date;
   end;
end;

procedure TGA5100S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('삭제할 내용이 없습니다 !');
      Exit;
   end;

   with CDSet1 do
   begin
      if FieldByName('YN').AsString = 'Y' then
      begin
         ShowMessage('결재된 근태는 삭제가 않됩니다 !');
         Exit;
      end;
   end;
     {
       if CDSetnm.FieldByName('ID').AsString <> s_UserId then
       begin
         ShowMessage('삭제할 권한이 없습니다 !');
         Exit;
       end;
     }
   if MessageDlg('삭제하시겠습니까 ?' + #13#13 + '급여 관련 경조비 내역도 삭제됩니다.', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      Screen.Cursor := crHourGlass;

      Rc := Delete_GAWRKSDT(CDSet2.FieldByName('SDTE').AsString, Trim(dbed_ID.Text));
      Rc := Delete_GAWRKSAT(CDSet2.FieldByName('SDTE').AsString, Trim(dbed_ID.Text));
          //경조비 자료 급여쪽으로 저장.
      if Trim(CDSet1.FieldByName('OCC_DTE').AsString) <> '' then
      begin
         with ExecQuery do
         begin
            Sql.Clear;
            Sql.ADD(' DELETE FROM GBKJFEET ');
            Sql.ADD(' WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''      ');
            Sql.ADD(' AND KJO_WEEK = ''' + Trim(CDSet1.FieldByName('OCC_DTE').AsString) + '''      ');
            Sql.ADD(' AND KJO_CD = ''' + Copy(Trim(CDSet1.FieldByName('RSN_CD').AsString), 3, 2) + '''      ');
            ExecSql;
         end;
      end;
          (*
               With CDSet3 do
               begin
                 First;
                 While not eof do
                 begin
                   iResult := FAllTableFieldDeleteQuery_I(CDSet3,'GAWRKSDT');
                   if iResult = 'OK' then Delete;
                   Next;
                 end;
               end;

               With CDSet1 do
               begin
                 iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAWRKSAT');
                 if iResult = 'OK' then Delete;
               end;
          *)
      ShowMessage('삭제되었습니다 !');

      bbt_ClearClick(Sender);

   finally
      Screen.Cursor := crDefault;
   end;

   dbed_ID.SelectAll;
   dbed_ID.SetFocus;
end;

procedure TGA5100S.me_YYMMChange(Sender: TObject);
var
   sDay, sString: string;
begin
     {
       me_YYMM.Data := Trim(me_YYMM.Data);

       if Length(me_YYMM.Data) = 6 then
       begin
         try
           sString := Copy(me_YYMM.Data,1,4)+'-'+Copy(me_YYMM.Data,5,2)+'-01';
           sDay := IntToStr(kcMonthDays(StrToInt(Copy(me_YYMM.Data,1,4)),StrToInt(Copy(me_YYMM.Data,5,2))));

           DTP4.Date := StrToDate(sString);

           sDay := IntToStr(kcMonthDays(StrToInt(Copy(me_YYMM.Data,5,2)),StrToInt(Copy(me_YYMM.Data,1,4))));
           sString := Copy(me_YYMM.Data,1,4)+'-'+Copy(me_YYMM.Data,5,2)+'-'+sDay;
           DTP5.Date := StrToDate(sString);
         except
           ShowMessage('입력형식이 틀렸습니다 !');
         end;
       end;
      }
end;

function kcMonthDays(nMonth, nYear: Integer): Integer;
const
   DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
   Result := DaysPerMonth[nMonth];
   if (nMonth = 2) and kcIsLeapYear(nYear) then
      Inc(Result);
end;

function kcIsLeapYear(nYear: Integer): Boolean;
begin
   Result := (nYear mod 4 = 0) and ((nYear mod 100 <> 0) or (nYear mod 400 = 0));
end;

procedure TGA5100S.me_YYMMKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_findClick(Sender);
   end;
end;

procedure TGA5100S.dbed_SDTEExit(Sender: TObject);
var
   dSDate, dEDate, dDate, dEDate1: TDate;
   nDay: Integer;
begin
   if CDSet1.Active = False then
      Exit;

   dSDate := 0;
   dEDate := 0;

   try
      if Trim(dbed_SDTE.Text) <> '' then
      begin
         dSDate := StrToDate2(dbed_SDTE.Text);
      end;

   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

   try
      if Trim(dbed_EDTE.Text) <> '' then
      begin
         dEDate := StrToDate2(dbed_EDTE.Text);
      end;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_EDTE.SetFocus;
      Exit;
   end;

     //if (dSDate = 0) or (dEDate = 0) then
   if (dSDate = 0) then
      Exit;
     {
       dDate := StrToDate(Copy(me_YYMM.Data,1,4)+'-'+Copy(me_YYMM.Data,5,2)+'-01');
       nDay := kcMonthDays(StrToInt(Copy(me_YYMM.Data,5,2)),StrToInt(Copy(me_YYMM.Data,1,4)));
       dEDate1 := StrToDate(me_YYMM.Text+'-'+IntToStr(nDay));

       if (dSDate < dDate) or (dSDate > dEDate1) then
       begin
         ShowMessage('근태시작일자가 조회"년""월"을 벗어났습니다 !');
         //CDSet1.FieldByName('SDTE').AsString := '';
         dbed_SDTE.SelectAll;
         dbed_SDTE.SetFocus;
         Exit;
       end;
     }
   if dSDate > dEDate then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('EDTE').AsString := DateToStr2(dSDate);
      CDSet1.FieldByName('DTE_CNT').AsInteger := 0;
      CListBox1.Clear;
   end;
end;

procedure TGA5100S.dbed_EDTEExit(Sender: TObject);
var
   dDate, dSDate, dEDate, dEDate1: TDate;
   nDay: Integer;
begin
   if CDSet1.Active = False then
      Exit;

   dSDate := 0;
   dEDate := 0;

   try
      if Length(dbed_SDTE.Text) = 8 then
      begin
         dSDate := StrToDate2(dbed_SDTE.Text);
      end;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

   try
      if Length(dbed_EDTE.Text) = 8 then
      begin
         dEDate := StrToDate2(dbed_EDTE.Text);
      end;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_EDTE.SetFocus;
      Exit;
   end;

     //if (dSDate = 0) or (dEDate = 0) then
   if (dEDate = 0) then
      Exit;
     {
      dDate := StrToDate(Copy(me_YYMM.Data,1,4)+'-'+Copy(me_YYMM.Data,5,2)+'-01');
      nDay := kcMonthDays(StrToInt(Copy(me_YYMM.Data,5,2)),StrToInt(Copy(me_YYMM.Data,1,4)));
      dEDate1 := StrToDate(me_YYMM.Text+'-'+IntToStr(nDay));

      if (dEDate < dDate) or (dEDate > dEDate1) then
      begin
        ShowMessage('근태종료일자가 조회"년""월"을 벗어났습니다 !');
        //CDSet1.FieldByName('SDTE').AsString := '';
        dbed_EDTE.SelectAll;
        dbed_EDTE.SetFocus;
        Exit;
      end;
    }
   if dSDate > dEDate then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName('SDTE').AsString := DateToStr2(dEDate);
      CDSet1.FieldByName('DTE_CNT').AsInteger := 0;
      CListBox1.Clear;
   end;
end;

procedure TGA5100S.bbt_inputClick(Sender: TObject);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes: bbt_saveClick(Sender);
         end;

   if Length(Trim(dbed_ID.Text)) = 0 then
   begin
      ShowMessage('성명을 입력후 Enter 키를 누르십시오.  !');
      dbeb_NM.SetFocus;
      Exit;
   end;

   CListBox1.Clear;
   CDSet1.Append;
   dblcbx_003.SetFocus;
end;

procedure TGA5100S.CDSet1AfterScroll(DataSet: TDataSet);
var
   i, j, nIndex: Integer;
   sString: string;
   dSDate, dEDate: TDate;
begin
   with CDSet1 do
   begin
      if FieldByName('YN').AsString = 'Y' then
      begin
         pl_Input.Enabled := False;
         bbt_delete.Enabled := False;
      end
      else
      begin
         pl_Input.Enabled := True;
         bbt_delete.Enabled := True;
      end;

      try
         Screen.Cursor := crSqlWait;
         try
            dSDate := 0;
            dEDate := 0;

            CListBox1.Clear;
            if Length(FieldByName('SDTE').AsString) = 8 then
               dSDate := StrToDate2(FieldByName('SDTE').AsString);
            if Length(FieldByName('EDTE').AsString) = 8 then
               dEDate := StrToDate2(FieldByName('EDTE').AsString);
         except
            Exit;
         end;

         if (Length(FieldByName('SDTE').AsString) <> 8) then
         begin
                    //------------------------------------------------------------------------------+
                    //	RPC Name	: gaa_sel_GAWRKSDT5100					|
                    //	Description	: 근태사항일별테이블을 조회한다.			|
                    //	AUTHOR		: 야정호					        |
                    //	Relational Table: GAWRKSDT						|
                    //------------------------------------------------------------------------------+
            CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
               Trim(CDSet1.FieldByName('CLS_CD').AsString),
               '');
            Exit;
         end;

         j := Trunc(dEDate - dSDate);
         for i := 0 to j do
         begin
            CListBox1.Items.Add(InsertBar(DateToStr2(dSDate + i)));
         end;

               //------------------------------------------------------------------------------+
               //	RPC Name	: gaa_sel_GAWRKSDT5100					|
               //	Description	: 근태사항일별테이블을 조회한다.			|
               //	AUTHOR		: 야정호					        |
               //	Relational Table: GAWRKSDT						|
               //------------------------------------------------------------------------------+
         sString := '';
         sString := sString + '''' + Trim(CDSet1.FieldByName('SDTE').Value) + '''';
         CDDataSet3_OpenProcedure(Trim(dbed_ID.Text),
            Trim(CDSet1.FieldByName('CLS_CD').AsString),
            sString);

         while not eof do
         begin
                    //nIndex := CListBox1.Items.Indexof(InsertBar(FieldByName('DTE').Value));
            nIndex := CListBox1.Items.Indexof(InsertBar(FieldByName('SDTE').Value));
            if nIndex >= 0 then
            begin
               CListBox1.State[nIndex] := cbChecked;
            end;

            Next;
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5100S.CListBox1DrawItem(Control: TWinControl; Index: Integer;
   Rect: TRect; State: TOwnerDrawState);
var
   sDate: string;
   dDate: TDate;
begin
   with CListBox1.Canvas do
   begin
      FillRect(Rect);
      sDate := CListBox1.Items[Index];

      dDate := StrToDate(sDate);
      if dateDayOfWeek(dDate) = 0 then
         Font.Color := clRed
      else if dateDayOfWeek(dDate) = 6 then
         Font.Color := clBlue
      else
         Font.Color := clBlack;

      TextRect(Rect, Rect.Left, Rect.Top, CListBox1.Items[Index])
   end;
end;

procedure TGA5100S.CDSet1SDTEChange(Sender: TField);
begin
   CDSet1.FieldByName('DTE_CNT').AsString := '';
   CListBox1.Clear;
end;

procedure TGA5100S.CDSet1EDTEChange(Sender: TField);
begin
   CDSet1.FieldByName('DTE_CNT').AsString := '';
   CListBox1.Clear;
end;

procedure TGA5100S.bbt_Print4Click(Sender: TObject);
var
   x: word;
   TempBookmark: TBookMark;
   i: Integer;
begin
   if CDSet2.IsEmpty then
   begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
   end;

   if DBgrid2.SelectedRows.Count = 0 then
   begin
      ShowMessage('출력할 내용을 선택하세요 !');
      Exit;
   end;

   try
      DBGrid2.Datasource.Dataset.DisableControls;
          //TempBookmark:= DBGrid2.Datasource.Dataset.GetBookmark;

      GA8870_1R := TGA8870_1R.create(Application);
      GA8870_1R.QuickRep1.PreviewInitialState := wsMaximized;

      try
               (*
                    for i := st_Approval.Count-1 downto 0 do
                    begin
                      if i = st_Approval.Count-1 then
                        GA8870_1R.QRlbl_5.Caption := st_Approval[i]
                      else if i = st_Approval.Count-2 then
                        GA8870_1R.QRlbl_4.Caption := st_Approval[i]
                      else if i = st_Approval.Count-3 then
                        GA8870_1R.QRlbl_3.Caption := st_Approval[i]
                      else if i = st_Approval.Count-4 then
                        GA8870_1R.QRlbl_2.Caption := st_Approval[i]
                      else if i = st_Approval.Count-5 then
                        GA8870_1R.QRlbl_1.Caption := st_Approval[i];
                    end;
                    if st_Approval.Count <> 5 then
                    begin
                      if st_Approval.Count = 4 then
                      begin
                        GA8870_1R.QRShp_1.Width := 0;
                        GA8870_1R.QRlbl_1.Caption := '';
                        GA8870_1R.QRlbl_1.Width := 0;
                        //GA8870_1R.QRShp_7.Left := GA8870_1R.QRShp_7.Left+70;
                        //GA8870_1R.QRShp_7.Width := GA8870_1R.QRShp_7.Width-70;
                      end
                      else if st_Approval.Count = 3 then
                      begin
                        GA8870_1R.QRShp_1.Width := 0;
                        GA8870_1R.QRlbl_1.Caption := '';
                        GA8870_1R.QRlbl_1.Width := 0;
                        GA8870_1R.QRShp_2.Width := 0;
                        GA8870_1R.QRlbl_2.Caption := '';
                        GA8870_1R.QRlbl_2.Width := 0;

                        GA8870_1R.QRShp_7.Left := GA8870_1R.QRShp_7.Left+140;
                        GA8870_1R.QRShp_7.Width := GA8870_1R.QRShp_7.Width-140;
                      end
                      else if st_Approval.Count = 2 then
                      begin
                        GA8870_1R.QRShp_1.Width := 0;
                        GA8870_1R.QRlbl_1.Caption := '';
                        GA8870_1R.QRlbl_1.Width := 0;
                        GA8870_1R.QRShp_2.Width := 0;
                        GA8870_1R.QRlbl_2.Caption := '';
                        GA8870_1R.QRlbl_2.Width := 0;
                        GA8870_1R.QRShp_3.Width := 0;
                        GA8870_1R.QRlbl_3.Caption := '';
                        GA8870_1R.QRlbl_3.Width := 0;

                        GA8870_1R.QRShp_7.Left := GA8870_1R.QRShp_7.Left+210;
                        GA8870_1R.QRShp_7.Width := GA8870_1R.QRShp_7.Width-210;
                      end;
                    end;
                   *)
      finally
      end;

      if (Sender as TBitBtn).Tag = 5 then
      begin
         GA8870_1R.QuickRep1.Preview;
         GA8870_1R.Close;
      end
      else if (Sender as TBitBtn).Tag = 6 then
      begin
         GA8870_1R.QuickRep1.Print;
         GA8870_1R.Close;
      end;

          //DBGrid2.Datasource.Dataset.GotoBookmark(TempBookmark);
          //DBGrid2.Datasource.Dataset.FreeBookmark(TempBookmark);

   finally
      DBGrid2.Datasource.Dataset.EnableControls;
   end;
end;

{휴가원을 인쇄한다}

procedure TGA5100S.bbt_printClick(Sender: TObject);
var
   i: Integer;
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
   end;

   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      ShowMessage('변경사항내용이 있습니다 !+'#13 + '먼저, 저장을 하십시요...');
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작
          //휴가원
      GA8871R := TGA8871R.create(Application);

      for i := st_Approval.Count - 1 downto 0 do
      begin
         if i = st_Approval.Count - 1 then
            GA8871R.QRlbl_5.Caption := st_Approval[i]
         else if i = st_Approval.Count - 2 then
            GA8871R.QRlbl_4.Caption := st_Approval[i]
         else if i = st_Approval.Count - 3 then
            GA8871R.QRlbl_3.Caption := st_Approval[i]
         else if i = st_Approval.Count - 4 then
            GA8871R.QRlbl_2.Caption := st_Approval[i];
      end;

      if st_Approval.Count <> 5 then
      begin
         if st_Approval.Count = 4 then
         begin
            GA8871R.QRShp_1.Width := 0;
            GA8871R.QRShp_7.Left := GA8871R.QRShp_7.Left + 70;
            GA8871R.QRShp_7.Width := GA8871R.QRShp_7.Width - 70;
         end
         else if st_Approval.Count = 3 then
         begin
            GA8871R.QRShp_1.Width := 0;
            GA8871R.QRlbl_2.Caption := '';
            GA8871R.QRlbl_2.Width := 0;

            GA8871R.QRShp_7.Left := GA8871R.QRShp_7.Left + 140;
            GA8871R.QRShp_7.Width := GA8871R.QRShp_7.Width - 140;
         end
         else if st_Approval.Count = 2 then
         begin
            GA8871R.QRShp_1.Width := 0;
            GA8871R.QRlbl_2.Caption := '';
            GA8871R.QRlbl_2.Width := 0;
            GA8871R.QRlbl_3.Caption := '';
            GA8871R.QRlbl_3.Width := 0;

            GA8871R.QRShp_7.Left := GA8871R.QRShp_7.Left + 210;
            GA8871R.QRShp_7.Width := GA8871R.QRShp_7.Width - 210;
         end;
      end;

          //성명을 찍는다.
      GA8871R.QRLabelNM.Caption := CDSetnmNM.Text;
      GA8871R.QRLabelNM2.Caption := CDSetnmNM.Text;
      GA8871R.QRLabelTel.Caption := CDSetnmINTEL.Text;

      if Length(CDSet1SDTE.Text) > 0 then
         GA8871R.QRLabelDate1.Caption
            := FormatDateTime('yyyy"년"  mm"월"  d"일" 부터', StrToDate2(CDSet1SDTE.Text));
      if Length(CDSet1EDTE.Text) > 0 then
         GA8871R.QRLabelDate2.Caption
            := FormatDateTime('yyyy"년"  mm"월"  d"일" 까지', StrToDate2(CDSet1EDTE.Text));
      GA8871R.QRLabelDateCount.Caption := '( '
         + CDSet1DTE_CNT.Text
         + ' ) 일간';
      GA8871R.QRLabelDept.Caption := CDSetnmLu_DEPT_CD.Text;
      GA8871R.QRLabelJobtype.Caption := CDSetnmLu_JOBTYPE_CD.Text;
      GA8871R.QRLabelPosrk.Caption := CDSetnmLu_POSRK_CD.Text;

      GA8871R.QRLabelID.Caption := CDSet1ID.Text;
      GA8871R.QRLabelRSN.Caption := CDSet1Lu_RSN_CD.Text;
      GA8871R.QRLabelRem.Caption := GA5100S.CDSet2REM.Text;
      GA8871R.QRLabelCLS.Caption := '위와 같이 휴가 ( ' + CDSet1Lu_CLS_CD.Text +
         ' )를 신청하오니 허락하여 주시기 바랍니다.';
      GA8871R.QRLabelDate.Caption := FormatDateTime('yyyy"년"  m"월"  d"일"', DTP1.Date);


      if (Sender as TBitBtn).Tag = 7 then
      begin
         Screen.Cursor := crDefault;
         GA8871R.QuickRep1.Preview;
         GA8871R.Close;
      end
      else if (Sender as TBitBtn).Tag = 8 then
      begin
         GA8871R.QuickRep1.Print;
         GA8871R.Close;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.bbt_FindClick(Sender: TObject);
var
   sID, sDate, sString: string;
begin
   with CDSet1 do
   begin
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes: bbt_saveClick(Sender);

            mrNo: Exit;
         end;
   end;

   CListBox1.Clear;
   sID := dbed_ID.Text;

   with CDSetnm do
   begin
      Close;
      Sql.Clear;
      sString := ' SELECT * FROM GAINSAMT '
         + ' WHERE ID = ''' + Trim(sID) + ''' ';
          // +'   AND DEPT_CD = ''' + Trim(s_UserDept) + ''' ';

      SQL.Text := sString;
      Open;
   end;

   if CDSetnm.IsEmpty then
   begin
      Screen.Cursor := crDefault;
      ShowMessage('인사정보에 등록되지 않은 사원입니다 !');
      dbed_ID.SetFocus;
      Exit;
   end;

   if Length(CDSetnm.FieldByName('RET_DTE').AsString) > 0 then
   begin
      Screen.Cursor := crDefault;
      ShowMessage('퇴직처리된 사원입니다 !');
      dbed_ID.SetFocus;
      Exit;
   end;

     (*

       Try
         Screen.Cursor := crSqlWait;

         //------------------------------------------------------------------------------+
         //	RPC Name	: gaa_sel_GAWRKSAT5250					|
         //	Description	: 근태현황을 조회한다.					|
         //	Relational Table: GAWRKSAT, GAINSAMT					|
         //------------------------------------------------------------------------------+
         if RG1.ItemIndex = 0 then
           CDDataSet1_OpenProcedure(Trim(sID),'','');

         //------------------------------------------------------------------------------+
         //	RPC Name	: gaa_sel_GAWRKSAT5100					|
         //	Description	: 부서의 근태및 경조현황을 조회한다.			|
         //	Relational Table: GAINSAMT, GAWRKSAT	 				|
         //------------------------------------------------------------------------------+
         if RG1.ItemIndex = 0 then
           CDDataSet2_OpenProcedure(Trim(CDSetnm.FieldByName('ID').AsString),
                                    '',
                                    DateToStr2(DTP4.Date),
                                    DateToStr2(DTP5.Date))
         else
           CDDataSet2_OpenProcedure('',
                                    Trim(s_UserDept),
                                    DateToStr2(DTP4.Date),
                                    DateToStr2(DTP5.Date));

       finally
         Screen.Cursor := crDefault;
       end;
      *)
end;

procedure TGA5100S.DBGrid2DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if (Sender as TDBGrid).DataSource.DataSet.FieldByName('YN').AsString = 'N' then
   begin
      with (Sender as TDBGrid).Canvas do
      begin
         Brush.Color := $00C993FF;
         FillRect(Rect);
         if (Column.Field.Tag = 1) and (Length(Column.Field.Text) > 0) then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
         else if (Column.Field.Tag = 2) and (Length(Column.Field.Text) > 0) then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
         else if (Column.Field.Tag = 3) and (Length(Column.Field.Text) > 0) then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
         else
            TextOut(Rect.Left, Rect.Top, Column.Field.Text);
      end;
   end
   else if (Sender as TDBGrid).DataSource.DataSet.FieldByName('YN').AsString = 'Y' then
   begin
      with (Sender as TDBGrid).Canvas do
      begin
         Brush.Color := $00B5C364;
         FillRect(Rect);
         if (Column.Field.Tag = 1) and (Length(Column.Field.Text) > 0) then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
         else if (Column.Field.Tag = 2) and (Length(Column.Field.Text) > 0) then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
         else if (Column.Field.Tag = 3) and (Length(Column.Field.Text) > 0) then
            TextOut(Rect.Left, Rect.Top, InsertBar(Column.Field.Text))
         else
            TextOut(Rect.Left, Rect.Top, Column.Field.Text);
      end;
   end;
end;

procedure TGA5100S.bbt_ClearClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      CListBox1.Clear;
      CDSetnm.SQL.Clear;
      CDSetnm.SQL.Text := ' SELECT * FROM GAINSAMT WHERE ID = ''1'' ';
      CDSetnm.Open;

      CDSet1.Active := False;
      CDSet2.Active := False;

   finally
      dbeb_NM.SetFocus;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5100S.DBGrid2DblClick(Sender: TObject);
begin
   if CDSet2.IsEmpty then
      exit;

   try
      Screen.Cursor := crSqlWait;

      CListBox1.Clear;

      CDDataCDSetnm_OpenProcedure(Trim(CDSet2.FieldByName('ID').AsString));

      CDDataSet1_OpenProcedure(Trim(CDSet2.FieldByName('ID').AsString),
         Trim(CDSet2.FieldByName('SDTE').AsString),
         Trim(CDSet2.FieldByName('CLS_CD').AsString));

      dblcbx_003.KeyValue := CDSet1.FieldByName('CLS_CD').AsString;
      dblcbx_003r.KeyValue := CDSet1.FieldByName('RSN_CD').AsString;

      NewChk := False;

   finally
      Screen.Cursor := crDefault;
      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
   end;
end;

procedure TGA5100S.DTP2Enter(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   if Length(CDSet1.FieldByName('OCC_DTE').AsString) = 8 then
      DTP2.Date := StrToDate2(CDSet1.FieldByName('OCC_DTE').Value)
   else
      GADMCOS.CDSet_Sysdate.Active := True;
   DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GADMCOS.CDSet_Sysdate.Active := True;
end;

procedure TGA5100S.DTP3Enter(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   if Length(CDSet1.FieldByName('SDTE').AsString) = 8 then
      DTP3.Date := StrToDate2(CDSet1.FieldByName('SDTE').Value)
   else
   begin
      GADMCOS.CDSet_Sysdate.Active := True;
      DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      GADMCOS.CDSet_Sysdate.Active := True;
   end;
end;

procedure TGA5100S.DTP6Enter(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   if Length(CDSet1.FieldByName('EDTE').AsString) = 8 then
      DTP6.Date := StrToDate2(CDSet1.FieldByName('EDTE').Value)
   else
   begin
      GADMCOS.CDSet_Sysdate.Active := True;
      DTP6.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      GADMCOS.CDSet_Sysdate.Active := True;
   end;
end;

procedure TGA5100S.DTP2Change(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   with CDSet1 do
   begin
      Edit;
      FieldByName('OCC_DTE').AsString := DateToStr2(DTP2.Date);
   end;
end;

procedure TGA5100S.DTP3Change(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   with CDSet1 do
   begin
      Edit;
      FieldByName('SDTE').AsString := DateToStr2(DTP3.Date);
   end;
end;

procedure TGA5100S.DTP6Change(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;

   with CDSet1 do
   begin
      Edit;
      FieldByName('EDTE').AsString := DateToStr2(DTP6.Date);
   end;
end;

procedure TGA5100S.RG1Click(Sender: TObject);
begin
   CDSet2.Active := False;
end;

procedure TGA5100S.CDSet2CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_No').AsInteger := DataSet.RecNo;
end;

procedure TGA5100S.BitBtn2Click(Sender: TObject);
var
   sID, sDate: string;
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: bbt_saveClick(Sender);
            mrNo: ; //UndoLastChange(True);
            mrCancel: Exit;
         end;

   try
      Screen.Cursor := crSqlWait;

      GA0800S := TGA0800S.Create(Self);
      Screen.Cursor := crDefault;

      if GA0800S.ShowModal <> mrOK then
      begin
         GA0800S.Free;
         Exit;
      end;

      Screen.Cursor := crSqlWait;
      sID := GA0800S.CDSet1.FieldByName('ID').AsString;
      GA0800S.Free;


   finally
      Screen.Cursor := crDefault;
      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
   end;
end;

procedure TGA5100S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   DTP2.Enabled := True;
   DTP3.Enabled := True;
   DTP6.Enabled := True;
end;

procedure TGA5100S.CDSet1AfterClose(DataSet: TDataSet);
begin
   DTP2.Enabled := False;
   DTP3.Enabled := False;
   DTP6.Enabled := False;
end;

procedure TGA5100S.DBGrid2CellClick(Column: TColumn);
begin
     //  Keybd_Event(17,0,0,0);
end;

procedure TGA5100S.DBGrid2Exit(Sender: TObject);
begin
     //  Keybd_Event(17,0,KeyEventf_Keyup,0);
end;

procedure TGA5100S.CDSet1BeforePost(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crSqlWait;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
      CDSet1.FieldByName('ID').Value := Trim(dbed_ID.Text);
      GADMCOS.CDSet_Sysdate.Active := False;
      CDSet1.FieldByName('ACPTNO').Value := Return_Value_ACPTNO(Copy(CDSet1.FieldByName('SDTE').AsString, 1, 4));

      if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GAWRKSAT')
      else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GAWRKSAT');

   finally
      Screen.Cursor := crDefault;
   end;

   if iResult <> 'OK' then
   begin
      Showmessage('실패...');
      CDSet1.Cancel;
   end;
end;

procedure TGA5100S.CDSet2BeforePost(DataSet: TDataSet);
begin
     (*
       Try
         Screen.Cursor := crSqlWait;

         GADMCOS.CDSet_Sysdate.Active := True;
         CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
         CDSet2.FieldByName('EDIT_ID').Value := s_UserId;
         CDSet2.FieldByName('ID').Value := Trim(dbed_ID.Text);
         GADMCOS.CDSet_Sysdate.Active := False;

         if CDSet2.State in [DsInsert] then
              iResult := FAllTableFieldInsertQuery_I(CDSet2,'GAWRKSAT')
         else if CDSet2.State in [DsEdit] then
              iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GAWRKSAT');

       finally
         Screen.Cursor := crDefault;
       end;

       if iResult <> 'OK' then CDSet2.Cancel;
     *)
end;

procedure TGA5100S.CDSet3BeforePost(DataSet: TDataSet);
begin
     (*
       Try
         Screen.Cursor := crSqlWait;

         GADMCOS.CDSet_Sysdate.Active := True;
         CDSet3.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
         CDSet3.FieldByName('EDIT_ID').Value := s_UserId;
         CDSet3.FieldByName('ID').Value := Trim(dbed_ID.Text);
         GADMCOS.CDSet_Sysdate.Active := False;

         if CDSet3.State in [DsInsert] then
           iResult := FAllTableFieldInsertQuery_I(CDSet3,'GAWRKSDT')
         else if CDSet3.State in [DsEdit] then
           iResult := FAllTableFieldUpdateQuery_I(CDSet3,'GAWRKSDT');

       finally
         Screen.Cursor := crDefault;
       end;

       if iResult <> 'OK' then CDSet3.Cancel;
      *)
end;

procedure TGA5100S.dbed_IDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_findClick(Sender);
   end;
end;

procedure TGA5100S.dbeb_NMChange(Sender: TObject);
begin
   dbed_ID.Text := '';
     //  if CDSet1.Active then
     //    CDSet1.Active := False;
end;

procedure TGA5100S.dbeb_NMKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   sString: string;
   sID: string;
begin
   if (Key = VK_Return) then
   begin
      if (Length(Trim(dbeb_NM.Text)) = 0) then
      begin
         ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
         dbeb_NM.SetFocus;
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         sID := '';
         CListBox1.Clear;

         GA1001S := TGA1001S.Create(Application);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT '
            + '    ID,	        ' //*Y*//*개인번호*/
            + '    NM,		      ' //*성명*//
            + '    SSN,		    ' //*주민등록번호*/
            + '    JOBTYPE_CD,	' //*현재직종코드*/
            + '    POSRK_CD,	  ' //*현재직급코드*/
            + '    DEPT_CD,    '
            + '    RET_DTE     '
            + 'FROM GAINSAMT   '
            + 'WHERE ID = ''' + Trim(dbeb_NM.Text) + ''' '
            + '   OR NM = ''' + Trim(dbeb_NM.Text) + ''' ';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 없습니다 !');
            GA1001S.Free;
            Exit;
         end;

               //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            CDSetnm.Edit;
            sID := GA1001S.CDSetnm.FieldByName('ID').AsString;
            dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
         end
                    //동명이인이 있을 경우 화면을 띄운다
         else if GA1001S.ShowModal = mrOk then
         begin
            CDSetnm.Edit;
            sID := GA1001S.CDSetnm.FieldByName('ID').AsString;
            dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
         end
         else
            exit;

               //      sID := ed_ID.Text;
         CListBox1.Clear;

         CDDataCDSetnm_OpenProcedure(Trim(sID));

         CDDataSet1_OpenProcedure(Trim(sID),
            DateToStr2(DTP1.Date),
            '');
         CDDataSet2_OpenProcedure(Trim(sID),
            Trim(CDSetnm.FieldByName('DEPT_CD').AsString),
            DateToStr2(DTP4.Date),
            DateToStr2(DTP5.Date));

         bbt_findClick(bbt_find);

         case MessageDlg('추가 작업을 진행하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes: bbt_inputClick(bbt_input);
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5100S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Memo1.Visible = False then Memo1.Visible := True
      else Memo1.Visible := False;
   end;
end;



function TGA5100S.Insert_GAWRKSDT(ID,
   SDTE,
   DTE,
   CLS_CD,
   EDIT_ID: string): Integer;
begin
   try
      Result := 0;

      with ExecQuery do
      begin
         Sql.Clear;
         Sql.Add(' INSERT INTO GAWRKSDT (ID,SDTE,DTE,CLS_CD,EDIT_DTE,EDIT_ID) VALUES (');
         Sql.Add(' ' + '''' + Trim(ID) + ''' ,');
         Sql.Add(' ' + '''' + Trim(SDTE) + ''' ,');
         Sql.Add(' ' + '''' + Trim(DTE) + ''' ,');
         Sql.Add(' ' + '''' + Trim(CLS_CD) + ''' ,');
         Sql.Add(' CONVERT(CHAR(8),GETDATE(),112) ,');
         Sql.Add(' ' + '''' + Trim(s_UserID) + ''' )');
         Memo1.Text := Sql.Text;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         Result := -1;
      end;
   end;
end;


function TGA5100S.Delete_GAWRKSDT(Date_String, ID: string): Integer;
begin
   try
      Result := 0;
      with ExecQuery do
      begin
         Sql.Clear;
         Sql.Add(' DELETE FROM GAWRKSDT');
         Sql.Add(' WHERE SDTE = ' + '''' + Trim(Date_String) + ''' ');
         Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         Result := -1;
      end;
   end;
end;


function TGA5100S.Delete_GAWRKSAT(Date_String, ID: string): Integer;
begin
   try
      Result := 0;
      with ExecQuery do
      begin
         Sql.Clear;
         Sql.Add(' DELETE FROM GAWRKSAT');
         Sql.Add(' WHERE SDTE = ' + '''' + Trim(Date_String) + ''' ');
         Sql.Add('   AND ID  = ' + '''' + Trim(ID) + ''' ');
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         Result := -1;
      end;
   end;
end;


function TGA5100S.Return_Value_ACPTNO(Year_String: string): string;
var
   iResult: string;
begin
   try
      iResult := '0';
      with ExecQuery do
      begin
         Sql.Clear;
         Sql.Add(' SELECT MAX(ACPTNO)  FROM GAWRKSAT');
         Sql.Add(' WHERE SDTE LIKE ' + '''' + Trim(Year_String) + '%'' ');
         Open;
         if Trim(Fields[0].AsString) <> '' then
            iResult := f_SpaceFillString3(8, FloatToStr(Fields[0].AsFloat + 1))
         else
            iResult := Trim(Year_String) + f_SpaceFillString3(4, '1');
      end;
      Result := iResult;
   except
      on E: Exception do
      begin
         Result := '1';
      end;
   end;
end;


procedure TGA5100S.BitBtn1Click(Sender: TObject);
var
   sString: string;
   i: Integer;
begin
(*
   sString := '';
   try
      sString := GridToString_Convert(DBGrid2, DBGrid2.DataSource.DataSet.RecNo);
      ADOCommand1.CommandText :=
         'INSERT INTO GW_REPORT (OPEN_ID,GW_CLS,SEQ,REM,EDIT_ID)  '
         + ' SELECT ' + QuotedStr(s_UserID) + ','
         + QuotedStr(GW_CLS_REFRESH_DOC) + ', ISNULL(MAX(SEQ),0) + 1, ' + QuotedStr(sString ) + ',' + QuotedStr(s_UserID)
         + ' FROM GW_REPORT '
         + ' WHERE OPEN_ID = ' + QuotedStr(s_UserID)
         + ' AND DTE = CONVERT(VARCHAR(8),GETDATE(),112) '
         + ' AND GW_CLS = ' + QuotedStr(GW_CLS_REFRESH_DOC);
      ADOCommand1.Execute;
      showmessage('결재 자료 전송 완료...');
   except
      on e: exception do
      begin
         showmessage(e.message + '  결재 자료 전송 실패...');
      end;
   end;
*)
shellexecute(self.Handle, 'open','http://gw1.snudh.or.kr/draftui.aspx?EmpNo=D0006&Form=휴가원&Field=',nil,nil,SW_SHOW);
end;

end.

