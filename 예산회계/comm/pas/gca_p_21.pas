unit gca_p_21;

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
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ComObj,
   ADODB,
   DBClient,
   DBCtrls,
   Mask,
   Clipbrd,
   Variants,
   Gauges;

(*월결산 작업*)
function MonthClose_proc(AFisYR: string; AHospi: Variant; AToMM, AHospiCnt: Integer; i_Gauge: TGauge; i_Label: TLabel): Integer;
(*년 이월결산 처리*)
function YearClose_proc(AFisYR, AHospi: string; AHospiCnt: Integer; AHospi_Lst: Variant; i_Gauge: TGauge; i_Label: TLabel): Integer;

(*차감대상계정의 MSTER_CD계정금액 차감 *)
function calc_listamt(w_curr_yr, w_kbn, w_curr_tmonth, w_hospi, w_levl: string; Acnt: Integer): Integer;

function gca_p_saveGCMDSUMT(i_fis_yr: string;
   i_hospi: string;
   i_kbn: string;
   i_Gauge: TGauge;
   i_Label: TLabel): LongInt;

// 대차대조표,손익계산서 계정식
function gca_p_selGCMDSUMT2(
   ikbn: string;
   icurr_yr: string;
   icurr_tmonth: string;
   ilevel: string;
   ihospi: string;
   var d_inY: Variant;
   var d_cd_plac: Variant;
   var d_acct_bln: Variant;
   var d_mster_cd: Variant;
   var d_acct_cd: Variant;
   var d_acct_cdnm: Variant;
   var d_levl: Variant;
   var d_pre1: Variant;
   var d_pre2: Variant;
   var d_curr1: Variant;
   var d_curr2: Variant;
   var d_add: Variant;
   var d_dis: Variant;
   var c_inY: Variant;
   var c_cd_plac: Variant;
   var c_acct_bln: Variant;
   var c_mster_cd: Variant;
   var c_acct_cd: Variant;
   var c_acct_cdnm: Variant;
   var c_levl: Variant;
   var c_pre1: Variant;
   var c_pre2: Variant;
   var c_curr1: Variant;
   var c_curr2: Variant;
   var c_add: Variant;
   var c_dis: Variant): LongInt;

// 대차대조표,손익계산서 보고식
function gca_p_selGCMDSUMT1(
   ikbn: string;
   icurr_yr: string;
   icurr_tmonth: string;
   ilevel: string;
   ihospi: string;
   var oinY: Variant;
   var ocd_plac: Variant;
   var oacct_bln: Variant;
   var omster_cd: Variant;
   var oacct_cd: Variant;
   var oacct_cdnm: Variant;
   var olevl: Variant;
   var opre1: Variant;
   var opre2: Variant;
   var ocurr1: Variant;
   var ocurr2: Variant;
   var oadd: Variant;
   var odis: Variant): LongInt;

function gca_p_updGCMDSLIP(iregdte: string;       // 가전표등록일자
   ifis_dte: string;                              // 가전표지출예정일자
   islp_cd: string;                               // 가전표코드
   iseqno: string;                                // 가전표일련번호
   islp_act_cd: string;                           // 가전표처리단계
   iuserid: string;                               // 수정자
   iexenm: string): Integer;                      // 실행프로그램

var
   (*재무제표 출력용 전역 변수*)
   w_acct_cd: Variant;
   w_mster_cd: Variant;
   w_pre_dsum: Variant;
   w_pre_csum: Variant;
   w_curr_dsum: Variant;
   w_curr_csum: Variant;

   r_inY: Variant;
   r_cd_plac: Variant;
   r_acct_bln: Variant;
   r_mster_cd: Variant;
   r_acct_cd: Variant;
   r_acct_cdnm: Variant;
   r_levl: Variant;
   r_pre1: Variant;
   r_pre2: Variant;
   r_curr1: Variant;
   r_curr2: Variant;
   r_add: Variant;
   r_dis: Variant;

   w_userid: string; // 등록자
   w_dept_cd: string; // 작성부서
   w_cost_unt: string; // 신청부서
   w_fis_yr: string; // 년도
   w_fis_month: string; // 월
   w_fis_dte: string; // 회계일자
   w_slpno: string; // 전표번호
   w_hospi: string; // 사업장
   w_title: string; // 품명
   w_ave_prc: string; // 불출결의금액
   w_ave_return: string; // 잉여약품반납액
   w_ave_return1: string; // 도매상반납액
   w_rowno: string; // 행전표
   w_calc_ave: string; // 불출계산액
   w_dept_cd_prc: string; // 불출부서 (04-12-07)

   w_py_dt,
      w_part,
      w_regdte,
      w_check_row,
      w_check_amt,
      w_state,
      w_acct_nm,
      w_cd_yn,
      w_ac_amt,
      w_ac_row,
      w_cc_acct,
      w_cc_amt,
      w_cc_row,
      w_dd_acct,
      w_dd_amt,
      w_dd_row,
      w_bud_agre_no,
      w_slp_act_cd: string;

implementation

uses
   GCCmnDMT,
   GCCommon,
   mUtils;

(*월결산 작업*)

function MonthClose_proc(AFisYR: string; AHospi: Variant; AToMM, AHospiCnt: Integer; i_Gauge: TGauge; i_Label: TLabel): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liCnt: Integer;
   lvAcct_cd: Variant;
   liInx, liJnx, liMM: Integer;
   lfDincome, lfCincome: Double;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do begin
         LockType := ltBatchOptimistic;
         Close;
         SQL.Clear;
         lsStep := '재무상태표 당기순이익계정의 상위계정 조회';
         i_Label.Caption := lsStep;
         i_Label.Update;
         i_Gauge.AddProgress(1);

         SQL.Text := ' select AA.ACCT_CD   SUP_ACCT                                                   '
            + '  from GCCACCTT AA, GCCACCTT_CON BB                                             '
            + ' where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) '
            + '   and BB.ACCT_CD = ''' + CURRENT_PROFIT_ACCT + '''                                                   ';

         SQLWriter(ADOQuery9, True);

         Open;

         liCnt := RecordCount;
         if liCnt = 0 then begin
            MessageDlgTimer('재무상태표 당기순이익계정의 상위계정 조회자료가 없습니다.');
            Exit;
         end;

         lvAcct_cd := VarArrayCreate([0, liCnt - 1], VarOleStr);
         First;
         liCnt := 0;
         while not (EOF) do begin
            lvAcct_cd[liCnt] := FieldByName('SUP_ACCT').AsString;
            inc(liCnt);
            Next;
         end;

         i_Label.Caption := lsStep;
         i_Label.Update;
         i_Gauge.AddProgress(1);

         i_Gauge.MaxValue := i_Gauge.Progress + (AHospiCnt * AToMM) * 19;

         (* 사업장별로 가결산 처리함 *)
         for liInx := 0 to AHospiCnt - 1 do begin
            (* 월 증가 for-loop *)
            for liMM := 1 to AToMM do begin
               lfDincome := 0;
               lfCincome := 0;

               Close;
               SQL.Clear;
               lsStep := '사업장에 해당월에 발생내역이 있는지 체크';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 1

               SQL.Text := ' SELECT COUNT(1)  CNT                                 '
                  + '  FROM GCMDSUMT                                       '
                  + ' WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '   AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '   AND HOSPI     = ''' + AHospi[liInx] + '''';

               SQLWriter(ADOQuery9, True);

               Open;

               if RecordCount = 0 then
                  continue; (* 해당사업장에 해당월에 거래가 없으면 다음월 처리 *)

               Close;
               SQL.Clear;
               lsStep := '기존 당기순이익 계정이 있는지 여부 체크';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 2

               SQL.Text := ' SELECT isnull(MD_SUM, 0)  MD_SUM,  isnull(MC_SUM,0) MC_SUM  '
                  + '  FROM  GCMDSUMT                                             '
                  + ' WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '   AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '   AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '   AND ACCT_CD   = ''' + CURRENT_PROFIT_ACCT + '''                          '
                  + '   AND MGTITEM1 IS NULL                               '
                  + '   AND MGTITEM2 IS NULL                               '
                  + '   AND MGTITEM3 IS NULL                               ';

               SQLWriter(ADOQuery9, True);

               Open;

               if RecordCount > 0 then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end;

               if (lfDincome <> 0) or (lfCincome <> 0) then begin
                  (*대차대조표 기존당기순이익 금액을
                    당기순이익계정부터 상위계정까지 기존당기순이익만큼 금액 차감함 *)

                  i_Gauge.MaxValue := i_Gauge.MaxValue + liCnt;
                  for liJnx := 0 to liCnt - 1 do begin
                     Close;
                     SQL.Clear;
                     lsStep := lvAcct_cd[liJnx] + ' 계정에서 기존 당기순이익 금액 차감 ';
                     i_Label.Caption := lsStep;
                     i_Label.Update;
                     i_Gauge.AddProgress(1);

                     SQL.Text := ' UPDATE GCMDSUMT                                       '
                        + '    SET MD_SUM = isnull(MD_SUM,0) - ' + FloatToStr(lfDincome)
                        + '       ,MC_SUM = isnull(MC_SUM,0) - ' + FloatToStr(lfCincome)
                        + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                        + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                        + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                        + '    AND ACCT_CD   = ''' + lvAcct_cd[liJnx] + ''''
                        + '    AND MGTITEM1 IS NULL                               '
                        + '    AND MGTITEM2 IS NULL                               '
                        + '    AND MGTITEM3 IS NULL                               ';

                     SQLWriter(ADOQuery9, True);

                     ExecSQL;
                  end;
               end;

               lfDincome := 0;
               lfCincome := 0;
               Close;
               SQL.Clear;
               lsStep := IntToStr(liMM) + '월 당기순이익 재계산 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 3

               SQL.Text := ' SELECT isnull(SUM((case when ACCT_CD = ''10000'' then MC_SUM else MD_SUM * -1 end )),0)  MD_SUM, '
                  + '               isnull(SUM((case when ACCT_CD = ''10000'' then MD_SUM else MC_SUM * -1 end )),0)  MC_SUM  '
                  + '   FROM GCMDSUMT                                         '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND ACCT_CD IN (''10000'',''20000'',''30000'')       '
                  + '    AND MGTITEM1 IS NULL                                 '
                  + '    AND MGTITEM2 IS NULL                                 '
                  + '    AND MGTITEM3 IS NULL                                 ';

               SQLWriter(ADOQuery9, True);

               Open;

               if RecordCount > 0 then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end;

               if (lfDincome <> 0) or (lfCincome <> 0) then begin
                  (*대차대조표 재계산 당기순이익 금액을
                    당기순이익계정부터 상위계정까지 재계산 당기순이익만큼 금액 가산함 *)
                  i_Gauge.MaxValue := i_Gauge.MaxValue + (liCnt * 2);
                  for liJnx := 0 to liCnt - 1 do begin
                     Close;
                     SQL.Clear;
                     lsStep := lvAcct_cd[liJnx] + ' 계정 존재 체크 ';
                     i_Label.Caption := lsStep;
                     i_Label.Update;
                     i_Gauge.AddProgress(1);
                     SQL.Text := ' SELECT COUNT(1) CNT  FROM GCMDSUMT                    '
                        + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                        + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                        + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                        + '    AND ACCT_CD   = ''' + lvAcct_cd[liJnx] + ''''
                        + '    AND MGTITEM1 IS NULL                               '
                        + '    AND MGTITEM2 IS NULL                               '
                        + '    AND MGTITEM3 IS NULL                               ';

                     SQLWriter(ADOQuery9, True);

                     Open;
                     if FieldByName('CNT').AsInteger = 0 then begin
                        Close;
                        SQL.Clear;
                        lsStep := lvAcct_cd[liJnx] + ' 계정에 재계산 당기순이익 금액 가산 -등록 ';
                        i_Label.Caption := lsStep;
                        i_Label.Update;
                        i_Gauge.AddProgress(1);
                        SQL.Text := ' INSERT INTO GCMDSUMT(FIS_YR,                            '
                           + '                      FIS_MONTH,                         '
                           + '                      HOSPI    ,                         '
                           + '                      ACCT_CD  ,                         '
                           + '                      MD_SUM   ,                         '
                           + '                      MC_SUM   )                         '
                           + '              VALUES( ''' + AFisYR + ''''
                           + '                    , ''' + Format('%2.2d', [liMM]) + ''''
                           + '                    , ''' + AHospi[liInx] + ''''
                           + '                    , ''' + lvAcct_cd[liJnx] + ''''
                           + '                    , ' + FloatToStr(lfDincome)
                           + '                    , ' + FloatToStr(lfCincome) + ' )';

                        SQLWriter(ADOQuery9, True);

                        ExecSQL;
                     end
                     else begin
                        Close;
                        SQL.Clear;
                        lsStep := lvAcct_cd[liJnx] + ' 계정에 재계산 당기순이익 금액 가산 -수정  ';
                        i_Label.Caption := lsStep;
                        i_Label.Update;
                        i_Gauge.AddProgress(1);
                        SQL.Text := ' UPDATE GCMDSUMT                                                   '
                           + '    SET MD_SUM = isnull(MD_SUM,0) + ' + FloatToStr(lfDincome)
                           + '       ,MC_SUM = isnull(MC_SUM,0) + ' + FloatToStr(lfCincome)
                           + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                           + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                           + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                           + '    AND ACCT_CD   = ''' + lvAcct_cd[liJnx] + ''''
                           + '    AND MGTITEM1 IS NULL                               '
                           + '    AND MGTITEM2 IS NULL                               '
                           + '    AND MGTITEM3 IS NULL                               ';

                        SQLWriter(ADOQuery9, True);

                        ExecSQL;
                     end;
                  end;
               end;

               (*
                  사업이익의 차변합계(당월감소)= 사업수익차변금액(당월감소) - 사업비용대변금액(당월감소)
                  사업이익의 대변합계(당월증가)= 사업수익대변금액(당월증가) - 사업비용차변금액(당월증가)
                  따라서 계정구분이 5(비용)이면 -1을 곱하여준다
               *)
               lfDincome := 0;
               lfCincome := 0;

               Close;
               SQL.Clear;
               lsStep := '사업이익금액 재계산금액 조회';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 4
               SQL.Text := ' SELECT ISNULL(SUM((CASE WHEN B.ACCT_BLN = 5 THEN SUM(A.MC_SUM)*-1 ELSE SUM(A.MD_SUM) END)), 0)  MD_SUM, '
                  + '        ISNULL(SUM((CASE WHEN B.ACCT_BLN = 5 THEN SUM(A.MD_SUM)*-1 ELSE SUM(A.MC_SUM) END)), 0)  MC_SUM  '
                  + '   FROM GCMDSUMT A, GCCACCTT B                          '
                  + '  WHERE A.FIS_YR    = ''' + AFisYR + ''''
                  + '    AND A.FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + '    AND A.HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND A.ACCT_CD IN (''40000'',''50000'')              '
                  + '    AND A.ACCT_CD = B.ACCT_CD                           '
                  + '    AND A.MGTITEM1 IS NULL                              '
                  + '    AND A.MGTITEM2 IS NULL                              '
                  + '    AND A.MGTITEM3 IS NULL                              '
                  + ' GROUP BY B.ACCT_BLN                                    ';

               SQLWriter(ADOQuery9, True);

               Open;

               if (FieldByName('MD_SUM').AsFloat <> 0) or (FieldByName('MC_SUM').AsFloat <> 0) then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end;

               Close;
               SQL.Clear;
               lsStep := '의료이익 계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 5
               SQL.Text := ' SELECT COUNT(1) CNT FROM GCMDSUMT                       '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND ACCT_CD   = ''59999''                            '
                  + '    AND MGTITEM1 IS NULL                                 '
                  + '    AND MGTITEM2 IS NULL                                 '
                  + '    AND MGTITEM3 IS NULL                                ';

               SQLWriter(ADOQuery9, True);

               Open;

               if FieldByName('CNT').AsInteger = 0 then begin
                  Close;
                  SQL.Clear;
                  lsStep := '의료이익 계정에 재계산금액 설정 -등록 ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 6
                  SQL.Text := ' INSERT INTO GCMDSUMT(FIS_YR,                            '
                     + '                      FIS_MONTH,                         '
                     + '                      HOSPI    ,                         '
                     + '                      ACCT_CD  ,                         '
                     + '                      MD_SUM   ,                         '
                     + '                      MC_SUM   )                         '
                     + '              VALUES( ''' + AFisYR + ''''
                     + '                    , ''' + Format('%2.2d', [liMM]) + ''''
                     + '                    , ''' + AHospi[liInx] + ''''
                     + '                    , ''59999''                          '
                     + '                    , ' + FloatToStr(lfDincome)
                     + '                    , ' + FloatToStr(lfCincome) + ' )';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end
               else begin
                  Close;
                  SQL.Clear;
                  lsStep := '의료이익 계정에 재계산금액 설정 -수정  ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 7
                  SQL.Text := ' UPDATE GCMDSUMT                                       '
                     + '    SET MD_SUM    = ' + FloatToStr(lfDincome)
                     + '       ,MC_SUM    = ' + FloatToStr(lfCincome)
                     + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                     + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                     + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                     + '    AND ACCT_CD   = ''59999''                          '
                     + '    AND MGTITEM1 IS NULL                               '
                     + '    AND MGTITEM2 IS NULL                               '
                     + '    AND MGTITEM3 IS NULL                               ';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end;

               (*
                  경상이익의 차변합계(당월감소)=   사업이익차변금액(당월감소)
                                                   + 사업외수익차변금액(당월감소)
                                                   - 사업외비용대변금액(당월감소)

                   경상이익의 대변합계(당월증가)=   사업이익대변금액(당월증가)
                                                   + 사업외수익대변금액(당월증가)
                                                   - 사업외비용차변금액(당월증가)
                   따라서 계정구분이 5(비용)이면 -1을 곱하여준다

               *)

               Close;
               SQL.Clear;
               lsStep := '경상이익금액 재계산금액 조회';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 8
               SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN =5 THEN SUM(MC_SUM)*-1 ELSE SUM(MD_SUM) END ))  MD_SUM, '
                  + '        SUM((CASE WHEN B.ACCT_BLN =5 THEN SUM(MD_SUM)*-1 ELSE SUM(MC_SUM) END ))  MC_SUM, '
                  + '        COUNT(1)                                                                  CNT     '
                  + '   FROM GCMDSUMT  A, GCCACCTT B                        '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND A.ACCT_CD IN (''59999'',''60000'',''70000'')   '
                  + '    AND A.ACCT_CD = B.ACCT_CD                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               '
                  + ' GROUP BY B.ACCT_BLN                                   ';

               SQLWriter(ADOQuery9, True);

               Open;

               if FieldByName('CNT').AsInteger > 0 then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end;

               Close;
               SQL.Clear;
               lsStep := '경상이익계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 9
               SQL.Text := ' SELECT COUNT(1) CNT  FROM GCMDSUMT                    '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND ACCT_CD   = ''79999''                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               ';

               SQLWriter(ADOQuery9, True);

               Open;

               if FieldByName('CNT').AsInteger = 0 then begin
                  Close;
                  SQL.Clear;
                  lsStep := '경상이익계정에 재계산금액 설정 -등록 ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 10
                  SQL.Text := ' INSERT INTO GCMDSUMT(FIS_YR,                            '
                     + '                      FIS_MONTH,                         '
                     + '                      HOSPI    ,                         '
                     + '                      ACCT_CD  ,                         '
                     + '                      MD_SUM   ,                         '
                     + '                      MC_SUM   )                         '
                     + '              VALUES( ''' + AFisYR + ''''
                     + '                    , ''' + Format('%2.2d', [liMM]) + ''''
                     + '                    , ''' + AHospi[liInx] + ''''
                     + '                    , ''79999''                          '
                     + '                    , ' + FloatToStr(lfDincome)
                     + '                    , ' + FloatToStr(lfCincome) + ' )';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end
               else begin
                  Close;
                  SQL.Clear;
                  lsStep := '경상이익계정에 재계산금액 설정 -수정  ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 11
                  SQL.Text := ' UPDATE GCMDSUMT                                       '
                     + '    SET MD_SUM    = ' + FloatToStr(lfDincome)
                     + '       ,MC_SUM    = ' + FloatToStr(lfCincome)
                     + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                     + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                     + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                     + '    AND ACCT_CD   = ''79999''                          '
                     + '    AND MGTITEM1 IS NULL                               '
                     + '    AND MGTITEM2 IS NULL                               '
                     + '    AND MGTITEM3 IS NULL                               ';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end;

               (*
                  법인세차감전순이익의 차변합계(당월감소)=  경상이익차변금액(당월감소)
                                                          + 특별이익차변금액(당월감소)
                                                          - 특별손실대변금액(당월감소)

                   법인세차감전순이익의 대변합계(당월증가)=  경상이익대변금액(당월증가)
                                                           + 특별이익대변금액(당월증가)
                                                           - 특별손실차변금액(당월증가)
                   따라서 계정구분이 5(비용)이면 -1을 곱하여준다
               *)

               Close;
               SQL.Clear;
               lsStep := '법인세차감전순이익금액 재계산금액 조회';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 12
               SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN =5 THEN SUM(MC_SUM)*-1 ELSE SUM(MD_SUM) END ))  MD_SUM, '
                  + '        SUM((CASE WHEN B.ACCT_BLN =5 THEN SUM(MD_SUM)*-1 ELSE SUM(MC_SUM) END ))  MC_SUM, '
                  + '        COUNT(1)                                                                  CNT     '
                  + '   FROM GCMDSUMT  A, GCCACCTT B                        '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND A.ACCT_CD IN (''79999'',''80000'',''90000'')   '
                  + '    AND A.ACCT_CD = B.ACCT_CD                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               '
                  + ' GROUP BY B.ACCT_BLN                                   ';

               SQLWriter(ADOQuery9, True);

               Open;

               if FieldByName('CNT').AsInteger > 0 then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end;

               Close;
               SQL.Clear;
               lsStep := '법인세차감전순이익계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 13
               SQL.Text := ' SELECT COUNT(1) CNT  FROM GCMDSUMT                    '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND ACCT_CD   = ''98000''                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               ';

               SQLWriter(ADOQuery9, True);

               Open;
               if FieldByName('CNT').AsInteger = 0 then begin
                  // 법인세차감전순이익 = 경상이익 금액이랑 동일하게 처리 (2004-07-26)
                  Close;
                  SQL.Clear;
                  lsStep := '법인세차감전순이익계정에 재계산금액 설정 -등록 ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 14
                  SQL.Text := ' INSERT INTO GCMDSUMT(FIS_YR,                            '
                     + '                      FIS_MONTH,                         '
                     + '                      HOSPI    ,                         '
                     + '                      ACCT_CD  ,                         '
                     + '                      MD_SUM   ,                         '
                     + '                      MC_SUM   )                         '
                     + '              VALUES( ''' + AFisYR + ''''
                     + '                    , ''' + Format('%2.2d', [liMM]) + ''''
                     + '                    , ''' + AHospi[liInx] + ''''
                     + '                    , ''98000''                          '
                     + '                    , ' + FloatToStr(lfDincome)
                     + '                    , ' + FloatToStr(lfCincome) + ' )';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end
               else begin
                  // 법인세차감전순이익 = 경상이익 금액이랑 동일하게 처리 (2004-07-26)
                  Close;
                  SQL.Clear;
                  lsStep := '법인세차감전순이익계정에 재계산금액 설정 -수정  ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 15
                  SQL.Text := ' UPDATE GCMDSUMT                                       '
                     + '    SET MD_SUM    = ' + FloatToStr(lfDincome)
                     + '       ,MC_SUM    = ' + FloatToStr(lfCincome)
                     + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                     + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                     + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                     + '    AND ACCT_CD   = ''98000''                          '
                     + '    AND MGTITEM1 IS NULL                               '
                     + '    AND MGTITEM2 IS NULL                               '
                     + '    AND MGTITEM3 IS NULL                               ';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end;

               (*
                  당기순이익의 차변합계(당월감소)= 법인세차감전순이익차변금액(당월감소)
                                                 - 법인세비용차변금액(당월감소)

                  당기순이익의 대변합계(당월증가)= 법인세차감전순이익대변금액(당월증가)
                                                 - 법인세비용차변금액(당월증가)
                  따라서 계정구분이 6(법인세비용)이면 -1을 곱하여준다
               *)

               Close;
               SQL.Clear;
               lsStep := '당기순이익금액 재계산금액 조회';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 16
               SQL.Text :=
                    ' SELECT SUM((CASE WHEN B.ACCT_BLN =6 THEN SUM(MC_SUM)*-1 ELSE SUM(MD_SUM) END ))  MD_SUM, '
                  + '        SUM((CASE WHEN B.ACCT_BLN =6 THEN SUM(MD_SUM)*-1 ELSE SUM(MC_SUM) END ))  MC_SUM, '
                  + '        COUNT(1)                                                                  CNT     '
                  + '   FROM GCMDSUMT  A, GCCACCTT B                        '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND A.ACCT_CD IN (''98000'',''99000'')             '
                  + '    AND A.ACCT_CD = B.ACCT_CD                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               '
                  + ' GROUP BY B.ACCT_BLN                                   ';

               SQLWriter(ADOQuery9, True);

               Open;

               if FieldByName('CNT').AsInteger > 0 then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end;

               Close;
               SQL.Clear;
               lsStep := '당기순이익계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 17
               SQL.Text := ' SELECT COUNT(1) CNT FROM GCMDSUMT                     '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND ACCT_CD   = ''99999''                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               ';

               SQLWriter(ADOQuery9, True);

               Open;

               if FieldByName('CNT').AsInteger = 0 then begin
                  Close;
                  SQL.Clear;
                  lsStep := '당기순이익계정에 재계산금액 설정 -등록 ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 18
                  SQL.Text := ' INSERT INTO GCMDSUMT(FIS_YR,                            '
                     + '                      FIS_MONTH,                         '
                     + '                      HOSPI    ,                         '
                     + '                      ACCT_CD  ,                         '
                     + '                      MD_SUM   ,                         '
                     + '                      MC_SUM   )                         '
                     + '              VALUES( ''' + AFisYR + ''''
                     + '                    , ''' + Format('%2.2d', [liMM]) + ''''
                     + '                    , ''' + AHospi[liInx] + ''''
                     + '                    , ''99999''                          '
                     + '                    , ' + FloatToStr(lfDincome)
                     + '                    , ' + FloatToStr(lfCincome) + ' )';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end
               else begin
                  Close;
                  SQL.Clear;
                  lsStep := '당기순이익계정에 재계산금액 설정 -수정  ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 19
                  SQL.Text := ' UPDATE GCMDSUMT                                       '
                     + '    SET MD_SUM    = ' + FloatToStr(lfDincome)
                     + '       ,MC_SUM    = ' + FloatToStr(lfCincome)
                     + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                     + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                     + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                     + '    AND ACCT_CD   = ''99999''                          '
                     + '    AND MGTITEM1 IS NULL                               '
                     + '    AND MGTITEM2 IS NULL                               '
                     + '    AND MGTITEM3 IS NULL                               ';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end;
            end; (*for liMM := 1 to AToMM do*)
         end; (*for  liInx := 0 to AHospiCnt -1 do*)
      end;
   except
      on E: Exception do begin
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   Result := 1;
end;

(*
년 이월결산 처리 - YearClose_proc(계정별 잔액 이월)***
1. 당해년도 월별요약 테이블 내역을 sum해서 다음년도 월별요약에 insert 한다
 (당해년도 00월(이월분)-12월 까지 sum--> 다음년도  00월
2. 금액 이월 제외대상 계정-손익계산서계정(acct_bln in ('4','5'))
                          -차기이월이익잉여금(4810) 하위계정중
                           전기이월이익잉여금(4820) 제외한 모든 계정
*)

function YearClose_proc(AFisYR, AHospi: string; AHospiCnt: Integer; AHospi_Lst: Variant; i_Gauge: TGauge; i_Label: TLabel): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
   lfCurrCloseAmt: Double;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      i_Gauge.MaxValue := 100;
      i_Gauge.Visible := True;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do begin
         {재작업을 위해서 기존 이월자료(00)자료는 삭제한다.}
         Close;
         SQL.Clear;
         lsStep := '재작업을 위해서 기존 이월자료(00)자료는 삭제';
         i_Label.Caption := lsStep;
         i_Label.Update;
         i_Gauge.AddProgress(1); // step 1

         SQL.Text := ' DELETE                                                                 '
            + '  FROM GCMDSUMT                                                         '
            + ' WHERE FIS_YR    = convert(varchar, convert(int, ''' + AFisYR + ''')+1) '
            + '   AND FIS_MONTH = ''00''                                               '
            + '   AND HOSPI    LIKE isnull( rtrim( ''' + AHospi + '''),''%'')          ';
         ExecSQL;

         {손익계산서 계정과 이익잉여금하위 계정을 제외한 모든 계정은 00월-12월 sum하여 insert}
         SQL.Clear;
         lsStep := ' 손익계산서 계정과 이익잉여금하위 계정을 제외한 모든 계정 이월';
         i_Label.Caption := lsStep;
         i_Label.Update;
         i_Gauge.AddProgress(1); // step 1

         SQL.Text := ' INSERT INTO GCMDSUMT(                                             '
            + '                    FIS_YR,                                               '
            + '                    FIS_MONTH,                                            '
            + '                    ACCT_CD,                                              '
            + '                    HOSPI  ,                                              '
            + '                    MD_SUM ,                                              '
            + '                    MC_SUM)                                               '
            + '            SELECT convert(varchar, convert(int, ''' + AFisYR + ''')+1)   '
            + '                  ,''00''                                                 '
            + '                  ,ACCT_CD                                                '
            + '                  ,HOSPI                                                  '
            + '                  ,SUM(MD_SUM)                                            '
            + '                  ,SUM(MC_SUM)                                            '
            + '              FROM GCMDSUMT                                               '
            + '             WHERE FIS_YR = ''' + AFisYR + '''                            '
            + '               AND ACCT_CD NOT IN ( SELECT ACCT_CD                        '
            + '                                      FROM GCCACCTT                       '
            + '                                     WHERE ACCT_CD LIKE ''32%''           '
            + '                                        OR ACCT_BLN IN (4, 5) )           '
            + '               AND HOSPI  LIKE isnull( rtrim( ''' + AHospi + '''),''%'')  '
            + '               AND MGTITEM1 IS NULL                                       '
            + '               AND MGTITEM2 IS NULL                                       '
            + '               AND MGTITEM3 IS NULL                                       '
            + '             GROUP BY FIS_YR, ACCT_CD, HOSPI                              ';
         ExecSQL;

         i_Gauge.MaxValue := i_Gauge.Progress + AHospiCnt;

         for liInx := 0 to AHospiCnt - 1 do begin
            lfCurrCloseAmt := 0;
            (* 당해년도 차기이월이익잉여금을 구함 *)
            Close;
            SQL.Clear;
            lsStep := '당해년도 차기이월이익잉여금 조회';
            i_Label.Caption := lsStep;
            i_Label.Update;
            i_Gauge.AddProgress(1); // step 1

            SQL.Text := ' SELECT ISNULL(SUM(MC_SUM),0) - ISNULL(SUM(MD_SUM),0)   CLOSE_AMT '
               + '  FROM GCMDSUMT                                                   '
               + ' WHERE FIS_YR  = ''' + AFisYR + '''                   '
               + '   AND ACCT_CD = ''32210''                                        '
               + '   AND HOSPI   = ''' + AHospi_Lst[liInx] + '''                   '
               + '   AND MGTITEM1 IS NULL                                           '
               + '   AND MGTITEM2 IS NULL                                           '
               + '   AND MGTITEM3 IS NULL                                           ';
            Open;

            if RecordCount > 0 then begin
               lfCurrCloseAmt := FieldByName('CLOSE_AMT').AsFloat;

               Close;
               SQL.Clear;
               lsStep := '당해년도 차기이월이익잉여금 이월 ';
               SQL.Text := ' INSERT INTO GCMDSUMT(FIS_YR,                                             '
                  + '                      FIS_MONTH,                                          '
                  + '                      ACCT_CD,                                            '
                  + '                      HOSPI,                                              '
                  + '                      MD_SUM,                                             '
                  + '                      MC_SUM)                                             '
                  + '              SELECT convert(varchar, convert(int, ''' + AFisYR + ''')+1) '
                  + '                    , ''00''                                              '
                  + '                    , ACCT_CD                                             '
                  + '                    , ''' + AHospi_Lst[liInx] + '''                       '
                  + '                    , 0                                                   '
                  + '                    , ' + FloatToStr(lfCurrCloseAmt)
                  + '                FROM GCCACCTT                                             '
                  + '               WHERE ACCT_CD IN (''32211'',''32210'',''32200'',''32000'')           ';
               ExecSQL;
            end;
         end;
      end;

   except
      on E: Exception do begin
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   i_Gauge.Visible := False;
   Result := 1;
end;

// 대차대조표, 손익계산서

function select_list(w_curr_yr, w_kbn, w_curr_tmonth, w_hospi, w_levl: string): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx, liCnt: Integer;
begin

   llRc := 0;
   lsStep := '';
   liInx := 0;
   Result := llRc;

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do begin
         Close;
         SQL.Clear;
         lsStep := '계정월통계 조회';
         SQL.ADD(' SELECT  CC.MSTER_CD              MSTER_CD ,  ');
         SQL.ADD('         AA.ACCT_CD               ACCT_CD  ,  ');
         SQL.ADD('         ISNULL(AA.PRE_DSUM,  0)  PRE_DSUM ,  ');
         SQL.ADD('         ISNULL(AA.PRE_CSUM,  0)  PRE_CSUM ,  ');
         SQL.ADD('         ISNULL(AA.CURR_DSUM, 0)  CURR_DSUM,  ');
         SQL.ADD('         ISNULL(AA.CURR_CSUM, 0)  CURR_CSUM   ');
         SQL.ADD('   FROM GCCACCTT  CC ,                        ');
         SQL.ADD('        (SELECT ACCT_CD,                      ');
         SQL.ADD('                SUM((case when FIS_YR = convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then ISNULL(MD_SUM,0) ELSE 0 end)) PRE_DSUM, ');
         SQL.ADD('                SUM((case when FIS_YR = convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then ISNULL(MC_SUM,0) ELSE 0 end)) PRE_CSUM, ');
         SQL.ADD('                SUM((case when FIS_YR = ''' + w_curr_yr + ''' then ISNULL(MD_SUM,0) ELSE 0 end))  CURR_DSUM,                                  ');
         SQL.ADD('                SUM((case when FIS_YR = ''' + w_curr_yr + ''' then ISNULL(MC_SUM,0) ELSE 0 end))  CURR_CSUM                                   ');
         SQL.ADD('           FROM GCMDSUMT                                                                                                              ');
         SQL.ADD('          WHERE FIS_YR    IN ( convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) , ''' + w_curr_yr + ''')                      ');
         SQL.ADD('            AND FIS_MONTH  BETWEEN (case when ''' + w_kbn + '''=''BS'' then ''00'' ELSE ''01'' end)                                   ');
         SQL.ADD('                               AND ''' + w_curr_tmonth + '''                                                                         ');
         SQL.ADD('            AND HOSPI     LIKE ISNULL(RTRIM(''' + w_hospi + '''), ''%'')                                                              ');
         SQL.ADD('            AND MGTITEM1 IS NULL                                                                                                      ');
         SQL.ADD('            AND MGTITEM2 IS NULL                                                                                                      ');
         SQL.ADD('            AND MGTITEM3 IS NULL                                                                                                      ');
         SQL.ADD('       GROUP BY ACCT_CD ) AA                                                                                                          ');
         SQL.ADD(' WHERE AA.ACCT_CD = CC.ACCT_CD                                                                                                        ');
         SQL.ADD('   AND isnull(CC.BS_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''BS'' then ''Y'' ELSE ''%'' end)                                   ');
         SQL.ADD('   AND isnull(CC.PL_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''PL'' then ''Y'' ELSE ''%'' end)                                   ');
         SQL.ADD('   AND CC.MSTER_CD IN (SELECT ACCT_CD                                                                                                 ');
         SQL.ADD('                         FROM GCCACCTT                                                                                                ');
         SQL.ADD('                        WHERE LEVL <= ' + w_levl + ' )                                                                                ');

         SQLWriter(ADOQuery9);

         Open;

         if RecordCount > 0 then begin
            liCnt := RecordCount;
            w_mster_cd := VarArrayCreate([0, liCnt - 1], VarOleStr);
            w_acct_cd := VarArrayCreate([0, liCnt - 1], VarOleStr);
            w_pre_dsum := VarArrayCreate([0, liCnt - 1], VarOleStr);
            w_pre_csum := VarArrayCreate([0, liCnt - 1], VarOleStr);
            w_curr_dsum := VarArrayCreate([0, liCnt - 1], VarOleStr);
            w_curr_csum := VarArrayCreate([0, liCnt - 1], VarOleStr);

            while not (Eof) do begin
               w_mster_cd[liInx] := FieldByName('MSTER_CD').AsString;
               w_acct_cd[liInx] := FieldByName('ACCT_CD').AsString;
               w_pre_dsum[liInx] := FormatFloat('0', FieldByName('PRE_DSUM').AsFloat);
               w_pre_csum[liInx] := FormatFloat('0', FieldByName('PRE_CSUM').AsFloat);
               w_curr_dsum[liInx] := FormatFloat('0', FieldByName('CURR_DSUM').AsFloat);
               w_curr_csum[liInx] := FormatFloat('0', FieldByName('CURR_CSUM').AsFloat);

               Next;
               Inc(liInx);
            end;

            (*차감대상계정의 MSTER_CD계정금액 차감  *)
            llRc := calc_listamt(w_curr_yr, w_kbn, w_curr_tmonth, w_hospi, w_levl, liCnt);
            if llRc < 1 then begin
               Exit;
            end;
         end;

         (**************************************************************************************
           금액1 = 전기/당기 실제 발생금액
           금액2 = 전기/당기 실제 발생금액 - 차감대상계정금액 (관,항,목계정만 표시)
          ***************************************************************************************)
         Close;
         SQL.Clear;
         lsStep := '결산자료 조회 (차감계정포함)';
         SQL.ADD('  SELECT A.INY        INY      ,                                                                                     ');
         SQL.ADD('         A.CD_PLAC    CD_PLAC  ,                                                                                     ');
         SQL.ADD('         A.ACCT_BLN   ACCT_BLN ,                                                                                     ');
         SQL.ADD('         A.MSTER_CD   MSTER_CD ,                                                                                     ');
         SQL.ADD('         A.ACCT_CD    ACCT_CD  ,                                                                                     ');
         SQL.ADD('         A.ACCT_CDNM  ACCT_CDNM,                                                                                     ');
         SQL.ADD('         A.LEVL       LEVL     ,                                                                                     ');
         SQL.ADD('         (case when A.INY=''Y'' then A.PRE else (-1 * A.PRE) end)                                       PRE1,        ');
         SQL.ADD('         (case when A.INY=''N'' then 0                                                                               ');
         SQL.ADD('                   else  (case when SIGN(A.LEVL-3) = 1 then 0 else A.PRE- isnull(B.PRE,0) end) end)     PRE2,        ');
         SQL.ADD('         (case when A.INY=''Y'' then A.CURR else (-1 * A.CURR) end)                                     CURR1,       ');
         SQL.ADD('         (case when A.INY=''N'' then 0                                                                               ');
         SQL.ADD('                   else  (case when SIGN(A.LEVL-3) = 1 then 0 else A.CURR- isnull(B.CURR,0) end) end)   CURR2,       ');
         SQL.ADD('         (case when SIGN(A.CURR-A.PRE)= -1 then  0 else A.CURR-A.PRE end)                               CURR_ADD,    ');
         SQL.ADD('         (case when SIGN(A.CURR-A.PRE)= -1 then -1 * (A.CURR-A.PRE) else 0 end)                         CURR_DIS     ');
         SQL.ADD('   FROM                                                                                                              ');
         (*****************************************************
            전체계정에대한 발생금액을 구하는 INLINE_VIEW => A
          *****************************************************)
         SQL.ADD('        (SELECT /*+ RULE */                                                                                          ');
         SQL.ADD('                (case when CC.MSTER_CD is NULL then ''Y'' else ''N'' end)     INY,                                   ');
         SQL.ADD('                (case when CC.MSTER_CD is NULL then (case when CC.ACCT_BLN=(case when ''' + w_kbn + '''=''BS'' then 1 else 5 end) then ''D'' else ''C'' end) ');
         SQL.ADD('                                  else DD.CD_YN end) CD_PLAC,                                                                              ');
         SQL.ADD('                (case when CC.MSTER_CD is NULL then (case when CC.ACCT_CD=''99999'' then CC.ACCT_CD || ''99''                              ');
         //2004-07-05 SQL.ADD('                                                           else (case when CC.LEVL =0  then  convert(varchar,CC.ACCT_BLN) ||''9''          ');
         SQL.ADD('                                                           else (case when (CC.LEVL =0 and ''' + w_kbn + '''=''BS'') then  convert(varchar,CC.ACCT_BLN) ||''9''  ');
         SQL.ADD('                                                                      else convert(varchar,CC.ACCT_BLN) end) end)                          ');
         SQL.ADD('                      else convert(varchar, DD.ACCT_BLN ) end ) ACCT_BLN,                                                                  ');
         SQL.ADD('                (case when CC.MSTER_CD is NULL then CC.ACCT_CD else CC.MSTER_CD || ''999'' end)    MSTER_CD,                               ');
         SQL.ADD('                (case when CC.LEVL= 0 then '''' else CC.ACCT_CD end) ACCT_CD,                                                              ');
         //2004-07-05  SQL.ADD('                (case when CC.LEVL =0 then CC.ACCT_NM ||''총계''                                                                           ');
         SQL.ADD('                (case when (CC.LEVL =0 and ''' + w_kbn + '''=''BS'') then CC.ACCT_NM ||''총계''                                                ');
         SQL.ADD('                      else  CC.ACCT_CD||replicate('' '',7-LEN(CC.ACCT_CD)) || CC.ACCT_NM end)  ACCT_CDNM,                                  ');
         SQL.ADD('                CC.LEVL   LEVL ,                                                                                                           ');
         SQL.ADD('                CC.CD_YN  CD_YN,                                                                                                           ');
         SQL.ADD('                (case CC.CD_YN when ''D'' then  isnull(AA.PRE_DSUM,0)  - isnull(AA.PRE_CSUM,0 )                                            ');
         SQL.ADD('                               when ''C'' then  isnull(AA.PRE_CSUM,0)  - isnull(AA.PRE_DSUM,0 ) end) PRE,                                  ');
         SQL.ADD('                (case CC.CD_YN when ''D'' then  isnull(AA.CURR_DSUM,0) - isnull(AA.CURR_CSUM,0)                                            ');
         SQL.ADD('                               when ''C'' then  isnull(AA.CURR_CSUM,0) - isnull(AA.CURR_DSUM,0) end) CURR                                  ');
         SQL.ADD('       FROM  GCCACCTT  CC,                                                                                                                 ');
         (* 일반계정을 가져오기위해  *)
         SQL.ADD('             (SELECT ACCT_CD, LEVL, ACCT_BLN, CD_YN                                                                                        ');
         SQL.ADD('                FROM (                                                                                                                     ');
         SQL.ADD('                       SELECT A.ACCT_CD    ACCT_CD,                                                                                        ');
         SQL.ADD('          	                   A.LEVL       LEVL   ,                                                                                        ');
         SQL.ADD('          	                   B.ACCT_BLN   ACCT_BLN,                                                                                       ');
         SQL.ADD('          	                   B.CD_YN      CD_YN,                                                                                          ');
         SQL.ADD('                              B.ACCT_CD    MSTER_CD,                                                                                       ');
         SQL.ADD('                              B.LEVL       MSTER_LEVL                                                                                      ');
         SQL.ADD('                         FROM GCCACCTT  A,                                                                                                 ');
         SQL.ADD('                              (SELECT ACCT_CD, ACCT_BLN, CD_YN, LEVL                                                                       ');
         SQL.ADD('                                 FROM GCCACCTT                                                                                             ');
         SQL.ADD('                                WHERE LEVL <= ' + w_levl + ')  B                                                                            ');
         SQL.ADD('                        WHERE B.ACCT_CD =* A.MSTER_CD                                                                                      ');
         SQL.ADD('                          AND A.LEVL <= (case when A.MSTER_CD = A.ACCT_CD then 0 else ' + w_levl + ' end) ) KK ) DD,                        ');
         // 하위계정의 차감대상계정이 모두 틀릴경우엔 그 계정의 상위계정이 안나와야한다.
         //        SQL.ADD('              WHERE LEVL <= (case when MSTER_CD is null then '+ w_levl + ' else MSTER_LEVL end) )  DD,                                     ');
         SQL.ADD('            (SELECT ACCT_CD,                                                                                                               ');
         SQL.ADD('                    SUM((case when FIS_YR =convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then MD_SUM else 0 end))  PRE_DSUM,    ');
         SQL.ADD('                    SUM((case when FIS_YR =convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then MC_SUM else 0 end))  PRE_CSUM,    ');
         SQL.ADD('                    SUM((case when FIS_YR =''' + w_curr_yr + ''' then MD_SUM else 0 end))  CURR_DSUM,                                      ');
         SQL.ADD('                    SUM((case when FIS_YR =''' + w_curr_yr + ''' then MC_SUM else 0 end))  CURR_CSUM                                       ');
         SQL.ADD('               FROM GCMDSUMT                                                                                                               ');
         SQL.ADD('              WHERE FIS_YR    IN (  convert(varchar,convert(int, ''' + w_curr_yr + ''' ) -1) , ''' + w_curr_yr + ''' )                     ');
         SQL.ADD('                AND FIS_MONTH  BETWEEN (case when ''' + w_kbn + '''=''BS'' then ''00'' else ''01'' end)                                     ');
         SQL.ADD('                                   AND ''' + w_curr_tmonth + '''                                                                           ');
         SQL.ADD('                AND HOSPI     LIKE isnull( rtrim (''' + w_hospi + ''') , ''%'' )                                                           ');
         SQL.ADD('                AND MGTITEM1 IS NULL                                                                                                       ');
         SQL.ADD('                AND MGTITEM2 IS NULL                                                                                                       ');
         SQL.ADD('                AND MGTITEM3 IS NULL                                                                                                       ');
         SQL.ADD('           GROUP BY ACCT_CD             ) AA                                                                                               ');
         SQL.ADD('         WHERE AA.ACCT_CD =* CC.ACCT_CD                                                                                                    ');
         SQL.ADD('           AND DD.ACCT_CD =  CC.ACCT_CD                                                                                                    ');
         SQL.ADD('           AND isnull(CC.BS_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''BS'' then ''Y'' else ''%'' end)                                 ');
         SQL.ADD('           AND isnull(CC.PL_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''PL'' then ''Y'' else ''%'' end) )  A,                           ');
         (****************************************************
          * 차감계정에대한 발생금액을 구하는 INLINE_VIEW => B *
          *****************************************************)
         SQL.ADD('       (SELECT  /*+ RULE */                                                                                                                ');
         SQL.ADD('               CC.MSTER_CD    MSTER_CD,                                                                                                    ');
         SQL.ADD('              SUM(case CC.CD_YN when ''D'' then  isnull(AA.PRE_DSUM,0 ) - isnull(AA.PRE_CSUM,0 )                                           ');
         SQL.ADD('                             when ''C'' then isnull(AA.PRE_CSUM,0 ) - isnull(AA.PRE_DSUM,0 ) end) PRE,                                     ');
         SQL.ADD('              SUM(case CC.CD_YN when ''D'' then isnull(AA.CURR_DSUM,0) - isnull(AA.CURR_CSUM,0)                                            ');
         SQL.ADD('                             when ''C'' then isnull(AA.CURR_CSUM,0) - isnull(AA.CURR_DSUM,0) end) CURR                                     ');
         SQL.ADD('         FROM GCCACCTT  CC ,                                                                                                               ');
         SQL.ADD('              (SELECT ACCT_CD,                                                                                                             ');
         SQL.ADD('                      SUM((case when FIS_YR =convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then MD_SUM else 0 end))  PRE_DSUM,  ');
         SQL.ADD('                      SUM((case when FIS_YR =convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then MC_SUM else 0 end))  PRE_CSUM,  ');
         SQL.ADD('                      SUM((case when FIS_YR =''' + w_curr_yr + ''' then MD_SUM else 0 end))  CURR_DSUM,                                    ');
         SQL.ADD('                      SUM((case when FIS_YR =''' + w_curr_yr + ''' then MC_SUM else 0 end))  CURR_CSUM                                     ');
         SQL.ADD('                FROM GCMDSUMT                                                                                                              ');
         SQL.ADD('               WHERE FIS_YR    IN ( convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) , ''' + w_curr_yr + ''')                      ');
         SQL.ADD('                 AND FIS_MONTH  BETWEEN (case when ''' + w_kbn + '''=''BS'' then ''00'' else ''01'' end)                                    ');
         SQL.ADD('                                    AND ''' + w_curr_tmonth + '''                                                                          ');
         SQL.ADD('                 AND HOSPI     LIKE isnull( rtrim(''' + w_hospi + '''), ''%'' )                                                            ');
         SQL.ADD('                 AND MGTITEM1 IS NULL                                                                                                      ');
         SQL.ADD('                 AND MGTITEM2 IS NULL                                                                                                      ');
         SQL.ADD('                 AND MGTITEM3 IS NULL                                                                                                      ');
         SQL.ADD('            GROUP BY ACCT_CD ) AA                                                                                                          ');
         SQL.ADD('        WHERE AA.ACCT_CD =* CC.ACCT_CD                                                                                                     ');
         SQL.ADD('          AND isnull(CC.BS_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''BS'' then ''Y'' else ''%'' end)                                  ');
         SQL.ADD('          AND isnull(CC.PL_YN, ''*'') LIKE (case when ''' + w_kbn + ''' =''PL'' then ''Y'' else ''%'' end)                                  ');
         SQL.ADD('          AND CC.MSTER_CD IN (SELECT ACCT_CD                                                                                               ');
         SQL.ADD('                                FROM GCCACCTT                                                                                              ');
         SQL.ADD('                               WHERE LEVL <= ' + w_levl + ')                                                                                ');
         // 2004-08-03 차감대상계정이 여러개일수 있으므로 GroupBY 함...
         SQL.ADD('       GROUP BY CC.MSTER_CD   ) B                                                                                                          ');
         SQL.ADD('  WHERE  B.MSTER_CD =* A.ACCT_CD                                                                                                           ');
         //2004-07-05  SQL.ADD('  ORDER BY  ACCT_BLN,  MSTER_CD                                                                                                            ');
         SQL.ADD('  ORDER BY (case when ''' + w_kbn + ''' =''BS'' then ACCT_BLN else '''' end),  MSTER_CD, ACCT_CD                                            ');

         SQLWriter(ADOQuery9);

         Open;

         liCnt := RecordCount;
         if liCnt = 0 then begin
            MessageDlgTimer('결산출력 자료가 없습니다. ');
            Exit;
         end;

         r_inY := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_cd_plac := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_acct_bln := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_mster_cd := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_acct_cd := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_acct_cdnm := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_levl := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_pre1 := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_pre2 := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_curr1 := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_curr2 := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_add := VarArrayCreate([0, liCnt - 1], VarOleStr);
         r_dis := VarArrayCreate([0, liCnt - 1], VarOleStr);

         liInx := 0;
         while not (EOF) do begin
            r_inY[liInx] := FieldByName('INY').AsString;
            r_cd_plac[liInx] := FieldByName('CD_PLAC').AsString;
            r_acct_bln[liInx] := FieldByName('ACCT_BLN').AsString;
            r_mster_cd[liInx] := FieldByName('MSTER_CD').AsString;
            r_acct_cd[liInx] := FieldByName('ACCT_CD').AsString;
            r_acct_cdnm[liInx] := FieldByName('ACCT_CDNM').AsString;
            r_levl[liInx] := IntToStr(FieldByName('LEVL').AsInteger);
            r_pre1[liInx] := FloatToStr(FieldByName('PRE1').AsFloat);
            r_pre2[liInx] := FloatToStr(FieldByName('PRE2').AsFloat);
            r_curr1[liInx] := FloatToStr(FieldByName('CURR1').AsFloat);
            r_curr2[liInx] := FloatToStr(FieldByName('CURR2').AsFloat);
            r_add[liInx] := FloatToStr(FieldByName('CURR_ADD').AsFloat);
            r_dis[liInx] := FloatToStr(FieldByName('CURR_DIS').AsFloat);
            Inc(liInx);
            Next;
         end;
      end;

   except
      on E: Exception do begin
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   Result := liCnt;
end;

(*차감대상계정의 MSTER_CD계정금액 차감 *)

function calc_listamt(w_curr_yr, w_kbn, w_curr_tmonth, w_hospi, w_levl: string; Acnt: Integer): Integer;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do begin
         for liInx := 0 to Acnt - 1 do begin
            Close;
            SQL.Clear;

            SQL.Text := ' SELECT COUNT(1)   CNT                                                   '
               + '  FROM GCCACCTT                                                          '
               + ' WHERE ACCT_CD IN (SELECT AA.ACCT_CD                                     '
               + '                    FROM GCCACCTT_CON AA,                                '
               + '                        (SELECT ACCT_CD, LEVL                            '
               + '                           FROM GCCACCTT                                 '
               + '                          WHERE ACCT_CD = ''' + w_acct_cd[liInx] + ''' ) BB  '
               + '                  WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0  '
               + '                                                   WHEN 1 THEN AA.ACCT1  '
               + '                                                   WHEN 2 THEN AA.ACCT2  '
               + '                                                   WHEN 3 THEN AA.ACCT3  '
               + '                                                   WHEN 4 THEN AA.ACCT4  '
               + '                                                   WHEN 5 THEN AA.ACCT5  '
               + '                                       END)                              '
               + '                  and AA.ACCT_CD !=  ''' + w_acct_cd[liInx] + ''')             '
               + '  AND MSTER_CD IN (SELECT ACCT_CD                                        '
               + '                     FROM GCCACCTT                                       '
               + '                    WHERE LEVL <= ' + w_levl + ')                        ';

            Open;
            if FieldByName('CNT').AsInteger > 0 then
               Continue;

            Close;
            SQL.Clear;
            lsStep := '전기에 대한 ' + w_mster_cd[liInx] + '계정의 상위계정들에 대하여 해당 발생금액 차감';
            SQL.Text := ' update GCMDSUMT                                                                                       '
               + '   set MD_SUM = isnull(MD_SUM,0) - convert(float, ''' + w_pre_csum[liInx] + ''')                       '
               + '      ,MC_SUM = isnull(MC_SUM,0) - convert(float, ''' + w_pre_dsum[liInx] + ''')                       '
               + ' where FIS_YR    = convert(varchar,convert(int, ''' + w_curr_yr + ''')-1)                              '
               + '   and FIS_MONTH = ''' + w_curr_tmonth + '''                                                           '
               + '   and HOSPI     = isnull( rtrim (''' + w_hospi + '''),''1'')                                          '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD                                                                '
               + '                        from GCCACCTT AA, GCCACCTT_CON BB                                              '
               + '                       where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)  '
               + '                         and BB.ACCT_CD  = ''' + w_mster_cd[liInx] + '''                               '
               + '                         and AA.ACCT_CD != ''' + w_mster_cd[liInx] + '''                               '
               // 자기상위계정에 대한 마스터계정은 제외해야 한다. (04-10-19)
            + '                         and not exists ( SELECT 1 FROM GCCACCTT WHERE MSTER_CD = AA.ACCT_CD) )        ';
            ExecSQL;

            Close;
            SQL.Clear;
            lsStep := '전기에 대한 ' + w_acct_cd[liInx] + '계정의 상위계정들에 대하여 해당 발생금액 차감';
            SQL.Text := ' update GCMDSUMT                                                                                       '
               + '   set MD_SUM = isnull(MD_SUM,0) - convert(float, ''' + w_pre_dsum[liInx] + ''')                       '
               + '      ,MC_SUM = isnull(MC_SUM,0) - convert(float, ''' + w_pre_csum[liInx] + ''')                       '
               + ' where FIS_YR    = convert(varchar,convert(int, ''' + w_curr_yr + ''')-1)                              '
               + '   and FIS_MONTH = ''' + w_curr_tmonth + '''                                                           '
               + '   and HOSPI     = isnull( rtrim (''' + w_hospi + '''),''1'')                                          '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD                                                                '
               + '                        from GCCACCTT AA, GCCACCTT_CON BB                                              '
               + '                       where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)  '
               + '                         and BB.ACCT_CD  = ''' + w_acct_cd[liInx] + '''                               '
               + '                         and AA.ACCT_CD != ''' + w_acct_cd[liInx] + '''                               '
               + '                         and AA.MSTER_CD is null        )                                              ';
            ExecSQL;

            Close;
            SQL.Clear;
            lsStep := '당기에 대한 ' + w_mster_cd[liInx] + '계정의 상위계정들에 대하여 해당 발생금액 차감';
            SQL.Text := ' update GCMDSUMT                                                                                       '
               + '   set MD_SUM = isnull(MD_SUM,0) - convert(float, ''' + w_curr_csum[liInx] + ''')                      '
               + '      ,MC_SUM = isnull(MC_SUM,0) - convert(float, ''' + w_curr_dsum[liInx] + ''')                      '
               + ' where FIS_YR    = ''' + w_curr_yr + '''                                                               '
               + '   and FIS_MONTH = ''' + w_curr_tmonth + '''                                                           '
               + '   and HOSPI     = isnull( rtrim (''' + w_hospi + '''),''1'')                                          '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD                                                                '
               + '                        from GCCACCTT AA, GCCACCTT_CON BB                                              '
               + '                       where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)  '
               + '                         and BB.ACCT_CD  = ''' + w_mster_cd[liInx] + '''                              '
               + '                         and AA.ACCT_CD != ''' + w_mster_cd[liInx] + '''                              '
               // 자기상위계정에 대한 마스터계정은 제외해야 한다. (04-10-19)
            + '                         and not exists ( SELECT 1 FROM GCCACCTT WHERE MSTER_CD = AA.ACCT_CD) )        ';
            ExecSQL;

            Close;
            SQL.Clear;
            lsStep := '당기에 대한 ' + w_acct_cd[liInx] + '계정의 상위계정들에 대하여 해당 발생금액 차감';
            SQL.Text := ' update GCMDSUMT                                                                                       '
               + '   set MD_SUM = isnull(MD_SUM,0) - convert(float, ''' + w_curr_dsum[liInx] + ''')                      '
               + '      ,MC_SUM = isnull(MC_SUM,0) - convert(float, ''' + w_curr_csum[liInx] + ''')                      '
               + ' where FIS_YR    = ''' + w_curr_yr + '''                                                               '
               + '   and FIS_MONTH = ''' + w_curr_tmonth + '''                                                           '
               + '   and HOSPI     = isnull( rtrim (''' + w_hospi + '''),''1'')                                          '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD                                                                '
               + '                        from GCCACCTT AA, GCCACCTT_CON BB                                              '
               + '                       where AA.ACCT_CD in (BB.ACCT0, BB.ACCT1, BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) '
               + '                         and BB.ACCT_CD  = ''' + w_acct_cd[liInx] + '''                               '
               + '                         and AA.ACCT_CD != ''' + w_acct_cd[liInx] + '''                               '
               + '                         and AA.MSTER_CD is null        )                                              ';
            ExecSQL;
         end;
      end;

   except
      on E: Exception do begin
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   Result := 1;
end;

function gca_p_saveGCMDSUMT(i_fis_yr: string;
   i_hospi: string;
   i_kbn: string;
   i_Gauge: TGauge;
   i_Label: TLabel): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;
   liMaxMM: Integer; (* 월별요약테이블에 가장큰달*)
   lvHospi: Variant;
   liCnt: Integer; (*사업장 갯수*)
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   liInx := 0;
   liCnt := 0;

   i_Gauge.Progress := 0;
   i_Gauge.MaxValue := 100;
   i_Gauge.Visible := True;
   try
      try
         ADOQuery9 := TADOQuery.Create(Application);
         ADOQuery9.Connection := GCCmnDMS.ADOConnection1;

         llRc := begin_work(ADOQuery9);
         with ADOQuery9 do begin
            Close;
            SQL.Clear;

            lsStep := '해당 사업장의 최종결산월 조회 ';
            i_Label.Caption := lsStep;
            i_Label.Update;
            i_Gauge.AddProgress(1);

            SQL.Text := ' SELECT CONVERT(INT, MAX(FIS_MONTH))  FIS_MONTH  '
               + '  FROM  GCMDSUMT                        '
               + ' WHERE  FIS_YR   =  ''' + i_fis_yr + ''''
               + '   AND  HOSPI  LIKE isnull( rtrim(''' + i_hospi + '''), ''%'' ) ';

            SQLWriter(ADOQuery9, True);

            Open;
            if RecordCount = 0 then begin
               MessageDlgTimer('해당 사업장에 결산대상 자료가 없습니다.');
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            liMaxMM := FieldByName('FIS_MONTH').AsInteger;

            Close;
            SQL.Clear;
            lsStep := '결산대상 사업장조회 (공통코드에 등록된 사업장대상) ';
            i_Label.Caption := lsStep;
            i_Label.Update;
            i_Gauge.AddProgress(1);

            SQL.Text := ' SELECT CCD                '
               + '  FROM CCCODEST            '
               + ' WHERE CODEGUBN = ''101''  '
               + '   AND CCD LIKE isnull( rtrim(''' + i_hospi + '''), ''%'' ) ';

            SQLWriter(ADOQuery9, True);

            Open;
            liCnt := RecordCount;
            if RecordCount = 0 then begin
               MessageDlgTimer('결산대상 사업장이 존재하지 않습니다.');
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            lvHospi := VarArrayCreate([0, liCnt - 1], VarOleStr);
            while not (EOF) do begin
               lvHospi[liInx] := FieldByName('CCD').AsString;
               Inc(liInx);
               Next;
            end;

            i_Label.Caption := lsStep;
            i_Label.Update;
            i_Gauge.AddProgress(1);

            if i_kbn = 'MM' then begin
               llRc := MonthClose_proc(i_fis_yr, lvHospi, liMaxMM, liCnt, i_Gauge, i_Label);
               if llRc < 1 then begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end
            else begin
               llRc := YearClose_proc(i_fis_yr, i_hospi, liCnt, lvHospi, i_Gauge, i_Label);
               if llRc < 1 then begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;
         end;
      except
         on E: Exception do begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            MessageDlgTimer(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := commit_work(ADOQuery9);
      llRc := 1;
      Result := llRc;
   finally
      i_Gauge.Visible := False;
   end
end;

// 대차대조표,손익계산서 보고식

function gca_p_selGCMDSUMT1(
   ikbn: string;
   icurr_yr: string;
   icurr_tmonth: string;
   ilevel: string;
   ihospi: string;
   var oinY: Variant;
   var ocd_plac: Variant;
   var oacct_bln: Variant;
   var omster_cd: Variant;
   var oacct_cd: Variant;
   var oacct_cdnm: Variant;
   var olevl: Variant;
   var opre1: Variant;
   var opre2: Variant;
   var ocurr1: Variant;
   var ocurr2: Variant;
   var oadd: Variant;
   var odis: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx, liLp: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do begin
         (*차감대상 계정 계산및 자료 select 함수 호출- select_list *)
         llRc := select_list(icurr_yr, ikbn, icurr_tmonth, ihospi, ilevel);
         if llRc < 1 then begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         liLp := 0;
         oinY := VarArrayCreate([0, llRc - 1], VarOleStr);
         ocd_plac := VarArrayCreate([0, llRc - 1], VarOleStr);
         oacct_bln := VarArrayCreate([0, llRc - 1], VarOleStr);
         omster_cd := VarArrayCreate([0, llRc - 1], VarOleStr);
         oacct_cd := VarArrayCreate([0, llRc - 1], VarOleStr);
         oacct_cdnm := VarArrayCreate([0, llRc - 1], VarOleStr);
         olevl := VarArrayCreate([0, llRc - 1], VarOleStr);
         opre1 := VarArrayCreate([0, llRc - 1], VarOleStr);
         opre2 := VarArrayCreate([0, llRc - 1], VarOleStr);
         ocurr1 := VarArrayCreate([0, llRc - 1], VarOleStr);
         ocurr2 := VarArrayCreate([0, llRc - 1], VarOleStr);
         oadd := VarArrayCreate([0, llRc - 1], VarOleStr);
         odis := VarArrayCreate([0, llRc - 1], VarOleStr);

         for liInx := 0 to llRc - 1 do begin
            {2004-07-05
             if ( ikbn = 'PL')  and (r_levl[liInx] ='0' ) then
                Continue; // 손익계산서 보고식은 0 levl은 제외
             }
            Inc(liLp);

            oinY[liLp - 1] := r_inY[liInx];
            ocd_plac[liLp - 1] := r_cd_plac[liInx];
            oacct_bln[liLp - 1] := r_acct_bln[liInx];
            omster_cd[liLp - 1] := r_mster_cd[liInx];
            oacct_cd[liLp - 1] := r_acct_cd[liInx];
            oacct_cdnm[liLp - 1] := r_acct_cdnm[liInx];
            olevl[liLp - 1] := r_levl[liInx];
            opre1[liLp - 1] := r_pre1[liInx];
            opre2[liLp - 1] := r_pre2[liInx];
            ocurr1[liLp - 1] := r_curr1[liInx];
            ocurr2[liLp - 1] := r_curr2[liInx];
            oadd[liLp - 1] := r_add[liInx];
            odis[liLp - 1] := r_dis[liInx];
         end;
         llRc := liLp;
      end;
   except
      on E: Exception do begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := rollback_work(ADOQuery9); // 반드시 rollback을 해줘야 한다. 출력위해..계산해놓은거 모두 rollback해야함.
   llRc := liLp;
   Result := llRc;
end;

// 대차대조표,손익계산서 계정식

function gca_p_selGCMDSUMT2(
   ikbn: string;
   icurr_yr: string;
   icurr_tmonth: string;
   ilevel: string;
   ihospi: string;
   var d_inY: Variant;
   var d_cd_plac: Variant;
   var d_acct_bln: Variant;
   var d_mster_cd: Variant;
   var d_acct_cd: Variant;
   var d_acct_cdnm: Variant;
   var d_levl: Variant;
   var d_pre1: Variant;
   var d_pre2: Variant;
   var d_curr1: Variant;
   var d_curr2: Variant;
   var d_add: Variant;
   var d_dis: Variant;
   var c_inY: Variant;
   var c_cd_plac: Variant;
   var c_acct_bln: Variant;
   var c_mster_cd: Variant;
   var c_acct_cd: Variant;
   var c_acct_cdnm: Variant;
   var c_levl: Variant;
   var c_pre1: Variant;
   var c_pre2: Variant;
   var c_curr1: Variant;
   var c_curr2: Variant;
   var c_add: Variant;
   var c_dis: Variant): LongInt;
var
   ADOQuery9: TADOQuery;
   llRc: Integer;
   lsStep: string;
   liInx: Integer;

   liRowCnt: Integer;
   liDnx, liCnx: Integer;
   lfTot_pre1, lfTot_pre2,
      lfTot_curr1, lfTot_curr2, lfTot_add, lfTot_dis: Double;

   o_DinY,
      o_Dcd_plac,
      o_Dacct_bln,
      o_Dmster_cd,
      o_Dacct_cd,
      o_Dacct_cdnm,
      o_Dlevl,
      o_Dpre1,
      o_Dpre2,
      o_Dcurr1,
      o_Dcurr2,
      o_Dadd,
      o_Ddis,
      o_CinY,
      o_Ccd_plac,
      o_Cacct_bln,
      o_Cmster_cd,
      o_Cacct_cd,
      o_Cacct_cdnm,
      o_Clevl,
      o_Cpre1,
      o_Cpre2,
      o_Ccurr1,
      o_Ccurr2,
      o_Cadd,
      o_Cdis: Variant;
begin
   llRc := 0;

   liDnx := 0;
   liCnx := 0;

   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do begin
         (*차감대상 계정 계산및 자료 select 함수 호출- select_list *)
         llRc := select_list(icurr_yr, ikbn, icurr_tmonth, ihospi, ilevel);

         if llRc < 1 then begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         o_DinY := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dcd_plac := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dacct_bln := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dmster_cd := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dacct_cd := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dacct_cdnm := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dlevl := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dpre1 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dpre2 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dcurr1 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dcurr2 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Dadd := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Ddis := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_CinY := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Ccd_plac := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cacct_bln := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cmster_cd := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cacct_cd := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cacct_cdnm := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Clevl := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cpre1 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cpre2 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Ccurr1 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Ccurr2 := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cadd := VarArrayCreate([0, llRc - 1], VarOleStr);
         o_Cdis := VarArrayCreate([0, llRc - 1], VarOleStr);

         (* loop 안에서 차변계정과 대변계정에 따라 Work Host변수에 값 assign *)
         for liInx := 0 to llRc - 1 do begin

            if (ikbn = 'PL') and
               (r_levl[liInx] = '0') and
               ((r_mster_cd[liInx] = '41') or (r_mster_cd[liInx] = '42') or (r_mster_cd[liInx] = '51') or (r_mster_cd[liInx] = '52')) then
               continue;

            if (r_cd_plac[liInx] = 'D') then (*차변발생내역(자산 or 비용 ) *) begin
               (* 비용+당기순이익금액 구하기 (손익계산서출력시만 해당됨)*)
               if (r_mster_cd[liInx] = '5') or (r_mster_cd[liInx] = '99999') then begin
                  lfTot_pre1 := lfTot_pre1 + StrToFloatDef(r_pre1[liInx], 0);
                  lfTot_pre2 := lfTot_pre2 + StrToFloatDef(r_pre2[liInx], 0);
                  lfTot_curr1 := lfTot_curr1 + StrToFloatDef(r_curr1[liInx], 0);
                  lfTot_curr2 := lfTot_curr2 + StrToFloatDef(r_curr2[liInx], 0);
                  lfTot_add := lfTot_add + StrToFloatDef(r_add[liInx], 0);
                  lfTot_dis := lfTot_dis + StrToFloatDef(r_dis[liInx], 0);
               end;

               o_DinY[liDnx] := r_inY[liInx];
               o_Dcd_plac[liDnx] := r_cd_plac[liInx];
               o_Dacct_bln[liDnx] := r_acct_bln[liInx];
               o_Dmster_cd[liDnx] := r_mster_cd[liInx];
               o_Dacct_cd[liDnx] := r_acct_cd[liInx];
               o_Dacct_cdnm[liDnx] := r_acct_cdnm[liInx];
               o_Dlevl[liDnx] := r_levl[liInx];
               o_Dpre1[liDnx] := r_pre1[liInx];
               o_Dpre2[liDnx] := r_pre2[liInx];
               o_Dcurr1[liDnx] := r_curr1[liInx];
               o_Dcurr2[liDnx] := r_curr2[liInx];
               o_Dadd[liDnx] := r_add[liInx];
               o_Ddis[liDnx] := r_dis[liInx];

               Inc(liDnx);
            end
            else if (r_cd_plac[liInx] = 'C') then (*대번발생내역( (부채+자본) / 수익)*) begin
               (*부채+자본 금액 구하기 (대차대조표출력시만 해당됨)*)
               if (r_acct_bln[liInx] = '29') or (r_acct_bln[liInx] = '39') then begin
                  lfTot_pre1 := lfTot_pre1 + StrToFloatDef(r_pre1[liInx], 0);
                  lfTot_pre2 := lfTot_pre2 + StrToFloatDef(r_pre2[liInx], 0);
                  lfTot_curr1 := lfTot_curr1 + StrToFloatDef(r_curr1[liInx], 0);
                  lfTot_curr2 := lfTot_curr2 + StrToFloatDef(r_curr2[liInx], 0);
                  lfTot_add := lfTot_add + StrToFloatDef(r_add[liInx], 0);
                  lfTot_dis := lfTot_dis + StrToFloatDef(r_dis[liInx], 0);
               end;
               o_CinY[liCnx] := r_inY[liInx];
               o_Ccd_plac[liCnx] := r_cd_plac[liInx];
               o_Cacct_bln[liCnx] := r_acct_bln[liInx];
               o_Cmster_cd[liCnx] := r_mster_cd[liInx];
               o_Cacct_cd[liCnx] := r_acct_cd[liInx];
               o_Cacct_cdnm[liCnx] := r_acct_cdnm[liInx];
               o_Clevl[liCnx] := r_levl[liInx];
               o_Cpre1[liCnx] := r_pre1[liInx];
               o_Cpre2[liCnx] := r_pre2[liInx];
               o_Ccurr1[liCnx] := r_curr1[liInx];
               o_Ccurr2[liCnx] := r_curr2[liInx];
               o_Cadd[liCnx] := r_add[liInx];
               o_Cdis[liCnx] := r_dis[liInx];
               Inc(liCnx);
            end;
         end; (*end-for liInx := 0 to  llRc-1 do*)

         (* 대차대조표일경우는 대변마지막에 (부채+자본합계) 추가 함 *)
         if (liCnx <> 0) and (ikbn = 'BS') then begin
            o_CinY[liCnx] := 'Y';
            o_Ccd_plac[liCnx] := 'C';
            o_Cacct_bln[liCnx] := '';
            o_Cmster_cd[liCnx] := '';
            o_Cacct_cd[liCnx] := '';
            o_Cacct_cdnm[liCnx] := '부채 + 자본총계';
            o_Clevl[liCnx] := '0';
            o_Cpre1[liCnx] := FloatToStr(lfTot_pre1);
            o_Cpre2[liCnx] := FloatToStr(lfTot_pre2);
            o_Ccurr1[liCnx] := FloatToStr(lfTot_curr1);
            o_Ccurr2[liCnx] := FloatToStr(lfTot_curr2);

            if ((lfTot_curr1 - lfTot_pre1) >= 0) then begin
               o_Cadd[liCnx] := FloatToStr(lfTot_curr1 - lfTot_pre1);
               o_Cdis[liCnx] := '0';
            end
            else begin
               o_Cadd[liCnx] := '0';
               o_Cdis[liCnx] := FloatToStr(lfTot_pre1 - lfTot_curr1);
            end;

            Inc(liCnx);
         end;

         (* 손익계산서일경우는 차변마지막에 (비용+당기순이익합계) 추가 함 *)
         if (liDnx <> 0) and (ikbn = 'PL') then begin

            o_DinY[liDnx] := 'Y';
            o_Dcd_plac[liDnx] := 'D';
            o_Dacct_bln[liDnx] := '';
            o_Dmster_cd[liDnx] := '';
            o_Dacct_cd[liDnx] := '';
            o_Dacct_cdnm[liDnx] := '비용총계';
            o_Dlevl[liDnx] := '0';
            o_Dpre1[liDnx] := FloatToStr(lfTot_pre1);
            o_Dpre2[liDnx] := FloatToStr(lfTot_pre2);
            o_Dcurr1[liDnx] := FloatToStr(lfTot_curr1);
            o_Dcurr2[liDnx] := FloatToStr(lfTot_curr2);

            if ((lfTot_curr1 - lfTot_pre1) >= 0) then begin
               o_Dadd[liDnx] := FloatToStr(lfTot_curr1 - lfTot_pre1);
               o_Ddis[liDnx] := '0';
            end
            else begin
               o_Dadd[liDnx] := '0';
               o_Ddis[liDnx] := FloatToStr(lfTot_pre1 - lfTot_curr1);
            end;

            Inc(liDnx);
         end;

         (*차변건수 대변건수 비교해서 많은쪽 배열의 마지막에 합계 표시 *)
         if (liDnx >= liCnx) then begin

            (*차변발생건수가 많을경우 대변마지막은 차변건수마지막   배열방에 저장함..*)
            o_CinY[liDnx - 1] := o_CinY[liCnx - 1];
            o_Ccd_plac[liDnx - 1] := o_Ccd_plac[liCnx - 1];
            o_Cacct_bln[liDnx - 1] := o_Cacct_bln[liCnx - 1];
            o_Cmster_cd[liDnx - 1] := o_Cmster_cd[liCnx - 1];
            o_Cacct_cd[liDnx - 1] := o_Cacct_cd[liCnx - 1];
            o_Cacct_cdnm[liDnx - 1] := o_Cacct_cdnm[liCnx - 1];
            o_Clevl[liDnx - 1] := o_Clevl[liCnx - 1];
            o_Cpre1[liDnx - 1] := o_Cpre1[liCnx - 1];
            o_Cpre2[liDnx - 1] := o_Cpre2[liCnx - 1];
            o_Ccurr1[liDnx - 1] := o_Ccurr1[liCnx - 1];
            o_Ccurr2[liDnx - 1] := o_Ccurr2[liCnx - 1];
            o_Cadd[liDnx - 1] := o_Cadd[liCnx - 1];
            o_Cdis[liDnx - 1] := o_Cdis[liCnx - 1];

            (*기존 (마지막)대변배열에 값은 ''로 설정함 *)
            o_CinY[liCnx - 1] := '';
            o_Ccd_plac[liCnx - 1] := '';
            o_Cacct_bln[liCnx - 1] := '';
            o_Cmster_cd[liCnx - 1] := '';
            o_Cacct_cd[liCnx - 1] := '';
            o_Cacct_cdnm[liCnx - 1] := '';
            o_Clevl[liCnx - 1] := '';
            o_Cpre1[liCnx - 1] := '';
            o_Cpre2[liCnx - 1] := '';
            o_Ccurr1[liCnx - 1] := '';
            o_Ccurr2[liCnx - 1] := '';
            o_Cadd[liCnx - 1] := '';
            o_Cdis[liCnx - 1] := '';

            liRowCnt := liDnx;
         end
         else begin
            (*대변발생건수가 많을경우 차변마지막건(자산합계)은 대변건수마지막
             배열방에 저장함..*)

            o_DinY[liCnx - 1] := o_DinY[liDnx - 1];
            o_Dcd_plac[liCnx - 1] := o_Dcd_plac[liDnx - 1];
            o_Dacct_bln[liCnx - 1] := o_Dacct_bln[liDnx - 1];
            o_Dmster_cd[liCnx - 1] := o_Dmster_cd[liDnx - 1];
            o_Dacct_cd[liCnx - 1] := o_Dacct_cd[liDnx - 1];
            o_Dacct_cdnm[liCnx - 1] := o_Dacct_cdnm[liDnx - 1];
            o_Dlevl[liCnx - 1] := o_Dlevl[liDnx - 1];
            o_Dpre1[liCnx - 1] := o_Dpre1[liDnx - 1];
            o_Dpre2[liCnx - 1] := o_Dpre2[liDnx - 1];
            o_Dcurr1[liCnx - 1] := o_Dcurr1[liDnx - 1];
            o_Dcurr2[liCnx - 1] := o_Dcurr2[liDnx - 1];
            o_Dadd[liCnx - 1] := o_Dadd[liDnx - 1];
            o_Ddis[liCnx - 1] := o_Ddis[liDnx - 1];

            (*기존 (마지막)차변배열에 값은 ''로 설정함 *)
            o_DinY[liDnx - 1] := '';
            o_Dcd_plac[liDnx - 1] := '';
            o_Dacct_bln[liDnx - 1] := '';
            o_Dmster_cd[liDnx - 1] := '';
            o_Dacct_cd[liDnx - 1] := '';
            o_Dacct_cdnm[liDnx - 1] := '';
            o_Dlevl[liDnx - 1] := '';
            o_Dpre1[liDnx - 1] := '';
            o_Dpre2[liDnx - 1] := '';
            o_Dcurr1[liDnx - 1] := '';
            o_Dcurr2[liDnx - 1] := '';
            o_Dadd[liDnx - 1] := '';
            o_Ddis[liDnx - 1] := '';

            liRowCnt := liCnx;
         end;
         d_inY := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_cd_plac := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_acct_bln := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_mster_cd := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_acct_cd := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_acct_cdnm := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_levl := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_pre1 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_pre2 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_curr1 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_curr2 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_add := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         d_dis := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_inY := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_cd_plac := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_acct_bln := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_mster_cd := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_acct_cd := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_acct_cdnm := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_levl := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_pre1 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_pre2 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_curr1 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_curr2 := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_add := VarArrayCreate([0, liRowCnt - 1], VarOleStr);
         c_dis := VarArrayCreate([0, liRowCnt - 1], VarOleStr);

         for liInx := 0 to liRowCnt - 1 do begin
            d_inY[liInx] := o_DinY[liInx];
            d_cd_plac[liInx] := o_Dcd_plac[liInx];
            d_acct_bln[liInx] := o_Dacct_bln[liInx];
            d_mster_cd[liInx] := o_Dmster_cd[liInx];
            d_acct_cd[liInx] := o_Dacct_cd[liInx];
            d_acct_cdnm[liInx] := o_Dacct_cdnm[liInx];
            d_levl[liInx] := o_Dlevl[liInx];
            d_pre1[liInx] := o_Dpre1[liInx];
            d_pre2[liInx] := o_Dpre2[liInx];
            d_curr1[liInx] := o_Dcurr1[liInx];
            d_curr2[liInx] := o_Dcurr2[liInx];
            d_add[liInx] := o_Dadd[liInx];
            d_dis[liInx] := o_Ddis[liInx];
            c_inY[liInx] := o_CinY[liInx];
            c_cd_plac[liInx] := o_Ccd_plac[liInx];
            c_acct_bln[liInx] := o_Cacct_bln[liInx];
            c_mster_cd[liInx] := o_Cmster_cd[liInx];
            c_acct_cd[liInx] := o_Cacct_cd[liInx];
            c_acct_cdnm[liInx] := o_Cacct_cdnm[liInx];
            c_levl[liInx] := o_Clevl[liInx];
            c_pre1[liInx] := o_Cpre1[liInx];
            c_pre2[liInx] := o_Cpre2[liInx];
            c_curr1[liInx] := o_Ccurr1[liInx];
            c_curr2[liInx] := o_Ccurr2[liInx];
            c_add[liInx] := o_Cadd[liInx];
            c_dis[liInx] := o_Cdis[liInx];
         end;
      end;
   except
      on E: Exception do begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := rollback_work(ADOQuery9); //반드시 rollback을 해줘야 한다. 출력위해..계산해놓은거 모두 rollback해야함.
   llRc := liRowCnt;
   Result := llRc;
end;

function gca_p_updGCMDSLIP(iregdte: string;       // 가전표등록일자
   ifis_dte: string;                              // 가전표지출예정일자
   islp_cd: string;                               // 가전표코드
   iseqno: string;                                // 가전표일련번호
   islp_act_cd: string;                           // 가전표처리단계
   iuserid: string;                               // 수정자
   iexenm: string): Integer;                      // 실행프로그램
var
   wADOQuery: TADOQuery;
   wRc : Integer;
begin
   Result := 0;
   wRc := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   try
      // 가전표에 전표처리단계와 예산합의번호 수정
      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'update GCMDSLIP '
         + '   set    UPDTPS      = rtrim(''' + iuserid + '''), '
            + '       SLP_ACT_CD  = rtrim(''' + islp_act_cd + ''')  '
            + ' where REGDTE = ISNULL(''' + iregdte + ''', ''' + gSysDate + ''') '
            + '   and SLP_CD = ''' + islp_cd + ''''
            + '   and SEQNO  = ''' + iseqno + '''';

         SQLWriter(wADOQuery);

         ExecSql;

      end;
   except
      on E: Exception do
      begin
         MessageDlgTimer('가전표 처리단계 수정 중 오류가 발생했습니다..' + #13#10 + '[' + E.Message + ']');
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         Exit;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

end.

