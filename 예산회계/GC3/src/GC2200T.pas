unit GC2200T;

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
   Menus,
   ComCtrls,
   StdCtrls,
   Mask,
   ExtCtrls,
   Buttons,
   Db,
   DBClient,
   Qrctrls,
   quickrpt,
   Spin,
   ADODB;

type
   TGC2200S = class(TForm)
      Panel1: TPanel;
      pupMnu_Prn: TPopupMenu;
      BS: TMenuItem;
      PL: TMenuItem;
      GITA: TMenuItem;
      LIST: TMenuItem;
      BS_1: TMenuItem;
      BS_2: TMenuItem;
      BS_3: TMenuItem;
      BS_5: TMenuItem;
      BS_4: TMenuItem;
      PL_1: TMenuItem;
      PL_2: TMenuItem;
      PL_3: TMenuItem;
      PL_4: TMenuItem;
      PL_5: TMenuItem;
      GITA_2: TMenuItem;
      GITA_1: TMenuItem;
      LIST_1: TMenuItem;
      LIST_2: TMenuItem;
      LIST_3: TMenuItem;
      LIST_4: TMenuItem;
      LIST_5: TMenuItem;
      pupMnu_Excel: TPopupMenu;
      Excel_BS: TMenuItem;
      Excel_PL: TMenuItem;
      Excel_Etc: TMenuItem;
      CDSet1: TADOQuery;
      CDSet1ACCT_BLN: TStringField;
      CDSet1ACCT_CDNM: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSet1CD_YN: TStringField;
      CDSet1DSUM1: TBCDField;
      CDSet1CURR_TOTAMT: TBCDField;
      CDSet1CURRTOT2: TBCDField;
      CDSet1DSUM2: TBCDField;
      CDSetBS: TADOQuery;
      CDSetBSACCT_BLN: TStringField;
      CDSetBSACCT_CDNM: TStringField;
      CDSetBSLEVL: TIntegerField;
      CDSetBSCD_YN: TStringField;
      CDSetBSPREYR_TOTAMT: TBCDField;
      CDSetBSPREYR_AMT: TBCDField;
      CDSetBSPRE_TOTAMT: TBCDField;
      CDSetBSCURR_ADD: TBCDField;
      CDSetBSCURR_DIS: TBCDField;
      CDSetBSCURR_AMT: TBCDField;
      CDSetBSCURR_TOTAMT: TBCDField;
      CDSetPL: TADOQuery;
      CDSetPLACCT_BLN: TStringField;
      CDSetPLACCT_CDNM: TStringField;
      CDSetPLLEVL: TIntegerField;
      CDSetPLCD_YN: TStringField;
      CDSetPLPREYR_TOTAMT: TBCDField;
      CDSetPLPREYR_AMT: TBCDField;
      CDSetPLPRE_TOTAMT: TBCDField;
      CDSetPLCURR_ADD: TBCDField;
      CDSetPLCURR_DIS: TBCDField;
      CDSetPLCURR_AMT: TBCDField;
      CDSetPLCURR_TOTAMT: TBCDField;
      GITA_3: TMenuItem;
      Panel2: TPanel;
      Label5: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label1: TLabel;
      pn_fromto: TPanel;
      lbl_cap: TLabel;
      UpDown2: TUpDown;
      UpDown1: TUpDown;
      med_from: TMaskEdit;
      med_to: TMaskEdit;
      combx_hospi: TComboBox;
      combx_kbn2: TComboBox;
      combx_kbn1: TComboBox;
      med_yr: TMaskEdit;
      UpDown3: TUpDown;
      combx_levl: TComboBox;
      Panel3: TPanel;
      Panel4: TPanel;
      rg_bs: TRadioGroup;
      rg_pl: TRadioGroup;
      rg_etc: TRadioGroup;
      rg_attach: TRadioGroup;
      rb_bs: TRadioButton;
      rb_pl: TRadioButton;
      rb_etc: TRadioButton;
      rb_attach: TRadioButton;
      Panel5: TPanel;
      bbt_print: TBitBtn;
      BitBtnEND: TBitBtn;
      bbt_Excel: TBitBtn;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Panel6: TPanel;
      Panel7: TPanel;
      rg_Excel: TRadioGroup;
      procedure bbt_printClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure combx_kbn1Change(Sender: TObject);
      procedure combx_kbn2Change(Sender: TObject);
      procedure med_yrChange(Sender: TObject);
      procedure UpDown3Click(Sender: TObject; Button: TUDBtnType);
      procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
      procedure BS_2Click(Sender: TObject);
      procedure BS_1Click(Sender: TObject);
      procedure PL_1Click(Sender: TObject);
      procedure BS_3Click(Sender: TObject);
      procedure PL_3Click(Sender: TObject);
      procedure BS_4Click(Sender: TObject);
      procedure PL_4Click(Sender: TObject);
      procedure BS_5Click(Sender: TObject);
      procedure PL_5Click(Sender: TObject);
      procedure GITA_1Click(Sender: TObject);
      procedure GITA_2Click(Sender: TObject);
      procedure LIST_1Click(Sender: TObject);
      procedure LIST_2Click(Sender: TObject);
      procedure LIST_4Click(Sender: TObject);
      procedure LIST_5Click(Sender: TObject);
      procedure LIST_3Click(Sender: TObject);
      procedure med_fromChange(Sender: TObject);
      procedure BitBtnENDClick(Sender: TObject);
      procedure PL_2Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure Excel_BSClick(Sender: TObject);
      procedure Excel_PLClick(Sender: TObject);
      procedure med_fromExit(Sender: TObject);
      procedure Excel_EtcClick(Sender: TObject);
      procedure GITA_3Click(Sender: TObject);
      procedure ReportChange(Sender: TObject);
   private
      fi_Report: Integer;
      fi_curGi, fi_preGi: Integer;                //현재 기,이전 기 구하기 위해 (현재년 - 서울대병원 창립년도(1978)을 뺀값 +1
      fs_repKbn,                                  //출력할 재무제표 구분 'BS_YN = 'Y' -대차대조표,
      //                     'TB_YN = 'Y' -합계잔액시산표
      fs_PreYr,                                   //당해년도 해당기간 이전기간의 년
      fs_PreScope,                                //당해년도 해당기간의 이전기의 년 시작월 종료월을 가짐
      fs_PreFMonth,                               //   "           "      "     시작월
      fs_PreTMonth,                               //   "           "      "     종료월

      fs_TermBS1, fs_TermBS2: string;             //출력기준일 표시 : 현재기준 (To현재)
      fs_TermPL1, fs_TermPL2: string;             //     "          : 기간기준 (From 부터 To까지)
      procedure ListTermSetting;
      procedure PrintByReportForm(ATitle, AGubun: TQRLabel;
         ATerm: TQRMemo;
         AHospi: TQRLabel;
         ACDset: TADoQuery;
         ARep: TQuickRep;
         prnTerm: string;
         prnGuBun: Boolean);
      (*  procedure PrintIncomeLoss(Sender : TObject); *)

      procedure getCURRENT_PROFIT(var Amount: Double; var curAmount: Double; var preAmount: Double); // 당기순이익 구하기..
      procedure setTB_Query(ACDSet: TADOQuery);
      function getPL_Query(AHosPi,                // APreYr,   APreFrom, ApreTo,
         ACurrYr, ACurFrom, ACurTo, ALevl: string): string;

      procedure PrintGitaList(ATerm: TQRMemo;
         AHospi: TQRLabel;
         ACDset: TADOQuery;
         ARep: TQuickRep);
   public
      { Public declarations }
   end;

var
   GC2200S: TGC2200S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC2201B,
   GC2203B,
   GC2204B,
   GC2205B,
   GC2209B,
   GC2224B,
   GC2225B,
   GC2226B,
   GC2202B,
   GC2221B,
   GC2210B,
   GC2211B,
   GC2412B,
   GC2413B,
   GC2415B,
   GC2416B,
   GC2417B
, DebugPrint, uLoggerConst, uLoggerEx;
{$R *.DFM}

(*---------------------------------------------------------------------------------
    함수명 : ListTermSetting
    개요   : 1. 현재 몇기인지, 현재 해당기간의 바로이전기는 몇월부터 몇월까지인지 구함.
             2. 레포트 페이지 헤더에 찍힐 출력기준 기간을 표시내용 설정
 ---------------------------------------------------------------------------------*)

procedure TGC2200S.ListTermSetting;
var
   sFromDte, sToDte: string;
begin
   fs_TermBS1 := '';
   fs_TermPL1 := '';
   fs_TermBS2 := '';
   fs_TermPL2 := '';

   sFromDte := med_from.Text;
   sToDte := med_to.Text;
   if combx_kbn1.ItemIndex = 0 then
      sToDte := sFromDte;                         //월기준일경우는 시작월=종료월

   //현재 몇기인지, 현재 해당기간의 바로이전기는 몇월부터 몇월까지인지 구함.
   fs_PreScope := GetPreLastMonth(combx_kbn1.ItemIndex, med_yr.Text, sToDte);
   fs_PreYr := Copy(fs_PreScope, 1, 4);
   fs_PreFMonth := copy(fs_PreScope, 5, 2);
   fs_PreTMonth := copy(fs_PreScope, 7, 2);
   fi_curGi := StrToInt(med_yr.Text) - StrToInt('2005') + 1;
   fi_preGi := StrToInt(med_yr.Text) - StrToInt('2005');

   //출력기간 표시 : 전년대비표시
   fs_TermBS1 := '제 ' + IntToStr(fi_curGi) + '기 '
      + med_yr.Text + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 현재'
      + char(13)
      + '제 ' + IntToStr(fi_preGi) + '기 '
      + IntToStr(StrToInt(med_yr.Text) - 1) + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 현재';

   fs_TermPL1 := '제 ' + IntToStr(fi_curGi) + '기 '
      + med_yr.Text + '년 '
      + sFromDte + '월 '
      + '01일 부터 '
      + med_yr.Text + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 까지'
      + char(13)
      + '제 ' + IntToStr(fi_preGi) + '기 '
      + IntToStr(StrToInt(med_yr.Text) - 1) + '년 '
      + sFromDte + '월 '
      + '01일 부터 '
      + IntToStr(StrToInt(med_yr.Text) - 1) + '년 '         // 손익계산서(보고식) 년도 표기 오류 2020.06.16 혜지샘 요청..      
//      + med_yr.Text + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 까지';

   //출력기간 기준: 당해년도만 표시
   fs_TermBS2 := med_yr.Text + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 현재';

   fs_TermPL2 := med_yr.Text + '년 '
      + sFromDte + '월 '
      + '01일 부터 '
      + med_yr.Text + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 까지';
end;
(*-----------------------------------------------------------------------------------
     함수명 : PrintByReportForm  ;
     개요   : 대차대조표를 보고식형식으로 출력
              대차대조표SUB메뉴중 BS_2제외하고 Click시 호출됨
     인수값 : ATitle   : 타이틀을 찍을 레포트콤포넌트 (TQRLabel)
              ATerm    : 기간을 찍을 레포트콤포넌트(TQRMemo)
              ACDSet   : TADoQuery
              ARep     : QuickRep
              prnTerm  : 레포트 헤더에 표시될 출력기간(String)
              prnGuBun : 출력범위 구분 여부           (Boolean)
    특기사항 :작업폼은 폼은 틀리나, 동일한 명칭을 쓰는 콤포넌트가 각 폼들에
              모두 존재하므로 콤포넌트를 인수로 받아서 코딩을 줄임..
------------------------------------------------------------------------------------*)

procedure TGC2200S.PrintByReportForm(ATitle, AGubun: TQRLabel;
   ATerm: TQRMemo;
   AHospi: TQRLabel;
   ACDset: TADOQuery;
   ARep: TQuickRep;
   prnTerm: string;
   prnGuBun: Boolean);
var
   lsYr, lsFrom, lsTo, lsLevl, lsHospi: string;
   sHospi: string;
begin

   ShowWait(001);                                 //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   lsYr := med_yr.Text;
   lsFrom := med_from.Text;
   lsTo := med_to.Text;
   lsLevl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10)); //사업장 구분
   sHospi := Copy(combx_hospi.Text, 1, 50);       //사업장 구분

   if fs_repKbn = 'BS_YN' then
      ATitle.Caption := '재무상태표'
   else
      if fs_repKbn = 'PL_YN' then
      ATitle.Caption := '손익계산서';

   if prnGuBun then
      if combx_levl.ItemIndex = 0 then
         AGubun.Caption := '요약보고식'
      else
         AGubun.Caption := '상세보고식';

   ATerm.Lines.Clear;
   ATerm.Lines.Text := prnTerm;
   AHospi.Caption := sHospi;

   with ACDSet do
   begin
      (*gca_d_02.sql  gca_sel_GCSSSMNT_5*)
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT  PRE.ACCT_BLN            ACCT_BLN,                                                    ' + #13 (* 계정구분         *)
      + '         PRE.ACCT_CDNM                     ACCT_CDNM,                                                   ' + #13 (* 계정코드명       *)
      + '         PRE.LEVL                          LEVL,                                                        ' + #13 (* 계정 LEVL        *)
      + '         PRE.CD_YN                         CD_YN,                                                       ' + #13 (* 차대구분         *)
      + '         isnull(CURR.PREYR_AMT,0) + isnull(PRE.PREYR_AMT ,0) PREYR_TOTAMT,                              ' + #13 (* 전기당월말누계   *)
      + '         isnull(CURR.PREYR_AMT,0)          PREYR_AMT,                                                   ' + #13 (* 전기당월발생액   *)
      + '         isnull(PRE.CURYR_AMT ,0)          PRE_TOTAMT,                                                  ' + #13 (* 당기전월이월     *)
      + '         isnull(CURR.CURR_ADD,0)           CURR_ADD,                                                    ' + #13 (* 당월증가         *)
      + '         isnull(CURR.CURR_DIS,0)           CURR_DIS,                                                    ' + #13 (* 당월감소         *)
      + '         isnull(CURR.CURR_AMT,0)           CURR_AMT,                                                    ' + #13 (* 당월발생액       *)
      + '         isnull(CURR.CURR_AMT,0) + isnull(PRE.CURYR_AMT ,0) CURR_TOTAMT                                 ' + #13 (* 당기당월말 누계  *)
      + '  FROM                                                                                                  ' + #13
         (*-------------------------------------------------------------------------
계정의 조회시작월 전까지의 누계를 구하는 INLINE VIEW
-------------------------------------------------------------------------*)
      + '    ( SELECT (case when CC.LEVL=0 then convert(varchar,CC.ACCT_BLN)||''9'' else convert(varchar,CC.ACCT_BLN) end)  ACCT_BLN,                     ' + #13
         + '             CC.ACCT_CD  ACCT_CD,                                                                                                                ' + #13
         + '             (case when CC.LEVL=0 then CC.ACCT_NM ||''총계'' else CC.ACCT_CD||replicate('' '', 9-len(CC.ACCT_CD))|| CC.ACCT_NM end)  ACCT_CDNM,  ' + #13
         + '             CC.LEVL   LEVL ,                                                                                                                    ' + #13
         + '             CC.CD_YN  CD_YN,                                                                                                                    ' + #13
         + '             (case CC.CD_YN when ''D'' then isnull(PREYR_MDSUM,0) - isnull(PREYR_MCSUM,0)                                                        ' + #13
         + '                            when ''C'' then isnull(PREYR_MCSUM,0) - isnull(PREYR_MDSUM,0) end)  PREYR_AMT,                                       ' + #13
         + '             (case CC.CD_YN when ''D'' then isnull(CURYR_MDSUM,0) - isnull(CURYR_MCSUM,0)                                                        ' + #13
         + '                            when ''C'' then isnull(CURYR_MCSUM,0) - isnull(CURYR_MDSUM,0) end)  CURYR_AMT                                        ' + #13
 //// 2010-03-31 유효한 계정만 표시

         + '            , CC.SUP_ACCT_CD, CC.C_ACCT_CD                                                                 ' + #13 (* 당기당월말 누계  *)

         //       + '       FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                      ' + #13
         + '       FROM  (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) CC ,                                             ' + #13
         + '             (SELECT ACCT_CD, SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                                     ' + #13

 ///////////////
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MC_SUM end)) PREYR_MCSUM ,                      ' + #13
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then MD_SUM else 0 end)) CURYR_MDSUM ,                      ' + #13
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then MC_SUM else 0 end)) CURYR_MCSUM                        ' + #13
         + '                               FROM GCSSSMNT  B                                                                                                  ' + #13
         + '                              WHERE FIS_YR      IN ( ''' + lsYr + ''', convert(varchar,convert(int,''' + lsYr + ''') -1) )                       ' + #13
         + '                                AND FIS_MONTH   <  ''' + lsFrom + '''                                                                            ' + #13
         + '                                AND HOSPI  LIKE isnull(rtrim(''' + lsHospi + ''') ,''%'')                                                        ' + #13
         + '                                AND MGTITEM1 IS NULL                                                                                             ' + #13
         + '                                AND MGTITEM2 IS NULL                                                                                             ' + #13
         + '                                AND MGTITEM3 IS NULL                                                                                             ' + #13
         + '                           GROUP BY ACCT_CD    )  BB                                                                                             ' + #13
         + '      WHERE  BB.ACCT_CD =* CC.ACCT_CD                                                                                                            ' + #13
         + '        AND  CC.LEVL <= ' + lsLevl + #13
         + '        AND  ' + fs_repKbn + '  = ''Y'' )   PRE,                                                                                                            ' + #13
         (*------------------------------------------------------------------------ +#13
계정의 당해년도와 전년도 조회기간(FROM-TO)발생내역을 구하는 INLINE VIEW +#13
------------------------------------------------------------------------*)
      + '    ( SELECT ACCT_BLN ,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN,                                                                                        ' + #13
         + '             SUM(PRE_YR)   PREYR_AMT,                                                                                                            ' + #13
         + '             SUM(CURR_ADD) CURR_ADD,                                                                                                             ' + #13
         + '             SUM(CURR_DIS) CURR_DIS,                                                                                                             ' + #13
         + '             SUM(AMT)      CURR_AMT                                                                                                              ' + #13
         + '       FROM                                                                                                                                      ' + #13
         + '            (SELECT (case when B.LEVL=0 then convert(varchar,B.ACCT_BLN)||''9'' else convert(varchar,B.ACCT_BLN) end)  ACCT_BLN,                 ' + #13
         + '                    B.ACCT_CD    ACCT_CD,                                                                                                        ' + #13
         + '                   (case when B.LEVL=0 then B.ACCT_NM ||''총계'' else B.ACCT_CD||replicate('' '', 9-len(B.ACCT_CD))|| B.ACCT_NM end)  ACCT_CDNM, ' + #13
         + '                    B.LEVL   LEVL,                                                                                                               ' + #13
         + '                    B.CD_YN  CD_YN,                                                                                                              ' + #13
         + '                    (case when  A.FIS_YR = ''' + lsYr + ''' then 0                                                                               ' + #13
         + '                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                                                  ' + #13
         + '                                             when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,                                ' + #13
         + '                                                                                                                                                 ' + #13
         + '                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + lsYr + ''')-1) then 0                                                ' + #13
         + '                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,                          ' + #13
         + '                                                                                                                                                 ' + #13
         + '                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + lsYr + ''')-1) then 0                                                ' + #13
         + '                          else (case B.CD_YN when ''D'' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,                          ' + #13
         + '                                                                                                                                                 ' + #13
         + '                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + lsYr + ''')-1) then 0                                                ' + #13
         + '                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                                                  ' + #13
         + '                                             when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT                                    ' + #13
///// 2010-03-31
//         + '              FROM GCCACCTT B, GCSSSMNT  A                                                                                                       ' + #13
         + '              FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID),''Y'') <> ''N'') B,                                                         ' + #13
         + '                   GCSSSMNT  A                                                                                                        ' + #13
//////////////////////
         + '             WHERE A.FIS_YR      BETWEEN convert(varchar,convert(int,''' + lsYr + ''')-1)  AND ''' + lsYr + '''                                  ' + #13
         + '               AND A.FIS_MONTH   BETWEEN ''' + lsFrom + '''AND  ''' + lsTo + '''                                                                 ' + #13
         + '               AND A.HOSPI LIKE  isnull(rtrim(''' + lsHospi + ''') ,''%'')                                                                       ' + #13
         + '               AND B.LEVL    <= ' + lsLevl + #13
         + '               AND ' + fs_repKbn + ' = ''Y''                                                                                                                 ' + #13
         + '               AND B.ACCT_CD       = A.ACCT_CD                                                                                                   ' + #13
         + '               AND A.MGTITEM1     IS NULL                                                                                                        ' + #13
         + '               AND A.MGTITEM2     IS NULL                                                                                                        ' + #13
         + '               AND A.MGTITEM3     IS NULL                        )  KK                                                                           ' + #13
         + '          GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN  ) CURR                                                                             ' + #13
         + '  WHERE CURR.ACCT_CD  =* PRE.ACCT_CD                                                                                                             ' + #13
/////// 2010-03-31
//         + ' ORDER BY ACCT_BLN, ACCT_CDNM                                                                                                                    ' + #13;
         + '  ORDER BY (CASE WHEN PRE.SUP_ACCT_CD = ''23600'' THEN ''1'' ELSE PRE.ACCT_BLN END),                                              ' + #13
         + '           (CASE WHEN PRE.SUP_ACCT_CD = ''23600'' THEN PRE.C_ACCT_CD  ELSE PRE.ACCT_CD END)                                       ' + #13;


//////

      SQLWriter(ACDSet);

      Open;
   end;

   HideWait;                                      (*작업처리표시화면 Free*)

   if ACDSet.Eof then
      MessageDlg('출력할 자료가 없습니다.', mtWarning, [mbOK], 0)
   else
      ARep.PreViewModal;

end;

(*---------------------------------------------------------------------------
    함수명 : PrintIncomeLoss;
    개요   : 이익잉여금처분계산서, 결손금처리 계산서 출력
 ----------------------------------------------------------------------------
procedure TGC2200S.PrintIncomeLoss(Sender : TObject);
var
   iRtn   : LongInt;
   sKbn : String;
begin

  ShowWait(001);   //자료를 조회하고 있습니다.
  Application.ProcessMessages;

  GC2221R := TGC2221R.Create(Application);
  with GC2221R do
  begin
    if Sender = GITA_3 then   //이익잉여금처분계산서
      begin
        sKbn := '2';
        qrlbl_title.Caption := '이익 잉여금처분계산서';
      end
    else if Sender = GITA_4 then //결손금 처리계산서
      begin
        sKbn := '1';
        qrlbl_title.Caption := '결손금 처리계산서';
      end;
    qrme_term.Lines.Clear;
    qrme_term.Lines.Text := fs_termPL1;
    qrlbl_hospi.Caption  := Copy(combx_hospi.Text,1,50);

    qrlbl_pre.Caption := '제 ' + IntToStr(fi_preGi) + ' 기';
    qrlbl_curr.Caption :='제 ' + IntToStr(fi_curGi) + ' 기';
    iRtn := MakeData(sKbn, med_yr.Text, Trim(Copy(combx_hospi.Text,51,10)));
    HideWait; (*작업처리표시창 Free
    if iRtn <= 0 then MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK], 0)
    else QuickRep1.PreViewModal;
    Free;
    Application.ProcessMessages;
  end;

end;      *)

(*-----------------------------------------------------------------------------------
     함수명 : PrintGitaList;
     개요   : 기타 명세서들을 출력함..
     인수값 : ATitle   : 타이틀을 찍을 레포트콤포넌트 (TQRLabel)
              AHospi   : 사업장명  "
              ACDSet   : ADOQuery
              ARep     : QuickRep
    특기사항 :작업폼은 폼은 틀리나, 동일한 명칭을 쓰는 콤포넌트가 각 폼들에
              모두 존재하므로 콤포넌트를 인수로 받아서 코딩을 줄임..
------------------------------------------------------------------------------------*)

procedure TGC2200S.PrintGitaList(ATerm: TQRMemo;
   AHospi: TQRLabel;
   ACDset: TADOQuery;
   ARep: TQuickRep);
begin
   try
      //자료를 조회하고 있습니다.
      ShowWait(001);
      Application.ProcessMessages;

      ATerm.Lines.Clear;
      ATerm.Lines.Text := fs_termBS2;
      AHospi.Caption := Copy(combx_hospi.Text, 1, 50);

      with ACDset.Parameters do
      begin
         ParamByName('i_hospi').Value := Copy(combx_hospi.Text, 51, 10);
         ParamByName('i_hospi1').Value := Copy(combx_hospi.Text, 51, 10);
         ParamByName('i_pre_yr').Value := fs_preYr;
         ParamByName('i_pre_month').Value := fs_preTMonth;
         ParamByName('i_levl').Value := 3;
         ParamByName('i_fis_yr').Value := med_yr.Text;
         ParamByName('i_fis_month').Value := med_to.Text;
         ParamByName('i_fis_from').Value := med_yr.Text + med_from.Text;
         ParamByName('i_fis_to').Value := med_yr.Text + med_to.Text;
         ParamByName('i_hospi2').Value := Copy(combx_hospi.Text, 51, 10);
      end;

      ACDSet.Open;

      (*작업처리표시창 Free  *)
      if ACDSet.Eof then
         MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
      else
         ARep.PreViewModal;

      Application.ProcessMessages;

   finally
      HideWait;
   end;
end;

procedure TGC2200S.getCURRENT_PROFIT(var Amount: Double; var curAmount: Double; var preAmount: Double);
var
   ADOQuery9: TADOQuery;
   lsHospi: string;
begin

   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10)) + '%';

   ADOQuery9 := TADOQuery.Create(Application);
   with ADOQuery9 do
   begin
      try
         Connection := GCCmnDMS.ADOConnection1;
         LockType := ltBatchOptimistic;
         Close;
         SQL.Clear;
         SQL.Text :=
              ' SELECT SUM(ISNULL(MC_SUM,0) - ISNULL(MD_SUM, 0)) AMOUNT,  '
            + '   SUM(CASE WHEN FIS_MONTH = ''' + Format('%2.2d', [UpDown2.Position]) + ''' THEN ISNULL(MC_SUM,0) - ISNULL(MD_SUM, 0) ELSE 0 END) CURAMOUNT,  '
            + '   SUM(CASE WHEN FIS_MONTH < ''' + Format('%2.2d', [UpDown2.Position]) + ''' THEN ISNULL(MC_SUM,0) - ISNULL(MD_SUM, 0) ELSE 0 END) PREAMOUNT  '
            + '  FROM  GCSSSMNT                                             '
            + ' WHERE FIS_YR    = ''' + Trim(med_yr.text) + ''''
            + '   AND FIS_MONTH <= ''' + Format('%2.2d', [UpDown2.Position]) + ''''
            + '   AND HOSPI     LIKE ''' + lsHospi + ''''
            + '   AND ACCT_CD   = ''' + CURRENT_PROFIT_ACCT + '''                          '
            + '   AND MGTITEM1 IS NULL                               '
            + '   AND MGTITEM2 IS NULL                               '
            + '   AND MGTITEM3 IS NULL                               ';
         Open;
         Amount := FieldByName('AMOUNT').AsFloat;
         curAmount := FieldByName('CURAMOUNT').AsFloat;
         preAmount := FieldByName('PREAMOUNT').AsFloat;
         Close;
         Free;
      except
         Amount := 0;
         curAmount := 0;
         preAmount := 0;
         Close;
         Free;
      end;
   end;
end;

(*-----------------------------------------------------------------------------------
     함수명 : setTB_Query;
     개요   : 합계잔액 시산표 SQL Query설정
     인수값 : ACDSet   : TADOQuery
------------------------------------------------------------------------------------*)

procedure TGC2200S.setTB_Query(ACDSet: TADOQuery);
var
   lsYr, lsFrom, lsTo, lsLevl, lsHospi: string;
begin
   lsYr := med_yr.text;
   lsFrom := med_from.Text;
   lsTo := med_to.Text;
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   with ACDSet do
   begin
      Close;
      SQL.Clear;
      SQL.Text :=
           ' SELECT PRE.ACCT_BLN                      ACCT_BLN, 	                                                                        '
         + CRLF + '        PRE.ACCT_CDNM                            ACCT_CDNM,                                                                   '
         + CRLF + '        PRE.LEVL                                 LEVL,                                                                        '
         + CRLF + '        PRE.CD_YN                                CD_YN,                                                                       '
         + CRLF + '        isnull(CURR.IN_ACCT_YN, PRE.IN_ACCT_YN)  IN_ACCT_YN,                                                                  '
         + CRLF + '        isnull(CURR.PREYR_TOTAMT,0)              PREYR_TOTAMT,                                                                '
         + CRLF + '        isnull(PRE.TOT_AMT  ,0)                  PRE_TOTAMT,                                                                  '
         + CRLF + '        isnull(CURR.CURR_ADD,0)                  CURR_ADD,                                                                    '
         + CRLF + '        isnull(CURR.CURR_DIS,0)                  CURR_DIS,                                                                    '
         + CRLF + '        isnull(CURR.CURR_AMT,0)                  CURR_AMT,                                                                    '
         + CRLF + '        isnull(CURR.CURR_AMT,0) + isnull(PRE.TOT_AMT, 0) CURR_TOTAMT                                                          '
         + CRLF + '  FROM                                                                                                                        '
         + CRLF + '      ( SELECT (case when CC.LEVL=0 then CC.ACCT_BLN ||''9'' else CC.ACCT_BLN end)  ACCT_BLN,                                 ' 
         + CRLF + '                CC.ACCT_CD ACCT_CD,                                                                                           ' 
         + CRLF + '                (case when CC.LEVL =0 then CC.ACCT_NM ||''총계''                                                              ' 
         + CRLF + '                      else CC.ACCT_CD || replicate('' '', 9-len(CC.ACCT_CD)) || CC.ACCT_NM end)  ACCT_CDNM,                   ' 
         + CRLF + '                CC.LEVL   LEVL ,                                                                                              ' 
         + CRLF + '                CC.CD_YN  CD_YN,                                                                                              ' 
         + CRLF + '                MAX(CC.IN_ACCT_YN)  IN_ACCT_YN,                                                                               ' 
         + CRLF + '                (case  CC.CD_YN when ''D'' then SUM(isnull(MD_SUM,0) - isnull(MC_SUM,0))                                      ' 
         + CRLF + '                                when ''C'' then SUM(isnull(MC_SUM,0) - isnull(MD_SUM,0)) end)  TOT_AMT                        ' 
         + CRLF + '          FROM  (SELECT convert(varchar, C1.ACCT_BLN) ACCT_BLN, C1.ACCT_CD, C1.ACCT_NM, C1.LEVL, C1.CD_YN, C1.IN_ACCT_YN      ' 
         + CRLF + '                   FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID),''Y'') <> ''N'') C1                                 ' 
         + CRLF + '                  WHERE C1.TB_YN = ''Y''                                                                                      ' 
         + CRLF + '                    AND C1.LEVL <= ' + lsLevl + ' )   CC ,                                                                    ' 
         + CRLF + '                (SELECT ACCT_CD, MD_SUM, MC_SUM                                                                               ' 
         + CRLF + '                   FROM GCSSSMNT  B                                                                                           ' 
         + CRLF + '                  WHERE FIS_YR      = ''' + lsYr + '''                                                                        ' 
         + CRLF + '                   AND FIS_MONTH   <  ''' + lsFrom + '''                                                                      ' 
         + CRLF + '                   AND HOSPI       LIKE  isnull(rtrim(''' + lsHospi + '''), ''%'')                                            ' 
         + CRLF + '                   AND MGTITEM1 IS NULL                                                                                       ' 
         + CRLF + '                   AND MGTITEM2 IS NULL                                                                                       ' 
         + CRLF + '                   AND MGTITEM3 IS NULL)  BB                                                                                  ' 
         + CRLF + '        WHERE  BB.ACCT_CD =* CC.ACCT_CD                                                                                       ' 
         + CRLF + '        GROUP BY ACCT_BLN, CC.ACCT_CD , CC.ACCT_NM, CC.LEVL, CC.CD_YN  )   PRE,                                               ' 
         + CRLF + '      ( SELECT ACCT_BLN,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN, MAX(IN_ACCT_YN) IN_ACCT_YN,                                        ' 
         + CRLF + '               SUM(PRE_YR)  PREYR_TOTAMT,                                                                                     ' 
         + CRLF + '               SUM(CURR_ADD) CURR_ADD,                                                                                        ' 
         + CRLF + '               SUM(CURR_DIS) CURR_DIS,                                                                                        ' 
         + CRLF + '               SUM(AMT) CURR_AMT                                                                                              ' 
         + CRLF + '         FROM                                                                                                                 ' 
         + CRLF + '             (SELECT  (case when B.LEVL= 0 then B.ACCT_BLN ||''9'' else B.ACCT_BLN end)  ACCT_BLN,                            ' 
         + CRLF + '                      B.ACCT_CD ACCT_CD,                                                                                      ' 
         + CRLF + '                      (case when B.LEVL= 0 then B.ACCT_NM ||''총계''                                                          ' 
         + CRLF + '                            else B.ACCT_CD || replicate('' '', 9-len(B.ACCT_CD)) || B.ACCT_NM end)  ACCT_CDNM,                ' 
         + CRLF + '                       B.LEVL   LEVL,                                                                                         ' 
         + CRLF + '                       B.CD_YN  CD_YN,                                                                                        ' 
         + CRLF + '                       B.IN_ACCT_YN IN_ACCT_YN,                                                                               ' 
         + CRLF + '                     (case when A.FIS_YR=''' + lsYr + ''' then 0                                                              ' 
         + CRLF + '                             else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                            ' 
         + CRLF + '                                                when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,          ' 
         + CRLF + '                       (case when A.FIS_YR = convert(varchar, convert(int, ''' + lsYr + ''')-1) then 0                        ' 
         + CRLF + '                             else (case when B.CD_YN=''D'' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,    ' 
         + CRLF + '                       (case when A.FIS_YR=convert(varchar, convert(int, ''' + lsYr + ''')-1) then 0                          ' 
         + CRLF + '                             else (case when B.CD_YN=''D'' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,    ' 
         + CRLF + '                       (case when A.FIS_YR=convert(varchar, convert(int, ''' + lsYr + ''')-1) then 0                          ' 
         + CRLF + '                             else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                            ' 
         + CRLF + '                                                when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT              ' 
         + CRLF + '               FROM  (SELECT convert(varchar, B1.ACCT_BLN) ACCT_BLN, B1.ACCT_CD, B1.ACCT_NM, B1.LEVL, B1.CD_YN, B1.IN_ACCT_YN ' 
         + CRLF + '                        FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID),''Y'') <> ''N'') B1                            ' 
         + CRLF + '                       WHERE B1.TB_YN = ''Y''                                                                                 ' 
         + CRLF + '                      AND B1.LEVL <= ' + lsLevl + ' ) B,                                                                      ' 
         + CRLF + '                     GCSSSMNT  A                                                                                              ' 
         + CRLF + '              WHERE  A.FIS_YR      BETWEEN convert(varchar, convert(int, ''' + lsYr + ''')-1)  AND ''' + lsYr + '''           ' 
         + CRLF + '                AND  A.FIS_MONTH   BETWEEN ''' + lsFrom + ''' AND  ''' + lsTo + '''                                           ' 
         + CRLF + '                AND  A.HOSPI       LIKE isnull(rtrim(''' + lsHospi + '''), ''%'')                                             ' 
         + CRLF + '                AND  B.ACCT_CD     = A.ACCT_CD                                                                                ' 
         + CRLF + '                AND  A.MGTITEM1    IS NULL                                                                                    ' 
         + CRLF + '                AND  A.MGTITEM2    IS NULL                                                                                    ' 
         + CRLF + '                AND  A.MGTITEM3    IS NULL ) KK                                                                               ' 
         + CRLF + '            GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN  ) CURR                                                        ' 
         + CRLF + '    WHERE CURR.ACCT_CD =*   PRE.ACCT_CD                                                                                       ' 
         + CRLF + ' ORDER BY PRE.ACCT_CD                                                                                                         ';

      SQLWriter(ACDSet);

   end;
end;

function TGC2200S.getPL_Query(AHosPi,             // APreYr,   APreFrom, ApreTo,
   ACurrYr, ACurFrom, ACurTo, ALevl: string): string;
var
   lsQuery: string;
begin
   (*gca_d_02.sql  gca_sel_GCSSSMNT_4*)
   lsQuery := ' SELECT  PRE.ACCT_BLN                      ACCT_BLN,                                                    ' (* 계정구분         *)
   + #13#10'         PRE.ACCT_CD                       ACCT_CD ,                                                    ' (* 계정코드         *)
   + #13#10'         PRE.ACCT_CDNM                     ACCT_CDNM,                                                   ' (* 계정코드명       *)
   + #13#10'         PRE.LEVL                          LEVL,                                                        ' (* 계정 LEVL        *)
   + #13#10'         PRE.CD_YN                         CD_YN,                                                       ' (* 차대구분         *)
   + #13#10'         isnull(CURR.PREYR_AMT,0) + isnull(PRE.PREYR_AMT ,0) PREYR_TOTAMT,                              ' (* 전기당월말누계   *)
   + #13#10'         isnull(CURR.PREYR_AMT,0)          PREYR_AMT,                                                   ' (* 전기당월발생액   *)
   + #13#10'         isnull(PRE.CURYR_AMT ,0)          PRE_TOTAMT,                                                  ' (* 당기전월이월     *)
   + #13#10'         isnull(CURR.CURR_ADD,0)           CURR_ADD,                                                    ' (* 당월증가         *)
   + #13#10'         isnull(CURR.CURR_DIS,0)           CURR_DIS,                                                    ' (* 당월감소         *)
   + #13#10'         isnull(CURR.CURR_AMT,0)           CURR_AMT,                                                    ' (* 당월발생액       *)
   + #13#10'         isnull(CURR.CURR_AMT,0) + isnull(PRE.CURYR_AMT ,0) CURR_TOTAMT                                 ' (* 당기당월말 누계  *)
   + #13#10'  FROM                                                                                                  '
      (*-------------------------------------------------------------------------
계정의 조회시작월 전까지의 누계를 구하는 INLINE VIEW
-------------------------------------------------------------------------*)
//2004-07-02       + '    ( SELECT (case when CC.LEVL=0 then convert(varchar,CC.ACCT_BLN)||''9'' else convert(varchar,CC.ACCT_BLN) end)  ACCT_BLN,                     '
   + #13#10'    ( SELECT convert(varchar,CC.ACCT_BLN)                                     ACCT_BLN,                                                          '
   + #13#10'             CC.ACCT_CD  ACCT_CD,                                                                                                                '
      //2004-07-02       + '             (case when CC.LEVL=0 then CC.ACCT_NM ||''총계'' else CC.ACCT_CD||replicate('' '', 9-len(CC.ACCT_CD))|| CC.ACCT_NM end)  ACCT_CDNM,  '
   + #13#10'             CC.ACCT_CD||replicate('' '', 9-len(CC.ACCT_CD))|| CC.ACCT_NM     ACCT_CDNM,                                                         '
      + #13#10'             CC.LEVL   LEVL ,                                                                                                                    '
      + #13#10'             CC.CD_YN  CD_YN,                                                                                                                    '
      + #13#10'             (case CC.CD_YN when ''D'' then isnull(PREYR_MDSUM,0) - isnull(PREYR_MCSUM,0)                                                        '
      + #13#10'                            when ''C'' then isnull(PREYR_MCSUM,0) - isnull(PREYR_MDSUM,0) end)  PREYR_AMT,                                       '
      + #13#10'             (case CC.CD_YN when ''D'' then isnull(CURYR_MDSUM,0) - isnull(CURYR_MCSUM,0)                                                        '
      + #13#10'                            when ''C'' then isnull(CURYR_MCSUM,0) - isnull(CURYR_MDSUM,0) end)  CURYR_AMT                                        '
///// 2010-03-31
//      + '       FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when FIS_YR =''' + ACurrYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                   '
      + #13#10'       FROM  (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  )  CC ,                                                         '
      + #13#10'             (SELECT ACCT_CD, SUM((case when FIS_YR =''' + ACurrYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                                  '

//////////
      + #13#10'                                             SUM((case when FIS_YR =''' + ACurrYr + ''' then 0 else MC_SUM end)) PREYR_MCSUM ,                   '
      + #13#10'                                             SUM((case when FIS_YR =''' + ACurrYr + ''' then MD_SUM else 0 end)) CURYR_MDSUM ,                   '
      + #13#10'                                             SUM((case when FIS_YR =''' + ACurrYr + ''' then MC_SUM else 0 end)) CURYR_MCSUM                     '
      + #13#10'                               FROM GCSSSMNT  B                                                                                                  '
      + #13#10'                              WHERE FIS_YR      IN ( ''' + ACurrYr + ''', convert(varchar,convert(int,''' + ACurrYr + ''') -1) )                 '
      + #13#10'                                AND FIS_MONTH   <  ''' + ACurFrom + '''                                                                          '
      + #13#10'                                AND HOSPI  LIKE isnull(rtrim(''' + AHosPi + ''') ,''%'')                                                         '
      + #13#10'                                AND MGTITEM1 IS NULL                                                                                             '
      + #13#10'                                AND MGTITEM2 IS NULL                                                                                             '
      + #13#10'                                AND MGTITEM3 IS NULL                                                                                             '
      + #13#10'                           GROUP BY ACCT_CD    )  BB                                                                                             '
      + #13#10'      WHERE  BB.ACCT_CD =* CC.ACCT_CD                                                                                                            '
      //2004-07-02       + '        AND  CC.LEVL BETWEEN 1 AND ' + ALevl
      + #13#10'        AND  CC.LEVL <= ' + ALevl
      + #13#10'        AND  PL_YN   = ''Y'' )   PRE,                                                                                                            '
      (*------------------------------------------------------------------------
계정의 당해년도와 전년도 조회기간(FROM-TO)발생내역을 구하는 INLINE VIEW
------------------------------------------------------------------------*)
      + #13#10'    ( SELECT ACCT_CD, ACCT_CD || '' '' || ACCT_NM  ACCT_NM, LEVL, CD_YN,                                                                         '
      + #13#10'             SUM(PRE_YR)   PREYR_AMT,                                                                                                            '
      + #13#10'             SUM(CURR_ADD) CURR_ADD,                                                                                                             '
      + #13#10'             SUM(CURR_DIS) CURR_DIS,                                                                                                             '
      + #13#10'             SUM(AMT)      CURR_AMT                                                                                                              '
      + #13#10'       FROM                                                                                                                                      '
      + #13#10'            (SELECT B.ACCT_CD    ACCT_CD,                                                                                                        '
      + #13#10'                    B.ACCT_NM    ACCT_NM,                                                                                                        '
      + #13#10'                    B.LEVL   LEVL,                                                                                                               '
      + #13#10'                    B.CD_YN  CD_YN,                                                                                                              '
      + #13#10'                    (case when  A.FIS_YR = ''' + ACurrYr + ''' then 0                                                                            '
      + #13#10'                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                                                  '
      + #13#10'                                             when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,                                '
      + #13#10'                                                                                                                                                 '
      + #13#10'                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + ACurrYr + ''')-1) then 0                                             '
      + #13#10'                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,                          '
      + #13#10'                                                                                                                                                 '
      + #13#10'                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + ACurrYr + ''')-1) then 0                                             '
      + #13#10'                          else (case B.CD_YN when ''D'' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,                          '
      + #13#10'                                                                                                                                                 '
      + #13#10'                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + ACurrYr + ''')-1) then 0                                             '
      + #13#10'                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                                                  '
      + #13#10'                                             when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT                                    '
///// 2010-03-31
//      + '              FROM GCCACCTT B, GCSSSMNT  A                                                                                                       '
      + #13#10'              FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B,                                                      '
      + #13#10'                   GCSSSMNT  A                                                                                                                  '
/////////////
      + #13#10'             WHERE A.FIS_YR      BETWEEN convert(varchar,convert(int,''' + ACurrYr + ''')-1)  AND ''' + ACurrYr + '''                            '
      + #13#10'               AND A.FIS_MONTH   BETWEEN ''' + ACurFrom + ''' AND  ''' + ACurTo + '''                                                             '
      + #13#10'               AND A.HOSPI LIKE  isnull(rtrim(''' + AHosPi + ''') ,''%'')                                                                        '
      //2004-07-02       + '               AND B.LEVL  BETWEEN 1 AND  ' + ALevl
      + #13#10'               AND B.LEVL  <=  ' + ALevl
      + #13#10'               AND PL_YN = ''Y''                                                                                                                 '
      + #13#10'               AND B.ACCT_CD       = A.ACCT_CD                                                                                                   '
      + #13#10'               AND A.MGTITEM1     IS NULL                                                                                                        '
      + #13#10'               AND A.MGTITEM2     IS NULL                                                                                                        '
      + #13#10'               AND A.MGTITEM3     IS NULL                        )  KK                                                                           '
      + #13#10'          GROUP BY ACCT_CD, ACCT_NM, LEVL, CD_YN  ) CURR                                                                                         '
      + #13#10'  WHERE CURR.ACCT_CD  =* PRE.ACCT_CD                                                                                                             '
      + #13#10' ORDER BY  ACCT_CDNM                                                                                                                             ';

   Result := lsQuery;
end;

procedure TGC2200S.bbt_printClick(Sender: TObject);
begin
     ListTermSetting;                               //출력기간의 설정(레포트 타이틀에 표시될내용)
     Application.ProcessMessages;

     //pupMnu_Prn.Popup(GC2200S.Left + bbt_Print.Left + 10, GC2200S.Top + bbt_Print.Top + 70);

     case fi_Report of
          1: begin
                  case rg_bs.ItemIndex of
                       0: BS_1.Click;
                       1: BS_2.Click;
                       2: BS_3.Click;
                       3: BS_4.Click;
                       4: BS_5.Click;
                  end;
             end;

          2: begin
                  case rg_pl.ItemIndex of
                       0: PL_1.Click;
                       1: PL_2.Click;
                       2: PL_3.Click;
                       3: PL_4.Click;
                       4: PL_5.Click;
                  end;
             end;

          3: begin
                  case rg_etc.ItemIndex of
                       0: GITA_1.Click;
                       1: GITA_2.Click;
                       2: GITA_3.Click;
                  end;
             end;

          4: begin
                  case rg_attach.ItemIndex of
                       0: LIST_1.Click;
                       1: LIST_2.Click;
                       2: LIST_3.Click;
                       3: LIST_4.Click;
                       4: LIST_5.Click;
                  end;
             end;
     end;
end;

procedure TGC2200S.FormShow(Sender: TObject);
var
   sCodeNm: string;
begin
   //사업장 구분 콤보박스 정보 설정
   combx_hospi.Items.Clear;
   combx_hospi.Items.Append('연결');
   with GCCmnDMS do
   begin
      if not CDSet18.Active then
         CDSet18.Open;

      CDSet18.DisableControls;
      CDSet18.First;
      while not (CDSet18.Eof) do                  //사업장 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
            + CDSet18.FieldByName('CCD').Value;
         combx_hospi.Items.Append(sCodeNm);
         CDSet18.Next;
      end;
      CDSet18.EnableControls;
   end;

   combx_hospi.ItemIndex := 0;                    //사업장 기본 -연결(전체)
   combx_levl.ItemIndex := 0;                     //계정과목 출력범위-목
   combx_kbn1.ItemIndex := 0;                     //기간구분 기본-월
   combx_kbn1Change(Sender);                      //기간월로 설정시 작업..
   med_yr.Text := Copy(Copy(GetSysDate, 1, 10), 1, 4);
   med_from.Text := Copy(Copy(GetSysDate, 1, 10), 6, 2);
   med_to.Text := med_from.Text;
   (*결산자료생성만 버튼 활성화
   bbt_batch.Enabled := True;
   bbt_print.Enabled := False;  *)

end;

procedure TGC2200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC2200S := nil;
end;

procedure TGC2200S.combx_kbn1Change(Sender: TObject);
begin
   med_to.Visible := True;
   UpDown2.Visible := True;
   lbl_cap.Visible := True;

   case combx_kbn1.ItemIndex of
      0:
         begin                                    //월
            combx_kbn2.Visible := False;
            pn_fromto.Enabled := True;
            med_from.SetFocus;
            med_to.Visible := False;
            UpDown2.Visible := False;
            lbl_cap.Visible := False;

         end;
      1:
         begin                                    //분기
            combx_kbn2.Items.Clear;
            combx_kbn2.Items.Append('1분기');
            combx_kbn2.Items.Append('2분기');
            combx_kbn2.Items.Append('3분기');
            combx_kbn2.Items.Append('4분기');
            combx_kbn2.Visible := True;
            pn_fromto.Enabled := False;
            combx_kbn2.ItemIndex := 0;
            combx_kbn2Change(Sender);
         end;
      2:
         begin                                    //반기
            combx_kbn2.Items.Clear;
            combx_kbn2.Items.Append('전기');
            combx_kbn2.Items.Append('후기');
            combx_kbn2.Visible := True;
            pn_fromto.Enabled := False;
            combx_kbn2.ItemIndex := 0;
            combx_kbn2Change(Sender);
         end;
      3:
         begin                                    //년
            med_from.Text := '01';
            med_to.Text := '12';
            pn_fromto.Enabled := False;
            combx_kbn2.Visible := False;
         end;
   end;
end;

procedure TGC2200S.combx_kbn2Change(Sender: TObject);
begin
   (*분기/반기에서 현재 선택된 기간구분에 따라 대상기간을 설정함..*)
   case combx_kbn2.ItemIndex of
      0:
         begin
            med_from.Text := '01';
            if combx_kbn1.ItemIndex = 1 then      // 분기중 1분기선택시
               med_to.Text := '03'
            else
               if combx_kbn1.ItemIndex = 2 then   // 반기중 전기선택시
               med_to.Text := '06';
         end;
      1:
         begin
            if combx_kbn1.ItemIndex = 1 then      // 분기중 2분기선택시
            begin
               med_from.Text := '04';
               med_to.Text := '06';
            end
            else
               if combx_kbn1.ItemIndex = 2 then   // 반기중 후기선택시
            begin
               med_from.Text := '06';
               med_to.Text := '12';
            end;
         end;
      2:
         begin                                    //분기중 3분기 선택시
            med_from.Text := '07';
            med_to.Text := '09';
         end;
      3:
         begin                                    //분기중 4분기 선택시
            med_from.Text := '10';
            med_to.Text := '12';
         end;
   end;
end;

procedure TGC2200S.med_yrChange(Sender: TObject);
begin
   { if Length(Trim(med_yr.Text)) = 4 then
     begin
       med_from.Text := med_yr.Text + Copy(med_from.Text, 5,2);
       med_to.Text   := med_yr.Text + Copy(med_to.Text, 5,2);
     end;  }
end;

procedure TGC2200S.UpDown3Click(Sender: TObject; Button: TUDBtnType);
//var
//  iNext: Integer;
begin
   {  if Button = btNext then  iNext := StrToInt(med_yr.Text)+ 1
     else if Button = btPrev then iNext := StrToInt(med_yr.Text) - 1;

     med_yr.Text := IntToStr(iNext);  }
end;

procedure TGC2200S.UpDown1Click(Sender: TObject; Button: TUDBtnType);
//var
//  iNext: Integer;
begin
   {  if Button = btNext then
       begin
         iNext := StrToInt(med_from.Text)+1;
         if iNext > 12 then iNext := 1;
       end
     else if Button = btPrev then
       begin
         iNext := StrToInt(med_from.Text) - 1;
         if iNext < 1 then iNext := 12;
       end;                                       }
   med_from.Text := strPad(med_from.Text, 2, '0', 'L');
end;

procedure TGC2200S.BS_2Click(Sender: TObject);
var
   iRtn: LongInt;
begin
   ShowWait(001);                                 //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   try
      GC2202R := TGC2202R.Create(Application);
      with GC2202R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termBS1;
         qrlbl_title.Caption := '재무상태표';
         qrlbl_hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));
         qrlbl_pre1.Caption := '제' + IntToStr(fi_preGi) + '기';
         qrlbl_curr1.Caption := '제' + IntToStr(fi_curGi) + '기';
         qrlbl_pre2.Caption := '제' + IntToStr(fi_preGi) + '기';
         qrlbl_curr2.Caption := '제' + IntToStr(fi_curGi) + '기';

         iRtn := MakeData('BS',
            med_YR.Text,
            med_To.Text,
            IntToStr(combx_levl.ItemIndex + 3),
            Copy(combx_hospi.Text, 51, 10));

         HideWait;

         if iRtn <= 0 then
            Exit;
         QuickRep1.Preview;
      end;

   finally
      GC2202R.Free;
      GC2202R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC2200S.BS_1Click(Sender: TObject);
var
   iRtn: LongInt;
begin
     try
        ShowWait(001);
        Application.ProcessMessages;

        GC2201R := TGC2201R.Create(Application);
        iRtn := GC2201R.MakeData('BS',
                                 med_YR.Text,
                                 med_To.Text,
                                 IntToStr(combx_levl.ItemIndex + 3),
                                 Copy(combx_hospi.Text, 51, 10));
        HideWait;

        if iRtn <= 0 then
           Exit;

        GC2201R.qrme_term.Lines.Clear;
        GC2201R.qrme_term.Lines.Text := fs_termBS1;
        GC2201R.qrlbl_title.Caption := '재무상태표';
        GC2201R.qrlbl_hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));
        GC2201R.qrlbl_pre.Caption := '제' + IntToStr(fi_preGi) + '기';
        GC2201R.qrlbl_curr.Caption := '제' + IntToStr(fi_curGi) + '기';
        GC2201R.QuickRep1.Preview;
     finally
            GC2201R.Free;
            GC2201R := nil;
            Application.ProcessMessages;
     end;
end;

procedure TGC2200S.PL_1Click(Sender: TObject);
var
   iRtn: LongInt;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      GC2201R := TGC2201R.Create(Application);

      iRtn := GC2201R.MakeData('PL',
         med_YR.Text,
         med_To.Text,
         IntToStr(combx_levl.ItemIndex + 3),
         Copy(combx_hospi.Text, 51, 10));

      HideWait;
      if iRtn <= 0 then
         Exit;
      GC2201R.qrme_term.Lines.Clear;
      GC2201R.qrme_term.Lines.Text := fs_termPL1;
      GC2201R.qrlbl_title.Caption := '손익계산서';
      GC2201R.qrlbl_hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));
      GC2201R.qrlbl_pre.Caption := '제' + IntToStr(fi_preGi) + '기';
      GC2201R.qrlbl_curr.Caption := '제' + IntToStr(fi_curGi) + '기';
      GC2201R.QuickRep1.Preview;

   finally
      GC2201R.Free;
      GC2201R := nil;
      Application.ProcessMessages;
   end;

end;

procedure TGC2200S.BS_3Click(Sender: TObject);
begin
   //대차대조표 - 전월 당월누계
   GC2203R := TGC2203R.Create(Application);
   with GC2203R do
   begin
      PrintByReportForm(qrlbl_title, nil, qrme_term, qrlbl_hospi,
         CDSet1, QuickRep1,
         fs_termBS2, False);                      //당해년도만 표시, 출력구분에 따른 표시 없음
      //CDSet1.Close;
      Free;
      Application.ProcessMessages;
   end;
   GC2203R := nil;

end;

procedure TGC2200S.PL_3Click(Sender: TObject);
var
   iRtn: LongInt;
   lsQuery: string;
begin
   //손익계산서 - 당월 당월누계
   GC2209R := TGC2209R.Create(Application);
   with GC2209R do
   begin
      ShowWait(001);                              //자료를 조회하고 있습니다.
      Application.ProcessMessages;

      qrme_term.Lines.Clear;
      qrme_term.Lines.Text := fs_termPL2;         //전년대비
      qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);
      lsQuery := getPL_Query(Copy(combx_hospi.Text, 51, 10),
         med_yr.Text,
         med_from.Text,
         med_to.Text,
         IntToStr(combx_levl.ItemIndex + 3));

      //GC2209에 선언된 사용자 함수
      LogWrite(TraceValue, 'TGC2200S', 'ㅠㅠ' + CRLF + lsQuery);
      iRtn := MakeData(lsQuery);

      HideWait;                                   (*작업처리표시창 Free*)
      if iRtn > 0 then
         QuickRep1.PreViewModal
      else
         MessageDlg('출력할 자료가 없습니다.' + IntToStr(iRtn),
            mtWarning, [mbOk], 0);

      Free;
      Application.ProcessMessages;
   end;
   GC2209R := nil;
end;

procedure TGC2200S.BS_4Click(Sender: TObject);
begin
   //대차대조표 - 당월증감 및 당월누계
   GC2204R := TGC2204R.Create(Application);
   with GC2204R do
   begin
      PrintByReportForm(qrlbl_title, nil, qrme_term, qrlbl_hospi,
         CDSet1, QuickRep1,
         fs_termBS2, False);                      //당해년도만 표시, 출력구분에 따른 표시 없음
      //CDSet1.Close;
      Free;
   end;
   Application.ProcessMessages;
   GC2204R := nil;

end;

procedure TGC2200S.PL_4Click(Sender: TObject);
var
   iRtn: LongInt;
   lsQuery: string;
begin
   //손익계산서 - 당월증감 및 당월 누계
   GC2210R := TGC2210R.Create(Application);
   with GC2210R do
   begin
      ShowWait(001);                              //자료를 조회하고 있습니다.
      Application.ProcessMessages;

      qrme_term.Lines.Clear;
      qrme_term.Lines.Text := fs_termPL2;         //전년대비
      qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

      lsQuery := getPL_Query(Copy(combx_hospi.Text, 51, 10),
         med_yr.Text,
         med_from.Text,
         med_to.Text,
         IntToStr(combx_levl.ItemIndex + 3));
      //GC2201B의 사용자정의함수
      iRtn := MakeData(lsQuery);

      HideWait;                                   (*작업처리표시창 Free*)
      if iRtn > 0 then
         QuickRep1.PreViewModal
      else
         MessageDlg('출력할 자료가 없습니다.' + IntToStr(iRtn),
            mtWarning, [mbOk], 0);
      Free;
      QuickREp1.Free;
      GC2210R := nil;
      Application.ProcessMessages;
   end;

end;

procedure TGC2200S.BS_5Click(Sender: TObject);
begin

   //대차대조표 - 전기 및 전년동기 대비
   GC2205R := TGC2205R.Create(Application);
   with GC2205R do
   begin
      PrintByReportForm(qrlbl_title, nil, qrme_term, qrlbl_hospi,
         CDSet1, QuickRep1,
         fs_termBS2, False);                      //당해년도만 표시, 출력구분에 따른 표시 없음
      //CDSet1.Close;
      Free;
      Application.ProcessMessages;
   end;
   GC2205R := nil;

end;

procedure TGC2200S.PL_5Click(Sender: TObject);
var
   iRtn: LongInt;
   lsQuery: string;
begin
   ShowWait(001);                                 //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   //손익계산서 - 전기 및 전년동기 대비
   GC2211R := TGC2211R.Create(Application);
   with GC2211R do
   begin
      qrme_term.Lines.Clear;
      qrme_term.Lines.Text := fs_termPL2;         //전년대비
      qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

      lsQuery := getPL_Query(Copy(combx_hospi.Text, 51, 10),
         med_yr.Text,
         med_from.Text,
         med_to.Text,
         IntToStr(combx_levl.ItemIndex + 3));
      //GC2211B의 사용자정의함수
      iRtn := MakeData(lsQuery);

      HideWait;                                   (*작업처리표시창 Free*)
      if iRtn > 0 then
         QuickRep1.PreViewModal
      else
         MessageDlg('출력할 자료가 없습니다.' + IntToStr(iRtn),
            mtWarning, [mbOk], 0);

      Free;
      Application.ProcessMessages;
   end;
   GC2211R := nil;

end;

procedure TGC2200S.GITA_1Click(Sender: TObject);
begin
   //합계잔액시산표 - 당월합계
   try
      GC2224R := TGC2224R.Create(Application);
      ShowWait(001);                              //자료를 조회하고 있습니다.
      Application.ProcessMessages;

      GC2224R.qrme_Term.Lines.Clear;
      GC2224R.qrme_Term.Lines.Text := fs_termBS2;
      GC2224R.qrlbl_Hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));

      GC2224R.CDSet1.Close;
      //합계잔액 시산표 SQL Query설정
      setTB_Query(GC2224R.CDSet1);

      getCURRENT_PROFIT(GC2224R.f_profit, GC2224R.fcurr_profit, GC2224R.fpre_profit, );


      GC2224R.CDSet1.Open;
      HideWait;

      if GC2224R.CDSet1.Eof then
         MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
      else
         GC2224R.QuickRep1.PreViewModal;

   finally
      GC2224R.Free;
      GC2224R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC2200S.GITA_2Click(Sender: TObject);
begin
   //합계잔액시산표 - 당월누계
   try
      GC2225R := TGC2225R.Create(Application);
      ShowWait(001);                              //자료를 조회하고 있습니다.
      Application.ProcessMessages;

      GC2225R.qrme_Term.Lines.Clear;
      GC2225R.qrme_Term.Lines.Text := fs_termBS2;
      GC2225R.qrlbl_Hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));

      GC2225R.CDSet1.Close;
      //합계잔액 시산표 SQL Query설정
      setTB_Query(GC2225R.CDSet1);

      getCURRENT_PROFIT(GC2225R.f_profit, GC2225R.fcurr_profit, GC2225R.fpre_profit, );


      GC2225R.CDSet1.Open;
      HideWait;

      if GC2225R.CDSet1.Eof then
         MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
      else
         GC2225R.QuickRep1.PreViewModal;

   finally
      GC2225R.Free;
      GC2225R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC2200S.LIST_1Click(Sender: TObject);
var
   lsFisFrom, lsFisTo, lsLevl, lsHospi: string;
begin
   lsFisFrom := med_yr.Text + med_from.Text + '01';
   lsFisTo := med_yr.Text + med_to.Text + '31';
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   // 재고자산명세서
   try
      Screen.Cursor := crHourGlass;
      GC2412R := TGC2412R.Create(Application);

      with GC2412R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termBS2;
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.LEVL, replicate('' '',(A.LEVL-3)*3)+A.ACCT_CD+'' ''+A.ACCT_NM ACCT_CDNM,'
               + '        ISNULL(D.PRE_AMT,0)                                  PRE_AMT,                     '
               + '        ISNULL(A.MD_SUM,0)                                   MD_SUM,                      '
               + '        ISNULL(A.MC_SUM,0)                                   MC_SUM,                      '
               + '        ISNULL(C.DIS_AMT,0)                                  DIS_AMT,                     '
               + '        ISNULL(D.PRE_AMT,0)+ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM,0) CURR_AMT                '
               + '   FROM ( SELECT B.ACCT_CD ACCT_CD, B.ACCT_NM ACCT_NM, B.LEVL LEVL,                       '
               + '                 SUM(ISNULL(A.MD_SUM,0)) MD_SUM, SUM(ISNULL(A.MC_SUM,0)) MC_SUM           '
// 2010-03-31
//               + '            FROM GCSSSMNT A, GCCACCTT B                                                   '
               + '            FROM GCSSSMNT A,                                                              '
               + '                 (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B   '
///////////////

               + '           WHERE B.ACCT_CD  > ''11300''                                                     '
               + '             AND B.ACCT_CD  < ''11400''                                                     '
               + '             AND A.ACCT_CD =* B.ACCT_CD                                                     '
               + '             AND B.LEVL   <= ' + lsLeVl
               + '             AND A.MGTITEM1 IS NULL                                                         '
               + '             AND A.MGTITEM2 IS NULL                                                         '
               + '             AND A.MGTITEM3 IS NULL                                                         '
               + '             AND A.FIS_YR     = ''' + med_yr.Text + '''                                     '
               + '             AND A.FIS_MONTH  = ''' + med_to.Text + '''                                     '
               + '             AND A.HOSPI LIKE rtrim(''' + Trim(Copy(combx_hospi.Text, 51, 10)) + ''')+''%'' '
               + '           GROUP BY B.ACCT_CD, B.ACCT_NM, B.LEVL                                  '
               + '       ) A,                                                                       '
               + '       (                                                                          '
               + '          SELECT ACCT_CD,                                                         '
               + '                 ISNULL(SUM(D_MONY), 0)  DIS_AMT                                  '
               + '            FROM GCSLIPFT                                                         '
               + '           WHERE FIS_DTE BETWEEN ''' + lsFisFrom + ''' AND  ''' + lsFisTo + '''      '
               + '             AND ACCT_CD  > ''11300''                                             '
               + '             AND ACCT_CD  < ''11400''                                             '
               + '             AND DET_REQ_NO LIKE ''D%''                                           '
               + '             AND HOSPI      LIKE rtrim(''' + lsHospi + ''') + ''%''               '
               + '             AND D_MONY IS NULL                                                   '
               + '             AND C_MONY     > 0                                                   '
               + '           GROUP BY ACCT_CD                                                       '
               + '       ) C,                                                                       '
               + '       (                                                                          '
               + '          SELECT ACCT_CD,                                                         '
               + '                 SUM(ISNULL(MD_SUM,0) - ISNULL(MC_SUM,0))  PRE_AMT                '
               + '            FROM GCSSSMNT                                                         '
               + '           WHERE FIS_YR    <= ''' + fs_preYr + '''                            '
               + '             AND FIS_MONTH <= ''' + fs_preTMonth + '''                            '
               + '             AND HOSPI    LIKE rtrim(''' + lsHospi + ''') + ''%''                 '
               + '             AND ACCT_CD  > ''11300''                                             '
               + '             AND ACCT_CD  < ''11400''                                             '
               + '             AND MGTITEM1 IS NULL                                                 '
               + '             AND MGTITEM2 IS NULL                                                 '
               + '             AND MGTITEM3 IS NULL                                                 '
               + '           GROUP BY ACCT_CD                                                       '
               + '       )  D                                                                       '
               + '  WHERE A.ACCT_CD  *= C.ACCT_CD                                                   '
               + '    AND A.ACCT_CD  *= D.ACCT_CD                                                   ';
            Open;
         end;

         (*작업처리표시창 Free  *)
         if CDSet1.Eof then
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
         else
            QuickRep1.PreViewModal;

         Application.ProcessMessages;
      end;

   finally
      SCreen.Cursor := crDefault;
      GC2412R.Free;
      GC2412R := nil;
   end;
end;

procedure TGC2200S.LIST_2Click(Sender: TObject);
var
   lsFisFrom, lsFisTo, lsLevl, lsHospi: string;
begin
   lsFisFrom := med_yr.Text + med_from.Text;
   lsFisTo := med_yr.Text + med_to.Text;
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   // 유형자산명세서
   try
      SCreen.Cursor := crHourGlass;
      GC2413R := TGC2413R.Create(Application);

      with GC2413R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termBS2;
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.LEVL, replicate('' '',(A.LEVL-3)*3)+A.ACCT_CD+'' ''+A.ACCT_NM ACCT_CDNM,'
               + '        ISNULL(D.PRE_AMT,0)                                   PRE_AMT,                    '
               + '        ISNULL(A.MD_SUM,0)                                    MD_SUM,                     '
               + '        ISNULL(A.MC_SUM,0)                                    MC_SUM,                     '
               + '        ISNULL(C.DIS_AMT,0)                                   DIS_AMT,                    '
               + '        ISNULL(D.PRE_AMT,0)+ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM,0)  CURR_AMT               '
               + '   FROM ( SELECT B.ACCT_CD ACCT_CD, B.ACCT_NM ACCT_NM, B.LEVL LEVL,                       '
               + '                 SUM(ISNULL(A.MD_SUM,0)) MD_SUM, SUM(ISNULL(A.MC_SUM,0)) MC_SUM           '
// 2010-03-31
//               + '            FROM GCSSSMNT A, GCCACCTT B                                                   '
               + '            FROM GCSSSMNT A,                                                              '
               + '                 (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B  '
//////
               + '           WHERE B.ACCT_CD  > ''12300''                                                   '
               + '             AND B.ACCT_CD  < ''12500''                                                   '
               + '             AND A.ACCT_CD =* B.ACCT_CD                                                   '
               + '             AND B.LEVL   <= ' + lsLeVl
               + '             AND A.MGTITEM1 IS NULL                                                       '
               + '             AND A.MGTITEM2 IS NULL                                                       '
               + '             AND A.MGTITEM3 IS NULL                                                       '
               + '             AND A.FIS_YR     = ''' + med_yr.Text + '''                                   '
               + '             AND A.FIS_MONTH  = ''' + med_to.Text + '''                                   '
               + '             AND A.HOSPI LIKE rtrim(''' + Trim(Copy(combx_hospi.Text, 51, 10)) + ''')+''%'' '
               + '           GROUP BY B.ACCT_CD, B.ACCT_NM, B.LEVL                                          '
               + '       ) A,                                                                               '
               + '       (  SELECT B.C_ACCT_CD                 ACCT_CD,                                     '
               + '                 SUM(ISNULL(A.MC_SUM,0)-ISNULL(A.MD_SUM,0)) DIS_AMT                       '
// 2010-03-31
//               + '            FROM GCSSSMNT A, GCCACCTT B                                                   '
               + '            FROM GCSSSMNT A,                                                              '
               + '                 (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B                                           '
/////
               + '           WHERE A.ACCT_CD = B.ACCT_CD                                                    '
               + '             AND A.FIS_YR    <= ''' + fs_preYr + '''                                      '
               + '             AND A.FIS_MONTH <= ''' + med_to.Text + '''                                   '
               + '             AND A.MGTITEM1 IS NULL                                                       '
               + '             AND A.MGTITEM2 IS NULL                                                       '
               + '             AND A.MGTITEM3 IS NULL                                                       '
               + '             AND A.HOSPI LIKE rtrim(''' + Trim(Copy(combx_hospi.Text, 51, 10)) + ''')+''%'' '
               + '             AND B.C_ACCT_CD  > ''12300''                                         '
               + '             AND B.C_ACCT_CD  < ''12500''                                         '
               + '           GROUP BY B.C_ACCT_CD                                                   '
               + '       ) C,                                                                       '
               + '       (                                                                          '
               + '          SELECT ACCT_CD,                                                         '
               + '                 SUM(ISNULL(MD_SUM,0) - ISNULL(MC_SUM,0))  PRE_AMT                '
               + '            FROM GCSSSMNT                                                         '
               + '           WHERE FIS_YR    <= ''' + fs_preYr + '''                            '
               + '             AND FIS_MONTH <= ''' + fs_preTMonth + '''                            '
               + '             AND HOSPI    LIKE rtrim(''' + lsHospi + ''') + ''%''                 '
               + '             AND ACCT_CD  > ''12300''                                             '
               + '             AND ACCT_CD  < ''12500''                                             '
               + '             AND MGTITEM1 IS NULL                                                 '
               + '             AND MGTITEM2 IS NULL                                                 '
               + '             AND MGTITEM3 IS NULL                                                 '
               + '           GROUP BY ACCT_CD                                                       '
               + '       )  D                                                                       '
               + '  WHERE A.ACCT_CD  *= C.ACCT_CD                                                   '
               + '    AND A.ACCT_CD  *= D.ACCT_CD                                                   ';
            Open;
         end;

         (*작업처리표시창 Free  *)
         if CDSet1.Eof then
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
         else
            QuickRep1.PreViewModal;

         Application.ProcessMessages;
      end;

   finally
      SCreen.Cursor := crDefault;
      GC2413R.Free;
      GC2413R := nil;
   end;
end;

procedure TGC2200S.LIST_4Click(Sender: TObject);
var
   lsFisFrom, lsFisTo, lsLevl, lsHospi: string;
begin
   lsFisFrom := med_yr.Text + med_from.Text;
   lsFisTo := med_yr.Text + med_to.Text;
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   // 충당금 명세서
   try
      SCreen.Cursor := crHourGlass;
      GC2416R := TGC2416R.Create(Application);

      with GC2416R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termBS2;
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.LEVL, replicate('' '', (A.LEVL-2)*3) + A.ACCT_CD + '' '' + A.ACCT_NM  ACCT_NM, '
               + '        ISNULL(D.PRE_AMT,0)                                PRE_AMT,        '
               + '        ISNULL(A.MD_SUM,0)                                 MD_SUM,         '
               + '        ISNULL(A.MC_SUM,0)                                 MC_SUM,         '
               + '        ISNULL(D.PRE_AMT,0)-ISNULL(A.MD_SUM,0)+ISNULL(A.MC_SUM,0) CURR_AMT '
               + '   FROM (                                                                  '
               + '          SELECT B.LEVL,                                                   '
               + '                 B.ACCT_CD,                                                '
               + '                 B.ACCT_NM,                                                '
               + '                 SUM(ISNULL(A.MD_SUM,0)) MD_SUM,                           '
               + '                 SUM(ISNULL(A.MC_SUM,0)) MC_SUM                            '
/// 2010-03-31
//               + '            FROM GCSSSMNT A, GCCACCTT B                                    '
               + '            FROM GCSSSMNT A,                                               '
               + '                 (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B    '
///////

               + '           WHERE B.LEVL      <= ' + lsLeVl
               + '             AND A.ACCT_CD    =* B.ACCT_CD                                 '
               + '             AND A.FIS_YR     = ''' + med_yr.Text + '''                    '
               + '             AND A.FIS_MONTH  = ''' + med_to.Text + '''                    '
               + '             AND A.HOSPI LIKE rtrim(''' + lsHospi + ''') + ''%''               '
               + '             AND B.ACCT_CD IN (''22200'',  ' (* 단기부채성충당금   *)
            + '                               ''22210'',  ' (* 상여금충당금       *)
            + '                               ''22220'',  ' (* 연월차수당충당금   *)
            + '                               ''22290'',  ' (* 기타충당금         *)
            + '                               ''22300'',  ' (* 대손충당금         *)
            + '                               ''22310'',  ' (* 매출채권대손충당금 *)
            + '                               ''22320'',  ' (* 단기채권대손충당금 *)
            + '                               ''22330'',  ' (* 장기채권대손충당금 *)
            + '                               ''23800'',  ' (* 퇴직급여충당금     *)
            + '                               ''23810'' ) ' (* 장기채권대손충당금환입 *)
            + '             AND A.MGTITEM1 IS NULL                                        '
               + '             AND A.MGTITEM2 IS NULL                                        '
               + '             AND A.MGTITEM3 IS NULL                                        '
               + '           GROUP BY B.ACCT_CD, B.ACCT_NM, B.LEVL                           '
               + '       )  A,                                                               '
               (* 충당금별로 당기이전잔액을 구하는 INLINE VIEW(월별요약테이블) *)
            + '       (                                                                   '
               + '         SELECT ACCT_CD,                                                   '
               + '                SUM(ISNULL(MC_SUM,0)-ISNULL(MD_SUM,0)) PRE_AMT             '
               + '             FROM GCSSSMNT                                                 '
               + '             WHERE FIS_YR    <= ''' + fs_preYr + '''                   '
               + '               AND FIS_MONTH <= ''' + fs_preTMonth + '''                   '
               + '               AND HOSPI LIKE rtrim(''' + lsHospi + ''') + ''%''               '
               + '               AND ACCT_CD IN (''22200'',  ' (* 단기부채성충당금   *)
            + '                               ''22210'',  ' (* 상여금충당금       *)
            + '                               ''22220'',  ' (* 연월차수당충당금   *)
            + '                               ''22290'',  ' (* 기타충당금         *)
            + '                               ''22300'',  ' (* 대손충당금         *)
            + '                               ''22310'',  ' (* 매출채권대손충당금 *)
            + '                               ''22320'',  ' (* 단기채권대손충당금 *)
            + '                               ''22330'',  ' (* 장기채권대손충당금 *)
            + '                               ''23800'',  ' (* 퇴직급여충당금     *)
            + '                               ''23810'' ) ' (* 퇴직급여충당금     *)
            + '               AND MGTITEM1 IS NULL                                        '
               + '               AND MGTITEM2 IS NULL                                        '
               + '               AND MGTITEM3 IS NULL                                        '
               + '             GROUP BY ACCT_CD                                              '
               + '       )  D                                                                '
               + '  WHERE A.ACCT_CD *= D.ACCT_CD                                             ';
            Open;
         end;

         (*작업처리표시창 Free  *)
         if CDSet1.Eof then
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
         else
            QuickRep1.PreViewModal;

         Application.ProcessMessages;
      end;

   finally
      SCreen.Cursor := crDefault;
      GC2416R.Free;
      GC2416R := nil;
   end;
end;

procedure TGC2200S.LIST_5Click(Sender: TObject);
var
   lsFisFrom, lsFisTo, lsLevl, lsHospi: string;
begin
   lsFisFrom := med_yr.Text + med_from.Text;
   lsFisTo := med_yr.Text + med_to.Text;
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   // 장기차입금 명세서
   try
      GC2417R := TGC2417R.Create(Application);
      SCreen.Cursor := crHourGlass;

      with GC2417R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termBS2;
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT A.LEVL, replicate('' '', (A.LEVL-2)*3) + A.ACCT_CD + '' '' + A.ACCT_NM  ACCT_NM,  '
               + '        ISNULL(D.PRE_AMT,0)                                             PRE_AMT,    '
               + '        ISNULL(A.MD_SUM,0)                                              MD_SUM,     '
               + '        ISNULL(A.MC_SUM,0)                                              MC_SUM,     '
               + '        ISNULL(D.PRE_AMT,0)+ISNULL(A.MC_SUM,0)-ISNULL(A.MD_SUM, 0)      CURR_AMT    '
               + '   FROM (                                                                           '
               + '          SELECT B.LEVL,                                                            '
               + '                 B.ACCT_CD,                                                         '
               + '                 B.ACCT_NM,                                                         '
               + '                 SUM(ISNULL(A.MD_SUM,0))  MD_SUM,                                   '
               + '                 SUM(ISNULL(A.MC_SUM,0))  MC_SUM                                    '
//// 2010-03-31
//               + '            FROM GCSSSMNT A, GCCACCTT B                                             '
               + '            FROM GCSSSMNT A,                                                        '
               + '                 (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B  '
////////

               + '           WHERE B.ACCT_CD   >= ''23100''                                           '
               + '             AND B.ACCT_CD   <  ''23400''                                           '
               + '             AND B.LEVL      <= ' + lsLeVl
               + '             AND A.FIS_YR     = ''' + med_yr.Text + '''                             '
               + '             AND A.FIS_MONTH  = ''' + med_to.Text + '''                             '
               + '             AND A.HOSPI    LIKE rtrim(''' + lsHospi + ''') + ''%''                     '
               + '             AND A.MGTITEM1 IS NULL                                                 '
               + '             AND A.MGTITEM2 IS NULL                                                 '
               + '             AND A.MGTITEM3 IS NULL                                                 '
               + '             AND A.ACCT_CD  =* B.ACCT_CD                                            '
               + '           GROUP BY B.ACCT_CD, B.ACCT_NM, B.LEVL                                    '
               + '        ) A,                                                                        '
               + '        (                                                                           '
               + '          SELECT ACCT_CD,                                                           '
               + '                 SUM(ISNULL(MC_SUM,0))  PRE_AMT                                     '
               + '            FROM GCSSSMNT                                                           '
               + '           WHERE FIS_YR    <= ''' + fs_preYr + '''                              '
               + '             AND FIS_MONTH <= ''' + fs_preTMonth + '''                              '
               + '             AND HOSPI    LIKE rtrim(''' + lsHospi + ''') + ''%''                       '
               + '             AND ACCT_CD  >= ''23100''                                              '
               + '             AND ACCT_CD  <  ''23400''                                              '
               + '             AND MGTITEM1 IS NULL                                                   '
               + '             AND MGTITEM2 IS NULL                                                   '
               + '             AND MGTITEM3 IS NULL                                                   '
               + '           GROUP BY ACCT_CD                                                         '
               + '        )  D                                                                        '
               + '  WHERE A.ACCT_CD *= D.ACCT_CD                                                      ';
            Open;
         end;

         (*작업처리표시창 Free  *)
         if CDSet1.Eof then
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
         else
            QuickRep1.PreViewModal;

         Application.ProcessMessages;
      end;

   finally
      SCreen.Cursor := crDefault;
      GC2417R.Free;
      GC2417R := nil;
   end;
end;

procedure TGC2200S.LIST_3Click(Sender: TObject);
var
   lsFisFrom, lsFisTo, lsLevl, lsHospi: string;
begin
   lsFisFrom := med_yr.Text + med_from.Text;
   lsFisTo := med_yr.Text + med_to.Text;
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   // 감가상각비명세서
   try
      GC2415R := TGC2415R.Create(Application);
      SCreen.Cursor := crHourGlass;

      with GC2415R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termBS2;
         qrlbl_hospi.Caption := Copy(combx_hospi.Text, 1, 50);

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            // 유형자산, 무형자산 구분하여 출력하여야 함 (04-11-26)
            SQL.Text := ' SELECT CASE WHEN SUBSTRING(A.ACCT_CD,3,1)<''5'' THEN ''유형자산'' ELSE ''무형자산'' END GUBN,  '
               + '        replicate('' '', (A.LEVL-2)*3) + A.ACCT_CD + '' '' + A.ACCT_NM ACCT_NM  ,               '
               + '        A.LEVL                                                     LEVL     ,                   '
               + '        ISNULL(B.PRE_AMT,0)                                        PRE_AMT1 ,                   '
               + '        ISNULL(A.MD_SUM,0)                                         MD_SUM1  ,                   '
               + '        ISNULL(A.MC_SUM,0)                                         MC_SUM1  ,                   '
               + '        ISNULL(B.PRE_AMT,0)+ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM,0)  CURR_AMT1,                   '
               + '        ISNULL(D.PRE_AMT,0)                                        PRE_AMT2 ,                   '
               + '        ISNULL(C.MD_SUM,0)                                         MD_SUM2  ,                   '
               + '        ISNULL(C.MC_SUM,0)                                         MC_SUM2  ,                   '
               + '        ISNULL(D.PRE_AMT,0)+ISNULL(C.MC_SUM,0)-ISNULL(C.MD_SUM,0)  CURR_AMT2,                   '
               + '       (ISNULL(B.PRE_AMT,0)+ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM,0)) -                            '
               + '       (ISNULL(D.PRE_AMT,0)+ISNULL(C.MC_SUM,0)-ISNULL(C.MD_SUM,0)) RSLT_AMT                     '
               (*****************************************************************************************/
/* 각각 고정자산에 대한 이전잔액, 당기증가, 당기감소, 당기잔액  구하는 INLINE VIEW       */
/*****************************************************************************************)
            + '   FROM (    SELECT B.ACCT_CD,                                                                  '
               + '                    B.LEVL,                                                                     '
               + '                    B.ACCT_NM,                                                                  '
               + '                    SUM(ISNULL(A.MD_SUM,0)) MD_SUM,                                             '
               + '                    SUM(ISNULL(A.MC_SUM,0)) MC_SUM                                              '
/// 2010-03-31
//               + '               FROM GCSSSMNT A, GCCACCTT B                                                      '
               + '               FROM GCSSSMNT A,                                                                 '
               + '                    (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  )  B    '
////////////////
               + '              WHERE A.FIS_YR     = ''' + med_yr.Text + '''                                      '
               + '                AND A.FIS_MONTH  = ''' + med_to.Text + '''                                      '
               + '                AND A.HOSPI    LIKE rtrim(''' + lsHospi + ''') + ''%''                              '
               + '                AND A.MGTITEM1 IS NULL                                                          '
               + '                AND A.MGTITEM2 IS NULL                                                          '
               + '                AND A.MGTITEM3 IS NULL                                                          '
               + '                AND B.ACCT_CD >= ''12300''                                                      '
               + '                AND B.ACCT_CD <  ''13000''                                                      '
               + '                AND B.LEVL < ' + lsLeVl
               + '                AND A.ACCT_CD =* B.ACCT_CD                                                      '
               + '              GROUP BY B.ACCT_CD, B.ACCT_NM, B.LEVL                                             '
               + '          ) A,                                                                                  '
               + '          (                                                                                     '
               + '             SELECT ACCT_CD,                                                                    '
               + '                    SUM(ISNULL(MD_SUM,0) - ISNULL(MC_SUM,0)) PRE_AMT                            '
               + '               FROM GCSSSMNT                                                                    '
               + '              WHERE FIS_YR    <= ''' + fs_preYr + '''                                       '
               + '                AND FIS_MONTH <= ''' + fs_preTMonth + '''                                       '
               + '                AND HOSPI   LIKE rtrim(''' + lsHospi + ''') + ''%''                             '
               + '                AND ACCT_CD >= ''12300''                                                        '
               + '                AND ACCT_CD <  ''13000''                                                        '
               + '                AND MGTITEM1 IS NULL                                                            '
               + '                AND MGTITEM2 IS NULL                                                            '
               + '                AND MGTITEM3 IS NULL                                                            '
               + '              GROUP BY ACCT_CD                                                                  '
               + '          ) B ,                                                                                 '
               (*****************************************************************************************/
/* 각각 고정자산에 대한 감가상각 이전잔액, 당기증가, 당기감소, 당기잔액                  */
/* 구하는 INLINE VIEW                                                                    */
/*****************************************************************************************)
            + '          (  SELECT A.ACCT_CD,                                                                  '
               + '                    B.C_ACCT_CD,                                                                '
               + '                    SUM(ISNULL(A.MD_SUM,0)) MD_SUM,                                             '
               + '                    SUM(ISNULL(A.MC_SUM,0)) MC_SUM                                              '
// 2010-03-31
//               + '               FROM GCSSSMNT A, GCCACCTT  B                                                     '
               + '               FROM GCSSSMNT A,                                                                 '
               + '                    (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  )  B    '
////////
               + '              WHERE B.C_ACCT_CD   >= ''12300''                                                  '
               + '                AND B.C_ACCT_CD   <  ''13000''                                                  '
               + '                AND A.FIS_YR    = ''' + med_yr.Text + '''                                       '
               + '                AND A.FIS_MONTH = ''' + med_to.Text + '''                                       '
               + '                AND A.HOSPI   LIKE rtrim(''' + lsHospi + ''') + ''%''                               '
               + '                AND A.MGTITEM1  IS NULL                                                         '
               + '                AND A.MGTITEM2  IS NULL                                                         '
               + '                AND A.MGTITEM3  IS NULL                                                         '
               + '                AND A.ACCT_CD   = B.ACCT_CD                                                     '
               + '              GROUP BY A.ACCT_CD, B.C_ACCT_CD                                                   '
               + '          ) C,                                                                                  '
               (* 고정자산별로 감가상각 당기 이전잔액을 구하는 INLINE VIEW(월별요약테이블)  *)
            + '          (                                                                                     '
               + '            SELECT A.ACCT_CD,                                                                   '
               + '                   B.C_ACCT_CD,                                                                 '
               + '                   SUM(ISNULL(A.MC_SUM,0)-ISNULL(A.MD_SUM,0))  PRE_AMT                          '
// 2010-03-31
//               + '              FROM GCSSSMNT A, GCCACCTT B                                                       '
               + '              FROM GCSSSMNT A,                                                                  '
               + '                   (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B     '
//////////
               + '             WHERE A.FIS_YR     <= ''' + fs_preYr + '''                                     '
               + '               AND A.FIS_MONTH  <= ''' + fs_preTMonth + '''                                     '
               + '               AND A.HOSPI     LIKE rtrim(''' + lsHospi + ''') + ''%''                              '
               + '               AND B.C_ACCT_CD >= ''12300''                                                     '
               + '               AND B.C_ACCT_CD <  ''13000''                                                     '
               + '               AND A.ACCT_CD = B.ACCT_CD                                                        '
               + '               AND A.MGTITEM1 IS NULL                                                           '
               + '               AND A.MGTITEM2 IS NULL                                                           '
               + '               AND A.MGTITEM3 IS NULL                                                           '
               + '             GROUP BY A.ACCT_CD, B.C_ACCT_CD                                                    '
               + '          ) D                                                                                   '
               + '  WHERE A.ACCT_CD *= B.ACCT_CD                                                                  '
               + '    AND A.ACCT_CD *= C.C_ACCT_CD                                                                '
               + '    AND A.ACCT_CD *= D.C_ACCT_CD                                                                ';
            Open;
         end;

         (*작업처리표시창 Free  *)
         if CDSet1.Eof then
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
         else
            QuickRep1.PreViewModal;

         Application.ProcessMessages;
      end;

   finally
      SCreen.Cursor := crDefault;
      GC2415R.Free;
      GC2415R := nil;
   end;
end;

procedure TGC2200S.med_fromChange(Sender: TObject);
begin
   if combx_kbn1.ItemIndex = 0 then
      med_To.Text := med_from.Text;               //월일경우는 From = To
end;

procedure TGC2200S.BitBtnENDClick(Sender: TObject);
begin
   Close;
end;

procedure TGC2200S.PL_2Click(Sender: TObject);
var
   iRtn: LongInt;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      GC2202R := TGC2202R.Create(Application);
      with GC2202R do
      begin
         qrme_term.Lines.Clear;
         qrme_term.Lines.Text := fs_termPL1;
         qrlbl_title.Caption := '손익계산서';
         qrlbl_hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));
         qrlbl_pre1.Caption := '제' + IntToStr(fi_preGi) + '기';
         qrlbl_curr1.Caption := '제' + IntToStr(fi_curGi) + '기';
         qrlbl_pre2.Caption := '제' + IntToStr(fi_preGi) + '기';
         qrlbl_curr2.Caption := '제' + IntToStr(fi_curGi) + '기';

         iRtn := MakeData('PL',
            med_YR.Text,
            med_To.Text,
            IntToStr(combx_levl.ItemIndex + 3),
            Copy(combx_hospi.Text, 51, 10));

         HideWait;

         if iRtn <= 0 then
            Exit;
         QuickRep1.Preview;
      end;
   finally
      GC2202R.Free;
      GC2202R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC2200S.bbt_ExcelClick(Sender: TObject);
begin
   Application.ProcessMessages;
   //   pupMnu_Excel.Popup(GC2200S.Left + bbt_Excel.Left + 10, GC2200S.Top + bbt_Excel.Top + 70);
   try
      case rg_Excel.ItemIndex of
         0: Excel_BS.Click;
         1: Excel_PL.Click;
         2: Excel_Etc.Click;
      end;
   finally
      screen.Cursor := crDefault;
      HideWait;
   end;
end;

procedure TGC2200S.Excel_BSClick(Sender: TObject);
var
   lsYr, lsFrom, lsTo, lsLevl, lsHospi: string;
begin
   ShowWait(001);                                 //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   lsYr := med_yr.Text;
   lsFrom := med_from.Text;
   lsTo := med_to.Text;
   lsLevl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10)); //사업장 구분

   (* 대차대조표 자료를 Excel 로 내려받기 (당월증감 및 당월잔액 ) *)
   CDSetBS.Close;
   with CDSetBS do
   begin
      (*gca_d_02.sql  gca_sel_GCSSSMNT_5*)
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT  PRE.ACCT_BLN                      ACCT_BLN,                                                    ' (* 계정구분         *)
      + '         PRE.ACCT_CDNM                     ACCT_CDNM,                                                   ' (* 계정코드명       *)
      + '         PRE.LEVL                          LEVL,                                                        ' (* 계정 LEVL        *)
      + '         PRE.CD_YN                         CD_YN,                                                       ' (* 차대구분         *)
      + '         isnull(CURR.PREYR_AMT,0) + isnull(PRE.PREYR_AMT ,0) PREYR_TOTAMT,                              ' (* 전기당월말누계   *)
      + '         isnull(CURR.PREYR_AMT,0)          PREYR_AMT,                                                   ' (* 전기당월발생액   *)
      + '         isnull(PRE.CURYR_AMT ,0)          PRE_TOTAMT,                                                  ' (* 당기전월이월     *)
      + '         isnull(CURR.CURR_ADD,0)           CURR_ADD,                                                    ' (* 당월증가         *)
      + '         isnull(CURR.CURR_DIS,0)           CURR_DIS,                                                    ' (* 당월감소         *)
      + '         isnull(CURR.CURR_AMT,0)           CURR_AMT,                                                    ' (* 당월발생액       *)
      + '         isnull(CURR.CURR_AMT,0) + isnull(PRE.CURYR_AMT ,0) CURR_TOTAMT                                 ' (* 당기당월말 누계  *)
      + '  FROM                                                                                                  '
         (*-------------------------------------------------------------------------
계정의 조회시작월 전까지의 누계를 구하는 INLINE VIEW
-------------------------------------------------------------------------*)
      + '    ( SELECT (case when CC.LEVL=0 then convert(varchar,CC.ACCT_BLN)||''9'' else convert(varchar,CC.ACCT_BLN) end)  ACCT_BLN,                     '
         + '             CC.ACCT_CD  ACCT_CD,                                                                                                                '
         + '             (case when CC.LEVL=0 then CC.ACCT_NM ||''총계'' else CC.ACCT_CD||replicate('' '', 9-len(CC.ACCT_CD))|| CC.ACCT_NM end)  ACCT_CDNM,  '
         + '             CC.LEVL   LEVL ,                                                                                                                    '
         + '             CC.CD_YN  CD_YN,                                                                                                                    '
         + '             (case CC.CD_YN when ''D'' then isnull(PREYR_MDSUM,0) - isnull(PREYR_MCSUM,0)                                                        '
         + '                            when ''C'' then isnull(PREYR_MCSUM,0) - isnull(PREYR_MDSUM,0) end)  PREYR_AMT,                                       '
         + '             (case CC.CD_YN when ''D'' then isnull(CURYR_MDSUM,0) - isnull(CURYR_MCSUM,0)                                                        '
         + '                            when ''C'' then isnull(CURYR_MCSUM,0) - isnull(CURYR_MDSUM,0) end)  CURYR_AMT                                        '
/// 2010-03-31
//         + '       FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                      '
         + '             , CC.SUP_ACCT_CD, CC.C_ACCT_CD                                                                                        '
         + '       FROM  (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  )    CC ,     '
         + '             (SELECT ACCT_CD, SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                      '
///////////
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MC_SUM end)) PREYR_MCSUM ,                      '
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then MD_SUM else 0 end)) CURYR_MDSUM ,                      '
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then MC_SUM else 0 end)) CURYR_MCSUM                        '
         + '                               FROM GCSSSMNT  B                                                                                                  '
         + '                              WHERE FIS_YR      IN ( ''' + lsYr + ''', convert(varchar,convert(int,''' + lsYr + ''') -1) )                       '
         + '                                AND FIS_MONTH   <  ''' + lsFrom + '''                                                                            '
         + '                                AND HOSPI  LIKE isnull(rtrim(''' + lsHospi + ''') ,''%'')                                                        '
         + '                                AND MGTITEM1 IS NULL                                                                                             '
         + '                                AND MGTITEM2 IS NULL                                                                                             '
         + '                                AND MGTITEM3 IS NULL                                                                                             '
         + '                           GROUP BY ACCT_CD    )  BB                                                                                             '
         + '      WHERE  BB.ACCT_CD =* CC.ACCT_CD                                                                                                            '
         + '        AND  CC.LEVL <= ' + lsLevl
         + '        AND  BS_YN  = ''Y'' )   PRE,                                                                                                            '
         (*------------------------------------------------------------------------
계정의 당해년도와 전년도 조회기간(FROM-TO)발생내역을 구하는 INLINE VIEW
------------------------------------------------------------------------*)
      + '    ( SELECT ACCT_BLN ,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN,                                                                                        '
         + '             SUM(PRE_YR)   PREYR_AMT,                                                                                                            '
         + '             SUM(CURR_ADD) CURR_ADD,                                                                                                             '
         + '             SUM(CURR_DIS) CURR_DIS,                                                                                                             '
         + '             SUM(AMT)      CURR_AMT                                                                                                              '
         + '       FROM                                                                                                                                      '
         + '            (SELECT (case when B.LEVL=0 then convert(varchar,B.ACCT_BLN)||''9'' else convert(varchar,B.ACCT_BLN) end)  ACCT_BLN,                 '
         + '                    B.ACCT_CD    ACCT_CD,                                                                                                        '
         + '                   (case when B.LEVL=0 then B.ACCT_NM ||''총계'' else B.ACCT_CD||replicate('' '', 9-len(B.ACCT_CD))|| B.ACCT_NM end)  ACCT_CDNM, '
         + '                    B.LEVL   LEVL,                                                                                                               '
         + '                    B.CD_YN  CD_YN,                                                                                                              '
         + '                    (case when  A.FIS_YR = ''' + lsYr + ''' then 0                                                                               '
         + '                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                                                  '
         + '                                             when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,                                '
         + '                                                                                                                                                 '
         + '                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + lsYr + ''')-1) then 0                                                '
         + '                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,                          '
         + '                                                                                                                                                 '
         + '                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + lsYr + ''')-1) then 0                                                '
         + '                          else (case B.CD_YN when ''D'' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,                          '
         + '                                                                                                                                                 '
         + '                    (case when  A.FIS_YR= convert(varchar,convert(int,''' + lsYr + ''')-1) then 0                                                '
         + '                          else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                                                  '
         + '                                             when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT                                    '
// 2010-03-31
//         + '              FROM GCCACCTT B, GCSSSMNT  A                                                                                                       '
         + '              FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B,                                                                                                        '
         + '                   GCSSSMNT  A                                                                                                       '
////////////
         + '             WHERE A.FIS_YR      BETWEEN convert(varchar,convert(int,''' + lsYr + ''')-1)  AND ''' + lsYr + '''                                  '
         + '               AND A.FIS_MONTH   BETWEEN ''' + lsFrom + '''AND  ''' + lsTo + '''                                                                 '
         + '               AND A.HOSPI LIKE  isnull(rtrim(''' + lsHospi + ''') ,''%'')                                                                       '
         + '               AND B.LEVL    <= ' + lsLevl
         + '               AND BS_YN      = ''Y''                                                                                                                 '
         + '               AND B.ACCT_CD       = A.ACCT_CD                                                                                                   '
         + '               AND A.MGTITEM1     IS NULL                                                                                                        '
         + '               AND A.MGTITEM2     IS NULL                                                                                                        '
         + '               AND A.MGTITEM3     IS NULL                        )  KK                                                                           '
         + '          GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN  ) CURR                                                                             '
         + '  WHERE CURR.ACCT_CD  =* PRE.ACCT_CD                                                                                                             '
//         + ' ORDER BY ACCT_BLN, ACCT_CDNM                                                                                                                    ';
         + ' ORDER BY (CASE WHEN PRE.SUP_ACCT_CD = ''23600'' THEN ''1'' ELSE PRE.ACCT_BLN END),                                                              '
         + '          (CASE WHEN PRE.SUP_ACCT_CD = ''23600'' THEN PRE.C_ACCT_CD  ELSE PRE.ACCT_CD END)                                                       ';
   end;
   CDSetBS.Open;
   if not (CDSetBS.Eof) then
      CDSToExcel(CDSetBS)
   else
      MessageDlg('조회자료가 없습니다.', mtWarning, [mbOK], 0);

   CDSetBS.Close;
   Application.ProcessMessages;

end;

procedure TGC2200S.Excel_PLClick(Sender: TObject);
var
   ACurrYr, ACurFrom, ACurTo, ALevl, AHosPi: string;
begin
   ShowWait(001);                                 //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   ACurrYr := med_yr.Text;
   ACurFrom := med_from.Text;
   ACurTo := med_to.Text;
   ALevl := IntToStr(combx_levl.ItemIndex + 3);
   AHosPi := Trim(Copy(combx_hospi.Text, 51, 10)); //사업장 구분
   (* 손익계산서 자료를 Excel 로 내려받기 (당월증감 및 당월잔액 ) *)
   CDSetPL.Close;
   with CDSetPL do
   begin
      Close;
      SQL.Clear;
      SQL.Text := getPL_Query(AHosPi,
         ACurrYr,
         ACurFrom,
         ACurTo,
         ALevl
         );
   end;
   CDSetPL.Open;
   if not (CDSetPL.Eof) then
      CDSToExcel(CDSetPL)
   else
      MessageDlg('조회자료가 없습니다.', mtWarning, [mbOK], 0);

   CDSetPL.Close;
   Application.ProcessMessages;

end;

procedure TGC2200S.med_fromExit(Sender: TObject);
begin
   med_from.OnChange := nil;
   TEdit(Sender).Text := strPad(TEdit(Sender).Text, 2, '0', 'L');
   med_from.OnChange := med_fromChange;
end;

procedure TGC2200S.Excel_EtcClick(Sender: TObject);
var
   lsYr, lsFrom, lsTo, lsLevl, lsHospi: string;
begin
   lsYr := med_yr.text;
   lsFrom := med_from.Text;
   lsTo := med_to.Text;
   lsLeVl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   (* 합계잔액시산표(당월누계) 자료를 Excel 로 내려받기 *)
   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT PRE.ACCT_BLN                   ACCT_BLN,                                                                            '
         + '        PRE.ACCT_CDNM                  ACCT_CDNM,                                                                           '
         + '        PRE.LEVL                       LEVL,                                                                                '
         + '        PRE.CD_YN                      CD_YN,                                                                               '
         + '        (case when PRE.CD_YN=''D'' then isnull(PRE.TOT_AMT,0) + isnull(CURR.CURR_ADD,0)                                     '
         + '               else isnull(CURR.CURR_DIS,0) end)                          DSUM1,                                            '
         + '        (case when PRE.CD_YN=''C'' then 0                                                                                   '
         + '               else isnull(CURR.CURR_AMT,0) + isnull(PRE.TOT_AMT ,0) end) CURR_TOTAMT,                                      '
         + '        (case when PRE.CD_YN=''D'' then 0                                                                                   '
         + '              else isnull(CURR.CURR_AMT,0) + isnull(PRE.TOT_AMT ,0) end) CURRTOT2,                                          '
         + '        (case when PRE.CD_YN=''C'' then isnull(PRE.TOT_AMT,0) + isnull(CURR.CURR_ADD,0)                                     '
         + '                else isnull(CURR.CURR_DIS,0) end)                          DSUM2                                            '
         + '  FROM                                                                                                                      '
         (*--------------------------------------------------------------------------
계정의 조회시작월 전까지의 누계를 구하는 INLINE VIEW
--------------------------------------------------------------------------*)
      + '      ( SELECT (case when CC.LEVL=0 then CC.ACCT_BLN ||''9'' else CC.ACCT_BLN end)  ACCT_BLN,                               '
         + '                (case when CC.ACCT_CD=''32211'' then ''32210'' else CC.ACCT_CD end)      ACCT_CD,                             '
         + '                (case when CC.LEVL =0 then CC.ACCT_NM ||''총계''                                                            '
         + '                      else (case when CC.ACCT_CD =''32211'' then ''32210'' else CC.ACCT_CD end) ||                            '
         + '                           replicate('' '', 9-len(case when CC.ACCT_CD =''32211'' then ''32210'' else CC.ACCT_CD end)) ||     '
         + '                           (case when CC.ACCT_CD=''32211'' then ''차기이월잉여금'' else CC.ACCT_NM end) end)  ACCT_CDNM, '
         + '                CC.LEVL   LEVL ,                                                                                            '
         + '                CC.CD_YN  CD_YN,                                                                                            '
         + '                (case  CC.CD_YN when ''D'' then SUM(isnull(MD_SUM,0) - isnull(MC_SUM,0))                                    '
         + '                                when ''C'' then SUM(isnull(MC_SUM,0) - isnull(MD_SUM,0)) end)  TOT_AMT                      '
         + '          FROM  (SELECT convert(varchar, C1.ACCT_BLN) ACCT_BLN, C1.ACCT_CD, C1.ACCT_NM, C1.LEVL, C1.CD_YN                                  '
//// 2010-03-31
//         + '                   FROM GCCACCTT                                                                                            '
         + '                   FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) C1                            '
///////
         + '                  WHERE (    ((C1.TB_YN = ''Y'') AND (C1.ACCT_CD != ''32210'') )                                           '
         + '                          OR (C1.ACCT_CD = ''32211'') )                                                                       '
         + '                    AND C1.LEVL <= ' + lsLevl + ' )   CC ,                                                                     '
         + '                (SELECT ACCT_CD, MD_SUM, MC_SUM                                                                             '
         + '                   FROM GCSSSMNT  B                                                                                         '
         + '                  WHERE FIS_YR      = ''' + lsYr + '''                                                                      '
         + '                    AND FIS_MONTH   <  ''' + lsFrom + '''                                                                   '
         + '                   AND HOSPI       LIKE  isnull(rtrim(''' + lsHospi + '''), ''%'')                                          '
         + '                    AND MGTITEM1 IS NULL                                                                                    '
         + '                    AND MGTITEM2 IS NULL                                                                                    '
         + '                    AND MGTITEM3 IS NULL)  BB                                                                               '
         + '        WHERE  BB.ACCT_CD =* CC.ACCT_CD                                                                                     '
         + '        GROUP BY ACCT_BLN, CC.ACCT_CD , CC.ACCT_NM, CC.LEVL, CC.CD_YN  )   PRE,                                             '
         (*--------------------------------------------------------------------------
계정의 당해년도와 전년도 조회기간(FROM-TO)발생내역을 구하는 INLINE VIEW
--------------------------------------------------------------------------*)
      + '      ( SELECT ACCT_BLN,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN,                                                                  '
         + '               SUM(PRE_YR)  PREYR_TOTAMT,                                                                                   '
         + '               SUM(CURR_ADD) CURR_ADD,                                                                                      '
         + '               SUM(CURR_DIS) CURR_DIS,                                                                                      '
         + '               SUM(AMT) CURR_AMT                                                                                            '
         + '         FROM                                                                                                               '
         + '             (SELECT  (case when B.LEVL= 0 then B.ACCT_BLN ||''9'' else B.ACCT_BLN end)  ACCT_BLN,                          '
         + '                       (case when B.ACCT_CD=''32211'' then ''32210'' else B.ACCT_CD end)   ACCT_CD,                           '
         + '                       (case when B.LEVL= 0 then B.ACCT_NM ||''총계''                                                       '
         + '                             else (case when B.ACCT_CD =''32211'' then ''32210'' else B.ACCT_CD end) ||                       '
         + '                                  replicate('' '', 9-len((case when B.ACCT_CD =''32211'' then ''32210'' else B.ACCT_CD end))) ||   '
         + '                                  (case when B.ACCT_CD=''32211'' then ''차기이월잉여금'' else B.ACCT_NM end) end)  ACCT_CDNM, '
         + '                       B.LEVL   LEVL,                                                                                       '
         + '                       B.CD_YN  CD_YN,                                                                                      '
         + '                     (case when A.FIS_YR=''' + lsYr + ''' then 0                                                            '
         + '                             else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                          '
         + '                                                when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,        '
         + '                       (case when A.FIS_YR = convert(varchar, convert(int, ''' + lsYr + ''')-1) then 0                      '
         + '                             else (case when B.CD_YN=''D'' then isnull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,  '
         + '                       (case when A.FIS_YR=convert(varchar, convert(int, ''' + lsYr + ''')-1) then 0                        '
         + '                             else (case when B.CD_YN=''D'' then isnull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,  '
         + '                       (case when A.FIS_YR=convert(varchar, convert(int, ''' + lsYr + ''')-1) then 0                        '
         + '                             else (case B.CD_YN when ''D'' then isnull(MD_SUM,0) -isnull(MC_SUM,0)                          '
         + '                                                when ''C'' then isnull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT            '
         + '               FROM  (SELECT convert(varchar, B1.ACCT_BLN) ACCT_BLN, B1.ACCT_CD, B1.ACCT_NM, B1.LEVL, B1.CD_YN                 '
//// 2010-03-31
//         + '                        FROM GCCACCTT                                                                                       '
         + '                        FROM (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) B1                           '
//////
         + '                       WHERE (    ((B1.TB_YN = ''Y'') AND (B1.ACCT_CD != ''32210'') )                                              '
         + '                               OR (B1.ACCT_CD = ''32211'') )                                                                    '
         + '                         AND B1.LEVL <= ' + lsLevl + ' ) B,                                                                    '
         + '                     GCSSSMNT  A                                                                                            '
         + '              WHERE  A.FIS_YR      BETWEEN convert(varchar, convert(int, ''' + lsYr + ''')-1)  AND ''' + lsYr + '''         '
         + '                AND  A.FIS_MONTH   BETWEEN ''' + lsFrom + ''' AND  ''' + lsTo + '''                                         '
         + '              AND  A.HOSPI       LIKE isnull(rtrim(''' + lsHospi + '''), ''%'')                                             '
         + '                AND  B.ACCT_CD       = A.ACCT_CD                                                                            '
         + '                AND  A.MGTITEM1     IS NULL                                                                                 '
         + '                AND  A.MGTITEM2     IS NULL                                                                                 '
         + '              AND  A.MGTITEM3     IS NULL ) KK                                                                              '
         + '            GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN  ) CURR                                                      '
         + '    WHERE CURR.ACCT_CD =*   PRE.ACCT_CD                                                                                     '
         + 'ORDER BY PRE.ACCT_CD                                                                                                        ';
      Open;
      First;
      if not (Eof) then
         CDSToExcel(CDSet1)
      else
         MessageDlg('조회자료가 없습니다.', mtWarning, [mbOK], 0);

      CDSet1.Close;
   end;
   Application.ProcessMessages;
end;

procedure TGC2200S.GITA_3Click(Sender: TObject);
var
   lsPreYr, lsCurYr, lsHospi: string;
begin
   lsCurYr := med_yr.Text;
   lsPreYr := IntToSTr(StrToInt(med_yr.Text) - 1);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10));

   // 기본금변동계산서
   try
      GC2226R := TGC2226R.Create(Application);
      SCreen.Cursor := crHourGlass;

      with GC2226R do
      begin
         qrl_Cur.Caption := '제   (당) 기 ' + lsCurYr + '년 1월 1일부터 ' +
            lsCurYr + '년 ' + Format('%2d', [StrToInt(med_to.Text)]) + '월 ' + Format('%2d', [StrToInt(GetLastDay(lsCurYr, med_to.Text))]) + '일까지';
         qrl_Pre.Caption := '제   (전) 기 ' + lsPreYr + '년 1월 1일부터 ' + lsPreYr + '년 12월 31일까지';

         with CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text :=
                      ' select 1 KBN,                                                                                                                         '
               +CRLF+ '        A.ACCT_CD,                                                                                                                     '
               +CRLF+ '        A.LEVL,                                                                                                                        '
               +CRLF+ '        A.ACCT_NM    ACCT_NM,                                                                                                          '
               +CRLF+ '        (CASE SIGN(2-A.LEVL) WHEN -1 THEN (CASE A.CD_YN WHEN ''D'' THEN B.CUR_DMONY-B.CUR_CMONY                                        '
               +CRLF+ '                                                        WHEN ''C'' THEN B.CUR_CMONY-B.CUR_DMONY END) ELSE NULL END) CUR_ACCU,          '
               +CRLF+ '        (CASE A.LEVL WHEN 2 THEN (CASE A.CD_YN WHEN ''D'' THEN B.CUR_DMONY-B.CUR_CMONY                                                 '
               +CRLF+ '                                               WHEN ''C'' THEN B.CUR_CMONY-B.CUR_DMONY END) ELSE NULL END) CUR_HAPP,                   '
               +CRLF+ '        (CASE SIGN(2-A.LEVL) WHEN -1 THEN (CASE A.CD_YN WHEN ''D'' THEN B.PRE_DMONY-B.PRE_CMONY                                        '
               +CRLF+ '                                                        WHEN ''C'' THEN B.PRE_CMONY-B.PRE_DMONY END) ELSE NULL END) PRE_ACCU,          '
               +CRLF+ '        (CASE A.LEVL WHEN 2 THEN (CASE A.CD_YN WHEN ''D'' THEN B.PRE_DMONY-B.PRE_CMONY                                                 '
               +CRLF+ '                                               WHEN ''C'' THEN B.PRE_CMONY-B.PRE_DMONY END) ELSE NULL END) PRE_HAPP                    '
               +CRLF+ '   from (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) A,                                                       '
               +CRLF+ '       ( SELECT ACCT_CD,                                                                                                               '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsPreYr + ''' THEN MD_SUM ELSE null END) PRE_DMONY,                                         '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsPreYr + ''' THEN MC_SUM ELSE null END) PRE_CMONY,                                         '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsCurYr + ''' THEN MD_SUM ELSE null END) CUR_DMONY,                                         '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsCurYr + ''' THEN MC_SUM ELSE null END) CUR_CMONY                                          '
               +CRLF+ '           FROM GCSSSMNT                                                                                                               '
               +CRLF+ '         WHERE FIS_YR IN (''' + lsPreYr + ''', ''' + lsCurYr + ''')                                                                    '
               +CRLF+ '           AND FIS_MONTH BETWEEN ''00'' AND (CASE WHEN FIS_YR = ''' + lsPreYr + ''' THEN ''12'' ELSE ''' + med_To.Text + ''' END)      '
               +CRLF+ '           AND HOSPI LIKE rtrim(''' + lsHospi + ''') + ''%''                                                                           '
               +CRLF+ '           AND MGTITEM1 IS NULL                                                                                                        '
               +CRLF+ '           AND MGTITEM2 IS NULL                                                                                                        '
               +CRLF+ '           AND MGTITEM3 IS NULL                                                                                                        '
               +CRLF+ '         GROUP BY ACCT_CD                                                                                                              '
               +CRLF+ '       ) B                                                                                                                             '
               +CRLF+ ' WHERE A.ACCT_CD *=  B.ACCT_CD                                                                                                         '
               +CRLF+ '   AND A.ACCT_CD LIKE ''3%''                                                                                                           '
               +CRLF+ '   AND A.ACCT_CD > ''31000''                                                                                                           '
               +CRLF+ '   AND A.ACCT_CD < ''33000''                                                                                                           '
               +CRLF+ '   AND A.ACCT_CD not in (''32000'', ''32210'')                                                                                         '
               +CRLF+ ' UNION ALL                                                                                                                             '
               +CRLF+ ' SELECT 2                                         KBN,                                                                                 '
               +CRLF+ '        ''1''                                     ACCT_CD,                                                                             '
               +CRLF+ '        2                                         LEVL,                                                                                '
               +CRLF+ '        ''이익잉여금처분액''                      ACCT_NM,                                                                             '
               +CRLF+ '        null                                      CUR_ACCU,                                                                            '
               +CRLF+ '        0                                         CUR_HAPP,                                                                            '
               +CRLF+ '        null                                      PRE_ACCU,                                                                            '
               +CRLF+ '        0                                         PRE_HAPP                                                                             '
               +CRLF+ ' UNION ALL                                                                                                                             '
               +CRLF+ ' SELECT 2                                         KBN,                                                                                 '
               +CRLF+ '        ''2''                                     ACCT_CD,                                                                             '
               +CRLF+ '        3                                         LEVL,                                                                                '
               +CRLF+ '        ''기본금대체액''                          ACCT_NM,                                                                             '
               +CRLF+ '        0                                         CUR_ACCU,                                                                            '
               +CRLF+ '        null                                      CUR_HAPP,                                                                            '
               +CRLF+ '        0                                         PRE_ACCU,                                                                            '
               +CRLF+ '        null                                      PRE_HAPP                                                                             '
               +CRLF+ ' union all                                                                                                                             '
               +CRLF+ ' select 3 KBN,                                                                                                                         '
               +CRLF+ '        A.ACCT_CD,                                                                                                                     '
               +CRLF+ '        A.LEVL-1,                                                                                                                      '
               +CRLF+ '        A.ACCT_NM   ACCT_NM,                                                                                                           '
               +CRLF+ '        null  CUR_ACCU,                                                                                                                '
               +CRLF+ '        (CASE A.CD_YN WHEN ''D'' THEN B.CUR_DMONY-B.CUR_CMONY                                                                          '
               +CRLF+ '                      WHEN ''C'' THEN B.CUR_CMONY-B.CUR_DMONY END) CUR_HAPP,                                                           '
               +CRLF+ '        null  PRE_ACCU,                                                                                                                '
               +CRLF+ '        (CASE A.CD_YN WHEN ''D'' THEN B.PRE_DMONY-B.PRE_CMONY                                                                          '
               +CRLF+ '                      WHEN ''C'' THEN B.PRE_CMONY-B.PRE_DMONY END) PRE_HAPP                                                            '
               +CRLF+ '   from (SELECT * FROM GCCACCTT WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) A,                                                       '
               +CRLF+ '       ( SELECT ACCT_CD,                                                                                                               '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsPreYr + ''' THEN MD_SUM ELSE null END) PRE_DMONY,                                         '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsPreYr + ''' THEN MC_SUM ELSE null END) PRE_CMONY,                                         '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsCurYr + ''' THEN MD_SUM ELSE null END) CUR_DMONY,                                         '
               +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsCurYr + ''' THEN MC_SUM ELSE null END) CUR_CMONY                                          '
               +CRLF+ '           FROM GCSSSMNT                                                                                                               '
               +CRLF+ '         WHERE FIS_YR IN (''' + lsPreYr + ''', ''' + lsCurYr + ''')                                                                    '
               +CRLF+ '           AND FIS_MONTH BETWEEN ''00'' AND (CASE WHEN FIS_YR = ''' + lsPreYr + ''' THEN ''12'' ELSE ''' + med_To.Text + ''' END)      '
               +CRLF+ '           AND HOSPI LIKE rtrim(''' + lsHospi + ''') + ''%''                                                                           '
               +CRLF+ '           AND MGTITEM1 IS NULL                                                                                                        '
               +CRLF+ '           AND MGTITEM2 IS NULL                                                                                                        '
               +CRLF+ '           AND MGTITEM3 IS NULL                                                                                                        '
               +CRLF+ '         GROUP BY ACCT_CD                                                                                                              '
               +CRLF+ '       ) B                                                                                                                             '
               +CRLF+ ' WHERE A.ACCT_CD *=  B.ACCT_CD                                                                                                         '
               +CRLF+ '   AND A.ACCT_CD = ''32210''                                                                                                           '
               +CRLF+ ' ORDER BY KBN, ACCT_CD                                                                                                                 ';


            SQL.Text :=
         'SELECT CASE WHEN A.ACCT_CD     =    ''32210''                     THEN 99'
  +CRLF+ '            WHEN A.FUL_ACCT_CD LIKE ''.30000.31000%''       		  THEN 10'
  +CRLF+ '            WHEN A.FUL_ACCT_CD LIKE ''.30000.32100%''             THEN 20'
  +CRLF+ '            WHEN A.FUL_ACCT_CD LIKE ''.30000.34000%''             THEN 30'
  +CRLF+ '            WHEN A.FUL_ACCT_CD LIKE ''.30000.32200%''             THEN 40'
  +CRLF+ ' 			 ELSE 99999 END KBN'
  +CRLF+ '     , A.ACCT_CD, A.FUL_ACCT_CD'
  +CRLF+ '     , A.LEVL1 LEVL'
  +CRLF+ '     , CASE A.ACCT_CD WHEN ''32210'' THEN ''차기이월이익잉여금'' ELSE A.ACCT_NM END ACCT_NM'
  +CRLF+ '     , (CASE SIGN(2-A.LEVL1) WHEN -1 THEN (CASE A.CD_YN WHEN ''D'' THEN B.CUR_DMONY-B.CUR_CMONY'
  +CRLF+ '                                                        WHEN ''C'' THEN B.CUR_CMONY-B.CUR_DMONY END) ELSE NULL END) CUR_ACCU'
  +CRLF+ '     , (CASE A.LEVL1 WHEN 2 THEN (CASE A.CD_YN WHEN ''D'' THEN B.CUR_DMONY-B.CUR_CMONY'
  +CRLF+ '                                               WHEN ''C'' THEN B.CUR_CMONY-B.CUR_DMONY END) ELSE NULL END) CUR_HAPP'
  +CRLF+ '     , (CASE SIGN(2-A.LEVL1) WHEN -1 THEN (CASE A.CD_YN WHEN ''D'' THEN B.PRE_DMONY-B.PRE_CMONY'
  +CRLF+ '                                                        WHEN ''C'' THEN B.PRE_CMONY-B.PRE_DMONY END) ELSE NULL END) PRE_ACCU'
  +CRLF+ '     , (CASE A.LEVL1 WHEN 2 THEN (CASE A.CD_YN WHEN ''D'' THEN B.PRE_DMONY-B.PRE_CMONY'
  +CRLF+ '                                               WHEN ''C'' THEN B.PRE_CMONY-B.PRE_DMONY END) ELSE NULL END) PRE_HAPP'
  +CRLF+ '   from (SELECT a.*'
  +CRLF+ '         , CASE WHEN a.ACCT_CD     =    ''32210''               THEN 2'
  +CRLF+ '                WHEN b.FUL_ACCT_CD LIKE ''.30000.32100%''       THEN a.LEVL + 1'
  +CRLF+ '                WHEN b.FUL_ACCT_CD LIKE ''.30000.32200%''       THEN a.LEVL + 1'
  +CRLF+ '                WHEN b.FUL_ACCT_CD LIKE ''.30000.34000%''       THEN a.LEVL + 1'
  +CRLF+ '                WHEN b.FUL_ACCT_CD =    ''.30000.32200.32210''  THEN 2'
  +CRLF+ '           ELSE a.LEVL END LEVL1'
  +CRLF+ '         , b.FUL_ACCT_CD FROM GCCACCTT a JOIN GCCACCTT_CON b ON a.ACCT_CD = b.ACCT_CD WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''  ) A'
  +CRLF+ '      , ( SELECT ACCT_CD,'
  +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsPreYr + ''' THEN MD_SUM ELSE null END) PRE_DMONY,'
  +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsPreYr + ''' THEN MC_SUM ELSE null END) PRE_CMONY,'
  +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsCurYr + ''' THEN MD_SUM ELSE null END) CUR_DMONY,'
  +CRLF+ '                SUM(CASE FIS_YR WHEN ''' + lsCurYr + ''' THEN MC_SUM ELSE null END) CUR_CMONY'
  +CRLF+ '           FROM GCSSSMNT'
  +CRLF+ '         WHERE FIS_YR IN (''' + lsPreYr + ''', ''' + lsCurYr + ''')'
  +CRLF+ '           AND FIS_MONTH BETWEEN ''00'' AND (CASE WHEN FIS_YR = ''' + lsPreYr + ''' THEN ''12'' ELSE ''' + med_To.Text + ''' END)'
  +CRLF+ '           AND HOSPI LIKE rtrim(''' + lsHospi + ''') + ''%'''
  +CRLF+ '           AND MGTITEM1 IS NULL'
  +CRLF+ '           AND MGTITEM2 IS NULL'
  +CRLF+ '           AND MGTITEM3 IS NULL'
  +CRLF+ '         GROUP BY ACCT_CD'
  +CRLF+ '       ) B'
  +CRLF+ ' WHERE A.ACCT_CD *=  B.ACCT_CD'
  +CRLF+ '   AND A.ACCT_CD LIKE ''3%'' AND A.FUL_ACCT_CD NOT LIKE ''.30000.33000%'''
  +CRLF+ '   AND A.ACCT_CD > ''30000'' AND A.ACCT_CD < ''35000'' --AND A.LEVL > 1'
  +CRLF+ '   AND A.ACCT_CD not in (''31000'', ''32000'')'
  +CRLF+ 'UNION ALL'
  +CRLF+ ' SELECT 50, ''ACCT_CD'', ''FUL_2'', 2, ''이익잉여금처분액'', NULL, NULL, NULL, NULL'
  +CRLF+ 'UNION ALL'
  +CRLF+ ' SELECT 50, ''ACCT_CD'', ''FUL_3'', 3, ''기본금대체액'', NULL, NULL, NULL, NULL'
  +CRLF+ 'ORDER BY KBN, A.FUL_ACCT_CD';
                _fmf_trace('GC2200T', 'GITA_3Click' + CRLF + SQLDebug(CDSet1));
                Open;
         end;

         (*작업처리표시창 Free  *)
         if CDSet1.Eof then
            MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
         else
            QuickRep1.PreViewModal;

         Application.ProcessMessages;
      end;

   finally
      SCreen.Cursor := crDefault;
      GC2226R.Free;
      GC2226R := nil;
   end;
end;

procedure TGC2200S.ReportChange(Sender: TObject);
begin
   case TRadioButton(Sender).Tag of
      1: fs_repKbn := ' BS_YN ';
      2: fs_repKbn := ' PL_YN ';
   else
      fs_repKbn := ' ';
   end;

   rg_bs.Enabled := rb_bs.Checked;
   rg_pl.Enabled := rb_pl.Checked;
   rg_etc.Enabled := rb_etc.Checked;
   rg_attach.Enabled := rb_attach.Checked;

   fi_Report := TRadioButton(Sender).Tag;
end;

end.
