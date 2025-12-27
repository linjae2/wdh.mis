//--------------------------------------------------------------------------------//
//  Form Id     : GE5503S0
//  Description :  사용부서 물품 반납 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE5503T0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     StdCtrls, ComCtrls, Buttons, ExtCtrls;

type
     TGE5503S0 = class (TForm)
          Panel1: TPanel;
          btnClose: TBitBtn;
          btnPrint: TBitBtn;
          btnPreview: TBitBtn;
          Label11: TLabel;
          Label1: TLabel;
          Label2: TLabel;
          dtpFrom: TDateTimePicker;
          dtpTo: TDateTimePicker;
          stxDept: TStaticText;
          Bevel1: TBevel;
          edtDept: TEdit;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure btnPreviewClick (Sender: TObject);
          procedure btnCloseClick (Sender: TObject);
          procedure edtDeptExit (Sender: TObject);
          procedure FormCreate (Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE5503S0: TGE5503S0;

implementation

uses
     DBT1, GeFunc, GE5503B0, GEWait;

{$R *.DFM}

procedure TGE5503S0.FormCreate (Sender: TObject);
begin
     edtDept.Text := s_DeptCD;
     stxDept.Caption := s_DeptNM;
     dtpFrom.Date := Date;
     dtpTo.Date := Date;
     edtDeptExit (sender);
end;

procedure TGE5503S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
     GE5503S0 := nil;
end;

procedure TGE5503S0.btnCloseClick (Sender: TObject);
begin
     Close;
end;

procedure TGE5503S0.btnPreviewClick (Sender: TObject);
begin
     ShowWait (7);
     Application.ProcessMessages;

     GE5503R0 := TGE5503R0.Create (Application);
     with GE5503R0, CDOut do
     begin

          //ge2_d_03.sql geu_sel_GEUSDODT_04:
          SQL.Clear;
          SQL.Text := ' select  A.TOUT_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' ||convert(varchar,A.SEQ) BackNum '
               + '       , A.RECE_DEPT_CD         A_RECE_DEPT_CD                                                       '
               + '       , A.TOUT_DTE             A_TOUT_DTE                                                           '
               + '       , (case A.BACK_RSN when ''A'' then ''사용중지    ''                                           '
               + '                          when ''B'' then ''장기적체약품''                                           '
               + '                          when ''C'' then ''문제약품  ''                                             '
               + '                          when ''1'' then ''병동잉여반납''                                           '
               + '                          when ''2'' then ''조제잉여반납''                                           '
               + '                          when ''3'' then ''처방전반납''                                             '
               + '                          when ''4'' then ''비품반납    ''                                           '
               + '                          when ''5'' then ''파손        ''                                           '
               + '                          when ''6'' then ''폐기      ''                                             '
               + '                          when ''7'' then ''손실        ''                                           '
               + '                          when ''8'' then ''임상종료    ''                                           '
               + '                end )           A_BACK_RSN                                                           '
               + '       , B.ASSET_CLS            B_ASSET_CLS                                                          '
               + '       , B.MTR_CD               B_MTR_CD                                                             '
               + '       , B.MTR_SUBCD            B_MTR_SUBCD                                                          '
               + '       , B.QTY                  B_QTY                                                                '
               + '       , C.MTR_NM_KOR           C_MTR_NM_KOR                                                         '
               + '       , C.SZ                   C_SZ                                                                 '
               + '       , C.UNT                  C_UNT                                                                '
               + '       , D.AVE_PRC              D_AVE_PRC                                                            '
               + '       , B.QTY * D.AVE_PRC      TotMony                                                              '
               + '       , E.DEPT_NM              E_DEPT_NM                                                            '
               + '  from   GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEMAVPRT D, CCDEPART E                                  '
               + ' where   E.DEPT_CD   = A.RECE_DEPT_CD                                                                '
               + '   and   D.ASSET_CLS = B.ASSET_CLS                                                                   '
               + '   and   D.MTR_CD    = B.MTR_CD                                                                      '
               + '   and   D.MTR_SUBCD = B.MTR_SUBCD                                                                   '
               + '   and   D.OCC_DTE   =                                                                               '
               + '                 (select max(DD.OCC_DTE)                                                             '
               + '                  from   GEMAVPRT DD                                                                 '
               + '                  where  DD.ASSET_CLS = B.ASSET_CLS                                                  '
               + '                    and  DD.MTR_CD    = B.MTR_CD                                                     '
               + '                    and  DD.MTR_SUBCD = B.MTR_SUBCD                                                  '
               + '                    and  DD.OCC_DTE  <= A.TOUT_DTE                                                   '
               + '                 )                                                                                   '
               + '   and   C.ASSET_CLS = B.ASSET_CLS                                                                   '
               + '   and   C.MTR_CD    = B.MTR_CD                                                                      '
               + '   and   C.MTR_SUBCD = B.MTR_SUBCD                                                                   '
               + '   and   B.TOUT_CLS  = A.TOUT_CLS                                                                    '
               + '   and   B.DEPT_CD   = A.DEPT_CD                                                                     '
               + '   and   B.YR        = A.YR                                                                          '
               + '   and   B.SEQ       = A.SEQ                                                                         '
               + '   and   A.TOUT_CLS  = :TOUT_CLS                                                                     '
               + '   and   A.DEPT_CD   = :DEPT_CD                                                                      '
               + '   and   A.TOUT_DTE between :DTE_F and :DTE_T                                                        ';

          parameters.ParamByName ('TOUT_CLS').Value := 'C';
          parameters.ParamByName ('DEPT_CD').Value := edtDept.Text;
          parameters.ParamByName ('DTE_F').Value := FormatDateTime ('yyyy-mm-dd', dtpFrom.Date);
          parameters.ParamByName ('DTE_T').Value := FormatDateTime ('yyyy-mm-dd', dtpTo.Date);

          QRLabel4.Caption := '부    서 : ' + stxDept.Caption;

          CDOut.Open;
          HideWait;

          if (RecordCount > 0) then
          begin
               if (TBitBtn (Sender).Name = 'btnPreview') then
                    QuickRep1.PreviewModal
               else
                    QuickRep1.Print;
          end
          else
               MessageBox (Self.Handle, '자료가 없습니다.', '물품반납명세', mb_IconInformation);
          CDOut.Close;
     end;
     GE5503R0.Free;
end;

procedure TGE5503S0.edtDeptExit (Sender: TObject);
begin
     stxDept.Caption := GetDeptNM (edtDept.Text);
end;

end.
