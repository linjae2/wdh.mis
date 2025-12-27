//--------------------------------------------------------------------------------//
//  Form Id     : GE4501R1
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE4501B2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     StdCtrls,
      ADODB;

type
  TGE4501R2 = class(TForm)
    DS_InOut: TDataSource;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel6: TQRLabel;
    QRDBText8: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel9: TQRLabel;
    qrlblFrom_YM: TQRLabel;
    qrlblDept_cd: TQRLabel;
    qrlblDEPT_NM: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel16: TQRLabel;
    QRLabel19: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr7: TQRExpr;
    QRLabel18: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel5: TQRLabel;
    QRGroup1: TQRGroup;
    groupfooter: TQRBand;
    QRBand2: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRSysData1: TQRSysData;
    QRLabel29: TQRLabel;
    QRShape3: TQRShape;
    QRLabel48: TQRLabel;
    qrlblTO_YM: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText99: TQRDBText;
    CDSet_InOut1: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    BCDField3: TBCDField;
    FloatField1: TFloatField;
    BCDField4: TBCDField;
    BCDField5: TBCDField;
    CDSet_InOut: TADOQuery;
    CDSet_InOutcaTOUT_MONY: TBCDField;
    CDSet_InOutBASIC_MONY: TBCDField;
    CDSet_InOutPUTIN_SUM_MONY: TBCDField;
    CDSet_InOutEND_MONY: TBCDField;
    CDSet_InOutBACK_POUT_SUM_MONY: TBCDField;
    CDSet_InOutA_MONY: TIntegerField;
    CDSet_InOutACCT_CD: TStringField;
    CDSet_InOutACCT_NM: TStringField;
    QRLabel10: TQRLabel;
    QRExpr8: TQRExpr;
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel19Print(sender: TObject; var Value: String);
    procedure FormCreate(Sender: TObject);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure CDSet_InOut1CalcFields(DataSet: TDataSet);
    procedure CDSet_InOutCalcFields(DataSet: TDataSet);

  private
    { Private declarations }
     bView : Boolean;
     nRecNum : Integer;
  public
    { Public declarations }
     procedure setQuery(aMGT_DEPT       : String;
                        aMGT_DEPTNM     : String;
                        aFROM_YM        : String;
                        aTO_YM          : String;
                        aFROM_ACCT      : String;
                        aTO_ACCT        : String )  ;
  end;

var
  GE4501R2: TGE4501R2;
  sAcct_cd : String;
implementation

uses DBT1, DBT9, DBT0, GeFunc
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}
procedure TGE4501R2.setQuery(aMGT_DEPT       : String;
                             aMGT_DEPTNM     : String;
                             aFROM_YM        : String;
                             aTO_YM          : String;
                             aFROM_ACCT      : String;
                             aTO_ACCT        : String )  ;
begin

   ShowWait(1);
   Application.ProcessMessages;
   with CDSet_InOut do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
                +#13#10+ ' SELECT  AA.ACCT_CD                                                            '
                +#13#10+ '       , BB.ACCT_NM                                                            '
                +#13#10+ '       , ISNULL(SUM(CC.BASIC_QTY            ),0)  BASIC_QTY                    '
                +#13#10+ '       , ISNULL(SUM(CC.BASIC_MONY           ),0)  BASIC_MONY                   '
                +#13#10+ '       , ISNULL(SUM(CC.PUTIN_SUM_QTY        ),0)  PUTIN_SUM_QTY                '
                +#13#10+ '       , ISNULL(SUM(CC.TOUT_SUM_QTY         ),0)  TOUT_SUM_QTY                 '
                +#13#10+ '       , ISNULL(SUM(CC.BACK_PUTIN_SUM_QTY   ),0)  BACK_PUTIN_SUM_QTY           '
                +#13#10+ '       , ISNULL(SUM(CC.BACK_POUT_SUM_QTY    ),0)  BACK_POUT_SUM_QTY            '
                +#13#10+ '       , ISNULL(SUM(CC.ADJ_SUM_QTY          ),0)  ADJ_SUM_QTY                  '
                +#13#10+ '       , ISNULL(SUM(CC.PUTIN_SUM_MONY       ),0)  PUTIN_SUM_MONY               '
                +#13#10+ '       , ISNULL(SUM(CC.TOUT_SUM_MONY        ),0)  TOUT_SUM_MONY                '
                +#13#10+ '       , ISNULL(SUM(CC.BACK_PUTIN_SUM_MONY  ),0)  BACK_PUTIN_SUM_MONY          '
//              +#13#10+ '       , ISNULL(SUM(CC.BACK_POUT_SUM_MONY   ),0)  BACK_POUT_SUM_MONY           '
                +#13#10+ '       , ISNULL(SUM(CC.BACK_POUT_SUM_MONY   )*-1,0)  BACK_POUT_SUM_MONY        '
                +#13#10+ '       , ISNULL(SUM(CC.ADJ_SUM_MONY         ),0)  ADJ_SUM_MONY                 '
                //+#13#10+ '       , ISNULL(SUM(CC.END_QTY              ),0)  END_QTY                      '
                +#13#10+ '       , ISNULL(SUM(CC.END_MONY             ),0)  END_MONY                     '
                +#13#10+ '       , ISNULL(SUM(CC.A_MONY              ),0)  A_MONY                     '
                +#13#10+ ' FROM GEMGTACT AA                                                              '
                +#13#10+ '    , GCCACCTT BB                                                              '
                +#13#10+ '    , ( SELECT  C.ACCT_CD                                                      '
                +#13#10+ '               ,C.ASSET_CLS                                                    '
                +#13#10+ '               ,C.MTR_CD                                                       '
                +#13#10+ '               ,C.MTR_SUBCD                                                    '
                +#13#10+ '               ,B.MGT_DEPT                                                     '
                +#13#10+ '               ,(SELECT B_M_STCK_QTY                                           '
                +#13#10+ '                   FROM GEMTSTDT                                               '
                +#13#10+ '                  WHERE DTE    <  '''+aFROM_YM+'''||''-01''                    '
                +#13#10+ '                    AND ASSET_CLS = C.ASSET_CLS                                '
                +#13#10+ '                    AND MTR_CD    = C.MTR_CD                                   '
                +#13#10+ '                    AND MTR_SUBCD = C.MTR_SUBCD                                '
                +#13#10+ '               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                           '
                +#13#10+ '                 HAVING DTE = MAX(DTE)                                         '
                +#13#10+ '                 )   BASIC_QTY                                                 '
                +#13#10+ '              , (SELECT B_M_STCK_MONY                                          '
                +#13#10+ '                   FROM GEMTSTDT                                               '
                +#13#10+ '                  WHERE DTE    <  '''+aFROM_YM+'''||''-01''                    '
                +#13#10+ '                    AND ASSET_CLS = C.ASSET_CLS                                '
                +#13#10+ '                    AND MTR_CD    = C.MTR_CD                                   '
                +#13#10+ '                    AND MTR_SUBCD = C.MTR_SUBCD                                '
                +#13#10+ '               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                           '
                +#13#10+ '                 HAVING DTE = MAX(DTE)                                         '
                +#13#10+ '                 )   BASIC_MONY                                                '
                +#13#10+ '               ,SUM(ISNULL(A.PUTIN_SUM_QTY        , 0))  PUTIN_SUM_QTY         '
                +#13#10+ '               ,SUM(ISNULL(A.TOUT_SUM_QTY         , 0))  TOUT_SUM_QTY          '
                +#13#10+ '               ,SUM(ISNULL(A.BACK_PUTIN_SUM_QTY   , 0))  BACK_PUTIN_SUM_QTY    '
                +#13#10+ '               ,SUM(ISNULL(A.BACK_POUT_SUM_QTY    , 0))  BACK_POUT_SUM_QTY     '
                +#13#10+ '               ,SUM(ISNULL(A.ADJ_SUM_QTY          , 0))  ADJ_SUM_QTY           '
                +#13#10+ '               ,SUM(ISNULL(A.PUTIN_SUM_MONY       , 0))  PUTIN_SUM_MONY        '
                +#13#10+ '               ,SUM(ISNULL(A.TOUT_SUM_MONY        , 0))  TOUT_SUM_MONY         '
                +#13#10+ '               ,SUM(ISNULL(A.BACK_PUTIN_SUM_MONY  , 0))  BACK_PUTIN_SUM_MONY   '
                +#13#10+ '               ,SUM(ISNULL(A.BACK_POUT_SUM_MONY   , 0))  BACK_POUT_SUM_MONY    '
                +#13#10+ '               ,SUM(ISNULL(A.ADJ_SUM_MONY         , 0))  ADJ_SUM_MONY          '
                +#13#10+ '               ,SUM(ISNULL(A.A_MONY        , 0))  A_MONY     '
                +#13#10+ '               ,(SELECT B_M_STCK_QTY                                           '
                +#13#10+ '                   FROM GEMTSTDT                                               '
                +#13#10+ '                  WHERE DTE    <= '''+aTO_YM+'''||''-31''                      '
                +#13#10+ '                    AND ASSET_CLS = C.ASSET_CLS                                '
                +#13#10+ '                    AND MTR_CD    = C.MTR_CD                                   '
                +#13#10+ '                    AND MTR_SUBCD = C.MTR_SUBCD                                '
                +#13#10+ '               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                           '
                +#13#10+ '                 HAVING DTE = MAX(DTE)                                         '
                +#13#10+ '                 )   END_QTY                                                   '
                +#13#10+ '                                                                               '
                +#13#10+ '               ,(SELECT B_M_STCK_MONY                                          '
                +#13#10+ '                   FROM GEMTSTDT                                               '
                +#13#10+ '                  WHERE DTE    <= '''+aTO_YM+'''||''-31''                      '
                +#13#10+ '                    AND ASSET_CLS = C.ASSET_CLS                                '
                +#13#10+ '                    AND MTR_CD    = C.MTR_CD                                   '
                +#13#10+ '                    AND MTR_SUBCD = C.MTR_SUBCD                                '
                +#13#10+ '               GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                           '
                +#13#10+ '                 HAVING DTE = MAX(DTE)                                         '
                +#13#10+ '                 )   END_MONY                                                  '
                +#13#10+ '          FROM (SELECT A.ASSET_CLS                                             '
                +#13#10+ '                      ,A.MTR_CD                                                '
                +#13#10+ '                      ,A.MTR_SUBCD                                             '
                +#13#10+ '                      ,A.B_M_STCK_QTY                                          '
                +#13#10+ '                      ,A.B_M_STCK_MONY                                         '
                +#13#10+ '                      ,A.PUTIN_SUM_QTY                                         '
                +#13#10+ '                      ,A.TOUT_SUM_QTY                                          '
                +#13#10+ '                      ,A.BACK_PUTIN_SUM_QTY                                    '
                +#13#10+ '                      ,A.BACK_POUT_SUM_QTY                                     '
                +#13#10+ '                      ,A.ADJ_SUM_QTY                                           '
                +#13#10+ '                      ,A.PUTIN_SUM_MONY                                        '
                +#13#10+ '                      ,A.TOUT_SUM_MONY                                         '
                +#13#10+ '                      ,A.BACK_PUTIN_SUM_MONY                                   '
                +#13#10+ '                      ,A.BACK_POUT_SUM_MONY                                    '
                +#13#10+ '                      ,A.ADJ_SUM_MONY                                          '
                +#13#10+ '                      ,B.A_MONY                                               '
                +#13#10+ '                  FROM GEMTSTDT A   LEFT JOIN (                                '
                +#13#10+ '     SELECT b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD, a.TOUT_DTE                     '
                +#13#10+ '          , SUM(Convert(Integer, isNull(d.AVE_PRC, 0) * isNull(b.QTY, 0))) A_MONY               '
                +#13#10+ '     FROM GEMDPOCT a JOIN GEMDPODT b                                           '
                +#13#10+ '            ON a.TOUT_CLS = b.TOUT_CLS and a.DEPT_CD = b.DEPT_CD and a.YR = b.YR and a.SEQ = b.SEQ '
                +#13#10+ '                LEFT JOIN GEMAVPRT d                                           '
                +#13#10+ '            ON b.ASSET_CLS = d.ASSET_CLS and b.MTR_CD = d.MTR_CD and b.MTR_SUBCD = d.MTR_SUBCD and a.TOUT_DTE = d.OCC_DTE '
                +#13#10+ '     WHERE RECE_DEPT_CD = ''11A0''                                             '
                +#13#10+ '       AND a.TOUT_DTE           BETWEEN '''+aFROM_YM+'''||''-01''              '
                +#13#10+ '                                    AND '''+aTO_YM+'''||''-31''                '
                +#13#10+ '    GROUP BY b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD, a.TOUT_DTE                    '
                +#13#10+ '    ) B ON A.ASSET_CLS = B.ASSET_CLS AND A.MTR_CD = B.MTR_CD AND A.MTR_SUBCD = B.MTR_SUBCD AND A.DTE = B.TOUT_DTE '
                +#13#10+ '                 WHERE A.DTE    BETWEEN '''+aFROM_YM+'''||''-01''              '
                +#13#10+ '                                    AND '''+aTO_YM+'''||''-31''              '
                +#13#10+ '                   AND A.ASSET_CLS = ''1'') A                                  '
                +#13#10+ '              ,( SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, INIT_YM, MGT_DEPT        '
                +#13#10+ '                FROM GEMTINIT                                                  '
                +#13#10+ '               WHERE 1 = 1                         '
                //+#13#10+ '                 AND INIT_YM BETWEEN '''+aFROM_YM+'''                          '
                //+#13#10+ '                                 AND '''+aTO_YM+'''                            '
                +#13#10+ '                 AND MGT_DEPT   = '''+aMGT_DEPT+'''                            '
                +#13#10+ '                 AND ASSET_CLS  = ''1''                                        '
                +#13#10+ '              GROUP BY  ASSET_CLS, MTR_CD, MTR_SUBCD,MGT_DEPT                  '
                +#13#10+ '              HAVING INIT_YM = MAX(INIT_YM)   ) B                              '
                +#13#10+ '              ,GEMTCDIT C                                                      '
                +#13#10+ ' WHERE A.ASSET_CLS =* B.ASSET_CLS                                              '
                +#13#10+ '   AND A.MTR_CD    =* B.MTR_CD                                                 '
                +#13#10+ '   AND A.MTR_SUBCD =* B.MTR_SUBCD                                              '
                +#13#10+ '   AND B.ASSET_CLS =  C.ASSET_CLS                                              '
                +#13#10+ '   AND B.MTR_CD    =  C.MTR_CD                                                 '
                +#13#10+ '   AND B.MTR_SUBCD =  C.MTR_SUBCD                                              '
                +#13#10+ '   AND C.ASSET_CLS =  ''1''                                                    '
                +#13#10+ '   AND C.MGT_DEPT  =  '''+aMGT_DEPT+'''                                        '
                +#13#10+ '   AND C.ACCT_CD BETWEEN ISNULL(RTRIM('''+aFROM_ACCT+'''),C.ACCT_CD)           '
                +#13#10+ '                     AND ISNULL(RTRIM('''+aTO_ACCT+'''),C.ACCT_CD)             '
                +#13#10+ ' GROUP BY C.ACCT_CD                                                            '
                +#13#10+ '         ,C.ASSET_CLS                                                          '
                +#13#10+ '         ,C.MTR_CD                                                             '
                +#13#10+ '         ,C.MTR_SUBCD                                                          '
                +#13#10+ '         ,B.MGT_DEPT  ) CC                                                     '
                +#13#10+ ' WHERE CC.ASSET_CLS    =* AA.ASSET_CLS                                         '
                +#13#10+ '   AND CC.ACCT_CD      =* AA.ACCT_CD                                           '
                +#13#10+ '   AND CC.MGT_DEPT     =* AA.MGT_DEPT_CD                                       '
                +#13#10+ '   AND BB.ACCT_CD      = AA.ACCT_CD                                            '
                +#13#10+ '   AND AA.MGT_DEPT_CD  = '''+aMGT_DEPT+'''                                     '
                +#13#10+ '   AND AA.ASSET_CLS    = ''1''                                                 '
                +#13#10+ ' GROUP BY AA.ACCT_CD, BB.ACCT_NM                                               ';
      LogWrite(TraceValue, 'TGE4501R2', 'setQuery' + CRLF + SQLDebug(CDSet_InOut));
      Open;
      HideWait;
      qrlblDept_cd.Caption := aMGT_DEPT;
      qrlblDept_NM.Caption := aMGT_DEPTNM;
      qrlblFrom_YM.Caption := aFROM_YM;
      qrlblTO_YM.Caption   := aTO_YM;
   end;
end;



procedure TGE4501R2.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
  inc(nRecNum);
end;


procedure TGE4501R2.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
//   QRLabel5.Enabled := not(bView);
//  QRImage1.Enabled := not(bView);
//   QRLabel10.Enabled := not(bView);
end;


procedure TGE4501R2.QRLabel19Print(sender: Tobject; var Value: String);
begin
   if QRSysData1.Caption <> '0' then
    Value := IntToStr(nRecNum)
   else Value := IntToStr(0);
end;


procedure TGE4501R2.FormCreate(Sender: TObject);
begin
   nRecNum := 0;
end;


procedure TGE4501R2.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   nRecNum := 0;
end;


procedure TGE4501R2.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    bView := (QuickRep1.RecordNumber = QuickRep1.RecordCount);
    if (CDSet_InOut.FieldByName('BACK_POUT_SUM_MONY').AsInteger = 0) then
    begin
        QRShape3.Top := 26;
        QRBand2.Height := 30;
    end else
    begin
        QRShape3.Top := 44;
        QRBand2.Height := 48;
    end
end;



procedure TGE4501R2.QRLabel21Print(sender: TObject; var Value: String);
begin
   Value := IntToStr(QuickRep1.RecordCount);
end;


procedure TGE4501R2.CDSet_InOut1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caTOUT_MONY').AsFloat := FieldByName('basic_mony').AsFloat
                                          + FieldByName('PUTIN_SUM_MONY').AsFloat
                                          + FieldByName('BACK_POUT_SUM_MONY').AsFloat
                                          - FieldByName('End_mony').AsFloat;
   end;
end;

procedure TGE4501R2.CDSet_InOutCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caTOUT_MONY').AsFloat := FieldByName('basic_mony').AsFloat
                                          + FieldByName('PUTIN_SUM_MONY').AsFloat
                                          + FieldByName('BACK_POUT_SUM_MONY').AsFloat
                                          - FieldByName('A_MONY').AsFloat
                                          - FieldByName('End_mony').AsFloat;
   end;
end;

end.
