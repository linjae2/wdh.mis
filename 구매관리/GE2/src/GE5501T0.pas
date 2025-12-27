//--------------------------------------------------------------------------------//
//  Form Id     : GE5501S0
//  Description : 재고 출력관리 사용부서 물품입고명세출력
//  Remark      :
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5501T0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     StdCtrls, ComCtrls, Buttons, ExtCtrls;

type
     TGE5501S0 = class (TForm)
          Panel1: TPanel;
          btnClose: TBitBtn;
          btnPrint: TBitBtn;
          btnPreview: TBitBtn;
          Label11: TLabel;
          Label1: TLabel;
          Label2: TLabel;
          dtpDateF: TDateTimePicker;
          dtpDateT: TDateTimePicker;
          stxDeptNM: TStaticText;
          Bevel1: TBevel;
          edtDept: TEdit;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure BitBtn1Click (Sender: TObject);
          procedure btnPreviewClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure edtDeptExit (Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5501S0: TGE5501S0;

implementation

uses
     DBT1, GE5501B0, GEFunc, GEWait;

{$R *.DFM}

procedure TGE5501S0.FormCreate (Sender: TObject);
begin
     dtpDateF.Date := Date;
     dtpDateT.Date := Date;
     edtDept.Text := s_DeptCD;
     stxDeptNm.Caption := s_DeptNM;
end;

procedure TGE5501S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
     GE5501S0 := nil;
end;

procedure TGE5501S0.BitBtn1Click (Sender: TObject);
begin
     Close;
end;

procedure TGE5501S0.btnPreviewClick (Sender: TObject);
begin
     ShowWait (1);
     Application.ProcessMessages;

     GE5501R0 := TGE5501R0.Create (Self);
     with GE5501R0 do
     begin
          QRLabel15.Caption := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date) + ' ~ ' +
               FormatDateTime ('YYYY-MM-DD', dtpDateT.Date);
          QRLabel6.Caption := stxDeptNM.Caption;
          with CDSetIn do
          begin
               //ge2_d_01.sql geu_sel_GEUSDIDT01:
               Close;
               SQL.Clear;
               SQL.Text := ' select  A.PUTIN_CLS || A.DEPT_CD || A.YR || convert(varchar,A.SEQ) InNum          '
                    + '       , A.PUTIN_CLS                                                A_PUTIN_CLS    '
                    + '       , A.DEPT_CD                                                  A_DEPT_CD      '
                    + '       , A.YR                                                       A_YR           '
                    + '       , A.SEQ                                                      A_SEQ          '
                    + '       , B.PUTIN_DTE                                                B_PUTIN_DTE    '
                    + '       , B.SEND_DEPT_CD                                             B_SEND_DEPT_CD '
                    + '       , E.DEPT_NM                                                  E_DEPT_NM      '
                    + '       , A.ASSET_CLS                                                A_ASSET_CLS    '
                    + '       , A.MTR_CD                                                   A_MTR_CD       '
                    + '       , A.MTR_SUBCD                                                A_MTR_SUBCD    '
                    + '       , C.MTR_NM_KOR                                               C_MTR_NM_KOR   '
                    + '       , C.SZ                                                       C_SZ           '
                    + '       , C.UNT                                                      C_UNT          '
                    + '       , A.QTY                                                      A_QTY          '
                    + '       , C.MAKER_CD                                                 C_MAKER_CD     '
                    + '       , D.MAKER_NM                                                 D_MAKER_NM     '
                    + '  from   GEUSDIDT A, GEUSDICT B, GEMTCDIT C, GEMANCOT D, CCDEPART E                '
                    + ' Where   A.PUTIN_CLS    = B.PUTIN_CLS                                              '
                    + '   And   A.DEPT_CD      = B.DEPT_CD                                                '
                    + '   And   A.YR           = B.YR                                                     '
                    + '   And   A.SEQ          = B.SEQ                                                    '
                    + '   And   A.ASSET_CLS    = C.ASSET_CLS                                              '
                    + '   And   A.MTR_CD       = C.MTR_CD                                                 '
                    + '   And   A.MTR_SUBCD    = C.MTR_SUBCD                                              '
                    + '   And   C.MAKER_CD     *= D.MAKER_CD                                              '
                    + '   And   B.SEND_DEPT_CD *= E.DEPT_CD                                               '
                    + '   And   C.BUY_REQ_YN   = ''Y''                                                    '
                    + '   And   A.DEPT_CD      = :I_DEPT_CD                                               '
                    + '   And   B.PUTIN_DTE Between :PUTIN_DTE_F and :PUTIN_DTE_T                         ';

               parameters.ParamByName ('I_DEPT_CD').Value := edtDept.Text;
               parameters.ParamByName ('PUTIN_DTE_F').Value := FormatDateTime ('YYYY-MM-DD', dtpDateF.Date);
               parameters.ParamByName ('PUTIN_DTE_T').Value := FormatDateTime ('YYYY-MM-DD', dtpDateT.Date);
               Open;
          end;

          HideWait;

          if (CDSetIn.RecordCount > 0) then
          begin
               if (TBitBtn (Sender).Name = 'btnPreview') then
                    QuickRep1.PreviewModal
               else
                    QuickRep1.Print;
          end
          else
               MessageBox (Self.Handle, '자료가 없습니다.', '물품 입고명세', mb_IconInformation);
     end;

     GE5501R0.Free;
end;

procedure TGE5501S0.edtDeptExit (Sender: TObject);
begin
     stxDeptNM.Caption := GetDeptNm (edtDept.Text);
end;

end.
