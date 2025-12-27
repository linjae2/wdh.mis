//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7303S- 월말불용처분감가상각충당명세 )
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7303T;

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
   ComCtrls,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   Db,
   ADODB,
   DBCtrls;

type
   TGC7303S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      DBGrid1 : TDBGrid;
      BitBtn1 : TBitBtn;
      BitBtn3 : TBitBtn;
      Label1 : TLabel;
      Combx_Acct_T : TComboBox;
      Label2 : TLabel;
      Combx_Acct_F : TComboBox;
      Label3 : TLabel;
      DS1 : TDataSource;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      CheckBox1 : TCheckBox;
      Panel3 : TPanel;
      Label6 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      Panel4 : TPanel;
      Label4 : TLabel;
      dtp_f : TDateTimePicker;
      Label5 : TLabel;
      dtp_t : TDateTimePicker;
      Label7 : TLabel;
      CDSET1 : TADOQuery;
      CDSET1canowdprc : TFloatField;
      CDSET1caprofit : TFloatField;
      CDSET1A_MGTNO : TStringField;
      CDSET1A_SEQNO : TIntegerField;
      CDSET1A_MODEL_NM : TStringField;
      CDSET1A_DEAL_DTE : TStringField;
      CDSET1A_DEAL_MONY : TFloatField;
      CDSET1A_ACQ_PRC : TFloatField;
      CDSET1C_PRE_DPRC_SUM : TFloatField;
      CDSET1A_DEAL_CTNT_CD : TStringField;
      CDSET1D_CODNAME : TStringField;
      CDSET1B_ACCT_CD : TStringField;
      CDSET1E_ACCT_NM : TStringField;
      CDSET1DSUM : TFloatField;
      CDSET1pchk : TStringField;
      ed_dept : TEdit;
      DBLCBoxCUFA : TDBLookupComboBox;
      bbtnDateSelector : TBitBtn;
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn3Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure Combx_Acct_FClick(Sender : TObject);
      procedure CheckBox1Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
      procedure pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);
   public
      { Public declarations }
   end;

var
   GC7303S : TGC7303S;

implementation
uses
   GC7DMT,
   GC7303T1,
   mUtils,
   GCCommon
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7303S.pc_Cdset_pro(Cdset : TADOQuery; st_gb : Integer = 1);
var
   st_IDte_F, st_IDte_T : string;
begin

   if CheckBox1.Checked = True then
   begin
      st_IDte_F := ed_year.Text + '0101';
      st_IDte_T := ed_year.Text + '1231';
   end else
   begin
      st_IDte_F := Copy(FormatDateTime('yyyymmdd', dtp_f.Date), 1, 6) + '01';
      st_IDte_T := Copy(FormatDateTime('yyyymmdd', dtp_t.Date), 1, 6) + '31';
   end;
   with Cdset do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                 ');
      Sql.Add('        A.MGTNO        A_MGTNO,       ');
      Sql.Add('        A.SEQNO        A_SEQNO,       ');
      Sql.Add('        A.MODEL_NM     A_MODEL_NM,    ');
      Sql.Add('        A.DEAL_DTE     A_DEAL_DTE,    ');
      Sql.Add('        A.DEAL_MONY    A_DEAL_MONY,   ');
      Sql.Add('        A.ACQ_PRC      A_ACQ_PRC,     ');
      Sql.Add('        C.PRE_DPRC_SUM C_PRE_DPRC_SUM,');
      Sql.Add('        A.DEAL_CTNT_CD A_DEAL_CTNT_CD,');
      Sql.Add('        D.CODNAME      D_CODNAME,     ');
      Sql.Add('        B.ACCT_CD      B_ACCT_CD,     ');
      Sql.Add('        E.ACCT_NM      E_ACCT_NM,     ');
      Sql.Add('        C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +      ');
      Sql.Add('        C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12 DSUM,  ');
      Sql.Add('        CASE sign(A.DEAL_MONY - (A.ACQ_PRC - (C.PRE_DPRC_SUM + C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 +    ');
      Sql.Add('                                 C.DPRC05 + C.DPRC06 + C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + ');
      Sql.Add('                                 C.DPRC12))) WHEN 1 THEN ''처분이익'' ELSE ''처분손실'' END pchk              ');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, CCCODEST D, GCCACCTT E                                            ');
      Sql.Add('  WHERE                                                                                                       ');
      Sql.Add('        A.MGTNO = B.MGTNO                                                                                     ');
      Sql.Add('    AND A.MGTNO = C.MGTNO                                                                                     ');
      Sql.Add('    AND A.SEQNO = C.SEQNO                                                                                     ');
      Sql.Add('    AND A.DEAL_CTNT_CD *= D.CCD                                                                               ');
      Sql.Add('    AND B.ACCT_CD      *= E.ACCT_CD                                                                           ');
      Sql.Add('    AND D.CODEGUBN     = ''113''                                                                              ');
      Sql.Add('    AND C.FIS_YR       = ''' + Copy(FormatDateTime('yyyymmdd', dtp_f.Date), 1, 4) + '''');
      Sql.Add('    AND A.DEAL_DTE BETWEEN ''' + st_IDte_F + ''' AND ''' + st_IDte_T + '''    ');
      if (Length(Combx_Acct_f.Text) > 0) and (Length(Combx_Acct_t.Text) > 0) then
         Sql.Add('    AND B.ACCT_CD BETWEEN ''' + Combx_Acct_f.Text + ''' AND ''' + Combx_Acct_t.Text + '''   ');
      if Length(ed_dept.text) > 0 then
         Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + ed_dept.text + ''') ');
      if st_gb = 1 then
         //       Sql.Add(' AND B.ACCT_CD NOT IN (''13311'',  ''1352'', ''2312'',  ''2210'', ''2313'') ')
         Sql.Add(' AND B.ACCT_CD NOT IN (''11325'',  ''11341'', ''12442'',  ''12310'', ''12443'') ')
      else
         //       Sql.Add(' AND B.ACCT_CD NOT IN (''13311'',  ''1352'', ''2312'',  ''2210'', ''2313'') ');
         Sql.Add(' AND B.ACCT_CD NOT IN (''11325'',  ''11341'', ''12442'',  ''12310'', ''12443'') ');
      if st_gb = 1 then
         Sql.Add(' ORDER BY B.ACCT_CD, pchk, A.DEAL_DTE, A.MGTNO, A.SEQNO    ')
      else
         Sql.Add(' ORDER BY B.ACCT_CD, pchk, A.DEAL_DTE, A.MGTNO, A.SEQNO    ');
      LogWrite(TraceValue, 'TGC7303S', 'pc_Cdset_pro' + CRLF + SQLDebug(Cdset));
      Open;
   end;
   Cdset.Active := True;
   if Cdset.RecordCount = 0 then
   begin
      MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
   end;

end;

procedure TGC7303S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   ed_dept.Text := gUserDept;
end;

procedure TGC7303S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7303S.BitBtn3Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7303S.BitBtn1Click(Sender : TObject);
begin
   if copy(FormatDateTime('yyyymmdd', dtp_f.Date), 1, 4) <> copy(FormatDateTime('yyyymmdd', dtp_t.Date), 1, 4) then
   begin
      MessageDlgTimer('처분년월 기간은 같은 년도 내에서만 가능합니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;
   pc_Cdset_pro(CDSet1);
   Screen.Cursor := crDefault;

end;

procedure TGC7303S.CDSET1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      //기말상각비
      FieldByName('Canowdprc').Value := FieldByName('C_PRE_DPRC_SUM').Asfloat
         + FieldByName('DSUM').Asfloat;

      //처분손익 = (처분금액 - 잔존가액(미상각비)
                    // 미상각비 = 취득금액 - 기말상각비
      FieldByName('Caprofit').Value := FieldByName('A_DEAL_MONY').Asfloat
         - (FieldByName('A_ACQ_PRC').Asfloat - FieldByName('Canowdprc').Asfloat);
   end;
end;

procedure TGC7303S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;

   Screen.Cursor := crHourGlass;
   GC7303S1 := TGC7303S1.Create(Application);
   pc_Cdset_pro(GC7303S1.CDSet1, 2);
   Screen.Cursor := crDefault;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7303S1.QuickRep1.Preview
   else
      GC7303S1.QuickRep1.Print;

   GC7303S1.Close;
end;

procedure TGC7303S.Combx_Acct_FClick(Sender : TObject);
begin
   if Combx_Acct_T.Text = '' then
      Combx_Acct_T.Text := Combx_Acct_F.Text;
end;

procedure TGC7303S.CheckBox1Click(Sender : TObject);
begin
   Panel3.Visible := (CheckBox1.Checked = True);
   Panel4.Visible := (CheckBox1.Checked = False);
end;

procedure TGC7303S.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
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

procedure TGC7303S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         DBLCBoxCUFA.KeyValue := ed_dept.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7303S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
      DBLCBoxCUFAClick(Sender);

end;

procedure TGC7303S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

end.
