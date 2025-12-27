//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7304S - 당해년도 불용처분감가상각명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7304T;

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
   ExtCtrls,
   Db,
   ShellAPI,
   ADODB,
   DBCtrls;

type
   TGC7304S = class(TForm)
      Panel1 : TPanel;
      Label1 : TLabel;
      Label2 : TLabel;
      Label3 : TLabel;
      Combx_Acct_T : TComboBox;
      Combx_Acct_F : TComboBox;
      Panel2 : TPanel;
      BitBtn3 : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label6 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      DS1 : TDataSource;
      BtnExcel : TBitBtn;
      CDSet1 : TADOQuery;
      CDSet1B_ACCT_CD : TStringField;
      CDSet1E_ACCT_NM : TStringField;
      CDSet1pchk : TStringField;
      CDSet1A_MGTNO : TStringField;
      CDSet1A_SEQNO : TIntegerField;
      CDSet1A_MODEL_NM : TStringField;
      CDSet1A_DEAL_DTE : TStringField;
      CDSet1A_DEAL_MONY : TFloatField;
      CDSet1A_ACQ_PRC : TFloatField;
      CDSet1C_PRE_DPRC_SUM : TFloatField;
      CDSet1DSUM : TFloatField;
      CDSet1canowdprc : TFloatField;
      CDSet1caprofit : TFloatField;
      CDSet1D_CODNAME : TStringField;
      CDSet1A_DEAL_CTNT_CD : TStringField;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_dept : TEdit;
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn3Click(Sender : TObject);
      procedure Combx_MgtDeptClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
   private
      TempStringLst : TStringList;
      { Private declarations }
   public

      { Public declarations }
   end;

var
   GC7304S : TGC7304S;

implementation
uses GC7DMT,
   mUtils,
   GC7304T1,
   GCCommon;
{$R *.DFM}

procedure TGC7304S.FormShow(Sender : TObject);
var
   lQuery : TADOQuery;
begin
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   (*
    lQuery := TADOQuery.Create(Application);
    lQuery.Connection := GC7DMS.ADOConnection1;
  with lQuery do begin
       Close;
       Sql.Clear;
       sql.add(' Select distinct A.COST_UNT COST_UNT,');
      sql.add(' 	              B.DEPT_NM DEPT_NM ');
      sql.add(' From GCFXMGDT A, CCDEPART B ');
       sql.add(' Where (VALID is null ) and ( A.COST_UNT = B.DEPT_CD )');
       Open;
       First;
       while not Eof do
       begin
         combx_MgtDept.Items.Add(FieldbyName('COST_UNT').AsString);
         Next;
       end;
       Close;
     end;
   *)
   ed_year.Text := syy;
   //  Combx_MgtDept.Text := gUserDept;
   //  Combx_MgtDeptClick(Sender);
end;

procedure TGC7304S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7304S.BitBtn3Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7304S.Combx_MgtDeptClick(Sender : TObject);
var
   lQuery : TADOQuery;
begin
   (*
      if combx_MgtDept.Text = ''  then exit;
      lQuery := TADOQuery.Create(Application);
      lQuery.Connection := GC7DMS.ADOConnection1;
   with lQuery do begin
         Close;
         Sql.Clear;
         sql.add(' Select DEPT_CD,DEPT_NM ');
         sql.add(' From CCDEPART ');
         sql.add(' Where DEPT_CD like :I_DEPTCD');
         Parameters.ParamByName('I_DEPTCD').Value := combx_MgtDept.Text+'%';
         Open;
         stx_MgtDeptNm.Caption := FieldByName('DEPT_NM').AsString;
      end;

     Combx_Acct_F.Clear;
     Combx_Acct_T.Clear;
      with lQuery do begin
         Close;
         Sql.Clear;
         sql.add(' Select A.COST_UNT	COST_UNT,');
         sql.add('        A.ACCT_CD	ACCT_CD,');
         sql.add('        B.ACCT_NM	ACCT_NM,');
         sql.add('        A.REGDTE	REGDTE,');
         sql.add('        A.VALID		VALID,');
         sql.add('        A.REG_USR	REG_USR,');
         sql.add('        A.ENDU_YR	ENDU_YR ');
         sql.add(' from GCFXMGDT A, GCCACCTT B ');
         sql.add(' Where A.ACCT_CD = B.ACCT_CD');
         sql.add('   And A.VALID is Null or A.VALID = ''Y''');
         sql.add('   And A.COST_UNT Like :iCOST_UNT');
         sql.add('   And A.ACCT_CD  Like :iACCT_CD');
         sql.add('  order by A.ACCT_CD ');
         Parameters.ParamByName('iCOST_UNT').Value := combx_MgtDept.text+'%';
         Parameters.ParamByName('iACCT_CD').Value  := '%';
         Open;
         First;
         while not Eof do begin
            combx_acct_f.Items.Add(FieldbyName('ACCT_CD').AsString);
            combx_acct_t.Items.Add(FieldbyName('ACCT_CD').AsString);
            Next;
         end;
      end;
     *)
end;

procedure TGC7304S.Bbt_PreviewClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      sql.add(' Select A.MGTNO     A_MGTNO,');
      sql.add('        A.SEQNO     A_SEQNO,');
      sql.add('        A.MODEL_NM  A_MODEL_NM,');
      sql.add('        A.DEAL_DTE  A_DEAL_DTE,');
      sql.add('        A.DEAL_MONY A_DEAL_MONY,');
      sql.add('        A.ACQ_PRC   A_ACQ_PRC,');
      sql.add('        C.PRE_DPRC_SUM C_PRE_DPRC_SUM,');
      sql.add('        A.DEAL_CTNT_CD A_DEAL_CTNT_CD,');
      sql.add('        D.CODNAME   D_CODNAME,');
      sql.add('        B.ACCT_CD   B_ACCT_CD,');
      sql.add('        E.ACCT_NM   E_ACCT_NM,');
      sql.add('        DSUM = (C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11+C.DPRC12),');
      sql.add('        PCHK = (Case When Sign(A.DEAL_MONY- ');
      sql.add('                          (C.PRE_DPRC_SUM+C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11+C.DPRC12)) = 1');
      sql.add('                  Then ''처분이익'' Else ''처분손실'' end) ');
      sql.add(' From GCFXASDT A, GCFXASTT B, GCFADYDT C , CCCODEST D , GCCACCTT E ');
      sql.add(' Where A.MGTNO = B.MGTNO ');
      sql.add('   And A.MGTNO = C.MGTNO ');
      sql.add('   And A.SEQNO = C.SEQNO ');
      sql.add('   And D.CODEGUBN  = ''113''  ');
      sql.add('   And A.DEAL_CTNT_CD *= D.CCD ');
      sql.add('   And B.ACCT_CD      *= E.ACCT_CD');
      sql.add('   And C.FIS_YR       =  ''' + ed_year.Text + ''' ');
      sql.add('   And A.DEAL_DTE Between ''' + ed_year.Text + ''' +  ''0101''  and ''' + ed_year.Text + ''' + ''1231''  ');

      if (Length(Combx_Acct_f.Text) > 0) and (Length(Combx_Acct_t.Text) > 0) then
         sql.add('   And B.ACCT_CD Between ''' + Combx_Acct_f.Text + ''' and ''' + Combx_Acct_t.Text + ''' ');

      sql.add('   And B.ACCT_CD In ( select ACCT_CD From GCFXMGDT Where COST_UNT = ''' + ed_dept.Text + ''' )');
      sql.add(' ORDER BY B_ACCT_CD,PCHK,A_DEAL_DTE,A_MGTNO,A_SEQNO ');
      Open;
   end;
   if TBitBtn(Sender).Name = 'BtnExcel' then
   begin
      AddTitle(CDSet1);
      PutData(CDSet1, '당해년도 불용처분감가상각명세');
      Screen.Cursor := crDefault;
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar('당해년도 불용처분감가상각명세' + '.xls'), '', '', SW_SHOW);
      Exit;
   end;

   GC7304S1 := TGC7304S1.Create(Application);
   CDSet1.Filtered := False;
   CDSet1.Filter := 'B_ACCT_CD <> ''12310'' AND B_ACCT_CD <> ''12442'' AND B_ACCT_CD <> ''12443'' AND B_ACCT_CD <> ''11341'' AND B_ACCT_CD <> ''11325''';
   CDSet1.Filtered := True;
   GC7304S1.CDSet1.Clone(CDSet1);                 //2004-08-23
   Screen.Cursor := crDefault;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7304S1.QuickRep1.Preview
   else
      GC7304S1.QuickRep1.Print;

   GC7304S1.Close;
end;

procedure TGC7304S.CDSET1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      //기말상각비
      FieldByName('Canowdprc').Value := FieldByName('C_PRE_DPRC_SUM').AsFloat
         + FieldByName('DSUM').AsFloat;

      //처분손익 = (처분금액 - 잔존가액(미상각비)
                    // 미상각비 = 취득금액 - 기말상각비
      FieldByName('Caprofit').Value := FieldByName('A_DEAL_MONY').AsFloat
         - (FieldByName('A_ACQ_PRC').AsFloat - FieldByName('Canowdprc').AsFloat);
   end;
end;

procedure TGC7304S.DBLCBoxCUFAClick(Sender : TObject);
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

procedure TGC7304S.ed_deptKeyPress(Sender : TObject; var Key : Char);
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

end.
