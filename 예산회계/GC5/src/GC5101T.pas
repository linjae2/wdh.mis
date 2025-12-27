unit GC5101T;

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
   StdCtrls,
   ExtCtrls,
   DBCtrls,
   Buttons,
   ComCtrls,
   Variants,
   DB,
   ADODB,
   Grids,
   DBGrids;

type
   TGC5101S = class(TForm)
      Panel2: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      Label4: TLabel;
      Bevel1: TBevel;
      UpDown1: TUpDown;
      pn_date: TPanel;
      Label1: TLabel;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      Label7: TLabel;
      ed_YR: TEdit;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct_cd: TDBLookupComboBox;
      BitBtn2: TBitBtn;
      BitBtn1: TBitBtn;
      Label9: TLabel;
      combx_levl: TComboBox;
      pn_MM: TPanel;
      Label6: TLabel;
      Label8: TLabel;
      ed_FromMM: TEdit;
      UpDown2: TUpDown;
      UpDown3: TUpDown;
      ed_ToMM: TEdit;
      Panel4: TPanel;
      CDSetTemp: TADOQuery;
      Panel3: TPanel;
      bbt_print: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_Excel: TBitBtn;
      Panel1: TPanel;
      rdg_RepKbn: TRadioGroup;
      cb_rptkind: TComboBox;
      Label10: TLabel;
      bbtnDateSelector: TBitBtn;
      CDSetTempDSDesigner: TStringField;
      CDSetTempDSDesigner2: TStringField;
      CDSetTempDSDesigner3: TStringField;
      CDSetTempDSDesigner4: TStringField;
      CDSetTempDSDesigner5: TStringField;
      CDSetTempDSDesigner6: TStringField;
      CDSetTempDSDesigner7: TStringField;
      CDSetTempDSDesigner8: TStringField;
      CDSetTempDSDesigner9: TStringField;
      CDSetTempDSDesigner10: TBCDField;
      CDSetTempDSDesigner11: TBCDField;
      CDSetTempDSDesigner12: TBCDField;
      CDSetTempDSDesigner13: TBCDField;
      CDSetTempDSDesigner1: TBCDField;
      CDSetTempDSDesigner22: TBCDField;
      CDSetTempDSDesigner32: TBCDField;
      CDSetTempDSDesigner42: TBCDField;
      CDSetTempDSDesigner14: TBCDField;
      CDSetTempDSDesigner15: TBCDField;
      CDSetTempDSDesigner23: TBCDField;
      CDSetTempDSDesigner33: TBCDField;
      CDSetTempDSDesigner43: TBCDField;
      CDSetTempDSDesigner16: TBCDField;
      CDSetTempField: TStringField;
      CDSetAcctLevel: TADOQuery;
      CDSetAcctLevelKWAN: TStringField;
      CDSetAcctLevelHANG: TStringField;
      CDSetAcctLevelMOK: TStringField;
      CDSetAcctLevelSEMOK: TStringField;
      CDSetTempStringField: TStringField;
      CDSetTempStringField2: TStringField;
      CDSetAcctLevelBOJO: TStringField;
      CDSetAcctLevelACCT_CD: TStringField;
      CDSetTempDSDesigner17: TStringField;
      procedure bbt_printClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure rdg_RepKbnClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure ed_YRChange(Sender: TObject);
      procedure dblcombx_Bud_CdClick(Sender: TObject);
      procedure ed_AcctEnter(Sender: TObject);
      procedure ed_AcctExit(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      fQUARTER_S, fQUARTER_E: string;

      function pc_ExportDataQuery_1(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep: string): Integer;

      procedure SetQuarter;
      procedure ExcelExport(CDSet: TADOQuery);
   public
   end;

var
   GC5101S: TGC5101S;

implementation

uses GCCommon,
   mUtils,
   GC5100T1,
   GC5110T1,
   GC5320T1,
   GC5220T1,
   GC5330T2,
   GC5330T1,
   GC5100T5,
   GC5100T4,
   GC5220T6,
   GC7DMT,
   GC9003T1,
   GC9002T1,
   GC5220T9,
   GC5100T7,
   GC5100T2,
   GC5100T8,
   GC5100T9;

{$R *.DFM}

procedure TGC5101S.ExcelExport(CDSet: TADOQuery);
begin
   if not CDSet.Active or (CDSet.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet);
end;

function TGC5101S.pc_ExportDataQuery_1(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep: string): Integer;
begin
   Result := 0;
   st_Budseq := Trim(st_Budseq) + '%';
   st_CostUnit := Trim(st_CostUnit) + '%';
   st_Acctcd := Trim(st_Acctcd) + '%';
   st_Budcd := Trim(st_Budcd) + '%';
   st_ActStep := Trim(st_ActStep) + '%';

   with Self.CDSetTemp do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT '
         + '         C.HOSPI                                           [사업장]      , ' + #13
         + '         C.BUD_CD                                          [편성구분]    , ' + #13
         + '         C.ACCT_CD                                         [계정코드]    , ' + #13
         + '         C.ACCT_CD   + '' '' + CHAR(10) +  A.ACCT_NM       [계정과목]    , ' + #13
         + '         C.COST_UNT  + CHAR(10) +  D.DEPT_NM               [부서]        , ' + #13
         + '         CONVERT(VARCHAR(4), C.BUD_SEQNO)                  [일련번호]    , ' + #13
         + '         ISNULL(C.COMMENTS,'''')                           [내역]        , ' + #13
         + '         ISNULL(C.PRE_COMMENTS,'''')                       [전년도 내역] , ' + #13
         + '         ISNULL(C.CHG_RSN,'''')                            [증감사유]    , ' + #13
         + '         ISNULL(C.CTRL_RSN,'''')                           [조정사유]    , ' + #13
         + '         FLOOR(ISNULL(C.PRE_ALLO_MONY /1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) [전년도 요구예산]      , ' + #13
         + '         FLOOR(ISNULL(C.REQ_MONY /1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)      [요구예산]             , ' + #13
         + '         FLOOR(ISNULL(C.CTRL_MONY/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)      [조정예산]  , ' + #13
         + '         FLOOR(ISNULL(C.ALLO_MONY/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)      [배정예산]  , ' + #13
         + '         FLOOR(ISNULL(C.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [1분기요구] , ' + #13
         + '         FLOOR(ISNULL(C.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [2분기요구] , ' + #13
         + '         FLOOR(ISNULL(C.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [3분기요구] , ' + #13
         + '         FLOOR(ISNULL(C.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [4분기요구] , ' + #13
         + '         FLOOR(ISNULL(B.BASE_BUD/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)       [기본예산]  , ' + #13
         + '         FLOOR(ISNULL(B.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [1분기배정] , ' + #13
         + '         FLOOR(ISNULL(B.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [2분기배정] , ' + #13
         + '         FLOOR(ISNULL(B.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [3분기배정] , ' + #13
         + '         FLOOR(ISNULL(B.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [4분기배정] , ' + #13
         + '         FLOOR(ISNULL(B.Q5/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END)             [수시배정]    ' + #13
         + '    FROM GCCACCTT A, CCDEPART D, ' + #13
         + '        (SELECT COST_UNT                    COST_UNT  , ' + #13
         + '                ACCT_CD                     ACCT_CD   , ' + #13
         + '                HOSPI                       HOSPI     , ' + #13
         + '                BUD_CD                      BUD_CD    , ' + #13
         + '                BUD_SEQNO                   BUD_SEQNO , ' + #13
         + '                SUM(ISNULL(BASE_BUD,0))     BASE_BUD  , ' + #13
         + '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 1  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q1, ' + #13
         + '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 4  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q2, ' + #13
         + '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 7  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q3, ' + #13
         + '                SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 10 THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q4, ' + #13
         + '                SUM(CASE FIS_MONTH WHEN ''99'' THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q5 ' + #13
         + '           FROM GCBGEXTT ' + #13
         + '          WHERE FIS_YR     = ''' + st_Yr + ''' ' + #13
         + '           AND COST_UNT LIKE ''' + st_CostUnit + ''' ' + #13
         + '           AND ACCT_CD  LIKE ''' + st_Acctcd + ''' ' + #13
         + '           AND BUD_CD   LIKE ''' + st_Budcd + ''' ' + #13
         + '          GROUP BY FIS_YR,COST_UNT,ACCT_CD,BUD_CD,BUD_SEQNO,HOSPI ) B, ' + #13
         + '        (SELECT COST_UNT        COST_UNT  , ' + #13
         + '                ACCT_CD         ACCT_CD   , ' + #13
         + '    	          HOSPI           HOSPI     , ' + #13
         + '                BUD_CD          BUD_CD    , ' + #13
         + '                BUD_SEQNO       BUD_SEQNO , ' + #13
         + '                MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN COMMENTS  ELSE null       END)    COMMENTS, ' + #13
         + '                MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN null      ELSE COMMENTS   END)    PRE_COMMENTS, ' + #13
         + '                MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN CHG_RSN   ELSE null       END)    CHG_RSN , ' + #13
         + '                MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN CTRL_RSN  ELSE null       END)    CTRL_RSN, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(REQ_MONY,0)  ELSE 0 END)   REQ_MONY, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(CTRL_MONY,0) ELSE 0 END)   CTRL_MONY, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN (CASE ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(ALLO_MONY,0) END) ELSE 0 END) ALLO_MONY, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN 0 ELSE (CASE ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(ALLO_MONY,0) END )END) PRE_ALLO_MONY, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q1,0) ELSE 0 END)  Q1, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q2,0) ELSE 0 END)  Q2, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q3,0) ELSE 0 END)  Q3, ' + #13
         + '                SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q4,0) ELSE 0 END)  Q4 ' + #13
         + '           FROM GCBGBGTT  A ' + #13
         + '          WHERE FIS_YR    IN (''' + st_Yr + ''', ''' + intTostr(strToint(st_Yr) - 1) + ''' ) ' + #13
         + '           AND COST_UNT  LIKE  ''' + st_CostUnit + ''' ' + #13
         + '           AND ACCT_CD   LIKE  ''' + st_Acctcd + ''' ' + #13
         + '           AND ACT_STEP  LIKE  ''' + st_ActStep + ''' ' + #13
         + '           AND BUD_CD    LIKE  ''' + st_Budcd + ''' ' + #13
         + '            AND COST_UNT IN (SELECT COST_UNT FROM GCBGBGTT WHERE FIS_YR IN( ''' + st_Yr + ''',''' + intTostr(strToint(st_Yr) - 1) + ''')) ' + #13
         + '          GROUP BY COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO, HOSPI ) C ' + #13
         + '  WHERE C.COST_UNT  *= B.COST_UNT ' + #13
         + '    AND C.ACCT_CD   *= B.ACCT_CD ' + #13
         + '    AND C.HOSPI     *= B.HOSPI ' + #13
         + '    AND C.BUD_CD    *= B.BUD_CD ' + #13
         + '    AND C.BUD_SEQNO *= B.BUD_SEQNO ' + #13
         + '    AND C.ACCT_CD    = A.ACCT_CD ' + #13
         + '    AND C.COST_UNT    *= D.DEPT_CD ' + #13
         + ' UNION ALL ' + #13
         + ' SELECT ' + #13
         + '       DD.HOSPI, DD.BUD_CD, DD.ACCT_CD, DD.ACCT_CD + '' '' + CHAR(10) + C.ACCT_NM ACCT_CDNM, ' + #13
         + '       DD.COST_UNT+ CHAR(10) + D.DEPT_NM   COST_UNT, ' + #13
         + '          ''9''             BUD_SEQNO, ' + #13
         + '          MAX(COMMENTS), ' + #13
         + '          MAX(PRE_COMMENTS), ' + #13
         + '          MAX(CHG_RSN), ' + #13
         + '          ''''              CTRL_RSN , ' + #13
         + '          SUM(DETAIL_PRE_ALLO_MONY), ' + #13
         + '          SUM(DETAIL_REQ_MONY), ' + #13
         + '          0 CTRL_MONY, ' + #13
         + '          0 ALLO_MONY, ' + #13
         + '          0 REQ_Q1   , ' + #13
         + '          0 REQ_Q2   , ' + #13
         + '          0 REQ_Q3   , ' + #13
         + '          0 REQ_Q4   , ' + #13
         + '          0 BASE_BUD , ' + #13
         + '          0 ALLO_Q1  , ' + #13
         + '          0 ALLO_Q2  , ' + #13
         + '          0 ALLO_Q3  , ' + #13
         + '          0 ALLO_Q4  , ' + #13
         + '          0 ALLO_Q5 ' + #13
         + ' FROM ( ' + #13
         + 'SELECT ISNULL(A.HOSPI,M.HOSPI)            HOSPI, ' + #13
         + '       ISNULL(A.BUD_CD,M.BUD_CD)          BUD_CD, ' + #13
         + '       ISNULL(A.ACCT_CD,M.ACCT_CD)        ACCT_CD, ' + #13
         + '       ISNULL(A.COST_UNT,M.COST_UNT)      COST_UNT, ' + #13
         + '       ISNULL(A.SEQNO,1)                  SEQNO, ' + #13
         + '       ISNULL(A.COMMENTS,'''')      PRE_COMMENTS, ' + #13
         + '       ''''                                 COMMENTS, ' + #13
         + '       FLOOR(ISNULL(A.REQ_MONY,M.ALLO_MONY)/1000) ' + #13
         + '       * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)    DETAIL_PRE_ALLO_MONY, ' + #13
         + '       0                                  DETAIL_REQ_MONY, ' + #13
         + '       ''''                                 CHG_RSN ' + #13
         + '  FROM GCBGBGTT M, GCBGBGDT A, GCCACCTT C ' + #13
         + ' WHERE M.FIS_YR    = ''' + intTostr(strToint(st_Yr) - 1) + ''' ' + #13
         + '   AND M.COST_UNT  LIKE ''' + st_CostUnit + '''          ' + #13
         + '   AND M.ACCT_CD   LIKE ''' + st_Acctcd + '''          ' + #13
         + '   AND M.BUD_CD    LIKE ''' + st_Budcd + '''          ' + #13
         + '   AND M.FIS_YR *= A.FIS_YR ' + #13
         + '   AND M.HOSPI *= A.HOSPI ' + #13
         + '   AND M.COST_UNT *= A.COST_UNT ' + #13
         + '   AND M.ACCT_CD *= A.ACCT_CD ' + #13
         + '   AND M.BUD_CD *= A.BUD_CD ' + #13
         + '   AND M.ACCT_CD *= A.ACCT_CD ' + #13
         + '   AND M.ACCT_CD *= C.ACCT_CD ' + #13
         + 'UNION ALL ' + #13
         + 'SELECT ISNULL(A.HOSPI,M.HOSPI)            HOSPI, ' + #13
         + '       ISNULL(A.BUD_CD,M.BUD_CD)          BUD_CD, ' + #13
         + '       ISNULL(A.ACCT_CD,M.ACCT_CD)        ACCT_CD, ' + #13
         + '       ISNULL(A.COST_UNT,M.COST_UNT)      COST_UNT, ' + #13
         + '       ISNULL(A.SEQNO,1)                  SEQNO, ' + #13
         + '       ''''                                 PRE_COMMENTS, ' + #13
         + '       ISNULL(A.COMMENTS,M.COMMENTS)      COMMENTS, ' + #13
         + '       0                                  DETAIL_PRE_ALLO_MONY, ' + #13
         + '       FLOOR(ISNULL(A.REQ_MONY,0)/1000) ' + #13
         + '       * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)    DETAIL_REQ_MONY, ' + #13
         + '       A.CHG_RSN                          CHG_RSN ' + #13
         + '  FROM GCBGBGTT M, GCBGBGDT A, GCCACCTT C ' + #13
         + ' WHERE M.FIS_YR    = ''' + st_Yr + ''' ' + #13
         + '   AND M.COST_UNT  LIKE ''' + st_CostUnit + '''          ' + #13
         + '   AND M.ACCT_CD   LIKE ''' + st_Acctcd + '''          ' + #13
         + '   AND M.BUD_CD    LIKE ''' + st_Budcd + '''          ' + #13
         + '   AND M.FIS_YR *= A.FIS_YR ' + #13
         + '   AND M.HOSPI *= A.HOSPI ' + #13
         + '   AND M.COST_UNT *= A.COST_UNT ' + #13
         + '   AND M.ACCT_CD *= A.ACCT_CD ' + #13
         + '   AND M.BUD_CD *= A.BUD_CD ' + #13
         + '   AND M.ACCT_CD *= A.ACCT_CD ' + #13
         + '   AND M.ACCT_CD *= C.ACCT_CD) DD, GCCACCTT C, CCDEPART D ' + #13
         + '    WHERE DD.ACCT_CD = C.ACCT_CD ' + #13
         + '    AND DD.COST_UNT *= D.DEPT_CD ' + #13
         + ' GROUP BY  DD.HOSPI, DD.BUD_CD, DD.ACCT_CD, C.ACCT_NM, DD.COST_UNT, D.DEPT_NM, DD.SEQNO ' + #13
         + ' ORDER BY 1, 2, 3, 4, 5, 6 ' + #13;

      SQLWriter(CDSetTemp);

      Open;
   end;

   Result := Self.CDSetTemp.RecordCount;
end;

procedure TGC5101S.bbt_printClick(Sender: TObject);
var
   wLevl: string;
   wExcel: Boolean;
begin
   try

      ed_FromMM.Text := FormatFloat('00', StrToint(ed_FromMM.Text));
      ed_ToMM.Text := FormatFloat('00', StrToint(ed_ToMM.Text));

      wExcel := (Sender = bbt_Excel);

      if rdg_RepKbn.ItemIndex = -1 then
      begin
         MessageDlg('출력 및 조회를 원하는 보고서 종류를 먼저 선택하십시오.   ', mtConfirmation, [mbOK], 0);
         Exit;
      end;

      ShowWait(001);
      Application.ProcessMessages;

      // 출력범위 (2004-12-09)
      wLevl := IntToStr(combx_levl.ItemIndex + 3);

      if (dblcombx_Bud_Cd.Visible) and (dblcombx_Bud_Cd.Enabled) and (dblcombx_Bud_Cd.KeyValue = null) or (dblcombx_Bud_Cd.KeyValue = '') then
      begin
         MessageDlgTimer('편성구분을 선택 입력하십시오.');
         dblcombx_Bud_Cd.SetFocus;
         Exit;
      end;

      case rdg_RepKbn.ItemIndex of
         0:
            begin                                 (* 연간기본예산 요구서 *)

               if wExcel then
               begin
                  if pc_ExportDataQuery_1(ed_YR.Text, '1',
                     ed_Dept.Text, ed_Acct.Text, VarToStr(dblcombx_bud_cd.KeyValue), '') > 0 then
                  begin
                     ExcelExport(Self.CDSetTemp);
                     Self.CDSetTemp.Close;
                  end;
               end
               else
               begin

                  case cb_rptkind.ItemIndex of
                     0:
                        begin
                           if not ASSIGNED(GC5100S5) then
                              GC5100S5 := TGC5100S5.Create(Application);
                           try
                              with GC5100S5 do
                              begin
                                 CDSet1.Close;
                                 if pc_Print_pro(ed_YR.Text, '1',
                                    ed_Dept.Text, ed_Acct.Text, VarToStr(dblcombx_bud_cd.KeyValue), '') > 0 then
                                 begin
                                    qrlbl_YR.Caption := ed_YR.Text;
                                    qrlbl_BudCDNM1.Caption := '예산편성 : ' + dblcombx_Bud_Cd.Text;
                                    //qrlbl_BudCDNM2.Caption := dblcombx_Bud_Cd.Text;
                                    HideWait;
                                    QuickRep1.PreviewModal;
                                 end
                                 else
                                    MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
                              end;
                           finally
                              GC5100S5.Free;
                              GC5100S5 := nil;
                           end;
                        end;
                     1:                           // 계정별
                        begin
                           if not ASSIGNED(GC5100S7) then
                              GC5100S7 := TGC5100S7.Create(Application);
                           try
                              with GC5100S7 do
                              begin
                                 CDSet1.Close;
                                 if pc_Print_pro(ed_YR.Text, '1',
                                    ed_Dept.Text, ed_Acct.Text, VarToStr(dblcombx_bud_cd.KeyValue), '', wLevl) > 0 then
                                 begin
                                    qrlbl_YR.Caption := ed_YR.Text;
                                    qrlbl_BudCDNM1.Caption := '예산편성 : ' + dblcombx_Bud_Cd.Text;
                                    //qrlbl_BudCDNM2.Caption := dblcombx_Bud_Cd.Text;
                                    HideWait;
                                    QuickRep1.PreviewModal;
                                 end
                                 else
                                    MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
                              end;
                           finally
                              GC5100S7.Free;
                              GC5100S7 := nil;
                           end;
                        end;
                     2:
                        begin
                           if not ASSIGNED(GC5100S9) then
                              GC5100S9 := TGC5100S9.Create(Application);
                           try
                              with GC5100S9 do
                              begin
                                 CDSet1.Close;
                                 if pc_Print_pro(ed_YR.Text, '1',
                                    ed_Dept.Text, ed_Acct.Text, VarToStr(dblcombx_bud_cd.KeyValue), '', wLevl) > 0 then
                                 begin
                                    qrlbl_YR.Caption := ed_YR.Text;
                                    qrlbl_BudCDNM1.Caption := '예산편성 : ' + dblcombx_Bud_Cd.Text;
                                    //qrlbl_BudCDNM2.Caption := dblcombx_Bud_Cd.Text;
                                    HideWait;
                                    QuickRep1.PreviewModal;
                                 end
                                 else
                                    MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
                              end;
                           finally
                              GC5100S9.Free;
                              GC5100S9 := nil;
                           end;
                        end;
                  end;                            // case

               end;
            end;

         1:
            begin                                 (* 분기예산 배정서 *)
               if not ASSIGNED(GC5110S1) then
                  GC5110S1 := TGC5110S1.Create(Application);
               with GC5110S1 do
               begin
                  if pc_MakeData(ed_YR.text, '1', ed_Dept.text,
                     VarToStr(dblcombx_bud_cd.KeyValue), ed_Acct.Text, '0', wLevl) > 0 then
                  begin
                     HideWait;
                     GC5110S1.QuickRep1.ReportTitle := ed_YR.text + '년도 분기별 예산 배정서';
                     if ed_Dept.Text = EmptyStr then
                        qrlbl_Dept.Caption := '(전체)'
                     else
                        qrlbl_dept.Caption := dblcombx_Dept.Text;

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end;
                  HideWait;
                  Application.ProcessMessages;
                  Free;
               end;
               GC5110S1 := nil;
            end;
         2:
            begin                                 (* 의료기기 도입진행내역서 *)
               if not ASSIGNED(GC5320S1) then
                  GC5320S1 := TGC5320S1.Create(Application);

               with GC5320S1 do
               begin
                  CDSet1.Close;
                  qrlbl_YR.Caption := ed_YR.Text;
                  pc_EquipMent_Display(CDSet1, ed_YR.Text, Trim(ed_Dept.Text));

                  SQLWriter(CDSet1);

                  CDSet1.Open;

                  if CDSet1.Eof then
                     MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
                  else
                  begin
                     BringToFront;
                     HideWait;

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        //QuickRep1.Preview;
                        QuickRep1.PreviewModal;
                  end;

                  Application.ProcessMessages;
                  Free;
               end;
               GC5320S1 := nil;
            end;
         3:
            begin                                 (* 의료기기 과별 현황 *)
               if not ASSIGNED(GC5330S2) then
                  GC5330S2 := TGC5330S2.Create(Application);
               with GC5330S2 do
               begin
                  CDSet1.Close;
                  qrlbl_term.Caption := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);

                  pc_EquipMent_BoyuDis(CDSet1, GetHospi(ed_Dept.Text), '', ed_Dept.Text,
                     DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), '', '');

                  SQLWriter(CDSet1);

                  CDSet1.Open;
                  if CDSet1.Eof then
                     MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
                  else
                  begin
                     BringToFront;
                     HideWait;
                     //                  GC5330S2.QRLabel54.Caption := dblcombx_hospi.Text;

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end;
                  Application.ProcessMessages;
                  Free;
               end;
               GC5330S2 := nil;
            end;

         4:
            begin                                 (* 장비 보유 현황 *)
               Application.CreateForm(TGC5330S1, GC5330S1);
               with GC5330S1 do
               begin
                  CDSet1.Close;
                  qrlbl_term.Caption := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);
                  pc_EquipMent_BoyuDis(CDSet1, GetHospi(ed_Dept.Text), '', ed_Dept.Text,
                     DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date), '', '');
                  CDSet1.Open;
                  if CDSet1.Eof then
                     MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0)
                  else
                  begin
                     BringToFront;
                     HideWait;
                     //                  GC5330S1.QRLabel54.Caption := dblcombx_hospi.Text;

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end;
                  Application.ProcessMessages;
                  Free;
               end;
               GC5330S1 := nil;
            end;
         5:
            begin                                 (* 연간예산 조정현황 *)

               if cb_rptkind.ItemIndex = 0 then
               begin

                  if not ASSIGNED(GC5100S1) then
                     GC5100S1 := TGC5100S1.Create(Application);

                  Screen.Cursor := crHourGlass;
                  try
                     with GC5100S1 do
                     begin
                        CDSet1.Close;
                        pc_Ceset1_pro(ed_YR.Text, '1', ed_Dept.Text,
                           ed_Acct.Text, '', VarToStr(dblcombx_bud_cd.KeyValue));

                        SQLWriter(CDSet1);

                        CDSet1.Open;
                        if not (CDSet1.Eof) then
                        begin
                           QuickRep1.ReportTitle := ed_YR.Text + '년도 부서별 예산조정현황';

                           BringToFront;
                           HideWait;

                           if wExcel then
                              ExcelExport(CDSet1)
                           else
                              QuickRep1.PreviewModal;
                        end
                        else
                           MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
                        Application.ProcessMessages;
                        Free;
                     end;
                  finally
                     Screen.Cursor := crDefault;
                     GC5100S1 := nil;
                  end;
               end
               else
               begin
                  if not ASSIGNED(GC5100S2) then
                     GC5100S2 := TGC5100S2.Create(Application);

                  Screen.Cursor := crHourGlass;
                  try
                     with GC5100S2 do
                     begin
                        CDSet1.Close;
                        pc_Ceset1_pro(ed_YR.Text, '1', ed_Dept.Text,
                           ed_Acct.Text, '', VarToStr(dblcombx_bud_cd.KeyValue));

                        SQLWriter(CDSet1);

                        CDSet1.Open;
                        if not (CDSet1.Eof) then
                        begin
                           QuickRep1.ReportTitle := ed_YR.Text + '년도 계정별 예산조정현황';

                           BringToFront;
                           HideWait;

                           if wExcel then
                              ExcelExport(CDSet1)
                           else
                              QuickRep1.PreviewModal;
                        end
                        else
                           MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
                        Application.ProcessMessages;
                        Free;
                     end;
                  finally
                     Screen.Cursor := crDefault;
                     GC5100S2 := nil;
                  end;

               end;

            end;

         6:
            begin                                 (* 연간예산 요구및 조정 총괄표 *)
               if cb_rptkind.ItemIndex = 0 then
               begin
                  if not ASSIGNED(GC5100S4) then
                     GC5100S4 := TGC5100S4.Create(Application);

                  with GC5100S4 do
                  begin
                     {
                                          if Trim(ed_Dept.Text) = EmptyStr then
                                             GC5100S4.qrlbl_Dept.Caption := '(전체)'
                                          else
                                             GC5100S4.qrlbl_Dept.Caption := '신청부서 : ' + dblcombx_Dept.Text;
                     }
                     if GC5100S4.MakeData(ed_YR.Text,
                        '1',
                        ed_Dept.Text,
                        VarToStr(dblcombx_Bud_cd.KeyValue),
                        ed_Acct.Text) > 0 then
                     begin
                        HideWait;

                        if wExcel then
                           ExcelExport(CDSetMaster)
                        else
                           QuickRep1.PreviewModal;
                     end;

                     Application.ProcessMessages;
                     Free;
                  end;
                  HideWait;
                  GC5100S4 := nil;
               end
               else
               begin
                  if not ASSIGNED(GC5100S8) then
                     GC5100S8 := TGC5100S8.Create(Application);

                  with GC5100S8 do
                  begin
                     if Trim(ed_Dept.Text) = EmptyStr then
                        GC5100S8.qrlbl_Dept.Caption := '(전체)'
                     else
                        GC5100S8.qrlbl_Dept.Caption := '신청부서 : ' + dblcombx_Dept.Text;

                     if GC5100S8.MakeData(ed_YR.Text,
                        '1',
                        ed_Dept.Text,
                        VarToStr(dblcombx_Bud_cd.KeyValue),
                        ed_Acct.Text) > 0 then
                     begin
                        HideWait;

                        if wExcel then
                           ExcelExport(CDSetMaster)
                        else
                           QuickRep1.PreviewModal;
                     end;

                     Application.ProcessMessages;
                     Free;
                  end;
                  HideWait;
                  GC5100S8 := nil;
               end;
            end;
         7, 11:
            begin                                 (* 예산관리부 *)
               GC5220S1 := TGC5220S1.Create(Application);
               with GC5220S1 do
               begin
                  st_Budseqno := '1';
                  qrme_term.Lines.Clear;
                  qrme_term.Lines.Text := DateToStr(dtp_From.Date) + '~' + DateToStr(dtp_To.Date);

                  // 관리부출력
                  st_GlobAcctCD := Trim(ed_Acct.Text);
                  pc_getBudSum(DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date),
                     ed_Acct.Text, ed_Dept.Text, varToStr(dblcombx_Bud_Cd.KeyValue), '3', '3', '', '');

                  pc_gca_sel_GCBGAGRT2_Select(CDSet1, DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date),
                     ed_Acct.Text, ed_Dept.Text, varToStr(dblcombx_Bud_Cd.KeyValue), '3', '3', '', '');

                  if rdg_RepKbn.ItemIndex = 11 then
                  begin
                     pc_gca_sel_GCBGAGRT3_Select(CDSet1, DateToStr2(dtp_From.Date), DateToStr2(dtp_To.Date),
                        ed_Acct.Text, ed_Dept.Text, varToStr(dblcombx_Bud_Cd.KeyValue), '3', '3', '', '');
                  end;

                  SQLWriter(CDSet1);

                  CDSet1.Open;

                  // 조건추가 (04-12-15)
                  qrlbl_BudCDNM1.Caption := '예산편성 : ' + dblcombx_Bud_Cd.Text;
                  qrlbl_BudCDNM2.Caption := dblcombx_Bud_Cd.Text;

                  CDSet1.Filtered := False;
                  CDSet1.Filter := ' BUD_DTE > ''''';
                  CDSet1.Filtered := True;
                  if not (CDSet1.Eof) then
                  begin
                     BringToFront;
                     HideWait;

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end
                  else
                     MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
                  Application.ProcessMessages;
                  Free;
               end;
               GC5220S1 := nil;
            end;
         8:
            begin                                 (* 예산집행 내역서 *)
               GC5220S9 := TGC5220S9.Create(Application);
               with GC5220S9 do
               begin
                  if GC5220S9.pc_MakeData(ed_YR.Text,
                     '1',
                     ed_Dept.Text,
                     VarToStr(dblcombx_Bud_cd.KeyValue),
                     ed_Acct.Text,
                     ed_FromMM.Text,
                     ed_ToMM.Text,
                     wLevl) then
                  begin
                     HideWait;
                     qrme_Term.Lines.Text := ed_YR.Text + '년' + ed_FromMM.Text + '월~' + ed_ToMM.Text + '월';

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end;

                  Application.ProcessMessages;
                  Free;
               end;
               HideWait;
               GC5220S9 := nil;
            end;
         9:
            begin                                 (* 예산집행 실적현황 *)
               GC5220S6 := TGC5220S6.Create(Application);
               with GC5220S6 do
               begin

                  QuickRep1.ReportTitle := '예산집행 실적현황';
                  if GC5220S6.pc_MakeData(ed_YR.Text,
                     '1',
                     ed_Dept.Text,
                     VarToStr(dblcombx_Bud_cd.KeyValue),
                     ed_Acct.Text,
                     ed_FromMM.Text,
                     ed_ToMM.Text,
                     wLevl) > 0 then
                  begin
                     HideWait;
                     qrme_Term.Lines.Text := ed_YR.Text + '년' + ed_FromMM.Text + '월~' + ed_ToMM.Text + '월';

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end;

                  Application.ProcessMessages;
                  Free;
               end;
               HideWait;
               GC5220S6 := nil;
            end;
         10:
            begin                                 (* 예산집행 실적현황 (요약)*)
               GC5220S6 := TGC5220S6.Create(Application);

               with GC5220S6 do
               begin

                  QuickRep1.ReportTitle := '예산집행 실적현황 (요약)';
                  if GC5220S6.pc_MakeData(ed_YR.Text,
                     '2',
                     ed_Dept.Text,
                     VarToStr(dblcombx_Bud_cd.KeyValue),
                     ed_Acct.Text,
                     ed_FromMM.Text,
                     ed_ToMM.Text,
                     wLevl) > 0 then
                  begin
                     HideWait;
                     qrme_Term.Lines.Text := ed_YR.Text + '년' + ed_FromMM.Text + '월~' + ed_ToMM.Text + '월';

                     if wExcel then
                        ExcelExport(CDSet1)
                     else
                        QuickRep1.PreviewModal;
                  end;

                  Application.ProcessMessages;
                  Free;
               end;
               HideWait;
               GC5220S6 := nil;
            end;
         //--------------------------------
      end;

   finally
      HideWait;
   end;
end;

procedure TGC5101S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5101S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5101S := nil;
end;

procedure TGC5101S.rdg_RepKbnClick(Sender: TObject);
begin
   if not ((gUserDept = gsPL) or (gUserID = gsAdmin)) and
//      (rdg_RepKbn.ItemIndex in [5, 6, 8, 9, 10]) then
      (rdg_RepKbn.ItemIndex in [2, 3, 4, 5, 6, 9, 10, 11]) then
   begin
      MessageDlg('요청하신 레포트는 부서에서는 조회하실 수 없습니다.' + #13 + #10 + '기획경영팀으로 문의 바랍니다.', mtConfirmation, [mbOK], 0);
      rdg_RepKbn.ItemIndex := -1;
      exit;
   end;

   pn_date.Visible := False;
   pn_MM.Visible := False;
   dblcombx_bud_cd.Enabled := True;
   dblcombx_bud_cd.Color := clWindow;
   dblcombx_acct_cd.Enabled := True;
   dblcombx_acct_cd.KeyValue := '';
   dblcombx_acct_cd.Color := clWindow;
   ed_Acct.Text := '';
   ed_acct.Color := clWindow;
   ed_acct.Enabled := True;
   combx_levl.Enabled := True;
   combx_levl.Color := clWIndow;
   ed_YR.Text := Copy(gSysDate_1, 1, 4);

   Label10.Visible := False;
   cb_rptkind.Visible := False;

   cb_rptkind.Items.Delete(2);

   case rdg_RepKbn.ItemIndex of
      //연간예산요구서
      0:
         begin
            cb_rptkind.Items.Add('전년대비');

            ed_YR.Text := FormatDateTime('yyyy', incMonth(now, 6)); // IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1);
            combx_levl.ItemIndex := 0;

            combx_levl.Enabled := False;
            combx_levl.Color := $00DADADA;

            Label10.Visible := True;
            cb_rptkind.Visible := True;
         end;
      //의료기기 과별현황 , 장비보유현황
      2, 3, 4:
         begin
            if rdg_RepKbn.ItemIndex <> 2 then
               pn_date.Visible := True;
            dblcombx_bud_cd.Enabled := False;
            dblcombx_bud_cd.Color := $00DADADA;
            dblcombx_acct_cd.Enabled := False;
            dblcombx_acct_cd.KeyValue := '';
            dblcombx_acct_cd.Color := $00DADADA;
            ed_acct.Color := $00DADADA;
            dtp_From.Date := StrToDate(ed_YR.Text + '-01-01');
            dtp_To.Date := StrToDate(ed_YR.Text + '-12-31');
            ed_acct.Text := '12350';
            ed_acct.Enabled := False;
            combx_levl.Enabled := False;
            combx_levl.Color := $00DADADA;
         end;
      //연간예산조정현황, 예산요구및 조정 총괄표.
      5, 6:
         begin
            ed_YR.Text := FormatDateTime('yyyy', incMonth(now, 6));
            Label10.Visible := True;
            cb_rptkind.Visible := True;

            combx_levl.Enabled := False;
            combx_levl.Color := $00DADADA;
         end;
      //예산 관리부
      7:
         begin
            if (gUserID = '2017157') or (gUserID = '2019183') or (gUserID = '2023228') or (gUserID = '2025250') then     //2025.01.23 공공단만 보이게 변경 총무팀 권민정 선생님 요청
             begin
             ed_Dept.Text :='22CO';
             end;
            pn_date.Visible := True;
            combx_levl.Enabled := False;
            combx_levl.Color := $00DADADA;
         end;
      //예산 집행실적현황
      8, 9, 10:
         begin
            GC7DMS.pc_CDSetCU_pro;                // 부서코드 조회
            pn_MM.Visible := True;
            ed_FromMM.Text := fQUARTER_S;
            ed_ToMM.Text := fQUARTER_E;
         end;
   end;
end;

// 분기별 월 세팅 (2005-02-22)

procedure TGC5101S.SetQuarter;
var
   wQuery: TADOQuery;
begin
   try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GC7DMS.ADOConnection1;

      with wQuery do
      begin
         Close;
         Sql.Clear;
         // 현재월의 분기를 구한다. (2005-02-22)
         // 현재월의 분기가 아님 ㅡㅡ;  누가 만들었는지원...
         // 현재월이 속한달의 분기 시작월을 구함..
         SQL.Text := ' SELECT ((CONVERT(INT, SUBSTRING(CONVERT(VARCHAR, GETDATE(), 112), 5, 2)) - 1) / 3) * 3 + 1  QUARTER ';
         Open;

         case FieldByName('QUARTER').AsInteger of
            1:
               begin
                  fQUARTER_S := '01';
                  fQUARTER_E := '03';
               end;
            4:
               begin
                  fQUARTER_S := '04';
                  fQUARTER_E := '06';
               end;
            7:
               begin
                  fQUARTER_S := '07';
                  fQUARTER_E := '09';
               end;
            10:
               begin
                  fQUARTER_S := '10';
                  fQUARTER_E := '12';
               end;
         end;
      end;
   finally
      wQuery.Close;
      wQuery.Destroy;
   end;
end;

procedure TGC5101S.FormShow(Sender: TObject);
begin
   rdg_RepKbn.ItemIndex := 0;
   combx_levl.ItemIndex := 0;

   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro;                         // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조 회
   GC7DMS.pc_CDSET_ACBUD_pro('2');                // 예산계정코드
   GC7DMS.pc_CDSetVC_pro;                         // 채주(상대처)

   //비용을 기본값으로 지정
   dblcombx_Bud_Cd.KeyValue := '2';

   SetQuarter;

   ed_YR.Text := IntToStr(StrToInt(Copy(gSysDate_1, 1, 4)) + 1);
   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_To.Date := StrToDate(gSysDate_1);
   ed_FromMM.Text := fQUARTER_S;
   ed_ToMM.Text := fQUARTER_E;
   rdg_RepKbn.Buttons[0].Checked := True;

   (* 사용부서 *)
   if not ((gUserDept = gsPL) or (gUserID = gsAdmin)) then
   begin
      (* 일반 사용부서 - 확인배정 권한 없음.    *)
      (*               - 자기부서만 볼수 있음.. *)
      (* 예산과가 아닐 경우 조건에 부서 수정불가능 *)
      (* 사용자 LogIn 부서 Default 보여줌. *)
      ed_Dept.Text := gUserDept;
      dblcombx_Dept.ReadOnly := True;

      ed_Dept.ReadOnly := True;
      ed_Dept.TabStop := False;
      BitBtn2.Enabled := not ed_Dept.ReadOnly;

      dblcombx_Dept.TabStop := False;
      ed_Dept.Color := $00DADADA;
      dblcombx_Dept.Color := $00DADADA;
   end;


//   TRadioButton(radiogroup1.Controls[0]).Enabled := False;
//   EnableWindow(TWincontrol(RadioGroup1.Controls[0]).Handle, False);
// 2008-01-21 심민경 요청 예산관리부 레포트 현황에서 4가지 항목을 제외한 나머지 항목은 비활성화 시켜달라.
   if not ((gUserDept = gsPL) or (gUserID = gsAdmin)) then
   begin
      TRadioGroup(rdg_RepKbn.Controls[2]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[3]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[4]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[5]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[6]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[9]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[10]).Enabled := False;
      TRadioGroup(rdg_RepKbn.Controls[11]).Enabled := False;
   end;
end;

procedure TGC5101S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5101S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5101S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct_cd.KeyValue := ed_Acct.Text;

   // 계정과목이 바뀌면 편성구분도 바꿔준다.
   if not SameText(Trim(dblcombx_Acct_cd.Text), EmptyStr) then
      dblcombx_Bud_Cd.KeyValue := GC7DMS.CDSET_ACBUD.FieldByName('BUD_CD').AsString;
end;

procedure TGC5101S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct_cd.KeyValue;
end;

procedure TGC5101S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5101S.dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_BACK) or (Key = vk_DELETE) then
      dblcombx_Bud_Cd.KeyValue := '';
end;

procedure TGC5101S.BitBtn2Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5101S.BitBtn1Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;
   GC9002S1.Free;
end;

procedure TGC5101S.ed_YRChange(Sender: TObject);
begin
   dtp_From.Date := StrToDate(ed_YR.Text + '-01-01');
   dtp_To.Date := StrToDate(ed_YR.Text + '-12-31');
   ed_FromMM.Text := fQUARTER_S;
   ed_ToMM.Text := fQUARTER_E;
end;

procedure TGC5101S.dblcombx_Bud_CdClick(Sender: TObject);
begin
   // 편성코드에 해당하는 계정과목 목록만 보여준다.
   GC7DMS.pc_CDSET_ACBUD_pro(dblcombx_Bud_Cd.KeyValue); // 예산계정코드
end;

procedure TGC5101S.ed_AcctEnter(Sender: TObject);
begin
   // 계정과목을 직접입력할때는 계정과목 목록을 모두 보여준다.
   GC7DMS.pc_CDSET_ACBUD_pro('');                 // 예산계정코드

end;

procedure TGC5101S.ed_AcctExit(Sender: TObject);
begin
   // 직접입력한 계정과목이 목록에 존재하면..
   if Trim(dblcombx_Acct_cd.Text) > EmptyStr then
   begin
      // 편성구분에 따라 계정과목 목록을 갱신한다.
      GC7DMS.pc_CDSET_ACBUD_pro(dblcombx_Bud_Cd.KeyValue); // 예산계정코드
   end;
end;

procedure TGC5101S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

procedure TGC5101S.FormCreate(Sender: TObject);
begin
   if not CDSetAcctLevel.Active then
      CDSetAcctLevel.Open;
end;

end.
