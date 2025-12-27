unit gca_p_20;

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
(*총계정원장 내역 조회*)
function select_list(w_curr_yr, w_kbn, w_curr_tmonth, w_hospi, w_levl: string): Integer;

(*차감대상계정의 MSTER_CD계정금액 차감 *)
function calc_listamt(w_curr_yr, w_kbn, w_curr_tmonth, w_hospi, w_levl: string; Acnt: Integer): Integer;

//  예금대체전표 신규등록, 수정
function gca_p_saveGCSLIPFT2(var slpseq: string;
   cnt: string;
   i_fis_dte: string;
   i_slp_cd: string;
   i_bilno: string;
   i_sdte: string;
   i_edte: string;
   i_dept_cd: string;
   i_reg_usr: string;
   i_State: Variant;
   i_hospi: Variant;
   i_rowno: Variant;
   i_fis_acct: Variant;
   i_accno: Variant;
   i_d_mony: Variant;
   i_c_mony: Variant;
   i_funds_cd: Variant;
   i_svg_trs_cd: Variant;
   i_comments: Variant;
   i_acc_funds_knd: Variant;
   i_acc_svg_cd: Variant;
   i_acc_bnk_cd: Variant;
   i_acc_bilno: Variant): Integer;

function gca_p_saveGCSSSMNT(i_fis_yr: string;
   i_hospi: string;
   i_kbn: string;
   i_Gauge: TGauge;
   i_Label: TLabel): LongInt;

function gca_p_selGCSSSMNT2(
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

function gca_p_selGCSSSMNT1(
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

// 재고자산 불출  내역  자동대체결의
function gca_p_saveGCSLPOUT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   icost_unt: string;
   ifis_yr: string;
   ifis_month: string;
   ifis_dte: string;
   islpno: string;
   ihospi: string;
   icnt: string;
   iacct_cd: Variant;
   ititle: Variant;
   iave_prc, iave_mov: Variant;
   iave_return: Variant;
   iave_return1: Variant;
   irowno: Variant;
   icalc_ave: Variant;
   idept_cd_prc: Variant): Integer;

// 재고자산 불출내역 자동대체결의삭제
function gca_p_delGCSLPOUT(ifis_dte: string;
   islpno: string;
   ihospi: string): Integer;

// 전표테이블에 신규등록
function insertGCSLIPFT27(Aacct_cd: string;
   Acd_yn: string;
   Amony: Double): Integer;

// 전표테이블수정
function updateGCSLIPFT27(Aacct_cd: string;
   Acd_yn: string;
   ARowNo: string;
   Amony: Double): Integer;

// 일일의료수입결의를 위해 원무의료수입테이블에서 계정별 내역 조회생성
function gca_p_selGCSLPWNT(ifis_dte: string;
   ifrom_dte: string;
   ito_dte: string;
   ihospi: string;
   iworktype: string;
   iuserid: string): Integer;

// 급여결의를 위해 급여테이블에서 계정별 내역 조회생성
function gca_p_selGCSLPAYT(ipy_dt: string;
   ihospi: string;
   ipart: string): Integer;

// 급여결의처리
function gca_p_saveGCSLPAYT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   icost_unt: string;
   ipy_dt: string;
   ipart: string;
   ifis_dte: string;
   iregdte: string;
   islpno: string;
   icheck_row: string;
   icheck_amt: string;
   icnt: Integer;
   istate: Variant;
   ihospi: Variant;
   iacct_cd: Variant;
   iacct_nm: Variant;
   icd_yn: Variant;
   ititle: Variant;
   iac_amt: Variant;
   iac_row: Variant;
   icc_acct: Variant;
   icc_amt: Variant;
   icc_row: Variant;
   idd_acct: Variant;
   idd_amt: Variant;
   idd_row: Variant): Integer;

function Set_GCSLPAYT(wQuery: TADOQuery; sRet: Integer; s_py_dt, s_part, s_acct_cd, s_hospi: string; Gbn: string): Integer;

// 가전표테이블에 신규등록
function insertGCPSLPFT(Aacct_cd, Acd_yn: string; Amony: Double): Integer;

// 가전표테이블에 수정
function updateGCPSLPFT(Aacct_cd, Acd_yn, Arowno: string; Amony: Double): Integer;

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
   w_ave_tot, w_ave_prc, w_ave_mov: string; // 불출결의금액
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

var
      t10: String;
      t20: Double;

implementation

uses GCCmnDMT,
   GCCommon,
   mUtils
, DebugPrint, uLoggerConst, uLogger;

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
             lsStep := '대차대조표 당기순이익계정의 상위계정 조회';
             i_Label.Caption := lsStep;
             i_Label.Update;
             i_Gauge.AddProgress(1);

             SQL.Text := ' SELECT AA.ACCT_CD   SUP_ACCT                                                   '
                       + '  FROM GCCACCTT AA, GCCACCTT_CON BB                                             '
                       + ' WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) '
                       + '   and BB.ACCT_CD = ''' + CURRENT_PROFIT_ACCT + ''' ';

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

                     SQL.Text := 'SELECT COUNT(1)  CNT'
                  + '  FROM GCSSSMNT'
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
                  + '  FROM  GCSSSMNT                                             '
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

                     SQL.Text := ' UPDATE GCSSSMNT                                       '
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

               SQL.Text :=
                    ' SELECT isnull(SUM((case when ACCT_CD = ''10000'' then MC_SUM else MD_SUM * -1 end )),0)  MD_SUM, '
                  + '        isnull(SUM((case when ACCT_CD = ''10000'' then MD_SUM else MC_SUM * -1 end )),0)  MC_SUM  '
                  + '   FROM GCSSSMNT                                         '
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
                     SQL.Text := ' SELECT COUNT(1) CNT  FROM GCSSSMNT                    '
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
                        SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                            '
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
                        SQL.Text := ' UPDATE GCSSSMNT                                                   '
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
                  + '   FROM GCSSSMNT A, GCCACCTT B                          '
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
               SQL.Text := ' SELECT COUNT(1) CNT FROM GCSSSMNT                '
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
                  SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                            '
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
                  SQL.Text := ' UPDATE GCSSSMNT                                       '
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
               SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN =5 THEN MC_SUM * -1 ELSE MD_SUM END ))  MD_SUM,'
                  + CRLF + '        SUM((CASE WHEN B.ACCT_BLN =5 THEN MD_SUM * -1 ELSE MC_SUM END ))  MC_SUM '
                  + CRLF + '   FROM GCSSSMNT  A, GCCACCTT B'
                  + CRLF + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + CRLF + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + CRLF + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + CRLF + '    AND A.ACCT_CD IN (''59999'',''60000'',''70000'')'
                  + CRLF + '    AND A.ACCT_CD = B.ACCT_CD'
                  + CRLF + '    AND MGTITEM1 IS NULL'
                  + CRLF + '    AND MGTITEM2 IS NULL'
                  + CRLF + '    AND MGTITEM3 IS NULL';

               SQLWriter(ADOQuery9, True);
               Open;
               if Not Eof then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end else
               begin
                  lfDincome := 0;
                  lfCincome := 0;
               end;

               Close;
               SQL.Clear;
               lsStep := '경상이익계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 9
               SQL.Text := ' SELECT COUNT(1) CNT  FROM GCSSSMNT                    '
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
                  SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                            '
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
                  SQL.Text := ' UPDATE GCSSSMNT                                       '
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
               SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN =5 THEN MC_SUM * -1 ELSE MD_SUM END ))  MD_SUM,'
                  + CRLF + '        SUM((CASE WHEN B.ACCT_BLN =5 THEN MD_SUM * -1 ELSE MC_SUM END ))  MC_SUM '
                  + CRLF + '   FROM GCSSSMNT  A, GCCACCTT B'
                  + CRLF + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + CRLF + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + CRLF + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  //+ CRLF + '    AND A.ACCT_CD IN (''79999'',''80000'',''90000'')   '
                  + CRLF + '    AND A.ACCT_CD IN (''59999'',''60000'',''70000'')'
                  + CRLF + '    AND A.ACCT_CD = B.ACCT_CD'
                  + CRLF + '    AND MGTITEM1 IS NULL'
                  + CRLF + '    AND MGTITEM2 IS NULL'
                  + CRLF + '    AND MGTITEM3 IS NULL';

               SQLWriter(ADOQuery9, True);
               Open;
               if Not Eof then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end else
               begin
                  lfDincome := 0;
                  lfCincome := 0;
               end;



               Close;
               SQL.Clear;
               lsStep := '법인세차감전순이익계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 13
               SQL.Text := ' SELECT COUNT(1) CNT  FROM GCSSSMNT                    '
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
                  SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                     '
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
                  SQL.Text := ' UPDATE GCSSSMNT                                       '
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


              (* 2017.1.24 계정 신규 생성 및 정비에 따른 경리팀 요청 신규 추가 계정이며, 산식도 추가함.

                   고유목적사업준비금설정전당기순이익의 차변합계(당월감소, 99200) = 법인세차감전순이익차변금액(당월감소, 98000)
                                                                                  - 의료외비용대변금액(당월감소, 99100)

                   고유목적사업준비금설정전당기순이익의 대변합계(당월증가, 99200) = 법인세차감전순이익차변금액(당월증가, 98000)
                                                                                  - 의료외비용대변금액(당월증가, 99100)
                   따라서 계정구분이 5, 6(비용, 법인세비용)이면 -1을 곱하여준다


                  법인세차감전순이익의 차변합계(당월감소)=  의료이익차변금액(당월감소)
                                                          + 의료외수익차변금액(당월감소)
                                                          - 의료외비용대변금액(당월감소)

                   법인세차감전순이익의 대변합계(당월증가)=  의료이익대변금액(당월증가)
                                                           + 의료외수익대변금액(당월증가)
                                                           - 의료외비용차변금액(당월증가)
                   따라서 계정구분이 5(비용)이면 -1을 곱하여준다


               *)

               Close;
               SQL.Clear;
               lsStep := '고유목적사업준비금설정전당기순이익금액 재계산금액 조회';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 12
               //SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN = 6 THEN SUM(MD_SUM)*-1 ELSE SUM(MC_SUM) END ))  MD_SUM, '
               //   + '               SUM((CASE WHEN B.ACCT_BLN = 6 THEN SUM(MC_SUM)*-1 ELSE SUM(MD_SUM) END ))  MC_SUM, '
               //   + '               COUNT(1)                                                                      CNT  '
               //   + '   FROM GCSSSMNT  A, GCCACCTT B                        '
               //   + '  WHERE FIS_YR    = ''' + AFisYR + ''''
               //   + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
               //   + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
               //   + '    AND A.ACCT_CD IN (''98000'',''99100'')             '
               //   + '    AND A.ACCT_CD = B.ACCT_CD                          '
               //   + '    AND MGTITEM1 IS NULL                               '
               //   + '    AND MGTITEM2 IS NULL                               '
               //   + '    AND MGTITEM3 IS NULL                               '
               //   + ' GROUP BY B.ACCT_BLN                                   ';
               SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN = 6 THEN MC_SUM * -1 ELSE MD_SUM END ))  MD_SUM,'
                  + CRLF + '        SUM((CASE WHEN B.ACCT_BLN = 6 THEN MD_SUM * -1 ELSE MC_SUM END ))  MC_SUM '
                  + CRLF + '   FROM GCSSSMNT  A, GCCACCTT B'
                  + CRLF + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + CRLF + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + CRLF + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + CRLF + '    AND A.ACCT_CD IN (''98000'',''99100'')'
                  + CRLF + '    AND A.ACCT_CD = B.ACCT_CD'
                  + CRLF + '    AND MGTITEM1 IS NULL'
                  + CRLF + '    AND MGTITEM2 IS NULL'
                  + CRLF + '    AND MGTITEM3 IS NULL';
               SQLWriter(ADOQuery9, True);
               Open;
               if Not Eof then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end else
               begin
                  lfDincome := 0;
                  lfCincome := 0;
               end;

               Close;
               SQL.Clear;
               lsStep := '고유목적사업준비금설정전당기순이익금액 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 13
               SQL.Text := ' SELECT COUNT(1) CNT  FROM GCSSSMNT                    '
                  + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                  + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  + '    AND ACCT_CD   = ''99200''                          '
                  + '    AND MGTITEM1 IS NULL                               '
                  + '    AND MGTITEM2 IS NULL                               '
                  + '    AND MGTITEM3 IS NULL                               ';

               SQLWriter(ADOQuery9, True);

               Open;
               if FieldByName('CNT').AsInteger = 0 then begin
                  Close;
                  SQL.Clear;
                  lsStep := '고유목적사업준비금설정전당기순이익금액 설정 -등록 ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 14
                  SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                            '
                     + '                      FIS_MONTH,                         '
                     + '                      HOSPI    ,                         '
                     + '                      ACCT_CD  ,                         '
                     + '                      MD_SUM   ,                         '
                     + '                      MC_SUM   )                         '
                     + '              VALUES( ''' + AFisYR + ''''
                     + '                    , ''' + Format('%2.2d', [liMM]) + ''''
                     + '                    , ''' + AHospi[liInx] + ''''
                     + '                    , ''99200''                          '
                     + '                    , ' + FloatToStr(lfDincome)
                     + '                    , ' + FloatToStr(lfCincome) + ' )';

                  SQLWriter(ADOQuery9, True);

                  ExecSQL;
               end
               else begin
                  // 법인세차감전순이익 = 경상이익 금액이랑 동일하게 처리 (2004-07-26)
                  Close;
                  SQL.Clear;
                  lsStep := '고유목적사업준비금설정전당기순이익금액 설정 -수정  ';
                  i_Label.Caption := lsStep;
                  i_Label.Update;
                  i_Gauge.AddProgress(1); // step 15
                  SQL.Text := ' UPDATE GCSSSMNT                                       '
//                     + '    SET MD_SUM    = ' + FloatToStr(lfCincome)
//                     + '       ,MC_SUM    = ' + FloatToStr(lfDincome)
                     + '    SET MD_SUM    = ' + FloatToStr(lfDincome)
                     + '       ,MC_SUM    = ' + FloatToStr(lfCincome)
                     + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                     + '    AND FIS_MONTH = ''' + Format('%2.2d', [liMM]) + ''''
                     + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                     + '    AND ACCT_CD   = ''99200''                          '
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
               //SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN =6 THEN SUM(MC_SUM)*-1 ELSE SUM(MD_SUM) END ))  MD_SUM, '
               //   + '        SUM((CASE WHEN B.ACCT_BLN =6 THEN SUM(MD_SUM)*-1 ELSE SUM(MC_SUM) END ))  MC_SUM, '
               //   + '        COUNT(1)                                                                  CNT     '
               //   + '   FROM GCSSSMNT  A, GCCACCTT B                        '
               //   + '  WHERE FIS_YR    = ''' + AFisYR + ''''
               //   + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
               //   + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
               //   + '    AND A.ACCT_CD IN (''98000'',''99000'')             '
               //   + '    AND A.ACCT_CD = B.ACCT_CD                          '
               //   + '    AND MGTITEM1 IS NULL                               '
               //   + '    AND MGTITEM2 IS NULL                               '
               //   + '    AND MGTITEM3 IS NULL                               '
               //   + ' GROUP BY B.ACCT_BLN                                   ';
               SQL.Text := ' SELECT SUM((CASE WHEN B.ACCT_BLN = 6 THEN MC_SUM * -1 ELSE MD_SUM END ))  MD_SUM,'
                  + CRLF + '        SUM((CASE WHEN B.ACCT_BLN = 6 THEN MD_SUM * -1 ELSE MC_SUM END ))  MC_SUM '
                  + CRLF + '   FROM GCSSSMNT  A, GCCACCTT B'
                  + CRLF + '  WHERE FIS_YR    = ''' + AFisYR + ''''
                  + CRLF + '    AND FIS_MONTH = ''' + Format('%2.2D', [liMM]) + ''''
                  + CRLF + '    AND HOSPI     = ''' + AHospi[liInx] + ''''
                  //+ CRLF + '    AND A.ACCT_CD IN (''98000'',''99100'')'
                  + CRLF + '    AND A.ACCT_CD IN (''99200'',''99300'',''99400'')'
                  + CRLF + '    AND A.ACCT_CD = B.ACCT_CD'
                  + CRLF + '    AND MGTITEM1 IS NULL'
                  + CRLF + '    AND MGTITEM2 IS NULL'
                  + CRLF + '    AND MGTITEM3 IS NULL';
               SQLWriter(ADOQuery9, True);
               Open;

               if Not Eof then begin
                  lfDincome := FieldByName('MD_SUM').AsFloat;
                  lfCincome := FieldByName('MC_SUM').AsFloat;
               end else
               begin
                  lfDincome := 0;
                  lfCincome := 0;
               end;

               Close;
               SQL.Clear;
               lsStep := '당기순이익계정 존재 체크 ';
               i_Label.Caption := lsStep;
               i_Label.Update;
               i_Gauge.AddProgress(1); // step 17
               SQL.Text := ' SELECT COUNT(1) CNT FROM GCSSSMNT                     '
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
                  SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                            '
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
                  SQL.Text := ' UPDATE GCSSSMNT                                       '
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
         (* 재작업을 위해서 기존 이월자료(00)자료는 삭제한다.  *)
         Close;
         SQL.Clear;
         lsStep := '재작업을 위해서 기존 이월자료(00)자료는 삭제';
         i_Label.Caption := lsStep;
         i_Label.Update;
         i_Gauge.AddProgress(1); // step 1

         SQL.Text := ' DELETE                                                                 '
            + '  FROM GCSSSMNT                                                         '
            + ' WHERE FIS_YR    = convert(varchar, convert(int, ''' + AFisYR + ''')+1) '
            + '   AND FIS_MONTH = ''00''                                               '
            + '   AND HOSPI    LIKE isnull( rtrim( ''' + AHospi + '''),''%'')          ';
         ExecSQL;

         (* 손익계산서 계정과 이익잉여금하위 계정을 제외한 모든 계정은
             00월-12월 sum하여 insert                                  *)
         SQL.Clear;
         lsStep := ' 손익계산서 계정과 이익잉여금하위 계정을 제외한 모든 계정 이월';
         i_Label.Caption := lsStep;
         i_Label.Update;
         i_Gauge.AddProgress(1); // step 1

         SQL.Text := 'INSERT INTO GCSSSMNT(FIS_YR,                                       '
            + '                      FIS_MONTH,                                          '
            + '                      ACCT_CD,                                            '
            + '                      HOSPI  ,                                            '
            + '                      MD_SUM ,                                            '
            + '                      MC_SUM)                                             '
            + '            SELECT convert(varchar, convert(int, ''' + AFisYR + ''')+1)   '
            + '                  ,''00''                                                 '
            + '                  ,ACCT_CD                                                '
            + '                  ,HOSPI                                                  '
            + '                  ,SUM(MD_SUM)                                            '
            + '                  ,SUM(MC_SUM)                                            '
            + '              FROM GCSSSMNT                                               '
            + '             WHERE FIS_YR = ''' + AFisYR + '''                           '
            + '               AND ACCT_CD NOT IN ( SELECT ACCT_CD                        '
            + '                                      FROM GCCACCTT                       '
            + '                                     WHERE ACCT_CD LIKE ''32%''           '
            + '                                        OR ACCT_BLN IN (4, 5) )           '
            + '               AND HOSPI  LIKE isnull( rtrim( ''' + AHospi + '''),''%'')  '
            + '               AND MGTITEM1 IS NULL                                       '
            + '               AND MGTITEM2 IS NULL                                       '
            + '               AND MGTITEM3 IS NULL                                       '
            + '             GROUP BY FIS_YR, ACCT_CD, HOSPI                              ';
         LogWrite(TraceValue, '년 결산', 'YearClose_proc' + CRLF + SQLDebug(ADOQuery9));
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
               + '  FROM GCSSSMNT                                                   '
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
               SQL.Text := ' INSERT INTO GCSSSMNT(FIS_YR,                                             '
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
         SQL.ADD('   FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N'') CC ,                        ');
         SQL.ADD('        (SELECT ACCT_CD,                      ');
         SQL.ADD('                SUM((case when FIS_YR = convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then ISNULL(MD_SUM,0) ELSE 0 end)) PRE_DSUM, ');
         SQL.ADD('                SUM((case when FIS_YR = convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then ISNULL(MC_SUM,0) ELSE 0 end)) PRE_CSUM, ');
         SQL.ADD('                SUM((case when FIS_YR = ''' + w_curr_yr + ''' then ISNULL(MD_SUM,0) ELSE 0 end))  CURR_DSUM,                                  ');
         SQL.ADD('                SUM((case when FIS_YR = ''' + w_curr_yr + ''' then ISNULL(MC_SUM,0) ELSE 0 end))  CURR_CSUM                                   ');
         SQL.ADD('           FROM GCSSSMNT                                                                                                              ');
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
         SQL.ADD('                        WHERE LEVL <= ' + w_levl + ' ) ');

         LogWrite(TraceValue, 'SQL', 'select_list' + CRLF + SQLDebug(ADOQuery9));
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
//// 2010-03-31
//         SQL.ADD('       FROM  GCCACCTT  CC,                                                                                                                 ');
         SQL.ADD('       FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N'') CC ,                        ');
//////////////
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
         SQL.ADD('               FROM GCSSSMNT                                                                                                               ');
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
///// 2010-03-31
//         SQL.ADD('         FROM GCCACCTT  CC ,                                                                                                               ');
         SQL.ADD('         FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N'') CC ,                        ');
///////////
         SQL.ADD('              (SELECT ACCT_CD,                                                                                                             ');
         SQL.ADD('                      SUM((case when FIS_YR =convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then MD_SUM else 0 end))  PRE_DSUM,  ');
         SQL.ADD('                      SUM((case when FIS_YR =convert(varchar, convert(int, ''' + w_curr_yr + ''') -1) then MC_SUM else 0 end))  PRE_CSUM,  ');
         SQL.ADD('                      SUM((case when FIS_YR =''' + w_curr_yr + ''' then MD_SUM else 0 end))  CURR_DSUM,                                    ');
         SQL.ADD('                      SUM((case when FIS_YR =''' + w_curr_yr + ''' then MC_SUM else 0 end))  CURR_CSUM                                     ');
         SQL.ADD('                FROM GCSSSMNT                                                                                                              ');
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
         //2004-07-05  SQL.ADD('  ORDER BY  ACCT_BLN,  MSTER_CD
// 2010-03-31                                                                                                               ');
//         SQL.ADD('  ORDER BY (case when ''' + w_kbn + ''' =''BS'' then ACCT_BLN else '''' end),  MSTER_CD, ACCT_CD                                            ');

         if w_kbn = 'BS' then
         begin
            SQL.ADD(' ORDER BY (case when RTRIM(ACCT_BLN)   = ''2'' then RTRIM(ACCT_BLN) else ''0'' end),                       ');
            SQL.ADD('          (case when RTRIM(A.MSTER_CD) = '' 999'' then A.ACCT_CD else SUBSTRING(A.MSTER_CD,1,5) end)       ');
         end
         else
            SQL.ADD('  ORDER BY (case when ''' + w_kbn + ''' =''BS'' then ACCT_BLN else '''' end),  MSTER_CD, ACCT_CD           ');

////////
         LogWrite(TraceValue, 'SQL', 'select_list' + CRLF + SQLDebug(ADOQuery9));
         SQLWriter(ADOQuery9);

         Open;
         //CDSToExcel(ADOQuery9);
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
                 t10 :=  r_acct_cdnm[liInx];
                 t20 := FieldByName('PRE1').AsFloat;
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
            SQL.Text := ' update GCSSSMNT                                                                                       '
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
            SQL.Text := ' update GCSSSMNT                                                                                       '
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
            SQL.Text := ' update GCSSSMNT                                                                                       '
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
            SQL.Text := ' update GCSSSMNT                                                                                       '
               + '   set MD_SUM = isnull(MD_SUM,0) - convert(float, ''' + w_curr_dsum[liInx] + ''')                      '
               + '      ,MC_SUM = isnull(MC_SUM,0) - convert(float, ''' + w_curr_csum[liInx] + ''')                      '
               + ' where FIS_YR    = ''' + w_curr_yr + '''                                                               '
               + '   and FIS_MONTH = ''' + w_curr_tmonth + '''                                                           '
               + '   and HOSPI     = isnull( rtrim (''' + w_hospi + '''),''1'')                                          '
               + '   and ACCT_CD   IN ( select AA.ACCT_CD         '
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

//  예금대체전표 신규등록, 수정

function gca_p_saveGCSLIPFT2(var slpseq: string;
   cnt: string;
   i_fis_dte: string;
   i_slp_cd: string;
   i_bilno: string;
   i_sdte: string;
   i_edte: string;
   i_dept_cd: string;
   i_reg_usr: string;
   i_State: Variant;
   i_hospi: Variant;
   i_rowno: Variant;
   i_fis_acct: Variant;
   i_accno: Variant;
   i_d_mony: Variant;
   i_c_mony: Variant;
   i_funds_cd: Variant;
   i_svg_trs_cd: Variant;
   i_comments: Variant;
   i_acc_funds_knd: Variant;
   i_acc_svg_cd: Variant;
   i_acc_bnk_cd: Variant;
   i_acc_bilno: Variant): Integer;
var
   wADOQuery: TADOQuery;
   iLp, wRc, irows: Integer;
   w_State: string; // 작업구분
   w_fis_dte: string; // 회계일자
   w_slp_cd: string; // 전표코드
   w_bilno: string; // 전표번호
   w_rowno: string; // 행번호
   w_reg_usr: string; // 등록자
   w_dept_cd: string; // 담당부서
   w_sdte: string; // 시작일자 (미수이자시만)
   w_edte: string; // 종료일자 (   "        )
   w_hospi: string; // 사업장 코드
   w_fis_acct: string; // 회계상 계정과목코드
   w_acc_funds_knd: string; // 계좌에 대한 자금종류코드
   w_acc_svg_cd: string; //             예금종목 코드
   w_acc_bnk_cd: string; //             예치기관 코드
   w_acc_bilno: string; //             관리일련번호
   w_accno: string; // 계좌번호
   w_d_mony: string; // 차변금액
   w_c_mony: string; // 대변금액
   w_funds_cd: string; // 자금코드(최초계정)
   w_svg_trs_cd: string; // 예금처리코드
   w_comments: string; // 적요
   w_mgt: string;
begin
   Result := 0;
   wRc := 0;
   irows := StrToInt(cnt);

   if (i_fis_dte = NULL) or (i_fis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := i_fis_dte; // 거래일자
   if (i_slp_cd = NULL) or (i_slp_cd = '') then
      w_slp_cd := ''
   else
      w_slp_cd := i_slp_cd; // 전표코드
   if (i_bilno = NULL) or (i_bilno = '') then
      w_bilno := ''
   else
      w_bilno := i_bilno; // 전표일련번호
   if (i_reg_usr = NULL) or (i_reg_usr = '') then
      w_reg_usr := ''
   else
      w_reg_usr := i_reg_usr; // 등록자
   if (i_dept_cd = NULL) or (i_dept_cd = '') then
      w_dept_cd := ''
   else
      w_dept_cd := i_dept_cd; // 담당부서

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      for iLp := 0 to irows - 1 do begin
         if (i_State[iLp] = NULL) or (i_State[iLp] = '') then
            w_State := ''
         else
            w_State := i_State[iLp]; // 작업상태            */
         if (i_rowno[iLp] = NULL) or (i_rowno[iLp] = '') then
            w_rowno := '0'
         else
            w_rowno := i_rowno[iLp]; // 행  번호            */
         if (i_hospi[iLp] = NULL) or (i_hospi[iLp] = '') then
            w_hospi := ''
         else
            w_hospi := i_hospi[iLp]; // 사업장코드          */
         if (i_fis_acct[iLp] = NULL) or (i_fis_acct[iLp] = '') then
            w_fis_acct := ''
         else
            w_fis_acct := i_fis_acct[iLp]; // 회계상 계정과목코드 */
         if (i_accno[iLp] = NULL) or (i_accno[iLp] = '') then
            w_accno := ''
         else
            w_accno := i_accno[iLp]; // 계좌번호            */
         if (i_d_mony[iLp] = NULL) or (i_d_mony[iLp] = '') then
            w_d_mony := '0'
         else
            w_d_mony := i_d_mony[iLp]; // 차변금액            */
         if (i_c_mony[iLp] = NULL) or (i_c_mony[iLp] = '') then
            w_c_mony := '0'
         else
            w_c_mony := i_c_mony[iLp]; // 대변금액            */
         if (i_acc_funds_knd[iLp] = NULL) or (i_acc_funds_knd[iLp] = '') then
            w_acc_funds_knd := ''
         else
            w_acc_funds_knd := i_acc_funds_knd[iLp]; // 계좌자금종류코드    */
         if (i_acc_svg_cd[iLp] = NULL) or (i_acc_svg_cd[iLp] = '') then
            w_acc_svg_cd := ''
         else
            w_acc_svg_cd := i_acc_svg_cd[iLp]; // 계좌예금종목코드    */
         if (i_acc_bnk_cd[iLp] = NULL) or (i_acc_bnk_cd[iLp] = '') then
            w_acc_bnk_cd := ''
         else
            w_acc_bnk_cd := i_acc_bnk_cd[iLp]; // 계좌금융기관코드    */
         if (i_acc_bilno[iLp] = NULL) or (i_acc_bilno[iLp] = '') then
            w_acc_bilno := ''
         else
            w_acc_bilno := i_acc_bilno[iLp]; // 계좌관리일련번호    */
         if (i_svg_trs_cd[iLp] = NULL) or (i_svg_trs_cd[iLp] = '') then
            w_svg_trs_cd := ''
         else
            w_svg_trs_cd := i_svg_trs_cd[iLp]; // 예금처리코드        */
         if (i_comments[iLp] = NULL) or (i_comments[iLp] = '') then
            w_comments := ''
         else
            w_comments := i_comments[iLp]; // 적요                */
         if (i_funds_cd[iLp] = NULL) or (i_funds_cd[iLp] = '') then
            w_funds_cd := i_fis_acct[iLp]
         else
            w_funds_cd := i_funds_cd[iLp]; // 최초계정코드

         if (w_bilno = '') then begin
            Close;
            Sql.Clear;
            SQL.Text := 'select ISNULL(MAX(BIL_NO), ''0'') '
               + '  from GCSLIPFT '
               + ' where FIS_DTE = ''' + w_fis_dte + ''''
               + '   and SLP_CD  = ''' + w_slp_cd + '''';
            Open;
            w_bilno := Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
         end;

         // 관리항목1 세팅
         w_mgt := w_acc_funds_knd + w_acc_svg_cd + w_acc_bnk_cd + w_acc_bilno;

         // 입력
         if (w_State = 'I') then begin
            try
               // 증빙코드-'4', 상대처-은행코드
               Close;
               Sql.Clear;
               SQL.Text := ' INSERT INTO GCSLIPFT '
                  + ' (  FIS_DTE           '
                  + '  , SLP_CD            '
                  + '  , SEQNO             '
                  + '  , BIL_NO            '
                  + '  , ROWNO             '
                  + '  , REGDTE            '
                  + '  , REG_USR           '
                  + '  , COST_UNT          '
                  + '  , DEPT_CD           '
                  + '  , FUNDS_KND_CD      '
                  + '  , ACCT_CD           '
                  + '  , D_MONY            '
                  + '  , C_MONY            '
                  + '  , FUNDS_CD          '
                  + '  , SLP_ACT_CD        '
                  + '  , BNK_CD            '
                  + '  , ACCNO             '
                  + '  , SDTE              '
                  + '  , EDTE              '
                  + '  , TITLE             '
                  + '  , COMMENTS          '
                  + '  , SVG_TRS_CD        '
                  + '  , MGTNO             '
                  + '  , VENDOR            '
                  + '  , BIL_CD            '
                  + '  , MGTITEM1          '
                  + '  , MGTITEM2          '
                  + '  , MGTITEM3          '
                  + '  , HOSPI        )    '
                  + '  select              '
                  + '    rtrim(''' + w_fis_dte + ''')'
                  + '  , rtrim(''' + w_slp_cd + ''')'
                  + '  , rtrim(''' + w_bilno + ''')'
                  + '  , rtrim(''' + w_bilno + ''')'
                  + '  , ISNULL(MAX(ROWNO), 0) + 1 '
                  + '  , rtrim(''' + w_fis_dte + ''')'
                  + '  , rtrim(''' + w_reg_usr + ''')'
                  + '  , rtrim(''' + w_dept_cd + ''')'
                  + '  , rtrim(''' + w_dept_cd + ''')'
                  + '  , rtrim(''' + w_acc_funds_knd + ''')'
                  + '  , rtrim(''' + w_fis_acct + ''')'
                  + '  , ' + w_d_mony
                  + '  , ' + w_c_mony
                  + '  , rtrim(''' + w_funds_cd + ''')'
                  + '  , ''7'' '
                  + '  , rtrim(''' + w_acc_bnk_cd + ''')'
                  + '  , rtrim(''' + w_accno + ''')'
                  + '  , rtrim(''' + w_sdte + ''')'
                  + '  , rtrim(''' + w_edte + ''')'
                  + '  , rtrim(''' + w_comments + ''')'
                  + '  , rtrim(''' + w_comments + ''')'
                  + '  , rtrim(''' + w_svg_trs_cd + ''')'
                  + '  , rtrim(''' + w_acc_bilno + ''')'
                  + '  , rtrim(''' + w_acc_bnk_cd + ''')'
                  + '  , ''4'' ' // 증빙코드bil_cd ='4' 은행
               + '  , rtrim(''' + w_mgt + ''')'
                  + '  , rtrim(''' + w_accno + ''')' // 관리번호2mgtitem2 = 계좌번호
               + '  , rtrim('' '') '
                  + '  , rtrim(''' + w_hospi + ''')'
                  + '  from GCSLIPFT '
                  + ' where FIS_DTE = rtrim(''' + w_fis_dte + ''')'
                  + '   and SLP_CD  = rtrim(''' + w_slp_cd + ''')'
                  + '   and BIL_NO  = rtrim(''' + w_bilno + ''')';
               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('전표신규행 등록시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                  Exit;
               end;
            end;
         end // Insert
         else if (w_State = 'U') then begin
            try
               Close;
               Sql.Clear;
               SQL.Text := 'update GCSLIPFT '
                  + '   set REG_USR      = rtrim(''' + w_reg_usr + ''')'
                  + '     , COST_UNT     = rtrim(''' + w_dept_cd + ''')'
                  + '     , DEPT_CD      = rtrim(''' + w_dept_cd + ''')'
                  + '     , FUNDS_KND_CD = rtrim(''' + w_acc_funds_knd + ''')'
                  + '     , ACCT_CD      = rtrim(''' + w_fis_acct + ''')'
                  + '     , D_MONY       = ' + w_d_mony
                  + '     , C_MONY       = ' + w_c_mony
                  + '     , FUNDS_CD     = rtrim(''' + w_funds_cd + ''')'
                  + '     , SLP_ACT_CD   = ''7'' '
                  + '     , BNK_CD       = rtrim(''' + w_acc_bnk_cd + ''')'
                  + '     , ACCNO        = rtrim(''' + w_accno + ''')'
                  + '     , SDTE         = rtrim(''' + w_sdte + ''')'
                  + '     , EDTE         = rtrim(''' + w_edte + ''')'
                  + '     , TITLE        = rtrim(''' + w_comments + ''')'
                  + '     , COMMENTS     = rtrim(''' + w_comments + ''')'
                  + '     , SVG_TRS_CD   = rtrim(''' + w_svg_trs_cd + ''')'
                  + '     , MGTNO        = rtrim(''' + w_acc_bilno + ''')'
                  + '     , VENDOR       = rtrim(''' + w_acc_bnk_cd + ''')'
                  + '     , BIL_CD       = ''4'' '
                  + '     , MGTITEM1     = rtrim(''' + w_mgt + ''')'
                  + '     , MGTITEM2     = rtrim(''' + w_accno + ''')'
                  + '     , MGTITEM3     = rtrim('' '') '
                  + '     , HOSPI        = rtrim(''' + w_hospi + ''')'
                  + ' where REGDTE       = rtrim(''' + w_fis_dte + ''')'
                  + '   and FIS_DTE      = rtrim(''' + w_fis_dte + ''')'
                  + '   and SLP_CD       = rtrim(''' + w_slp_cd + ''')'
                  + '   and SEQNO        = rtrim(''' + w_bilno + ''')'
                  + '   and ROWNO        = ' + w_rowno;

               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('전표행 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                  Exit;
               end;
            end;
         end; // Update
      end; // for
   end; // with

   slpseq := w_bilno;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

function gca_p_saveGCSSSMNT(i_fis_yr: string;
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
               + '  FROM  GCSSSMNT                        '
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

function gca_p_selGCSSSMNT1 (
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
             llRc := select_list(icurr_yr,
                                 ikbn,
                                 icurr_tmonth,
                                 ihospi,
                                 ilevel);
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
                 t10 := oacct_cdnm[liLp - 1];
                 t20 := r_pre1[liInx];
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
     except on E: Exception do begin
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

function gca_p_selGCSSSMNT2(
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
                 t10 :=  r_acct_cdnm[liInx];
                 t20 := r_pre1[liInx];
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

// 재고자산 불출내역 자동대체결의

function gca_p_saveGCSLPOUT(var oslpno: string;
   iuserid     : string;
   idept_cd    : string;
   icost_unt   : string;
   ifis_yr     : string;
   ifis_month  : string;
   ifis_dte    : string;
   islpno      : string;
   ihospi      : string;
   icnt        : string;
   iacct_cd    : Variant;
   ititle      : Variant;
   iave_prc    : Variant;
   iave_mov    : Variant;
   iave_return : Variant;
   iave_return1: Variant;
   irowno      : Variant;
   icalc_ave   : Variant;
   idept_cd_prc: Variant): Integer;
var
   wRC: Integer;
   sAcct_cd, _title: string;
   wADOQuery: TADOQuery;
   iRecCnt, ilp, SubRtn: Integer;
   o_agreno, errSQL: string;
   ib_Exists: Boolean;
   mv_tot : double;
begin
   Result   := 0;
   mv_tot   := 0;
   sAcct_cd := '';

   if (iuserid = NULL) or (iuserid = '') then
      w_userid := ''
   else
      w_userid := iuserid;
   if (idept_cd = NULL) or (idept_cd = '') then
      w_dept_cd := ''
   else
      w_dept_cd := idept_cd;
   if (icost_unt = NULL) or (icost_unt = '') then
      w_cost_unt := ''
   else
      w_cost_unt := icost_unt;
   if (ifis_yr = NULL) or (ifis_yr = '') then
      w_fis_yr := ''
   else
      w_fis_yr := ifis_yr;
   if (ifis_month = NULL) or (ifis_month = '') then
      w_fis_month := ''
   else
      w_fis_month := ifis_month;
   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := ifis_dte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;
   if (ihospi = NULL) or (ihospi = '') then
      w_hospi := ''
   else
      w_hospi := ihospi;

   iRecCnt := StrToInt(icnt);

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      if (w_slpno = '') then begin
         Close;
         Sql.Clear;
         SQL.Text := ' select ISNULL(max(SLPNO), ''**'')                 '
            + '   from GCSLPOUT                                   '
            + '  where FIS_YR    = ''' + w_fis_yr + '''        '
            + '    and FIS_MONTH = ''' + w_fis_month + '''        '
            + '    and SLPNO LIKE rtrim(''' + w_fis_dte + ''') + ''%''';
         Open;
         w_slpno := Fields[0].AsString;

         if (w_slpno = '**') then begin
            Close;
            Sql.Clear;
            SQL.Text := ' select ISNULL(MAX(BIL_NO), ''0'')     '
               + '   from GCSLIPFT                       '
               + '  where FIS_DTE = ''' + w_fis_dte + ''''
               + '    and SLP_CD  = ''6''                ';
            Open;
            w_slpno := w_fis_dte + '6' + Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
         end;
      end;

      for ilp := 0 to iRecCnt - 1 do begin
         if (iacct_cd[ilp] = NULL) or (iacct_cd[ilp] = '') then
            w_acct_cd := ''
         else
            w_acct_cd := iacct_cd[ilp];
         if (ititle[ilp] = NULL) or (ititle[ilp] = '') then
            w_title := ''
         else
            w_title := ititle[ilp];
         if (iave_prc[ilp] = NULL) or (iave_prc[ilp] = '') then
            w_ave_prc := '0'
         else
            w_ave_prc := iave_prc[ilp];
         if (iave_mov[ilp] = NULL) or (iave_mov[ilp] = '') then
            w_ave_mov := '0'
         else
            w_ave_mov := iave_mov[ilp];

         w_ave_tot := IntToStr(StrToIntDef(iave_prc[ilp], 0) + StrToIntDef(iave_mov[ilp], 0));

         if (iave_return[ilp] = NULL) or (iave_return[ilp] = '') then
            w_ave_return := '0'
         else
            w_ave_return := iave_return[ilp];
         if (iave_return1[ilp] = NULL) or (iave_return1[ilp] = '') then
            w_ave_return1 := '0'
         else
            w_ave_return1 := iave_return1[ilp];
         if (irowno[ilp] = NULL) or (irowno[ilp] = '') then
            w_rowno := '0'
         else
            w_rowno := irowno[ilp];

         if (icalc_ave[ilp] = NULL) or (icalc_ave[ilp] = '') then
            w_calc_ave := '0'
         else
            w_calc_ave := icalc_ave[ilp];

         // 불출부서추가-예산집행액넣기위함 (04-12-07)
         if (idept_cd_prc[ilp] = NULL) or (idept_cd_prc[ilp] = '') then
            w_dept_cd_prc := ''
         else
            w_dept_cd_prc := idept_cd_prc[ilp];

         (***************************************************************/
         /* 재고자산계정 차변대체계정을 조회                            */
         /***************************************************************)
         Close;
         Sql.Clear;
         SQL.Text :=   ' select D_ACCT_CD                      '
                     + '   from GCCACCTT                       '
                     + '  where ACCT_CD = ''' + w_acct_cd + '''';
         Open;
         sAcct_cd := Fields[0].AsString;

         if RecordCount = 0 then
            continue;

         if ((w_rowno = '0') and (w_ave_tot <> '0')) then begin
             mv_tot := mv_tot + StrToFloatDef(w_ave_mov, 0);
            (**********************************************************************************/
            /* 1) 대변계정분개 : 재고자산 불출에따른 재고자산계정 감소                        */
            /**********************************************************************************)
            //subRtn := insertGCSLIPFT27(w_acct_cd, 'C', StrToFloatDef(w_ave_tot, 0));
            //if subRtn = 0 then begin
            //   wRc := rollback_work(wADOQuery);
            //   wADOQuery.Destroy;
            //   Exit;
            //end;
            _title := w_title;
            w_title  := w_fis_month + '월 불출액';
            if (w_ave_prc <> '0') then begin
              subRtn := insertGCSLIPFT27(w_acct_cd, 'C', StrToFloatDef(w_ave_prc, 0));
              if subRtn = 0 then begin
                 wRc := rollback_work(wADOQuery);
                 wADOQuery.Destroy;
                 Exit;
              end;
            end;
            w_title  := w_fis_month + '월 불출액(이동진료)';
            if (w_ave_mov <> '0') then begin
              subRtn := insertGCSLIPFT27(w_acct_cd, 'C', StrToFloatDef(w_ave_mov, 0));
              if subRtn = 0 then begin
                 wRc := rollback_work(wADOQuery);
                 wADOQuery.Destroy;
                 Exit;
              end;
            end;


            // 신규등록으로 결의행번호 재설정
            w_rowno := IntToStr(subRtn);
            (**********************************************************************************/
            /* 2) 차변계정분개 : 재고자산차변상대계정 (비용계정 증가)                         */
            /**********************************************************************************)
            w_title  := w_fis_month + '월 불출액';
            if (w_ave_prc <> '0') then begin
              subRtn := insertGCSLIPFT27(sAcct_cd, 'D', StrToFloatDef(w_ave_prc, 0));
              if subRtn = 0 then begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                Exit;
              end;
            end;


            try
               Close;
               Sql.Clear;
               SQL.Text := ' SELECT COUNT(ACCT_CD) CNT FROM GCSLPOUT '
                  + ' WHERE FIS_YR = ' + QuotedStr(w_fis_yr)
                  + '   AND FIS_MONTH = ' + QuotedStr(w_fis_month)
                  + '   AND HOSPI = ' + QuotedStr(w_hospi)
                  + '   AND ACCT_CD = ' + QuotedStr(w_acct_cd)
                  + '   AND DEPT_CD = ' + QuotedStr(w_dept_cd_prc)
                  + '   AND ROWNO = ' + w_rowno;
               Open;

               ib_Exists := (FieldByName('CNT').AsInteger > 0);
               Close;

               Close;
               Sql.Clear;

               if ib_Exists then begin
                  SQL.Text := ' UPDATE GCSLPOUT '
                     + ' SET AVE_PRC     = AVE_PRC     + ' + w_ave_prc
                     + ' ,   AVE_RETURN  = AVE_RETURN  + ' + w_ave_return
                     + ' ,   AVE_RETURN1 = AVE_RETURN1 + ' + w_ave_return1
                     + ' ,   CALC_AVE    = CALC_AVE    + ' + w_calc_ave
                     + ' WHERE FIS_YR = ' + QuotedStr(w_fis_yr)
                     + '   AND FIS_MONTH = ' + QuotedStr(w_fis_month)
                     + '   AND HOSPI = ' + QuotedStr(w_hospi)
                     + '   AND ACCT_CD = ' + QuotedStr(w_acct_cd)
                     + '   AND DEPT_CD = ' + QuotedStr(w_dept_cd_prc)
                     + '   AND ROWNO = ' + w_rowno;
               end
               else begin

                  SQL.Text := 'insert into GCSLPOUT              '
                     + ' ( FIS_YR                         '
                     + ' , FIS_MONTH                      '
                     + ' , HOSPI                          '
                     + ' , ACCT_CD                        '
                     + ' , DEPT_CD                        '
                     + ' , AVE_PRC                        '
                     + ' , AVE_RETURN                     '
                     + ' , AVE_RETURN1                    '
                     + ' , SLPNO                          '
                     + ' , ROWNO                          '
                     + ' , CALC_AVE                       '
                     + ' , REGDTE                         '
                     + ' , REG_USR )                      '
                     + ' values                           '
                     + ' ( rtrim(''' + w_fis_yr + ''') '
                     + ' , rtrim(''' + w_fis_month + ''') '
                     + ' , rtrim(''' + w_hospi + ''') '
                     + ' , rtrim(''' + w_acct_cd + ''') '
                     + ' , ''' + w_dept_cd_prc + ''' '
                     + ' , ' + w_ave_prc
                     + ' , ' + w_ave_return
                     + ' , ' + w_ave_return1
                     + ' , rtrim(''' + w_slpno + ''') '
                     + ' , ' + w_rowno
                     + ' , ' + w_calc_ave
                     + ' , rtrim(''' + gSysDate + ''') '
                     + ' , rtrim(''' + gUserId + '''))';

               end;

               ExecSql;
            except
               on E: Exception do begin
                  errSQL := SQL.Text;
                  wRc := rollback_work(wADOQuery);
                  MessageDlgTimer('불출결의등록시 오류발생했습니다...' + #13#10
                     + '[' + E.Message + ']' + #13#10
                     + '[' + errSQL + ']');
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;

            (**********************************************************************************************/
            /* 3) 재고자산의 비용계정(51%) : 예산추산지출테이블에 추산액과 집행액을 넣어준다. (04-12-07)  */
            /**********************************************************************************************)
            // 예산합의 번호 채번
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ISNULL(MAX(AGRENO), 0) + 1  '
               + '   FROM GCBGAGRT                    '
               + '  WHERE BUD_DTE = ''' + w_fis_dte + '''';
            Open;
            o_agreno := Format('%4.4d', [Fields[0].AsInteger]);

            try
               Close;
               Sql.Clear;
               SQL.Text := 'INSERT INTO GCBGAGRT '
                  + ' ( BUD_DTE,          '
                  + '   BUD_SEQ,          '
                  + '   FIS_YR,           '
                  + '   COST_UNT,         '
                  + '   BUD_CD,           '
                  + '   ACCT_CD,          '
                  + '   BUD_SEQNO,        '
                  + '   FIS_MONTH,        '
                  + '   SLPNO,            '
                  + '   BUD_REQ_NO,       '
                  + '   ROWNO,            '
                  + '   REGDTE,           '
                  + '   REG_USR,          '
                  + '   AGRE_STEP,        '
                  + '   TITLE,            '
                  + '   VENDOR,           '
                  + '   AGRENO,           '
                  + '   ESTI_MONY,        '
                  + '   USED_MONY,        '
                  + '   HOSPI )           '
                  + '  values             '
                  + ' ( rtrim(''' + w_fis_dte + ''') '
                  + ' , 3 '                                  // I/F의 자료는 3으로 넣음 (1: 구매/결의합의자료 2: 직접입력합의 3:I/F)
                  + ' , rtrim(''' + w_fis_yr + ''') '
                  + ' , rtrim(''' + w_dept_cd_prc + ''') '
                  + ' , ''2'' '                             // 재고자산의 비용계정(51%)은 '비용계정'
                  + ' , rtrim(''' + sAcct_cd + ''') '       // 구매계정이 아닌 비용계정으로 예산집행액/추산액을 입력한다.(04-12-08)
                  + ' , 1 '                                 // 예산항목번호 1로 설정
                  + ' , rtrim(''' + w_fis_month + ''') '
                  + ' , rtrim(''' + o_agreno + ''') '
                  + ' , rtrim(''' + o_agreno + ''') '       // 요구번호는 그냥 합의번호로 쓴다.
                  + ' , 1 '
                  + ' , rtrim(''' + gSysDate + ''') '
                  + ' , rtrim(''' + gUserId + ''') '
                  + ' , ''3'' '                             // 합의된거라고 본다.
                  + ' , rtrim(''' + w_title + ''') '
                  //+ ' , rtrim(''' + w_cost_unt + ''') '
                  + ' , rtrim(''' + '원무팀' + ''') '
                  + ' ,         ' + o_agreno
                  + ' ,         ' + w_ave_prc
                  + ' ,         ' + w_ave_prc
                  + ' , ''1'' '
                  + ' )       ';
               ExecSql;
            except
               on E: Exception do begin
                  errSQL := SQL.Text;
                  wRc := rollback_work(wADOQuery);
                  MessageDlgTimer('예산 추산액/집행액 금액 입력시 오류발생했습니다.' + #13#10
                     + '[' + E.Message + ']' + #13#10
                     + '[' + errSQL + ']');
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;

            (**********************************************************************************************/
            /* 4) 도매상반납금액이 있는 경우 11179(기타미수금)으로 처리해야 한다. (04-12-15)              */
            /**********************************************************************************************)
            if (w_ave_return1 <> '0') then begin
               sAcct_cd := '11179';
               subRtn := insertGCSLIPFT27(sAcct_cd, 'D', StrToFloatDef(w_ave_return1, 0));
               if subRtn = 0 then begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;

               subRtn := insertGCSLIPFT27(w_acct_cd, 'C', StrToFloatDef(w_ave_return1, 0));
               if subRtn = 0 then begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;
         end
         else if (w_rowno <> '0') then begin
            (**********************************************************************************/
            /* 1) 대변계정분개 : 재고자산 불출에따른 재고자산계정 감소                        */
            /**********************************************************************************)
            subRtn := updateGCSLIPFT27(w_acct_cd, 'C', w_rowno, StrToFloatDef(w_ave_prc, 0));
            if subRtn = 0 then begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;

            try
               Close;
               Sql.Clear;


               //
               //


               SQL.Text := ' update GCSLPOUT      '
                  + '    set AVE_PRC     = ' + w_ave_prc
                  + '      , AVE_RETURN  = ' + w_ave_return
                  + '      , AVE_RETURN1 = ' + w_ave_return1
                  + '      , UPDT_DTE    = ''' + gSysDate + ''''
                  + '      , UPDTPS      = ''' + gUserID + ''''
               // + '      , ROWNO       = CASE ' + w_ave_prc + ' WHEN NULL THEN 0 ELSE ' + w_rowno + ' END'
               //rowno가 null 허용이 아니여서 null을 0으로 변경
               //+ '      , ROWNO       = CASE ' + w_ave_prc + ' WHEN 0 THEN 0 ELSE ' + w_rowno + ' END'
                  + '  where FIS_YR      = ''' + w_fis_yr + ''''
                  + '    and FIS_MONTH   = ''' + w_fis_month + ''''
                  + '    and HOSPI       = ''' + w_hospi + ''''
                  + '    and ACCT_CD     = ''' + w_acct_cd + ''''
                  + '    and DEPT_CD     = ''' + w_dept_cd_prc + ''''
                  + '    and SLPNO       = ''' + w_slpno + ''''
                  + '    and ROWNO       = ' + w_rowno;
               ExecSql;
            except
               on E: Exception do begin
                  errSQL := SQL.Text;
                  wRc := rollback_work(wADOQuery);
                  MessageDlgTimer('불출결의수정시 오류발생했습니다...' + #13#10
                     + '[' + E.Message + ']' + #13#10
                     + '[' + errSQL + ']');
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;

            (**********************************************************************************/
            /* 2) 차변계정분개 : 재고자산차변상대계정 (비용계정 증가)                         */
            /**********************************************************************************)
            subRtn := updateGCSLIPFT27(sAcct_cd, 'D', IntToStr(StrToInt(w_rowno) + 1), StrToFloatDef(w_ave_prc, 0));
            if subRtn = 0 then begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Exit;
            end;

            (**********************************************************************************************/
            /* 3) 재고자산의 비용계정(51%) : 예산추산지출테이블에 추산액과 집행액을 수정한다. (04-12-07)  */
            /**********************************************************************************************)
            try
               Close;
               Sql.Clear;
               SQL.Text := ' update GCBGAGRT '
                  + '    set UPDT_DTE  = rtrim(''' + gSysDate + ''') '
                  + '      , UPDTPS    = rtrim(''' + gUserID + ''') '
                  + '      , ESTI_MONY =         ' + w_ave_prc
                  + '      , USED_MONY =         ' + w_ave_prc
                  + '  where BUD_DTE   = rtrim(''' + w_fis_dte + ''') '
                  + '    and ACCT_CD   = rtrim(''' + sAcct_cd + ''') '
                  + '    and COST_UNT  = rtrim(''' + w_dept_cd_prc + ''') '
                  + '    and ROWNO     = 1                                '
                  + '    and BUD_SEQ   = 3';
               ExecSql;
            except
               on E: Exception do begin
                  errSQL := SQL.Text;
                  wRc := rollback_work(wADOQuery);
                  MessageDlgTimer('예산 추산액/집행액 금액 수정시 오류발생했습니다.' + #13#10
                     + '[' + E.Message + ']' + #13#10
                     + '[' + errSQL + ']');
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;

            (**********************************************************************************************/
            /* 4) 도매상반납금액이 있는 경우 11179(기타미수금)으로 처리해야 한다. (04-12-15)              */
            /**********************************************************************************************)
            if (w_ave_return1 <> '0') then begin
               sAcct_cd := '11179';
               subRtn := updateGCSLIPFT27(sAcct_cd, 'D', IntToStr(StrToInt(w_rowno) + 2), StrToFloatDef(w_ave_return1, 0));
               if subRtn = 0 then begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;

               subRtn := updateGCSLIPFT27(w_acct_cd, 'C', IntToStr(StrToInt(w_rowno) + 3), StrToFloatDef(w_ave_return1, 0));
               if subRtn = 0 then begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;
            end;
         end;
      end; // end-for

      // 의료사회사업비 관련 처리
      // **********************************************************************************************
      if (mv_tot <> 0) then begin
        sAcct_cd := '51491';
        w_dept_cd_prc := '22BB';
        w_title  := w_fis_month + '월 불출액(이동진료)';
        subRtn := insertGCSLIPFT27(sAcct_cd, 'D', mv_tot);
        if subRtn = 0 then begin
          wRc := rollback_work(wADOQuery);
          wADOQuery.Destroy;
          Exit;
        end;

        w_rowno := IntToStr(subRtn);
        try
           Close;
           Sql.Clear;
           SQL.Text := ' SELECT COUNT(ACCT_CD) CNT FROM GCSLPOUT '
                     + ' WHERE FIS_YR = ' + QuotedStr(w_fis_yr)
                     + '   AND FIS_MONTH = ' + QuotedStr(w_fis_month)
                     + '   AND HOSPI = ' + QuotedStr(w_hospi)
                     + '   AND ACCT_CD = ' + QuotedStr(sAcct_cd)
                     + '   AND DEPT_CD = ' + QuotedStr(w_dept_cd_prc)
                     + '   AND ROWNO = ' + w_rowno;
           Open;

           ib_Exists := (FieldByName('CNT').AsInteger > 0);
           Close;

           Close;
           Sql.Clear;

           if ib_Exists then begin
              SQL.Text := ' UPDATE GCSLPOUT '
                 + ' SET AVE_PRC     = AVE_PRC     + ' + FormatFloat('0', mv_tot)
                 + ' ,   AVE_RETURN  = AVE_RETURN  + ' + '0'
                 + ' ,   AVE_RETURN1 = AVE_RETURN1 + ' + '0'
                 + ' ,   CALC_AVE    = CALC_AVE    + ' + '0'
                 + ' WHERE FIS_YR = ' + QuotedStr(w_fis_yr)
                 + '   AND FIS_MONTH = ' + QuotedStr(w_fis_month)
                 + '   AND HOSPI = ' + QuotedStr(w_hospi)
                 + '   AND ACCT_CD = ' + QuotedStr(sAcct_cd)
                 + '   AND DEPT_CD = ' + QuotedStr(w_dept_cd_prc)
                 + '   AND ROWNO = ' + w_rowno;
           end
           else begin

              SQL.Text := 'insert into GCSLPOUT              '
                 + ' ( FIS_YR                         '
                 + ' , FIS_MONTH                      '
                 + ' , HOSPI                          '
                 + ' , ACCT_CD                        '
                 + ' , DEPT_CD                        '
                 + ' , AVE_PRC                        '
                 + ' , AVE_RETURN                     '
                 + ' , AVE_RETURN1                    '
                 + ' , SLPNO                          '
                 + ' , ROWNO                          '
                 + ' , CALC_AVE                       '
                 + ' , REGDTE                         '
                 + ' , REG_USR )                      '
                 + ' values                           '
                 + ' ( rtrim(''' + w_fis_yr + ''') '
                 + ' , rtrim(''' + w_fis_month + ''') '
                 + ' , rtrim(''' + w_hospi + ''') '
                 + ' , rtrim(''' + sAcct_cd + ''') '
                 + ' , ''' + w_dept_cd_prc + ''' '
                 + ' , ' + FormatFloat('0', mv_tot)
                 + ' , 0, 0'
                 + ' , rtrim(''' + w_slpno + ''') '
                 + ' , ' + w_rowno
                 + ' , 0'
                 + ' , rtrim(''' + gSysDate + ''') '
                 + ' , rtrim(''' + gUserId + '''))';

           end;

           ExecSql;
        except
           on E: Exception do begin
              errSQL := SQL.Text;
              wRc := rollback_work(wADOQuery);
              MessageDlgTimer('불출결의등록시 오류발생했습니다...' + #13#10
                 + '[' + E.Message + ']' + #13#10
                 + '[' + errSQL + ']');
              wADOQuery.Destroy;
              Exit;
           end;
        end;

        // 예산합의 번호 채번
        Close;
        Sql.Clear;
        SQL.Text := ' SELECT ISNULL(MAX(AGRENO), 0) + 1  '
           + '   FROM GCBGAGRT                    '
           + '  WHERE BUD_DTE = ''' + w_fis_dte + '''';
        Open;
        o_agreno := Format('%4.4d', [Fields[0].AsInteger]);

        try
           Close;
           Sql.Clear;
           SQL.Text := 'INSERT INTO GCBGAGRT '
              + ' ( BUD_DTE,          '
              + '   BUD_SEQ,          '
              + '   FIS_YR,           '
              + '   COST_UNT,         '
              + '   BUD_CD,           '
              + '   ACCT_CD,          '
              + '   BUD_SEQNO,        '
              + '   FIS_MONTH,        '
              + '   SLPNO,            '
              + '   BUD_REQ_NO,       '
              + '   ROWNO,            '
              + '   REGDTE,           '
              + '   REG_USR,          '
              + '   AGRE_STEP,        '
              + '   TITLE,            '
              + '   VENDOR,           '
              + '   AGRENO,           '
              + '   ESTI_MONY,        '
              + '   USED_MONY,        '
              + '   HOSPI )           '
              + '  values             '
              + ' ( rtrim(''' + w_fis_dte + ''') '
              + ' , 3 '                                // I/F의 자료는 3으로 넣음 (1: 구매/결의합의자료 2: 직접입력합의 3:I/F)
              + ' , rtrim(''' + w_fis_yr + ''') '
              + ' , rtrim(''' + w_dept_cd_prc + ''') '
              + ' , ''2'' '                            // 재고자산의 비용계정(51%)은 '비용계정'
              + ' , rtrim(''' + sAcct_cd + ''') '      // 구매계정이 아닌 비용계정으로 예산집행액/추산액을 입력한다.(04-12-08)
              + ' , 1 '                                // 예산항목번호 1로 설정
              + ' , rtrim(''' + w_fis_month + ''') '
              + ' , rtrim(''' + o_agreno + ''') '
              + ' , rtrim(''' + o_agreno + ''') '     // 요구번호는 그냥 합의번호로 쓴다.
              + ' , 1 '
              + ' , rtrim(''' + gSysDate + ''') '
              + ' , rtrim(''' + gUserId + ''') '
              + ' , ''3'' '                           // 합의된거라고 본다.
              + ' , rtrim(''' + w_title + ''') '
              //+ ' , rtrim(''' + w_cost_unt + ''') '
              + ' , rtrim(''' + '원무팀' + ''') '
              + ' ,         ' + o_agreno
              + ' ,         ' + FormatFloat('0', mv_tot)
              + ' ,         ' + FormatFloat('0', mv_tot)
              + ' , ''1'' '
              + ' )       ';
           ExecSql;
        except
           on E: Exception do begin
              errSQL := SQL.Text;
              wRc := rollback_work(wADOQuery);
              MessageDlgTimer('예산 추산액/집행액 금액 입력시 오류발생했습니다.' + #13#10
                 + '[' + E.Message + ']' + #13#10
                 + '[' + errSQL + ']');
              wADOQuery.Destroy;
              Exit;
           end;
        end;
      end;

   end; // with

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   // 전표번호 리턴
   oslpno := w_slpno;
   Result := 1;
end;

// 재고자산 불출내역 자동대체결의삭제

function gca_p_delGCSLPOUT(ifis_dte: string;
   islpno: string;
   ihospi: string): Integer;
var
   i, wRC, iLp: Integer;
   sAcct_cd: string;
   wADOQuery: TADOQuery;
   vAcct_cd, vAve_Prc: Variant;
begin
   Result := 0;
   sAcct_cd := '';

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   // Transaction을 전체적으로 설정..JJY
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      try
         // 전표내역 삭제
         Close;
         Sql.Clear;
         SQL.Text := ' delete GCSLIPFT  '
            + '  where FIS_DTE = ''' + Copy(islpno, 1, 8) + ''''
            + '    and SLP_CD  = ''' + Copy(islpno, 9, 1) + ''''
            + '    and BIL_NO  = ''' + Copy(islpno, 10, 3) + ''''
            + '    and HOSPI   = ''' + ihospi + '''';
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('전표내역 삭제시 오류발생했습니다.' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;

      // 불출결의정보를 읽으면서 재고자산의 상대계정의 금액을 예산에서 삭제해준다.
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ACCT_CD, AVE_PRC FROM GCSLPOUT             '
         + '  where FIS_YR     = ''' + Copy(ifis_dte, 1, 4) + ''''
         + '    and FIS_MONTH  = ''' + Copy(ifis_dte, 5, 2) + ''''
         + '    and HOSPI      = ''' + ihospi + ''''
         + '    and SLPNO      = ''' + islpno + '''';
      Open;
      First;
      iLp := 0;
      vAcct_cd := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      vAve_Prc := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      while not eof do begin
         vAcct_Cd[iLp] := FieldByName('ACCT_CD').AsString;
         vAve_Prc[iLp] := FieldByName('AVE_PRC').AsFloat;

         Inc(iLp);
         Next;
      end;

      for i := 0 to iLp - 1 do begin
         (***************************************************************/
         /* 재고자산계정 차변대체계정을 조회                            */
         /***************************************************************)
         Close;
         Sql.Clear;
         SQL.Text := ' select IsNull(rTrim(D_ACCT_CD), ACCT_CD) from GCCACCTT  '
            + '  where ACCT_CD = ''' + vAcct_Cd[i] + '''';
         Open;
         sAcct_cd := Fields[0].AsString;

         if RecordCount = 0 then
            continue;

         (**********************************************************************************************/
         /* 1) 재고자산의 비용계정(51%) : 예산추산지출테이블에 추산액과 집행액을 삭제한다. (04-12-07)  */
         /**********************************************************************************************)

         try
            Close;
            Sql.Clear;
            SQL.Text := 'DELETE FROM GCBGAGRT                               '
               + ' WHERE BUD_DTE   = rtrim(''' + ifis_dte + ''') '
               + '   AND FIS_YR    = ''' + Copy(ifis_dte, 1, 4) + '''  '
               + '   AND FIS_MONTH = ''' + Copy(ifis_dte, 5, 2) + '''  '
               + '   AND ACCT_CD   = rtrim(''' + sAcct_cd + ''') '
               + '   AND HOSPI     = rtrim(''' + iHospi + ''') '
               + '   AND BUD_CD    = ''2''                           '
               + '   AND BUD_SEQ   = 3                               '
               + '   AND BUD_SEQNO = 1                               '
               + '   AND ROWNO     = 1                               '
               + '   AND ESTI_MONY = ' + vAve_Prc[i]
               + '   AND USED_MONY = ' + vAve_Prc[i];
            ExecSql;
         except
            on E: Exception do begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('예산 추산액/집행액 금액 삭제시 오류발생했습니다.' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      try
         // 불출결의 삭제
         Close;
         Sql.Clear;
         SQL.Text := ' delete GCSLPOUT  '
            + '  where FIS_YR     = ''' + Copy(ifis_dte, 1, 4) + ''''
            + '    and FIS_MONTH  = ''' + Copy(ifis_dte, 5, 2) + ''''
            + '    and HOSPI      = ''' + iHospi + ''''
            + '    and SLPNO      = ''' + islpno + '''';
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('불출결의 삭제시 오류발생했습니다.' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;
   end; // with

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 전표테이블에 신규등록

function insertGCSLIPFT27(Aacct_cd: string;
   Acd_yn: string;
   Amony: Double): Integer;
var
   iRowNo: Integer;
   wADOQuery: TADOQuery;
begin
   Result := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do begin
      Close;
      Sql.Clear;
      SQL.Text := ' select ISNULL(MAX(ROWNO), 0) + 1                   '
         + '   from GCSLIPFT                                    '
         + '  where FIS_DTE = ''' + w_fis_dte + '''             '
         + '    and SLP_CD  = SUBSTRING(''' + w_slpno + ''',  9, 1) '
         + '    and SEQNO   = SUBSTRING(''' + w_slpno + ''', 10, 3) ';
      Open;
      iRowNo := Fields[0].AsInteger;

      try
         Close;
         Sql.Clear;
         SQL.Text := 'Insert into GCSLIPFT  '
            + ' (  FIS_DTE           '
            + '  , SLP_CD            '
            + '  , SEQNO             '
            + '  , BIL_NO            '
            + '  , ROWNO             '
            + '  , HOSPI             '
            + '  , REGDTE            '
            + '  , REG_USR           '
            + '  , DEPT_CD           '
            + '  , COST_UNT          '
            + '  , FUNDS_KND_CD      '
            + '  , ACCT_CD           '
            + '  , D_MONY            '
            + '  , C_MONY            '
            + '  , FUNDS_CD          '
            + '  , SLP_ACT_CD        '
            + '  , TITLE             '
            + '  , VENDOR            '
            + '  , BIL_CD            '
            + '  , COMMENTS )        '
            + '  values              '
            + ' ( rtrim(''' + w_fis_dte + ''')        '
            + '  , ''6''                             '
            + '  , SUBSTRING(''' + w_slpno + ''', 10, 3) '
            + '  , SUBSTRING(''' + w_slpno + ''', 10, 3) '
            + '  , ' + IntToStr(iRowNo)
            + '  , rtrim(''' + w_hospi + ''')      '
            + '  , rtrim(''' + w_fis_dte + ''')      '
            + '  , rtrim(''' + gUserId + ''')      '
            + '  , rtrim(''' + w_dept_cd + ''')      '
            + '  , rtrim(''' + w_cost_unt + ''')      '
            + '  , ''1''                             '
            + '  , rtrim(''' + Aacct_cd + ''')      '
            + '  , CASE ''' + Acd_yn + ''' WHEN ''D'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END '
            + '  , CASE ''' + Acd_yn + ''' WHEN ''C'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END '
            + '  , rtrim(''' + Aacct_cd + ''')      '
            + '  , ''7''                             '
            + '  , rtrim(''' + w_title + ''')      '
            + '  , rtrim(''' + w_cost_unt + ''')      '
            + '  , ''2''                             '
            + '  , rtrim(''' + w_title + ''')     )';
         ExecSql;
      except
         on E: Exception do begin
            wADOQuery.Destroy;
            MessageDlgTimer('전표등록시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   wADOQuery.Destroy;
   Result := iRowNo;
end;

// 전표테이블수정

function updateGCSLIPFT27(Aacct_cd: string;
   Acd_yn: string;
   ARowNo: string;
   Amony: Double): Integer;
var
   wADOQuery: TADOQuery;
begin
   Result := 0;

   // ADOQuery Create
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // 금액이 0일 경우
   with wADOQuery do begin
      if (Amony = 0) then begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' delete from GCSLIPFT                               '
               + '  where FIS_DTE = ''' + w_fis_dte + '''             '
               + '    and SLP_CD  = ''6''                             '
               + '    and BIL_NO  = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    and ROWNO   = ' + ARowNo;
            ExecSql;
         except
            on E: Exception do begin
               wADOQuery.Destroy;
               MessageDlgTimer('전표삭제시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end
      else begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' update GCSLIPFT '
               + '    set ACCT_CD    = rtrim(''' + Aacct_cd + ''') '
               + '      , UPDT_DTE   = rtrim(''' + gSysDate + ''') '
               + '      , UPDTPS     = rtrim(''' + gUserId + ''') '
               + '      , D_MONY     = CASE ''' + Acd_yn + ''' WHEN ''D'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END '
               + '      , C_MONY     = CASE ''' + Acd_yn + ''' WHEN ''C'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END '
               + '      , FUNDS_CD   = rtrim(''' + Aacct_cd + ''') '
               + '  where FIS_DTE = ''' + w_fis_dte + '''             '
               + '    and SLP_CD  = ''6''                             '
               + '    and BIL_NO  = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    and ROWNO   = ' + ARowNo;
            ExecSql;
         except
            on E: Exception do begin
               wADOQuery.Destroy;
               MessageDlgTimer('전표 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end; // with

   wADOQuery.Destroy;
   Result := 1;
end;

// 일일의료수입결의를 위해 원무의료수입테이블에서 계정별 내역 조회생성

function gca_p_selGCSLPWNT(ifis_dte: string;
   ifrom_dte: string;
   ito_dte: string;
   ihospi: string;
   iworktype: string;
   iuserid: string): Integer;
var
   iExist: Integer;
   wADOQuery: TADOQuery;
   wRc: Integer;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' delete from GCSLPWNT                   '
            + '  where FIS_DTE  = ''' + ifis_dte + ''''
            + '    and WORKTYPE = ''' + iworktype + ''''
            + '    and HOSPI    = ''' + ihospi + ''''
            + '    and SLPNO IS NULL                   ';
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('일일의료수입결의데이터 load전 기존 데이터 삭제시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;

      (* 치과는 1999년 12월 21일 현재 신원무시스템을 사용하지 않으므로
        치과발생분을 무시(decode)하고 본원발생자료를 금액은 0원으로 가져온다
      Close;
      Sql.Clear;
      SQL.Text := 'select COUNT(1) '
         + '  from GCSLPWNT '
         + ' where MEDDATE between ''' + ifrom_dte + ''' AND ''' + ito_dte + '''   '
         + '   and HSPCL    = ''' + ihospi + ''''
         + '   and WORKTYPE = ''' + iworktype + '''';
      Open;
      iExist := Fields[0].AsInteger;

      if (iExist = 0) then
      begin
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         Result := -1403;
         MessageDlgTimer('해당일자 의료수입내역이 없습니다.');
         Exit;
      end;

      try
         CLose;
         Sql.Clear;
         SQL.Text := ' insert into GCSLPWNT                                                       '
            + ' (  FIS_DTE                                                                 '
            + '  , HOSPI                                                                   '
            + '  , WORKTYPE                                                                '
            + '  , GUBUN                                                                   '
            + '  , ACCUTYPE                                                                '
            + '  , ITEMTYPE                                                                '
            + '  , AMOUNT)                                                                 '
            + '  select                                                                    '
            + '      ''' + ifis_dte + '''                                                 '
            + '  ,   ''' + ihospi + '''                                                 '
            + '  ,   ''' + iworktype + '''                                                 '
            + '  ,   ''1''                                                                 '
            + '  ,   ACCUTYPE                                                              '
            + '  ,   ITEMTYPE                                                              '
            + '  ,   CASE ' + IntToStr(iExist) + ' WHEN 0 THEN 0 ELSE SUM(AMOUNT) END      '
            + ' from ACSTATST                                                              '
            + 'where MEDDATE between ''' + ifrom_dte + ''' and ''' + ito_dte + '''                 '
            + '  and HSPCL = CASE ' + IntToStr(iExist) + ' WHEN 0 THEN ''1'' ELSE ''' + ihospi + ''' END '
            + '  and WORKTYPE = ''' + iworktype + '''                                      '
            + 'group by ACCUTYPE, ITEMTYPE                                                 ';
         ExecSql;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('당일발생 일일의료수입결의데이터 load시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;
      *)
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 급여결의를 위해 급여테이블에서 계정별 내역 조회생성

function gca_p_selGCSLPAYT(ipy_dt: string;
   ihospi: string;
   ipart: string): Integer;
var
   wADOQuery: TADOQuery;
   wRc: Integer;
   i, j, iTotCnt, iCnt: Integer;
   w_account: Variant;
   w_jobtype: Variant;
   w_items: Variant;
   w_dbnm: Variant;
   w_part: Variant;
   shospi: Variant;
   sinwon: Variant;
   stitle: Variant;
   ssum: Variant;
   sdamt: Variant;
   scamt: Variant;
   iExist, ilp: Integer;

   chkHospi: string;
const
   DANGJIK_ACCT: string = '51319'; // 당,숙직비

begin
   icnt := 0;
   Result := 0;

   // 본원및 임상치의학 소속 부서의 자료만 조회할 수 있도록...
   if ihospi = '2' then
      chkHospi := ' IN '
   else
      chkHospi := ' NOT IN ';

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      // 해당일자 급여내역 조회

      Close;
      Sql.Clear;
      SQL.Text := ' SELECT COUNT(1)                               '
         + '   FROM GBMOSALT A                              ' + #13
         + '  WHERE A.PY_DT LIKE  ''' + ipy_dt + '''            ' + #13
         + '    AND A.JOBTYPE1_CD LIKE ''' + ipart + ''' + ''%'' ' + #13
         + '    AND A.COST_UNT_CD ' + chkHospi + ' (SELECT CD.DEPT_CD FROM CCDEPART CD WHERE ''' + DEPART_IMSANG_CD + ''' IN (CD.DEPT_CD, CD.SUP_DEPT_CD)) ' + #13;

      //SQLWriter(wADOQuery);

      Open;
      iExist := Fields[0].AsInteger;

      if (iExist = 0) then begin
         Result := -1403;
         wRc := rollback_work(wADOQuery);
         wADOQuery.Destroy;
         MessageDlgTimer('해당일자 급여정산내역이 없습니다....');
         Exit;
      end;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' DELETE FROM GCSLPAYT                     '
            + '  WHERE PY_DT LIKE ''' + ipy_dt + ''' + ''%'' '
            + '    AND PART  LIKE ''' + ipart + ''' + ''%'' '
            + '    AND HOSPI LIKE ''' + ihospi + ''' + ''%'' ';

         //SQLWriter(wADOQuery);
         ExecSql;
      except
         on E: Exception do begin
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            MessageDlgTimer('급여정산데이터 load전 기존 데이터 삭제시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;

      // 급여관련 계정만 조회
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ACCOUNT, JOBTYPE_CDS, COLUMN_NMS, DBNAME1 DBNAME, PART '
         + '   FROM GBACCTNT                                          ' + #13
         + '  WHERE ( PART LIKE ''' + ipart + ''' + ''%'' OR PART = ''0'')' + #13
         // 급여인것만.
      + '    AND GUBUN = ''1''                                     ' + #13
         + '    AND COLUMN_NMS IS NOT NULL                            ' + #13
         + '  ORDER BY ACCOUNT                                        ';
      //SQLWriter(wADOQuery);
      Open;

      if RecordCount > 0 then begin
         First;
         iTotCnt := RecordCount;
         w_account := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         w_jobtype := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         w_items := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         w_dbnm := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         w_part := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         i := 0;
         while not eof do begin
            w_account[i] := FieldByName('ACCOUNT').AsString;
            w_jobtype[i] := FieldByName('JOBTYPE_CDS').AsString;
            w_items[i] := FieldByName('COLUMN_NMS').AsString;
            w_dbnm[i] := FieldByName('DBNAME').AsString;
            w_part[i] := FieldByName('PART').AsString;

            Inc(i);
            Next;
         end;
      end;

      for ilp := 0 to iTotCnt - 1 do begin
         // Variant Variable Clear
         VarClear(shospi);
         VarClear(ssum);
         VarClear(sdamt);
         VarClear(scamt);
         VarClear(sinwon);
         VarClear(stitle);
         iCnt := 0;

         // 직종이 0이면 전직종입니다.
         w_items[ilp] := replace(w_items[ilp], ',', '+');

         try
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ' + #13 //(CASE ''' + ihospi + ''' WHEN '''' THEN ''*'' ELSE B.HSP_CLS END) HOSPI,   ' + #13
            + '         ''' + ihospi + ''' HOSPI,   ' + #13
               + '         ISNULL(SUM(' + w_items[ilp] + '), 0)                            TOT_MONY,' + #13
               + '         SUM(CASE ' + w_items[ilp] + ' WHEN 0 THEN 0 ELSE 1 END)          INWON,   ' + #13
               + '         MAX(A.NM)                                                    TITLE    ' + #13
               + '    FROM GBMOSALT A,                                                           ' + #13
               + '        (                                                                      ' + #13
               + '          SELECT DEPT_CD,                                                      ' + #13
               + '                 HSP_CLS                                                       ' + #13
               + '            FROM CCDEPART                                                      ' + #13
               + '        ) B                                                                    ' + #13
               + '   WHERE A.PY_DT        LIKE rtrim(''' + ipy_dt + ''') + ''%''                     ' + #13
               + '     AND A.PY_CD        = ''1''                                                ' + #13
               + '     AND A.JOBTYPE1_CD  LIKE rtrim(''' + ipart + ''') + ''%''                      ' + #13
               + '                                                                               ';

            if (w_jobtype[ilp] <> '*') then begin
               SQL.Text := SQL.Text + ' AND CONVERT(NUMERIC, A.JOBTYPE_CD) IN ( ' + w_jobtype[ilp] + ')' + #13;
            end;

            SQL.Text := SQL.Text
               + '    AND B.DEPT_CD = A.COST_UNT_CD                                              ' + #13
               //               + '    AND B.HSP_CLS LIKE rtrim(''' + ihospi + ''') + ''%''                           ' + #13
            + '    AND A.COST_UNT_CD ' + chkHospi + ' (SELECT CD.DEPT_CD FROM CCDEPART CD WHERE ''' + DEPART_IMSANG_CD + ''' IN (CD.DEPT_CD, CD.SUP_DEPT_CD)) ' + #13
               + '  GROUP BY (CASE ''' + ihospi + ''' WHEN '''' THEN ''*'' ELSE B.HSP_CLS END)       ' + #13;

            SQLWriter(wADOQuery, True);

            Open;
         except
            on E: Exception do begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('급여정산데이터 조회시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;

         iCnt := 0;
         if RecordCount > 0 then begin
            iCnt := RecordCount;

            shospi := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ssum := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            sdamt := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            scamt := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            sinwon := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            stitle := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            i := 0;
            First;
            while not eof do begin
               shospi[i] := FieldByName('HOSPI').AsString;
               sinwon[i] := FieldByName('INWON').AsString;
               ssum[i] := FieldByName('TOT_MONY').AsString;

               // 기타의수당(511449)인 경우 차변일수도 있고 대변일수도 있다 (2004-11-04)
               if w_account[ilp] = '511449' then begin
                  if w_items[ilp] = 'OTH_D_MN2' then begin
                     scamt[i] := FieldByName('TOT_MONY').AsString;
                     sdamt[i] := '0';
                  end
                  else if w_items[ilp] = 'OTH2_ALW' then begin
                     sdamt[i] := FieldByName('TOT_MONY').AsString;
                     scamt[i] := '0';
                  end
                  else if w_items[ilp] = 'MNTR_ALW' then begin
                     sdamt[i] := '0';
                     scamt[i] := FieldByName('TOT_MONY').AsString;
                  end
                  else begin
                     sdamt[i] := '0';
                     scamt[i] := '0';
                  end;
               end
               else begin
                  sdamt[i] := '0';
                  scamt[i] := '0';
               end;

               if i = 0 then
                  stitle[i] := FieldByName('TITLE').AsString
               else
                  stitle[i] := '';

               Inc(i);
               Next;
            end;
         end;

         Close;

         if (iCnt = 0) or ((iCnt = 0) and (w_dbnm[ilp] = 'GBMOSALT')) then
            continue;

         Sql.Clear;
         SQL.Text := ' select count(1) ' + #13
            + '   FROM GCSLPAYT ' + #13
            + '  WHERE PY_DT   LIKE ''' + ipy_dt + ''' + ''%'' ' + #13
            + '    AND PART    = ''' + ipart + '''    ' + #13
            + '    AND GPART    = ''' + w_part[ilp] + '''    ' + #13
            + '    AND ACCT_CD = ''' + w_account[ilp] + '''    ' + #13
            + '    AND HOSPI   = ''' + shospi[0] + '''    ' + #13;

         if w_account[ilp] = '511449' then begin
            SQL.Text := SQL.Text + ' AND ISNULL(CC_AMT,0) + ISNULL(DD_AMT,0) <> 0 ' + #13;
         end;

         //SQLWriter(wADOQuery);

         Open;
         iExist := Fields[0].AsInteger;

         if (iExist = 0) and (shospi[0] <> '') then begin
            for j := 0 to iCnt - 1 do begin
               // 금액이 없는 경우는 처리하지 않음.
               if ssum[j] = '0' then
                  Continue;

               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' INSERT INTO GCSLPAYT  ' + #13
                     + ' (  PY_DT              ' + #13
                     + '  , PART               ' + #13
                     + '  , GPART               ' + #13
                     + '  , PY_YYMM            ' + #13
                     + '  , ACCT_CD            ' + #13
                     + '  , HOSPI              ' + #13
                     + '  , TITLE              ' + #13
                     + '  , INWON              ' + #13
                     + '  , PY_AMT             ' + #13
                     + '  , AC_AMT             ' + #13
                     + '  , DD_AMT             ' + #13
                     + '  , CC_AMT  )          ' + #13
                     + ' values                ' + #13
                     + ' (  rtrim(''' + ipy_dt + ''') ' + #13
                     + '  , rtrim(''' + ipart + ''') ' + #13
                     + '  , rtrim(''' + w_part[ilp] + ''') ' + #13
                     + '  , substring(''' + ipy_dt + ''', 1, 6) ' + #13
                     + '  , rtrim(''' + w_account[ilp] + ''') ' + #13
                     + '  , ISNULL(''' + shospi[j] + ''', ''' + ihospi + ''') ' + #13
                     + '  , rtrim(''' + stitle[j] + ''') ' + #13
                     + '  , ' + sinwon[j] + #13
                     + '  , ' + ssum[j] + #13
                     + '  , ' + ssum[j] + #13
                     + '  , ' + sdamt[j] + #13
                     + '  , ' + scamt[j] + #13
                     + ' ) ' + #13;

                  //SQLWriter(wADOQuery, True);

                  ExecSql;
               except
                  on E: Exception do begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('급여관리테이블에 신규등록시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;
         end
         else if (iExist > 0) and (shospi[0] <> '') then begin
            for j := 0 to iCnt - 1 do begin
               try
                  Close;
                  Sql.Clear;
                  SQL.Text := ' UPDATE GCSLPAYT  ' + #13
                     + '    SET INWON   = ISNULL(INWON, 0) + ' + sinwon[j] + #13
                     + '      , PY_AMT  = ISNULL(PY_AMT,0) + ' + ssum[j] + #13
                     + '      , AC_AMT  = ISNULL(AC_AMT,0) + ' + ssum[j] + #13
                     + '      , DD_AMT  = ISNULL(DD_AMT,0) + ' + sdamt[j] + #13
                     + '      , CC_AMT  = ISNULL(CC_AMT,0) + ' + scamt[j] + #13
                     + '  WHERE PY_DT   LIKE rtrim(''' + ipy_dt + ''') + ''%'' ' + #13
                     + '    AND PART    = ''' + ipart + '''       ' + #13
                     + '    AND GPART    = ''' + w_part[ilp] + '''       ' + #13
                     + '    AND ACCT_CD = ''' + w_account[ilp] + '''       ' + #13
                     + '    AND HOSPI   = ''' + shospi[j] + '''       ' + #13;

                  //SQLWriter(wADOQuery, True);

                  ExecSql;
               except
                  on E: Exception do begin
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     MessageDlgTimer('급여관리테이블에 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                     Exit;
                  end;
               end;
            end;

            // 기타의수당(511449)인 경우 총금액을 차변금액-대변금액으로 한다. (04-11-16)
            try
               Close;
               Sql.Clear;
               SQL.Text := ' UPDATE GCSLPAYT                             ' + #13
                  + '    SET AC_AMT  = ISNULL(DD_AMT, 0) - ISNULL(CC_AMT, 0) ' + #13
                  + '  WHERE PY_DT   = rtrim(''' + ipy_dt + ''')      ' + #13
                  + '    AND ACCT_CD = ''511449''                 ' + #13
                  + '    AND HOSPI   = ''' + ihospi + '''         ' + #13
                  //                  + '    AND HOSPI   LIKE ''' + Trim(ihospi) + '%''         ' + #13
               + '    AND ISNULL(DD_AMT, 0) + ISNULL(CC_AMT, 0) <> 0 ' + #13;

               //SQLWriter(wADOQuery);

               ExecSql;
            except
               on E: Exception do begin
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('급여관리테이블에 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                  Exit;
               end;
            end;
         end;
      end; // for
   end; // with

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 급여결의처리

function gca_p_saveGCSLPAYT(var oslpno: string;
   iuserid: string;
   idept_cd: string;
   icost_unt: string;
   ipy_dt: string;
   ipart: string;
   ifis_dte: string;
   iregdte: string;
   islpno: string;
   icheck_row: string;
   icheck_amt: string;
   icnt: Integer;
   istate: Variant;
   ihospi: Variant;
   iacct_cd: Variant;
   iacct_nm: Variant;
   icd_yn: Variant;
   ititle: Variant;
   iac_amt: Variant;
   iac_row: Variant;
   icc_acct: Variant;
   icc_amt: Variant;
   icc_row: Variant;
   idd_acct: Variant;
   idd_amt: Variant;
   idd_row: Variant): Integer;
var
   wADOQuery: TADOQuery;
   wRc: Integer;
   wRet: Integer;
   fcheck_amt: Double;
   o_slpno: string;
   wSubRet, iLp: Integer;
begin
   Result := 0;
   fcheck_amt := 0.0; // 당좌예금 신규등록을 위한 누적변수
   wRet := 0; // sub function리턴값 가짐
   o_slpno := '';
   w_bud_agre_no := '';

   if (iuserid = NULL) or (iuserid = '') then
      w_userid := ''
   else
      w_userid := iuserid;
   if (idept_cd = NULL) or (idept_cd = '') then
      w_dept_cd := ''
   else
      w_dept_cd := idept_cd;
   if (icost_unt = NULL) or (icost_unt = '') then
      w_cost_unt := ''
   else
      w_cost_unt := icost_unt;
   if (ipy_dt = NULL) or (ipy_dt = '') then
      w_py_dt := ''
   else
      w_py_dt := ipy_dt;
   if (ipart = NULL) or (ipart = '') then
      w_part := ''
   else
      w_part := ipart;
   if (ifis_dte = NULL) or (ifis_dte = '') then
      w_fis_dte := ''
   else
      w_fis_dte := ifis_dte;
   if (iregdte = NULL) or (iregdte = '') then
      w_regdte := ''
   else
      w_regdte := iregdte;
   if (islpno = NULL) or (islpno = '') then
      w_slpno := ''
   else
      w_slpno := islpno;
   if (icheck_row = NULL) or (icheck_row = '') then
      w_check_row := ''
   else
      w_check_row := icheck_row;
   if (icheck_amt = NULL) or (icheck_amt = '') then
      w_check_amt := ''
   else
      w_check_amt := icheck_amt;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);

   with wADOQuery do begin
      if (w_slpno = '') then begin
         (* 급여정산일자와 직종이 같은것은 사업장이 틀리더라도 같은 전표로 처리한다.
            따라서 기존 급여정산일자 + 직종에 대해 결의전표번호를 먼저 찾는다.  *)
         Close;
         Sql.Clear;
         SQL.Text := ' select ISNULL(MAX(SLPNO), ''**'')                        '
            + '   FROM GCSLPAYT                                          '
            + '  WHERE PY_DT = ''' + w_py_dt + '''                       '
            + '    AND PART  = ''' + w_part + '''                       '
            + '    AND SLP_REGDTE = CONVERT(VARCHAR(10), GETDATE(), 112) ';
         Open;
         w_slpno := Fields[0].AsString;

         if (w_slpno = '**') then begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT ISNULL(MAX(SEQNO), ''0'')                     '
               + '   FROM GCPSLPFT                                      '
               + '  WHERE REGDTE = CONVERT(VARCHAR(10), GETDATE(), 112) '
               + '    AND SLP_CD = ''2''                                ';
            Open;
            w_slpno := ifis_dte + '2' + Format('%3.3d', [StrToInt(Fields[0].AsString) + 1]);
            w_bud_agre_no := '';
         end;
      end;

      for ilp := 0 to icnt - 1 do begin
         if (istate[ilp] = NULL) or (istate[ilp] = '') then
            w_state := ''
         else
            w_state := istate[ilp];
         if (ihospi[ilp] = NULL) or (ihospi[ilp] = '') then
            w_hospi := ''
         else
            w_hospi := ihospi[ilp];
         if (iacct_cd[ilp] = NULL) or (iacct_cd[ilp] = '') then
            w_acct_cd := ''
         else
            w_acct_cd := iacct_cd[ilp];
         if (iacct_nm[ilp] = NULL) or (iacct_nm[ilp] = '') then
            w_acct_nm := ''
         else
            w_acct_nm := iacct_nm[ilp];

         if (icd_yn[ilp] = NULL) or (icd_yn[ilp] = '') then
            w_cd_yn := ''
         else
            w_cd_yn := icd_yn[ilp];

         if (ititle[ilp] = NULL) or (ititle[ilp] = '') then
            w_title := ''
         else
            w_title := ititle[ilp];
         if (iac_amt[ilp] = NULL) or (iac_amt[ilp] = '') then
            w_ac_amt := '0'
         else
            w_ac_amt := iac_amt[ilp];
         if (iac_row[ilp] = NULL) or (iac_row[ilp] = '') then
            w_ac_row := ''
         else
            w_ac_row := iac_row[ilp];
         if (icc_acct[ilp] = NULL) or (icc_acct[ilp] = '') then
            w_cc_acct := ''
         else
            w_cc_acct := icc_acct[ilp];
         if (icc_amt[ilp] = NULL) or (icc_amt[ilp] = '') then
            w_cc_amt := '0'
         else
            w_cc_amt := icc_amt[ilp];
         if (icc_row[ilp] = NULL) or (icc_row[ilp] = '') then
            w_cc_row := ''
         else
            w_cc_row := icc_row[ilp];
         if (idd_acct[ilp] = NULL) or (idd_acct[ilp] = '') then
            w_dd_acct := ''
         else
            w_dd_acct := idd_acct[ilp];
         if (idd_amt[ilp] = NULL) or (idd_amt[ilp] = '') then
            w_dd_amt := '0'
         else
            w_dd_amt := idd_amt[ilp];
         if (idd_row[ilp] = NULL) or (idd_row[ilp] = '') then
            w_dd_row := ''
         else
            w_dd_row := idd_row[ilp];
         if (w_ac_amt = '') then
            w_ac_amt := '0';
         if (w_cc_amt = '') then
            w_cc_amt := '0';
         if (w_dd_amt = '') then
            w_dd_amt := '0';

         // 신규등록일경우
         if (w_state = 'I') then begin
            try
               Close;
               Sql.Clear;
               SQL.Text := ' UPDATE GCSLPAYT  '
                  + '    SET AC_AMT      = ' + w_ac_amt
                  + '      , DD_ACCT     = rtrim(''' + w_dd_acct + ''')'
                  + '      , DD_AMT      = ' + w_dd_amt
                  + '      , CC_ACCT     = rtrim(''' + w_cc_acct + ''')'
                  + '      , CC_AMT      = ' + w_cc_amt
                  + '      , SLPNO       = rtrim(''' + w_slpno + ''')'
                  + '      , SLP_REGDTE  = CONVERT(VARCHAR(10), GETDATE(), 112) '
                  + '  where PY_DT       = ''' + w_py_dt + ''''
                  + '    and PART        = ''' + w_part + ''''
                  + '    and ACCT_CD     = ''' + w_acct_cd + ''''
                  + '    and HOSPI       = ''' + w_hospi + '''';
               ExecSql;
            except
               on E: Exception do begin
                  SQLWriter(wADOQuery);
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('급여계정 급여관리테이블 전표번호, 전표등록일 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                  Exit;
               end;
            end;

            // 급여계정에 대한 회계처리금액이 있을경우
            if (w_ac_amt <> '0') then begin
               wRet := insertGCPSLPFT(w_acct_cd, w_cd_yn, StrToFloat(w_ac_amt));
               if wRet = 0 then begin
                  SQLWriter(wADOQuery);
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;

               // 당좌예금신규등록을 위해 누적
               if SameText(w_cd_yn, 'D') then
                  fcheck_amt := fcheck_amt + StrToFloat(w_ac_amt)
               else
                  fcheck_amt := fcheck_amt + StrToFloat(w_ac_amt) * -1;

               wSubRet := Set_GCSLPAYT(wADOQuery, wRet, w_py_dt, w_part, w_acct_cd, w_hospi, 'A');
               if wSubRet = 0 then begin
                  SQLWriter(wADOQuery);
                  MessageDlgTimer('급여계정 전표번호, 행번호 설정시 오류발생했습니다....');
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;
            end; // 급여계정
         end // 신규등록일경우
         else if (w_state = 'U') then begin
            try
               Close;
               Sql.Clear;
               Sql.Text := ' UPDATE GCSLPAYT  '
                  + '    SET AC_AMT  = ' + w_ac_amt
                  + '      , AC_ROW  = CASE ''' + w_ac_amt + ''' WHEN ''0'' THEN null ELSE AC_ROW END '
                  + '      , DD_ACCT = ''' + Trim(w_dd_acct) + ''' '
                  + '      , DD_AMT  = ' + w_dd_amt
                  + '      , DD_ROW  = CASE ''' + w_dd_amt + ''' WHEN ''0'' THEN null ELSE DD_ROW END '
                  + '      , CC_ACCT = ''' + Trim(w_cc_acct) + ''' '
                  + '      , CC_AMT  = ' + w_cc_amt
                  + '      , CC_ROW  = CASE ''' + w_cc_amt + ''' WHEN ''0'' THEN null ELSE CC_ROW END '
                  + '  where PY_DT   = ''' + w_py_dt + ''' '
                  + '    and PART    = ''' + w_part + ''' '
                  + '    and ACCT_CD = ''' + w_acct_cd + ''' '
                  + '    and HOSPI   = ''' + w_hospi + ''' ';
               ExecSql;
            except
               on E: Exception do begin
                  SQLWriter(wADOQuery);
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  MessageDlgTimer('급여계정 급여관리테이블 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
                  Exit;
               end;
            end;

            (*********************************************************************************************/
            /* 1. 급여계정수정 -급여행번호가 있거나 급여금액이 있을 때                                   */
            /*********************************************************************************************)
            if (w_ac_amt <> '0') or (w_ac_row <> '') then begin
               // 1. 급여계정수정 -급여행번호가 있거나 급여금액이 있을 때
               wRet := updateGCPSLPFT(w_acct_cd, w_cd_yn, w_ac_row, StrToFloat(w_ac_amt));
               if wRet = 0 then begin
                  SQLWriter(wADOQuery);
                  wRc := rollback_work(wADOQuery);
                  wADOQuery.Destroy;
                  Exit;
               end;

               if (w_ac_row = '') then begin
                  wSubRet := Set_GCSLPAYT(wADOQuery, wRet, w_py_dt, w_part, w_acct_cd, w_hospi, 'A');
                  if wSubRet = 0 then begin
                     SQLWriter(wADOQuery);
                     MessageDlgTimer('급여계정 행번호 설정시 설정시 오류발생했습니다....');
                     wRc := rollback_work(wADOQuery);
                     wADOQuery.Destroy;
                     Exit;
                  end;
               end;
            end;

         end;
      end; // for

      // 급여정산 당좌예금 계정 금액 설정
      if (w_check_row = '') then begin
         (* 당좌예금 계정 전표신규등록
         w_title   := '급여지출처리';
         w_acct_nm := '급여및제수당 지출결의정산'; *)

         //wRet := insertGCPSLPFT(gsGIACCT_CD, 'C', StrToFloat(w_check_amt));
         wRet := insertGCPSLPFT(gsGIACCT_CD, 'C', fcheck_amt);

         if wRet = 0 then begin
            SQLWriter(wADOQuery);
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;

         try
            Close;
            Sql.Clear;
            SQL.Text := ' INSERT INTO GCSLPAYT '
               + '  ( PY_DT             '
               + '  , PART              '
               + '  , PY_YYMM           '
               + '  , ACCT_CD           '
               + '  , HOSPI             '
               + '  , TITLE             '
               + '  , INWON             '
               + '  , PY_AMT            '
               + '  , AC_AMT            '
               + '  , AC_ROW            '
               + '  , SLPNO             '
               + '  , SLP_REGDTE  )     '
               + '  values              '
               + ' ( rtrim(''' + w_py_dt + ''') '
               + ' , rtrim(''' + w_part + ''') '
               + ' , SUBSTRING(''' + w_py_dt + ''',1,6) '
               + ' , rtrim(''' + gsGIACCT_CD + ''') '
               + ' , rtrim(''' + w_hospi + ''') '
               + ' , ''급여및 제수당 정산금액'' '
               + ' , null '
               + ' , null '
               + ' , ' + FloatToStr(fcheck_amt)
               + ' , ' + IntToStr(wRet)
               + ' , rtrim(''' + w_slpno + ''') '
               + ' , CONVERT(VARCHAR(10), GETDATE(), 112) ) ';

            ExecSql;
         except
            on E: Exception do begin
               SQLWriter(wADOQuery);
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('급여관리테이블에 당좌예금 신규등록시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end
         // 급여정산 당좌예금 계정 전표 수정
      else begin
         //wRet := updateGCPSLPFT(gsGIACCT_CD, 'C', w_check_row, StrToFloat(w_check_amt));
         wRet := updateGCPSLPFT(gsGIACCT_CD, 'C', w_check_row, fcheck_amt);
         if wRet = 0 then begin
            SQLWriter(wADOQuery);
            wRc := rollback_work(wADOQuery);
            wADOQuery.Destroy;
            Exit;
         end;

         try
            Close;
            Sql.Clear;
            SQL.Text := ' update GCSLPAYT                           '
               + '    set DD_ROW  = ' + IntToStr(StrToIntDef(w_cc_row, 0))
               + '  where PY_DT   = ''' + w_py_dt + ''' '
               + '    and PART    = ''' + w_part + ''' '
               + '    and ACCT_CD = ''' + gsGIACCT_CD + ''' '
               + '    and AC_ROW  = ''' + w_check_row + ''' '
               + '    and HOSPI   = ''' + w_hospi + ''' ';
            ExecSql;
         except
            on E: Exception do begin
               SQLWriter(wADOQuery);
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               MessageDlgTimer('급여결의정산 당좌예금 금액 수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   // 전표번호 리턴
   o_slpno := w_slpno;
   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

// 급여계정 미지급or충당금/계정행번호 설정

function Set_GCSLPAYT(wQuery: TADOQuery; sRet: Integer; s_py_dt, s_part, s_acct_cd, s_hospi: string; Gbn: string): Integer;
begin
   Result := 0;

   with wQuery do begin
      try
         Close;
         Sql.Clear;
         SQL.Text := ' UPDATE GCSLPAYT ';

         if Gbn = 'A' then
            SQL.Text := SQL.Text + ' SET AC_ROW  = ' + IntToStr(sRet)
         else if Gbn = 'C' then
            SQL.Text := SQL.Text + ' SET CC_ROW  = ' + IntToStr(sRet)
         else if Gbn = 'D' then
            SQL.Text := SQL.Text + ' SET DD_ROW  = ' + IntToStr(sRet);

         SQL.Text := SQL.Text
            + '  WHERE PY_DT   = ''' + s_py_dt + ''' '
            + '    AND PART    = ''' + s_part + ''' '
            + '    AND ACCT_CD = ''' + s_acct_cd + ''' '
            + '    AND HOSPI   = ''' + s_hospi + ''' ';
         ExecSql;

      except
         Exit;
      end;
   end;

   Result := 1;
end;

// 가전표테이블에 신규등록

function insertGCPSLPFT(Aacct_cd, Acd_yn: string; Amony: Double): Integer;
var
   wADOQuery: TADOQuery;
   wRc, iRowNo: Integer;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ISNULL(MAX(ROWNO),0)+1  ROWNO,                '
         + '        ISNULL(MAX(BUD_AGRE_NO), ''' + w_bud_agre_no + ''')  BUD_AGRE_NO, '
         + '        ISNULL(MAX(SLP_ACT_CD ), ''1'')  SLP_ACT_CD   '
         + '   FROM GCPSLPFT                                      '
         + '  WHERE REGDTE = CASE ''' + w_regdte + ''' WHEN '''' THEN ''' + gSysDate + ''' ELSE ''' + w_regdte + ''' END '
         + '    AND SLP_CD = SUBSTRING(''' + w_slpno + ''',  9, 1) '
         + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''', 10, 3) ';
      Open;
      iRowNo := FieldByName('ROWNO').AsInteger;
      w_bud_agre_no := FieldByName('BUD_AGRE_NO').AsString;
      w_slp_act_cd := FieldByName('SLP_ACT_CD').AsString;

      try
         Close;
         Sql.Clear;
         SQL.Text := ' INSERT INTO GCPSLPFT  '
            + ' (  FIS_DTE            '
            + '  , SLP_CD             '
            + '  , SEQNO              '
            + '  , ROWNO              '
            + '  , HOSPI              '
            + '  , OCC_DTE            '
            + '  , REGDTE             '
            + '  , REG_USR            '
            + '  , DEPT_CD            '
            + '  , COST_UNT           '
            + '  , FUNDS_KND_CD       '
            + '  , ACCT_CD            '
            + '  , D_MONY             '
            + '  , C_MONY             '
            + '  , FUNDS_CD           '
            + '  , BUD_AGRE_NO        '
            + '  , SLP_ACT_CD         '
            + '  , TITLE              '
            + '  , VENDOR             '
            + '  , BNK_CD             '
            + '  , ACCNO              '
            + '  , MGTNO              '
            + '  , BIL_CD             '
            + '  , COMMENTS           '
            + '  , SVG_TRS_CD         '
            + '  , MGTITEM1           '
            + '  , MGTITEM2           '
            + '  , MGTITEM3           '
            + '  , EXENM  )           '
            + '  values               '
            + ' (  rtrim(''' + w_fis_dte + ''')                                                    '
            + '  , ''2''                                                                           '
            + '  , SUBSTRING(''' + w_slpno + ''', 10, 3)                                           '
            + '  , ' + IntToStr(iRowNo)
            + '  , rtrim(''' + w_hospi + ''')                                                    '
            + '  , CASE  ''' + w_regdte + ''' WHEN '''' THEN ''' + gSysDate + ''' ELSE ''' + w_regdte + ''' END '
            + '  , CASE  ''' + w_regdte + ''' WHEN '''' THEN ''' + gSysDate + ''' ELSE ''' + w_regdte + ''' END '
            + '  , rtrim(''' + w_userid + ''')                                                    '
            + '  , rtrim(''' + w_dept_cd + ''')                                                    '
            + '  , rtrim(''' + w_cost_unt + ''')                                                    '
            + '  , ''1''                                                                           '
            + '  , rtrim(''' + Aacct_cd + ''')                                                    '
            + '  , CASE  ''' + Acd_yn + ''' WHEN ''D'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END  '
            + '  , CASE  ''' + Acd_yn + ''' WHEN ''C'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END  '
            + '  , rtrim(''' + Aacct_cd + ''')                                                    '
            + '  , rtrim(''' + w_bud_agre_no + ''')                                                '
            + '  , rtrim(''' + w_slp_act_cd + ''')                                                '
            + '  , SUBSTRING (''' + w_py_dt + ''',1,4) + ''년'' + SUBSTRING(''' + w_py_dt + ''',5,2) + ''월 '' + ''' + w_acct_nm + ''' '
            + '  , rtrim(''' + w_title + ''') '
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOBNKCD + ''' '
            + '                                ELSE null END             '
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNO + ''' '
            + '                                ELSE null END             '
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOSEQNO + ''' '
            + '                                ELSE null END             '
            + '  , ''3''  '
            + '  , SUBSTRING(''' + w_py_dt + ''',5,2) + ''월 '' + ''' + w_acct_nm + ''' '
            + '  , CASE ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''1'' '
            + '                                ELSE null END             '
            + '  , rtrim(''' + w_title + ''') '
            + '  , null                         '
            + '  , null                         '
            // 부서에서 급여결의 저장하는 걸루 변경함 (2004-11-05)
         + '  , ''GC2'' )                    ';
         ExecSql;
      except
         on E: Exception do begin
            wADOQuery.Destroy;
            MessageDlgTimer('계정[ ' + Aacct_cd + ' ] 전표등록시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
            Exit;
         end;
      end;
   end;

   // 행번호리턴
   wADOQuery.Destroy;
   Result := iRowNo;
end;

// 가전표테이블에 수정

function updateGCPSLPFT(Aacct_cd, Acd_yn, Arowno: string; Amony: Double): Integer;
var
   wADOQuery: TADOQuery;
   wRc, wRet: Integer;
begin
   Result := 0;
   wRet := StrToInt(Arowno);

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   with wADOQuery do begin
      Close;
      Sql.Clear;

      // 금액이 0일경우
      if (Amony = 0) then begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE                               '
               + '   FROM GCPSLPFT                      '
               + '  WHERE REGDTE = ''' + w_regdte + ''' '
               + '    AND SLP_CD = ''2''                '
               + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''',10,3) '
               + '    AND ROWNO  = ' + AROWNO;
            ExecSql;
         except
            on E: Exception do begin
               wADOQuery.Destroy;
               MessageDlgTimer('계정[ ' + Aacct_cd + ' ] 전표삭제시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end
         // 기존에 등록되지 않았던것
      else if (Arowno = '') then begin
         wRet := insertGCPSLPFT(Aacct_cd, Acd_yn, Amony);
         if wRet = 0 then begin
            MessageDlgTimer('급여결의정산 당좌예금 금액 수정시 오류발생했습니다...');
            wADOQuery.Destroy;
            Exit;
         end;
      end
      else if (Arowno <> '0') then begin
         try
            Close;
            Sql.Clear;
            SQL.Text := ' UPDATE GCPSLPFT                                 '
               + '    SET ACCT_CD    = rtrim(''' + Aacct_cd + ''') '
               + '      , UPDT_DTE   = rtrim(''' + gSysDate + ''') '
               + '      , UPDTPS     = rtrim(''' + w_userid + ''') '
               + '      , D_MONY     = CASE  ''' + Acd_yn + ''' WHEN ''D'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END '
               + '      , C_MONY     = CASE  ''' + Acd_yn + ''' WHEN ''C'' THEN ' + FloatToStr(Amony) + ' ELSE 0 END '
               + '      , FUNDS_CD   = rtrim(''' + Aacct_cd + ''') '
               + '      , BNK_CD     = CASE  ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOBNKCD + ''' '
               + '                                                ELSE NULL END             '
               + '      , ACCNO      = CASE  ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNO + ''' '
               + '                                                ELSE NULL END             '
               + '      , MGTNO      = CASE  ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''' + gsGIACCNOSEQNO + ''' '
               + '                                                ELSE NULL END             '
               + '      , SVG_TRS_CD = CASE  ''' + Aacct_cd + ''' WHEN ''' + gsGIACCT_CD + ''' THEN ''1'' '
               + '                                                ELSE NULL END             '
               + '  WHERE REGDTE = ''' + w_regdte + '''              '
               + '    AND SLP_CD = ''2''                             '
               + '    AND SEQNO  = SUBSTRING(''' + w_slpno + ''', 10, 3) '
               + '    AND ROWNO  = ' + AROWNO;
            ExecSql;
         except
            on E: Exception do begin
               wADOQuery.Destroy;
               MessageDlgTimer('계정[ ' + Aacct_cd + ' ] 전표수정시 오류발생했습니다...' + #13#10#13#10 + '[부가정보:' + E.ClassName + '->' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   wRc := commit_work(wADOQuery);
   wADOQuery.Destroy;
   Result := 1;
end;

end.

