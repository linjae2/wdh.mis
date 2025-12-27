unit GC2221B;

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
   Db,
   DBClient,
   quickrpt,
   Qrctrls,
   StdCtrls,
   ExtCtrls,
   ADODB,
   Variants;

type
   TGC2221R = class(TForm)
      QuickRep1: TQuickRep;
      ColumnHeaderBand1: TQRBand;
      Label1: TLabel;
      QRShape1: TQRShape;
      qrlbl_title: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_pre: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      qrlbl_hospi: TQRLabel;
      qrband_data: TQRBand;
      QRGroup1: TQRGroup;
      PageFooterBand1: TQRBand;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      qrlbl_acct_cdnm: TQRLabel;
      qrlbl_pre_amt: TQRLabel;
      qrlbl_pre_tot: TQRLabel;
      qrlbl_curr_tot: TQRLabel;
      qrlbl_curr_amt: TQRLabel;
      QRBand1: TQRBand;
      QRLabel4: TQRLabel;
      QRLabel1: TQRLabel;
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure qrlbl_curr_totPrint(sender: TObject; var Value: string);
   private
      f_Kbn: string;                              //이월결손금 or 이월이익잉여금 구분
      f_tot1, f_tot2: array[0..2] of Double;
      f_calc1, f_calc2: Double;
      f_old, iIdx: Integer;
      vseq, vtitle,
         vacct_cd, vacct_nm,
         vpre_amt, vcurr_amt: variant;
      rc: LongInt;
      { Private declarations }
   public
      function MakeData(AKbn, AFis_yr, AHospi: string): LongInt;
      { Public declarations }
   end;

var
   GC2221R: TGC2221R;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT;

{$R *.DFM}

function TGC2221R.MakeData(AKbn, AFis_yr, AHospi: string): LongInt;
var
   iLp: Integer;
   iseq: Integer;
   ADOQuery9: TADOQuery;
begin
   f_calc1 := 0;
   f_calc2 := 0;
   f_kbn := AKbn;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         (* gca_sel_gcsssmnt_9*)
         SQL.Clear;
         SQL.Text :=
            (* 전기이월결손금 (4820) *)
         '     SELECT ''1''               SEQ,                                                                                                                      '
            + '            (case when ''' + AKbn + '''=''1'' then ''처리전 결손금'' else ''처리전 이익잉여금'' end) TITLE,                                               '
            + '            A.ACCT_CD         ACCT_CD,                                                                                                                    '
            + '            ''전기이월 결손금'' ACCT_NM,                                                                                                                  '
            + '            sum((case when FIS_YR= convert(varchar, convert(int, ''' + AFis_yr + ''') -1) then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) PRE_AMT, '
            + '            sum((case when FIS_YR= ''' + AFis_yr + ''' then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) CURR_AMT                                    '
            + '      FROM  GCSSSMNT  A,  GCCACCTT  B                                                                                                                     '
            + '     WHERE  A.FIS_YR IN (''' + AFis_yr + ''', convert(varchar, convert(int, ''' + AFis_yr + ''') -1))                                                   '
            + '       AND  A.ACCT_CD = ''32211''                                                                                                                          '
            + '       AND  A.HOSPI LIKE isnull( rtrim(''' + AHospi + '''), ''%'')                                                                                        '
            + '       AND  A.ACCT_CD = B.ACCT_CD                                                                                                                         '
            + '       AND  A.MGTITEM1 IS NULL                                                                                                                            '
            + '       AND  A.MGTITEM2 IS NULL                                                                                                                            '
            + '       AND  A.MGTITEM3 IS NULL                                                                                                                            '
            + '   GROUP BY A.ACCT_CD, B.ACCT_NM                                                                                                                          '
            + ' UNION ALL                                                                                                                                                '
            (* 전기오류수정이익(4860), 전기오류수정손실(4870), 당기순이익(4890) *)
         + '   SELECT  ''1'' SEQ,                                                                                                                                      '
            + '            (case when ''' + AKbn + '''=''1'' then ''처리전 결손금'' else ''처리전 이익잉여금'' end) TITLE,                                                '
            + '            A.ACCT_CD         ACCT_CD,                                                                                                                     '
            + '            B.ACCT_NM         ACCT_NM,                                                                                                                     '
            + '            sum((case when FIS_YR = convert(varchar, convert(int, ''' + AFis_yr + ''') -1) then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) PRE_AMT, '
            + '            sum((case when FIS_YR = ''' + AFis_yr + '''  then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end )) CURR_AMT                                  '
            + '      FROM  GCSSSMNT  A,  GCCACCTT  B                                                                                                                      '
            + '     WHERE  A.FIS_YR IN (''' + AFis_yr + ''', convert(varchar, convert(int, ''' + AFis_yr + ''') -1))                                                    '
            + '       AND  A.ACCT_CD  IN (''32212'', ''32213'',''32219'')                                                                                                    '
            + '       AND  A.HOSPI LIKE isnull( rtrim(''' + AHospi + '''), ''%'')                                                                                         '
            + '       AND  A.ACCT_CD = B.ACCT_CD                                                                                                                          '
            + '       AND  A.MGTITEM1 IS NULL                                                                                                                             '
            + '       AND  A.MGTITEM2 IS NULL                                                                                                                             '
            + '       AND  A.MGTITEM3 IS NULL                                                                                                                             '
            + '  GROUP BY  A.ACCT_CD, B.ACCT_NM                                                                                                                           '
            + ' UNION ALL                                                                                                                                                '
            (* 이익준비금(4830),임의적립금이입액(4840), 기타법정적립금이입액(4850)
         + '    SELECT ''2'' SEQ,                                                                                                                                      '
         + '            (case when ''' + AKbn + '''=''1'' then ''결손금 처리액'' else ''이익잉여금 처리액'' end) TITLE,                                                '
         + '            A.ACCT_CD         ACCT_CD,                                                                                                                     '
         + '            B.ACCT_NM         ACCT_NM,                                                                                                                     '
         + '            sum((case when FIS_YR = convert(varchar, convert(int, ''' + AFis_yr  + ''') -1) then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) PRE_AMT, '
         + '            sum((case when FIS_YR = ''' + AFis_yr  + ''' then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) CURR_AMT                                    '
         + '      FROM  GCSSSMNT  A,  GCCACCTT  B                                                                                                                      '
         + '     WHERE  A.FIS_YR IN (''' + AFis_yr  + ''',  convert(varchar, convert(int, ''' + AFis_yr  + ''') -1))                                                   '
         + '       AND  A.ACCT_CD  IN (''4830'',''4840'', ''4850'')                                                                                                    '
         + '       AND  A.HOSPI LIKE isnull( rtrim(''' + AHospi + '''), ''%'')                                                                                         '
         + '       AND  A.ACCT_CD = B.ACCT_CD                                                                                                                          '
         + '       AND  A.MGTITEM1 IS NULL                                                                                                                             '
         + '       AND  A.MGTITEM2 IS NULL                                                                                                                             '
         + '       AND  A.MGTITEM3 IS NULL                                                                                                                             '
         + '  GROUP BY A.ACCT_CD, B.ACCT_NM                                                                                                                            '
         + ' UNION ALL
          *)
         + '     SELECT ''3'' SEQ,                                                                                                                                     '
            + '            (case when ''' + AKbn + '''=''1'' then ''차기이월 결손금'' else ''차기이월 이익잉여금'' end) TITLE,                                            '
            + '            A.ACCT_CD         ACCT_CD,                                                                                                                     '
            + '            B.ACCT_NM         ACCT_NM,                                                                                                                     '
            + '            sum((case when FIS_YR = convert(varchar, convert(int, ''' + AFis_yr + ''') -1) then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) PRE_AMT, '
            + '            sum((case when FIS_YR = ''' + AFis_yr + ''' then isnull(MC_SUM,0) - isnull(MD_SUM,0) else 0 end)) CURR_AMT                                    '
            + '      FROM  GCSSSMNT  A,  GCCACCTT  B                                                                                                                      '
            + '     WHERE  A.FIS_YR IN (''' + AFis_yr + ''', convert(varchar, convert(int, ''' + AFis_yr + ''') -1))                                                    '
            + '       AND  A.ACCT_CD  = ''32210''                                                                                                                          '
            + '       AND  A.HOSPI LIKE isnull( rtrim(''' + AHospi + '''), ''%'')                                                                                         '
            + '       AND  A.ACCT_CD = B.ACCT_CD                                                                                                                          '
            + '       AND  A.MGTITEM1 IS NULL                                                                                                                             '
            + '       AND  A.MGTITEM2 IS NULL                                                                                                                             '
            + '       AND  A.MGTITEM3 IS NULL                                                                                                                             '
            + '   GROUP BY A.ACCT_CD, B.ACCT_NM                                                                                                                           '
            + ' ORDER BY SEQ, ACCT_CD                                                                                                                                     ';

         Open;
         rc := RecordCount;
         Result := rc;

         if rc > 0 then
         begin
            vseq := VarArrayCreate([0, rc - 1], VarOleStr);
            vtitle := VarArrayCreate([0, rc - 1], VarOleStr);
            vacct_cd := VarArrayCreate([0, rc - 1], VarOleStr);
            vacct_nm := VarArrayCreate([0, rc - 1], VarOleStr);
            vpre_amt := VarArrayCreate([0, rc - 1], VarOleStr);
            vcurr_amt := VarArrayCreate([0, rc - 1], VarOleStr);

            First;
            iLp := 0;
            while not (EOF) do
            begin
               vseq[iLp] := FieldByName('SEQ').AsString;
               vtitle[iLp] := FieldByName('TITLE').AsString;
               vacct_cd[iLp] := FieldByName('ACCT_CD').AsString;
               vacct_nm[iLp] := FieldByName('ACCT_NM').AsString;
               vpre_amt[iLp] := FloatToStr(FieldByName('PRE_AMT').AsFloat);
               vcurr_amt[iLp] := FloatToStr(FieldByName('CURR_AMT').AsFloat);
               Inc(iLp);
               Next;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         MessageDlgTimer(E.Message);
         Result := 0;
         Exit;
      end;
   end;

   for iLp := 0 to rc - 1 do
   begin
      iseq := vseq[iLp];
      (*-------------------------------------------------
        각각 대분류 title별로 합계금액 구하기
        [0] := '처리전이익잉여금'
        [1] := '이익잉여금처리액'
        [2] := '차기이월이익잉여금'
      ---------------------------------------------------*)
      f_tot1[iseq - 1] := f_tot1[iseq - 1] + vpre_amt[iLp];
      f_tot2[iseq - 1] := f_tot2[iseq - 1] + vcurr_amt[iLp];
      //처리전이익잉여금일경우 수정후이월이익잉여금 계산
      if vseq[iLp] = 1 then
      begin
         if vacct_cd[iLp] = '32211' then          //전기이월 이익잉여금
         begin
            f_calc1 := f_calc1 + vpre_amt[iLp];
            f_calc2 := f_calc2 + vcurr_amt[iLp];
         end
         else
            if vacct_cd[iLp] = '32212' then       //전기오류수정이익
         begin
            f_calc1 := f_calc1 + vpre_amt[iLp];
            f_calc2 := f_calc2 + vcurr_amt[iLp];
         end
         else
            if vacct_cd[iLp] = '32213' then       //전기오류수정손실
         begin
            f_calc1 := f_calc1 - vpre_amt[iLp];
            f_calc2 := f_calc2 - vcurr_amt[iLp];
         end;
      end;                                        //end-if

   end;                                           //end-for

end;

procedure TGC2221R.QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
begin
   if iIdx >= rc then
   begin
      iIdx := 0;
      MoreData := False;
      Exit;
   end;

   MoreData := True;
   Inc(iIdx);

   qrlbl_pre_tot.Caption := '';
   qrlbl_curr_tot.Caption := '';
   qrlbl_pre_amt.Caption := '';
   qrlbl_curr_amt.Caption := '';

   if f_old <> vseq[iIdx - 1] then
   begin
      f_old := vseq[iIdx - 1];
      qrlbl_acct_cdnm.Caption := strPAD(vseq[iIdx - 1], 5, ' ', 'R') + vtitle[iIdx - 1];
      qrlbl_pre_tot.Caption := FormatFloat('#,##0', f_tot1[f_old - 1]);
      qrlbl_curr_tot.Caption := FormatFloat('#,##0', f_tot2[f_old - 1]);
      Dec(iIdx);
   end
   else
   begin
      if (vacct_cd[iIdx - 1] = '32219') and
         ((f_calc1 <> 0) or (f_calc2 <> 0)) then
      begin
         if f_kbn = '1' then
            qrlbl_acct_cdnm.Caption := '            ' + '수정후 이월결손금'
         else
            qrlbl_acct_cdnm.Caption := '            ' + '수정후 이월이익잉여금';
         qrlbl_pre_amt.Caption := FormatFloat('#,##0', f_calc1);
         qrlbl_curr_amt.Caption := FormatFloat('#,##0', f_calc2);
         f_calc1 := 0;
         f_calc2 := 0;
         Dec(iIdx);
      end
      else
      begin
         qrlbl_acct_cdnm.Caption := '  ' + strPAD(vacct_cd[iIdx - 1], 10, ' ', 'R') + vacct_nm[iIdx - 1];
         qrlbl_pre_amt.Caption := FormatFloat('#,##0', vpre_amt[iIdx - 1]);
         qrlbl_curr_amt.Caption := FormatFloat('#,##0', vcurr_amt[iIdx - 1]);
      end;
   end;

end;

procedure TGC2221R.FormCreate(Sender: TObject);
var
   i: Integer;
begin
   for i := 0 to 2 do
   begin
      f_tot1[i] := 0;
      f_tot2[i] := 0;
   end;
   f_calc1 := 0;
   f_calc2 := 0;
   f_old := 0;
   iIdx := 0;
end;

procedure TGC2221R.qrlbl_curr_totPrint(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

end.
