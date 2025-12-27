//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7301S-고정자산 부서별 증가 현황)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7301T;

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
   Db,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   ComCtrls,
   DBGridEH,
   ADODB,
   DBCtrls;

type
   TGC7301S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      DBGrid1 : TDBGrid;
      bbt_select : TBitBtn;
      BtnPrint : TBitBtn;
      bbt_close : TBitBtn;
      DS1 : TDataSource;
      Label1 : TLabel;
      Label2 : TLabel;
      Combx_Acct_F : TComboBox;
      Label3 : TLabel;
      Combx_Acct_T : TComboBox;
      Label4 : TLabel;
      dtp_f : TDateTimePicker;
      Label5 : TLabel;
      dtp_t : TDateTimePicker;
      Bbt_Preview : TBitBtn;
      CDSET1 : TADOQuery;
      CDSET1B_ASSET_OPER_DEPT : TStringField;
      CDSET1A_MGTNO : TStringField;
      CDSET1A_MODEL_NM : TStringField;
      CDSET1A_SZ : TStringField;
      CDSET1B_ENDUYR : TStringField;
      CDSET1A_ACQ_DTE : TStringField;
      CDSET1A_ACQ_PRC : TFloatField;
      CDSET1A_VENDOR_CD : TStringField;
      CDSET1B_ASSET_FRCT_CD : TStringField;
      CDSET1C_VENDOR_NM : TStringField;
      CDSET1D_DEPT_NM : TStringField;
      CDSET1B_ACCT_CD : TStringField;
      CDSET1A_SEQNO : TIntegerField;
      ed_dept : TEdit;
      DBLCBoxCUFA : TDBLookupComboBox;
      bbtnDateSelector : TBitBtn;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure bbt_closeClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure bbt_selectClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure Combx_Acct_FClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure ed_deptExit(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
      procedure pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);
   public
      { Public declarations }
   end;

var
   GC7301S : TGC7301S;

implementation

uses
   GC7DMT,
   GC7301T1,
   mUtils,
   GCCommon;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7301S.pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);
begin
   with Cdset do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                     ');
      Sql.Add('        B.ASSET_OPER_DEPT   B_ASSET_OPER_DEPT,  ');
      Sql.Add('        D.DEPT_NM           D_DEPT_NM,          ');
      Sql.Add('        A.MGTNO  + (CASE WHEN A.CAPITALNO > 0 THEN ''-''+ CONVERT(VARCHAR,A.CAPITALNO) ELSE '''' END)     A_MGTNO,  ');
      Sql.Add('        A.SEQNO             A_SEQNO,            ');
      Sql.Add('        A.MODEL_NM          A_MODEL_NM,         ');
      Sql.Add('        A.SZ                A_SZ,               ');
      Sql.Add('        B.ACCT_CD           B_ACCT_CD,          ');
      Sql.Add('        CONVERT(VARCHAR(4), B.ENDUYR)            B_ENDUYR,           ');
      Sql.Add('        A.ACQ_DTE           A_ACQ_DTE,          ');
      Sql.Add('        A.ACQ_PRC           A_ACQ_PRC,          ');
      Sql.Add('        A.VENDOR_CD         A_VENDOR_CD,        ');
      Sql.Add('        B.ASSET_FRCT_CD     B_ASSET_FRCT_CD,    ');
      Sql.Add('        C.VENDOR_NM         C_VENDOR_NM');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GEVNDIFT C, CCDEPART D    ');
      Sql.Add('  WHERE A.MGTNO           = B.MGTNO                       ');
      Sql.Add('    AND B.ASSET_OPER_DEPT *= D.DEPT_CD                    ');
      Sql.Add('    AND A.VENDOR_CD       *= C.VENDOR_CD                  ');
      Sql.Add('    AND A.ACQ_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', dtp_f.Date) + '''');
      Sql.Add('                      AND ''' + FormatDateTime('yyyymmdd', dtp_t.Date) + '''');
      if (Length(Combx_Acct_f.Text) > 0) and (Length(Combx_Acct_t.Text) > 0) then
         Sql.Add('   AND B.ACCT_CD BETWEEN ''' + Combx_Acct_f.Text + ''' AND ''' + Combx_Acct_t.Text + '''  ');
      Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD                      ');
      Sql.Add('   	  	               FROM GCFXMGDT                  ');
      Sql.Add('   	                  WHERE COST_UNT = ''' + ed_dept.Text + ''')          ');

      if st_gb = 1 then
         Sql.Add(' ORDER BY B.ASSET_OPER_DEPT,A.DEAL_DTE,A.MGTNO,A.SEQNO    ')
      else
         Sql.Add(' ORDER BY B.ACCT_CD, B.ASSET_OPER_DEPT,A.MGTNO,A.SEQNO    ');

      //         Sql.Add(' ORDER BY B.ACCT_CD, B.ASSET_OPER_DEPT,A.ACQ_DTE,A.MGTNO,A.SEQNO    ');

      SQLWriter(CDSet1);

      Open;
   end;
   Cdset.Active := True;
   if Cdset.RecordCount = 0 then
   begin
      MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
   end;

end;

procedure TGC7301S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7301S.bbt_closeClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7301S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   ed_dept.Text := gUserDept;
end;

procedure TGC7301S.bbt_selectClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   pc_Cdset_pro(CDSET1);

   Screen.Cursor := crDefault;
end;

procedure TGC7301S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;

   GC7301S1 := TGC7301S1.Create(Application);

   pc_Cdset_pro(GC7301S1.CDSet1, 2);

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7301S1.QuickRep1.Preview
   else
      GC7301S1.QuickRep1.Print;

   GC7301S1.Close;

end;

procedure TGC7301S.Combx_Acct_FClick(Sender : TObject);
begin
   if Combx_Acct_T.Text = '' then
      Combx_Acct_T.Text := Combx_Acct_F.Text;
end;

procedure TGC7301S.DBLCBoxCUFAClick(Sender : TObject);
begin
   //  if ed_dept.Text = '' then exit;
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
   //  MessageDlgTimer(INTTOSTR(LENGTH(ED_DEPT.Text)));
   GC7DMS.pc_CDSET_ACC_pro(ed_dept.Text);         //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      Combx_Acct_F.Clear;
      Combx_Acct_T.Clear;
      while not EOF do
      begin
         Combx_Acct_F.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Combx_Acct_T.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;

end;

procedure TGC7301S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin

   if Key = Vk_Return then
      DBLCBoxCUFAClick(Sender);

end;

procedure TGC7301S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_deptExit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7301S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCUFA.KeyValue := ed_dept.Text;
end;

procedure TGC7301S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

end.
