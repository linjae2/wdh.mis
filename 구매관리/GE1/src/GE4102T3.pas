unit GE4102T3;

interface

uses
     Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
     Dialogs, ComCtrls, StdCtrls, Buttons, ExtCtrls;

type
     TGE4102S3 = class(TForm)
          combx_MgtDept: TComboBox;
          stx_MgtDeptNm: TStaticText;
          Label13: TLabel;
          Label11: TLabel;
          dtp_Dtet: TDateTimePicker;
          Panel1: TPanel;
          bbt_CLose: TBitBtn;
          bbt_Print: TBitBtn;
          Bbt_Preview: TBitBtn;
          dtp_Dtef: TDateTimePicker;
          Label1: TLabel;
          Memo1: TMemo;
          procedure FormCreate(Sender: TObject);
          procedure bbt_CLoseClick(Sender: TObject);
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure Bbt_PreviewClick(Sender: TObject);
          procedure combx_MgtDeptClick(Sender: TObject);
          procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure FormDestroy(Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GE4102S3: TGE4102S3;

implementation

uses DBT1, GE4102B3, GEFunc;

{$R *.dfm}

procedure TGE4102S3.FormCreate(Sender: TObject);
begin
     ShowWait(4);
     Application.ProcessMessages;
     Combx_MgtDept.Clear;
     // 관리부서 코드  from  관리부서별 계정과목
     with DM1.CDSet_OnlyMgtDept do
     begin
          if not (Active) then Open;
          First;
          while not EOF do
          begin
               Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
               Next;
          end;
     end;

     dtp_Dtet.Date := Date;
     dtp_Dtef.Date := Date;
     combx_MgtDept.Text := s_DEPTCD;
     combx_MgtDeptClick(Sender);
     HideWait;
end;

procedure TGE4102S3.bbt_CLoseClick(Sender: TObject);
begin
     close;
end;

procedure TGE4102S3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
end;

procedure TGE4102S3.Bbt_PreviewClick(Sender: TObject);
begin
     GE4102R3 := TGE4102R3.Create(Application);
     with GE4102R3 do
     begin
          with CDSet_OUT do
          begin
               Close;
               SQL.Clear;
               Sql.Add('  SELECT  A.ASSET_CLS                                                                           ');
               Sql.Add('        , A.MTR_CD                                                                              ');
               Sql.Add('        , A.MTR_SUBCD                                                                           ');
               Sql.Add('        , A.MTR_NM_KOR                                                                          ');
               Sql.Add('        , C.DEPT_CD                                                                             ');
               Sql.Add('        , C.DEPT_NM                                                                             ');
               Sql.Add('        , B.DMD_QTY                                                                             ');
               Sql.Add('        , B.OUT_QTY                                                                             ');
               Sql.Add('        , E.TOT_DMD_QTY                                                                         ');
               Sql.Add('        , E.TOT_OUT_QTY                                                                         ');
               Sql.Add('        , D.B_M_STCK_QTY                                                                        ');
               Sql.Add('    FROM GEMTCDIT A                                                                             ');
               Sql.Add('        ,GEMTSTDT D                                                                             ');
               Sql.Add('        ,CCDEPART C                                                                             ');
               Sql.Add('        ,(SELECT ASSET_CLS                                                                      ');
               Sql.Add('                ,MTR_CD                                                                         ');
               Sql.Add('                ,MTR_SUBCD                                                                      ');
               Sql.Add('                ,DEPT_CD                                                                        ');
               Sql.Add('                ,SUM(DMD_QTY) DMD_QTY                                                           ');
               Sql.Add('                ,SUM(OUT_QTY) OUT_QTY                                                           ');
               Sql.Add('           FROM (SELECT B.ASSET_CLS    ASSET_CLS                                                ');
               Sql.Add('                      , B.MTR_CD       MTR_CD                                                   ');
               Sql.Add('                      , B.MTR_SUBCD    MTR_SUBCD                                                ');
               Sql.Add('                      , C.DEPT_CD      DEPT_CD                                                  ');
               Sql.Add('                      , DMD_QTY        DMD_QTY                                                  ');
               Sql.Add('                      , 0              OUT_QTY                                                  ');
               Sql.Add('                  FROM GEREQDET B                                                               ');
               Sql.Add('                      ,GEREQCMT C                                                               ');
               Sql.Add('                 WHERE B.DMD_CLS      = C.DMD_CLS                                               ');
               Sql.Add('                   AND B.DEPT_CD      = C.DEPT_CD                                               ');
               Sql.Add('                   AND B.YR           = C.YR                                                    ');
               Sql.Add('                   AND B.SEQ          = C.SEQ                                                   ');
               Sql.Add('                   AND C.DMD_DTE      BETWEEN ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtet.Date) + '''     ');
               Sql.Add('                                          AND ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtef.Date) + '''     ');
               Sql.Add('                   AND C.RECE_DEPT_CD = ''' + combx_MgtDept.Text + '''                           ');
               Sql.Add('                   AND C.DMD_CLS      = ''E''                                                   ');
               Sql.Add('                   AND ISNULL(C.EM_CLS_CD,''A'') IN (''A'',''B'')                               ');
               Sql.Add('                UNION ALL                                                                       ');
               Sql.Add('                SELECT  B.ASSET_CLS    ASSET_CLS                                                ');
               Sql.Add('                      , B.MTR_CD       MTR_CD                                                   ');
               Sql.Add('                      , B.MTR_SUBCD    MTR_SUBCD                                                ');
               Sql.Add('                      , C.RECE_DEPT_CD DEPT_CD                                                  ');
               Sql.Add('                      , 0              DMD_QTY                                                  ');
               Sql.Add('                      , QTY            OUT_QTY                                                  ');
               Sql.Add('                  FROM GEMDPODT B                                                               ');
               Sql.Add('                      ,GEMDPOCT C                                                               ');
               Sql.Add('                 WHERE B.TOUT_CLS   = C.TOUT_CLS                                                ');
               Sql.Add('                   AND B.DEPT_CD    = C.DEPT_CD                                                 ');
               Sql.Add('                   AND B.YR         = C.YR                                                      ');
               Sql.Add('                   AND B.SEQ        = C.SEQ                                                     ');
               Sql.Add('                   AND C.TOUT_CLS   <> ''C''                                                    ');
               Sql.Add('                   AND C.TOUT_DTE   BETWEEN ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtet.Date) + '''       ');
               Sql.Add('                                        AND ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtef.Date) + '''       ');
               Sql.Add('                   AND C.DEPT_CD    = ''' + combx_MgtDept.Text + ''') AA                         ');
               Sql.Add('          GROUP BY ASSET_CLS                                                                    ');
               Sql.Add('                , MTR_CD                                                                        ');
               Sql.Add('                , MTR_SUBCD                                                                     ');
               Sql.Add('                , DEPT_CD       ) B                                                             ');
               Sql.Add('         ,(SELECT ASSET_CLS                                                                     ');
               Sql.Add('                 ,MTR_CD                                                                        ');
               Sql.Add('                 ,MTR_SUBCD                                                                     ');
               Sql.Add('                 ,SUM(DMD_QTY) TOT_DMD_QTY                                                      ');
               Sql.Add('                 ,SUM(OUT_QTY) TOT_OUT_QTY                                                      ');
               Sql.Add('             FROM (SELECT B.ASSET_CLS   ASSET_CLS                                               ');
               Sql.Add('                         ,B.MTR_CD      MTR_CD                                                  ');
               Sql.Add('                         ,B.MTR_SUBCD   MTR_SUBCD                                               ');
               Sql.Add('                         ,DMD_QTY       DMD_QTY                                                 ');
               Sql.Add('                         , 0             OUT_QTY                                                ');
               Sql.Add('                     FROM GEREQDET B                                                            ');
               Sql.Add('                         ,GEREQCMT C                                                            ');
               Sql.Add('                    WHERE B.DMD_CLS   = C.DMD_CLS                                               ');
               Sql.Add('                      AND B.DEPT_CD      = C.DEPT_CD                                            ');
               Sql.Add('                      AND B.YR           = C.YR                                                 ');
               Sql.Add('                      AND B.SEQ          = C.SEQ                                                ');
               Sql.Add('                      AND C.DMD_DTE      BETWEEN ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtet.Date) + '''     ');
               Sql.Add('                                             AND ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtef.Date) + '''     ');
               Sql.Add('                      AND C.RECE_DEPT_CD = ''' + combx_MgtDept.Text + '''                         ');
               Sql.Add('                      AND C.DMD_CLS      = ''E''                                                ');
               Sql.Add('                      AND ISNULL(C.EM_CLS_CD,''A'') IN (''A'',''B'')                            ');
               Sql.Add('                UNION ALL                                                                       ');
               Sql.Add('                   SELECT B.ASSET_CLS    ASSET_CLS                                              ');
               Sql.Add('                         ,B.MTR_CD       MTR_CD                                                 ');
               Sql.Add('                         ,B.MTR_SUBCD    MTR_SUBCD                                              ');
               Sql.Add('                         ,0              DMD_QTY                                                ');
               Sql.Add('                         ,QTY            OUT_QTY                                                ');
               Sql.Add('                     FROM GEMDPODT B                                                            ');
               Sql.Add('                         ,GEMDPOCT C                                                            ');
               Sql.Add('                    WHERE B.TOUT_CLS   = C.TOUT_CLS                                             ');
               Sql.Add('                      AND B.DEPT_CD    = C.DEPT_CD                                              ');
               Sql.Add('                      AND B.YR         = C.YR                                                   ');
               Sql.Add('                      AND B.SEQ        = C.SEQ                                                  ');
               Sql.Add('                      AND C.TOUT_CLS  <> ''C''                                                  ');
               Sql.Add('                      AND C.TOUT_DTE   BETWEEN ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtet.Date) + '''       ');
               Sql.Add('                                           AND ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtef.Date) + '''       ');
               Sql.Add('                      AND C.DEPT_CD    = ''' + combx_MgtDept.Text + ''') AA                       ');
               Sql.Add('             GROUP BY ASSET_CLS                                                                 ');
               Sql.Add('                     ,MTR_CD                                                                    ');
               Sql.Add('                     ,MTR_SUBCD     ) E                                                         ');
               Sql.Add('   WHERE A.ASSET_CLS = B.ASSET_CLS                                                              ');
               Sql.Add('     AND A.MTR_CD    = B.MTR_CD                                                                 ');
               Sql.Add('     AND A.MTR_SUBCD = B.MTR_SUBCD                                                              ');
               Sql.Add('     AND E.ASSET_CLS = B.ASSET_CLS                                                              ');
               Sql.Add('     AND E.MTR_CD    = B.MTR_CD                                                                 ');
               Sql.Add('     AND E.MTR_SUBCD = B.MTR_SUBCD                                                              ');
               Sql.Add('     AND C.DEPT_CD   = B.DEPT_CD                                                                ');
               Sql.Add('     AND D.ASSET_CLS = B.ASSET_CLS                                                              ');
               Sql.Add('     AND D.MTR_CD    = B.MTR_CD                                                                 ');
               Sql.Add('     AND D.MTR_SUBCD = B.MTR_SUBCD                                                              ');
               Sql.Add('     AND D.DTE      BETWEEN ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtet.Date) + '''             ');
               Sql.Add('                        AND  ''' + FormatDateTime('YYYY-MM-DD', dtp_Dtef.Date) + '''            ');
               Sql.Add('     AND A.ACCT_CD in (''11311'',''11312'',''11313'',''11315'' )                                ');
               Sql.Add('     AND C.DEPT_CD <> ''14AA''                                                                  ');
               Sql.Add('     AND B.OUT_QTY <> 0                                                                         ');
               Sql.Add('  ORDER BY ASSET_CLS, MTR_CD, MTR_SUBCD, DEPT_CD                                                ');
               Memo1.Text := Sql.Text;
               Open;
               if RecordCount = 0 then
               begin
                    Showmessage('조회자료가 없습니다.');
                    Exit;
               end;
          end;

          qrlblDEPT_CD.Caption := combx_MgtDept.Text;
          qrlblTOUT_DTE.caption := FormatDateTime('YYYY-MM-DD', dtp_Dtet.Date) + '~' + FormatDateTime('YYYY-MM-DD', dtp_Dtef.Date);
          if TBitBtn(Sender) = Bbt_Preview then
               QuickRep1.PreviewModal
          else
               QuickRep1.Print;
     end;

end;

procedure TGE4102S3.combx_MgtDeptClick(Sender: TObject);
begin
     if combx_MgtDept.Text = '' then exit;

     with DM1 do
     begin
          CDSet_Eqal.Active := False;
          CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
          CDSet_Eqal.Active := True;
          stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
     end;
end;

procedure TGE4102S3.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = Vk_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4102S3.FormDestroy(Sender: TObject);
begin
     GE4102S3 := nil;
end;

end.

