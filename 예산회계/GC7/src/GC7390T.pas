//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7390S - 내용년수통계)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7390T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   DBGridEH,
   StdCtrls,
   DBCtrls,
   ExtCtrls,
   Buttons,
   Db,
   Variants,
   DBGrids,
   ComCtrls,
   ADODB;

type
   TGC7390S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label3 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      Label5 : TLabel;
      cbo_acct_f : TComboBox;
      BitBtnSel : TBitBtn;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      DBGrid1 : TDBGrid;
      Label7 : TLabel;
      Edit3 : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      Label2 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      ed_mon : TEdit;
      UpDown1 : TUpDown;
      Label4 : TLabel;
      ed_frct_f : TEdit;
      Label6 : TLabel;
      ed_frct_t : TEdit;
      CDSET1 : TADOQuery;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1lu_frct_nm : TStringField;
      CDSET1lu_aseet_oper_nm : TStringField;
      CDSET1CA_SUM : TFloatField;
      CDSET1OVER1 : TFloatField;
      CDSET1NOT_OVER : TFloatField;
      CDSET_FRCT : TADOQuery;
      CDSET_FRCTCODEGUBN : TStringField;
      CDSET_FRCTCCD : TStringField;
      CDSET_FRCTCODNAME : TStringField;
      DSSET1 : TDataSource;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Edit3KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7390S : TGC7390S;

implementation
uses mUtils,
   GC7DMT;

{$R *.DFM}

procedure TGC7390S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7390S.FormShow(Sender : TObject);
begin

   GC7DMS.pc_CDSet_comm('119', CDSET_FRCT, DSSET1); // 자산분류
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드

   ed_year.Text := syy;
   ed_mon.Text := smm;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);

end;

procedure TGC7390S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7390S.BitBtnSelClick(Sender : TObject);
var
   st_iacq_dt : string;
begin
   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   st_iacq_dt := ed_year.Text + FormatFloat('00', StrToInt(ed_mon.Text)) + '31';
   with CDSET1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT                                           ');
      Sql.Add('     B.ASSET_OPER_DEPT    ASSET_OPER_DEPT,        ');
      Sql.Add('     B.ASSET_FRCT_CD      ASSET_FRCT_CD,          ');
      Sql.Add('     CONVERT(NUMERIC(10), SUM(CASE SIGN(DATEDIFF(DD, CONVERT(DATE, CONVERT(VARCHAR(08), DATEADD(YY, B.ENDUYR, CONVERT(DATETIME, A.ACQ_DTE)), 112)),');
      Sql.Add('                                CONVERT(DATE, CONVERT(VARCHAR(08), GETDATE(), 112)))) WHEN  1 THEN 1 ELSE 0 END)) OVER1,       ');
      Sql.Add('     CONVERT(NUMERIC(10), SUM(CASE SIGN(DATEDIFF(DD, CONVERT(DATE, CONVERT(VARCHAR(08), DATEADD(YY, B.ENDUYR, CONVERT(DATETIME, A.ACQ_DTE)), 112)),');
      Sql.Add('                                CONVERT(DATE, CONVERT(VARCHAR(08), GETDATE(), 112)))) WHEN  1 THEN 0 ELSE 1 END)) NOT_OVER     ');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B    ');
      Sql.Add('  WHERE                           ');
      Sql.Add('        A.MGTNO = B.MGTNO         ');
      Sql.Add('    AND A.SEQNO = 1               ');
      Sql.Add('    AND A.ACQ_DTE <= ''' + st_iacq_dt + ''' ');
      Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_iacq_dt + ''') ');
      if (Length(ed_frct_f.Text) > 0) and (Length(ed_frct_t.Text) > 0) then
         Sql.Add('    AND B.ASSET_FRCT_CD BETWEEN ''' + ed_frct_f.Text + ''' AND ''' + ed_frct_t.Text + '''');
      if Length(edit3.Text) > 0 then
         Sql.Add('    AND B.ASSET_OPER_DEPT = ''' + edit3.Text + ''' ');
      if Length(cbo_acct_f.Text) > 0 then
         Sql.Add('    AND B.ACCT_CD = ''' + cbo_acct_f.Text + '''');
      //    if VarToStr(DBLCBoxCUFA.KeyValue)
      Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT                                                                           ');
      Sql.Add('                      WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''')                                                                         ');
      Sql.Add('    GROUP BY B.ASSET_OPER_DEPT, B.ASSET_FRCT_CD                                                                              ');
      //    MEMO1.Text := SQL.Text;
      Open;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7390S.CDSET1CalcFields(DataSet : TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('Ca_SUM').Value :=
         FieldByName('OVER1').Value + FieldByName('NOT_OVER').Value;
   end;
end;

procedure TGC7390S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7390S := nil;
end;

procedure TGC7390S.Edit3KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit3 then
      begin
         DBLCBoxCU.KeyValue := Edit3.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7390S.DBLCBoxCUClick(Sender : TObject);
begin
   Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7390S.DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edit3.Text := '';
   end;
end;

end.
