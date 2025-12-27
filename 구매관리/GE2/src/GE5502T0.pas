//--------------------------------------------------------------------------------//
//  Form Id     : GE5502S0
//  Description : 재고 출력관리 사용부서 물품불출명세출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5502T0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids, DBGrids;

type
     TGE5502S0 = class (TForm)
          Panel1: TPanel;
          btnClose: TBitBtn;
          btnPrint: TBitBtn;
          btnPreview: TBitBtn;
          Label3: TLabel;
          Label4: TLabel;
          Label11: TLabel;
          Label1: TLabel;
          Label2: TLabel;
          dtpDateF: TDateTimePicker;
          dtpDateT: TDateTimePicker;
          cboOut: TComboBox;
          edtDept: TEdit;
          stxDeptNM: TStaticText;
          Bevel1: TBevel;
          stxRec: TStaticText;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure BitBtn1Click (Sender: TObject);
          procedure btnPreviewClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure edtDeptExit (Sender: TObject);
          procedure cboOutChange (Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5502S0: TGE5502S0;

implementation

uses
     GE5502B0, DBT3, GEFunc, GEWait;

{$R *.DFM}

procedure TGE5502S0.FormCreate (Sender: TObject);
begin
     ShowWait (4, Self);
     Application.ProcessMessages;

     dtpDateF.Date := Date;
     dtpDateT.Date := Date;
     edtDept.Text := uInfo.s_DeptCd;
     stxDeptNM.Caption := uInfo.s_DeptNm;

     with DM3.CDCCDept do
     begin
          Open;
          First;
          while not (EOF) do
          begin
               cboOut.Items.Add (FieldByName ('DEPT_CD').AsString);
               Next;
          end;
          Close;
     end;
     HideWait (Self);
end;

procedure TGE5502S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
     GE5502S0 := nil;
end;

procedure TGE5502S0.BitBtn1Click (Sender: TObject);
begin
     Close;
end;

procedure TGE5502S0.btnPreviewClick (Sender: TObject);
begin
     ShowWait (1, Self);
     Application.ProcessMessages;

     GE5502R0 := TGE5502R0.Create (Application);
     with GE5502R0 do
     begin
          QRLabel6.Caption := stxDeptNM.Caption;
          QRLabel15.Caption := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date) + ' ~ ' +
               FormatDateTime ('YYYY-MM-DD', dtpDateT.Date);
          with CDSetOut do
          begin
               //ge2_d_01.sql geu_sel_GEUSDODT07:
               Close;
               SQL.Clear;
               SQL.Text := ' select                                                                           '
                    + '         A.TOUT_CLS || A.DEPT_CD || A.YR || convert(varchar,A.SEQ) OutNum         '
                    + '      ,  A.TOUT_CLS                                                A_TOUT_CLS     '
                    + '      ,  A.DEPT_CD                                                 A_DEPT_CD      '
                    + '      ,  A.YR                                                      A_YR           '
                    + '      ,  A.SEQ                                                     A_SEQ          '
                    + '      ,  B.TOUT_DTE                                                B_TOUT_DTE     '
                    + '      ,  B.RECE_DEPT_CD                                            B_RECE_DEPT_CD '
                    + '      ,  A.ASSET_CLS                                               A_ASSET_CLS    '
                    + '      ,  A.MTR_CD                                                  A_MTR_CD       '
                    + '      ,  A.MTR_SUBCD                                               A_MTR_SUBCD    '
                    + '      ,  C.MTR_NM_KOR                                              C_MTR_NM_KOR   '
                    + '      ,  C.SZ                                                      C_SZ           '
                    + '      ,  C.UNT                                                     C_UNT          '
                    + '      ,  A.QTY                                                     A_QTY          '
                    + '      ,  D.DEPT_NM                                                 D_DEPT_NM      '
                    + ' from                                                                             '
                    + '         GEUSDODT A, GEUSDOCT B, GEMTCDIT C, CCDEPART D                           '
                    + ' Where   A.TOUT_CLS     = B.TOUT_CLS                                              '
                    + '   And   A.DEPT_CD      = B.DEPT_CD                                               '
                    + '   And   A.YR           = B.YR                                                    '
                    + '   And   A.SEQ          = B.SEQ                                                   '
                    + '   And   A.ASSET_CLS    = C.ASSET_CLS                                             '
                    + '   And   A.MTR_CD       = C.MTR_CD                                                '
                    + '   And   A.MTR_SUBCD    = C.MTR_SUBCD                                             '
                    + '   And   B.RECE_DEPT_CD = D.DEPT_CD                                               '
                    + '   And   C.BUY_REQ_YN   = ''Y''                                                   '
                    + '   And   A.DEPT_CD      = :I_DEPT_CD                                              '
                    + '   And   B.TOUT_DTE Between :TOUT_DTE_F and :TOUT_DTE_T                           ';
               parameters.ParamByName ('I_DEPT_CD').Value := edtDept.Text;
               parameters.ParamByName ('TOUT_DTE_F').Value := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date);
               parameters.ParamByName ('TOUT_DTE_T').Value := FormatDateTime ('YYYY-MM-DD', dtpDateT.Date);
               Open;
          end;

          if (cboOut.Text <> '') then
          begin
               CDSetOut.filter := 'B_RECE_DEPT_CD = ''' + cboOut.Text + '''';
               CDSetOut.Filtered := True;
          end
          else
               CDSetOut.Filtered := False;

          HideWait (Self);
          if (CDSetOut.RecordCount > 0) then
          begin
               if (TBitBtn (Sender).Name = 'btnPreview') then
                    QuickRep1.PreviewModal
               else
                    QuickRep1.Print;
          end
          else
               MessageBox (Self.Handle, '자료가 없습니다.', '물품 불출명세', mb_IconInformation);
     end;

     GE5502R0.Free;
end;

procedure TGE5502S0.edtDeptExit (Sender: TObject);
begin
     stxDeptNM.Caption := GetDeptNm (edtDept.Text);
end;

procedure TGE5502S0.cboOutChange (Sender: TObject);
begin
     stxRec.Caption := GetDeptNm (cboOut.Text);
     if (stxRec.Caption = '') then
          MessageBox (Self.Handle, '없는 부서코드입니다.', '물품 불출명세', mb_IconInformation);
end;

end.
