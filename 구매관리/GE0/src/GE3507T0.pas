//--------------------------------------------------------------------------------//
//  Form Id     : GE3507S0
//  Description : 구매요구관리 구매요구 접수대장 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        :
//  AUTHOR      :
//--------------------------------------------------------------------------------//
unit GE3507T0;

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
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   ADODB;

type
   TGE3507S0 = class(TForm)
      Panel1: TPanel;
      bbt_Print: TBitBtn;
      bbt_Exit: TBitBtn;
      Bbt_Preview: TBitBtn;
      lb_Date: TLabel;
      DTP_F: TDateTimePicker;
      rg_Select: TRadioGroup;
      DTP_T: TDateTimePicker;
      Label1: TLabel;
      Bbt_Excel: TBitBtn;
      CDSet_BuyDemandExcel: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure Bbt_ExcelClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3507S0: TGE3507S0;

implementation

uses GE3507B0,
   DBT0,
   GEWait,
   GEgValue,
   GeFunc;

{$R *.DFM}

procedure TGE3507S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3507S0 := nil;
end;

procedure TGE3507S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3507S0.Bbt_PreviewClick(Sender: TObject);
var
   TOTMONY_Index, A_TOT_MONY: string;
begin
   GE3507R0 := TGE3507R0.Create(Application);

   with GE3507R0 do
      begin
         CDSet_BuyDemand.Active := False;
         //ge0_d_01.sql geb_sel_GEBRCMST:
         CDSet_BuyDemand.SQL.Clear;
         CDSet_BuyDemand.SQL.Text :=
            ' SELECT                                                         '
            + '        A.ACPTNO                                A_ACPTNO        '
            + '        , substring(A.ACPTNO,7,4)               ACPT_YEAR       '
            + '        , convert(int,substring(A.ACPTNO,11,5)) ACPT_SEQ        '
            + '        , A.DEPT_CD                             A_DEPT_CD       '
            + '        , A.BUY_NO                              A_BUY_NO        '
            + '        , A.ACPT_DTE                            A_ACPT_DTE      '
            + '        , A.MTR_CNT                             A_MTR_CNT       '
            + '        , A.TOT_MONY                            A_TOT_MONY      '
            + '        , B.ACCT_CD                             B_ACCT_CD       '
            + '        , B.ASSET_CLS                           B_ASSET_CLS     '
            + '        , B.MTR_CD                              B_MTR_CD        '
            + '        , B.MTR_SUBCD                           B_MTR_SUBCD     '
            + '        , D.DEPT_NM                             D_DEPT_NM       '
            + '        , C.MTR_NM_KOR                          C_MTR_NM_KOR    '
            + '        ,C.MTR_NM_KOR||'' ''||(case when A.MTR_CNT=1 then '''' else ''(외  ''||convert(varchar,A.MTR_CNT - 1)||'' 건)'' end) EXP_NM '
            + ' FROM    GEBRCMST A                                             '
            + '        ,GEBRDEST B                                             '
            + '        ,GEMTCDIT C                                             '
            + '        ,CCDEPART D                                             '
            + ' WHERE   A.BUY_CLS        =  B.BUY_CLS                          '
            + ' AND     A.DEPT_CD        =  B.DEPT_CD                          '
            + ' AND     A.YR             =  B.YR                               '
            + ' AND     A.SEQ            =  B.SEQ                              '
            + ' AND     A.ACPTNO         is not null                           '
            + ' AND     A.ACPT_DTE       is not null                           '
            + ' AND     B.ASSET_CLS      =  C.ASSET_CLS                        '
            + ' AND     B.MTR_CD         =  C.MTR_CD                           '
            + ' AND     B.MTR_SUBCD      =  C.MTR_SUBCD                        '
            + ' AND     C.BUY_REQ_YN     =  ''Y''                              '
            + ' AND     D.DEPT_CD        =  isnull((case when A.DEPT_CD= :DEPT_CD  then rtrim(Str_replace(substring(A.BUY_NO,2,5),''-'',''''))  '
            + '                                           else A.DEPT_CD end),A.DEPT_CD)                                                        '
            + ' AND     A.ACPT_DTE Between  :ACPT_DTE_F                        '
            + '                        And  :ACPT_DTE_T                        '
            + ' AND     B.LINE_NO        = (SELECT  Min(F.LINE_NO)             '
            + '                             FROM    GEBRDEST F                 '
            + '                             WHERE   F.BUY_CLS  = A.BUY_CLS     '
            + '                             AND     F.DEPT_CD  = A.DEPT_CD     '
            + '                             AND     F.YR       = A.YR          '
            + '                             AND     F.SEQ      = A.SEQ         '
            + '                            )                                   '
            + ' AND     isnull(A.EZ_SEND,''N'')     = ''N''                     '; //2005-01-21 이지접수분은 제외
         case GE3507S0.rg_Select.ItemIndex of
            0: CDSet_BuyDemand.SQL.Add(' Order By ACPT_YEAR,ACPT_SEQ'); // 접수번호
            1: CDSet_BuyDemand.SQL.Add(' Order By A_DEPT_CD'); // 요구부서
            2: CDSet_BuyDemand.SQL.Add(' Order By A_TOT_MONY DESC'); // 금액을 내림차순으로 정렬
         end;
         CDSet_BuyDemand.Parameters.ParamByName('DEPT_CD').value := gsPU;
         CDSet_BuyDemand.Parameters.ParamByName('ACPT_DTE_F').value := FormatDateTime('YYYY-MM-DD', GE3507S0.DTP_F.Date);
         CDSet_BuyDemand.Parameters.ParamByName('ACPT_DTE_T').value := FormatDateTime('YYYY-MM-DD', GE3507S0.DTP_T.Date);
         CDSet_BuyDemand.Active := True;

      end;

   // 미리보기 버튼 클릭...
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GE3507R0.QuickRep1.Preview
   else
      GE3507R0.QuickRep1.Print;

   GE3507R0.Close;
end;

procedure TGE3507S0.FormShow(Sender: TObject);
begin
   DTP_F.Date := date;
   DTP_T.Date := date;
end;

procedure TGE3507S0.Bbt_ExcelClick(Sender: TObject);
begin
   with CDSet_BuyDemandExcel do
      begin
         Active := False;
         //ge0_d_01.sql geb_sel_GEBRCMST:
         Close;
         Sql.Clear;
         Sql.Add('SELECT substring(A.ACPTNO, 7, 4)||''-''||convert(varchar, convert(int, substring(A.ACPTNO, 11, 5))) 접수번호, ');
         Sql.Add('       D.DEPT_NM 요구부서, ');
         Sql.Add('       A.ACPT_DTE 접수일자, ');
         Sql.Add('       B.ACCT_CD 계정코드, ');
         Sql.Add('       C.MTR_NM_KOR||'' ''||(case when A.MTR_CNT = 1 then '''' else ''(외  ''||convert(varchar,A.MTR_CNT - 1)||'' 건)'' end) 대표물품명, ');
         Sql.Add('       A.TOT_MONY 금액 ');
         Sql.Add('  FROM GEBRCMST A, GEBRDEST B, GEMTCDIT C, CCDEPART D ');
         Sql.Add(' WHERE A.BUY_CLS = B.BUY_CLS ');
         Sql.Add('   AND A.DEPT_CD = B.DEPT_CD ');
         Sql.Add('   AND A.YR = B.YR ');
         Sql.Add('   AND A.SEQ = B.SEQ ');
         Sql.Add('   AND A.ACPTNO is not null ');
         Sql.Add('   AND A.ACPT_DTE is not null ');
         Sql.Add('   AND B.ASSET_CLS = C.ASSET_CLS ');
         Sql.Add('   AND B.MTR_CD = C.MTR_CD ');
         Sql.Add('   AND B.MTR_SUBCD = C.MTR_SUBCD ');
         Sql.Add('   AND C.BUY_REQ_YN = ''Y'' ');
         Sql.Add('   AND D.DEPT_CD = isnull((case when A.DEPT_CD= :DEPT_CD then ');
         Sql.Add('                             rtrim(Str_replace(substring(A.BUY_NO,2,5),''-'','''')) ');
         Sql.Add('                           else A.DEPT_CD end),A.DEPT_CD) ');
         Sql.Add('   AND A.ACPT_DTE Between :ACPT_DTE_F And :ACPT_DTE_T ');
         Sql.Add('   AND B.LINE_NO = (SELECT Min(F.LINE_NO) ');
         Sql.Add('                      FROM GEBRDEST F ');
         Sql.Add('                     WHERE F.BUY_CLS = A.BUY_CLS ');
         Sql.Add('                       AND F.DEPT_CD = A.DEPT_CD ');
         Sql.Add('                       AND F.YR = A.YR ');
         Sql.Add('                       AND F.SEQ = A.SEQ ');
         Sql.Add('                   ) ');
         Sql.Add(' AND     isnull(A.EZ_SEND,''N'')     = ''N''  '); //2005-01-21 이지접수분은 제외
         case GE3507S0.rg_Select.ItemIndex of
            0: SQL.Add(' Order By 접수번호');     // 접수번호
            1: SQL.Add(' Order By 요구부서');     // 요구부서
            2: SQL.Add(' Order By 금액 DESC');    // 금액을 내림차순으로 정렬
         end;

         Parameters.ParamByName('DEPT_CD').value := gsPU;
         Parameters.ParamByName('ACPT_DTE_F').value := FormatDateTime('YYYY-MM-DD', GE3507S0.DTP_F.Date);
         Parameters.ParamByName('ACPT_DTE_T').value := FormatDateTime('YYYY-MM-DD', GE3507S0.DTP_T.Date);
         Active := True;

         if RecordCount > 0 then
            QryToExcel(CDSet_BuyDemandExcel, 1, '');
      end;
end;

end.
