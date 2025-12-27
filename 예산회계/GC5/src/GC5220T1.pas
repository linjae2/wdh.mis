unit GC5220T1;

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
   myDialogs,
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   Db,
   ADODB,
   Variants;

type
   TGC5220S1 = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      qrex_moncnt: TQRExpr;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRLabel1: TQRLabel;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRLabel19: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel33: TQRLabel;
      qrb_bud_cd: TQRBand;
      QRLabel18: TQRLabel;
      qrb_acct: TQRBand;
      QRLabel17: TQRLabel;
      QRDBText11: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText15: TQRDBText;
      qrb_cost_unt: TQRBand;
      QRLabel16: TQRLabel;
      QRDBText10: TQRDBText;
      qrb_month: TQRBand;
      QRExpr1: TQRExpr;
      QRLabel15: TQRLabel;
      PageHeaderBand1: TQRBand;
      qrme_term: TQRMemo;
      ColumnHeaderBand1: TQRBand;
      QRLabel12: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      PageFooterBand1: TQRBand;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
      qrgup_month: TQRGroup;
      qrgup_Acct_Cd: TQRGroup;
      QRLabel22: TQRLabel;
      QRSysData2: TQRSysData;
      ChildBand1: TQRChildBand;
      QRLabel29: TQRLabel;
      QRExpr17: TQRExpr;
      QRExpr20: TQRExpr;
      QRDBText1: TQRDBText;
      CDSet1BUD_DTE: TStringField;
      CDSet1BUD_SEQ: TIntegerField;
      CDSet1FIS_YR: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1COST_UNT_NM: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1BUD_SEQNO: TIntegerField;
      CDSet1FIS_MONTH: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1BUD_REQ_NO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1AGRE_STEP: TStringField;
      CDSet1AGRENO: TIntegerField;
      CDSet1VENDOR: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ESTI_MONY: TBCDField;
      CDSet1USED_MONY: TBCDField;
      CDSet1TITLE: TStringField;
      CDSet2: TADOQuery;
      QRExpr15: TQRExpr;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      CDSet2ALLO_MONY: TBCDField;
      qrlbl_BudCDNM1: TQRLabel;
      qrlbl_BudCDNM2: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRSysData1: TQRSysData;
      CDSet3: TADOQuery;
      CDSet3ALLO_MONY: TBCDField;
      QRExpr12: TQRExpr;
      QRExpr13: TQRExpr;
      CDSet2BUDSUMMONY: TBCDField;
      procedure qrb_monthAfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure ColumnHeaderBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrgup_bud_cdBeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrlbl_VendorPrint(sender: TObject; var Value: string);
      procedure qrgup_cost_untBeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure FormShow(Sender: TObject);
      procedure qrb_cost_untAfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRDBText8Print(sender: TObject; var Value: string);
   private
      { Private declarations }
      fColHeaderPrn: Boolean;
      fBudSum: string;
      {
          fDEPT_BUD, fACCT_BUD, fTOT_BUD, fUSED_MONY: Double;
          fYR_BUD, fQ_BUD: Double;
          fRepCnt: Integer;
          fACCT_CD, fDEPT_CD: string;
          fmon1, fmon2, fdep1, fdep2, facc1, facc2, ftot1, ftot2: Double;
          fMIN_1, fMIN_2: Double;
          fMIN_ACCT_CD: Variant; // 편성구분이 '수익'인 경우 마이너스 처리해야 할 계정
          fMIN_CNT: Integer;
      }
   public
      st_Hospi, st_Budseqno, st_GlobAcctCD: string;

      procedure pc_getBudSum(st_Regdt1, st_Regdt2, st_acct,
         st_CostUnt, st_Budcd, st_Arge_step1, st_Arge_step2, st_Bud_seq, st_Bud_req_no: string);
      procedure pc_Bud_Display(st_CostUnt, st_Acct, st_Budcd: string);
   end;

var
   GC5220S1: TGC5220S1;

implementation

uses GCCommon,
   GC7DMT;

{$R *.DFM}

procedure TGC5220S1.pc_getBudSum(st_Regdt1, st_Regdt2, st_acct,
   st_CostUnt, st_Budcd, st_Arge_step1, st_Arge_step2, st_Bud_seq, st_Bud_req_no: string);
var
   st_Yr: string;
begin

   st_Yr := Copy(st_Regdt1, 1, 4);
   st_CostUnt := Trim(st_CostUnt) + '%';
   st_Acct := Trim(st_acct) + '%';
   st_Budcd := Trim(st_Budcd) + '%';

   fBudSum := '0';
   with self.CDSet3 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0))    ALLO_MONY                '
         + '           from GCBGEXTT                                                                                      '
         + '          where FIS_YR = ''' + st_Yr + '''                                                                        '
         + '            and COST_UNT like (CASE ''' + st_Acct + ''' WHEN ''12350%'' THEN ''' + gsBE + '''                         '
         + '                               ELSE ''' + st_CostUnt + ''' END)                                                   '
         + '            and BUD_CD   like ''' + st_Budcd + '''                                                               '
         + '            and ACCT_CD  like ''' + st_Acct + '''                                                         ';
      Open;

      if not isEmpty then
      begin
         fBudSum := FormatFloat('0', FieldByName('ALLO_MONY').AsFloat);
      end;

      Close;

   end;
end;

procedure TGC5220S1.pc_Bud_Display(st_CostUnt, st_Acct, st_Budcd: string);
var
   st_Yr, st_From, st_To: string;
   wS_MON: string;
   wE_MON: string;
   wS_DTE: string;
   wE_DTE: string;
begin
   st_Yr := Copy(CDSet1.FieldByName('BUD_DTE').AsString, 1, 4);
   st_CostUnt := Trim(st_CostUnt) + '%';
   st_Acct := Trim(st_Acct) + '%';
   st_Budcd := Trim(st_Budcd) + '%';
   st_From := '01';
   st_To := Copy(CDSet1.FieldByName('BUD_DTE').AsString, 5, 2);

   // 분기
   wS_MON := Format('%2.2d', [Trunc((StrToInt(st_From) - 1) / 3) * 3 + 1]);
   wE_MON := Format('%2.2d', [Trunc((StrToInt(st_To) - 1) / 3) * 3 + 3]);

   wS_DTE := st_Yr + wS_MON + '01';
   wE_DTE := st_Yr + wE_MON + '31';

   with self.CDSet2 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0))    ALLO_MONY,                '
         + '             convert(numeric(17,2),' + fBudSum + ' ) as BUDSUMMONY '
         + '           from GCBGEXTT                                                                                      '
         + '          where FIS_YR = ''' + st_Yr + '''                                                                        '
         + '            and COST_UNT like (CASE ''' + st_Acct + ''' WHEN ''12350%'' THEN ''' + gsBE + '''                         '
         + '                               ELSE ''' + st_CostUnt + ''' END)                                                   '
         + '            and BUD_CD   like ''' + st_Budcd + '''                                                               '
         + '            and ACCT_CD  like ''' + st_Acct + '''                                                                 ';

      {
          SQL.Text := ' select sum(isnull(a.ALLO_MONY,0))    ALLO_MONY,                                                              '
            + '        sum(isnull(b.ESTI_MONY,0))    ESTI_MONY,                                                              '
            + '        sum(isnull(c.BASE_BUD ,0))    BASE_BUD ,                                                              '
            + '        sum(isnull(d.ESTI_MONY,0))    Q_ESTI_MONY                                                             '
                    // 연간예산  사용가능액
          + '  from (                                                                                                      '
            + '         select FIS_YR  ,                                                                                     '
            + '                COST_UNT,                                                                                     '
            + '                BUD_CD  ,                                                                                     '
            + '                ACCT_CD ,                                                                                     '
            + '                sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0))    ALLO_MONY                '
            + '           from GCBGEXTT                                                                                      '
            + '          where FIS_YR = ''' + st_Yr + '''                                                                        '
            + '            and COST_UNT like (CASE ''' + st_Acct + ''' WHEN ''12350%'' THEN ''' + gsBE + '''                         '
            + '                               ELSE ''' + st_CostUnt + ''' END)                                                   '
            + '            and BUD_CD   like ''' + st_Budcd + '''                                                               '
            + '            and ACCT_CD  like ''' + st_Acct + '''                                                                 '
            + '          group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD                                                          '
            + '       ) a,                                                                                                   '
                    // 연간예산추산
          + '       (                                                                                                      '
            + '         select FIS_YR  ,                                                                                     '
            + '                COST_UNT,                                                                                     '
            + '                BUD_CD  ,                                                                                     '
            + '                ACCT_CD ,                                                                                     '
            + '                sum(ESTI_MONY)  ESTI_MONY                                                                     '
            + '           from GCBGAGRT                                                                                      '
            + '          where FIS_YR = ''' + st_Yr + '''                                                                        '
            + '            and COST_UNT like (CASE ''' + st_Acct + ''' WHEN ''12350%'' THEN ''' + gsBE + '''                         '
            + '                         ELSE ''' + st_CostUnt + ''' END)                                                         '
            + '            and BUD_CD   like ''' + st_Budcd + '''                                                               '
            + '            and ACCT_CD  like ''' + st_Acct + '''                                                                 '
            + '            and AGRE_STEP  = ''3''                                                                            '
            + '          group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD                                                          '
            + '       ) b,                                                                                                   '
                    // 분기예산  사용가능액
          + '       (                                                                                                      '
            + '         select FIS_YR  ,                                                                                     '
            + '                COST_UNT,                                                                                     '
            + '                BUD_CD  ,                                                                                     '
            + '                ACCT_CD ,                                                                                     '
            + '                sum(ISNULL(BASE_BUD,0) + ISNULL(ADD_BUD,0) + ISNULL(TRANS_BUD,0)) BASE_BUD                    '
            + '           from GCBGEXTT                                                                                      '
            + '          where FIS_YR = ''' + st_Yr + '''                                                                        '
            + '            and COST_UNT like (CASE ''' + st_Acct + ''' WHEN ''12350%'' THEN ''' + gsBE + '''                         '
            + '                         ELSE ''' + st_CostUnt + ''' END)                                                         '
            + '            and BUD_CD   like ''' + st_Budcd + '''                                                               '
            + '            and ACCT_CD  like ''' + st_Acct + '''                                                                 '
            + '            and FIS_MONTH between ''' + wS_MON + ''' AND ''' + wE_MON + '''                                           '
            + '          group by FIS_YR, COST_UNT, BUD_CD, ACCT_CD                                                          '
            + '       ) c,                                                                                                   '
                    // 분기예산추산
          + '       (                                                                                                      '
            + '         select FIS_YR  ,                                                                                     '
            + '                COST_UNT,                                                                                     '
            + '                BUD_CD  ,                                                                                     '
            + '                ACCT_CD ,                                                                                     '
            + '                sum(ESTI_MONY)  ESTI_MONY                                                                     '
            + '           from GCBGAGRT                                                                                      '
            + '          where FIS_YR = ''' + st_Yr + '''                                                                        '
            + '            and COST_UNT LIKE (CASE ''' + st_Acct + ''' WHEN ''12350%'' THEN ''' + gsBE + '''                         '
            + '                         ELSE ''' + st_CostUnt + ''' END)                                                         '
            + '            and BUD_CD   LIKE ''' + st_Budcd + '''                                                               '
            + '            and ACCT_CD  LIKE ''' + st_Acct + '''                                                                 '
            + '            and BUD_DTE  BETWEEN ''' + wS_DTE + ''' AND ''' + wE_DTE + '''                                            '
            + '            and AGRE_STEP  = ''3''                                                                            '
            + '          group by FIS_YR,COST_UNT,BUD_CD,ACCT_CD                                                             '
            + '       ) d                                                                                                    '
            + ' where a.FIS_YR    *= b.FIS_YR                                                                                '
            + '   and a.COST_UNT  *= b.COST_UNT                                                                              '
            + '   and a.BUD_CD    *= b.BUD_CD                                                                                '
            + '   and a.ACCT_CD   *= b.ACCT_CD                                                                               '
            + '   and a.FIS_YR    *= c.FIS_YR                                                                                '
            + '   and a.COST_UNT  *= c.COST_UNT                                                                              '
            + '   and a.BUD_CD    *= c.BUD_CD                                                                                '
            + '   and a.ACCT_CD   *= c.ACCT_CD                                                                               '
            + '   and a.FIS_YR    *= d.FIS_YR                                                                                '
            + '   and a.COST_UNT  *= d.COST_UNT                                                                              '
            + '   and a.BUD_CD    *= d.BUD_CD                                                                                '
            + '   and a.ACCT_CD   *= d.ACCT_CD                                                                               ';
      }

      Open;
   end;

end;

procedure TGC5220S1.qrb_monthAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   qrex_Moncnt.Reset;
end;

procedure TGC5220S1.ColumnHeaderBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fColHeaderPrn := True;                         // Flag변수 설정-컬럼헤더 출력
end;

procedure TGC5220S1.qrgup_bud_cdBeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if fColHeaderPrn then                          //컬럼 헤더 출력했으면 그룹헤더 출력하지 않음
   begin
      PrintBand := False;
      fColHeaderPrn := False;
   end;
end;

procedure TGC5220S1.qrlbl_VendorPrint(sender: TObject; var Value: string);
begin
   if CDSet1.FieldByName('LuVENDOR_CD').AsString = EmptyStr then
      Value := CDSet1.FieldByName('VENDOR').AsString
   else
      Value := CDSet1.FieldByName('LuVENDOR_CD').AsString;
end;

procedure TGC5220S1.qrgup_cost_untBeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   pc_Bud_Display(CDSet1.FieldByName('COST_UNT').AsString,
      CDSet1.FieldByName('ACCT_CD').AsString,
      CDSet1.FieldByName('BUD_CD').AsString);
end;

procedure TGC5220S1.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
end;

procedure TGC5220S1.qrb_cost_untAfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr15.Reset;

   QRExpr17.Reset;
   QRExpr20.Reset;

end;

procedure TGC5220S1.QRDBText8Print(sender: TObject; var Value: string);
var
   i: Integer;
begin
end;

end.
