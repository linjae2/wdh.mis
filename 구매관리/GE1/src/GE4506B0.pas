unit GE4506B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,    
  ADODB, StdCtrls, Mask, DBCtrls;

type
  TGE4506R0 = class(TForm)
    CDSet_MtrQry: TADOQuery;
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRDBT12: TQRDBText;
    QRDBT13: TQRDBText;
    QRDBT14: TQRDBText;
    QRDBT15: TQRDBText;
    QRDBT16: TQRDBText;
    QRDBT17: TQRDBText;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    TitleBand1: TQRBand;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel18: TQRLabel;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr3: TQRExpr;
    QRExpr6: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRLabel25: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    qrlblFROM_DTE: TQRLabel;
    qrlblDept_nm: TQRLabel;
    qrlblTO_DTE: TQRLabel;
    QRLb11: TQRLabel;
    qrlblDept_cd: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr10: TQRExpr;
    QRLabel24: TQRLabel;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRDBText1: TQRDBText;
    QRLabel26: TQRLabel;
    CDSet_MtrQryACCT_CD: TStringField;
    CDSet_MtrQryASSET_CLS: TStringField;
    CDSet_MtrQryMTR_CD: TStringField;
    CDSet_MtrQryMTR_SUBCD: TStringField;
    CDSet_MtrQryMGT_DEPT: TStringField;
    CDSet_MtrQryMTR_NM_KOR: TStringField;
    CDSet_MtrQryMTR_NM_ENG2: TStringField;
    CDSet_MtrQrySZ: TStringField;
    CDSet_MtrQryUNT: TStringField;
    CDSet_MtrQryMAKER_CD: TStringField;
    CDSet_MtrQryMAKER_NM: TStringField;
    CDSet_MtrQryBASIC_QTY: TBCDField;
    CDSet_MtrQryBASIC_MONY: TBCDField;
    CDSet_MtrQryPUTIN_SUM_QTY: TBCDField;
    CDSet_MtrQryTOUT_SUM_QTY: TBCDField;
    CDSet_MtrQryBACK_PUTIN_SUM_QTY: TBCDField;
    CDSet_MtrQryBACK_POUT_SUM_QTY: TBCDField;
    CDSet_MtrQryADJ_SUM_QTY: TBCDField;
    CDSet_MtrQryPUTIN_SUM_MONY: TBCDField;
    CDSet_MtrQryTOUT_SUM_MONY: TBCDField;
    CDSet_MtrQryBACK_PUTIN_SUM_MONY: TBCDField;
    CDSet_MtrQryBACK_POUT_SUM_MONY: TBCDField;
    CDSet_MtrQryADJ_SUM_MONY: TBCDField;
    CDSet_MtrQryEND_QTY: TBCDField;
    CDSet_MtrQryEND_MONY: TBCDField;
    CDSet_MtrQrycaBACK_QTY: TFloatField;
    CDSet_MtrQrycaBACK_MONY: TFloatField;
    CDSet_MtrQryZEROYN: TIntegerField;
    QRLabel27: TQRLabel;
    CDSet_MtrQryLST_PRC: TBCDField;
    CDSet_MtrQryCONT_YN: TStringField;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    QRDBT18: TQRDBText;
    QRLabel28: TQRLabel;
    QRDBT19: TQRDBText;
    CDSet_MtrQryVENDOR_NM: TStringField;
    procedure QRDBT2Print(sender: TObject; var Value: String);
    procedure CDSet_MtrQryCalcFields(DataSet: TDataSet);
  private
       
    { Private declarations }
  public
    { Public declarations }
     procedure  setQuery(aALL_MTR : Boolean;
                         aMGT_DEPT       : String;
                         aMGT_DEPTNM     : String;
                         aFROM_DTE       : String;
                         aTO_DTE         : String;
                         aFROM_ACCT      : String='';
                         aTO_ACCT        : String='';
                         aFROM_MTR       : String='';
                         aTO_MTR         : String='';
                         aORDER_BY       : String='order by ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD ')     ;
  end;

var
  GE4506R0: TGE4506R0;

implementation

uses DBT1, DBT9, DBT0, GEFunc;

{$R *.DFM}
procedure TGE4506R0.setQuery(aALL_MTR : Boolean;
                         aMGT_DEPT       : String;
                         aMGT_DEPTNM     : String;
                         aFROM_DTE       : String;
                         aTO_DTE         : String;
                         aFROM_ACCT      : String='';
                         aTO_ACCT        : String='';
                         aFROM_MTR       : String='';
                         aTO_MTR         : String='';
                         aORDER_BY       : String='order by ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD ')     ;
begin
   with CDSet_MtrQry do
   begin

     ShowWait(1);
     Application.ProcessMessages;

     Close;
     SQL.CLear;
     SQL.Text := SQL.Text
               + ' SELECT  C.ACCT_CD                                                          '
               + '        ,C.ASSET_CLS                                                        '
               + '        ,C.MTR_CD                                                           '
               + '        ,C.MTR_SUBCD                                                        '
               + '        ,B.MGT_DEPT                                                         '
               + '        ,C.MTR_NM_KOR                                                       '
               + '        ,C.MTR_NM_ENG2                                                      '
               + '        ,C.SZ                                                               '
               + '        ,C.UNT                                                              '
               + '        ,C.MAKER_CD                                                         '
               + '        ,(SELECT VENDOR_NM                                                  '
               + '               FROM GEVNDIFT                                                '
               + '              WHERE VENDOR_CD = (SELECT VENDOR_CD                           '
               + '                                   FROM GEMTCDIT                            '
               + '                                  WHERE ASSET_CLS = C.ASSET_CLS             '
               + '                                    AND MTR_CD = C.MTR_CD                   '
               + '                                    AND MTR_SUBCD = C.MTR_SUBCD)) VENDOR_NM '
               + '        ,(SELECT LST_PRC                                                    '
               + '            FROM GEMTCDIT                                                   '
               + '           WHERE ASSET_CLS = C.ASSET_CLS                                    '
               + '             AND MTR_CD = C.MTR_CD                                          '
               + '             AND MTR_SUBCD = C.MTR_SUBCD)  LST_PRC                          '
               + '        ,(SELECT PRC_CONT_YN                                                '
               + '            FROM GEMTCDIT                                                   '
               + '           WHERE ASSET_CLS = C.ASSET_CLS                                    '
               + '             AND MTR_CD = C.MTR_CD                                          '
               + '             AND MTR_SUBCD = C.MTR_SUBCD) CONT_YN                           '
               + '        ,(SELECT MAKER_NM                                                   '
               + '            FROM GEMANCOT                                                   '
               + '           WHERE MAKER_CD = C.MAKER_CD)           MAKER_NM                  '
               + '        ,isnull((SELECT B_M_STCK_QTY                                        '
               + '            FROM GEMTSTDT                                                   '
               + '           WHERE DTE    <  '''+aFROM_DTE+'''                                '
               + '             AND ASSET_CLS = C.ASSET_CLS                                    '
               + '             AND MTR_CD    = C.MTR_CD                                       '
               + '             AND MTR_SUBCD = C.MTR_SUBCD                                    '
               + '        GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                               '
               + '          HAVING DTE = MAX(DTE) ),0)              BASIC_QTY                 '
               + '        ,isnull((SELECT B_M_STCK_MONY                                       '
               + '            FROM GEMTSTDT                                                   '
               + '           WHERE DTE    <  '''+aFROM_DTE+'''                                '
               + '             AND ASSET_CLS = C.ASSET_CLS                                    '
               + '             AND MTR_CD    = C.MTR_CD                                       '
               + '             AND MTR_SUBCD = C.MTR_SUBCD                                    '
               + '        GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                               '
               + '          HAVING DTE = MAX(DTE) ),0)              BASIC_MONY                '
               + '        ,COUNT(A.MTR_CD)                          INOUT_CNT                 '
               + '        ,SUM(ISNULL(A.PUTIN_SUM_QTY        , 0))  PUTIN_SUM_QTY             '
               + '        ,SUM(ISNULL(A.TOUT_SUM_QTY         , 0))  TOUT_SUM_QTY              '
               + '        ,SUM(ISNULL(A.BACK_PUTIN_SUM_QTY   , 0))  BACK_PUTIN_SUM_QTY        '
               + '        ,SUM(ISNULL(A.BACK_POUT_SUM_QTY    , 0))  BACK_POUT_SUM_QTY         '
               + '        ,SUM(ISNULL(A.ADJ_SUM_QTY          , 0))  ADJ_SUM_QTY               '
               + '        ,SUM(ISNULL(A.PUTIN_SUM_MONY       , 0))  PUTIN_SUM_MONY            '
               + '        ,SUM(ISNULL(A.TOUT_SUM_MONY        , 0))  TOUT_SUM_MONY             '
               + '        ,SUM(ISNULL(A.BACK_PUTIN_SUM_MONY  , 0))  BACK_PUTIN_SUM_MONY       '
               + '        ,SUM(ISNULL(A.BACK_POUT_SUM_MONY   , 0))  BACK_POUT_SUM_MONY        '
               + '        ,SUM(ISNULL(A.ADJ_SUM_MONY         , 0))  ADJ_SUM_MONY              '
               + '        ,isnull((SELECT B_M_STCK_QTY                                        '
               + '            FROM GEMTSTDT                                                   '
               + '           WHERE DTE    <= '''+aTO_DTE+'''                                  '
               + '             AND ASSET_CLS = C.ASSET_CLS                                    '
               + '             AND MTR_CD    = C.MTR_CD                                       '
               + '             AND MTR_SUBCD = C.MTR_SUBCD                                    '
               + '        GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                               '
               + '          HAVING DTE = MAX(DTE)  ),0)             END_QTY                   '
               + '        ,isnull((SELECT B_M_STCK_MONY                                       '
               + '            FROM GEMTSTDT                                                   '
               + '           WHERE DTE    <= '''+aTO_DTE+'''                                  '
               + '             AND ASSET_CLS = C.ASSET_CLS                                    '
               + '             AND MTR_CD    = C.MTR_CD                                       '
               + '             AND MTR_SUBCD = C.MTR_SUBCD                                    '
               + '        GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                               '
               + '          HAVING DTE = MAX(DTE) ),0)              END_MONY                  '
               + '   FROM (SELECT A.ASSET_CLS                                                 '
               + '               ,A.MTR_CD                                                    '
               + '               ,A.MTR_SUBCD                                                 '
               + '               ,A.B_M_STCK_QTY                                              '
               + '               ,A.B_M_STCK_MONY                                             '
               + '               ,A.PUTIN_SUM_QTY                                             '
               + '               ,A.TOUT_SUM_QTY                                              '
               + '               ,A.BACK_PUTIN_SUM_QTY                                        '
               + '               ,A.BACK_POUT_SUM_QTY                                         '
               + '               ,A.ADJ_SUM_QTY                                               '
               + '               ,A.PUTIN_SUM_MONY                                            '
               + '               ,A.TOUT_SUM_MONY                                             '
               + '               ,A.BACK_PUTIN_SUM_MONY                                       '
               + '               ,A.BACK_POUT_SUM_MONY                                        '
               + '               ,A.ADJ_SUM_MONY                                              '
               + '           FROM GEMTSTDT A                                                  '
               + '          WHERE A.DTE    BETWEEN '''+aFROM_DTE+'''                          '
               + '                             AND '''+aTO_DTE+''') A                         '
               + '             ,( SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, INIT_YM, MGT_DEPT      '
               + '               FROM GEMTINIT                                                '
               + '              WHERE INIT_YM BETWEEN '''+Copy(aFROM_DTE,1,7)+'''             '
               + '                                AND '''+Copy(aTO_DTE,1,7)+'''               '
               + '                AND MGT_DEPT   = '''+aMGT_DEPT+'''                          '
               + '             GROUP BY  ASSET_CLS, MTR_CD, MTR_SUBCD                         '
               + '             HAVING INIT_YM = MAX(INIT_YM)   ) B                            '
               + '             ,GEMTCDIT C                                                    '
               + ' WHERE A.ASSET_CLS =* B.ASSET_CLS                                           '
               + '   AND A.MTR_CD    =* B.MTR_CD                                              '
               + '   AND A.MTR_SUBCD =* B.MTR_SUBCD                                           '
               + '   AND B.ASSET_CLS =  C.ASSET_CLS                                           '
               + '   AND B.MTR_CD    =  C.MTR_CD                                              '
               + '   AND B.MTR_SUBCD =  C.MTR_SUBCD                                           '
               + '   AND C.ASSET_CLS = ''1''                                                  '
               + '   AND C.MTR_CD  BETWEEN ISNULL(RTRIM('''+aFROM_MTR+'''),C.MTR_CD)          '
               + '                     AND ISNULL(RTRIM('''+aTO_MTR+''')  ,C.MTR_CD)          '
               + '   AND C.ACCT_CD BETWEEN ISNULL(RTRIM('''+aFROM_ACCT+'''),C.ACCT_CD)        '
               + '                     AND ISNULL(RTRIM('''+aTO_ACCT+''')  ,C.ACCT_CD)        '
               + ' GROUP BY C.ACCT_CD                                                         '
               + '        ,C.ASSET_CLS                                                        '
               + '        ,C.MTR_CD                                                           '
               + '        ,C.MTR_SUBCD                                                        '
               + '        ,B.MGT_DEPT                                                         '
               + '        ,C.MTR_NM_KOR                                                       '
               + '        ,C.MTR_NM_ENG2                                                      '
               + '        ,C.SZ                                                               '
               + '        ,C.UNT                                                              '
               + '        ,C.MAKER_CD                                                         ';


      Open;
      HideWait;
      if aALL_MTR=False then  //수량 0 인 품목 불포함
      begin
         Filtered := False;
         Filter   := 'INOUT_CNT <> ''0'' OR END_QTY <> ''0'' OR BASIC_QTY <> ''0''';

         Filtered := True;
      end;
      qrlblDEPT_CD.Caption  := aMGT_DEPT;
      qrlblDEPT_NM.Caption  := aMGT_DEPTNM;

      qrlblFROM_DTE.Caption := aFROM_DTE;
      qrlblTO_DTE.Caption := aTO_DTE;
   end;
end;


procedure TGE4506R0.QRDBT2Print(sender: TObject; var Value: String);
begin
  if Value = '01' then Value := '';
end;

procedure TGE4506R0.CDSet_MtrQryCalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caBACK_QTY').AsFloat := FieldByName('BACK_PUTIN_SUM_QTY').AsFloat
                                         - FieldByName('BACK_POUT_SUM_QTY').AsFloat ;
      FieldByName('caBACK_MONY').AsFloat := FieldByName('BACK_PUTIN_SUM_MONY').AsFloat
                                         - FieldByName('BACK_POUT_SUM_MONY').AsFloat ;
   end;

end;

end.
