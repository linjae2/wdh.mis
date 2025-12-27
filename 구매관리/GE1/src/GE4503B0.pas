//--------------------------------------------------------------------------------//
//  Form Id     : GE4503R0
//  Description : 재고 결산관리 물품재고현황출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  TABLE       : GEMTSTDT, GEMTCDIT, GEMAVPRT, GEMDPSRT
//  DATE        : 1999
//  AUTHOR      : 강 윤 덕
//  수정이력    : 수정일자 : 1999, 6,21
//                수 정 자 : 박 선 미
//                수정내역 :
//--------------------------------------------------------------------------------//
unit GE4503B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     DBTables, ADODB;

type
  TGE4503R0 = class(TForm)
    DS_Inventory: TDataSource;
    CDSet_Inventory: TADOQuery;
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
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel6: TQRLabel;
    qrlblDEPT_CD: TQRLabel;
    qrlblDTE: TQRLabel;
    qrlblDEPT_NM: TQRLabel;
    QRLabel22: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText12: TQRDBText;
    QRSysData1: TQRSysData;
    QRExpr1: TQRExpr;
    QRDBText1: TQRDBText;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRBand2: TQRBand;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRGroup2: TQRGroup;
    QRDBText2: TQRDBText;
    QRDBText13: TQRDBText;
    QRBand3: TQRBand;
    QRLabel26: TQRLabel;
    QRExpr9: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr5: TQRExpr;
    QRGroup1: TQRGroup;
    QRDBText11: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand4: TQRBand;
    QRLabel25: TQRLabel;
    QRExpr8: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr6: TQRExpr;
    CDSet_InventoryASSET_CLS: TStringField;
    CDSet_InventoryMTR_CD: TStringField;
    CDSet_InventoryMTR_SUBCD: TStringField;
    CDSet_InventoryFEECD: TStringField;
    CDSet_InventoryMTR_FRCT_CLS: TStringField;
    CDSet_InventoryMTR_NM_KOR: TStringField;
    CDSet_InventoryMTR_NM_ENG2: TStringField;
    CDSet_InventorySZ: TStringField;
    CDSet_InventoryUNT: TStringField;
    CDSet_InventoryPOSI_CD: TStringField;
    CDSet_InventoryMAKER_CD: TStringField;
    CDSet_InventoryACCT_CD: TStringField;
    CDSet_InventoryVENDOR_CD: TStringField;
    CDSet_InventoryVENDOR_NM: TStringField;
    CDSet_InventoryACCT_NM: TStringField;
    CDSet_InventoryMAKER_NM: TStringField;
    CDSet_InventoryMGT_CLS: TStringField;
    CDSet_InventoryT_B_M_STCK_QTY: TFloatField;
    CDSet_InventoryT_QTY_MONY: TFloatField;
    CDSet_InventoryT_MON_AVR_USE: TFloatField;
    CDSet_InventoryT_AVE_PRC: TFloatField;

  private
    { Private declarations }
  public
    { Public declarations }
    procedure setQuery(aALL_MTR : Boolean;
                             aMGT_DEPT, aMGT_DEPTNM, aDTE, aACCT_CD_F, aACCT_CD_T, aMTR_CD_F, aMTR_CD_T: String;
                             aORDER_BY_COND  : String=' Order By MTR_CD');
  end;

var
  GE4503R0: TGE4503R0;

implementation

uses DBT1, DBT0,GeFunc, GE4503T0, GE4403T0
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGE4503R0.setQuery(aALL_MTR : Boolean;
                             aMGT_DEPT, aMGT_DEPTNM, aDTE, aACCT_CD_F, aACCT_CD_T, aMTR_CD_F, aMTR_CD_T: String;
                             aORDER_BY_COND  : String=' Order By MTR_CD');
begin

   ShowWait(1);
   Application.ProcessMessages;

   with CDSet_Inventory do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
        + CRLF + 'SELECT P.ASSET_CLS               ASSET_CLS,                               '
        + CRLF + '         P.MTR_CD                  MTR_CD,                                '
        + CRLF + '         P.MTR_SUBCD               MTR_SUBCD,                             '
        + CRLF + '         P.FEECD                   FEECD,                                 '
        + CRLF + '         P.MTR_FRCT_CLS            MTR_FRCT_CLS,                          '
        + CRLF + '         isnull(P.MTR_NM_KOR,P.MTR_NM_ENG2)   MTR_NM_KOR,                 '
        + CRLF + '         isnull(P.MTR_NM_ENG2,P.MTR_NM_KOR)   MTR_NM_ENG2,                '
        + CRLF + '         P.SZ                      SZ,                                    '
        + CRLF + '         P.UNT                     UNT,                                   '
        + CRLF + '         P.POSI_CD                 POSI_CD,                               '
        + CRLF + '         P.MAKER_CD                MAKER_CD,                              '
        + CRLF + '         P.ACCT_CD                 ACCT_CD,                               '
        + CRLF + '         P.VENDOR_CD               VENDOR_CD,                             '
        + CRLF + '         X.VENDOR_NM               VENDOR_NM,                             '
        + CRLF + '         Y.ACCT_NM                 ACCT_NM,                               '
        + CRLF + '         S.MAKER_NM                MAKER_NM,                              '
        + CRLF + '         isnull(Q.AVE_PRC, P.LST_PRC)   T_AVE_PRC,                        '
        + CRLF + '         isnull(Q.B_M_STCK_QTY, 0) T_B_M_STCK_QTY,                        '
        + CRLF + '         isnull(Q.QTY_MONY, 0)     T_QTY_MONY,                            '
        + CRLF + '         isnull(Q.MON_AVR_USE, 0)  T_MON_AVR_USE,                         '
        + CRLF + '         P.MGT_CLS                 MGT_CLS                                '
        + CRLF + '  FROM   GEMTCDIT P,                                                      '
        + CRLF + '        (SELECT                                                           '
        + CRLF + '               B.ASSET_CLS     ASSET_CLS,                                 '
        + CRLF + '               B.MTR_CD        MTR_CD,                                    '
        + CRLF + '               B.MTR_SUBCD     MTR_SUBCD,                                 '
        + CRLF + '              (SELECT AVE_PRC                                             '
        + CRLF + '                 FROM GEMAVPRT                                            '
        + CRLF + '                WHERE ASSET_CLS = B.ASSET_CLS                             '
        + CRLF + '                  AND MTR_CD    = B.MTR_CD                                '
        + CRLF + '                  AND MTR_SUBCD = B.MTR_SUBCD                             '
        + CRLF + '                  AND OCC_DTE    <= ''' + aDTE + '''                      '
        + CRLF + '             GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                        '
        + CRLF + '               HAVING OCC_DTE = MAX(OCC_DTE))  AVE_PRC,                   '
        + CRLF + '              ( SELECT B_M_STCK_QTY                                       '
        + CRLF + '                  FROM GEMTSTDT                                           '
        + CRLF + '                 WHERE ASSET_CLS = B.ASSET_CLS                            '
        + CRLF + '                   AND MTR_CD    = B.MTR_CD                               '
        + CRLF + '                   AND MTR_SUBCD = B.MTR_SUBCD                            '
        + CRLF + '                   AND DTE <=  ''' + aDTE + '''                           '
        + CRLF + '              GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                       '
        + CRLF + '                HAVING DTE = MAX(DTE) ) B_M_STCK_QTY,                     '
        + CRLF + '              (  SELECT B_M_STCK_MONY                                     '
        + CRLF + '                 FROM GEMTSTDT                                            '
        + CRLF + '                WHERE ASSET_CLS = B.ASSET_CLS                             '
        + CRLF + '                  AND MTR_CD    = B.MTR_CD                                '
        + CRLF + '                  AND MTR_SUBCD = B.MTR_SUBCD                             '
        + CRLF + '                  AND DTE <= ''' + aDTE + '''                             '
        + CRLF + '             GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                        '
        + CRLF + '               HAVING DTE = MAX(DTE) ) QTY_MONY,                          '
        + CRLF + '               D.MON_AVR_USE   MON_AVR_USE                                '
        + CRLF + '          FROM GEMTINIT B, GEMDPSRT D                                     '
        + CRLF + '         WHERE B.ASSET_CLS  = D.ASSET_CLS                                 '
        + CRLF + '           AND B.MTR_CD     = D.MTR_CD                                    '
        + CRLF + '           AND B.MTR_SUBCD  = D.MTR_SUBCD                                 '
        + CRLF + '           AND B.MGT_DEPT   = ''' + aMGT_DEPT + '''                       '
        + CRLF + '           AND B.INIT_YM    = substring( ''' + aDTE + ''',1,7)            '
        + CRLF + '        ) Q,                                                              '
        + CRLF + '        GEMANCOT S, GEVNDIFT X, GCCACCTT Y                                '
        + CRLF + '  WHERE P.ASSET_CLS  = Q.ASSET_CLS                                        '
        + CRLF + '    AND P.MTR_CD     = Q.MTR_CD                                           '
        + CRLF + '    AND P.MTR_SUBCD  = Q.MTR_SUBCD                                        '
        + CRLF + '    AND P.VENDOR_CD *= X.VENDOR_CD                                        '
        + CRLF + '    AND P.ACCT_CD   *= Y.ACCT_CD                                          '
        + CRLF + '    AND P.MAKER_CD  *= S.MAKER_CD                                         '
        + CRLF + '    AND P.MTR_CD  BETWEEN isnull(rtrim('''+ aMTR_CD_F + ''') , P.MTR_CD)  '
        + CRLF + '                      AND isnull(rtrim('''+ aMTR_CD_T + ''') , P.MTR_CD)  '
        + CRLF + '    AND P.ACCT_CD BETWEEN isnull(rtrim('''+ aACCT_CD_F+ ''') , P.ACCT_CD) '
        + CRLF + '                      AND isnull(rtrim('''+ aACCT_CD_T+ ''') , P.ACCT_CD) ';
      if aALL_MTR = False then begin
         SQL.Text := SQL.Text + CRLF + '    AND Q.B_M_STCK_QTY <> 0                                               ';
      end;
      SQL.Text := SQL.Text + CRLF + aORDER_BY_COND;
    HideWait;
    LogWrite(TraceValue, 'GE4503B0', 'setQuery' + CRLF + SQLDebug(CDSet_Inventory));
    Open;

    qrlblDept_CD.Caption := aMGT_DEPT;
    qrlblDept_NM.Caption := aMGT_DEPTNM;
    qrlblDTE.Caption     := aDTE;
  end;
end;


end.
