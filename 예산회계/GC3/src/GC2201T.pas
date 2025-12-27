unit GC2201T;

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
   ADODB,
   MaskUtils;

type
   TGC2201S = class(TForm)
      Panel1: TPanel;
      pupMnu_Prn: TPopupMenu;
      BS: TMenuItem;
      BS_1: TMenuItem;
      BS_2: TMenuItem;
      BS_3: TMenuItem;
      BS_5: TMenuItem;
      BS_4: TMenuItem;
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
      rg_bs: TRadioGroup;
      bbt_print: TBitBtn;
      BitBtnEND: TBitBtn;
      procedure bbt_printClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure combx_kbn1Change(Sender: TObject);
      procedure combx_kbn2Change(Sender: TObject);
      procedure UpDown1Click(Sender: TObject; Button: TUDBtnType);
      procedure BS_2Click(Sender: TObject);
      procedure BS_1Click(Sender: TObject);
      procedure BS_3Click(Sender: TObject);
      procedure BS_4Click(Sender: TObject);
      procedure BS_5Click(Sender: TObject);
      procedure med_fromChange(Sender: TObject);
      procedure BitBtnENDClick(Sender: TObject);
      procedure med_fromExit(Sender: TObject);
   private
      //현재 기,이전 기 구하기 위해 (현재년 - 서울대병원 창립년도(1978)을 뺀값 +1
      fi_curGi, fi_preGi: Integer;

      //출력할 재무제표 구분 'BS_YN = 'Y' -대차대조표,
      fs_repKbn,

      fs_PreYr: string; //당해년도 해당기간의 이전기의 년
      fs_PreScope: string; //당해년도 해당기간의 이전기의 시작월 종료월을 가짐
      fs_PreFMonth: string; //당해년도 해당기간의 이전기의 시작월
      fs_PreTMonth: string; //당해년도 해당기간의 이전기의 종료월

      fs_TermBS1: string; //출력기준일 표시
      fs_TermBS2: string; //현재기준 (To현재)

      procedure ListTermSetting;
      procedure PrintByReportForm(
         ATitle, AGubun: TQRLabel;
         ATerm: TQRMemo;
         AHospi: TQRLabel;
         ACDset: TADoQuery;
         ARep: TQuickRep;
         prnTerm: string;
         prnGuBun: Boolean);
      procedure getCURRENT_PROFIT(
         var Amount: Double;
         var curAmount: Double;
         var preAmount: Double); // 당기순이익 구하기..

   public
      { Public declarations }
   end;

var
   GC2201S: TGC2201S;

implementation

uses
   GCCMNDMT,
   mUtils,
   GCCommon,
   GC2301B,
   GC2302B,
   GC2203B,
   GC2204B,
   GC2205B;

{$R *.DFM}

(*---------------------------------------------------------------------------------
    함수명 : ListTermSetting
    개요   : 1. 현재 몇기인지, 현재 해당기간의 바로이전기는 몇월부터 몇월까지인지 구함.
             2. 레포트 페이지 헤더에 찍힐 출력기준 기간을 표시내용 설정
 ---------------------------------------------------------------------------------*)

procedure TGC2201S.ListTermSetting;
var
   sFromDte, sToDte: string;
begin
   fs_TermBS1 := '';
   fs_TermBS2 := '';

   sFromDte := med_from.Text;
   sToDte := med_to.Text;
   if combx_kbn1.ItemIndex = 0 then
      sToDte := sFromDte; //월기준일경우는 시작월=종료월

   //현재 몇기인지, 현재 해당기간의 바로이전기는 몇월부터 몇월까지인지 구함.
   fs_PreScope := GetPreLastMonth(combx_kbn1.ItemIndex, med_yr.Text, sToDte);
   fs_PreYr := Copy(fs_PreScope, 1, 4);
   fs_PreFMonth := copy(fs_PreScope, 5, 2);
   fs_PreTMonth := copy(fs_PreScope, 7, 2);
   fi_curGi := StrToInt(med_yr.Text) - StrToInt('2004') + 1;
   fi_preGi := StrToInt(med_yr.Text) - StrToInt('2004');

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

   //출력기간 기준: 당해년도만 표시
   fs_TermBS2 := med_yr.Text + '년 '
      + sToDte + '월 '
      + GetLastDay(med_yr.Text, sToDte) + '일 현재';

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

procedure TGC2201S.PrintByReportForm(ATitle, AGubun: TQRLabel;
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

   ShowWait(001); //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   lsYr := med_yr.Text;
   lsFrom := med_from.Text;
   lsTo := med_to.Text;
   lsLevl := IntToStr(combx_levl.ItemIndex + 3);
   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10)); //사업장 구분
   sHospi := Copy(combx_hospi.Text, 1, 50); //사업장 구분

   if fs_repKbn = 'BS_YN' then
      ATitle.Caption := '재무상태표'
   else if fs_repKbn = 'PL_YN' then
      ATitle.Caption := '손익계산서';

   if prnGuBun then
      if combx_levl.ItemIndex = 0 then
         AGubun.Caption := '요약보고식'
      else
         AGubun.Caption := '상세보고식';

   ATerm.Lines.Clear;
   ATerm.Lines.Text := prnTerm;

// 2007.06.21 (*)
//   AHospi.Caption := sHospi;
   AHospi.Caption := '';
///////////////

   with ACDSet do begin
      (*gca_d_02.sql  gca_sel_GCSSSMNT_5*)
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT  PRE.ACCT_BLN                      ACCT_BLN,                                          ' + #13 (* 계정구분         *)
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
         + '       FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MD_SUM end)) PREYR_MDSUM ,                      ' + #13
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then 0 else MC_SUM end)) PREYR_MCSUM ,                      ' + #13
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then MD_SUM else 0 end)) CURYR_MDSUM ,                      ' + #13
         + '                                             SUM((case when FIS_YR =''' + lsYr + ''' then MC_SUM else 0 end)) CURYR_MCSUM                        ' + #13
// 2007.06.19 (*)        + '                               FROM GCSSSMNT  B                                                                                                  ' + #13
         + '                               FROM GCMDSUMT  B                                                                                                  ' + #13
/////////////////////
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
// 2007.06.19 (*)         + '              FROM GCCACCTT B, GCSSSMNT  A                                                                                                 ' + #13
         + '              FROM GCCACCTT B, GCMDSUMT  A                                                                                                 ' + #13
////////////////////////////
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
         + ' ORDER BY ACCT_BLN, ACCT_CDNM                                                                                                                    ' + #13;

      SQLWriter(ACDSet);

      Open;
   end;

   HideWait; (*작업처리표시화면 Free*)

   if ACDSet.Eof then
      MessageDlg('출력할 자료가 없습니다.', mtWarning, [mbOK], 0)
   else
      ARep.PreViewModal;

end;

procedure TGC2201S.getCURRENT_PROFIT(var Amount: Double; var curAmount: Double; var preAmount: Double);
var
   ADOQuery9: TADOQuery;
   lsHospi: string;
begin

   lsHospi := Trim(Copy(combx_hospi.Text, 51, 10)) + '%';

   ADOQuery9 := TADOQuery.Create(Application);
   with ADOQuery9 do begin
      try
         Connection := GCCmnDMS.ADOConnection1;
         LockType := ltBatchOptimistic;
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT SUM(ISNULL(MC_SUM,0) - ISNULL(MD_SUM, 0)) AMOUNT,  '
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

procedure TGC2201S.bbt_printClick(Sender: TObject);
begin
   fs_repKbn := ' BS_YN ';

   ListTermSetting; //출력기간의 설정(레포트 타이틀에 표시될내용)
   Application.ProcessMessages;

   case rg_bs.ItemIndex of
      0: BS_1.Click;
      1: BS_2.Click;
      2: BS_3.Click;
      3: BS_4.Click;
      4: BS_5.Click;
   else
      ShowMessage('작업중입니다.');
   end;
end;

procedure TGC2201S.FormShow(Sender: TObject);
var
   sCodeNm: string;
begin
   //사업장 구분 콤보박스 정보 설정
   combx_hospi.Items.Clear;
   combx_hospi.Items.Append('연결');
   with GCCmnDMS do begin
      if not CDSet18.Active then
         CDSet18.Open;

      CDSet18.DisableControls;
      CDSet18.First;
      while not (CDSet18.Eof) do {//사업장 콤보박스에 정보} begin
         sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
            + CDSet18.FieldByName('CCD').Value;
         combx_hospi.Items.Append(sCodeNm);
         CDSet18.Next;
      end;
      CDSet18.EnableControls;
   end;

   combx_hospi.ItemIndex := 0; //사업장 기본 -연결(전체)
   combx_levl.ItemIndex := 0; //계정과목 출력범위-목
   combx_kbn1.ItemIndex := 0; //기간구분 기본-월
   combx_kbn1Change(Sender); //기간월로 설정시 작업..
   med_yr.Text := Copy(Copy(GetSysDate, 1, 10), 1, 4);
   med_from.Text := Copy(Copy(GetSysDate, 1, 10), 6, 2);
   med_to.Text := med_from.Text;
   (*결산자료생성만 버튼 활성화
   bbt_batch.Enabled := True;
   bbt_print.Enabled := False;  *)


///// 2007.06.21 (*)
   Label3.Top  := 103;
   med_yr.Top  := 99;
   UpDown3.Top := 99;
   Label2.Top  := 131;
   combx_kbn1.Top := 127;
   combx_kbn2.Top := 127;
   Label1.Top  := 160;
   pn_fromto.Top := 152;
////////////////////////////


end;

procedure TGC2201S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC2201S := nil;
end;

procedure TGC2201S.combx_kbn1Change(Sender: TObject);
begin
   med_to.Visible := True;
   UpDown2.Visible := True;
   lbl_cap.Visible := True;

   case combx_kbn1.ItemIndex of
      0: begin //월
            combx_kbn2.Visible := False;
            pn_fromto.Enabled := True;
            med_from.SetFocus;
            med_to.Visible := False;
            UpDown2.Visible := False;
            lbl_cap.Visible := False;

         end;
      1: begin //분기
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
      2: begin //반기
            combx_kbn2.Items.Clear;
            combx_kbn2.Items.Append('전기');
            combx_kbn2.Items.Append('후기');
            combx_kbn2.Visible := True;
            pn_fromto.Enabled := False;
            combx_kbn2.ItemIndex := 0;
            combx_kbn2Change(Sender);
         end;
      3: begin //년
            med_from.Text := '01';
            med_to.Text := '12';
            pn_fromto.Enabled := False;
            combx_kbn2.Visible := False;
         end;
   end;
end;

procedure TGC2201S.combx_kbn2Change(Sender: TObject);
begin
   (*분기/반기에서 현재 선택된 기간구분에 따라 대상기간을 설정함..*)
   case combx_kbn2.ItemIndex of
      0: begin
            med_from.Text := '01';
            if combx_kbn1.ItemIndex = 1 then // 분기중 1분기선택시
               med_to.Text := '03'
            else if combx_kbn1.ItemIndex = 2 then // 반기중 전기선택시
               med_to.Text := '06';
         end;
      1: begin
            if combx_kbn1.ItemIndex = 1 then {// 분기중 2분기선택시} begin
               med_from.Text := '04';
               med_to.Text := '06';
            end
            else if combx_kbn1.ItemIndex = 2 then {// 반기중 후기선택시} begin
               med_from.Text := '06';
               med_to.Text := '12';
            end;
         end;
      2: begin //분기중 3분기 선택시
            med_from.Text := '07';
            med_to.Text := '09';
         end;
      3: begin //분기중 4분기 선택시
            med_from.Text := '10';
            med_to.Text := '12';
         end;
   end;
end;

procedure TGC2201S.UpDown1Click(Sender: TObject; Button: TUDBtnType);
begin
   med_from.Text := strPad(med_from.Text, 2, '0', 'L');
end;

procedure TGC2201S.BS_2Click(Sender: TObject);
var
   iRtn: LongInt;
begin
   ShowWait(001); //자료를 조회하고 있습니다.
   Application.ProcessMessages;

   try
      GC2302R := TGC2302R.Create(Application);
      with GC2302R do begin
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
      GC2302R.Free;
      GC2302R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC2201S.BS_1Click(Sender: TObject);
var
   iRtn: LongInt;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      GC2301R := TGC2301R.Create(Application);
      iRtn := GC2301R.MakeData('BS',
         med_YR.Text,
         med_To.Text,
         IntToStr(combx_levl.ItemIndex + 3),
         Copy(combx_hospi.Text, 51, 10));
      HideWait;

      if iRtn <= 0 then
         Exit;
      GC2301R.qrme_term.Lines.Clear;
      GC2301R.qrme_term.Lines.Text := fs_termBS1;
      GC2301R.qrlbl_title.Caption := '재무상태표';
      GC2301R.qrlbl_hospi.Caption := Trim(Copy(combx_hospi.Text, 1, 50));
      GC2301R.qrlbl_pre.Caption := '제' + IntToStr(fi_preGi) + '기';
      GC2301R.qrlbl_curr.Caption := '제' + IntToStr(fi_curGi) + '기';
      GC2301R.QuickRep1.Preview;

   finally
      GC2301R.Free;
      GC2301R := nil;
      Application.ProcessMessages;
   end;
end;

procedure TGC2201S.BS_3Click(Sender: TObject);
begin
   //대차대조표 - 전월 당월누계
   GC2203R := TGC2203R.Create(Application);
   with GC2203R do begin
      PrintByReportForm(qrlbl_title, nil, qrme_term, qrlbl_hospi,
         CDSet1, QuickRep1,
         fs_termBS2, False); //당해년도만 표시, 출력구분에 따른 표시 없음
      //CDSet1.Close;
      Free;
      Application.ProcessMessages;
   end;
   GC2203R := nil;

end;

procedure TGC2201S.BS_4Click(Sender: TObject);
begin
   //대차대조표 - 당월증감 및 당월누계
   GC2204R := TGC2204R.Create(Application);
   with GC2204R do begin
      PrintByReportForm(qrlbl_title, nil, qrme_term, qrlbl_hospi,
         CDSet1, QuickRep1,
         fs_termBS2, False); //당해년도만 표시, 출력구분에 따른 표시 없음
      //CDSet1.Close;
      Free;
   end;
   Application.ProcessMessages;
   GC2204R := nil;

end;

procedure TGC2201S.BS_5Click(Sender: TObject);
begin

   //대차대조표 - 전기 및 전년동기 대비
   GC2205R := TGC2205R.Create(Application);
   with GC2205R do begin
      PrintByReportForm(qrlbl_title, nil, qrme_term, qrlbl_hospi,
         CDSet1, QuickRep1,
         fs_termBS2, False); //당해년도만 표시, 출력구분에 따른 표시 없음
      //CDSet1.Close;
      Free;
      Application.ProcessMessages;
   end;
   GC2205R := nil;

end;

procedure TGC2201S.med_fromChange(Sender: TObject);
begin
   if combx_kbn1.ItemIndex = 0 then
      med_To.Text := med_from.Text; //월일경우는 From = To
end;

procedure TGC2201S.BitBtnENDClick(Sender: TObject);
begin
   Close;
end;

procedure TGC2201S.med_fromExit(Sender: TObject);
begin
   med_from.OnChange := nil;
   TEdit(Sender).Text := strPad(TEdit(Sender).Text, 2, '0', 'L');
   med_from.OnChange := med_fromChange;
end;

end.

