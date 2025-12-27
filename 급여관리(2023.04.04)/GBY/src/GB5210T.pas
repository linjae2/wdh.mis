unit GB5210T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, Excels;

type
   TGB5210S = class(TForm)
      bbt_Exit: TBitBtn;
      bbt_print: TBitBtn;
      bbt_Preview: TBitBtn;
      Panel1: TPanel;
      Panel2: TPanel;
      Label85: TLabel;
      Label6: TLabel;
      ed_ID: TEdit;
      rg_Print_Sel: TRadioGroup;
      gbx_3401B: TGroupBox;
      Label2: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      cbx_Nm: TCheckBox;
      cbx_ssn: TCheckBox;
      pn_Seq1: TPanel;
      pn_Seq2: TPanel;
      pn_Seq3: TPanel;
      pn_Seq4: TPanel;
      cbx_id: TCheckBox;
      cbx_jobtype_cd: TCheckBox;
      Label1: TLabel;
      sped_Year: TSpinEdit;
      Label3: TLabel;
      sped_Mon: TSpinEdit;
      Label4: TLabel;
      sped_Date: TSpinEdit;
      StatusBar1: TStatusBar;
      BitBtn1: TBitBtn;
      AdvExcel1: TAdvExcel;
      Memo1: TMemo;
      rg_Jobtype1: TRadioGroup;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure cbx_jobtype_cdClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
      Index_String: string;
   public
      { Public declarations }
   end;

var
   GB5210S: TGB5210S;

implementation

uses GBDMT, GB5200B, GB5210B, mUtils, GASPLHT, GB5210NB;

{$R *.DFM}

procedure TGB5210S.FormShow(Sender: TObject);
begin
   //  dtp_Calcu.Date := Date;
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
   //sped_Mon.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value);
   //sped_Date.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value);
   GBDMS.CDSet_Sysdate.Active := False;
   cbx_jobtype_cdClick(cbx_Nm);
end;

procedure TGB5210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5210S := nil;
   Action := caFree;
end;

procedure TGB5210S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB5210S.Close;
end;

procedure TGB5210S.bbt_PreviewClick(Sender: TObject);
var
   s_YMD, syyyy, sOrder: string;
begin

   if (StrToInt(sped_Mon.Text) = 0) then
      s_YMD := sped_Year.Text
   else
   begin
      if (StrToInt(sped_Date.Text) = 0) then
         s_YMD := YmToYmm(sped_Year.Text, sped_Mon.Text) + '%'
      else
         s_YMD := YmdToYmmdd(sped_Year.Text, sped_Mon.Text, sped_Date.Text) + '%';
   end;
   syyyy := sped_Year.Text + '%';

   try
      IF rg_Print_Sel.ItemIndex = 0 THEN
       BEGIN
         //연말정산용 주소 및 부양가족 명세서
         GB5200R := TGB5200R.Create(Application);
         GB5200R.QuickRep1.PreviewInitialState := wsMaximized;
         with GB5200R do
         begin
            with CDSET_1 do
            begin
               Sql.ADD('  SELECT AA.ID,AA.NM,AA.SSN,CC.JOBTYPE_NAME,BB.JOBTYPE1_CD,BB.ADDR_ZIP,BB.ADDR1,BB.ADDR2,BB.POSRK_CD,BB.WOMAN_CHK, ');
               Sql.ADD('         BB.SPSE_VAL,BB.SPRT_VAL,BB.MATE_VAL,BB.OLD60_VAL, BB.OLD70_VAL,BB.CHILD_VAL  ');
               Sql.ADD('  FROM GBYFAMLLY AA , GBYRADJMT BB,GAINSAMT_VIEW CC                                   ');
               Sql.ADD('  WHERE 1 = 1                                                                         ');
               Sql.ADD('  AND ADJMT_DT LIKE ' + QuotedStr(syyyy) + '                                         ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.ADD('  AND AA.ID = ' + QuotedStr(ed_ID.Text) + '                                          ');
               Sql.ADD('  AND AA.ID = BB.ID                                                                   ');
               Sql.ADD('  AND AA.ID = CC.ID                                                                   ');
               Sql.ADD('  AND YEAR = SUBSTRING(ADJMT_DT,1,4)                                                  ');
               Sql.Add('ORDER BY AA.ID');
               CDSet_1.Active := True;

               if CDSet_1.RecordCount < 1 then
               begin
                  ShowMessage('자료가 없습니다.');
                  Exit;
               end;
            end;

            {system-date를 가져와서 레포트에 찍는 루틴}
            GBDMS.CDSet_Sysdate.Active := True;
            GB5200R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
            GBDMS.CDSet_Sysdate.Active := False;

            {출력순서를 레포트에 보여주는 부분}
            GB5200R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
               + pn_Seq2.Caption + '  '
               + pn_Seq3.Caption + '  '
               + pn_Seq4.Caption;
            if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
               GB5200R.QuickRep1.Preview
            else
               GB5200R.QuickRep1.Print;

            GB5200R.Close;
         end;
       END
      ELSE //2012.02.01 배부장 항목 추가에 따른 변경
       BEGIN
         // 연말정산용 공제자료 금액 명세서
         GB5210RN := TGB5210RN.Create(Application);
         GB5210RN.QuickRep1.PreviewInitialState := wsMaximized;
         with GB5210RN do
         begin
            CDSET1.Active := False;
            with CDSET1 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT AA.ID,AA.JOBTYPE_CD,AA.NM,AA.SSN,AA.JOBTYPE1_CD,AA.POSRK_CD,AA.PYSTEP,AA.COST_UNT_CD,AA.IN_HOSPI_DT,AA.WOMAN_CHK,                     ');
               Sql.Add('        AA.SPSE_VAL,AA.SPRT_VAL,AA.CHILD_VAL,AA.MATE_VAL,AA.OLD60_VAL, AA.OLD70_VAL,AA.CHILD_VAL_ADD,AA.CHILDBIRTH_VAL,BB.INSUR01,BB.INSUR02, ');
               Sql.Add('        MEDI01,MEDI02,EDUC01,EDUC02,EDUC03,EDUC04,EDUC05,                                                                                     ');
               Sql.Add('       HFUND01, HFUND02,HFUND03,HFUND04,HFUND05,HFUND06,HFUND07, HFUND08,HFUND09,HFUND10,                                                     ');
               Sql.Add('        GIFT10,GIFT20,GIFT21,GIFT30,GIFT40,GIFT41,GIFT42,                                                                                     ');
               Sql.Add('        ( case when HMOVE =0 then null else HMOVE end) HMOVE,                                                                                 ');
               Sql.Add('        PEMP01,PEMP02,PEMP03,                                                                                                                 ');
               Sql.Add('        CARD01,CARD02,/*CARD03,*/ CARD04,CARD05                                                                                               ');
               Sql.Add('         ,FUND1,FUND2,FUND3                                                                                                                   ');
               Sql.Add(' FROM GBYRADJMT AA,                                                                                                        ');
               Sql.Add(' (SELECT C.ID ,SUM(INSUR01) INSUR01,SUM(INSUR02) INSUR02 FROM (                                                           ');
               Sql.Add(' SELECT A.ID,                                                                                                             ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(DIS_CLS),''N'') = ''Y'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR01,                                     ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(DIS_CLS),''N'') = ''N'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR02                                      ');
               Sql.Add(' FROM GBYRADJT_INSUR A, GBYFAMLLY B                                                                                       ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
               Sql.Add(' GROUP BY A.ID, ISNULL(RTRIM(DIS_CLS),''N'')) C                                                                                 ');
               Sql.Add(' GROUP BY C.ID ) BB,                                                                                                      ');
               Sql.Add(' (                                                                                                                         ');
             ///2010.02.05 65세이상자들의 의료비 공제때문에 추가 -start
               Sql.Add('SELECT A.ID,                                                                                                                                             ');
               Sql.Add('       sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_YN),''N'') =''Y'') or (ISNULL(RTRIM(B.OLD_SPRT2_YN),''N'') =''Y'') or                                    ');
               Sql.Add('                       (ISNULL(RTRIM(B.CRIPPLE_YN),''N'') =''Y'') or (B.FAMLY_CD =''01'') or (A.SIX =''Y'')) then A.ADJ_AMT else 0 end  ) MEDI01 ,       ');
               Sql.Add('       sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_YN),''N'') <> ''Y'') and (ISNULL(RTRIM(B.OLD_SPRT2_YN),''N'') <>''Y'') and                               ');
               Sql.Add('                       (ISNULL(RTRIM(B.CRIPPLE_YN),''N'') <> ''Y'') and (B.FAMLY_CD <> ''01'') and (A.SIX <>''Y'')) then A.ADJ_AMT else 0 end ) MEDI02   ');
               Sql.Add(' FROM                                                                                                                                                    ');
               Sql.Add(' (                                                                                                                                                       ');
               Sql.Add(' SELECT ID,ADJMT_YR,SSN,SUM(ADJ_AMT) ADJ_AMT                                                                                                             ');
               Sql.Add('      , case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and                                                                                 ');
               Sql.Add('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''                                                  ');
               Sql.Add('                    else ''N'' end SIX                                                                                                                   ');
               Sql.Add(' FROM GBYRADJT_MEDI                                                                                                                                      ');
               Sql.Add(' where ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');                                                                                                      
               Sql.Add(' GROUP BY ID,ADJMT_YR,SSN                                                                                                                                ');
               Sql.Add('     ,  case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and                                                                                 ');
               Sql.Add('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''                                                  ');
               Sql.Add('                    else ''N'' end                                                                                                                       ');
               Sql.Add('      ) A, GBYFAMLLY B                                                                                                                                   ');
               Sql.Add(' WHERE  A.SSN *= B.SSN                                                                                                                                   ');
               Sql.Add(' AND ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               Sql.Add(' AND A.ADJMT_YR *= B.YEAR                                                                                                                               ');
               Sql.Add(' AND A.ID *= B.ID                                                                                                                                       ');
               Sql.Add('group by A.ID   ) CC,                                                                                                                                          ');
               ///2010.02.05 65세이상자들의 의료비 공제때문에 추가 -end
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,SUM(EDUC01) EDUC01,SUM(EDUC02) EDUC02,SUM(EDUC03) EDUC03,SUM(EDUC04) EDUC04,SUM(EDUC05) EDUC05 FROM (          ');
               Sql.Add(' SELECT A.ID,SUM(ADJ_AMT) EDUC01, 0 EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') = ''01'') -- 본인                                                                               ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, SUM(ADJ_AMT) EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'' AND EDU_CLS = ''06'') -- 유아                                                           ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,SUM(ADJ_AMT) EDUC03,0 EDUC04, 0 EDUC05                                                    ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
               Sql.Add(' AND (EDU_CLS = ''03'' OR EDU_CLS = ''04'' OR EDU_CLS = ''05'')                                                                 ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC03, SUM(ADJ_AMT) EDUC04, 0 EDUC05                                                   ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
               Sql.Add(' AND (EDU_CLS = ''02'') --대학                                                                                              ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC04, 0 K4,SUM(ADJ_AMT) EDUC05                                                        ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                  ');
               Sql.Add(' AND (EDU_CLS = ''07'') --특수,                                                                                           ');
               Sql.Add(' GROUP BY A.ID) A  GROUP BY ID ) DD,                                                                                      ');
               Sql.Add(' (                                    /*주택청약종합저축*/      /*청약저축*/                /*근로자주택마련저축*/        ');
               Sql.Add(' SELECT ID,/*SUM(STOC_INST1) HFUND01*/SUM(STOC_HLSA1) HFUND01 ,  SUM(STOC_INST2) HFUND02,  SUM(STOC_INST3) HFUND03,       ');
               Sql.Add('        /*장기주택마련저축+장기주택마련저축1*/            /*주택임차차입원리금상환(대출기관)*/ /*주택취득 차입금 원리금상환*/ ');
               Sql.Add('          SUM(STOC_SAVE1 + isnull(STOC_SAVE11,0)) HFUND04,  SUM(STOC_SAVE2) HFUND05,  SUM(STOC_SAVE3)  HFUND06,           ');
               Sql.Add('        /*이자상환(10년)*/      /*이자상환(15년)*/     /*이자상환(30년)*/              /*월세*/                           ');
               Sql.Add('       SUM(STOC_HSAV2) HFUND07,SUM(STOC_HSAV1) HFUND08,SUM(STOC_HSAV4) HFUND09 ,  SUM(STOC_HSAV3) HFUND10                 ');
               Sql.Add(' FROM GBYRADJT_HFUND                                                                                                      ');
               Sql.Add(' WHERE ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' GROUP BY ID ) EE,                                                                                                        ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,CASE WHEN SUM(GIFT20) > 100000 THEN (SUM(GIFT20) - 100000) + SUM(GIFT10) ELSE SUM(GIFT10) END GIFT10, ');
               Sql.Add('        CASE WHEN SUM(GIFT20) > 100000 THEN 100000 ELSE SUM(GIFT20) END GIFT20, SUM(GIFT21) GIFT21,');
               Sql.Add('        SUM(GIFT30) GIFT30,SUM(GIFT40) GIFT40,SUM(GIFT41) GIFT41,SUM(GIFT42) GIFT42                                              ');
               Sql.Add(' FROM (                                                                                                                   ');
               Sql.Add(' SELECT ID,GIFT_CLS,                                                                                                      ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''10'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT10,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''20'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT20,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''21'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT21,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''30'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT30,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''40'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT40,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''41'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT41,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''42'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT42                                                    ');
               Sql.Add(' FROM GBYRADJT_MGIFT                                                                                                      ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' GROUP BY ID,GIFT_CLS ) A  GROUP BY ID ) FF,                                                                              ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,(SUM(ADJMT_MQTY + ADJMT_DQTY + ADJMT_HQTY) * 1000000) HMOVE FROM GBYRADJT_HMOV ');
               Sql.Add(' WHERE 1   =  1  ');
               Sql.Add(' AND ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add('   GROUP BY ID    ) GG,                              ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,                                                                                                               ');
               Sql.Add(' SUM(EMP_SAV1 + EMP_SAV2 + EMP_SAV3) PEMP01,                                                                              ');
               Sql.Add(' SUM(EMP_ESA1 + EMP_ESA2 + EMP_ESA3) PEMP02,                                                                              ');
               Sql.Add(' SUM(EMP_INV1 + EMP_INV2 + EMP_INV3) PEMP03                                                                               ');
               Sql.Add(' FROM GBYRADJT_PEMP                                                                                                       ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' GROUP BY ID ) HH,                                                                                                        ');
             ///2010.02.05 주식형펀드 추가  -start
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,                                                                                                               ');
               Sql.Add(' (FUND_INST1 +FUND_INST11+FUND_INST12+FUND_INST13+FUND_INST14) FUND1,/*1년차*/  ');
               Sql.Add(' (FUND_INST2 +FUND_INST21+FUND_INST22+FUND_INST23+FUND_INST24) FUND2,/*2년차*/  ');
               Sql.Add(' (FUND_INST3 +FUND_INST31+FUND_INST32+FUND_INST33+FUND_INST34) FUND3 /*3년차*/  ');
               Sql.Add(' FROM GBYRADJT_FUND                                                                                                       ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add('  ) FD,                                                                                                        ');
             ///2010.02.05 주식형펀드 추가   -end
               Sql.Add(' (SELECT C.ID ,SUM(CARD01) CARD01,SUM(CARD02) CARD02,SUM(CARD03) CARD03 ,SUM(CARD04) CARD04 ,SUM(CARD05) CARD05           ');
               Sql.Add(' FROM (SELECT A.ID,                                                                                                       ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') < ''A0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD01,                             ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') in ( ''A0'',''B0'')  THEN SUM(ADJMT_AMT) ELSE 0 END CARD02,  0 CARD03 ,     ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''C0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD04,                             ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''D0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD05                              ');
               Sql.Add(' FROM GBYRADJT_CARD A, GBYFAMLLY B                                                                                        ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
               Sql.Add(' GROUP BY A.ID, ISNULL(RTRIM(CARD_CLS),''99'')                                                                                     ');
               Sql.Add(' ) C GROUP BY C.ID ) II                                                                                                   ');
               Sql.Add(' WHERE 1 = 1                                                                                                              ');
               Sql.Add(' AND AA.ADJMT_DT LIKE ' + QuotedStr(s_YMD) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND AA.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               if rg_Jobtype1.ItemIndex <> 0 then
               begin
                  if rg_Jobtype1.ItemIndex = 1 then
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD = ''1'' ');
                  end
                  else if rg_Jobtype1.ItemIndex = 2 then
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD = ''2'' ');
                  end
                  else if rg_Jobtype1.ItemIndex = 3 then
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD = ''3'' ');
                  end
                  else
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD in (''4'', ''5'')');
                  end;
               end;
               Sql.Add(' AND AA.ID *= BB.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= CC.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= DD.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= EE.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= FF.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= GG.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= HH.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= II.ID                                                                                                       ');
              ///2010.02.05장기주식펀드 추가-start
               Sql.Add(' AND AA.ID *= FD.ID                                                                                                     ');
             ///2010.02.05장기주식펀드 추가-end

               if Index_String <> '' then
                  CDSET1.Sql.Add('ORDER BY ' + Index_String);

               memo1.Text := CDSET1.Sql.text;
               Open;
            end;

            if CDSet1.RecordCount < 1 then
            begin
               ShowMessage('자료가 없습니다.');
               Exit;
            end;
         end;

         {system-date를 가져와서 레포트에 찍는 루틴}
         GBDMS.CDSet_Sysdate.Active := True;
         GB5210RN.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
         GBDMS.CDSet_Sysdate.Active := False;

         {출력순서를 레포트에 보여주는 부분}
         GB5210RN.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
            + pn_Seq2.Caption + '  '
            + pn_Seq3.Caption + '  '
            + pn_Seq4.Caption;

         if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
            GB5210RN.QuickRep1.Preview
         else
            GB5210RN.QuickRep1.Print;

         GB5210RN.Close;
      end;
   finally
   end;

{ //2012.02.01까지 사용본 -start
    begin
         // 연말정산용 공제자료 금액 명세서
         GB5210R := TGB5210R.Create(Application);
         GB5210R.QuickRep1.PreviewInitialState := wsMaximized;
         with GB5210R do
         begin
            CDSET1.Active := False;
            with CDSET1 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT AA.ID,AA.JOBTYPE_CD,AA.NM,AA.SSN,AA.JOBTYPE1_CD,AA.POSRK_CD,AA.PYSTEP,AA.COST_UNT_CD,AA.IN_HOSPI_DT,AA.WOMAN_CHK, ');
               Sql.Add('        AA.SPSE_VAL,AA.SPRT_VAL,AA.CHILD_VAL,AA.MATE_VAL,AA.OLD60_VAL, AA.OLD70_VAL,AA.CHILD_VAL_ADD,AA.CHILDBIRTH_VAL,BB.INSUR01,BB.INSUR02, ');
               Sql.Add('        MEDI01,MEDI02,EDUC01,EDUC02,EDUC03,EDUC04,EDUC05,                                                                 ');
//               Sql.Add('       ( case when HFUND01 =0 then null else HFUND01 end) HFUND01,                                                          ');
               Sql.Add('       HFUND01, HFUND02,HFUND03,HFUND04,HFUND05,HFUND06,HFUND07,                                                          ');
               Sql.Add('        GIFT10,GIFT20,GIFT21,GIFT30,GIFT40,GIFT41,GIFT42,                                                                 ');
               Sql.Add('        ( case when HMOVE =0 then null else HMOVE end) HMOVE,                                                                                      ');
               Sql.Add('        PEMP01,PEMP02,PEMP03,                                                                                       ');
               Sql.Add('        CARD01,CARD02,/*CARD03,*/ CARD04,CARD05                                                                                ');
               ///2010.02.05 장기저축 펀드-start
               Sql.Add('        ,FD.FUND  CARD03                                                                              ');
              ///2010.02.05 장기저축 펀드-end

               Sql.Add(' FROM GBYRADJMT AA,                                                                                                        ');
               Sql.Add(' (SELECT C.ID ,SUM(INSUR01) INSUR01,SUM(INSUR02) INSUR02 FROM (                                                           ');
               Sql.Add(' SELECT A.ID,                                                                                                             ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CRIPPLE_YN),''N'') = ''Y'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR01,                                     ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CRIPPLE_YN),''N'') = ''N'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR02                                      ');
               Sql.Add(' FROM GBYRADJT_INSUR A, GBYFAMLLY B                                                                                       ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
               Sql.Add(' GROUP BY A.ID, ISNULL(RTRIM(CRIPPLE_YN),''N'')) C                                                                                 ');
               Sql.Add(' GROUP BY C.ID ) BB,                                                                                                      ');
               Sql.Add(' (                                                                                                                         ');
///2010.02.05 65세이상자들의 의료비 공제때문에 추가 -start
               Sql.Add('SELECT A.ID,                                                                                                                                             ');
               Sql.Add('       sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_YN),''N'') =''Y'') or (ISNULL(RTRIM(B.OLD_SPRT2_YN),''N'') =''Y'') or                                    ');
               Sql.Add('                       (ISNULL(RTRIM(B.CRIPPLE_YN),''N'') =''Y'') or (B.FAMLY_CD =''01'') or (A.SIX =''Y'')) then A.ADJ_AMT else 0 end  ) MEDI01 ,       ');
               Sql.Add('       sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_YN),''N'') <> ''Y'') and (ISNULL(RTRIM(B.OLD_SPRT2_YN),''N'') <>''Y'') and                               ');
               Sql.Add('                       (ISNULL(RTRIM(B.CRIPPLE_YN),''N'') <> ''Y'') and (B.FAMLY_CD <> ''01'') and (A.SIX <>''Y'')) then A.ADJ_AMT else 0 end ) MEDI02   ');
               Sql.Add(' FROM                                                                                                                                                    ');
               Sql.Add(' (                                                                                                                                                       ');
               Sql.Add(' SELECT ID,ADJMT_YR,SSN,SUM(ADJ_AMT) ADJ_AMT                                                                                                             ');
               Sql.Add('      , case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and                                                                                 ');
               Sql.Add('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''                                                  ');
               Sql.Add('                    else ''N'' end SIX                                                                                                                   ');
               Sql.Add(' FROM GBYRADJT_MEDI                                                                                                                                      ');
               Sql.Add(' where ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');                                                                                                      
               Sql.Add(' GROUP BY ID,ADJMT_YR,SSN                                                                                                                                ');
               Sql.Add('     ,  case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and                                                                                 ');
               Sql.Add('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''                                                  ');
               Sql.Add('                    else ''N'' end                                                                                                                       ');
               Sql.Add('      ) A, GBYFAMLLY B                                                                                                                                   ');
               Sql.Add(' WHERE  A.SSN *= B.SSN                                                                                                                                   ');
               Sql.Add(' AND ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               Sql.Add(' AND A.ADJMT_YR *= B.YEAR                                                                                                                               ');
               Sql.Add(' AND A.ID *= B.ID                                                                                                                                       ');
               Sql.Add('group by A.ID   ) CC,                                                                                                                                          ');
///2010.02.05 65세이상자들의 의료비 공제때문에 추가 -end
////2010.02.04 2008년연말정산까지 사용본
//               Sql.Add(' SELECT ID,SUM(MEDI01) MEDI01,SUM(MEDI02) MEDI02 FROM (                                                                   ');
//               Sql.Add(' SELECT A.ID,SUM(ADJ_AMT) MEDI01, 0 MEDI02                                                                                ');
//               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_MEDI B                                                                                         ');
//               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
//               Sql.Add(' AND A.YEAR = B.ADJMT_YR                                                                                                  ');
//               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
//               Sql.Add(' AND B.ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
//               Sql.Add(' AND (ISNULL(RTRIM(OLD_SPRT1_YN),''N'') = ''Y'' OR ISNULL(RTRIM(OLD_SPRT2_YN),''N'') = ''Y'' OR FAMLY_CD = ''01'' OR ISNULL(RTRIM(CRIPPLE_YN),''N'') = ''Y'') ');
//               Sql.Add(' GROUP BY A.ID                                                                                                            ');
//               Sql.Add(' UNION ALL                                                                                                                ');
//               Sql.Add(' SELECT A.ID,0 MEDI01, SUM(ADJ_AMT) MEDI02                                                                                ');
//               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_MEDI B                                                                                         ');
//               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
//               Sql.Add(' AND A.YEAR = B.ADJMT_YR                                                                                                  ');
//               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
//               Sql.Add(' AND B.ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
//               Sql.Add(' AND (ISNULL(RTRIM(OLD_SPRT1_YN),''N'') <> ''Y'' AND ISNULL(RTRIM(OLD_SPRT2_YN),''N'') <> ''Y'' AND FAMLY_CD <> ''01'' AND ISNULL(RTRIM(CRIPPLE_YN),''N'') <> ''Y'')  ');
//               Sql.Add(' GROUP BY A.ID                                                                                                            ');
//               Sql.Add(' ) A  GROUP BY ID ) CC,                                                                                                   ');
////2010.02.04 2008년연말정산까지 사용본

               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,SUM(EDUC01) EDUC01,SUM(EDUC02) EDUC02,SUM(EDUC03) EDUC03,SUM(EDUC04) EDUC04,SUM(EDUC05) EDUC05 FROM (          ');
               Sql.Add(' SELECT A.ID,SUM(ADJ_AMT) EDUC01, 0 EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') = ''01'') -- 본인                                                                               ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, SUM(ADJ_AMT) EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'' AND EDU_CLS = ''06'') -- 유아                                                           ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,SUM(ADJ_AMT) EDUC03,0 EDUC04, 0 EDUC05                                                    ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
               Sql.Add(' AND (EDU_CLS = ''03'' OR EDU_CLS = ''04'' OR EDU_CLS = ''05'')                                                                 ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC03, SUM(ADJ_AMT) EDUC04, 0 EDUC05                                                   ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
               Sql.Add(' AND (EDU_CLS = ''02'') --대학                                                                                              ');
               Sql.Add(' GROUP BY A.ID                                                                                                            ');
               Sql.Add(' UNION ALL                                                                                                                ');
               Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC04, 0 K4,SUM(ADJ_AMT) EDUC05                                                        ');
               Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
               Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
               Sql.Add(' AND (EDU_CLS = ''07'') --특수,                                                                                             ');
               Sql.Add(' GROUP BY A.ID) A  GROUP BY ID ) DD,                                                                                      ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,/*SUM(STOC_INST1) HFUND01*/SUM(STOC_HLSA1) HFUND01 ,  SUM(STOC_INST2) HFUND02,  SUM(STOC_INST3) HFUND03,                                   ');
               Sql.Add('          SUM(STOC_SAVE1 + isnull(STOC_SAVE11,0)) HFUND04,  SUM(STOC_SAVE2) HFUND05,  SUM(STOC_SAVE3)  HFUND06,                                   ');
               Sql.Add('          SUM(STOC_HSAV1 + STOC_HSAV2) HFUND07                                                                            ');
               Sql.Add(' FROM GBYRADJT_HFUND                                                                                                      ');
               Sql.Add(' WHERE ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' GROUP BY ID ) EE,                                                                                                        ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,CASE WHEN SUM(GIFT20) > 100000 THEN (SUM(GIFT20) - 100000) + SUM(GIFT10) ELSE SUM(GIFT10) END GIFT10, ');
               Sql.Add('        CASE WHEN SUM(GIFT20) > 100000 THEN 100000 ELSE SUM(GIFT20) END GIFT20, SUM(GIFT21) GIFT21,');
               Sql.Add('        SUM(GIFT30) GIFT30,SUM(GIFT40) GIFT40,SUM(GIFT41) GIFT41,SUM(GIFT42) GIFT42                                              ');
               Sql.Add(' FROM (                                                                                                                   ');
               Sql.Add(' SELECT ID,GIFT_CLS,                                                                                                      ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''10'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT10,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''20'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT20,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''21'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT21,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''30'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT30,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''40'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT40,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''41'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT41,                                                   ');
               Sql.Add('       CASE WHEN GIFT_CLS = ''42'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT42                                                    ');
               Sql.Add(' FROM GBYRADJT_MGIFT                                                                                                      ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' GROUP BY ID,GIFT_CLS ) A  GROUP BY ID ) FF,                                                                              ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,(SUM(ADJMT_MQTY + ADJMT_DQTY + ADJMT_HQTY) * 1000000) HMOVE FROM GBYRADJT_HMOV ');
               Sql.Add(' WHERE 1   =  1  ');
               Sql.Add(' AND ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add('   GROUP BY ID    ) GG,                              ');
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,                                                                                                               ');
               Sql.Add(' SUM(EMP_SAV1 + EMP_SAV2 + EMP_SAV3) PEMP01,                                                                              ');
               Sql.Add(' SUM(EMP_ESA1 + EMP_ESA2 + EMP_ESA3) PEMP02,                                                                              ');
               Sql.Add(' SUM(EMP_INV1 + EMP_INV2 + EMP_INV3) PEMP03                                                                               ');
               Sql.Add(' FROM GBYRADJT_PEMP                                                                                                       ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' GROUP BY ID ) HH,                                                                                                        ');
             ///2010.02.05 주식형펀드 추가  -start
               Sql.Add(' (                                                                                                                        ');
               Sql.Add(' SELECT ID,                                                                                                               ');
               Sql.Add(' (FUND_INST1 +FUND_INST2+FUND_INST3) FUND                                                                              ');
               Sql.Add(' FROM GBYRADJT_FUND                                                                                                       ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add('  ) FD,                                                                                                        ');
             ///2010.02.05 주식형펀드 추가   -end
               Sql.Add(' (SELECT C.ID ,SUM(CARD01) CARD01,SUM(CARD02) CARD02,SUM(CARD03) CARD03 ,SUM(CARD04) CARD04 ,SUM(CARD05) CARD05           ');
               Sql.Add(' FROM (SELECT A.ID,                                                                                                       ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') < ''A0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD01,                                        ');
//               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''A0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD02,                                        ');
//               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''B0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD03,                                        ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') in ( ''A0'',''B0'')  THEN SUM(ADJMT_AMT) ELSE 0 END CARD02,  0 CARD03 ,                                     ');

               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''C0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD04,                                        ');
               Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''D0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD05                                         ');
               Sql.Add(' FROM GBYRADJT_CARD A, GBYFAMLLY B                                                                                        ');
               Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
               Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               Sql.Add(' AND A.ID = B.ID                                                                                                          ');
               Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
               Sql.Add(' GROUP BY A.ID, ISNULL(RTRIM(CARD_CLS),''99'')                                                                                     ');
               Sql.Add(' ) C GROUP BY C.ID ) II                                                                                                   ');
               Sql.Add(' WHERE 1 = 1                                                                                                              ');
               Sql.Add(' AND AA.ADJMT_DT LIKE ' + QuotedStr(s_YMD) + '  ');
               if Trim(ed_ID.Text) <> '' then
                  Sql.Add(' AND AA.ID = ' + QuotedStr(ed_ID.Text) + '  ');
               if rg_Jobtype1.ItemIndex <> 0 then
               begin
                  if rg_Jobtype1.ItemIndex = 1 then
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD = ''1'' ');
                  end
                  else if rg_Jobtype1.ItemIndex = 2 then
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD = ''2'' ');
                  end
                  else if rg_Jobtype1.ItemIndex = 3 then
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD = ''3'' ');
                  end
                  else
                  begin
                      Sql.Add(' AND AA.JOBTYPE1_CD in (''4'', ''5'')');
                  end;
               //                  Sql.Add(' AND AA.JOBTYPE1_CD = ' + QuotedStr(IntToStr(rg_Jobtype1.ItemIndex)) + ' ');
               end;
               Sql.Add(' AND AA.ID *= BB.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= CC.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= DD.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= EE.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= FF.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= GG.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= HH.ID                                                                                                       ');
               Sql.Add(' AND AA.ID *= II.ID                                                                                                       ');
              ///2010.02.05장기주식펀드 추가-start
               Sql.Add(' AND AA.ID *= FD.ID                                                                                                     ');
             ///2010.02.05장기주식펀드 추가-end

               if Index_String <> '' then
                  CDSET1.Sql.Add('ORDER BY ' + Index_String);

               memo1.Text := CDSET1.Sql.text;
               Open;
            end;

            if CDSet1.RecordCount < 1 then
            begin
               ShowMessage('자료가 없습니다.');
               Exit;
            end;
         end;

         //system-date를 가져와서 레포트에 찍는 루틴
         GBDMS.CDSet_Sysdate.Active := True;
         GB5210R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
         GBDMS.CDSet_Sysdate.Active := False;

         //출력순서를 레포트에 보여주는 부분
         GB5210R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
            + pn_Seq2.Caption + '  '
            + pn_Seq3.Caption + '  '
            + pn_Seq4.Caption;

         if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
            GB5210R.QuickRep1.Preview
         else
            GB5210R.QuickRep1.Print;

         GB5210R.Close;
      end;
   finally
   end;

//2012.02.01까지 사용본 -end}
end;

procedure TGB5210S.cbx_jobtype_cdClick(Sender: TObject);
var
   SeqCaption, SeqName: string; {출력순서를 받기위한 변수}
   i, j: Shortint;
   arr_Pn: array[1..4, 1..2] of string; {출력순서를 저장하는 배열}
begin
   SeqCaption := (Sender as TCheckBox).Caption;
   SeqName := (Sender as TCheckBox).Hint;
   arr_Pn[1, 1] := pn_Seq1.Caption;
   arr_Pn[1, 2] := pn_Seq1.Hint;
   arr_Pn[2, 1] := pn_Seq2.Caption;
   arr_Pn[2, 2] := pn_Seq2.Hint;
   arr_Pn[3, 1] := pn_Seq3.Caption;
   arr_Pn[3, 2] := pn_Seq3.Hint;
   arr_Pn[4, 1] := pn_Seq4.Caption;
   arr_Pn[4, 2] := pn_Seq4.Hint;

   if ((Sender as TCheckBox).Checked) then
   begin
      {선택된 출력순서를 배열에 저장}
      for i := 1 to 4 do
         if arr_Pn[i, 1] = '' then
         begin
            arr_Pn[i, 1] := SeqCaption;
            arr_Pn[i, 2] := SeqName;

            break;
         end;

      if i = 5 then
         (Sender as TCheckBox).Checked := False;
   end
   else
   begin
      {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
      for i := 1 to 4 do
         if arr_Pn[i, 1] = SeqCaption then
         begin
            for j := i to 3 do
            begin
               arr_Pn[j, 1] := arr_Pn[j + 1, 1];
               arr_Pn[j, 2] := arr_Pn[j + 1, 2];
            end;

            arr_Pn[4, 1] := '';
            arr_Pn[4, 2] := '';

            break;
         end;
   end;

   pn_Seq1.Caption := arr_Pn[1, 1];
   pn_Seq1.Hint := arr_Pn[1, 2];
   pn_Seq2.Caption := arr_Pn[2, 1];
   pn_Seq2.Hint := arr_Pn[2, 2];
   pn_Seq3.Caption := arr_Pn[3, 1];
   pn_Seq3.Hint := arr_Pn[3, 2];
   pn_Seq4.Caption := arr_Pn[4, 1];
   pn_Seq4.Hint := arr_Pn[4, 2];
   Index_String := '';
   for i := 1 to 4 do
   begin
      if (i < 4) and (arr_Pn[i + 1, 2] <> '') then
         Index_String := Index_String + arr_Pn[i, 2] + ','
      else
         Index_String := Index_String + arr_Pn[i, 2];
   end;
end;

procedure TGB5210S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
   sDate, gJobtype: string;
   s_YMD, syyyy, sOrder: string;
begin
   if (StrToInt(sped_Mon.Text) = 0) then
      s_YMD := sped_Year.Text
   else
   begin
      if (StrToInt(sped_Date.Text) = 0) then
         s_YMD := YmToYmm(sped_Year.Text, sped_Mon.Text)
      else
         s_YMD := YmdToYmmdd(sped_Year.Text, sped_Mon.Text, sped_Date.Text);
   end;
   syyyy := sped_Year.Text + '%';
   try
      AdvExcel1.Connect;
      if not AdvExcel1.Connected then
      begin
         MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
         Exit;
      end;

      AdvExcel1.StartTable;
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;
//2012.02.01 배부장항목 추가에 따른 변경
      case rg_Print_Sel.ItemIndex of
         1: {시간제}
            begin
               // 연말정산용 공제자료 금액 명세서
               GB5210RN := TGB5210RN.Create(Application);
               GB5210RN.QuickRep1.PreviewInitialState := wsMaximized;
               with GB5210RN do
               begin
                  CDSET1.Active := False;
                  with CDSET1 do
                  begin
                     Sql.Clear;
                     Sql.Add(' SELECT AA.ID,AA.JOBTYPE_CD,AA.NM,AA.SSN,AA.JOBTYPE1_CD,AA.POSRK_CD,AA.PYSTEP,AA.COST_UNT_CD,AA.IN_HOSPI_DT,AA.WOMAN_CHK,        ');
                     Sql.Add('        AA.SPSE_VAL,AA.SPRT_VAL,AA.MATE_VAL,AA.OLD60_VAL, AA.OLD70_VAL,AA.CHILD_VAL_ADD,AA.CHILDBIRTH_VAL,AA.CHILD_VAL,BB.INSUR01,BB.INSUR02, ');
                     Sql.Add('        MEDI01,MEDI02,EDUC01,EDUC02,EDUC03,EDUC04,EDUC05,                                                                        ');
                     Sql.Add('         HFUND01, HFUND02,HFUND03,HFUND04,HFUND05,HFUND06,HFUND07, HFUND08,HFUND09,HFUND10,                                      ');
                     Sql.Add('        GIFT10,GIFT20,GIFT21,GIFT30,GIFT40,GIFT41,GIFT42,                                                                        ');
                     Sql.Add('        HMOVE,PEMP01,PEMP02,PEMP03,                                                                                              ');
                     Sql.Add('        CARD01,CARD02,CARD03,CARD04,CARD05                                                                                       ');
                     Sql.Add('         ,FUND1,FUND2,FUND3                                                                                                                   ');
                     Sql.Add(' FROM GBYRADJMT AA,                                                                                                              ');
                     Sql.Add(' (SELECT C.ID ,SUM(INSUR01) INSUR01,SUM(INSUR02) INSUR02 FROM (                                                           ');
                     Sql.Add(' SELECT A.ID,                                                                                                             ');
                     Sql.Add('     CASE WHEN ISNULL(RTRIM(DIS_CLS),''N'') = ''Y'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR01,                                     ');
                     Sql.Add('     CASE WHEN ISNULL(RTRIM(DIS_CLS),''N'') = ''N'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR02                                      ');
                     Sql.Add(' FROM GBYRADJT_INSUR A, GBYFAMLLY B                                                                                       ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
                     Sql.Add(' GROUP BY A.ID, ISNULL(RTRIM(DIS_CLS),''N'')) C                                                                                 ');
                     Sql.Add(' GROUP BY C.ID ) BB,                                                                                                      ');
                     Sql.Add(' (                                                                                                                         ');
             ///2010.02.05 65세이상자들의 의료비 공제때문에 추가 -start
                     Sql.Add('SELECT A.ID,                                                                                                                                             ');
                     Sql.Add('       sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_YN),''N'') =''Y'') or (ISNULL(RTRIM(B.OLD_SPRT2_YN),''N'') =''Y'') or                                    ');
                     Sql.Add('                       (ISNULL(RTRIM(B.CRIPPLE_YN),''N'') =''Y'') or (B.FAMLY_CD =''01'') or (A.SIX =''Y'')) then A.ADJ_AMT else 0 end  ) MEDI01 ,       ');
                     Sql.Add('       sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_YN),''N'') <> ''Y'') and (ISNULL(RTRIM(B.OLD_SPRT2_YN),''N'') <>''Y'') and                               ');
                     Sql.Add('                       (ISNULL(RTRIM(B.CRIPPLE_YN),''N'') <> ''Y'') and (B.FAMLY_CD <> ''01'') and (A.SIX <>''Y'')) then A.ADJ_AMT else 0 end ) MEDI02   ');
                     Sql.Add(' FROM                                                                                                                                                    ');
                     Sql.Add(' (                                                                                                                                                       ');
                     Sql.Add(' SELECT ID,ADJMT_YR,SSN,SUM(ADJ_AMT) ADJ_AMT                                                                                                             ');
                     Sql.Add('      , case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and                                                                                 ');
                     Sql.Add('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''                                                  ');
                     Sql.Add('                    else ''N'' end SIX                                                                                                                   ');
                     Sql.Add(' FROM GBYRADJT_MEDI                                                                                                                                      ');
                     Sql.Add(' where ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     Sql.Add(' GROUP BY ID,ADJMT_YR,SSN                                                                                                                                ');
                     Sql.Add('     ,  case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and                                                                                 ');
                     Sql.Add('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''                                                  ');
                     Sql.Add('                    else ''N'' end                                                                                                                       ');
                     Sql.Add('      ) A, GBYFAMLLY B                                                                                                                                   ');
                     Sql.Add(' WHERE  A.SSN *= B.SSN                                                                                                                                   ');
                     Sql.Add(' AND ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     Sql.Add(' AND A.ADJMT_YR *= B.YEAR                                                                                                                               ');
                     Sql.Add(' AND A.ID *= B.ID                                                                                                                                       ');
                     Sql.Add('group by A.ID   ) CC,                                                                                                                                          ');
               ///2010.02.05 65세이상자들의 의료비 공제때문에 추가 -end
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,SUM(EDUC01) EDUC01,SUM(EDUC02) EDUC02,SUM(EDUC03) EDUC03,SUM(EDUC04) EDUC04,SUM(EDUC05) EDUC05 FROM (          ');
                     Sql.Add(' SELECT A.ID,SUM(ADJ_AMT) EDUC01, 0 EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') = ''01'') -- 본인                                                                               ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, SUM(ADJ_AMT) EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'' AND EDU_CLS = ''06'') -- 유아                                                           ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,SUM(ADJ_AMT) EDUC03,0 EDUC04, 0 EDUC05                                                    ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
                     Sql.Add(' AND (EDU_CLS = ''03'' OR EDU_CLS = ''04'' OR EDU_CLS = ''05'')                                                                 ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC03, SUM(ADJ_AMT) EDUC04, 0 EDUC05                                                   ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
                     Sql.Add(' AND (EDU_CLS = ''02'') --대학                                                                                              ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC04, 0 K4,SUM(ADJ_AMT) EDUC05                                                        ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
                     Sql.Add(' AND (EDU_CLS = ''07'') --특수,                                                                                             ');
                     Sql.Add(' GROUP BY A.ID) A  GROUP BY ID ) DD,                                                                                      ');
                     Sql.Add(' (                                    /*주택청약종합저축*/      /*청약저축*/                /*근로자주택마련저축*/        ');
                     Sql.Add(' SELECT ID,/*SUM(STOC_INST1) HFUND01*/SUM(STOC_HLSA1) HFUND01 ,  SUM(STOC_INST2) HFUND02,  SUM(STOC_INST3) HFUND03,       ');
                     Sql.Add('        /*장기주택마련저축+장기주택마련저축1*/            /*주택임차차입원리금상환(대출기관)*/ /*주택취득 차입금 원리금상환*/ ');
                     Sql.Add('          SUM(STOC_SAVE1 + isnull(STOC_SAVE11,0)) HFUND04,  SUM(STOC_SAVE2) HFUND05,  SUM(STOC_SAVE3)  HFUND06,           ');
                     Sql.Add('        /*이자상환(10년)*/      /*이자상환(15년)*/     /*이자상환(30년)*/              /*월세*/                           ');
                     Sql.Add('       SUM(STOC_HSAV2) HFUND07,SUM(STOC_HSAV1) HFUND08,SUM(STOC_HSAV4) HFUND09 ,  SUM(STOC_HSAV3) HFUND10                 ');
                     Sql.Add(' FROM GBYRADJT_HFUND                                                                                                      ');
                     Sql.Add(' WHERE ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' GROUP BY ID ) EE,                                                                                                        ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,CASE WHEN SUM(GIFT20) > 100000 THEN (SUM(GIFT20) - 100000) + SUM(GIFT10) ELSE SUM(GIFT10) END GIFT10, ');
                     Sql.Add('        CASE WHEN SUM(GIFT20) > 100000 THEN 100000 ELSE SUM(GIFT20) END GIFT20, SUM(GIFT21) GIFT21,');
                     Sql.Add('        SUM(GIFT30) GIFT30,SUM(GIFT40) GIFT40,SUM(GIFT41) GIFT41,SUM(GIFT42) GIFT42                                              ');
                     Sql.Add(' FROM (                                                                                                                   ');
                     Sql.Add(' SELECT ID,GIFT_CLS,                                                                                                      ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''10'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT10,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''20'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT20,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''21'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT21,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''30'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT30,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''40'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT40,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''41'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT41,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''42'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT42                                                    ');
                     Sql.Add(' FROM GBYRADJT_MGIFT                                                                                                      ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' GROUP BY ID,GIFT_CLS ) A  GROUP BY ID ) FF,                                                                              ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,(SUM(ADJMT_MQTY + ADJMT_DQTY + ADJMT_HQTY) * 1000000) HMOVE FROM GBYRADJT_HMOV ');
                     Sql.Add(' WHERE 1   =  1  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add('   GROUP BY ID    ) GG,                              ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,                                                                                                               ');
                     Sql.Add(' SUM(EMP_SAV1 + EMP_SAV2 + EMP_SAV3) PEMP01,                                                                              ');
                     Sql.Add(' SUM(EMP_ESA1 + EMP_ESA2 + EMP_ESA3) PEMP02,                                                                              ');
                     Sql.Add(' SUM(EMP_INV1 + EMP_INV2 + EMP_INV3) PEMP03                                                                               ');
                     Sql.Add(' FROM GBYRADJT_PEMP                                                                                                       ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' GROUP BY ID ) HH,                                                                                                        ');

                     ///2010.02.05 주식형펀드 추가  -start
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,                                                                                                               ');
                     Sql.Add(' (FUND_INST1 +FUND_INST11+FUND_INST12+FUND_INST13+FUND_INST14) FUND1,/*1년차*/  ');
                     Sql.Add(' (FUND_INST2 +FUND_INST21+FUND_INST22+FUND_INST23+FUND_INST24) FUND2,/*2년차*/  ');
                     Sql.Add(' (FUND_INST3 +FUND_INST31+FUND_INST32+FUND_INST33+FUND_INST34) FUND3 /*3년차*/  ');
                     Sql.Add(' FROM GBYRADJT_FUND                                                                                                       ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add('  ) FD,                                                                                                        ');
                     ///2010.02.05 주식형펀드 추가   -end
                      Sql.Add(' (SELECT C.ID ,SUM(CARD01) CARD01,SUM(CARD02) CARD02,SUM(CARD03) CARD03 ,SUM(CARD04) CARD04 ,SUM(CARD05) CARD05           ');
                      Sql.Add(' FROM (SELECT A.ID,                                                                                                       ');
                      Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') < ''A0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD01,                             ');
                      Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') in ( ''A0'',''B0'')  THEN SUM(ADJMT_AMT) ELSE 0 END CARD02,  0 CARD03 ,     ');
                      Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''C0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD04,                             ');
                      Sql.Add('     CASE WHEN ISNULL(RTRIM(CARD_CLS),''99'') = ''D0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD05                              ');
                      Sql.Add(' FROM GBYRADJT_CARD A, GBYFAMLLY B                                                                                        ');
                      Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                      Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                      if Trim(ed_ID.Text) <> '' then
                         Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                      Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                      Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
                      Sql.Add(' GROUP BY A.ID, ISNULL(RTRIM(CARD_CLS),''99'')                                                                                     ');
                      Sql.Add(' ) C GROUP BY C.ID ) II                                                                                                   ');
                     Sql.Add(' WHERE 1 = 1                                                                                                              ');
                     Sql.Add(' AND AA.ADJMT_DT LIKE ' + QuotedStr(s_YMD) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND AA.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     if rg_Jobtype1.ItemIndex <> 0 then
                        Sql.Add(' AND AA.JOBTYPE1_CD = ' + QuotedStr(IntToStr(rg_Jobtype1.ItemIndex)) + ' ');
                     Sql.Add(' AND AA.ID *= BB.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= CC.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= DD.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= EE.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= FF.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= GG.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= HH.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= II.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= FD.ID                                                                                                     ');

                     if Index_String <> '' then
                        CDSET1.Sql.Add('ORDER BY ' + Index_String);

                     memo1.Text := CDSET1.Sql.text;
                     Open;
                  end;

                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     Exit;
                  end;
               end;

               with GB5210RN.CDSet1 do
               begin
                  First;
                  DisableControls;
                  iRow := 1;
                  Cnt := 1;

                  for iCol := 0 to FieldCount - 1 do
                  begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                     if (Fields[iCol].tag = 0) then
                     begin
                        // Title
                        AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                        Inc(Cnt);
                     end;
                  end;
                  iRow := 2;

                  First;
                  while not EOF do
                  begin
                     Cnt := 1;
                     for iCol := 0 to FieldCount - 1 do
                     begin
                        if (Fields[iCol].tag <> 0) then
                        begin
                           Continue;
                        end;

                        if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                           AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                        else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0)
                           then
                           AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' +
                              Copy(Fields[iCol].AsString, 7, 7))
                        else
                           AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                        Inc(Cnt);

                     end;
                     Next;
                     iRow := iRow + 1; //다음 row로 이동
                  end;
               end; //with
            end;
      end;
   finally
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;

{//2012.02.01까지 사용본 -start
 case rg_Print_Sel.ItemIndex of
         1:
            begin
               // 연말정산용 공제자료 금액 명세서
               GB5210R := TGB5210R.Create(Application);
               GB5210R.QuickRep1.PreviewInitialState := wsMaximized;
               with GB5210R do
               begin
                  CDSET1.Active := False;
                  with CDSET1 do
                  begin
                     Sql.Clear;
                     Sql.Add(' SELECT AA.ID,AA.JOBTYPE_CD,AA.NM,AA.SSN,AA.JOBTYPE1_CD,AA.POSRK_CD,AA.PYSTEP,AA.COST_UNT_CD,AA.IN_HOSPI_DT,AA.WOMAN_CHK, ');
                     Sql.Add('        AA.SPSE_VAL,AA.SPRT_VAL,AA.MATE_VAL, AA.OLD70_VAL,AA.CHILD_VAL_ADD,AA.CHILDBIRTH_VAL,AA.CHILD_VAL,BB.INSUR01,BB.INSUR02,                ');
//2010.02.04원본      Sql.Add('        AA.SPSE_VAL,AA.SPRT_VAL,AA.MATE_VAL,AA.OLD60_VAL, AA.OLD70_VAL,AA.CHILD_VAL,BB.INSUR01,BB.INSUR02,                ');
                     Sql.Add('        MEDI01,MEDI02,EDUC01,EDUC02,EDUC03,EDUC04,EDUC05,                                                                 ');
                     Sql.Add('        HFUND01,HFUND02,HFUND03,HFUND04,HFUND05,HFUND06,HFUND07,                                                          ');
                     Sql.Add('        GIFT10,GIFT20,GIFT21,GIFT30,GIFT40,GIFT41,GIFT42,                                                                 ');
                     Sql.Add('        HMOVE,PEMP01,PEMP02,PEMP03,                                                                                       ');
                     Sql.Add('        CARD01,CARD02,CARD03,CARD04,CARD05                                                                                ');
                     Sql.Add(' FROM GBYRADJMT AA,                                                                                                        ');
                     Sql.Add(' (SELECT C.ID ,SUM(INSUR01) INSUR01,SUM(INSUR02) INSUR02 FROM (                                                           ');
                     Sql.Add(' SELECT A.ID,                                                                                                             ');
                     Sql.Add('     CASE WHEN ISNULL(CRIPPLE_YN,''N'') = ''Y'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR01,                                     ');
                     Sql.Add('     CASE WHEN ISNULL(CRIPPLE_YN,''N'') = ''N'' THEN SUM(ADJ_AMT) ELSE 0 END INSUR02                                      ');
                     Sql.Add(' FROM GBYRADJT_INSUR A, GBYFAMLLY B                                                                                       ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
                     Sql.Add(' GROUP BY A.ID, ISNULL(CRIPPLE_YN,''N'')) C                                                                                 ');
                     Sql.Add(' GROUP BY C.ID ) BB,                                                                                                      ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,SUM(MEDI01) MEDI01,SUM(MEDI02) MEDI02 FROM (                                                                   ');
                     Sql.Add(' SELECT A.ID,SUM(ADJ_AMT) MEDI01, 0 MEDI02                                                                                ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_MEDI B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(OLD_SPRT1_YN,''N'') = ''Y'' OR ISNULL(OLD_SPRT2_YN,''N'') = ''Y'' OR FAMLY_CD = ''01'')                                ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 MEDI01, SUM(ADJ_AMT) MEDI02                                                                                ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_MEDI B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(OLD_SPRT1_YN,''N'') <> ''Y'' AND ISNULL(OLD_SPRT2_YN,''N'') <> ''Y'' AND FAMLY_CD <> ''01'')                           ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' ) A  GROUP BY ID ) CC,                                                                                                   ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,SUM(EDUC01) EDUC01,SUM(EDUC02) EDUC02,SUM(EDUC03) EDUC03,SUM(EDUC04) EDUC04,SUM(EDUC05) EDUC05 FROM (          ');
                     Sql.Add(' SELECT A.ID,SUM(ADJ_AMT) EDUC01, 0 EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') = ''01'') -- 본인                                                                               ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, SUM(ADJ_AMT) EDUC02,0 EDUC03,0 EDUC04, 0 EDUC05                                                    ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'' AND EDU_CLS = ''06'') -- 유아                                                           ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,SUM(ADJ_AMT) EDUC03,0 EDUC04, 0 EDUC05                                                    ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
                     Sql.Add(' AND (EDU_CLS = ''03'' OR EDU_CLS = ''04'' OR EDU_CLS = ''05'')                                                                 ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC03, SUM(ADJ_AMT) EDUC04, 0 EDUC05                                                   ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
                     Sql.Add(' AND (EDU_CLS = ''02'') --대학                                                                                              ');
                     Sql.Add(' GROUP BY A.ID                                                                                                            ');
                     Sql.Add(' UNION ALL                                                                                                                ');
                     Sql.Add(' SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC04, 0 K4,SUM(ADJ_AMT) EDUC05                                                        ');
                     Sql.Add(' FROM GBYFAMLLY A,GBYRADJT_EDUC B                                                                                         ');
                     Sql.Add(' WHERE A.SSN = B.SSN                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR = YEAR                                                                                                      ');
                     Sql.Add(' AND ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND (ISNULL(FAMLY_CD,''00'') <> ''01'')                                                                                      ');
                     Sql.Add(' AND (EDU_CLS = ''07'') --특수,                                                                                             ');
                     Sql.Add(' GROUP BY A.ID) A  GROUP BY ID ) DD,                                                                                      ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,SUM(STOC_INST1) HFUND01,  SUM(STOC_INST2) HFUND02,  SUM(STOC_INST3) HFUND03,                                   ');
                     Sql.Add('          SUM(STOC_SAVE1) HFUND04,  SUM(STOC_SAVE2) HFUND05,  SUM(STOC_SAVE3)  HFUND06,                                   ');
                     Sql.Add('          SUM(STOC_HSAV1 + STOC_HSAV2) HFUND07                                                                            ');
                     Sql.Add(' FROM GBYRADJT_HFUND                                                                                                      ');
                     Sql.Add(' WHERE ADJMT_YR  LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' GROUP BY ID ) EE,                                                                                                        ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,CASE WHEN SUM(GIFT20) > 100000 THEN (SUM(GIFT20) - 100000) + SUM(GIFT10) ELSE SUM(GIFT10) END GIFT10, ');
                     Sql.Add('        CASE WHEN SUM(GIFT20) > 100000 THEN 100000 ELSE SUM(GIFT20) END GIFT20, SUM(GIFT21) GIFT21,');
                     Sql.Add('        SUM(GIFT30) GIFT30,SUM(GIFT40) GIFT40,SUM(GIFT41) GIFT41,SUM(GIFT42) GIFT42                                              ');
                     Sql.Add(' FROM (                                                                                                                   ');
                     Sql.Add(' SELECT ID,GIFT_CLS,                                                                                                      ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''10'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT10,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''20'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT20,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''21'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT21,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''30'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT30,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''40'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT40,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''41'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT41,                                                   ');
                     Sql.Add('       CASE WHEN GIFT_CLS = ''42'' THEN SUM(ADJMT_AMT) ELSE 0 END GIFT42                                                    ');
                     Sql.Add(' FROM GBYRADJT_MGIFT                                                                                                      ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' GROUP BY ID,GIFT_CLS ) A  GROUP BY ID ) FF,                                                                              ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,(SUM(ADJMT_MQTY + ADJMT_DQTY + ADJMT_HQTY) * 1000000) HMOVE FROM GBYRADJT_HMOV ');
                     Sql.Add(' WHERE 1   =  1  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add('   GROUP BY ID    ) GG,                              ');
                     Sql.Add(' (                                                                                                                        ');
                     Sql.Add(' SELECT ID,                                                                                                               ');
                     Sql.Add(' SUM(EMP_SAV1 + EMP_SAV2 + EMP_SAV3) PEMP01,                                                                              ');
                     Sql.Add(' SUM(EMP_ESA1 + EMP_ESA2 + EMP_ESA3) PEMP02,                                                                              ');
                     Sql.Add(' SUM(EMP_INV1 + EMP_INV2 + EMP_INV3) PEMP03                                                                               ');
                     Sql.Add(' FROM GBYRADJT_PEMP                                                                                                       ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' GROUP BY ID ) HH,                                                                                                        ');
                     Sql.Add(' (SELECT C.ID ,SUM(CARD01) CARD01,SUM(CARD02) CARD02,SUM(CARD03) CARD03 ,SUM(CARD04) CARD04 ,SUM(CARD05) CARD05           ');
                     Sql.Add(' FROM (SELECT A.ID,                                                                                                       ');
                     Sql.Add('     CASE WHEN ISNULL(CARD_CLS,''99'') < ''A0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD01,                                        ');
                     Sql.Add('     CASE WHEN ISNULL(CARD_CLS,''99'') = ''A0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD02,                                        ');
                     Sql.Add('     CASE WHEN ISNULL(CARD_CLS,''99'') = ''B0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD03,                                        ');
                     Sql.Add('     CASE WHEN ISNULL(CARD_CLS,''99'') = ''C0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD04,                                        ');
                     Sql.Add('     CASE WHEN ISNULL(CARD_CLS,''99'') = ''D0'' THEN SUM(ADJMT_AMT) ELSE 0 END CARD05                                         ');
                     Sql.Add(' FROM GBYRADJT_CARD A, GBYFAMLLY B                                                                                        ');
                     Sql.Add(' WHERE ADJMT_YR LIKE ' + QuotedStr(syyyy) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND A.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     Sql.Add(' AND A.ID = B.ID                                                                                                          ');
                     Sql.Add(' AND A.SSN = B.SSN                                                                                                        ');
                     Sql.Add(' GROUP BY A.ID, ISNULL(CARD_CLS,''99'')                                                                                     ');
                     Sql.Add(' ) C GROUP BY C.ID ) II                                                                                                   ');
                     Sql.Add('                                                                                                                          ');
                     Sql.Add(' WHERE 1 = 1                                                                                                              ');
                     Sql.Add(' AND AA.ADJMT_DT LIKE ' + QuotedStr(s_YMD) + '  ');
                     if Trim(ed_ID.Text) <> '' then
                        Sql.Add(' AND AA.ID = ' + QuotedStr(ed_ID.Text) + '  ');
                     if rg_Jobtype1.ItemIndex <> 0 then
                        Sql.Add(' AND AA.JOBTYPE1_CD = ' + QuotedStr(IntToStr(rg_Jobtype1.ItemIndex)) + ' ');
                     Sql.Add(' AND AA.ID *= BB.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= CC.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= DD.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= EE.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= FF.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= GG.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= HH.ID                                                                                                       ');
                     Sql.Add(' AND AA.ID *= II.ID                                                                                                       ');

                     if Index_String <> '' then
                        CDSET1.Sql.Add('ORDER BY ' + Index_String);

                     memo1.Text := CDSET1.Sql.text;
                     Open;
                  end;

                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     Exit;
                  end;
               end;

               with GB5210R.CDSet1 do
               begin
                  First;
                  DisableControls;
                  iRow := 1;
                  Cnt := 1;

                  for iCol := 0 to FieldCount - 1 do
                  begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                     if (Fields[iCol].tag = 0) then
                     begin
                        // Title
                        AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                        Inc(Cnt);
                     end;
                  end;
                  iRow := 2;

                  First;
                  while not EOF do
                  begin
                     Cnt := 1;
                     for iCol := 0 to FieldCount - 1 do
                     begin
                        if (Fields[iCol].tag <> 0) then
                        begin
                           Continue;
                        end;

                        if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                           AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                        else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0)
                           then
                           AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' +
                              Copy(Fields[iCol].AsString, 7, 7))
                        else
                           AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                        Inc(Cnt);

                     end;
                     Next;
                     iRow := iRow + 1; //다음 row로 이동
                  end;
               end; //with
            end;
      end;
   finally
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;
//2012.02.01까지 사용본 -end}
end;

procedure TGB5210S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Memo1.Visible then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

end.

