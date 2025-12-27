{==============================================================================
   화일이름 : GE5504T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 :
   화일설명 : 구매/재고 재고 결산관리 사용부서 물품 월말재고 명세
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5504T0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     StdCtrls, Buttons, ComCtrls, ExtCtrls, Dialogs, ShellAPI;

type
     TGE5504S0 = class (TForm)
          Panel1: TPanel;
          btnClose: TBitBtn;
          btnPrint: TBitBtn;
          btnPreview: TBitBtn;
          Bevel1: TBevel;
          Label4: TLabel;
          Label2: TLabel;
          dtpDateF: TDateTimePicker;
          edtDept: TEdit;
          stxDeptNM: TStaticText;
          Label1: TLabel;
          cboAcct: TComboBox;
          Memo1: TMemo;
          stxAcct: TStaticText;
          Label3: TLabel;
          chbx_ZeroYN: TCheckBox;
          Bbt_Excel: TBitBtn;
          Label5: TLabel;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure btnPreviewClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure btnCloseClick (Sender: TObject);
          procedure edtDeptExit (Sender: TObject);
          procedure cboAcctChange (Sender: TObject);
          procedure edtDeptKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
     private
          sAdd, sData: string;
          TempStringLst: Tstringlist;

          { Private declarations }
     public
          St_Dept_cd: string;
          { Public declarations }
     end;

var
     GE5504S0: TGE5504S0;

implementation

uses
     DBT1, GE5504B0, GEFunc, DBT3, GEgValue, GEWait;

{$R *.DFM}

procedure TGE5504S0.FormCreate (Sender: TObject);
begin
     dtpDateF.Date := Date;
     edtDept.Text := s_DeptCD;
     stxDeptNM.Caption := s_DeptNM;
end;

procedure TGE5504S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
     GE5504S0 := nil;
end;

procedure TGE5504S0.btnCloseClick (Sender: TObject);
begin
     Close;
end;

procedure TGE5504S0.btnPreviewClick (Sender: TObject);
var
     sXLS: string;
begin
     ShowWait (7);
     Application.ProcessMessages;

     GE5504R0 := TGE5504R0.Create (Application);
     with GE5504R0 do
     begin
          with CDSet_mtrQry do
          begin
               Close;
               Filter := '';
               Filtered := False;

               //ge2_d_03.sql geu_sel_GEUSDODT_09:
               Close;
               SQL.Clear;
               SQL.Text := ' SELECT  /*+ Rule */                                                '
                    + '          A.ASSET_CLS                         ASSET_CLS             '
                    + '        , A.MTR_CD                            MTR_CD                '
                    + '        , A.MTR_SUBCD                         MTR_SUBCD             '
                    + '        , convert(float, 0 )                  B_M_STCK_QTY          '
                    + '        , convert(float, 0 )                  AVE_PRC               '
                    + '        , convert(float, 0 )                  MONY                  '
                    + '        , isnull(B.MTR_NM_ENG2,B.MTR_NM_KOR)  MTR_NM_ENG2           '
                    + '        , isnull(B.MTR_NM_KOR ,B.MTR_NM_ENG2) MTR_NM_KOR            '
                    + '        , B.SZ                                SZ                    '
                    + '        , B.ACCT_CD                           ACCT_CD               '
                    + '        , A.UNT                               UNT                   '
                    + ' FROM    GEUSDSTT A                                                 '
                    + '        ,GEMTCDIT B                                                 '
                    + ' WHERE   A.USE_DEPT_CD   = :I_USE_DEPT_CD                           '
                    //2005-01-15                   + ' AND     A.MANA_DEPT_CD  = :I_MANA_DEPT_CD                          '
               + ' AND     A.ASSET_CLS     = isnull(B.ASSET_CLS, A.ASSET_CLS)         '
                    + ' AND     A.MTR_CD        = isnull(B.MTR_CD   , A.MTR_CD)            '
                    + ' AND     A.MTR_SUBCD     = isnull(B.MTR_SUBCD, A.MTR_SUBCD)         '
                    //2005-01-15                   + ' AND     B.MGT_DEPT      = A.MANA_DEPT_CD                           '
               + ' AND     B.ACCT_CD       = isnull( rtrim( :I_ACCT_CD ), B.ACCT_CD)  '
                    + ' Order by ACCT_CD, MTR_CD                                           ';

               parameters.ParamByName ('I_USE_DEPT_CD').Value := edtDept.Text;
               //2005-01-15         parameters.ParamByName('I_MANA_DEPT_CD').Value   := gsPHM;
               parameters.ParamByName ('I_ACCT_CD').Value := cboAcct.Text;

               Open;
               First;
          end;
          if CDSet_MtrQry.RecordCount > 0 then
          begin
               while not (CDSet_MtrQry.EOF) do
               begin
                    with CDS_5504 do
                    begin
                         //ge2_d_03.sql geu_sel_GEUSDODT_08
                         Close;
                         SQL.Clear;
                         SQL.Text := ' SELECT                                                                 '
                              + '       B.B_M_STCK_QTY   B_B_M_STCK_QTY,                                 '
                              + '       ROUND(D.AVE_PRC/(case when isnull(A.CONV_QTY,1)=0 then 1 else isnull(A.CONV_QTY,1) end),6) D_AVE_PRC,                      '
                              + '       ROUND(B.B_M_STCK_QTY*(ROUND(D.AVE_PRC/(case when isnull(A.CONV_QTY,1)=0 then 1 else isnull(A.CONV_QTY,1) end),6)),1) MONY  '
                              + ' FROM  GEUSDSTT A, GEUSDLDT B, GEMTCDIT C, GEMAVPRT D                    '
                              + ' WHERE A.USE_DEPT_CD  = B.USE_DEPT_CD                                    '
                              //2005-01-15                        + '   AND A.MANA_DEPT_CD = B.MANA_DEPT_CD                                   '
                         + '   AND A.ASSET_CLS    = B.ASSET_CLS                                      '
                              + '   AND A.MTR_CD       = B.MTR_CD                                         '
                              + '   AND A.MTR_SUBCD    = B.MTR_SUBCD                                      '
                              + '   AND A.ASSET_CLS    = C.ASSET_CLS                                      '
                              + '   AND A.MTR_CD       = C.MTR_CD                                         '
                              + '   AND A.MTR_SUBCD    = C.MTR_SUBCD                                      '
                              + '   AND A.ASSET_CLS    = D.ASSET_CLS                                      '
                              + '   AND A.MTR_CD       = D.MTR_CD                                         '
                              + '   AND A.MTR_SUBCD    = D.MTR_SUBCD                                      '
                              + '   AND B.DTE          = (SELECT MAX(BB.DTE)                              '
                              + '                          From  GEUSDLDT BB                              '
                              + '                         WHERE  BB.USE_DEPT_CD  = B.USE_DEPT_CD          '
                              //2005-01-15                        + '                          AND BB.MANA_DEPT_CD = B.MANA_DEPT_CD           '
                         + '                          AND BB.ASSET_CLS  = B.ASSET_CLS                '
                              + '                          AND BB.MTR_CD     = B.MTR_CD                   '
                              + '                          AND BB.MTR_SUBCD  = B.MTR_SUBCD                '
                              + '                          AND BB.DTE       <= :I_DTE                     '
                              + '                        )                                                '
                              + '   AND D.OCC_DTE      = (SELECT MAX(DD.OCC_DTE)                          '
                              + '                           FROM GEMAVPRT DD                              '
                              + '                          WHERE DD.ASSET_CLS  = D.ASSET_CLS              '
                              + '                            AND DD.MTR_CD     = D.MTR_CD                 '
                              + '                            AND DD.MTR_SUBCD  = D.MTR_SUBCD              '
                              + '                            AND DD.OCC_DTE    <= :I_DTE2                 '
                              + '                                                     )                   '
                              + '   AND C.BUY_REQ_YN   = ''Y''                                            '
                              + '   AND A.USE_DEPT_CD  = :I_USE_DEPT_CD                                   '
                              //2005-01-15                        + '   AND A.MANA_DEPT_CD = :I_MANA_DEPT_CD                                  '
                         + '   AND A.MTR_CD       = :I_MTR_CD                                        ';

                         parameters.ParamByName ('I_DTE').value := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date);
                         parameters.ParamByName ('I_DTE2').value := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date);
                         //2005-01-15             parameters.ParamByName('I_MANA_DEPT_CD').Value := gsPHM;
                         parameters.ParamByName ('I_USE_DEPT_CD').Value := edtDept.Text;
                         parameters.ParamByName ('I_MTR_CD').Value := CDSet_MtrQry.FieldByName ('MTR_CD').AsString;
                         Open;
                    end;

                    if CDS_5504.RecordCount > 0 then
                    begin
                         CDSet_MtrQry.Edit;
                         CDSet_MtrQry.FieldByName ('B_M_STCK_QTY').Value := CDS_5504.FieldByName ('B_B_M_STCK_QTY').Value;
                         CDSet_MtrQry.FieldByName ('AVE_PRC').Value := CDS_5504.FieldByName ('D_AVE_PRC').Value;
                         CDSet_MtrQry.FieldByName ('MONY').Value := CDS_5504.FieldByName ('MONY').Value;
                    end;
                    CDSet_MtrQry.Next;
               end;
          end;

          if chbx_ZeroYN.Checked then
          begin
               CDSet_MtrQry.Filter := 'B_M_STCK_QTY > ''0''';
               CDSet_MtrQry.Filtered := True;
          end;

          HideWait;
          QRLb9.Caption := stxDeptNM.Caption;
          QRLb10.Caption := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date);
          if cboAcct.Text = '' then
               QRLabel11.Caption := '전 체'
          else
               QRLabel11.Caption := cboAcct.Text + ' ' + stxAcct.Caption;
          if (CDSet_MtrQry.RecordCount > 0) then
          begin
               if TBitBtn (Sender).Name = 'Bbt_Excel' then
               begin { 엑셀저장버튼클릭시... }
                    AddTitle (CDSet_MtrQry);
                    sXLS := edtDept.Text;
                    sXLS := sXLS + '_월말재고물품명세';

                    PutData (CDSet_MtrQry, sXLS);
                    if MessageDlg ('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                         ShellExecute (handle, PChar ('OPEN'), PChar (sXLS + '.xls'), '', '', SW_SHOW);
               end
               else if (TBitBtn (Sender).Name = 'btnPreview') then
                    QuickRep1.PreviewModal
               else
                    QuickRep1.Print;
          end
          else
               MessageBox (Self.Handle, '해당 자료가 없습니다.', '월말재고물품명세', mb_IconInformation);
     end;

     GE5504R0.Close;
end;

procedure TGE5504S0.edtDeptExit (Sender: TObject);
begin
     stxDeptNM.Caption := GetDeptNm (edtDept.Text);
     Memo1.Lines.Clear;
     with DM3, CDAcctNM do
     begin
          parameters.ParamByName ('I_MGT_DEPT_CD').Value := gsPHM;
          parameters.ParamByName ('I_ASSET_CLS').Value := '1'; // 자산구분
          Open;
          cboAcct.Clear;
          while not (EOF) do
          begin
               cboAcct.Items.Add (FieldByName ('ACCT_CD').AsString);
               Memo1.Lines.Add (FieldByName ('ACCT_NM').AsString);
               Next;
          end;
          Close;
     end;

end;

procedure TGE5504S0.cboAcctChange (Sender: TObject);
begin
     if (cboAcct.Text <> '') then
     begin
          stxAcct.Caption := Memo1.Lines.Strings[cboAcct.Items.IndexOf (cboAcct.Text)];
     end
     else
     begin
          stxAcct.Caption := '';
     end;

end;

procedure TGE5504S0.edtDeptKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = Vk_Return then
          stxDeptNM.Caption := GetDeptNm (edtDept.Text);
end;

end.
