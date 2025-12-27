//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7302S-고정자산 부서별 감소 현황 )
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7302T;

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
   DBCtrls,
   ADODB;

type
   TGC7302S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      DBGrid1 : TDBGrid;
      BitBtn1 : TBitBtn;
      BitBtn2 : TBitBtn;
      BitBtn3 : TBitBtn;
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
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_dept : TEdit;
      CDSET1 : TADOQuery;
      CDSET1B_ASSET_OPER_DEPT : TStringField;
      CDSET1B_INS_MGTNO : TStringField;
      CDSET1C_DEPT_NM : TStringField;
      CDSET1A_MGTNO : TStringField;
      CDSET1A_SEQNO : TStringField;
      CDSET1A_MODEL_NM : TStringField;
      CDSET1A_SZ : TStringField;
      CDSET1B_ENDUYR : TStringField;
      CDSET1B_ACCT_CD : TStringField;
      CDSET1E_ACCT_NM : TStringField;
      CDSET1A_ASSET_ACQ_CD : TStringField;
      CDSET1A_ACQ_DTE : TStringField;
      CDSET1A_ACQ_PRC : TFloatField;
      CDSET1A_DEAL_DTE : TStringField;
      CDSET1A_DEAL_MONY : TFloatField;
      CDSET1A_DEAL_CTNT_CD : TStringField;
      CDSET1D_CODNAME : TStringField;
      CDSET1B_ASSET_FRCT_CD : TStringField;
      CDSET1Ca_asset_oper_dept : TStringField;
      CDSET1Ca_dept_nm : TStringField;
      bbtnDateSelector : TBitBtn;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn3Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure Combx_Acct_FClick(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBoxCUFAClick(Sender : TObject);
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
   GC7302S : TGC7302S;

implementation
uses
   GC7DMT,
   GC7302T1,
   mUtils,
   GCCommon;

{$R *.DFM}

//------------------------------------------------------------------------------

procedure TGC7302S.pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);
begin
   with Cdset do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT                      ');
      Sql.Add('        B.ASSET_OPER_DEPT B_ASSET_OPER_DEPT,  ');
      Sql.Add('        B.INS_MGTNO       B_INS_MGTNO,        ');
      Sql.Add('        C.DEPT_NM         C_DEPT_NM,          ');
      Sql.Add('        A.MGTNO           A_MGTNO,            ');
      Sql.Add('        CONVERT(VARCHAR(10), A.SEQNO)           A_SEQNO,            ');
      Sql.Add('        A.MODEL_NM        A_MODEL_NM,         ');
      Sql.Add('        A.SZ              A_SZ,               ');
      Sql.Add('        CONVERT(VARCHAR(10), B.ENDUYR)          B_ENDUYR,           ');
      Sql.Add('        B.ACCT_CD         B_ACCT_CD,          ');
      Sql.Add('        E.ACCT_NM         E_ACCT_NM,          ');
      Sql.Add('        A.ASSET_ACQ_CD    A_ASSET_ACQ_CD,     ');
      Sql.Add('        A.ACQ_DTE         A_ACQ_DTE,          ');
      Sql.Add('        A.ACQ_PRC         A_ACQ_PRC,          ');
      Sql.Add('        A.DEAL_DTE        A_DEAL_DTE,         ');
      Sql.Add('        A.DEAL_MONY       A_DEAL_MONY,        ');
      Sql.Add('        A.DEAL_CTNT_CD    A_DEAL_CTNT_CD,     ');
      Sql.Add('        D.CODNAME         D_CODNAME,          ');
      Sql.Add('        B.ASSET_FRCT_CD   B_ASSET_FRCT_CD     ');
      Sql.Add('  FROM  GCFXASDT A, GCFXASTT B, CCDEPART C, CCCODEST D, GCCACCTT E');
      Sql.Add(' WHERE A.MGTNO           = B.MGTNO                                ');
      Sql.Add('   AND B.ASSET_OPER_DEPT *= C.DEPT_CD                             ');
      Sql.Add('   AND A.DEAL_CTNT_CD    *= D.CCD                                 ');
      Sql.Add('   AND B.ACCT_CD         *= E.ACCT_CD                             ');
      Sql.Add('   AND D.CODEGUBN        = ''113''                            ');
      Sql.Add('   AND A.DEAL_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', dtp_f.Date) + '''');
      Sql.Add('                      AND ''' + FormatDateTime('yyyymmdd', dtp_t.Date) + '''');
      if (Length(Combx_Acct_f.Text) > 0) and (Length(Combx_Acct_t.Text) > 0) then
      begin
         Sql.Add('   AND B.ACCT_CD BETWEEN ''' + Combx_Acct_f.Text + '''           ');
         Sql.Add('                     AND ''' + Combx_Acct_t.Text + '''           ');
      end;
      Sql.Add('   AND B.ACCT_CD IN (SELECT ACCT_CD                               ');
      Sql.Add(' 	  	    FROM GCFXMGDT                                      ');
      Sql.Add(' 	  	    WHERE COST_UNT = ''' + ed_dept.Text + ''' )        ');

      if st_gb = 1 then
         Sql.Add(' ORDER BY B.ASSET_OPER_DEPT,A.DEAL_DTE,A.MGTNO,A.SEQNO    ')
      else
         Sql.Add(' ORDER BY B.ACCT_CD, B.ASSET_OPER_DEPT,A.ACQ_DTE,A.MGTNO,A.SEQNO    ');
      Open;
   end;
   Cdset.Active := True;
   if Cdset.RecordCount = 0 then
   begin
      MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
   end;

end;

procedure TGC7302S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7302S.BitBtn3Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7302S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   ed_dept.Text := gUserDept;
   DBLCBoxCUFAClick(Sender);

end;

procedure TGC7302S.BitBtn1Click(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   pc_Cdset_pro(CDSet1);
   Screen.Cursor := crDefault;
end;

procedure TGC7302S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;

   Screen.Cursor := crHourGlass;
   GC7302S1 := TGC7302S1.Create(Application);
   pc_Cdset_pro(GC7302S1.CDSet1, 2);
   Screen.Cursor := crDefault;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7302S1.QuickRep1.Preview
   else
      GC7302S1.QuickRep1.Print;

   GC7302S1.Close;
end;

procedure TGC7302S.Combx_Acct_FClick(Sender : TObject);
begin
   if Combx_Acct_T.Text = '' then
      Combx_Acct_T.Text := Combx_Acct_F.Text;
end;

procedure TGC7302S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin

   if Key = Vk_Return then
      DBLCBoxCUFAClick(Sender);

end;

procedure TGC7302S.DBLCBoxCUFAClick(Sender : TObject);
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

procedure TGC7302S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_deptExit(sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7302S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCUFA.KeyValue := ed_dept.Text;
end;

procedure TGC7302S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

end.
