//------------------------------------------------------------------------------
// 프로그램명 : 부서별근태입력및경조비신청(GA5100S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5110T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Spin, DBCtrls, Db, DBClient,
   Grids, DBGrids, NumEdit, checklst, Calendar, ADODB, BaseGrid, AdvGrid,
   AdvCombo, ColCombo, Menus, AdvObj;

type
   TGA5110S = class(TForm)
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
      CListBox1: TCheckListBox;
      bbt_inserDate: TBitBtn;
      Panel4: TPanel;
      Edit1: TEdit;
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
      dbed_SDTE: TDateTimePicker;
      dbed_EDTE: TDateTimePicker;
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
      sg_Grid: TAdvStringGrid;
      cb_Clscd: TColumnComboBox;
      cb_Remcd: TColumnComboBox;
      dbeb_NM: TEdit;
      dbed_REM: TEdit;
      Edt_Dte_Cnt: TEdit;
      dbed_ID: TEdit;
      dbed_DEPT: TEdit;
      dbed_INTEL: TEdit;
      Occ_Date: TMaskEdit;
     lbl_dept: TLabel;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N1111: TMenuItem;
    DataSource1: TDataSource;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure bbt_print2Click(Sender: TObject);
      procedure bbt_print3Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_find2Click(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_inserDateClick(Sender: TObject);
      procedure CDSet8880CalcFields(DataSet: TDataSet);
      procedure CListBox1ClickCheck(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DTP4Change(Sender: TObject);
      procedure DTP5Change(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure dbed_SDTEExit(Sender: TObject);
      procedure dbed_EDTEExit(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure CListBox1DrawItem(Control: TWinControl; Index: Integer;
         Rect: TRect; State: TOwnerDrawState);
      procedure bbt_Print4Click(Sender: TObject);
      procedure DBGrid2DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure BitBtn2Click(Sender: TObject);
      procedure DBGrid2CellClick(Column: TColumn);
      procedure DBGrid2Exit(Sender: TObject);
      procedure dbeb_NMChange(Sender: TObject);
      procedure dbeb_NMKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sg_GridGetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure cb_ClscdChange(Sender: TObject);
      procedure sg_GridGetCellColor(Sender: TObject; ARow, ACol: Integer;
         AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
      procedure sg_GridDblClickCell(Sender: TObject; ARow, ACol: Integer);
      procedure bbt_ClearClick(Sender: TObject);
      procedure cb_RemcdClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N1111Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
   private
      { Private declarations }
      Input_Value: Boolean;
      gb_ID: string;
      gb_SDate, gb_EDate: TDate;
      NewChk: Boolean;
      gb_ACPTNO, iResult: string;
      Rc, SelectRow, SelectCol: integer;
      function Insert_GAWRKSDT(ID,
         SDTE,
         DTE,
         CLS_CD: string): Integer;
      function Insert_GAWRKSAT(ID,
         SDTE,
         EDTE,
         CLS_CD,
         RSN_CD,
         REM,
         ACPTNO,
         OCC_DTE : String;
         DTE_CNT,
         MONY: Integer): Integer;

      function Delete_GAWRKSAT(Date_String, ID: string): Integer;
      function Delete_GAWRKSDT(Date_String, ID: string): Integer;
      function Return_Value_ACPTNO(Year_String: string): string;
      procedure CDDataCDSetnm_OpenProcedure(m_sID: string);
      procedure CDDataSet1_OpenProcedure(m_sID, m_sSDTE, m_sCLS_CD: string);
      procedure CDDataSet2_OpenProcedure(m_sID, m_sDEPT_CD, m_sSDTE1, m_sSDTE2: string);
      procedure CDDataSet3_OpenProcedure(m_sID, m_sCLS_CD, m_sSDTE: string);
      procedure SG_Grid_Clear_String;
      procedure Set_SG_Grid_Data;
      procedure ComboBox_Setting;
      procedure cb_Remcd_Combo_Setting(CD: string);
      procedure Clear_Compo_Box;

   public
      { Public declarations }
   end;

var
   GA5110S: TGA5110S;

const
   GW_CLS_REFRESH_MDC = 'SITU';
   GW_CLS_REFRESH_PMDC = 'PSITU';
   GW_CLS_REFRESH_MPC = 'SITT';
   GW_CLS_REFRESH_DOC = 'VAC';    
   GW_CLS_REFRESH_DOC2 = 'VAC2';


function kcMonthDays(nMonth, nYear: Integer): Integer;
function kcIsLeapYear(nYear: Integer): Boolean;

implementation

uses
   GA1001T,
   GA8870B,
   GA8840B,
   GA8880B,
   GA5102T,
   GA8871B,
   GA0800T,
   GADMCOT,
   PCLASS2,
   mUtils,GWFuncs,
   GA8880_1B, GA8840_1B, GA8840_2B, GA8880_2B;

{$R *.DFM}

procedure TGA5110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GA5110S := nil;
end;

procedure TGA5110S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5110S.FormShow(Sender: TObject);
begin
   if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

   if GADMCOS.CDSet003.Active = False then
      GADMCOS.CDSet003.Active := True;
   if GADMCOS.CDSet003r.Active = False then
      GADMCOS.CDSet003r.Active := True;

   DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP5.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   dbed_SDTE.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   dbed_EDTE.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   SpinEditYY.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
   SpinEditMM.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value);
   GADMCOS.CDSet_Sysdate.Active := False;
   
   SG_Grid_Clear_String;
   ComboBox_Setting;
   dbeb_NM.SetFocus;
end;

procedure TGA5110S.bbt_print2Click(Sender: TObject);
var
   sDteString, sString: string;
begin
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
         Sql.Add('SELECT B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID,B.COST_UNT_CD, ');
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
         Sql.Add(') A , (SELECT A.DEPT_CD, A.JOBTYPE_CD, A.POSRK_CD, A.NM, A.ID,A.COST_UNT_CD  FROM GAINSAMT A,GBSALBCT B  ');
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
               Sql.Add('    SELECT A.DEPT_CD, A.JOBTYPE_CD, A.POSRK_CD, A.NM, A.ID,A.COST_UNT_CD  FROM GAINSAMT A,GBSALBCT B  ');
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
            Sql.Add('                       OR  SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'',''11OA'')) ');
            Sql.Add('                      and DEPT_NM NOT LIKE ''%과'' ');
            Sql.Add('                      AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )');
         end;
         //         Sql.Add('       AND (NOT LIKE ''US001'' OR NOT LIKE ''GE0%'' OR NOT LIKE ''GC0%'') ')
         Sql.Add(') B                                                                                 ');
         Sql.Add('WHERE B.ID *= A.ID                                                                  ');
         Sql.Add('ORDER BY B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID ,B.COST_UNT_CD');
         //memo1.text := Sql.Text;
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
      GA8840_2R := TGA8840_2R.create(Application);
      GA8840_2R.QuickRep1.PreviewInitialState := wsMaximized;

      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      GA8840_2R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
         + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
      GADMCOS.CDSet_Sysdate.Active := False;

      GA8840_2R.QRLabelYYMM.Caption := SpinEditYY.Text
         + '년 ' + SpinEditMM.Text;
      //본과의 "년""월"
      GA8840_2R.QRLabelYYMMs.Caption := '본과의 ' + SpinEditYY.Text
         + '년 ' + SpinEditMM.Text;

      if s_UserDept = '14AA' then
         GA8840_2R.QRLabelDept.Caption := '발신 : 약무계장  (인)'
      else
         GA8840_2R.QRLabelDept.Caption := '발신 : ' + Return_Dept_Name(ExecQuery, s_UserDept) + '장  (인)';
      //GA8840_2R.QRLabelDept.Caption := '발신 : '+ s_UserDeptNm + '장 (인)';

      Screen.Cursor := crDefault;
      if (Sender as TBitBtn).Tag = 1 then
      begin
         GA8840_2R.QuickRep1.Preview;
         GA8840_2R.Close;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
         GA8840_2R.QuickRep1.Print;
         GA8840_2R.Close;
      end
      else if (Sender as TBitBtn).Tag = 3 then
      begin
         //ReportSend2GW(GW_CLS_REFRESH_MDC, CDSet8840, 'GAWRKSAT', True);
         ReportSend2GW(GW_CLS_REFRESH_MDC, CDSet8840, 'GAWRKSAT', False);
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5110S.bbt_print3Click(Sender: TObject);
var
   sString, sDteString: string;
begin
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
         Sql.Add('SELECT  ' + Quotedstr(sDteString) + ' PAY_MON ,');
         Sql.Add('                 B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID, B.COST_UNT_CD, IN_DTE, RET_DTE, ');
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

         if (s_UserId <> 'D0013') and (s_UserId <> 'D0038') then
         begin
            if (s_UserDept <> '') then
               Sql.Add('   AND DEPT_CD = ''' + s_UserDept + ''' ');
         end
         else if (s_UserId = 'D0013') or (s_UserId = 'D0038') then
         begin
            Sql.Add('  AND DEPT_CD IN (SELECT DISTINCT DEPT_CD FROM CCDEPART ');
            Sql.Add('                     WHERE ( DEPT_CD = ''' + s_UserDept + ''' ');
            Sql.Add('                       OR  SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'',''11OA'')) ');
            Sql.Add('                      and DEPT_NM NOT LIKE ''%과'' ');
            Sql.Add('                      AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )');
         end;
         Sql.Add(') B                                                                                 ');
         Sql.Add('WHERE B.ID *= A.ID                                                                  ');
         Sql.Add('ORDER BY B.DEPT_CD DESC, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID ,B.COST_UNT_CD');
         memo1.text := Sql.Text;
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
      if (Sender as TBitBtn).Tag < 5 then
      begin
         GA8880_2R := TGA8880_2R.create(Application);
         GA8880_2R.QuickRep1.PreviewInitialState := wsMaximized;

         if s_UserDept = '14AA' then
            GA8880_2R.QRLabelDept.Caption := '발신 : 약무계장  (인)'
         else
            GA8880_2R.QRLabelDept.Caption := '발신 : ' + Return_Dept_Name(ExecQuery, s_UserDept) +
               '장  (인)';
         GADMCOS.CDSet_Sysdate.Active := False;
         GADMCOS.CDSet_Sysdate.Active := True;
         GA8880_2R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                  + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                  + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
         GADMCOS.CDSet_Sysdate.Active := False;

         GA8880_2R.QRLabelYYMM.Caption := SpinEditYY.Text + '년 ' + SpinEditMM.Text;
         //본과의 "년""월"
         GA8880_2R.QRLabelYYMMs.Caption := '본과의 ' + SpinEditYY.Text + '년 ' + SpinEditMM.Text;
      end;
      if (Sender as TBitBtn).Tag = 3 then
      begin
         Screen.Cursor := crDefault;
         GA8880_2R.QuickRep1.Preview;
         GA8880_2R.Close;
      end
      else if (Sender as TBitBtn).Tag = 4 then
      begin
         GA8880_2R.QuickRep1.Print;
         GA8880_2R.Close;
      end
      else if (Sender as TBitBtn).Tag = 5 then
      begin
         //ReportSend2GW(GW_CLS_REFRESH_MPC, CDSet8880, 'GAWRKSAT', False);
         ReportSend2GW(GW_CLS_REFRESH_PMDC, CDSet8880, 'GAWRKSAT', False);
      end;

   finally
      Screen.Cursor := crDefault;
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
         Sql.Add('SELECT  ' + Quotedstr(sDteString) + ' PAY_MON ,');
         Sql.Add('                 B.DEPT_CD, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID, B.COST_UNT_CD, IN_DTE, RET_DTE, ');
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
         Sql.Add('FROM (      SELECT                                          ');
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
         if (s_UserId <> 'D0013') and (s_UserId <> 'D0038') then
         begin
            if (s_UserDept <> '') then
               Sql.Add('   AND DEPT_CD = ''' + s_UserDept + ''' ');
         end
         else if (s_UserId = 'D0013') or (s_UserId = 'D0038') then
         begin
            Sql.Add('  AND DEPT_CD IN (SELECT DISTINCT DEPT_CD FROM CCDEPART ');
            Sql.Add('                     WHERE ( DEPT_CD = ''' + s_UserDept + ''' ');
            Sql.Add('                       OR  SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'',''11OA'')) ');
            Sql.Add('                      and DEPT_NM NOT LIKE ''%과'' ');
            Sql.Add('                      AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )');
         end;
         Sql.Add(') B                                                                                 ');
         Sql.Add('WHERE B.ID *= A.ID                                                                  ');
         Sql.Add('ORDER BY B.DEPT_CD DESC, B.JOBTYPE_CD, B.POSRK_CD, B.NM, B.ID ,B.COST_UNT_CD');
         memo1.text := Sql.Text;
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
      if (Sender as TBitBtn).Tag < 5 then
      begin
         GA8880_2R := TGA8880_2R.create(Application);
         GA8880_2R.QuickRep1.PreviewInitialState := wsMaximized;

         if s_UserDept = '14AA' then
            GA8880_2R.QRLabelDept.Caption := '발신 : 약무계장  (인)'
         else
            GA8880_2R.QRLabelDept.Caption := '발신 : ' + Return_Dept_Name(ExecQuery, s_UserDept) +
               '장  (인)';
         GADMCOS.CDSet_Sysdate.Active := False;
         GADMCOS.CDSet_Sysdate.Active := True;
         GA8880_2R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
            + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
            + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
         GADMCOS.CDSet_Sysdate.Active := False;

         GA8880_2R.QRLabelYYMM.Caption := SpinEditYY.Text
            + '년 ' + SpinEditMM.Text;
         //본과의 "년""월"
         GA8880_2R.QRLabelYYMMs.Caption := '본과의 ' + SpinEditYY.Text
            + '년 ' + SpinEditMM.Text;
      end;
      if (Sender as TBitBtn).Tag = 3 then
      begin
         Screen.Cursor := crDefault;
         GA8880_2R.QuickRep1.Preview;
         GA8880_2R.Close;
      end
      else if (Sender as TBitBtn).Tag = 4 then
      begin
         GA8880_2R.QuickRep1.Print;
         GA8880_2R.Close;
      end
      else if (Sender as TBitBtn).Tag = 5 then
      begin
         //ReportSend2GW(GW_CLS_REFRESH_MPC, CDSet8880, 'GAWRKSAT', False);
         ReportSend2GW(GW_CLS_REFRESH_PMDC, CDSet8880, 'GAWRKSAT', False);
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5110S.bbt_find2Click(Sender: TObject);
var
   sID, sDate, sDept_String: string;
begin

   if ((Sender as TBitBtn).Tag <> 1) and (RG1.ItemIndex = 0) and (dbed_ID.text = '') then
   begin
      showmessage('성명을 입력한후 Enter 키를 누르십시오.!');
      dbeb_NM.SetFocus;
      exit;
   end;

   try
      Application.ProcessMessages;

      SG_Grid_Clear_String;

      Screen.Cursor := crSqlWait;
      Set_SG_Grid_Data;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5110S.bbt_saveClick(Sender: TObject);
var
   del_Cnt, nIndex, i, j, iCount: integer;
   sString, sDate: string;
   dSDate, dEDate: TDate;
   chk: Boolean;
begin
   //입력항목체크
   if (Trim(dbed_ID.Text) = '') or (dbeb_NM.Text = '') then
   begin
      ShowMessage('직원을 선택하십시오.');
      dbeb_NM.SelectAll;
      dbeb_NM.SetFocus;
      Exit;
   end;

   if (Trim(cb_Clscd.Text) = '') then
   begin
      ShowMessage('근태구분을 선택하십시오.');
      cb_Clscd.SetFocus;
      Exit;
   end;

   if (Trim(cb_Remcd.text) = '') then
   begin
      ShowMessage('근태사유을 선택하십시오.');
      cb_Remcd.SetFocus;
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass;

      dSDate := 0;  dEDate := 0;

      try
         dSDate := dbed_SDTE.Date;
      except
         ShowMessage('입력형식이 틀립니다 !');
         dbed_SDTE.SetFocus;
         Exit;
      end;

      try
         dEDate := dbed_EDTE.Date;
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

      if dSDate > dEDate then  dbed_SDTE.Date := dEDate;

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
         ShowMessage('근태일자를 선택하십시오.');
         Exit;
      end;


      if Trim(Edt_Dte_Cnt.Text) = '' then
      begin
         ShowMessage('기간을 선택하십시오.');
         Exit;
      end;


      Rc := Delete_GAWRKSDT(DateToStr2(dbed_SDTE.Date), Trim(dbed_ID.Text));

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
                               '',
                               Trim(sString));

      if not CDSet1.IsEmpty then
      begin
         GA5102S := TGA5102S.Create(Self);
         GA5102S.DBGrid1.DataSource := GA5110S.DataSource1;
         GA5102S.ShowModal;
         GA5102S.Free;
         Exit;
      end;

      begin_work(ExecQuery);

      Rc := Delete_GAWRKSAT(DateToStr2(dbed_SDTE.Date), Trim(dbed_ID.Text));

      Rc := Insert_GAWRKSAT( Trim(dbed_ID.Text),
                             Trim(DateToStr2(dSDate)),
                             Trim(DateToStr2(dEDate)),
                             Trim(cb_Clscd.ColumnItems[cb_Clscd.ItemIndex, 1]),
                             Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex, 1]),
                             Trim(dbed_REM.Text),
                             Return_Value_ACPTNO(Copy(Trim(DateToStr2(dSDate)), 1, 4)),
                             Replace(Occ_Date.Text, '-', ''),
                             StrToInt(Trim(Edt_Dte_Cnt.Text)),
                             0);
      if Rc < 0 then
      begin
         rollback_work(ExecQuery);
         ShowMessage('저장에 실패하였습니다.!');
         exit;
      end;

      //근태사항일별 입력 (체크된 날짜만 근태사항 일별테이블에 입력한다)
      for i := 0 to CListBox1.Items.Count - 1 do
      begin
         if (CListBox1.State[i] = cbChecked) then
         begin
            Rc := Insert_GAWRKSDT( Trim(dbed_ID.Text),
                                   Trim(DateToStr2(dSDate)),
                                   Trim(DateToStr2(StrToDate(CListBox1.Items.Strings[i]))),
                                   Trim(cb_Clscd.ColumnItems[cb_Clscd.ItemIndex, 1]));
            if Rc < 0 then
            begin
               rollback_work(ExecQuery);
               ShowMessage('저장에 실패하였습니다.!');
               exit;
            end;
         end;
      end;

      commit_work(ExecQuery);

      ShowMessage('저장되었습니다 !');
      
      bbt_find2Click(bbt_find2);
      dbeb_NM.SelectAll;
      dbeb_NM.SetFocus;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5110S.CDDataCDSetnm_OpenProcedure(m_sID: string);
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

procedure TGA5110S.CDDataSet1_OpenProcedure(m_sID, m_sSDTE, m_sCLS_CD: string);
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

procedure TGA5110S.CDDataSet2_OpenProcedure(m_sID, m_sDEPT_CD, m_sSDTE1, m_sSDTE2: string);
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
            sString := sString + ' AND A.ID = ''' + Trim(m_sID) + ''' ';

         if (s_UserId <> 'D0013') and (s_UserId <> 'D0038') then
         begin
            if Trim(m_sDEPT_CD) <> '' then
               sString := sString + ' AND A.DEPT_CD =''' + Trim(m_sDEPT_CD) + ''' ';
         end
         else if (s_UserId = 'D0013') or (s_UserId = 'D0038') then
         begin
            if Trim(m_sDEPT_CD) <> '' then
            begin
               sString := sString + ' AND A.DEPT_CD IN ( SELECT DISTINCT DEPT_CD FROM CCDEPART '
                  + '   WHERE ( DEPT_CD = ''' + s_UserDept + ''' ' // 의무기록실 추가
               + '   OR SUP_DEPT_CD IN (''' + s_UserDept + ''',''22FO'',''11OA'')) '
                  + '   and DEPT_NM NOT LIKE ''%과'' '
                  + '   AND DEPT_CD NOT IN (''14AA'',''21DO'',''21AA'',''13DA'') )';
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

procedure TGA5110S.CDDataSet3_OpenProcedure(m_sID, m_sCLS_CD, m_sSDTE: string);
begin
   try
      Screen.Cursor := crSqlWait;
      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT    A.*, B.CODNAME	CODNAME ');
         Sql.Add('FROM GAWRKSDT A, CCCODEST B  ');
         Sql.Add('WHERE  1   =   1             ');
         if Trim(m_sID) <> '' then
            Sql.Add('  AND (A.ID = ' + '''' + Trim(m_sID) + '''' + ')');
         Sql.Add('  AND (B.CODEGUBN = ''003'') ');
         if Trim(m_sCLS_CD) <> '' then
            Sql.Add('  AND (A.CLS_CD = ' + '''' + Trim(m_sCLS_CD) + '''' + ')');
         if Trim(m_sSDTE) <> '' then
            Sql.Add('  AND (A.CLS_CD *= B.CCD) AND (A.DTE IN (' + Trim(m_sSDTE) + '))');
         //Memo1.text := Sql.text;
         Open;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5110S.bbt_inserDateClick(Sender: TObject);
var
   i: integer;
   dSDate, dEDate: TDate;
begin
   dSDate := 0; dEDate := 0;

   try
      dSDate := dbed_SDTE.Date;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

   try
      dEDate := dbed_EDTE.Date;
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
   if Trunc(dEDate - dSDate) + 1 <= 0 then
   begin
      ShowMessage('시작일자가 종료일자보다 클수 없습니다.');
      dbed_SDTE.SetFocus;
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

   Edt_Dte_Cnt.Text := IntToStr(i);
end;

procedure TGA5110S.CDSet8880CalcFields(DataSet: TDataSet);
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

procedure TGA5110S.CListBox1ClickCheck(Sender: TObject);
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
      ShowMessage('근태일자를 선택하십시오.');
   end;

   //체크된 날짜의 수를 구하여 보여준다.
   //두날짜사이의 일수를 얻는다.
   Edt_Dte_Cnt.Text := IntToStr(iCount);
end;

procedure TGA5110S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GADMCOS.CDSet003.Active = True then
      GADMCOS.CDSet003.Active := False;
   if GADMCOS.CDSet003r.Active = True then
      GADMCOS.CDSet003r.Active := False;
end;

procedure TGA5110S.DTP4Change(Sender: TObject);
begin
   if DTP4.Date > DTP5.Date then
   begin
      DTP5.Date := DTP4.Date;
   end;
end;

procedure TGA5110S.DTP5Change(Sender: TObject);
begin
   if DTP4.Date > DTP5.Date then
   begin
      DTP4.Date := DTP5.Date;
   end;
end;

procedure TGA5110S.bbt_deleteClick(Sender: TObject);
begin

   with SG_Grid do
   begin
      if Cells[14, SelectRow] = 'Y' then
      begin
         ShowMessage('결재된 근태는 삭제가 않됩니다 !');
         Exit;
      end;
   end;

   if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      Screen.Cursor := crHourGlass;
      begin_work(ExecQuery);
      Rc := Delete_GAWRKSDT(DateToStr2(dbed_SDTE.Date), Trim(dbed_ID.Text));
      if Rc < 0 then
      begin
        rollback_work(ExecQuery);
        ShowMessage('삭제에 실패하였습니다. !');
        Exit;
      end;
      Rc := Delete_GAWRKSAT(DateToStr2(dbed_SDTE.Date), Trim(dbed_ID.Text));
      if Rc < 0 then
      begin
        rollback_work(ExecQuery);
        ShowMessage('삭제에 실패하였습니다. !');
        Exit;
      end;
      ShowMessage('삭제되었습니다 !');
      commit_work(ExecQuery);
   finally
      Screen.Cursor := crDefault;
   end;
   Clear_Compo_Box;
   dbeb_NM.SelectAll;
   dbeb_NM.SetFocus;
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

procedure TGA5110S.dbed_SDTEExit(Sender: TObject);
var
   dSDate, dEDate, dDate, dEDate1: TDate;
   nDay: Integer;
begin
   dSDate := 0;
   dEDate := 0;

   try
      dSDate := dbed_SDTE.Date;

   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

   try
      dEDate := dbed_EDTE.Date;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_EDTE.SetFocus;
      Exit;
   end;

   if (dSDate = 0) then
      Exit;
   if dSDate > dEDate then
   begin
      dbed_EDTE.Date := dSDate;
      Edt_Dte_Cnt.Text := '0';
      CListBox1.Clear;
   end;
end;

procedure TGA5110S.dbed_EDTEExit(Sender: TObject);
var
   dDate, dSDate, dEDate, dEDate1: TDate;
   nDay: Integer;
begin
   dSDate := 0;
   dEDate := 0;

   try
      dSDate := dbed_SDTE.Date;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_SDTE.SetFocus;
      Exit;
   end;

   try
      dEDate := dbed_EDTE.Date;
   except
      ShowMessage('입력형식이 틀립니다 !');
      dbed_EDTE.SetFocus;
      Exit;
   end;

   if (dEDate = 0) then
      Exit;
   if dSDate > dEDate then
   begin
      dbed_SDTE.DateTime := dEDate;
      Edt_Dte_Cnt.Text := '0';
      CListBox1.Clear;
   end;
end;

procedure TGA5110S.bbt_inputClick(Sender: TObject);
begin
   if Length(Trim(dbed_ID.Text)) = 0 then
   begin
      ShowMessage('성명을 입력후 Enter 키를 누르십시오.  !');
      dbeb_NM.SetFocus;
      Exit;
   end;
   pl_Input.Enabled := True;
   CListBox1.Clear;
   cb_Clscd.SetFocus;
end;

procedure TGA5110S.CListBox1DrawItem(Control: TWinControl; Index: Integer;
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

procedure TGA5110S.bbt_Print4Click(Sender: TObject);
var
   x: word;
   TempBookmark: TBookMark;
   i: Integer;
begin
   if Trim(sg_Grid.Cells[1,sg_Grid.Row]) = ''  then
   begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
   end;

   try
      GA8870R := TGA8870R.create(Application);
      GA8870R.QuickRep1.PreviewInitialState := wsMaximized;

      try
         for i := st_Approval.Count - 1 downto 0 do
         begin
            if i = st_Approval.Count - 1 then
               GA8870R.QRlbl_5.Caption := st_Approval[i]
            else if i = st_Approval.Count - 2 then
               GA8870R.QRlbl_4.Caption := st_Approval[i]
            else if i = st_Approval.Count - 3 then
               GA8870R.QRlbl_3.Caption := st_Approval[i]
            else if i = st_Approval.Count - 4 then
               GA8870R.QRlbl_2.Caption := st_Approval[i]
            else if i = st_Approval.Count - 5 then
               GA8870R.QRlbl_1.Caption := st_Approval[i];
         end;
         if st_Approval.Count <> 5 then
         begin
            if st_Approval.Count = 4 then
            begin
               GA8870R.QRShp_1.Width := 0;
               GA8870R.QRlbl_1.Caption := '';
               GA8870R.QRlbl_1.Width := 0;
               //GA8870R.QRShp_7.Left := GA8870R.QRShp_7.Left+70;
               //GA8870R.QRShp_7.Width := GA8870R.QRShp_7.Width-70;
            end
            else if st_Approval.Count = 3 then
            begin
               GA8870R.QRShp_1.Width := 0;
               GA8870R.QRlbl_1.Caption := '';
               GA8870R.QRlbl_1.Width := 0;
               GA8870R.QRShp_2.Width := 0;
               GA8870R.QRlbl_2.Caption := '';
               GA8870R.QRlbl_2.Width := 0;

               GA8870R.QRShp_7.Left := GA8870R.QRShp_7.Left + 140;
               GA8870R.QRShp_7.Width := GA8870R.QRShp_7.Width - 140;
            end
            else if st_Approval.Count = 2 then
            begin
               GA8870R.QRShp_1.Width := 0;
               GA8870R.QRlbl_1.Caption := '';
               GA8870R.QRlbl_1.Width := 0;
               GA8870R.QRShp_2.Width := 0;
               GA8870R.QRlbl_2.Caption := '';
               GA8870R.QRlbl_2.Width := 0;
               GA8870R.QRShp_3.Width := 0;
               GA8870R.QRlbl_3.Caption := '';
               GA8870R.QRlbl_3.Width := 0;

               GA8870R.QRShp_7.Left := GA8870R.QRShp_7.Left + 210;
               GA8870R.QRShp_7.Width := GA8870R.QRShp_7.Width - 210;
            end;
         end;
      finally
      end;

      if (Sender as TBitBtn).Tag = 5 then
      begin
         GA8870R.QuickRep1.Preview;
         GA8870R.Close;
      end
      else if (Sender as TBitBtn).Tag = 6 then
      begin
         GA8870R.QuickRep1.Print;
         GA8870R.Close;
      end;
   finally
   end;
end;

{휴가원을 인쇄한다}
procedure TGA5110S.bbt_printClick(Sender: TObject);
var
   i: Integer;
begin
   if cb_Clscd.ItemIndex < 0 then
   begin
      ShowMessage('출력할 내용이 없습니다 !');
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
      GA8871R.QRLabelNM.Caption := Trim(SG_Grid.Cells[2,sg_Grid.Row]);
      GA8871R.QRLabelNM2.Caption := Trim(SG_Grid.Cells[2,sg_Grid.Row]);
      GA8871R.QRLabelTel.Caption := Trim(SG_Grid.Cells[2,sg_Grid.Row]);


      if Length(Trim(SG_Grid.Cells[3,sg_Grid.Row])) > 0 then
         GA8871R.QRLabelDate1.Caption  := FormatDateTime('yyyy"년"  mm"월"  d"일" 부터', StrToDate2(Trim(SG_Grid.Cells[3,sg_Grid.Row])));
      if Length(Trim(SG_Grid.Cells[4,sg_Grid.Row])) > 0 then
         GA8871R.QRLabelDate2.Caption := FormatDateTime('yyyy"년"  mm"월"  d"일" 까지', StrToDate2(Trim(SG_Grid.Cells[4,sg_Grid.Row])));
      GA8871R.QRLabelDateCount.Caption := '( ' + Trim(SG_Grid.Cells[5,sg_Grid.Row]) + ' ) 일간';
      GA8871R.QRLabelDept.Caption := Trim(SG_Grid.Cells[9,sg_Grid.Row]);
      GA8871R.QRLabelJobtype.Caption := Trim(SG_Grid.Cells[12,sg_Grid.Row]);
      GA8871R.QRLabelPosrk.Caption := Trim(SG_Grid.Cells[13,sg_Grid.Row]);

      GA8871R.QRLabelID.Caption := Trim(SG_Grid.Cells[1,sg_Grid.Row]);
      GA8871R.QRLabelRSN.Caption := Trim(SG_Grid.Cells[10,sg_Grid.Row]);
      GA8871R.QRLabelRem.Caption := Trim(SG_Grid.Cells[8,sg_Grid.Row]);
      GA8871R.QRLabelCLS.Caption := '위와 같이 휴가 ( ' + Trim(SG_Grid.Cells[10,sg_Grid.Row]) + ' )를 신청하오니 허락하여 주시기 바랍니다.';
      GA8871R.QRLabelDate.Caption := FormatDateTime('yyyy"년"  m"월"  d"일"', Now);

      if Trim(SG_Grid.Cells[6,sg_Grid.Row]) = '' then
         GA8871R.QRLabelDTE_CNT.Caption := '접수번호 : ' + gb_ACPTNO
      else
         GA8871R.QRLabelDTE_CNT.Caption := '접수번호 : ' + Trim(SG_Grid.Cells[6,sg_Grid.Row]);
      if (Sender as TBitBtn).Tag = 7 then
      begin
         Screen.Cursor := crDefault; //모래시계끝
         GA8871R.QuickRep1.Preview;
         GA8871R.Close;
      end
      else if (Sender as TBitBtn).Tag = 8 then
      begin
         GA8871R.QuickRep1.Print;
         GA8871R.Close;
      end;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA5110S.DBGrid2DrawColumnCell(Sender: TObject;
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

procedure TGA5110S.BitBtn2Click(Sender: TObject);
var
   sID, sDate: string;
begin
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

procedure TGA5110S.DBGrid2CellClick(Column: TColumn);
begin
   Keybd_Event(17, 0, 0, 0);
end;

procedure TGA5110S.DBGrid2Exit(Sender: TObject);
begin
   Keybd_Event(17, 0, KeyEventf_Keyup, 0);
end;

procedure TGA5110S.dbeb_NMChange(Sender: TObject);
begin
   Clear_Compo_Box;
end;

procedure TGA5110S.dbeb_NMKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   sString: string;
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

         CListBox1.Clear;

         GA1001S := TGA1001S.Create(Application);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT  A.ID,	A.NM,	A.SSN,A.JOBTYPE_CD,	A.POSRK_CD,	A.DEPT_CD,A.RET_DTE FROM GAINSAMT A   '
            + #13 + ' WHERE (A.ID = ''' + Trim(dbeb_NM.Text) + ''' '
            + #13 + '    OR  A.NM = ''' + Trim(dbeb_NM.Text) + ''') ';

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
            dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            //dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            lbl_dept.Caption := GA1001S.CDSetnm.FieldByName('DEPT_CD').AsString;
            dbed_DEPT.Text := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
            GA1001S.Free;
         end
            //동명이인이 있을 경우 화면을 띄운다
         else if GA1001S.ShowModal = mrOk then
         begin
            dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            //dbeb_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            lbl_dept.Caption := GA1001S.CDSetnm.FieldByName('DEPT_CD').AsString;
            dbed_DEPT.Text := GA1001S.CDSetnm.FieldByName('DEPT_CD').AsString + '/' + GA1001S.CDSetnm.FieldByName('DEPT_NAME').AsString;
            GA1001S.Free;
         end
         else
            exit;

         CListBox1.Clear;
         Set_SG_Grid_Data;

         case MessageDlg('추가 작업을 진행하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes: bbt_inputClick(bbt_input);
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5110S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Memo1.Visible = False then
         Memo1.Visible := True
      else
         Memo1.Visible := False;
   end;
end;

function TGA5110S.Insert_GAWRKSDT(ID,
   SDTE,
   DTE,
   CLS_CD: string): Integer;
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
         //Memo1.Text := Sql.Text;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         Result := -1;
      end;
   end;
end;

function TGA5110S.Delete_GAWRKSDT(Date_String, ID: string): Integer;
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

function TGA5110S.Delete_GAWRKSAT(Date_String, ID: string): Integer;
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

function TGA5110S.Return_Value_ACPTNO(Year_String: string): string;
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

procedure TGA5110S.SG_Grid_Clear_String;
var
   nCol, nRow: Integer;
begin
   SG_Grid.Clear;
   with SG_Grid do
   begin
      SG_Grid.Cells[ 1, 0] := '개인번호';
      SG_Grid.Cells[ 2, 0] := '성    명';
      SG_Grid.Cells[ 3, 0] := '근태시작일';
      SG_Grid.Cells[ 4, 0] := '근태종료일';
      SG_Grid.Cells[ 5, 0] := '근태일수';
      SG_Grid.Cells[ 6, 0] := '접수번호';
      SG_Grid.Cells[ 7, 0] := '경조발생일자';
      SG_Grid.Cells[ 8, 0] := '적        요';
      SG_Grid.Cells[ 9, 0] := '부서명';
      SG_Grid.Cells[10, 0] := '근태구분';
      SG_Grid.Cells[11, 0] := '근 태 사 유';
      SG_Grid.Cells[12, 0] := '직  종';
      SG_Grid.Cells[13, 0] := '직  급';
   end;
   for nCol := 1 to SG_Grid.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(SG_Grid, nCol);
   end;
   SG_Grid.ColWidths[14] := 0;
end;

procedure TGA5110S.Set_SG_Grid_Data;
var
   nRow, nCol: Integer;
begin

   CDDataSet2_OpenProcedure(Trim(dbed_ID.Text),
                            Trim(lbl_dept.Caption),
                            DateToStr2(DTP4.Date),
                            DateToStr2(DTP5.Date));

   nRow := 1;
   with SG_Grid do
   begin
      with CDSet2 do
      begin
         First;
         while not Eof do
         begin
            Cells[0, nRow] := '';
            Cells[1, nRow] := FieldByName('ID').AsString;
            Cells[2, nRow] := FieldByName('NM').AsString;
            Cells[3, nRow] := FieldByName('SDTE').AsString;
            Cells[4, nRow] := FieldByName('EDTE').AsString;
            Cells[5, nRow] := FormatFloat('####', StrToFloat(FieldByName('DTE_CNT').AsString));
            Cells[6, nRow] := FieldByName('ACPTNO').AsString;
            Cells[7, nRow] := FieldByName('OCC_DTE').AsString;
            Cells[8, nRow] := FieldByName('REM').AsString;
            Cells[9, nRow] := FieldByName('Lu_DEPT_CD').AsString;
            Cells[10, nRow] := FieldByName('Lu_CLS_CD').AsString;
            Cells[11, nRow] := FieldByName('Lu_RSN_CD').AsString;
            Cells[12, nRow] := FieldByName('Lu_JOBTYPE_CD').AsString;
            Cells[13, nRow] := FieldByName('Lu_POSRK_CD').AsString;
            Cells[14, nRow] := FieldByName('YN').AsString;
            Cells[15, nRow] := FieldByName('CLS_CD').AsString;
            Cells[16, nRow] := FieldByName('RSN_CD').AsString;
            Cells[17, nRow] := FieldByName('DEPT_CD').AsString;
            Inc(nRow);
            RowCount := nRow;
            Next;
         end;
         if RecordCount <= 0 then
         begin
            SG_Grid.FixedRows := 1;
            SG_Grid.RowCount := 5;
         end;
      end;
   end;
   for nCol := 1 to SG_Grid.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(SG_Grid, nCol);
   end;
   SG_Grid.ColWidths[14] := 0;
   SG_Grid.ColWidths[15] := 0;
   SG_Grid.ColWidths[16] := 0;
   SG_Grid.ColWidths[17] := 0;
end;

procedure TGA5110S.sg_GridGetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if ACol = 8 then
      HAlign := taLeftJustify
   else
      HAlign := taCenter;
end;

procedure TGA5110S.ComboBox_Setting;
begin

   with ExecQuery do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  CCD , CODNAME FROM CCCODEST ');
      Sql.Add('  WHERE CODEGUBN = ''003'' ');
      Sql.Add('  AND YN <> ''N''   ');
      Sql.Add('  ORDER BY CCD, CODNAME  ');
      Open;

      cb_Clscd.ComboItems.Clear;
      First;
      while not Eof do
      begin
         with cb_Clscd.ComboItems.Add do
         begin
            Strings.Add(FieldByName('CODNAME').AsString);
            Strings.Add(FieldByName('CCD').AsString);
         end;
         Next;
      end;
   end;
end;

procedure TGA5110S.cb_Remcd_Combo_Setting(CD: string);
begin
   with ExecQuery do
   begin
      Sql.Clear;
      Sql.Add('  SELECT RSN_CD, RSN_NM, KYUNGJO_NM, MONY  FROM GAVACCDT  ');
      if Trim(CD) <> '' then
         Sql.Add('  WHERE CLS_CD = ' + '''' + Trim(CD) + ''' ');
      Sql.Add('  ORDER BY RSN_CD   ');
      Open;
      cb_Remcd.ComboItems.Clear;
      First;
      while not Eof do
      begin
         with cb_Remcd.ComboItems.Add do
         begin
            Strings.Add(FieldByName('RSN_NM').AsString);
            Strings.Add(FieldByName('RSN_CD').AsString);
            Strings.Add(FieldByName('KYUNGJO_NM').AsString);
            Strings.Add(FieldByName('MONY').AsString);
         end;
         Next;
      end;
   end;
   //cb_Remcd.Columns.Items[2].Width := 0;
   //cb_Remcd.Columns.Items[3].Width := 0;
end;

procedure TGA5110S.cb_ClscdChange(Sender: TObject);
begin
   if Trim(cb_Clscd.ColumnItems[cb_Clscd.ItemIndex, 1]) <> '' then
   begin
      cb_Remcd_Combo_Setting(Trim(cb_Clscd.ColumnItems[cb_Clscd.ItemIndex, 1]));
   end;
end;

procedure TGA5110S.sg_GridGetCellColor(Sender: TObject; ARow,
   ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 then
   begin
      if ACol > 0 then
      begin
         if Trim(SG_Grid.Cells[14, ARow]) = 'Y' then
         begin
            ABrush.Color := clMoneyGreen;
            AFont.Color := clRed;
         end
         else if Trim(SG_Grid.Cells[14, ARow]) = '' then
         begin
            ABrush.Color := clWhite;
            AFont.Color := clBlack;
         end
         else if Trim(SG_Grid.Cells[14, ARow]) = 'N' then
         begin
            ABrush.Color := $00B3FDFA;
            AFont.Color := clBlack;
         end;
      end;
   end;
end;

procedure TGA5110S.sg_GridDblClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(sg_Grid.Cells[1,sg_Grid.Row]) = '' then    exit;

   try
      Screen.Cursor := crSqlWait;

      CListBox1.Clear;

      cb_Clscd.ItemIndex := cb_Clscd.ComboItems.IndexInColumnOf(1, Trim(SG_Grid.Cells[15, ARow]));
      cb_Remcd_Combo_Setting(Trim(cb_Clscd.ColumnItems[cb_Clscd.ItemIndex, 1]));
      cb_Remcd.ItemIndex := cb_Remcd.ComboItems.IndexInColumnOf(1, Trim(SG_Grid.Cells[16, ARow]));
      dbed_SDTE.Date := StrToDate2(Trim(SG_Grid.Cells[3, ARow]));
      dbed_EDTE.Date := StrToDate2(Trim(SG_Grid.Cells[4, ARow]));
      if Trim(SG_Grid.Cells[7, ARow]) <> '' then
         Occ_Date.Text := Trim(SG_Grid.Cells[7, ARow])
      else
         Occ_Date.Text := '';
         
      dbed_REM.Text := Trim(SG_Grid.Cells[8, ARow]);
      Edt_Dte_Cnt.Text := Trim(SG_Grid.Cells[5, ARow]);
      lbl_dept.Caption := Trim(SG_Grid.Cells[17, ARow]);
      
      bbt_inserDateClick(nil);
      if Trim(SG_Grid.Cells[14, SG_Grid.Row]) = 'Y' then
        pl_Input.Enabled := False
      else
        pl_Input.Enabled := True;
      
   finally
      Screen.Cursor := crDefault;
      dbeb_NM.SelectAll;
      dbeb_NM.SetFocus;
   end;
end;

procedure TGA5110S.Clear_Compo_Box;
begin
   CListBox1.Clear;
   lbl_dept.Caption := '';
   SG_Grid_Clear_String;
   dbed_ID.Text := '';
   dbed_DEPT.Text := '';
   dbed_INTEL.Text := '';
   Edt_Dte_Cnt.Text := '';
   dbed_REM.Text := '';
   cb_Clscd.ItemIndex := -1;
   cb_Remcd.ItemIndex := -1;
   Occ_Date.Text := '';
   dbed_SDTE.Date := Now;
   dbed_EDTE.Date := Now;
end;

function TGA5110S.Insert_GAWRKSAT(ID,
   SDTE,
   EDTE,
   CLS_CD,
   RSN_CD,
   REM,
   ACPTNO,
   OCC_DTE : String;
   DTE_CNT,
   MONY: Integer): Integer;
var
   JOBTYPE_CD, POSRK_CD, DEPT_CD,COST_UNT_CD: string;
begin
   try
      Result := 0;
      with ExecQuery do
      begin
         Sql.Clear;
         Sql.Add('SELECT ID,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD FROM GAINSAMT_VIEW WHERE ID = ' +  QuotedStr(ID) + ' ');
         Open;
         JOBTYPE_CD  := Fields[1].AsString;
         POSRK_CD    := Fields[2].AsString;
         DEPT_CD     := Fields[3].AsString;
         COST_UNT_CD := Fields[4].AsString;

         Sql.Clear;
         Sql.Add(' INSERT INTO  GAWRKSAT (');
         Sql.Add('  ID           , ');
         Sql.Add('  SDTE         , ');
         Sql.Add('  EDTE         , ');
         Sql.Add('  CLS_CD       , ');
         Sql.Add('  RSN_CD       , ');
         Sql.Add('  REM          , ');
         Sql.Add('  DTE_CNT      , ');
         Sql.Add('  ACPTNO       , ');
         Sql.Add('  OCC_DTE      , ');
         Sql.Add('  MONY         , ');
         Sql.Add('  JOBTYPE_CD   , ');
         Sql.Add('  POSRK_CD     , ');
         Sql.Add('  DEPT_CD      , ');
         Sql.Add('  EDIT_DTE     , ');
         Sql.Add('  EDIT_ID      , ');
         Sql.Add('  COST_UNT_CD  ) VALUES (');
         Sql.Add('  ' + '''' + Trim(ID) + '''  , ');
         Sql.Add('  ' + '''' + Trim(SDTE) + '''  , ');
         Sql.Add('  ' + '''' + Trim(EDTE) + '''  , ');
         Sql.Add('  ' + '''' + Trim(CLS_CD) + '''  , ');
         Sql.Add('  ' + '''' + Trim(RSN_CD) + '''  , ');
         Sql.Add('  ' + '''' + Trim(REM) + '''  , ');
         Sql.Add('  ' + IntToStr(DTE_CNT) + '    , ');
         Sql.Add('  ' + '''' + Trim(ACPTNO) + '''  , ');
         Sql.Add('  ' + '''' + Trim(OCC_DTE) + '''  , ');
         Sql.Add('  ' + IntToStr(MONY) + '    , ');
         Sql.Add('  ' + '''' + Trim(JOBTYPE_CD) + '''  , ');
         Sql.Add('  ' + '''' + Trim(POSRK_CD) + '''  , ');
         Sql.Add('  ' + '''' + Trim(DEPT_CD) + '''  , ');
         Sql.Add('  CONVERT(CHAR(8),GETDATE(),112)      , ');
         Sql.Add('  ' + '''' + Trim(s_UserID) + '''  , ');
         Sql.Add('  ' + '''' + Trim(COST_UNT_CD) + '''  ) ');
         //memo1.Text := Sql.Text;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         Result := -1;
      end;
   end;
end;

procedure TGA5110S.bbt_ClearClick(Sender: TObject);
begin
   dbeb_NM.Text := '';
   lbl_dept.Caption := '';
   Clear_Compo_Box;
   if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;
   dbed_SDTE.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   dbed_EDTE.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP4.Date      := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP5.Date      := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GADMCOS.CDSet_Sysdate.Active := False;
end;

procedure TGA5110S.cb_RemcdClick(Sender: TObject);
begin

   if (Length(Trim(cb_Clscd.Text)) = 0) or (Trim(cb_Clscd.Text) = '') then
   begin
      ShowMessage('근태구분을 선택하세요 !');
      Exit;
   end;

   if Trim(cb_Clscd.ColumnItems[cb_Clscd.ItemIndex, 1]) = '02' then
   begin
      ShowMessage('청가기간은 ' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex, 2]) + '이고 ' + #13 +
         '경조비는 ' + InsertComma(Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex, 3])) + '입니다 !');
   end;
end;

procedure TGA5110S.N1Click(Sender: TObject);
begin
     if CDSet2.Active = False then Exit;
     ReportSend2GW(GW_CLS_REFRESH_DOC, CDSet2, 'GAWRKSAT', True, CDSet2.RecNo);
end;

procedure TGA5110S.N2Click(Sender: TObject);
begin
   if CDSet2.Active = False then Exit;
   ReportSend2GW(GW_CLS_REFRESH_DOC2, CDSet2, 'GAWRKSAT', True, CDSet2.RecNo);
end;

procedure TGA5110S.N1111Click(Sender: TObject);
begin
   if CDSet2.Active = False then Exit;
   ReportSend2GW(GW_CLS_REFRESH_DOC, CDSet2, 'GAWRKSAT', TRUE, CDSet2.RecNo);
   ReportSend2GW(GW_CLS_REFRESH_DOC2, CDSet2, 'GAWRKSAT', TRUE, CDSet2.RecNo);
end;

procedure TGA5110S.BitBtn3Click(Sender: TObject);
var
   sString, Htt_String: string;
   i: Integer;
begin
   if Trim(lbl_dept.Caption) = '' then Exit; 
   if Trim(Occ_Date.Text) = '' then
   begin
      N2.Enabled := False;
      N1111.Enabled := False;
   end
   else
   begin
      N2.Enabled := True;
      N1111.Enabled := True;
   end;
   PopupMenu1.Popup(GA5110S.Left + BitBtn3.Left + 10, GA5110S.Top + Panel2.Top + BitBtn3.Top + 90);
end;

end.

