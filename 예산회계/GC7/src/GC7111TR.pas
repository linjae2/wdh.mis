unit GC7111TR;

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
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   Grids,
   DBGrids,
   DBCtrls,
   ADODB;

type
   TGC7111SR = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      BitBtn1 : TBitBtn;
      ed_dept : TEdit;
      BitBtn2 : TBitBtn;
      BitBtn3 : TBitBtn;
      lbl_detail : TLabel;
      Label1 : TLabel;
      DS1 : TDataSource;
      ed_mgtdept : TEdit;
      Label2 : TLabel;
      st_deptnm : TStaticText;
      DBLCBoxCUFA : TDBLookupComboBox;
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1QTY : TStringField;
      CDSet1ACQ_PRC : TBCDField;
      CDSet1DEAL_MONY : TBCDField;
      CDSet1PRE_DPRC_SUM : TBCDField;
      CDSet1DPRC01 : TBCDField;
      CDSet1DPRC02 : TBCDField;
      CDSet1DPRC03 : TBCDField;
      CDSet1DPRC04 : TBCDField;
      CDSet1DPRC05 : TBCDField;
      CDSet1DPRC06 : TBCDField;
      CDSet1DPRC07 : TBCDField;
      CDSet1DPRC08 : TBCDField;
      CDSet1DPRC09 : TBCDField;
      CDSet1DPRC10 : TBCDField;
      CDSet1DPRC11 : TBCDField;
      CDSet1DPRC12 : TBCDField;
      CDSet1REMAIN : TIntegerField;
      CDSet1SSUM : TIntegerField;
      CDSet1BENEFIT : TIntegerField;
      CDSet1COST_UNT : TStringField;
      CDSet1DEPT_NM : TStringField;
      CDSet1ca_ssum : TFloatField;
      CDSet1ca_remain : TFloatField;
      DBGrid1 : TDBGrid;
      Memo1 : TMemo;
      CDSet1DEAL_REQ_DTE : TStringField;
      CDSet1REASON : TStringField;
      CDSet1DEAL_DTE : TStringField;
      CDSet1DEAL_SLPNO : TStringField;
      CDSet1JUNK_NO : TStringField;
      bbt_GWApprove : TBitBtn;
      CDSet1ACCT_NM : TStringField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn1Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure ed_mgtdeptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_mgtdeptExit(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormDestroy(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      FFList, FTList, FMList : TStringList;       // 결재라인용, 합의라인용
      FJunkNo : string;
   end;

var
   GC7111SR : TGC7111SR;

implementation

uses GC7110TO,
   GC7110T2,
   GC7DMT,
   GC8099T,
   GWFuncs,
   GC7110T3;                                      //, GCCMNDMT;

{$R *.DFM}

procedure TGC7111SR.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7111SR.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7111SR.FormShow(Sender : TObject);
begin
   // 관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;

   ed_dept.Text := GC7110SO.ed_dept.Text;         // 운영부서
   st_deptnm.Caption := GC7110SO.DBLCBoxCU.Text;  // 운영부서

   BitBtn2.Click;
end;

procedure TGC7111SR.BitBtn2Click(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      SQL.Clear;
      SQL.Add('  SELECT A.MGTNO                           MGTNO,                                  ');
      SQL.Add('  	COUNT(A.SEQNO)                          SEQNO,                                  ');
      SQL.Add('  	MAX(AC.ACCT_CD)                          ACCT_CD,                                ');
      SQL.Add('  	MAX(AC.ACCT_NM)                          ACCT_NM,                                ');
      SQL.Add('  	MAX(A.DEAL_RQ_DTE)                      DEAL_REQ_DTE, ');
      SQL.Add('  	MAX(A.DEAL_DTE)                        DEAL_DTE,  ');
      SQL.Add('  	MAX(A.DEAL_SLPNO)                      DEAL_SLPNO,   ');
      SQL.Add('   MAX(R.JUNK_NO)                         JUNK_NO, ');
      SQL.Add('  	MAX(R.REASON)                           REASON,     ');
      SQL.Add('  	MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM,             ');
      SQL.Add('   MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)        SZ,             ');
      SQL.Add('   MAX(CASE A.SEQNO WHEN 1 THEN A.UNT      ELSE '' '' END)        UNT,            ');
      SQL.Add('   MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)   ACQ_DTE,             ');
      SQL.Add('  	MAX(''1'')              QTY,                                                   ');
      SQL.Add('  	SUM(A.ACQ_PRC)          ACQ_PRC,                                               ');
      SQL.Add('   SUM(A.DEAL_MONY)        DEAL_MONY,                                             ');
      SQL.Add('   SUM(C.PRE_DPRC_SUM)     PRE_DPRC_SUM,                                          ');
      SQL.Add(' 	SUM(C.DPRC01)           DPRC01,                                                ');
      SQL.Add(' 	SUM(C.DPRC02)           DPRC02,                                                ');
      SQL.Add(' 	SUM(C.DPRC03)           DPRC03,                                                ');
      SQL.Add(' 	SUM(C.DPRC04)           DPRC04,                                                ');
      SQL.Add(' 	SUM(C.DPRC05)           DPRC05,                                                ');
      SQL.Add(' 	SUM(C.DPRC06)           DPRC06,                                                ');
      SQL.Add(' 	SUM(C.DPRC07)           DPRC07,                                                ');
      SQL.Add(' 	SUM(C.DPRC08)           DPRC08,                                                ');
      SQL.Add(' 	SUM(C.DPRC09)           DPRC09,                                                ');
      SQL.Add(' 	SUM(C.DPRC10)           DPRC10,                                                ');
      SQL.Add(' 	SUM(C.DPRC11)           DPRC11,                                                ');
      SQL.Add(' 	SUM(C.DPRC12)           DPRC12,                                                ');
      SQL.Add(' 	MAX(0)                  REMAIN,                                                ');
      SQL.Add(' 	MAX(0)                  SSUM,                                                  ');
      SQL.Add(' 	MAX(0)                  BENEFIT,                                               ');
      SQL.Add(' 	MAX(D.COST_UNT)         COST_UNT,                                              ');
      SQL.Add(' 	MAX(E.DEPT_NM)          DEPT_NM                                                ');
      //  SQL.Add('   (SELECT REASON FROM GCJUNKRT WHERE JUNK_NO =                                   ');
      //  SQL.Add('                             ''' + GC7110SO.cboJunkNo.Text + ''') AS REASON       ');
      SQL.Add('   FROM GCFXASDT A, GCJUNKRT R, GCFADYDT C,                                                   ');
      SQL.Add('         (SELECT P.MGTNO	AS MGTNO, P.SEQNO AS SEQNO, R.COST_UNT AS COST_UNT       ');
      SQL.Add('            FROM GCFXASDT P, GCFXASTT Q, GCFXMGDT R                               ');
      SQL.Add('           WHERE P.MGTNO = Q.MGTNO                                                ');
      SQL.Add('             AND P.DEAL_YN1 = ''Y''                                               ');
      SQL.Add('             AND P.DEAL_YN2 = ''N''                                               ');
      SQL.Add('             AND P.JUNK_NO  = ''' + FJunkNo + '''                ');
      SQL.Add('             AND Q.ASSET_OPER_DEPT = ''' + ed_dept.Text + '''                     ');
      SQL.Add('             AND Q.ACCT_CD = R.ACCT_CD                                            ');
      SQL.Add('             AND Q.ACCT_CD IN (SELECT  ACCT_CD                                    ');
      SQL.Add('                                FROM GCFXMGDT                                     ');
      if (Length(Trim(ed_mgtdept.Text)) > 0) then
         SQL.Add(' 	      WHERE COST_UNT = ''' + ed_mgtdept.Text + ''')')
      else
         SQL.Add('  )');
      SQL.Add('                              ) D,                                                ');
      SQL.Add('        CCDEPART E, GCCACCTT AC                                                   ');
      SQL.Add(' WHERE	                                                                          ');
      SQL.Add('        A.ACCT_CD = AC.ACCT_CD                                                   ');
      SQL.Add('   AND  A.MGTNO *= C.MGTNO                                                        ');
      SQL.Add('   AND  A.SEQNO *= C.SEQNO                                                        ');
      SQL.Add('   AND  A.MGTNO = D.MGTNO                                                         ');
      SQL.Add('   AND  A.JUNK_NO *= R.JUNK_NO             ');
      SQL.Add('   AND  D.COST_UNT *= E.DEPT_CD                                                   ');
      SQL.Add('   AND  C.FIS_YR = ''' + GC7110SO.st_fisyr.Text + '''                            ');
      SQL.Add('  GROUP BY A.MGTNO                                                                ');
      //  SQL.Add(' ORDER BY D.COST_UNT, A.MGTNO                                                     ');
      SQL.Add(' ORDER BY A.MGTNO                                                                 ');

      if memo1.Visible then
         memo1.Lines.Add(SQL.Text);

      Open;
   end;
   //  CDSet1.Active := False;
   //  EP1.SelectRPC.Params.ParamByName('I_DEAL_YN2').Value        := 'N';
   //  EP1.SelectRPC.Params.ParamByName('I_ASSET_OPER_DEPT').Value := ed_dept.Text;
   //  EP1.SelectRPC.Params.ParamByName('I_COST_UNT').Value        := ed_mgtdept.Text;
   //  EP1.SelectRPC.Params.ParamByName('I_FIS_YR').Value          := sFIS_YR;
   //  CDSet1.Active := True;
   //  CDSet1.IndexFieldNames := 'COST_UNT;MGTNO';

   if CDSet1.RecordCount <> 0 then
   begin
      CDSet1.First;
      while not cdset1.Eof do
      begin
         CDSet1.Edit;
         CDSet1.FieldByName('REMAIN').Value := CDSet1.FieldByName('ca_remain').Value;
         CDSet1.FieldByName('SSUM').Value := CDSet1.FieldByName('ca_ssum').Value;
         CDSet1.Next;
      end;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7111SR.Bbt_PreviewClick(Sender : TObject);
var
   i : integer;
begin
   if CDSet1.Active = False then
      Exit;

   if CDSet1.RecordCount = 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Exit;
   end;

   FFList := TStringList.Create;
   FTList := TStringList.Create;
   FMList := TStringList.Create;

   try

      if Sender <> bbt_GWApprove then
      begin
         // 걸재라인을 세팅한다.
         GC8099S := TGC8099S.Create(Self);
         try
            GC8099S.lbl_title1.Caption := '신 청 부 서';
            GC8099S.pl_approve2.Visible := false;
            GC8099S.pl_approve3.Visible := false;

            GC8099S.ShowModal;
         finally
            GC8099S.Free;
         end;
      end;

      GC7110S2 := TGC7110S2.Create(Application);
      GC7110S2.CDSet1.Clone(CDSet1);
      //  GC7110S2.QRMemo1.Lines.Text := GC7110SO.memReason.Text;
      if Sender = Bbt_Preview then
         GC7110S2.QuickRep1.Preview
      else
         if Sender = Bbt_Print then
         GC7110S2.QuickRep1.Print
      else
         if Sender = bbt_GWApprove then
      begin
         if not CDSet1.Active or (CDSet1.RecordCount = 0) then
         begin
            MessageDlgTimer('그룹웨어 결재를 요청할 자료가 없습니다.');
            Exit;
         end;

         // 연동문서 구분문자, 데이터셋, 테이블명, 전체레코드에 gw_step update문장 생성
         GWFuncs.ReportSend2GW_2('THROW', CDSet1, 'GCFXASDT', True);
         Exit;
      end;

      GC7110S2.Close;

   finally
      FFList.Free;
      FTList.Free;
      FMList.Free;
   end;
end;

procedure TGC7111SR.BitBtn3Click(Sender : TObject);
begin
   if CDSet1.RecordCount <> 0 then
      CDSet1.Delete;
end;

procedure TGC7111SR.CDSet1CalcFields(DataSet : TDataSet);
var
   i, a : integer;
   acqprc, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
begin
   with DataSet do
   begin
      a := StrToInt(GC7110SO.st_fismn.Text);
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      bsum := FieldByName('PRE_DPRC_SUM').AsFloat;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //현재 월까지 값 누적
      for i := 1 to a do
      begin
         bsum := bsum + arrValue[i];
      end;
      FieldByName('ca_ssum').Value := bsum;
      FieldByName('ca_remain').Value := acqprc - bsum;
   end;
end;

procedure TGC7111SR.ed_mgtdeptKeyPress(Sender : TObject; var Key : Char);
begin

   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_mgtdept then
      begin
         ed_mgtDeptExit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7111SR.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_mgtdept.Text := DBLCBoxCUFA.KeyValue;
   BitBtn2Click(nil);
end;

procedure TGC7111SR.ed_mgtdeptExit(Sender : TObject);
begin
   DBLCBoxCUFA.KeyValue := ed_mgtdept.Text;
end;

procedure TGC7111SR.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = Vk_Back) or (Key = Vk_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCUFA then
         ed_mgtdept.Text := '';
   end;
end;

procedure TGC7111SR.FormDestroy(Sender : TObject);
begin
   GC7111SR := nil;
end;

end.
