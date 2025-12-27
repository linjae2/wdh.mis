//--------------------------------------------------------------------------------//
//  Form Id     : GE8302S0
//  Description : 공통 코드관리 약품 대장 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8302T0;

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
   SHellAPI;

type
   TGE8302S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn9: TBitBtn;
      bbt_Print: TBitBtn;
      Bbt_Preview: TBitBtn;
      RadioGroup1: TRadioGroup;
      Label1: TLabel;
      DBText1: TDBText;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      pn_MgtDept: TPanel;
      Label2: TLabel;
      Combx_MgtDept: TComboBox;
      stx_MgtDeptNm: TStaticText;
      combx_AcctCd: TComboBox;
      combx_AcctCd_D: TComboBox;
      Bbt_Excel2: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure Combx_MgtDeptClick(Sender: TObject);
      procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure combx_AcctCdClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8302S0: TGE8302S0;

implementation

uses GE8302B0,
   DBT1,
   GEfunc;

{$R *.DFM}

procedure TGE8302S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_Eqal.Close;
   DM1.CDSet_OnlyMgtDept.Close;
   Action := caFree;
   GE8302S0 := nil;
end;

procedure TGE8302S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE8302S0.Bbt_PreviewClick(Sender: TObject);
var
   sXLS: string;
begin
   GE8302R0 := TGE8302R0.Create(Application);
   with GE8302R0 do
   begin
      with CDSet_Drug do
      begin
         with SQL do
         begin
            Close;
            Clear;
            Add('	 select distinct                     ');
            Add(' 	A.ASSET_CLS      A_ASSET_CLS  ,         ');
            Add('		A.MTR_CD         A_MTR_CD     ,        ');
            Add('		A.MTR_SUBCD      A_MTR_SUBCD  ,       ');
            Add('		A.ACCT_CD     	 A_ACCT_CD    ,       ');
            Add('		D.ACCT_NM     	 D_ACCT_NM    ,       ');
            Add('		A.FRM_CLS     	 A_FRM_CLS    ,       ');
            Add('		F.CODNAME     	 F_CODNAME    ,       ');
            Add('		A.VENDOR_CD   	 A_VENDOR_CD    ,     ');
            Add('		C.VENDOR_NM   	 C_VENDOR_NM    ,     ');
            Add('		A.MAKER_CD    	 A_MAKER_CD     ,     ');
            Add('		E.MAKER_NM    	 E_MAKER_NM     ,     ');
            Add('		A.MTR_NM_KOR  	 A_MTR_NM_KOR   ,     ');
            Add('		A.MTR_NM_ENG2 	 A_MTR_NM_ENG2  ,     ');
            Add('		A.SZ	        	 A_SZ	          ,      ');
            Add('		A.UNT	        	 A_UNT	        ,        ');
            Add('		A.LST_PRC      	 A_LST_PRC      ,      ');
            Add('		A.POSI_CD      	 A_POSI_CD      ,      ');
            Add('		convert(float, ''0'')        B_INS_PRC     	       ');
            Add('   from					    							   ');
            //          Add('  	GEMTCDIT A, AASUGAMT B, GEVNDIFT C, GCCACCTT D,  GEMANCOT E, CCCODEST F  ');
            Add('  	GEMTCDIT A, GEVNDIFT C, GCCACCTT D,  GEMANCOT E, CCCODEST F  ');
            Add('  Where --A.FEECD = B.FCD			         ');
            Add('    A.BUY_REQ_YN   = ''Y''        ');
            Add('    And A.VENDOR_CD = C.VENDOR_CD	   ');
            Add('    And A.ACCT_CD = D.ACCT_CD		     ');
            Add('    And A.MAKER_CD *= E.MAKER_CD		   ');
            Add('    And A.FRM_CLS = F.CCD			       ');
            Add('    AND F.CODEGUBN = ''158''			     ');
            Add('    And A.MGT_DEPT  = ''' + Combx_MgtDept.Text + '''		       ');
            Add('    And A.ACCT_CD  between isnull(rtrim( :I_ACCT_CD_F ), A.ACCT_CD) and isnull( rtrim( :I_ACCT_CD_T ), A.ACCT_CD ) ');
            //          ADOQuery1.Parameters.ParamByName('I_MGT_DEPT').value := Combx_MgtDept.Text;
            CDSet_Drug.Parameters.ParamByName('I_ACCT_CD_F').value := combx_AcctCd.Text;
            CDSet_Drug.Parameters.ParamByName('I_ACCT_CD_T').value := combx_AcctCd_D.Text;
            // 출력순서 정하기 order by
            case RadioGroup1.ItemIndex of
               0:
                  begin
                     Add(' order by A.ACCT_CD, A.MTR_NM_ENG2, A.FRM_CLS ');
                     QRGroup2.Expression := 'CDSet_Drug.ACCT_CD';
                     QRGroup1.Enabled := False;
                     QRGroup1.Expression := '';
                     QRGroup2.ForceNewPage := True;
                  end;
               1: Add(' order by A.ACCT_CD, A.FRM_CLS, A.MTR_NM_ENG2 ');
               2: Add(' order by A.ACCT_CD, A.MAKER_CD, A.MTR_NM_ENG2 ');
               3: Add(' order by A.MAKER_CD, A.ACCT_CD, A.MTR_NM_ENG2 ');
               4: Add(' order by A.ACCT_CD, A.LST_PRC, A.MTR_NM_ENG2 ');
               5: Add(' order by A.ACCT_CD, A.VENDOR_CD, A.MTR_NM_ENG2 ');
               6: Add(' order by A.VENDOR_CD, A.ACCT_CD, A.MTR_NM_ENG2 ');
               7: Add(' order by A.ACCT_CD, A.POSI_CD, A.MTR_NM_ENG2  ');
               8: Add(' order by A.ACCT_CD, A.MTR_NM_ENG2  ');
            end;
         end;
         CDSet_Drug.Open;
      end;

   end;

   {

       case RadioGroup1.ItemIndex of
        0 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_MTR_NM_ENG2;A_FRM_CLS';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
        1 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_FRM_CLS;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
        2 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_MAKER_CD;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
        3 : begin
              CDSet_Drug.IndexFieldNames := 'A_MAKER_CD;A_ACCT_CD;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := True;
              QRGroup1.Expression := 'CDSet_Drug.A_MAKER_CD';
              QRDBText1.DataField := 'A_MAKER_CD';
              QRDBText16.DataField := 'E_MAKER_NM';
              QRGroup1.ForceNewPage := True;
              QRGroup2.ForceNewPage := False;
              QRLabel4.Caption := '<<제조 회사>>';
            end;
        4 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_LST_PRC;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
        5 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_VENDOR_CD;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
        6 : begin
              CDSet_Drug.IndexFieldNames := 'A_VENDOR_CD;A_ACCT_CD;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := True;
              QRGroup1.Expression := 'CDSet_Drug.A_VENDOR_CD';
              QRDBText1.DataField := 'A_VENDOR_CD';
              QRDBText16.DataField := 'C_VENDOR_NM';
              QRGroup1.ForceNewPage := True;
              QRGroup2.ForceNewPage := False;
              QRLabel4.Caption := '<<거 래 처>>';
            end;
        7 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_POSI_CD;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
        8 : begin
              CDSet_Drug.IndexFieldNames := 'A_ACCT_CD;A_MTR_NM_ENG2';
              QRGroup2.Expression := 'CDSet_Drug.A_ACCT_CD';
              QRGroup1.Enabled := False;
              QRGroup1.Expression := '';
              QRGroup2.ForceNewPage := True;
            end;
      end;

      }

   if TBitBtn(Sender).Name = 'Bbt_Excel2' then
   begin                                          { 엑셀저장버튼클릭시... }
      AddTitle(GE8302R0.CDSet_Drug);

      sXLS := '약품대장 출력';

      PutData(GE8302R0.CDSet_Drug, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
   end
   else
      if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
      GE8302R0.QuickRep1.PreviewModal
   else
      GE8302R0.QuickRep1.Print;

   GE8302R0.Close;
end;

procedure TGE8302S0.Combx_MgtDeptClick(Sender: TObject);
begin

   if Combx_MgtDept.Text = '' then
      exit;
   with DM1 do
   begin
      CDSet_Eqal.Close;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
      CDSet_Eqal.Open;
      stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

   combx_AcctCd.Items.Clear;
   combx_AcctCd_D.Items.Clear;

   // 관리부서에 따른 계정과목을 조회한다.
   with DM1, CDSet_ACCT_CD do
   begin
      CDSet_ACCT_CD.Close;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := Combx_MgtDept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := ''; //2005-02-14
      CDSet_ACCT_CD.Open;
      if RecordCount <= 0 then
         exit;
      First;
      while not EOF do
      begin
         combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
         combx_AcctCd_D.Items.Add(FieldByName('ACCT_CD').AsString);
         Next;
      end;
   end;

end;

procedure TGE8302S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_MgtDeptClick(Combx_MgtDept);

end;

procedure TGE8302S0.FormCreate(Sender: TObject);
begin
   // 관리부서 코드  from  관리부서별 계정과목
   with DM1.CDSet_OnlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
         Next;
      end;
   end;

end;

procedure TGE8302S0.combx_AcctCdClick(Sender: TObject);
begin
   combx_AcctCd_D.Text := combx_AcctCd.Text;
end;

end.
