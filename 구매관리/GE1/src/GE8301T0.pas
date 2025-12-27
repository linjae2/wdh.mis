//--------------------------------------------------------------------------------//
//  Form Id     : GE8301S0
//  Description : 공통 코드관리 물품  대장 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 24
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8301T0;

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
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   Provider,
   ShellAPI;

type
   TGE8301S0 = class(TForm)
      Panel1: TPanel;
      BitBtn9: TBitBtn;
      bbt_Print: TBitBtn;
      Bbt_Preview: TBitBtn;
      Panel7: TPanel;
      Label13: TLabel;
      Label2: TLabel;
      RadioGroup1: TRadioGroup;
      Label1: TLabel;
      combx_MgtDept: TComboBox;
      stx_MgtDeptNm: TStaticText;
      combx_AcctCd_F: TComboBox;
      Label4: TLabel;
      Panel2: TPanel;
      Label8: TLabel;
      Edit1: TEdit;
      Edit2: TEdit;
      combx_AcctCd_T: TComboBox;
      Label3: TLabel;
      Bbt_Excel2: TBitBtn;
      Memo1: TMemo;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure CDSet_MtrCalcFields(DataSet: TDataSet);
      procedure BitBtn9Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure combx_MgtDeptClick(Sender: TObject);
      procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8301S0: TGE8301S0;

implementation

uses GE8301B0,
   DBT1,
   DBT9,
   GEFunc;

{$R *.DFM}

procedure TGE8301S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_ACCT_CD.Close;
   DM1.CDSet_onlyMgtDept.Close;

   Action := caFree;
   GE8301S0 := nil;
end;

procedure TGE8301S0.Bbt_PreviewClick(Sender: TObject);
var
   sXLS: string;
begin
   if (combx_AcctCd_F.TEXT <> '') and (combx_AcctCd_T.TEXT = '') then
   begin
      combx_AcctCd_T.TEXT := combx_AcctCd_F.TEXT;
   end;

   if (EDIT1.TEXT <> '') and (EDIT2.TEXT = '') then
   begin
      EDIT2.TEXT := EDIT1.TEXT;
   end;

   ShowWait(1);
   Application.ProcessMessages;

   GE8301R0 := TGE8301R0.Create(Application);
   with GE8301R0 do
   begin
      with ADOQuery1 do
      begin
         with SQL do
         begin
            Close;
            Clear;
            Add('select     	/* Y */         ');
            Add('A.ASSET_CLS	ASSET_CLS,     	/* Y */         ');
            Add('		 A.MTR_CD	MTR_CD,         /* Y */	');
            Add('    A.FEECD FEECD, ');                                         { DONE : 2009.5.6 수가코드 add (경리팀 조경화샘 요청) }
            Add('		 A.MTR_SUBCD	MTR_SUBCD,      /* Y */	');
            Add('		 A.MGT_DEPT	MGT_DEPT,		');
            Add('		 A.ACCT_CD	ACCT_CD,		');
            Add('		 A.MTR_FRCT_CLS	MTR_FRCT_CLS,		');
            Add('		 A.VENDOR_CD	VENDOR_CD,		');
            Add('		 D.VENDOR_NM	VENDOR_NM,		');
            Add('		 A.MAKER_CD	MAKER_CD,               ');
            Add('	         C.MAKER_NM	MAKER_NM,		');
            Add('		 A.MTR_NM_KOR	MTR_NM_KOR,		');
            Add('		 A.MTR_NM_ENG2	MTR_NM_ENG2,		');
            Add('		 A.SZ		SZ,        		');
            Add('		 A.UNT		UNT,       		');
            Add('		 A.CONV_QTY	CONV_QTY,  		');
            Add('		 A.LST_PRC	LST_PRC,   		');
            Add('		 A.EQUIP_MGTNO	EQUIP_MGTNO,            ');
            Add('		 A.POSI_CD	POSI_CD,   		');
            Add('		 A.AVG_USE	AVG_USE,   		');
            Add('		 B.PROT_STCK	PROT_STCK, 		');
            Add('		 B.SOME_STCK	SOME_STCK 		');
            Add('   from						');
            Add('   GEMTCDIT A, GEMDPSRT B, GEMANCOT C, GEVNDIFT D	');
            Add('   Where A.ASSET_CLS    = B.ASSET_CLS  		');
            Add('    And	A.MTR_CD       = B.MTR_CD               ');
            Add('    And A.MTR_SUBCD    = B.MTR_SUBCD		');
            Add('    AND C.MAKER_CD  =* A.MAKER_CD			');
            Add('    AND D.VENDOR_CD =* A.VENDOR_CD			');
            Add('    And A.BUY_REQ_YN   = ''Y''       		');
            Add('    And A.MGT_DEPT  = RTRIM(:I_MGT_DEPT) ');
            Add('    And A.MTR_CD between isnull(RTRIM(:MTR_CD_F), A.MTR_CD) and isnull(RTRIM(:MTR_CD_T), A.MTR_CD) ');
            Add('    And A.ACCT_CD between isnull(RTRIM(:ACCT_CD_F), A.ACCT_CD) and isnull(RTRIM(:ACCT_CD_T), A.ACCT_CD) ');
            ADOQuery1.Parameters.ParamByName('I_MGT_DEPT').value := combx_MgtDept.Text;
            ADOQuery1.Parameters.ParamByName('ACCT_CD_F').value := combx_AcctCd_F.TEXT;
            ADOQuery1.Parameters.ParamByName('ACCT_CD_T').value := combx_AcctCd_T.TEXT;
            ADOQuery1.Parameters.ParamByName('MTR_CD_F').value := EDIT1.TEXT;
            ADOQuery1.Parameters.ParamByName('MTR_CD_T').value := EDIT2.TEXT;
         end;
      end;

      case RadioGroup1.ItemIndex of
         0: ADOQuery1.SQL.Add(' order by MTR_CD');
         1: ADOQuery1.SQL.Add(' order by MTR_NM_KOR');
         2: ADOQuery1.SQL.Add(' order by MTR_NM_ENG2');
      end;
      Memo1.Text := ADOQuery1.SQL.Text;
      ADOQuery1.Open;
      //    showmessage(ADOQuery1.FieldByName('MTR_SUBCD').AsString);

      if (EDIT1.TEXT <> '') and (EDIT2.TEXT <> '') then
      begin
         ADOQuery1.Filtered := FALSE;
         ADOQuery1.filter := 'MTR_CD >= ''' + EDIT1.TEXT
            + ''' AND MTR_CD <= ''' + EDIT2.TEXT + '''';
         ADOQuery1.Filtered := true;
      end;

   end;

   HideWait;

   if TBitBtn(Sender).Name = 'Bbt_Excel2' then
   begin { 엑셀저장버튼클릭시... }
      AddTitle(GE8301R0.ADOQuery1);

      sXLS := '물품대장 출력';

      PutData(GE8301R0.ADOQuery1, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
   end
   else if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
      GE8301R0.QuickRep1.PreviewModal
   else
      GE8301R0.QuickRep1.Print;

   GE8301R0.Close;
end;

procedure TGE8301S0.CDSet_MtrCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('MtrCd').Value := FieldByName('A_ASSET_CLS').Value
         + FieldByName('A_MTR_CD').Value
         + FieldByName('A_MTR_SUBCD').Value;
   end;

end;

procedure TGE8301S0.BitBtn9Click(Sender: TObject);
begin
   release;
   GE8301S0 := nil;
end;

procedure TGE8301S0.FormCreate(Sender: TObject);
begin
   with DM1.CDSet_onlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
         Next;
      end;
   end;
end;

procedure TGE8301S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then
      exit;

   with DM9 do
   begin
      ADOQuery1.Close;
      ADOQuery1.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
      ADOQuery1.Open;
      stx_MgtDeptNm.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
   end;

   combx_AcctCd_f.Items.Clear;
   combx_AcctCd_t.Items.Clear;

   with DM1, CDSet_ACCT_CD do
   begin
      CDSet_ACCT_CD.Close;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := ''; //2005-02-14
      CDSet_ACCT_CD.Open;
      if RecordCount <= 0 then
         exit;
      First;
      while not EOF do
      begin
         combx_AcctCd_F.Items.Add(FieldByName('ACCT_CD').AsString);
         combx_AcctCd_T.Items.Add(FieldByName('ACCT_CD').AsString);
         Next;
      end;
   end;

   {   with DM9 do
      begin
        CDSet_Eqal.Active := False;
        EP_Eqal.SelectRPC.Params.ParamByName('DEPTCD').value := combx_MgtDept.Text;
        CDSet_Eqal.Active := True;
        stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
      end;

       combx_AcctCd_f.Items.Clear;
       combx_AcctCd_t.Items.Clear;

       with DM1, CDSet_ACCT_CD do
       begin
         Active := False;
         EP_ACCT_CD.SelectRPC.Params.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
         Active := True;
         if RecordCount <= 0 then exit;
         First;
         while not EOF do
         begin
           combx_AcctCd_F.Items.Add(FieldByName('A_ACCT_CD').AsString);
           combx_AcctCd_T.Items.Add(FieldByName('A_ACCT_CD').AsString);
           Next;
         end;
     end;
    }
end;

procedure TGE8301S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   //if Key = VK_RETURN then
   if key = VK_RETURN then
      combx_MgtDeptClick(Sender);
   {begin
     combx_AcctCd.Items.Clear;

     with DM1, CDSet_ACCT_CD do
     begin
       Active := False;
       EP_ACCT_CD.SelectRPC.Params.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
       Active := True;
       if RecordCount <= 0 then exit;
       First;
       while not EOF do
       begin
         combx_AcctCd.Items.Add(FieldByName('A_ACCT_CD').AsString);
         Next;
       end;
     end;
   end; }

end;

end.

