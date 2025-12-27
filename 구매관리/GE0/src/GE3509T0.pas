{==============================================================================
   화일이름 : GE3509T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매 출력관리 업체별 집계표 계약현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3509T0;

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
   Db,
   Provider;

type
   TGE3509S0 = class(TForm)
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbt_Print: TBitBtn;
      bbt_Preview: TBitBtn;
      Panel7: TPanel;
      Label11: TLabel;
      Label1: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      Bbt_Excel: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtExitClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3509S0: TGE3509S0;

implementation

uses GE3509B0,
   DBT1,
   GEFunc;

{$R *.DFM}

procedure TGE3509S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE3509S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3509S0 := nil;
end;

procedure TGE3509S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3509S0.bbt_PreviewClick(Sender: TObject);
begin
   GE3509R0 := TGE3509R0.Create(Application);

   with GE3509R0 do
      begin
         CDS_C.Active := False;
         CDS_C.SQL.clear;
         CDS_C.SQL.Text := ' select   sum(A.MONY)             C_MONY,                                    '
            + '          sum(A.CNT)              C_CNT,                                     '
            + '          A.VENDOR_CD             C_VENDOR_CD,                               '
            + '          A.VENDOR_NM             C_VENDOR_NM                                '
            + '  from                                                                       '
            + '      (select  sum(C.CONT_MONY)   MONY,                                      '
            + '               count(distinct A.PRC_CONT_CLS||A.DEPT_CD||A.YR||convert(varchar,A.SEQ))           CNT,  '
            + '               A.VENDOR_CD        VENDOR_CD,                                 '
            + '               B.VENDOR_NM        VENDOR_NM                                  '
            + '        from   GEUNCNCT A, GEUNCNDT C, GEVNDIFT B                            '
            + '        Where  A.VENDOR_CD        *= B.VENDOR_CD                             '
            + '          and  C.PRC_CONT_CLS      = A.PRC_CONT_CLS                          '
            + '          and  C.DEPT_CD           = A.DEPT_CD                               '
            + '          and  C.YR                = A.YR                                    '
            + '          and  C.SEQ               = A.SEQ                                   '
            + '          and  A.CONT_DTE         Between :I_CONT_F_DTE and :I_CONT_T_DTE    '
            + '      Group by A.VENDOR_CD, B.VENDOR_NM                                      '
            + '      UNION ALL                                                                  '
            + '       select  sum(C.MONY)   MONY,                                           '
            + '               count(distinct A.CONT_SEND_CD||A.DEPT_CD||A.YR||convert(varchar,A.SEQ))     CNT,  '
            + '               A.VENDOR_CD        VENDOR_CD,                                 '
            + '               B.VENDOR_NM        VENDOR_NM                                  '
            + '      from     GECDCMNT A, GECDDETT C, GEVNDIFT B                            '
            + '      Where    A.VENDOR_CD        *= B.VENDOR_CD                             '
            + '          and  C.CONT_SEND_CD      = A.CONT_SEND_CD                          '
            + '          and  C.DEPT_CD           = A.DEPT_CD                               '
            + '          and  C.YR                = A.YR                                    '
            + '          and  C.SEQ               = A.SEQ                                   '
            + '      And      A.CONT_SEND_CD     = ''N''                                    '
            + '      And      A.CONT_DTE         Between :II_CONT_F_DTE and :II_CONT_T_DTE    '
            + '      Group by A.VENDOR_CD, B.VENDOR_NM                                      '
            + '      ) A                                                                    '
            + '  Group by A.VENDOR_CD, A.VENDOR_NM                                          '
            + '  Order by A.VENDOR_CD                                                       ';

         CDS_C.Parameters.ParamByName('I_CONT_F_DTE').value := DateToStr(DTP_F.Date);
         CDS_C.Parameters.ParamByName('I_CONT_T_DTE').value := DateToStr(DTP_T.Date);
         CDS_C.Parameters.ParamByName('II_CONT_F_DTE').value := DateToStr(DTP_F.Date);
         CDS_C.Parameters.ParamByName('II_CONT_T_DTE').value := DateToStr(DTP_T.Date);
         CDS_C.Active := True;

      end;

   GE3509R0.QRL_2.Caption := FormatDateTime('YYYY-MM-DD', DTP_F.Date); // 기간의 From
   GE3509R0.QRL_3.Caption := FormatDateTime('YYYY-MM-DD', DTP_T.Date); // 기간의 To

   if (GE3509R0.CDS_C.RecordCount > 0) then
      begin
         if TBitBtn(Sender) = Bbt_Excel then
            begin
               QryToExcel(GE3509R0.CDS_C, 1, '');
            end
         else
            if (TBitBtn(Sender).Name = 'bbt_Preview') then
            GE3509R0.QuickRep1.Preview
         else
            GE3509R0.QuickRep1.Print;
      end
   else
      MessageBox(Self.Handle, '해당 자료가 없습니다.', '확인', MB_ICONINFORMATION);

   GE3509R0.CDS_C.Close;

   GE3509R0.Free;
end;

end.
