//--------------------------------------------------------------------------------//
//  Form Id     : GE5502S0
//  Description : 재고 출력관리 사용부서 기간별 사용현황 출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5403T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   StdCtrls,
   Buttons,
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Dialogs;

type
   TGE5403S0 = class(TForm)
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnPrint: TBitBtn;
      btnPreview: TBitBtn;
      Label11: TLabel;
      Label1: TLabel;
      dtpDateF: TDateTimePicker;
      dtpDateT: TDateTimePicker;
      Label5: TLabel;
      Label10: TLabel;
      Label30: TLabel;
      Label4: TLabel;
      edtDept: TEdit;
      Memo1: TMemo;
      stxTact: TStaticText;
      cboDept: TComboBox;
      cboAcct: TComboBox;
      stxAcct: TStaticText;
      combx_MtrFrctCls: TComboBox;
      stx_MtrFrcCls: TStaticText;
      stxOut: TStaticText;
      rdoOrder: TRadioGroup;
      Label2: TLabel;
      rg_Nm: TRadioGroup;
      Label3: TLabel;
      rg_Range: TRadioGroup;
      Label6: TLabel;
      pn_MtrCd: TPanel;
      ed_MtrCdF: TEdit;
      ed_MtrCdT: TEdit;
      Label7: TLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure btnPreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure edtDeptExit(Sender: TObject);
      procedure rg_RangeClick(Sender: TObject);
      procedure cboDeptChange(Sender: TObject);
      procedure cboAcctChange(Sender: TObject);
      procedure combx_MtrFrctClsChange(Sender: TObject);
      procedure edtDeptChange(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE5403S0: TGE5403S0;

implementation

uses
   DBT1,
   GE5502B0,
   DBT3,
   GEFunc,
   ge5403B0,
   GEWait,
   DBT0;

{$R *.DFM}

procedure TGE5403S0.FormCreate(Sender: TObject);
begin
   ShowWait(4);
   Application.ProcessMessages;

   dtpDateF.Date := Date;
   dtpDateT.Date := Date;
   edtDept.Text := s_DeptCD;
   stxOut.Caption := s_DeptNM;

   with DM3, CDTact do
      begin
         Open;
         while not (EOF) do
            begin
               cboDept.Items.Add(FieldByName('MGT_DEPT_CD').AsString);
               Next;
            end;
         Close;
      end;

   HideWait;
end;

procedure TGE5403S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE5403S0 := nil;
end;

procedure TGE5403S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE5403S0.btnPreviewClick(Sender: TObject);
var
   input: string;
begin
   if cboDept.Text = '' then
      begin
         MessageDlg('관리부서를 입력하십시요.', mtInformation, [mbOK], 0);
         Exit;
      end;

   ShowWait(1);
   Application.ProcessMessages;

   GE5403R0 := TGE5403R0.Create(Application);
   with GE5403R0 do
      begin
         with CDSet_Use do
            begin
               with SQL do
                  begin
                     Clear;
                     ADD('Select /*+ORDERED*/                                                                              ');
                     ADD('		E.ACCT_NM	E_ACCT_NM,                                                                       ');
                     ADD('		C.ASSET_CLS	C_ASSET_CLS,                                                                     ');
                     ADD('		C.MTR_CD	C_MTR_CD,                                                                        ');
                     ADD('		C.MTR_SUBCD	C_MTR_SUBCD,                                                                     ');
                     ADD('		C.UNT		C_UNT,                                                                           ');
                     ADD('		D.SZ		D_SZ,                                                                            ');
                     ADD('		D.MTR_NM_KOR		D_MTR_NM_KOR,                                                                    ');
                     ADD('		D.MTR_NM_ENG2		D_MTR_NM_ENG2,                                                                   ');
                     ADD('		SUM(B.QTY) QTY                                                                   ');
                     ADD('From GEUSDOCT A, GEUSDODT B, GEUSDSTT C, GEMTCDIT D, GCCACCTT E                                  ');
                     ADD('Where A.TOUT_DTE BETWEEN ''' + FormatDateTime('YYYY-MM-DD', dtpDateF.Date) + ''' AND  ''' + FormatDateTime('YYYY-MM-DD', dtpDateT.Date) + '''  ');
                     ADD('  And A.TOUT_CLS = B.TOUT_CLS                                                                    ');
                     ADD('  And A.DEPT_CD = B.DEPT_CD                                                                      ');
                     ADD('  And A.YR = B.YR                                                                                ');
                     ADD('  And A.SEQ = B.SEQ                                                                              ');
                     ADD('  And A.DEPT_CD = C.USE_DEPT_CD                                                                  ');
                     ADD('  And B.ASSET_CLS = C.ASSET_CLS                                                                  ');
                     ADD('  And B.MTR_CD = C.MTR_CD                                                                        ');
                     ADD('  And B.MTR_SUBCD = C.MTR_SUBCD                                                                  ');
                     ADD('  And C.ASSET_CLS = D.ASSET_CLS                                                                  ');
                     ADD('  And C.MTR_CD = D.MTR_CD                                                                        ');
                     ADD('  And C.MTR_SUBCD = D.MTR_SUBCD                                                                  ');
                     //2005-01-15            ADD('  And C.MANA_DEPT_CD =D.MGT_DEPT                                                                 ');
                     ADD('  And C.USE_DEPT_CD = ''' + edtDept.Text + '''                                                                ');
                     //2005-01-15            ADD('  And C.MANA_DEPT_CD = '''+cboDept.Text+'''                                                               ');
                     ADD('  And D.ACCT_CD = E.ACCT_CD                                                                      ');
                     if (trim(cboAcct.Text) <> '') then
                        ADD('  And D.ACCT_CD = isnull(''' + trim(cboAcct.Text) + ''',D.ACCT_CD)                                                   ');
                     if (combx_MtrFrctCls.Text <> '') then
                        ADD('  And D.MTR_FRCT_CLS = ''' + combx_MtrFrctCls.Text + '''                                                 ');
                     ADD(' GROUP BY C.MTR_CD, E.ACCT_NM, C.ASSET_CLS, C.MTR_SUBCD, C.UNT, D.SZ, D.MTR_NM_KOR, D.MTR_NM_ENG2 ');
                  end;                            // SQL end

               {         ParamByName('I_USE_DEPT').Value  := edtDept.Text;
                        ParamByName('I_MANA_DEPT').Value := cboDept.Text;
                        ParamByName('I_DTE_F').Value     := FormatDateTime('YYYY-MM-DD', dtpDateF.Date);
                        ParamByName('I_DTE_T').Value     := FormatDateTime('YYYY-MM-DD', dtpDateT.Date);
                        ParamByName('I_ACCT_CD').Value   := cboAcct.Text;
                }
            end;                                  //CDSet_Use end;;
         CDSet_Use.Open;
         case rg_Nm.ItemIndex of
            0: QRDBText3.DataField := 'D_MTR_NM_KOR';
            1: QRDBText3.DataField := 'D_MTR_NM_ENG2';
         end;

         {      case rdoOrder.ItemIndex of
                 0 : CDSet_Use.IndexFieldNames := 'C_MTR_CD;C_MTR_SUBCD';
                 1 : begin
                       case rg_Nm.ItemIndex of
                         0 : CDSet_Use.IndexFieldNames := 'D_MTR_NM_KOR';
                         1 : CDSet_Use.IndexFieldNames := 'D_MTR_NM_ENG2';
                       end;
                     end;
               end;
               }
         if rg_Range.ItemIndex = 1 then
            begin
               if (ed_MtrCdF.Text <> '') and (ed_MtrCdT.Text <> '') then
                  begin
                     CDSet_Use.Filter := 'C_MTR_CD >= ''' + ed_MtrCdF.TEXT + ''' AND C_MTR_CD <= ''' + ed_MtrCdT.TEXT + '''';
                     CDSet_Use.Filtered := True;
                  end;
            end
         else
            CDSet_Use.Filtered := False;

         HideWait;

         if (CDSet_Use.RecordCount > 0) then
            begin
               if (TBitBtn(Sender).Name = 'btnPreview') then
                  QuickRep1.PreviewModal
               else
                  QuickRep1.Print;
            end
         else
            MessageBox(Self.Handle, '자료가 없습니다.', '기간별 사용현황', mb_IconInformation);
      end;

   GE5403R0.Free;

end;

procedure TGE5403S0.edtDeptExit(Sender: TObject);
begin
   stxOut.Caption := GetDeptNm(edtDept.Text);
end;

procedure TGE5403S0.rg_RangeClick(Sender: TObject);
begin
   ed_MtrCdF.Text := '';
   ed_MtrCdT.Text := '';
   pn_MtrCd.Visible := (rg_Range.ItemIndex = 1);
end;

procedure TGE5403S0.cboDeptChange(Sender: TObject);
begin
   Memo1.Lines.Clear;
   stxTact.Caption := GetDeptNm(cboDept.Text);
   with DM3.CDAcctNM do
      begin
         Parameters.ParamByName('I_MGT_DEPT_CD').Value := cboDept.Text; // 계정과목
         Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
         Open;
         cboAcct.Clear;
         stxAcct.Caption := '';
         while not (EOF) do
            begin
               cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
               Memo1.Lines.Add(FieldByName('ACCT_NM').AsString);
               Next;
            end;
         Close;
      end;

   // 관리부서에 따른 물품분류을 조회한다.
   with DM3, CDSet_FrctCls do
      begin
         combx_MtrFrctCls.Items.Clear;
         Active := False;
         CDSet_FrctCls.Parameters.ParamByName('I_MGT_DEPT').value := cboDept.Text;
         Active := True;
         if RecordCount <= 0 then
            exit;
         First;
         while not EOF do
            begin
               combx_MtrFrctCls.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
               Next;
            end;
      end;

end;

procedure TGE5403S0.cboAcctChange(Sender: TObject);
begin
   if (cboAcct.Text <> '') then
      stxAcct.Caption := Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)];
end;

procedure TGE5403S0.combx_MtrFrctClsChange(Sender: TObject);
begin
   if combx_MtrFrctCls.Text = '' then
      exit;
   with DM3 do
      begin
         CDSet_FrcClsNm.Active := False;
         CDSet_FrcClsNm.Parameters.ParamByName('I_MTR_FRCT_CLS').Value := combx_MtrFrctCls.Text;
         CDSet_FrcClsNm.Active := True;
         stx_MtrFrcCls.Caption := CDSet_FrcClsNm.FieldByName('MTR_FRCT_NM').AsString;
      end;

end;

procedure TGE5403S0.edtDeptChange(Sender: TObject);
begin
   {   stxOut.Caption := GetDeptNm(edtDept.Text);
      if (stxOut.Caption = '') then
         MessageBox(Self.Handle, '없는 부서코드입니다.', '기간별 사용현황', mb_IconInformation);
    }
end;

end.
