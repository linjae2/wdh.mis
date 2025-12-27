{==============================================================================
   화일이름 : GE4504T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 물품수불현황출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 출력 순서는 전일 재고를 찾은 후 입고 다음에 불출로..
          전일재고는 월계의 이월재고수량(월계), 이월재고금액(월계)
           01/00 ~ 해당 전월 32까지 더하고
          바로 전일 까지는 01 ~ 21이라면 각 일의 수량(A + C - B + C + D + T)
          에 이동평균단가 곱하기 함.
          마지막이 재고가 0일 때는 금액도 0으로 SET 해야 함.

 ==============================================================================}
unit GE4505T1;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
   Buttons, Mask, Provider;

type
   TGE4505S1 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn9: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      Label13: TLabel;
      Label11: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      Label1: TLabel;
      Label2: TLabel;
      RG_as: TRadioGroup;
      gbx1: TGroupBox;
      Label3: TLabel;
      Label4: TLabel;
      RG_koeg: TRadioGroup;
      Label5: TLabel;
      ed_mtr1: TEdit;
      ed_mtr2: TEdit;
      Combx_MgtDept: TComboBox;
      stx_MgtDeptNm: TStaticText;
      rgPage: TRadioGroup;
      Memo1: TMemo;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbtPreviewClick(Sender: TObject);
      procedure RG_asClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure Combx_MgtDeptClick(Sender: TObject);
      procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      St_Dept_cd: string;
      { Public declarations }
   end;

var
   GE4505S1: TGE4505S1;

implementation

uses // GE4504B0, DModule1, DBT0, DBT4, GEFunc, GE4505B0, DBT1, GE4505B1;
   DBT1, DBT0, DBT4, GEFunc, GE4505B1, GEWait, GE4505B0;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE4505S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4505S1 := nil;
end;

procedure TGE4505S1.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4505S1.bbtPreviewClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;
   if rgPage.ItemIndex = 0 then
   begin
      GE4505R0 := TGE4505R0.Create(Application);
      if (DTP1.Date) > (DTP2.Date) then //출력기간 선택
      begin
         MessageDlg('날짜가 부정확합니다.', mtWarning, [mbOK], 0);
         abort;
      end;

      with GE4505R0 do
      begin
         CDSet_Card.Active := False;
         with CDSet_Card do
         begin
            // 2006-02-14일 이인제 샘하고 협의 후 처리
            // 일통계 테이블에서 가져오는걸로 처리하기로 결정을 했음..
            // 또한 기간별 입출고 내역도 일통계 테이블을 사용함...
            Sql.BeginUpdate;
            Sql.Clear;

            Sql.Add('    SELECT P.*,GG.BF_STCK_QTY,GG.BF_STCK_MONY                                ');
            Sql.Add('    ,HH.MTR_NM_KOR                                                           ');
            Sql.Add('    ,HH.MTR_NM_ENG2                                                          ');
            Sql.Add('    ,HH.SZ                                                                   ');
            Sql.Add('    ,HH.UNT                                                                  ');
            Sql.Add('    ,HH.CASE_UNT                                                             ');
            Sql.Add('    ,HH.CONV_QTY                                                             ');
            Sql.Add('    ,CASE WHEN PUTIN_SUM_QTY > 0 THEN HH.LST_PRC ELSE 0 END  LST_PRC         ');
            Sql.Add('    ,SOME_STCK SOME_STCK                                                     ');
            Sql.Add('    ,PROT_STCK PROT_STCK                                                     ');

            Sql.Add('    FROM (                                                                   ');
            Sql.Add('    select SUBSTRING(DTE,1,7) MONTH, DTE,A.MTR_CD,A.MTR_SUBCD,A.ASSET_CLS    ');
            Sql.Add('    ,(PUTIN_SUM_QTY + BACK_PUTIN_SUM_QTY) AS PUTIN_SUM_QTY                   ');
            Sql.Add('    ,(PUTIN_SUM_MONY + BACK_PUTIN_SUM_MONY) AS PUTIN_MONY                    ');
            Sql.Add('    ,(TOUT_SUM_QTY + BACK_POUT_SUM_QTY + ADJ_SUM_QTY) AS TOUT_SUM_QTY        ');
            Sql.Add('    ,(TOUT_SUM_MONY + BACK_POUT_SUM_MONY + ADJ_SUM_MONY) AS OUT_MONY         ');
            Sql.Add('    ,B_M_STCK_QTY AS CURR_STCK_QTY                                           ');
            Sql.Add('    ,B_M_STCK_MONY AS CURR_STCK_MONY                                         ');
            Sql.Add('    ,B.AVE_PRC     AVE_PRC                                                   ');
            Sql.Add('     from GEMTSTDT A,GEMAVPRT B                                              ');
            Sql.Add('     WHERE 1 = 1 ');
            if (Trim(ed_mtr1.Text) <> '') and (Trim(ed_mtr2.Text) <> '') then
            begin
               Sql.Add('   AND   A.MTR_CD BETWEEN isnull(' + QuotedStr(Trim(ed_mtr1.Text)) + ',A.MTR_CD)  ');
               Sql.Add('                      AND isnull(' + QuotedStr(Trim(ed_mtr2.Text)) + ',A.MTR_CD)  ');
            end;

            Sql.Add('    AND   A.DTE BETWEEN ''' + FormatDateTime('yyyy-mm-dd', DTP1.Date) + ''' ');
            Sql.Add('    AND   ''' + FormatDateTime('yyyy-mm-dd', DTP2.Date) + '''                 ');
            Sql.Add('    AND A.MTR_CD = B.MTR_CD                                                  ');
            Sql.Add('    AND A.MTR_SUBCD = B.MTR_SUBCD                                            ');
            Sql.Add('    AND A.ASSET_CLS = B.ASSET_CLS                                            ');
            Sql.Add('    AND A.DTE = B.OCC_DTE                                                    ');
            Sql.Add('    ) P,                                                                     ');
            Sql.Add('     (    SELECT  A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.B_M_STCK_QTY BF_STCK_QTY, ');
            Sql.Add('                ROUND((A.B_M_STCK_QTY*B.AVE_PRC),0) BF_STCK_MONY             ');
            Sql.Add('         FROM GEMTSTDT A, GEMAVPRT B                                         ');
            Sql.Add('        Where A.ASSET_CLS = B.ASSET_CLS                                      ');
            Sql.Add('        AND   A.MTR_CD    = B.MTR_CD                                         ');
            Sql.Add('        AND   A.MTR_SUBCD = B.MTR_SUBCD                                      ');
            Sql.Add('        and   B.OCC_DTE   = A.DTE                                            ');
            Sql.Add('        AND   A.DTE       = (Select MAX(AA.DTE)                              ');
            Sql.Add('                              From  GEMTSTDT AA                              ');
            Sql.Add('                             Where  AA.ASSET_CLS = A.ASSET_CLS               ');
            Sql.Add('                              And   AA.MTR_CD    = A.MTR_CD                  ');
            Sql.Add('                              And   AA.MTR_SUBCD = A.MTR_SUBCD               ');
            Sql.Add('                              And   AA.DTE  <= ''' + FormatDateTime('yyyy-mm-', DTP1.Date) +
               '''||''01'' )    ');
            Sql.Add('     ) GG                                                                    ');
            Sql.Add('     ,GEMTCDIT HH ,GEMDPSRT DD                                               ');
            Sql.Add('    WHERE 1 = 1                                                              ');
            Sql.Add('    AND P.MTR_CD    *= GG.MTR_CD                                             ');
            Sql.Add('    AND P.MTR_SUBCD *= GG.MTR_SUBCD                                          ');
            Sql.Add('    AND P.ASSET_CLS *= GG.ASSET_CLS                                          ');
            Sql.Add('    AND P.MTR_CD    = HH.MTR_CD                                              ');
            Sql.Add('    AND P.MTR_SUBCD = HH.MTR_SUBCD                                           ');
            Sql.Add('    AND P.ASSET_CLS = HH.ASSET_CLS                                           ');
            Sql.Add('    AND P.MTR_CD    = DD.MTR_CD                                              ');
            Sql.Add('    AND P.MTR_SUBCD = DD.MTR_SUBCD                                           ');
            Sql.Add('    AND P.ASSET_CLS = DD.ASSET_CLS                                           ');
            if Trim(Combx_MgtDept.Text) <> '' then
               Sql.Add('    AND HH.MGT_DEPT  = ' + QuotedStr(Trim(Combx_MgtDept.Text)) + '  ');
            Sql.Add('ORDER BY P.ASSET_CLS, P.MTR_CD, P.MTR_SUBCD, P.DTE               ');

            {
                        Sql.Add(' SELECT                                                        ');
                        Sql.Add('       SUBSTRING(A.DTE,1,7) MONTH,                             ');
                        Sql.Add('       A.DTE DTE,                                              ');
                        Sql.Add('       A.ASSET_CLS ASSET_CLS,                                  ');
                        Sql.Add('       A.MTR_CD 	MTR_CD,                                       ');
                        Sql.Add('       A.MTR_SUBCD MTR_SUBCD,                                  ');
                        Sql.Add('       C.MTR_NM_KOR MTR_NM_KOR,                                ');
                        Sql.Add('       C.MTR_NM_ENG2 MTR_NM_ENG2,                              ');
                        Sql.Add('       SUM(GG.BF_STCK_QTY) BF_STCK_QTY,                        ');
                        Sql.Add('       SUM(GG.BF_STCK_MONY) BF_STCK_MONY,                      ');
                        Sql.Add('       SUM(isnull(A.PUTIN_QTY,0)) PUTIN_SUM_QTY,               ');
                        Sql.Add('       SUM(isnull(A.TOUT_QTY,0)) TOUT_SUM_QTY,                 ');
                        Sql.Add('       SUM(isnull(A.PUTIN_MONY,0)) PUTIN_MONY,                 ');
                        Sql.Add('       SUM(isnull(A.TOUT_MONY,0)) OUT_MONY,                    ');
                        Sql.Add('       MAX(A.PRC) LST_PRC,                                     ');
                        Sql.Add('       A.AVE_PRC AVE_PRC,                                      ');
                        Sql.Add('       B.B_M_STCK_QTY CURR_STCK_QTY,                           ');
                        Sql.Add('       ROUND((B.B_M_STCK_QTY*A.AVE_PRC),0) CURR_STCK_MONY,     ');
                        Sql.Add('       C.SZ SZ,                                                ');
                        Sql.Add('       C.UNT UNT,                                              ');
                        Sql.Add('       D.SOME_STCK SOME_STCK,                                  ');
                        Sql.Add('       D.PROT_STCK PROT_STCK                                   ');
                        Sql.Add('  FROM                                                         ');
                        Sql.Add('  (                                                            ');
                        Sql.Add('  SELECT /*+ USE_NL(B A)*/                                     ');
                        Sql.Add('   A.PUTIN_DTE 		DTE,                                        ');
                        Sql.Add('   SUM(isnull(B.QTY,0))		PUTIN_QTY,                          ');
                        Sql.Add('   0			TOUT_QTY,                                             ');
                        Sql.Add('   SUM(isnull(B.PUTIN_MONY,0)) 	PUTIN_MONY,                   ');
                        Sql.Add('   0			TOUT_MONY,                                            ');
                        Sql.Add('   B.PRC 		PRC,                                              ');
                        Sql.Add('   C.AVE_PRC		AVE_PRC,                                        ');
                        Sql.Add('   B.ASSET_CLS 	ASSET_CLS,                                    ');
                        Sql.Add('   B.MTR_CD		MTR_CD,                                         ');
                        Sql.Add('   B.MTR_SUBCD 	MTR_SUBCD                                     ');
                        Sql.Add('FROM GEMDPICT A, GEMDPIDT B, GEMAVPRT C                        ');
                        Sql.Add('WHERE A.PUTIN_CLS = B.PUTIN_CLS                                ');
                        Sql.Add('AND   A.DEPT_CD   = B.DEPT_CD                                  ');
                        Sql.Add('AND   A.YR        = B.YR                                       ');
                        Sql.Add('AND   A.SEQ       = B.SEQ                                      ');
                        Sql.Add('AND   B.ASSET_CLS = C.ASSET_CLS                                ');
                        Sql.Add('AND   B.MTR_CD    = C.MTR_CD                                   ');
                        Sql.Add('AND   B.MTR_SUBCD = C.MTR_SUBCD                                ');
                        Sql.Add('AND   C.OCC_DTE   =  A.PUTIN_DTE                               ');
                        Sql.Add('AND   A.PUTIN_DTE BETWEEN ''' + FormatDateTime('yyyy-mm-dd', DTP1.Date) + ''' AND ''' +
                           FormatDateTime('yyyy-mm-dd', DTP2.Date) + '''                        ');
                        Sql.Add('AND   A.DEPT_CD  = ''' + Combx_MgtDept.Text +
                           '''                                                            ');
                        if (Trim(ed_mtr1.Text) <> '') and (Trim(ed_mtr2.Text) <> '') then
                           Sql.Add('AND   B.MTR_CD BETWEEN isnull(''' + ed_mtr1.Text + ''',B.MTR_CD) AND isnull(''' + ed_mtr2.Text
                              +
                              ''',B.MTR_CD)         ');
                        Sql.Add('GROUP BY A.PUTIN_DTE, B.PRC, B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.AVE_PRC               ');
                        Sql.Add('UNION ALL                                                      ');
                        Sql.Add('SELECT /*+ USE_NL(B A)*/                                       ');
                        Sql.Add('     A.TOUT_DTE		DTE,                                        ');
                        Sql.Add('     0			PUTIN_QTY,                                          ');
                        Sql.Add('     SUM(isnull(B.QTY,0))		TOUT_QTY,                         ');
                        Sql.Add('     0			PUTIN_MONY,                                         ');
                        Sql.Add('     SUM(isnull(B.QTY,0) * isnull(C.AVE_PRC,0))	TOUT_MONY, ');
                        Sql.Add('     0			PRC,                                                ');
                        Sql.Add('     C.AVE_PRC		AVE_PRC,                                      ');
                        Sql.Add(' 	  B.ASSET_CLS ASSET_CLS,                                    ');
                        Sql.Add('  	  B.MTR_CD	MTR_CD,                                         ');
                        Sql.Add('    	B.MTR_SUBCD MTR_SUBCD                                     ');
                        Sql.Add('FROM GEMDPOCT A, GEMDPODT B,GEMAVPRT C                         ');
                        Sql.Add('WHERE A.TOUT_CLS = B.TOUT_CLS                                  ');
                        Sql.Add('AND   A.DEPT_CD   = B.DEPT_CD                                  ');
                        Sql.Add('AND   A.YR        = B.YR                                       ');
                        Sql.Add('AND   A.SEQ       = B.SEQ                                      ');
                        Sql.Add('AND   B.ASSET_CLS = C.ASSET_CLS                        ');
                        Sql.Add('AND   B.MTR_CD    = C.MTR_CD                           ');
                        Sql.Add('AND   B.MTR_SUBCD = C.MTR_SUBCD                        ');
                        Sql.Add('AND   A.TOUT_DTE BETWEEN ''' + FormatDateTime('yyyy-mm-dd', DTP1.Date) + ''' AND ''' +
                           FormatDateTime('yyyy-mm-dd', DTP2.Date) + '''                        ');
                        Sql.Add('AND   A.DEPT_CD  = ''' + Combx_MgtDept.Text + ''' ');
                        Sql.Add('AND   A.TOUT_DTE   = C.OCC_DTE                              ');
                        if (Trim(ed_mtr1.Text) <> '') and (Trim(ed_mtr2.Text) <> '') then
                           Sql.Add('AND   B.MTR_CD BETWEEN isnull(''' + ed_mtr1.Text + ''',B.MTR_CD) AND isnull(''' + ed_mtr2.Text
                              +
                              ''',B.MTR_CD)         ');
                        Sql.Add('GROUP BY A.TOUT_DTE, C.AVE_PRC, B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD  ');
                        Sql.Add(') A, GEMTSTDT B, GEMTCDIT C, GEMDPSRT D,                       ');
                        Sql.Add(' (    SELECT  A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.B_M_STCK_QTY BF_STCK_QTY, ');
                        Sql.Add('            ROUND((A.B_M_STCK_QTY*B.AVE_PRC),0) BF_STCK_MONY  ');
                        Sql.Add('     FROM GEMTSTDT A, GEMAVPRT B                           ');
                        Sql.Add('    Where A.ASSET_CLS = B.ASSET_CLS                        ');
                        Sql.Add('    AND   A.MTR_CD    = B.MTR_CD                           ');
                        Sql.Add('    AND   A.MTR_SUBCD = B.MTR_SUBCD                        ');
                        Sql.Add('    and   B.OCC_DTE   = A.DTE                              ');
                        Sql.Add('    AND   A.DTE       = (Select MAX(AA.DTE)                ');
                        Sql.Add('                          From  GEMTSTDT AA                ');
                        Sql.Add('                         Where  AA.ASSET_CLS = A.ASSET_CLS ');
                        Sql.Add('                          And   AA.MTR_CD    = A.MTR_CD    ');
                        Sql.Add('                          And   AA.MTR_SUBCD = A.MTR_SUBCD ');
                        Sql.Add('                          And   AA.DTE  <= ''' + FormatDateTime('yyyy-mm-', DTP1.Date) + '''||''01'' )    ');
                        Sql.Add(' ) GG                                                          ');

                        Sql.Add('WHERE A.ASSET_CLS = B.ASSET_CLS                                ');
                        Sql.Add('AND A.MTR_CD = B.MTR_CD                                        ');
                        Sql.Add('AND A.MTR_SUBCD = B.MTR_SUBCD                                  ');
                        Sql.Add('AND A.DTE = B.DTE                                              ');
                        Sql.Add('AND A.ASSET_CLS = C.ASSET_CLS                                  ');
                        Sql.Add('AND A.MTR_CD = C.MTR_CD                                        ');
                        Sql.Add('AND A.MTR_SUBCD = C.MTR_SUBCD                                  ');
                        Sql.Add('AND A.ASSET_CLS = D.ASSET_CLS                                  ');
                        Sql.Add('AND A.MTR_CD = D.MTR_CD                                        ');
                        Sql.Add('AND A.MTR_SUBCD = D.MTR_SUBCD                                  ');
                        Sql.Add('AND A.MTR_CD    *= GG.MTR_CD                                   ');
                        Sql.Add('AND A.MTR_SUBCD *= GG.MTR_SUBCD                                ');
                        Sql.Add('AND A.ASSET_CLS *= GG.ASSET_CLS                                ');
                        Sql.Add('GROUP BY A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, A.DTE, B.B_M_STCK_QTY, C.MTR_NM_KOR,        ');
                        Sql.Add('C.MTR_NM_ENG2, C.SZ, C.UNT, D.SOME_STCK, D.PROT_STCK, A.AVE_PRC  ');
                        Sql.Add('ORDER BY A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, A.DTE               ');
            }
            Sql.EndUpdate;
            Memo1.Text := Sql.Text;
            Open;
         end;
         HideWait;
         case RG_koeg.ItemIndex of //한글 영문 조회
            0: QRDBText16.DataField := 'MTR_NM_KOR';
            1: QRDBText16.DataField := 'MTR_NM_ENG2';
         end;

         if (TBitBtn(Sender).Name = 'bbtPreview') then
            QuickRep1.PreviewModal
         else
            QuickRep1.Print;
         Free;
      end;
   end
   else
   begin
      GE4505R1 := TGE4505R1.Create(Application);
      if (DTP1.Date) > (DTP2.Date) then //출력기간 선택
      begin
         MessageDlg('날짜가 부정확합니다.', mtWarning, [mbOK], 0);
         abort;
      end;

      with GE4505R1 do
      begin
         CDSet_Card.Active := False;
         with CDSet_Card do
         begin
            Sql.BeginUpdate;
            Sql.Clear;
            Sql.Add(' SELECT                                                    ');
            Sql.Add('       SUBSTRING(A.DTE,1,7) MONTH,                         ');
            Sql.Add('       A.DTE DTE,                                          ');
            Sql.Add('      SUM(isnull(A.PUTIN_QTY,0)) PUTIN_SUM_QTY,            ');
            Sql.Add('      SUM(isnull(A.TOUT_QTY,0)) TOUT_SUM_QTY,              ');
            Sql.Add('      SUM(isnull(A.PUTIN_MONY,0)) PUTIN_MONY,              ');
            Sql.Add('      SUM(isnull(A.TOUT_MONY,0)) OUT_MONY,                 ');
            Sql.Add('      MAX(A.PRC) LST_PRC,                                  ');
            Sql.Add('      A.AVE_PRC AVE_PRC,                                   ');
            Sql.Add('      B.B_M_STCK_QTY CURR_STCK_QTY,                        ');
            Sql.Add('      ROUND((B.B_M_STCK_QTY*A.AVE_PRC),0) CURR_STCK_MONY,  ');
            Sql.Add('         A.ASSET_CLS ASSET_CLS,                            ');
            Sql.Add('         A.MTR_CD 	MTR_CD,                                 ');
            Sql.Add('         A.MTR_SUBCD MTR_SUBCD,                            ');
            Sql.Add('         C.MTR_NM_KOR MTR_NM_KOR,                          ');
            Sql.Add('         C.MTR_NM_ENG2 MTR_NM_ENG2,                        ');
            Sql.Add('         C.SZ SZ,                                          ');
            Sql.Add('         C.UNT UNT,                                        ');
            Sql.Add('         D.SOME_STCK SOME_STCK,                            ');
            Sql.Add('         D.PROT_STCK PROT_STCK                             ');
            Sql.Add('FROM                                                       ');
            Sql.Add('(                                                          ');
            Sql.Add('SELECT /*+ USE_NL(B A)*/                                   ');
            Sql.Add('  A.PUTIN_DTE 		DTE,                                      ');
            Sql.Add('  SUM(isnull(B.QTY,0))		PUTIN_QTY,                        ');
            Sql.Add('  0			TOUT_QTY,                                         ');
            Sql.Add('  SUM(isnull(B.PUTIN_MONY,0)) 	PUTIN_MONY,                 ');
            Sql.Add('  0			TOUT_MONY,                                        ');
            Sql.Add('  B.PRC 		PRC,                                            ');
            Sql.Add('  C.AVE_PRC		AVE_PRC,                                    ');
            Sql.Add('  B.ASSET_CLS 	ASSET_CLS,                                  ');
            Sql.Add('  B.MTR_CD		MTR_CD,                                       ');
            Sql.Add('  B.MTR_SUBCD 	MTR_SUBCD                                   ');
            Sql.Add('FROM GEMDPICT A, GEMDPIDT B, GEMAVPRT C                    ');
            Sql.Add('WHERE A.PUTIN_CLS = B.PUTIN_CLS                            ');
            Sql.Add('AND   A.DEPT_CD   = B.DEPT_CD                              ');
            Sql.Add('AND   A.YR        = B.YR                                   ');
            Sql.Add('AND   A.SEQ       = B.SEQ                                  ');
            Sql.Add('AND   B.ASSET_CLS = C.ASSET_CLS                            ');
            Sql.Add('AND   B.MTR_CD    = C.MTR_CD                               ');
            Sql.Add('AND   B.MTR_SUBCD = C.MTR_SUBCD                            ');
            Sql.Add('AND   C.OCC_DTE   =  A.PUTIN_DTE                           ');
            Sql.Add('AND   A.PUTIN_DTE BETWEEN ''' + FormatDateTime('yyyy-mm-dd', DTP1.Date) + ''' AND ''' +
               FormatDateTime('yyyy-mm-dd', DTP2.Date) + '''                    ');
            Sql.Add('AND   A.DEPT_CD  = ' + QuotedStr(Trim(Combx_MgtDept.Text)) + '   ');
            if (Trim(ed_mtr1.Text) <> '') and (Trim(ed_mtr2.Text) <> '') then
            begin
               Sql.Add('AND   B.MTR_CD BETWEEN isnull(''' + ed_mtr1.Text + ''',B.MTR_CD)  ');
               Sql.Add('                   AND isnull(''' + ed_mtr2.Text + ''',B.MTR_CD) ');
            end;
            Sql.Add('GROUP BY A.PUTIN_DTE, B.PRC, B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.AVE_PRC  ');
            Sql.Add('UNION ALL                                                ');
            Sql.Add('SELECT /*+ USE_NL(B A)*/                                 ');
            Sql.Add('     A.TOUT_DTE		DTE,                                  ');
            Sql.Add('     0			PUTIN_QTY,                                    ');
            Sql.Add('     SUM(isnull(B.QTY,0))		TOUT_QTY,                   ');
            Sql.Add('     0			PUTIN_MONY,                                   ');
            Sql.Add('     SUM(isnull(B.TOUT_MONY,0))	TOUT_MONY,              ');
            Sql.Add('     0			PRC,                                          ');
            Sql.Add('     B.AVE_PRC		AVE_PRC,                                ');
            Sql.Add(' 	 B.ASSET_CLS ASSET_CLS,                               ');
            Sql.Add('  	B.MTR_CD	MTR_CD,                                     ');
            Sql.Add('  	B.MTR_SUBCD MTR_SUBCD                                 ');
            Sql.Add('FROM GEMDPOCT A, GEMDPODT B                              ');
            Sql.Add('WHERE A.TOUT_CLS = B.TOUT_CLS                            ');
            Sql.Add('AND   A.DEPT_CD   = B.DEPT_CD                            ');
            Sql.Add('AND   A.YR        = B.YR                                 ');
            Sql.Add('AND   A.SEQ       = B.SEQ                                ');
            Sql.Add('AND   A.TOUT_DTE BETWEEN ''' + FormatDateTime('yyyy-mm-dd', DTP1.Date) + ''' AND ''' +
               FormatDateTime('yyyy-mm-dd', DTP2.Date) + '''                                               ');
            Sql.Add('AND   A.DEPT_CD  = ' + QuotedStr(Trim(Combx_MgtDept.Text)) + ' ');
            if (Trim(ed_mtr1.Text) <> '') and (Trim(ed_mtr2.Text) <> '') then
               Sql.Add('AND   B.MTR_CD BETWEEN isnull(''' + ed_mtr1.Text + ''',B.MTR_CD) AND isnull(''' + ed_mtr2.Text
                  + ''',B.MTR_CD)         ');
            Sql.Add('GROUP BY A.TOUT_DTE, B.AVE_PRC, B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD                       ');
            Sql.Add(') A, GEMTSTDT B, GEMTCDIT C, GEMDPSRT D                                                  ');
            Sql.Add('WHERE A.ASSET_CLS = B.ASSET_CLS                                                          ');
            Sql.Add('AND A.MTR_CD = B.MTR_CD                                                                  ');
            Sql.Add('AND A.MTR_SUBCD = B.MTR_SUBCD                                                            ');
            Sql.Add('AND A.DTE = B.DTE                                                                        ');
            Sql.Add('AND A.ASSET_CLS = C.ASSET_CLS                                                            ');
            Sql.Add('AND A.MTR_CD = C.MTR_CD                                                                  ');
            Sql.Add('AND A.MTR_SUBCD = C.MTR_SUBCD                                                            ');
            Sql.Add('AND A.ASSET_CLS = D.ASSET_CLS                                                            ');
            Sql.Add('AND A.MTR_CD = D.MTR_CD                                                                  ');
            Sql.Add('AND A.MTR_SUBCD = D.MTR_SUBCD                                                            ');
            Sql.Add('GROUP BY A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, A.DTE, B.B_M_STCK_QTY, C.MTR_NM_KOR,        ');
            Sql.Add('C.MTR_NM_ENG2, C.SZ, C.UNT, D.SOME_STCK, D.PROT_STCK, A.AVE_PRC                          ');
            Sql.Add('ORDER BY A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, A.DTE                                       ');
            Sql.EndUpdate;
            Open;
         end;
         HideWait;
         case RG_koeg.ItemIndex of //한글 영문 조회
            0: QRDBText16.DataField := 'MTR_NM_KOR';
            1: QRDBText16.DataField := 'MTR_NM_ENG2';
         end;

         if (TBitBtn(Sender).Name = 'bbtPreview') then
            QuickRep1.PreviewModal
         else
            QuickRep1.Print;
         Free;
      end;
   end;

end;

procedure TGE4505S1.RG_asClick(Sender: TObject);
begin
   gbx1.Visible := (RG_as.ItemIndex = 1);
   ed_mtr1.Text := '';
   ed_mtr2.Text := '';
end;

procedure TGE4505S1.FormCreate(Sender: TObject);
begin
   DTP1.Date := Date;
   DTP2.Date := Date;

   // 관리부서 코드  from  관리부서별 계정과목
   with DM1.CDSet_OnlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
         Next;
      end;
   end;

   combx_MgtDept.Text := s_DeptCD;
   combx_MgtDeptClick(sender);
end;

procedure TGE4505S1.Combx_MgtDeptClick(Sender: TObject);
begin
   if Combx_MgtDept.Text = '' then
      exit;
   with DM1 do
   begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
      CDSet_Eqal.Active := True;
      stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

end;

procedure TGE4505S1.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE4505S1.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_RETURN then
   begin
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
   end
   else if key = VK_F12 then
   begin
      if Memo1.Visible then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

end.

