unit GE5606T0;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Buttons, ExtCtrls, ComCtrls, ShellAPI;

type
   TGE5606S0 = class(TForm)
      Bevel1: TBevel;
      Label4: TLabel;
      Label2: TLabel;
      Label1: TLabel;
      dtpDateF: TDateTimePicker;
      edtDept: TEdit;
      stxDeptNM: TStaticText;
      cboAcct: TComboBox;
      Memo1: TMemo;
      stxAcct: TStaticText;
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnPrint: TBitBtn;
      btnPreview: TBitBtn;
      dtpDateT: TDateTimePicker;
      Label3: TLabel;
      Bbt_Excel: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure edtDeptExit(Sender: TObject);
      procedure edtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure cboAcctChange(Sender: TObject);
      procedure btnCloseClick(Sender: TObject);
      procedure btnPreviewClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      sAdd, sData: string;
      TempStringLst: Tstringlist;

      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE5606S0: TGE5606S0;

implementation

uses DBT1, GEFunc, DBT0, DBT3, GE5606B0, GegValue;

{$R *.DFM}

procedure TGE5606S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE5606S0 := nil;

end;

procedure TGE5606S0.FormCreate(Sender: TObject);
begin
   dtpDateF.Date := Date;
   dtpDateT.Date := Date;

   edtDept.Text := s_DeptCD;
   stxDeptNM.Caption := s_DeptNM;
end;

procedure TGE5606S0.edtDeptExit(Sender: TObject);
begin
   stxDeptNM.Caption := GetDeptNm(edtDept.Text);
   Memo1.Lines.Clear;
   with DM3.CDAcctNM do
   begin
      Parameters.ParamByName('I_MGT_DEPT_CD').Value := gsPHM;
      Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
      Open;
      cboAcct.Clear;
      while not (EOF) do
      begin
         cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
         Memo1.Lines.Add(FieldByName('ACCT_NM').AsString);
         Next;
      end;
      Close;
   end;

end;

procedure TGE5606S0.edtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      stxDeptNM.Caption := GetDeptNm(edtDept.Text);
end;

procedure TGE5606S0.cboAcctChange(Sender: TObject);
begin
   if (cboAcct.Text <> '') then
   begin
      stxAcct.Caption := Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)];
   end
   else
   begin
      stxAcct.Caption := '';
   end;

end;

procedure TGE5606S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5606S0.btnPreviewClick(Sender: TObject);
var
   sXLS: string;
begin
   Application.ProcessMessages;
   GE5606R0 := TGE5606R0.Create(Application);
   with GE5606R0 do
   begin
      CDSet_MtrQry.Close;
      with CDSet_MtrQry do
      begin

         SQL.Clear;

         SQL.Add(' SELECT A.ASSET_CLS      ASSET_CLS, ');
         SQL.Add('        A.MTR_CD         MTR_CD,    ');
         SQL.Add('        A.MTR_SUBCD      MTR_SUBCD, ');
         SQL.Add('        B.MTR_NM_ENG2    MTR_NM_ENG2,');
         SQL.Add('        B.MTR_NM_KOR     MTR_NM_KOR, ');
         SQL.Add('        B.SZ         SZ,             ');
         SQL.Add('        B.ACCT_CD        ACCT_CD,    ');
         SQL.Add('        B.UNT            UNT,        ');
         SQL.Add('        ROUND(SUM(Isnull(C.TOUT_SUM_QTY,0)*D.AVE_PRC),0) MONY ');
         SQL.Add(' FROM GEUSDSTT A, GEMTCDIT B, GEUSDLDT C, GEMAVPRT D ');
         SQL.Add(' WHERE 1   =   1 ');
         if Trim(edtDept.Text) <> '' then
            SQL.Add('   AND A.USE_DEPT_CD  = :I_USE_DEPT_CD ');
         SQL.Add('   AND A.ASSET_CLS    = B.ASSET_CLS    ');
         SQL.Add('   AND A.MTR_CD       = B.MTR_CD       ');
         SQL.Add('   AND A.MTR_SUBCD    = B.MTR_SUBCD    ');
         if Trim(cboAcct.Text) <> '' then
            SQL.Add('   AND B.ACCT_CD      = :I_ACCT_CD     ');
         SQL.Add('   AND A.USE_DEPT_CD  = C.USE_DEPT_CD  ');
         SQL.Add('   AND A.ASSET_CLS    = C.ASSET_CLS    ');
         SQL.Add('   AND A.MTR_CD       = C.MTR_CD       ');
         SQL.Add('   AND A.MTR_SUBCD    = C.MTR_SUBCD    ');
         SQL.Add('   AND D.ASSET_CLS    = A.ASSET_CLS    ');
         SQL.Add('   AND D.MTR_CD       = A.MTR_CD       ');
         SQL.Add('   AND D.MTR_SUBCD    = A.MTR_SUBCD    ');
         SQL.Add('   AND D.OCC_DTE    = (select Max(DD.OCC_DTE) from  GEMAVPRT DD ');
         SQL.Add('                       WHERE DD.ASSET_CLS = D.ASSET_CLS ');
         SQL.Add('                         AND DD.MTR_CD    = D.MTR_CD    ');
         SQL.Add('                         AND DD.MTR_SUBCD = D.MTR_SUBCD ');
         SQL.Add('                         AND DD.OCC_DTE  <= C.DTE)      ');
         SQL.Add('   AND   C.DTE BETWEEN :DTE_F AND :DTE_T ');
         SQL.Add(' GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,B.MTR_NM_ENG2,B.MTR_NM_KOR,B.SZ,B.ACCT_CD,B.UNT');
         SQL.Add(' Order By MONY DESC ');
         if Trim(edtDept.Text) <> '' then
            Parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
         if Trim(cboAcct.Text) <> '' then
            Parameters.ParamByName('I_ACCT_CD').Value := cboAcct.Text;
         Parameters.ParamByName('DTE_F').Value := DateToStr(dtpDateF.Date);
         Parameters.ParamByName('DTE_T').Value := DateToStr(dtpDateT.Date);
      end;
      Memo1.Text := CDSet_MtrQry.SQL.Text;
      CDSet_MtrQry.Open;

      QRLb9.Caption := stxDeptNM.Caption;
      QRLb10.Caption := FormatDateTime('YYYY-MM-DD', dtpDateF.Date) + ' ~ ' + FormatDateTime('YYYY-MM-DD',
         dtpDateT.Date);
      if cboAcct.Text = '' then
         QRLabel11.Caption := '전 체'
      else
         QRLabel11.Caption := cboAcct.Text + ' ' + stxAcct.Caption;

      //      QRGroup1.Expression := 'CDSet_MtrQry.ACCT_CD';
      if (CDSet_MtrQry.RecordCount > 0) then
      begin
         if TBitBtn(Sender).Name = 'Bbt_Excel' then
         begin { 엑셀저장버튼클릭시... }
            AddTitle(CDSet_MtrQry);
            sXLS := edtDept.Text;
            sXLS := sXLS + '_사용금액순위현황';

            PutData(CDSet_MtrQry, sXLS);
            if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
               ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
         end
         else if (TBitBtn(Sender).Name = 'btnPreview') then
            QuickRep1.PreviewModal
         else
            QuickRep1.Print;
      end
      else
         MessageBox(Self.Handle, '해당 자료가 없습니다.', '사용금액별 순위현황', mb_IconInformation);
      Close;
   end;

end;

procedure TGE5606S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Memo1.Visible then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

end.

