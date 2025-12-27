{==============================================================================
   화일이름 : GE3508T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매 출력관리 계약대장 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3508T0;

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
   ExtCtrls,
   ComCtrls,
   DB,
   ADODB,
   Dialogs,
   NumEdit,
   Spin;

type
   TGE3508S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnPrint: TBitBtn;
      btnPreview: TBitBtn;
      rdoAccet: TRadioGroup;
      rdoCont: TRadioGroup;
      Label4: TLabel;
      Bbt_Excel: TBitBtn;
      Panel4: TPanel;
      Label5: TLabel;
      Label10: TLabel;
      Label12: TLabel;
      spnYear: TSpinEdit;
      StaticText3: TStaticText;
      edtFSeq: TNumEdit;
      ed1: TEdit;
      Panel5: TPanel;
      Label18: TLabel;
      dtpFrom: TDateTimePicker;
      dtpTo: TDateTimePicker;
      rdoNum: TRadioButton;
      rdoDate: TRadioButton;
      Memo1: TMemo;
      edtTSeq: TNumEdit;
      Label1: TLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure btnCloseClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure rdoAccetClick(Sender: TObject);
      procedure Bbt_ExcelClick(Sender: TObject);
      procedure rdoNumClick(Sender: TObject);
      procedure edtFSeqChange(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3508S0: TGE3508S0;

implementation

uses
   GE3508B0,
   GeFunc,
   GegValue,
   DBT2;

{$R *.DFM}

procedure TGE3508S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE3508S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3508S0.FormCreate(Sender: TObject);
begin
   dtpFrom.Date := Date;
   dtpTo.Date := Date;
   spnYear.Value := StrToInt(FormatDateTime('YYYY', Date));
   ed1.Text := gsPU;

end;

procedure TGE3508S0.rdoAccetClick(Sender: TObject);
begin
   if Boolean(rdoAccet.ItemIndex) then
      begin
         rdoCont.ItemIndex := 0;
         rdoCont.Enabled := False;
      end
   else
      rdoCont.Enabled := True;
end;

procedure TGE3508S0.Bbt_ExcelClick(Sender: TObject);
begin

   GE3508R0 := TGE3508R0.Create(Application);

   if Boolean(rdoAccet.ItemIndex) then
      begin                                       // 단가계약
         with GE3508R0.CDSet1 do
            begin
               Active := False;
               SQL.clear;
               //단가계약공통 테이블을 조회한다.
               SQL.Text := SQL.Text
                  + #13#10 + ' select   A.PRC_CONT_CLS || A.DEPT_CD || A.YR || CONVERT(CHAR, A.SEQ) APRCNUM            '
                  + #13#10 + '        , A.EXP_NM                                                    AEXPNM             '
                  + #13#10 + '        , A.MTR_CNT                                                   AMTRCNT            '
                  + #13#10 + '        , B.CONT_WAY_CD                                               AWAYCD             '
                  + #13#10 + '        , A.CONT_DTE                                                  ADTE               '
                  + #13#10 + '        , C2.OCC_WRK_DTE                                              CNSLT_DTE          '
                  + #13#10 + '        , A.CONT_EDTE                                                 AEDTE              '
                  + #13#10 + '        , sum(B.CONT_MONY)                                            AMONY              '
///// 2008-11-10 (+)
                  + #13#10 + '        , sum(B.CONT_MONY)                                            CONT_MONY          '
//////////
                  + #13#10 + '        , A.VENDOR_CD                                                 AVEN               '
                  + #13#10 + '        , E.VENDOR_NM                                                 AVENNM             '
                  + #13#10 + '        , B.ACCT_CD                                                   BACC               '
                  + #13#10 + '        , sum(D.MONY)                                                 DMONY              '
                  + #13#10 + '        , sum(C1.CNSLT_MONY)                                          CNSLT_MONY         '
                  + #13#10 + '  from   GEUNCNCT A                                                                      '
                  + #13#10 + '       , GEUNCNDT B                                                                      '
                  + #13#10 + '       , GECNSTDT C1                                                                     '
                  + #13#10 + '       , GECNSTCT C2                                                                     '
                  + #13#10 + '       , GEBRDEST D                                                                      '
                  + #13#10 + '       , GEVNDIFT E                                                                      '
                  + #13#10 + '  where  A.PRC_CONT_CLS = B.PRC_CONT_CLS                                                 '
                  + #13#10 + '  and    A.DEPT_CD      = B.DEPT_CD                                                      '
                  + #13#10 + '  and    A.YR           = B.YR                                                           '
                  + #13#10 + '  and    A.SEQ          = B.SEQ                                                          '
                  + #13#10 + '  and    C1.CNSLT_CLS   = Substring(A.CNSLT_NO,1,1)                                      '
                  + #13#10 + '  and    C1.DEPT_CD     = rtrim(Str_replace(Substring(A.CNSLT_NO,2,5),''-'', ''''))      '
                  + #13#10 + '  and    C1.YR          = Substring(A.CNSLT_NO,7,4)                                      '
                  + #13#10 + '  and    C1.SEQ         = CONVERT(INTEGER, Substring(A.CNSLT_NO,11,5))                   '
                  + #13#10 + '  and    C1.ASSET_CLS   = B.ASSET_CLS                                                    '
                  + #13#10 + '  and    C1.MTR_CD      = B.MTR_CD                                                       '
                  + #13#10 + '  and    C1.MTR_SUBCD   = B.MTR_SUBCD                                                    '
                  + #13#10 + '  and    C1.LINE_NO     = B.LINE_NO                                                      '
                  + #13#10 + '  and    D.BUY_CLS      = Substring(C1.BUY_REQ_NO,1,1)                                   '
                  + #13#10 + '  and    D.DEPT_CD      = rtrim(Str_replace(Substring(C1.BUY_REQ_NO,2,5),''-'', ''''))   '
                  + #13#10 + '  and    D.YR           = Substring(C1.BUY_REQ_NO,7,4)                                   '
                  + #13#10 + '  and    D.SEQ          = CONVERT(INTEGER, Substring(C1.BUY_REQ_NO,11,5))                '
                  + #13#10 + '  and    D.ASSET_CLS    = B.ASSET_CLS                                                    '
                  + #13#10 + '  and    D.MTR_CD       = B.MTR_CD                                                       '
                  + #13#10 + '  and    D.MTR_SUBCD    = B.MTR_SUBCD                                                    '
                  + #13#10 + '  and    C2.CNSLT_CLS   = C1.CNSLT_CLS                                                   '
                  + #13#10 + '  and    C2.DEPT_CD     = C1.DEPT_CD                                                     '
                  + #13#10 + '  and    C2.YR          = C1.YR                                                          '
                  + #13#10 + '  and    C2.SEQ         = C1.SEQ                                                         '
                  + #13#10 + '  and    E.VENDOR_CD    = A.VENDOR_CD                                                    ';
               if rdoDate.Checked then
                  begin
                     SQL.Text := SQL.Text
                        + #13#10 + ' and    A.CONT_DTE between ''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) + '''      '
                        + #13#10 + '                       and ''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + '''        ';
                  end
               else
                  begin
                     SQL.Text := SQL.Text
                        + #13#10 + ' and    A.PRC_CONT_CLS = ''' + StaticText3.Caption + '''                      '
                        + #13#10 + ' and    A.DEPT_CD      = ''' + ed1.Text + '''                      '
                        + #13#10 + ' and    A.YR           = ''' + spnYear.Text + '''                      '
                        + #13#10 + ' and    A.SEQ       between   ' + IntToStr(StrToIntDef(Trim(edtFSeq.Text), 0))
                        + #13#10 + '                        and   ' + IntToStr(StrToIntDef(Trim(edtTSeq.Text), 0));

                  end;
               SQL.Text := SQL.Text
                  + #13#10 + ' Group  By A.PRC_CONT_CLS, A.DEPT_CD,   A.YR, A.SEQ,              '
                  + #13#10 + '           A.EXP_NM,       A.MTR_CNT,   B.CONT_WAY_CD,            '
                  + #13#10 + '           A.CONT_DTE,     A.CONT_EDTE, C2.OCC_WRK_DTE ,          '
                  + #13#10 + '           A.VENDOR_CD, E.VENDOR_NM,   B.ACCT_CD                  '
                  + #13#10 + ' Order by A.CONT_DTE, A.PRC_CONT_CLS, A.DEPT_CD, A.YR, A.SEQ      ';

            end;
      end
   else
      begin                                       // 일반계약
         with GE3508R0.CDSet1 do
            begin
               Active := False;
               SQL.clear;
               //계약/납품지시공통 테이블을 조회한다.
               SQL.Text := SQL.Text
                  + #13#10 + ' SELECT  F.CONT_SEND_CD || F.DEPT_CD || F.YR || CONVERT(CHAR, F.SEQ)   APRCNUM            '
                  + #13#10 + '       , F.EXP_NM                                                      AEXPNM             '
                  + #13#10 + '       , F.MTR_CNT                                                     AMTRCNT            '
                  + #13#10 + '       , F.CONT_WAY_CD                                                 AWAYCD             '
                  + #13#10 + '       , F.CONT_DTE                                                    ADTE               '
                  + #13#10 + '       , F.OCC_WRK_DTE                                                 CNSLT_DTE          '
                  + #13#10 + '       , F.CONT_EDTE                                                   AEDTE              '
                  + #13#10 + '       , F.VENDOR_CD                                                   AVEN               '
                  + #13#10 + '       , F.VENDOR_NM                                                   AVENNM             '
                  + #13#10 + '       , F.ACCT_CD                                                     BACC               '
                  + #13#10 + '       , F.CONT_MONY                                                   CONT_MONY          '
                  // 계약금액 추가 (2006.03.09 수정 : 김준열)
                  + #13#10 + '       , SUM(F.MONY)                                                   DMONY              '
                  + #13#10 + '       , SUM(F.CNSLT_MONY)                                             CNSLT_MONY         '
                  + #13#10 + '       , SUM(F.BMONY)                                                  AMONY              '
                  + #13#10 + ' FROM(select A.CONT_SEND_CD, A.DEPT_CD, A.YR,A.SEQ                                        '
                  + #13#10 + '       , A.EXP_NM                                                                         '
                  + #13#10 + '       , A.MTR_CNT 				                                                                '
                  + #13#10 + '       , A.CONT_WAY_CD				                                                            '
                  + #13#10 + '       , A.CONT_DTE				                                                                '
                  + #13#10 + '       , A.CONT_MONY                                                   CONT_MONY          '
                  // 계약금액 추가 (2006.03.09 수정 : 김준열)
                  + #13#10 + '       , C2.OCC_WRK_DTE                                                                   '
                  + #13#10 + '       , A.CONT_EDTE				                                                              '
                  + #13#10 + '       , A.VENDOR_CD 				                                                              '
                  + #13#10 + '       , E.VENDOR_NM 				                                                              '
                  + #13#10 + '       , B.ACCT_CD 				                                                                '
                  + #13#10 + '       , D.MONY                                                                           '
                  + #13#10 + '       , C1.CNSLT_MONY                                                                    '
                  + #13#10 + '       , B.MONY                                                         BMONY             '
                  + #13#10 + '  from    GECDCMNT A                                                                      '
                  + #13#10 + '        , GECDDETT B                                                                      '
                  + #13#10 + '        , GECNSTDT C1                                                                     '
                  + #13#10 + '        , GECNSTCT C2                                                                     '
                  + #13#10 + '        , GEBRDEST D                                                                      '
                  + #13#10 + '        , GEVNDIFT E                                                                      '
                  + #13#10 + '  where  A.CONT_SEND_CD = B.CONT_SEND_CD                                                  '
                  + #13#10 + '  and    A.DEPT_CD      = B.DEPT_CD                                                       '
                  + #13#10 + '  and    A.YR           = B.YR                                                            '
                  + #13#10 + '  and    A.SEQ          = B.SEQ                                                           '
                  + #13#10 + '  and    C1.CNSLT_CLS   = Substring(A.CNSLT_NO,1,1)                                       '
                  + #13#10 + '  and    C1.DEPT_CD     = rtrim(Str_replace(Substring(A.CNSLT_NO,2,5), ''-'' , ''''))     '
                  + #13#10 + '  and    C1.YR          = Substring(A.CNSLT_NO,7,4)                                       '
                  + #13#10 + '  and    C1.SEQ         = CONVERT(INTEGER , Substring(A.CNSLT_NO, 11 ,5))                 '
                  + #13#10 + '  and    C1.ASSET_CLS   = B.ASSET_CLS                                                     '
                  + #13#10 + '  and    C1.MTR_CD      = B.MTR_CD                                                        '
                  + #13#10 + '  and    C1.MTR_SUBCD   = B.MTR_SUBCD                                                     '
//                + #13#10 + '  and    C1.LINE_NO     = B.LINE_NO                                                       '
//                2006-06-30 이주희씨 요청 계약 데이터 출력부분 누락건 발생(계약번호 : N-22BA-2005-497)
                  + #13#10 + '  and    D.BUY_CLS      = Substring(C1.BUY_REQ_NO, 1, 1)                                  '
                  + #13#10 + '  and    D.DEPT_CD      = rtrim(Str_replace(Substring(C1.BUY_REQ_NO, 2, 5),''-'', ''''))  '
                  + #13#10 + '  and    D.YR           = Substring(C1.BUY_REQ_NO, 7,4)                                   '
                  + #13#10 + '  and    D.SEQ          = CONVERT(INTEGER , Substring(C1.BUY_REQ_NO, 11, 5))              '
                  + #13#10 + '  and    D.ASSET_CLS    = B.ASSET_CLS                                                     '
                  + #13#10 + '  and    D.MTR_CD       = B.MTR_CD                                                        '
                  + #13#10 + '  and    D.MTR_SUBCD    = B.MTR_SUBCD                                                     '
                  + #13#10 + '  and    C2.CNSLT_CLS   = C1.CNSLT_CLS                                                    '
                  + #13#10 + '  and    C2.DEPT_CD     = C1.DEPT_CD                                                      '
                  + #13#10 + '  and    C2.YR          = C1.YR                                                           '
                  + #13#10 + '  and    C2.SEQ         = C1.SEQ                                                          '
                  + #13#10 + '  and    E.VENDOR_CD    = A.VENDOR_CD                                                     '
                  + #13#10 + '  and    A.NAT_YN       = ''' + IntToStr(rdoCont.ItemIndex + 1) + '''                         ';
               if rdoDate.Checked then
                  begin
                     SQL.Text := SQL.Text
                        + #13#10 + ' and    A.CONT_DTE between ''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) + '''             '
                        + #13#10 + '                       and ''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + '''               ';
                     SQL.Text := SQL.Text
                        + #13#10 + '        ) F                                                                             ';
                  end
               else
                  begin
                     SQL.Text := SQL.Text
                        + #13#10 + ' and    A.CONT_SEND_CD = ''' + StaticText3.Caption + '''                                  '
                        + #13#10 + ' and    A.DEPT_CD      = ''' + ed1.Text + '''                                  '
                        + #13#10 + ' and    A.YR           = ''' + spnYear.Text + '''                                  '
                        + #13#10 + ' and    A.SEQ       between   ' + IntToStr(StrToIntDef(Trim(edtFSeq.Text), 0))
                        + #13#10 + '                        and   ' + IntToStr(StrToIntDef(Trim(edtTSeq.Text), 0));
                     SQL.Text := SQL.Text
                        + #13#10 + '        ) F                                                                             ';
                  end;

               SQL.Text := SQL.Text
                  + #13#10 + ' Group  By F.CONT_SEND_CD, F.DEPT_CD ,  F.YR , F.SEQ,                                  '
                  + #13#10 + '           F.EXP_NM  ,      F.MTR_CNT  ,  F.CONT_WAY_CD,                               '
                  + #13#10 + '           F.CONT_DTE  ,    F.CONT_EDTE, F.OCC_WRK_DTE, F.CONT_MONY,                   '
                  + #13#10 + '           F.VENDOR_CD,  F.VENDOR_NM  ,   F.ACCT_CD                                    '
                  + #13#10 + ' Order by F.CONT_DTE , F.CONT_SEND_CD,  F.DEPT_CD , F.YR , F.SEQ                       ';
            end;
      end;
   Memo1.Lines.Text := GE3508R0.CDSet1.SQL.Text;
   GE3508R0.CDSet1.Open;
   GE3508R0.QRLabel3.Caption := '';
   if rdoDate.Checked then
      GE3508R0.QRLabel3.Caption := '기    간 : ' + DateToStr(dtpFrom.Date) +
         ' ~ ' + DateToStr(dtpTo.Date);

   if (GE3508R0.CDSet1.RecordCount > 0) then
      begin
         if Sender = Bbt_Excel then
            QryToExcel(GE3508R0.CDSet1, 1, '')
         else
            if Sender = btnPreview then
            GE3508R0.QuickRep1.Preview
         else
            GE3508R0.QuickRep1.Print;
      end
   else
      MessageBox(Self.Handle, '해당 자료가 없습니다.', '확인', MB_ICONINFORMATION);
   GE3508R0.CDSet1.Close;

   GE3508R0.Free;
end;

procedure TGE3508S0.rdoNumClick(Sender: TObject);
var
   bSelect: Boolean;
begin
   bSelect := (TRadioButton(Sender).Name = 'rdoNum') and (TRadioButton(Sender).Checked);
   Panel4.Visible := bSelect;
   Panel5.Visible := not (bSelect);

end;

procedure TGE3508S0.edtFSeqChange(Sender: TObject);
begin
   edtTSeq.Text := edtFSeq.Text;
end;

procedure TGE3508S0.FormDestroy(Sender: TObject);
begin
   GE3508S0 := nil;
end;

end.
