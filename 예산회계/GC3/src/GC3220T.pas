unit GC3220T;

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
   ExtCtrls,
   Mask,
   DBCtrls,
   Db,
   DBClient,
   ComCtrls,
   StdCtrls,
   Buttons,
   ADODB,
   Variants;

type
   TGC3220S = class(TForm)
      pn_input: TPanel;
      Label1: TLabel;
      Label10: TLabel;
      dtp_fisdte: TDateTimePicker;
      ed_hospi: TEdit;
      bbt_select: TBitBtn;
      Panel3: TPanel;
      bbt_exit: TBitBtn;
      pn_data: TPanel;
      DataSource1: TDataSource;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBEdit6: TDBEdit;
      DBEdit7: TDBEdit;
      DBEdit10: TDBEdit;
      DBEdit11: TDBEdit;
      DBEdit12: TDBEdit;
      DBEdit13: TDBEdit;
      Bevel1: TBevel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Bevel2: TBevel;
      Label21: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Bevel4: TBevel;
      Label30: TLabel;
      Bevel5: TBevel;
      DBEdit1: TDBEdit;
      Label11: TLabel;
      Label12: TLabel;
      Bevel7: TBevel;
      Bevel8: TBevel;
      Bevel9: TBevel;
      Label13: TLabel;
      Label14: TLabel;
      Label27: TLabel;
      DBEdit2: TDBEdit;
      DBEdit20: TDBEdit;
      bbt_Delete: TBitBtn;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_print: TBitBtn;
      DBEdit23: TDBEdit;
      DBEdit16: TDBEdit;
      DBEdit17: TDBEdit;
      DBEdit18: TDBEdit;
      DBEdit19: TDBEdit;
      DBEdit22: TDBEdit;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1UPDT_DTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1SVG_MONY1: TBCDField;
      CDSet1SVG_MONY2: TBCDField;
      CDSet1SVG_MONY3: TBCDField;
      CDSet1SVG_MONY4: TBCDField;
      CDSet1SVG_MONY5: TBCDField;
      CDSet1SVG_MONY6: TBCDField;
      CDSet1SVG_MONY7: TBCDField;
      CDSet1SVG_MONY8: TBCDField;
      CDSet1CASH_IN1: TBCDField;
      CDSet1CASH_IN2: TBCDField;
      CDSet1CASH_IN3: TBCDField;
      CDSet1CASH_IN4: TBCDField;
      CDSet1OG_SCHD_MONY1: TBCDField;
      CDSet1OG_SCHD_MONY2: TBCDField;
      CDSet1OG_SCHD_MONY3: TBCDField;
      CDSet1OG_SCHD_MONY4: TBCDField;
      CDSet1OG_SCHD_MONY5: TBCDField;
      CDSet1SVG_PLAN1: TBCDField;
      CDSet1SVG_PLAN2: TBCDField;
      CDSet1SVG_PLAN3: TBCDField;
      CDSet1SVG_PLAN4: TBCDField;
      CDSet1HOSPI: TStringField;
      CDSet1svg_tot: TFloatField;
      CDSet1cash_tot: TFloatField;
      CDSet1schd_tot: TFloatField;
      CDSet1plan_tot: TFloatField;
      CDSet1rslt_tot: TFloatField;
      dblcombx_hospi: TDBLookupComboBox;
      CDSet1FLAG: TStringField;
      Bevel6: TBevel;
      Label22: TLabel;
      Label23: TLabel;
      Bevel3: TBevel;
      Label26: TLabel;
      Label15: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      DBEdit14: TDBEdit;
      DBEdit15: TDBEdit;
      DBEdit25: TDBEdit;
      DBEdit24: TDBEdit;
      DBEdit26: TDBEdit;
      DBEdit21: TDBEdit;
      Label8: TLabel;
      DBEdit8: TDBEdit;
      CDSet1SVG_PLAN5: TBCDField;
      procedure FormShow(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure DBEdit10Change(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbt_newClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure bbt_deleteClick(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_exitClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dtp_fisdteChange(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
      function SelectProc2: LongInt;
   public
      { Public declarations }
   end;

var
   GC3220S: TGC3220S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3220B;

{$R *.DFM}

//  개요   : 일별자금운용계획에 자료가 없으면, 예금거래요약에서 필요데이터 Select하여 자료 Display

function TGC3220S.SelectProc2: LongInt;
var
   vtot_amt: variant;
   iLp: Integer;
   wADOQuery: TADOQuery;
   wFisDte: string;
begin
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wFisDte := FormatDateTime('YYYYMMDD', dtp_fisdte.Date);

   try
      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ''1''   KBN,                                                               '
            + '        CASE RTRIM(B.CCD) WHEN ''A'' THEN ''1.당좌예금 및 보통예금''               '
            + '                          WHEN ''B'' THEN ''1.당좌예금 및 보통예금''               '
            + '                          WHEN ''C'' THEN ''1.당좌예금 및 보통예금''               '
            + '                          WHEN ''Q'' THEN ''2.기업자유예금 및 기타''               '
            + '                          WHEN ''J'' THEN ''2.기업자유예금 및 기타''               '
            + '                          WHEN ''D'' THEN ''3.정기예금 및 정기적금''               '
            + '                          WHEN ''G'' THEN ''3.정기예금 및 정기적금''               '
            + '                          WHEN ''I'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''R'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''H'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''F'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''E'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''S'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''L'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''M'' THEN ''5.특정예금 및 증권''                   '
            + '                          WHEN ''N'' THEN ''5.특정예금 및 증권''                   '
            + '                          WHEN ''O'' THEN ''5.특정예금 및 증권''                   '
            + '                          WHEN ''U'' THEN ''6.단기매매증권 및 투자유가증권''       '
            + '                          WHEN ''V'' THEN ''6.단기매매증권 및 투자유가증권''       '
            + '                          WHEN ''P'' THEN ''7.기업자유예금''                       '
            + '                          WHEN ''K'' THEN ''8.기타''                               '
            + '                          ELSE ''9.기타'' END TITLE,                               '
            + '        SUM(ISNULL(A.TOT_SUM,0))                TOT_AMT                            '
            + '   FROM CCCODEST B,                                                                '
            + '       (                                                                           '
            + '         SELECT SVG_CD,                                                            '
            + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)   TOT_SUM                  '
            + '           FROM GCMSVDYT                                                           '
            + '          WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE)                 '
            + '             IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)      '
            + '                   FROM GCMSVDYT                                                   '
            + '                  WHERE FIS_DTE <= ''' + wFisDte + '''                             '
            + '                  GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO )                   '
            + '       ) A                                                                         '
            + '  WHERE B.CCD      *= A.SVG_CD                                                     '
            + '    AND B.CODEGUBN  = ''108''                                                      '
            + '    AND B.CCD       > ''A''                                                        '
            + '  GROUP BY CASE RTRIM(B.CCD) WHEN ''A'' THEN ''1.당좌예금 및 보통예금''            '
            + '                          WHEN ''B'' THEN ''1.당좌예금 및 보통예금''               '
            + '                          WHEN ''C'' THEN ''1.당좌예금 및 보통예금''               '
            + '                          WHEN ''Q'' THEN ''2.기업자유예금 및 기타''               '
            + '                          WHEN ''J'' THEN ''2.기업자유예금 및 기타''               '
            + '                          WHEN ''D'' THEN ''3.정기예금 및 정기적금''               '
            + '                          WHEN ''G'' THEN ''3.정기예금 및 정기적금''               '
            + '                          WHEN ''I'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''R'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''H'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''F'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''E'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''S'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''L'' THEN ''4.기업금전신탁 및 기타''               '
            + '                          WHEN ''M'' THEN ''5.특정예금 및 증권''                   '
            + '                          WHEN ''N'' THEN ''5.특정예금 및 증권''                   '
            + '                          WHEN ''O'' THEN ''5.특정예금 및 증권''                   '
            + '                          WHEN ''U'' THEN ''6.단기매매증권 및 투자유가증권''       '
            + '                          WHEN ''V'' THEN ''6.단기매매증권 및 투자유가증권''       '
            + '                          WHEN ''P'' THEN ''7.기업자유예금''                       '
            + '                          WHEN ''K'' THEN ''8.기타''                               '
            + '                          ELSE ''9.기타'' END                                      '
            + ' UNION ALL                                                                         '
            + ' SELECT ''2''                       KBN,                                           '
            + '        ''1. 만기(해지)예금원금''   TITLE,                                         '
            + '        SUM(ISNULL(A.TOT_SUM,0))    TOT_AMT                                        '
            + '   FROM CCCODEST B,                                                                '
            + '       (                                                                           '
            + '         SELECT A.SVG_CD,                                                          '
            + '                ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0)   TOT_SUM                  '
            + '           FROM GCMSVDYT A, GCMSVMBT B                                             '
            + '          WHERE B.FUNDS_KND_CD = A.FUNDS_KND_CD                                    '
            + '            AND B.SVG_CD = A.SVG_CD                                                '
            + '            AND B.SEQNO  = A.SEQNO                                                 '
            + '            AND B.BNK_CD = A.BNK_CD                                                '
            + '            AND B.EDTE   = ''' + wFisDte + '''                                     '
            + '            AND (A.FUNDS_KND_CD + A.SVG_CD + A.BNK_CD + A.SEQNO + A.FIS_DTE)       '
            + '            IN ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)      '
            + '                   FROM GCMSVDYT                                                   '
            + '                  WHERE FIS_DTE <= ''' + wFisDte + '''                             '
            + '                  GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO )                   '
            + '       ) A                                                                         '
            + '  WHERE B.CCD      *= A.SVG_CD                                                     '
            + '    AND B.CODEGUBN  = ''108''                                                      '
            + '    AND B.CCD       > ''A''                                                        '
            + ' UNION ALL                                                                         '
            + ' select ''3''                      KBN,                                            '
            + '        ''1. 경비지출액''          TITLE,                                          '
            + '        ISNULL(SUM(D_MONY), 0)     TOT_AMT                                         '
            + '   FROM GCPSLPFT                                                                   '
            + '  WHERE FIS_DTE    = ''' + wFisDte + '''                                           '
            + '    AND SLP_CD     in (''2'')                                                      '
            + '    AND SLP_ACT_CD in (''3'')                                                      '
            + '  ORDER BY KBN, TITLE                                                              ';
         Open;

         vtot_amt := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         iLp := 0;
         while not eof do
         begin
            // 기타는 포함시키지 않음.
            if Copy(FieldByName('TITLE').AsString, 1, 1) = '9' then
            begin
               Next;
               Continue;
            end;

            vtot_amt[iLp] := FieldByName('TOT_AMT').AsString;
            Inc(iLp);
            Next;
         end;

         vtot_amt[1] := FloatToStr(StrToFloat(vtot_amt[1]) + StrToFloat(vtot_amt[6]));
         vtot_amt[3] := FloatToStr(StrToFloat(vtot_amt[3]) + StrToFloat(vtot_amt[7]) + StrToFloat(vtot_amt[8]));

         if RecordCount > 0 then
         begin
            if CDSet1.State = dsInActive then
               CDSet1.Open;
            CDSet1.Append;
            with CDSet1 do
            begin
               (*자금예치현황*)
               FieldByName('SVG_MONY1').Value := vtot_amt[0]; (*1.당좌예금 및 보통예금         : A,B,C           *)
               FieldByName('SVG_MONY2').Value := vtot_amt[1]; (*2.기업자유예금 및 기타         : P,Q,J,K         *)
               FieldByName('SVG_MONY3').Value := vtot_amt[2]; (*3.정기예금 및 정기적금         : D,G             *)
               FieldByName('SVG_MONY4').Value := vtot_amt[3]; (*4.기업금전신탁 및 기타         : I,R,H,F,E,S,K,L *)
               FieldByName('SVG_MONY5').Value := vtot_amt[4]; (*5.특정예금 및 증권             : M,N,O           *)
               FieldByName('SVG_MONY6').Value := vtot_amt[5]; (*6.단기매매증권 및 투자유가증권 : U, V            *)
               (*운영대상예금*)
               (* 자금예치현황의 1,2번금액의 합계로 수정 (04-11-29) *)
               FieldByName('CASH_IN1').Value := FloatToStr(StrToFloat(vtot_amt[0]) + StrToFloat(vtot_amt[1]));
               FieldByName('CASH_IN2').Value := 0;
               FieldByName('CASH_IN3').Value := 0;
               FieldByName('CASH_IN4').Value := vtot_amt[9];
               (*지출예정자금*)
               FieldByName('OG_SCHD_MONY1').Value := 0;
               FieldByName('OG_SCHD_MONY2').Value := 0;
               FieldByName('OG_SCHD_MONY3').Value := 0;
               FieldByName('OG_SCHD_MONY4').Value := 0;
               FieldByName('OG_SCHD_MONY5').Value := 0;
               (*여유자금운용방안*)
               FieldByName('SVG_PLAN1').Value := 0;
               FieldByName('SVG_PLAN2').Value := 0;
               FieldByName('SVG_PLAN3').Value := 0;
               FieldByName('SVG_PLAN4').Value := 0;
            end;
         end;
      end;

      Result := wADOQuery.RecordCount;

   finally
      wADOQuery.Destroy;
   end;
end;

procedure TGC3220S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet18.Close;
   GCCmnDMS.CDSet18.Open;
end;

procedure TGC3220S.FormShow(Sender: TObject);
begin
   dtp_fisdte.Date := StrToDate(gSysDate_1);
   ed_hospi.Text := gUserHospi;
end;

procedure TGC3220S.bbt_selectClick(Sender: TObject);
var
   rc: LongInt;
begin
   {
     if Trim(ed_hospi.Text) = '' then begin
       MessageDlg('사업장을 입력하십시오', mtInformation, [mbOK],0);
       ed_hospi.SetFocus;
       Abort;
     end;
   }

   try
      Screen.Cursor := crHourGlass;

      // 일별자금운영계획테이블의 해당일자에 저장된 내역조회*)
      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT FIS_DTE	,	                                '
            + '        REGDTE  ,                                  '
            + '        REG_USR ,                                  '
            + '        UPDT_DTE,                                  '
            + '        UPDTPS  ,                                  '
            + '        ISNULL(SVG_MONY1,0)     SVG_MONY1,	        '
            + '        ISNULL(SVG_MONY2,0)     SVG_MONY2,	        '
            + '        ISNULL(SVG_MONY3,0)     SVG_MONY3,	        '
            + '        ISNULL(SVG_MONY4,0)     SVG_MONY4,	        '
            + '        ISNULL(SVG_MONY5,0)     SVG_MONY5,	        '
            + '        ISNULL(SVG_MONY6,0)     SVG_MONY6,	        '
            + '        ISNULL(SVG_MONY7,0)     SVG_MONY7,	        '
            + '        ISNULL(SVG_MONY8,0)     SVG_MONY8,	        '
            + '        ISNULL(CASH_IN1,0)      CASH_IN1,	        '
            + '        ISNULL(CASH_IN2,0)      CASH_IN2,	        '
            + '        ISNULL(CASH_IN3,0)      CASH_IN3,	        '
            + '        ISNULL(CASH_IN4,0)      CASH_IN4,	        '
            + '        ISNULL(OG_SCHD_MONY1,0) OG_SCHD_MONY1,	    '
            + '        ISNULL(OG_SCHD_MONY2,0) OG_SCHD_MONY2,	    '
            + '        ISNULL(OG_SCHD_MONY3,0) OG_SCHD_MONY3,	    '
            + '        ISNULL(OG_SCHD_MONY4,0) OG_SCHD_MONY4,     '
            + '        ISNULL(OG_SCHD_MONY5,0) OG_SCHD_MONY5,    	'
            + '        ISNULL(SVG_PLAN1,0)     SVG_PLAN1,	        '
            + '        ISNULL(SVG_PLAN2,0)     SVG_PLAN2,	        '
            + '        ISNULL(SVG_PLAN3,0)     SVG_PLAN3,	        '
            + '        ISNULL(SVG_PLAN4,0)     SVG_PLAN4,         '
            + '        ISNULL(SVG_PLAN5,0)     SVG_PLAN5,         '
            + '        HOSPI,	                                    '
            + '        '' ''                   FLAG 	            '
            + '   FROM GCMNOPPT                                   '
            + '  WHERE FIS_DTE = ''' + FormatDateTime('YYYYMMDD', dtp_fisdte.Date) + ''''
            + '    AND HOSPI LIKE rtrim(''' + ed_hospi.Text + ''') + ''%'' ';
         Open;

         if EOF then
         begin
            (*SelectProc2 - 예금거래에서 Select하여 일별자금운영계획을 위한 기본자료 Display*)
            rc := SelectProc2;

            if rc <= 0 then
            begin
               MessageDlg('자료가 없습니다.' + IntToStr(rc), mtWarning, [mbOK], 0);
               CDSet1.Close;
               Abort;
            end;
         end;
      end;

      DBEdit11.SetFocus;
      if ed_hospi.Text <> '' then
      begin
         (*Data가 있을 경우는 삭제.저장,출력버튼 Enable*)
         bbt_Save.Enabled := True;
         bbt_Delete.Enabled := True;
         bbt_Print.Enabled := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3220S.DBEdit10Change(Sender: TObject);
begin
   //기본값은 '0'
   if Trim(TDBEdit(Sender).Text) = '' then
      TDBEdit(Sender).Text := '0'
end;

procedure TGC3220S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //계산Field에 값 구하기
   with CDSet1 do
   begin
      FieldByName('svg_tot').Value := FieldByName('SVG_MONY1').Value +
         FieldByName('SVG_MONY2').Value +
         FieldByName('SVG_MONY3').Value +
         FieldByName('SVG_MONY4').Value +
         FieldByName('SVG_MONY5').Value +
         FieldByName('SVG_MONY6').Value;

      FieldByName('cash_tot').Value := FieldByName('CASH_IN1').Value +
         FieldByName('CASH_IN2').Value +
         FieldByName('CASH_IN3').Value +
         FieldByName('CASH_IN4').Value;

      FieldByName('schd_tot').Value := FieldByName('OG_SCHD_MONY1').Value +
         FieldByName('OG_SCHD_MONY2').Value +
         FieldByName('OG_SCHD_MONY3').Value +
         FieldByName('OG_SCHD_MONY4').Value +
         FieldByName('OG_SCHD_MONY5').Value;

      FieldByName('rslt_tot').Value := FieldByName('CASH_TOT').Value -
         FieldByName('SCHD_TOT').Value;

      FieldByName('plan_tot').Value := FieldByName('SVG_PLAN1').Value +
         FieldByName('SVG_PLAN2').Value +
         FieldByName('SVG_PLAN3').Value +
         FieldByName('SVG_PLAN4').Value;
   end;
end;

procedure TGC3220S.bbt_newClick(Sender: TObject);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
      if MessageDlg('수정자료를 저장하시겠습니까', mtConfirmation, [mbYes] + [mbNO], 0) = mrYes then
         bbt_saveClick(Sender);

   dtp_fisdte.SetFocus;
   CDSet1.Close;
end;

procedure TGC3220S.bbt_saveClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   try
      with CDSet1 do
      begin
         DisableControls;
         First;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GCMNOPPT '
                  + ' (    FIS_DTE         '
                  + '    , REGDTE          '
                  + '    , REG_USR         '
                  + '    , SVG_MONY1       '
                  + '    , SVG_MONY2       '
                  + '    , SVG_MONY3       '
                  + '    , SVG_MONY4       '
                  + '    , SVG_MONY5       '
                  + '    , SVG_MONY6       '
                  + '    , SVG_MONY7       '
                  + '    , SVG_MONY8       '
                  + '    , CASH_IN1        '
                  + '    , CASH_IN2        '
                  + '    , CASH_IN3        '
                  + '    , CASH_IN4        '
                  + '    , OG_SCHD_MONY1   '
                  + '    , OG_SCHD_MONY2   '
                  + '    , OG_SCHD_MONY3   '
                  + '    , OG_SCHD_MONY4   '
                  + '    , OG_SCHD_MONY5   '
                  + '    , SVG_PLAN1       '
                  + '    , SVG_PLAN2       '
                  + '    , SVG_PLAN3       '
                  + '    , SVG_PLAN4       '
                  + '    , SVG_PLAN5       '
                  + '    , HOSPI    )      '
                  + ' VALUES               '
                  + '  (   rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    , ''' + gSysDate + ''''
                  + '    , rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY1').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY2').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY3').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY4').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY5').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY6').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY7').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_MONY8').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('CASH_IN1').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('CASH_IN2').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('CASH_IN3').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('CASH_IN4').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('OG_SCHD_MONY1').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('OG_SCHD_MONY2').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('OG_SCHD_MONY3').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('OG_SCHD_MONY4').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('OG_SCHD_MONY5').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_PLAN1').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_PLAN2').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_PLAN3').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_PLAN4').AsFloat)
                  + '    , ' + FloatToStr(FieldByName('SVG_PLAN5').AsFloat)
                  + '    , rtrim(''' + FieldByName('HOSPI').AsString + ''') '
                  + ' ) ';

               SQLWriter(wQuery);

               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCMNOPPT  '
                  + '    set UPDT_DTE      = rtrim(''' + FieldByName('UPDT_DTE').AsString + ''')'
                  + '      , UPDTPS        = rtrim(''' + FieldByName('UPDTPS').AsString + ''')'
                  + '      , SVG_MONY1	    = ' + FloatToStr(FieldByName('SVG_MONY1').AsFloat)
                  + '      , SVG_MONY2	    = ' + FloatToStr(FieldByName('SVG_MONY2').AsFloat)
                  + '      , SVG_MONY3	    = ' + FloatToStr(FieldByName('SVG_MONY3').AsFloat)
                  + '      , SVG_MONY4	    = ' + FloatToStr(FieldByName('SVG_MONY4').AsFloat)
                  + '      , SVG_MONY5	    = ' + FloatToStr(FieldByName('SVG_MONY5').AsFloat)
                  + '      , SVG_MONY6	    = ' + FloatToStr(FieldByName('SVG_MONY6').AsFloat)
                  + '      , SVG_MONY7	    = ' + FloatToStr(FieldByName('SVG_MONY7').AsFloat)
                  + '      , SVG_MONY8     = ' + FloatToStr(FieldByName('SVG_MONY8').AsFloat)
                  + '      , CASH_IN1      = ' + FloatToStr(FieldByName('CASH_IN1').AsFloat)
                  + '      , CASH_IN2      = ' + FloatToStr(FieldByName('CASH_IN2').AsFloat)
                  + '      , CASH_IN3      = ' + FloatToStr(FieldByName('CASH_IN3').AsFloat)
                  + '      , CASH_IN4      = ' + FloatToStr(FieldByName('CASH_IN4').AsFloat)
                  + '      , OG_SCHD_MONY1 = ' + FloatToStr(FieldByName('OG_SCHD_MONY1').AsFloat)
                  + '      , OG_SCHD_MONY2 = ' + FloatToStr(FieldByName('OG_SCHD_MONY2').AsFloat)
                  + '      , OG_SCHD_MONY3 = ' + FloatToStr(FieldByName('OG_SCHD_MONY3').AsFloat)
                  + '      , OG_SCHD_MONY4 = ' + FloatToStr(FieldByName('OG_SCHD_MONY4').AsFloat)
                  + '      , OG_SCHD_MONY5 = ' + FloatToStr(FieldByName('OG_SCHD_MONY5').AsFloat)
                  + '      , SVG_PLAN1     = ' + FloatToStr(FieldByName('SVG_PLAN1').AsFloat)
                  + '      , SVG_PLAN2     = ' + FloatToStr(FieldByName('SVG_PLAN2').AsFloat)
                  + '      , SVG_PLAN3     = ' + FloatToStr(FieldByName('SVG_PLAN3').AsFloat)
                  + '      , SVG_PLAN4     = ' + FloatToStr(FieldByName('SVG_PLAN4').AsFloat)
                  + '      , SVG_PLAN5     = ' + FloatToStr(FieldByName('SVG_PLAN5').AsFloat)
                  + '  where FIS_DTE	      = rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    and HOSPI	        = rtrim(''' + FieldByName('HOSPI').AsString + ''') ';

               SQLWriter(wQuery);

               wQuery.ExecSQL;
            end;

            if not (CDSet1.State in [dsEdit, dsInsert]) then
               CDSet1.Edit;

            FieldByName('FLAG').AsString := ' ';
            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;
   CDSet1.EnableControls;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC3220S.CDSet1BeforePost(DataSet: TDataSet);
begin
   //등록자, 수정자 설정
   CDSet1.FieldByName('FIS_DTE').AsString := FormatDateTime('YYYYMMDD', dtp_fisdte.Date);
   CDSet1.FieldByName('HOSPI').AsString := Trim(ed_hospi.Text);

   if CDSet1.FieldByName('FLAG').AsString = 'I' then
      CDSet1.FieldByName('REG_USR').AsString := gUserId
   else
      if CDSet1.FieldByName('FLAG').AsString = 'U' then
      CDSet1.FieldByName('UPDTPS').AsString := gUserId;
end;

procedure TGC3220S.bbt_deleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCMNOPPT  '
            + '  where FIS_DTE  = ''' + CDSet1.FieldByName('FIS_DTE').AsString + ''''
            + '    and HOSPI    = ''' + CDSet1.FieldByName('HOSPI').AsString + '''';
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
   end;

   CDSet1.Delete;
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC3220S.ed_hospiChange(Sender: TObject);
begin
   dblCombx_hospi.KeyValue := ed_Hospi.Text;
   if ed_Hospi.Text = '' then
   begin
      bbt_Save.Enabled := False;
      bbt_Delete.Enabled := False;
      bbt_Print.Enabled := False;
   end;
end;

procedure TGC3220S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.text := dblCombx_hospi.KeyValue;
end;

procedure TGC3220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3220S := nil;
end;

procedure TGC3220S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3220S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      MessageDlg('수정된 내용을 저장후 출력하십시오', mtWarning, [mbOK], 0);
      Abort;
   end;

   try
      SCreen.Cursor := crHourGlass;

      GC3220R := TGC3220R.Create(Application);
      with GC3220R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.LInes.Text := DateToStr(dtp_fisdte.Date);
         QuickRep1.PreViewModal;
         Free;
      end;
      Application.ProcessMessages;

   finally
      SCreen.Cursor := crDefault;
   end;
end;

procedure TGC3220S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3220S.dtp_fisdteChange(Sender: TObject);
begin
   if CDSet1.State <> dsInActive then
      CDSet1.Close;
end;

procedure TGC3220S.CDSet1AfterClose(DataSet: TDataSet);
begin
   (*Data가 없을 경우는 삭제.저장,출력버튼 Disable*)
   bbt_Save.Enabled := False;
   bbt_Delete.Enabled := False;
   bbt_Print.Enabled := False;
end;

procedure TGC3220S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   CanClose := True;

   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + chr(13) +
         '변경된 내용을 저장하시겠습니까?',
         mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
         mrYes:
            begin
               bbt_SaveClick(Sender);
            end;
         mrCancel:
            begin
               CanClose := False;
               GC3220S.BringToFront;
               GC3220S.SetFocus;
            end;
      end;
   end;
end;

procedure TGC3220S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC3220S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

end.
