unit GE4504B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,     Mask,
  Grids, DBGrids,     ADODB;

type
  TGE4504R0 = class(TForm)
    DS_Mtrio: TDataSource;
    DS_before: TDataSource;
    CDSet_Mtrio: TADOQuery;
    CDSet_MtrioPUTIN_DTE: TStringField;
    CDSet_MtrioVENDOR_NM: TStringField;
    CDSet_MtrioSUB_DOC_NO: TStringField;
    CDSet_MtrioPRC: TBCDField;
    CDSet_MtrioPUTIN_QTY: TBCDField;
    CDSet_MtrioPUTIN_MONY: TBCDField;
    CDSet_MtrioTOUT_QTY: TBCDField;
    CDSet_MtrioTOUT_MONY: TBCDField;
    CDSet_MtrioPUTIN_NUM: TStringField;
    CDSet_MtrioASSET_CLS: TStringField;
    CDSet_MtrioMTR_CD: TStringField;
    CDSet_MtrioMTR_SUBCD: TStringField;
    CDSet_MtrioMTR_NM_ENG2: TStringField;
    CDSet_MtrioMTR_NM_KOR: TStringField;
    CDSet_MtrioSZ: TStringField;
    CDSet_MtrioUNT: TStringField;
    CDSet_MtrioMAKER_NM: TStringField;
    CDSet_MtrioACCT_CD: TStringField;
    CDSet_before: TADOQuery;
    CDSet_beforeMTR_CD: TStringField;
    CDSet_beforeDTE: TStringField;
    CDSet_beforeT_STCK: TBCDField;
    CDSet_beforeT_STCK_MONY: TBCDField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRDBT3: TQRDBText;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLb9: TQRLabel;
    QRLb10: TQRLabel;
    QRLb12: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRLb11: TQRLabel;
    QRLabel25: TQRLabel;
    QRLb27: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel13: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLb31: TQRLabel;
    QRLb32: TQRLabel;
    QRDBText1: TQRDBText;
    QRShape4: TQRShape;
    QRShape6: TQRShape;
    QRLabel22: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRLabel26: TQRLabel;
    QRLb1: TQRLabel;
    QRLb2: TQRLabel;
    QRExpr6: TQRExpr;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    DetailBand1: TQRBand;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT10: TQRDBText;
    QRDBT11: TQRDBText;
    QRDBT12: TQRDBText;
    QRDBT13: TQRDBText;
    QRDBT14: TQRDBText;
    QRDBT15: TQRDBText;
    QRDBT18: TQRDBText;
    QRLb28: TQRLabel;
    QRLb29: TQRLabel;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRLb24: TQRLabel;
    QRLb30: TQRLabel;
    QRShape3: TQRShape;
    QRBand3: TQRBand;
    QRLabel24: TQRLabel;
    QRShape5: TQRShape;
    QRLabel23: TQRLabel;
    procedure FormCreate(Sender: TObject);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure setQuery(aALL_MTR : Boolean;
                             aMGT_DEPT       ,
                             aMGT_DEPTNM     ,
                             aFROM_DTE       ,
                             aTO_DTE         ,
                             aFROM_ACCT      ,
                             aTO_ACCT        ,
                             aFROM_MTR       ,
                             aTO_MTR         : String )  ;
  end;

var
  GE4504R0: TGE4504R0;
  f_qty,m_qty,tf_qty,tm_qty,bf_qty,bm_qty:Extended;
  ncnt : Integer;

implementation

uses DBT4,DBT0,GeFunc;

{$R *.DFM}


procedure TGE4504R0.setQuery(aALL_MTR : Boolean;
                             aMGT_DEPT       ,
                             aMGT_DEPTNM     ,
                             aFROM_DTE       ,
                             aTO_DTE         ,
                             aFROM_ACCT      ,
                             aTO_ACCT        ,
                             aFROM_MTR       ,
                             aTO_MTR         : String )  ;

begin
   ShowWait(1);
   Application.ProcessMessages;

   with CDSet_Mtrio do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
             +#13#10+' SELECT   AA.PUTIN_DTE                                                      PUTIN_DTE                            '
             +#13#10+'         ,AA.VENDOR_NM                                                      VENDOR_NM                            '
             +#13#10+'         ,AA.SUB_DOC_NO                                                     SUB_DOC_NO                           '
             +#13#10+'         ,AA.PRC                                                            PRC                                  '
             +#13#10+'         ,AA.PUTIN_QTY                                                      PUTIN_QTY                            '
             +#13#10+'         ,AA.PUTIN_MONY                                                     PUTIN_MONY                           '
             +#13#10+'         ,AA.TOUT_QTY                                                       TOUT_QTY                             '
             +#13#10+'         ,AA.TOUT_MONY                                                      TOUT_MONY                            '
             +#13#10+'         ,AA.PUTIN_NUM                                                      PUTIN_NUM                            '
             +#13#10+'         ,CC.ASSET_CLS                                                      ASSET_CLS                            '
             +#13#10+'         ,CC.MTR_CD                                                         MTR_CD                               '
             +#13#10+'         ,CC.MTR_SUBCD                                                      MTR_SUBCD                            '
             +#13#10+'         ,CC.MTR_NM_ENG2                                                    MTR_NM_ENG2                          '
             +#13#10+'         ,CC.MTR_NM_KOR                                                     MTR_NM_KOR                           '
             +#13#10+'         ,CC.SZ                                                             SZ                                   '
             +#13#10+'         ,CC.UNT                                                            UNT                                  '
             +#13#10+'         ,CC.ACCT_CD                                                        ACCT_CD                              '
             +#13#10+'         ,(select MAKER_NM                                                                                       '
             +#13#10+'             from GEMANCOT                                                                                       '
             +#13#10+'            where MAKER_CD = CC.MAKER_CD )                                  MAKER_NM                             '
             +#13#10+'    from GEMTCDIT CC                                                                                             '
             +#13#10+'        ,( SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, INIT_YM, MGT_DEPT                                                '
             +#13#10+'             FROM GEMTINIT                                                                                       '
             +#13#10+'            WHERE INIT_YM BETWEEN isnull(rtrim('''+Copy(aFROM_DTE,1,7)  + '''  ), INIT_YM )                      '
             +#13#10+'                              AND isnull(rtrim('''+Copy(aTO_DTE  ,1,7)  + '''  ), INIT_YM )                      '
             +#13#10+'              AND MGT_DEPT   = '''+aMGT_DEPT+'''                                                                 '
             +#13#10+'         GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                                                                   '
             +#13#10+'           HAVING INIT_YM = MAX(INIT_YM)   ) BB                                                                  '
             +#13#10+'       ,( SELECT  ''IN''                                                               CLS                      '
             +#13#10+'                ,A.PUTIN_DTE                                                           PUTIN_DTE                 '
             +#13#10+'                ,D.VENDOR_NM                                                           VENDOR_NM                 '
             +#13#10+'                ,A.SUB_DOC_NO                                                          SUB_DOC_NO                '
             +#13#10+'                ,(CASE WHEN A.PUTIN_CLS=''C'' THEN C.AVE_PRC ELSE B.PRC END)           PRC                       '
             +#13#10+'                ,B.QTY * (CASE WHEN A.PUTIN_CLS =''C'' THEN -1 ELSE 1 END)             PUTIN_QTY                 '
             +#13#10+'                ,(CASE WHEN A.PUTIN_CLS=''C'' THEN round(B.QTY * C.AVE_PRC,0)*-1 ELSE B.PUTIN_MONY END)   PUTIN_MONY '
             +#13#10+'                ,convert(numeric(12,2),0.0)                                            TOUT_QTY                  '
             +#13#10+'                ,convert(numeric(16,2),0.0)                                            TOUT_MONY                 '
             +#13#10+'                ,A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)   PUTIN_NUM           '
             +#13#10+'                ,B.ASSET_CLS                                                           ASSET_CLS                 '
             +#13#10+'                ,B.MTR_CD                                                              MTR_CD                    '
             +#13#10+'                ,B.MTR_SUBCD                                                           MTR_SUBCD                 '
             +#13#10+'            FROM GEMDPICT A, GEMDPIDT B, GEVNDIFT D, GEMAVPRT C                                                  '
             +#13#10+'           WHERE A.PUTIN_CLS            = B.PUTIN_CLS                                                            '
             +#13#10+'             AND A.DEPT_CD              = B.DEPT_CD                                                              '
             +#13#10+'             AND A.YR                   = B.YR                                                                   '
             +#13#10+'             AND A.SEQ                  = B.SEQ                                                                  '
             +#13#10+'             AND D.VENDOR_CD            = A.VENDOR_CD                                                            '
             +#13#10+'             AND A.DEPT_CD              = '''+aMGT_DEPT+'''                                                      '
             +#13#10+'             AND C.ASSET_CLS            = B.ASSET_CLS                                                            '
             +#13#10+'             AND C.MTR_CD               = B.MTR_CD                                                               '
             +#13#10+'             AND C.MTR_SUBCD            = B.MTR_SUBCD                                                            '
             +#13#10+'             AND C.OCC_DTE              = A.PUTIN_DTE                                                            '
             +#13#10+'             AND B.QTY                 <> 0                                                                      '
             +#13#10+'             AND B.MTR_CD     BETWEEN isnull(rtrim('''+aFROM_MTR  + ''' ), B.MTR_CD )                            '
             +#13#10+'                                  AND isnull(rtrim('''+aTO_MTR    + ''' ), B.MTR_CD )                            '
             +#13#10+'             AND A.PUTIN_DTE  BETWEEN isnull(rtrim('''+ aFROM_DTE  + '''  ), A.PUTIN_DTE )                       '
             +#13#10+'                                  AND isnull(rtrim('''+ aTO_DTE    + '''  ), A.PUTIN_DTE )                       '
             +#13#10+'       union all                                                                                                 '
             +#13#10+'        SELECT   ''OUT''                                                               CLS                       '
             +#13#10+'                 ,A.TOUT_DTE                                                           PUTIN_DTE                 '
             +#13#10+'                 ,D.DEPT_NM                                                            VENDOR_NM                 '
             +#13#10+'                 ,A.SUB_DOC_NO                                                         SUB_DOC_NO                '
             +#13#10+'                 ,C.AVE_PRC                                                            PRC                       '
             +#13#10+'                 ,convert(numeric(12,2),0.0)                                           PUTIN_QTY                 '
             +#13#10+'                 ,convert(numeric(16,2),0.0)                                           PUTIN_MONY                '
             +#13#10+'                 ,B.QTY * (CASE WHEN A.TOUT_CLS=''C'' THEN -1 ELSE 1 END)                TOUT_QTY                '
             +#13#10+'                 ,round(B.QTY * C.AVE_PRC,0) * (CASE WHEN A.TOUT_CLS=''C'' THEN -1 ELSE 1 END)  TOUT_MONY        '
             +#13#10+'                  ,A.TOUT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)  PUTIN_NUM           '
             +#13#10+'                  ,B.ASSET_CLS                                                         ASSET_CLS                 '
             +#13#10+'                  ,B.MTR_CD                                                            MTR_CD                    '
             +#13#10+'                  ,B.MTR_SUBCD                                                         MTR_SUBCD                 '
             +#13#10+'            FROM GEMDPOCT A                                                                                      '
             +#13#10+'               , GEMDPODT B                                                                                      '
             +#13#10+'               , CCDEPART D                                                                                      '
             +#13#10+'               , GEMAVPRT C                                                                                      '
             +#13#10+'           WHERE A.TOUT_CLS             = B.TOUT_CLS                                                             '
             +#13#10+'             AND A.DEPT_CD              = B.DEPT_CD                                                              '
             +#13#10+'             AND A.YR                   = B.YR                                                                   '
             +#13#10+'             AND A.SEQ                  = B.SEQ                                                                  '
             +#13#10+'             AND D.DEPT_CD              = A.RECE_DEPT_CD                                                         '
             +#13#10+'             AND A.DEPT_CD              = '''+aMGT_DEPT+'''                                                      '
             +#13#10+'             AND C.ASSET_CLS            = B.ASSET_CLS                                                            '
             +#13#10+'             AND C.MTR_CD               = B.MTR_CD                                                               '
             +#13#10+'             AND C.MTR_SUBCD            = B.MTR_SUBCD                                                            '
             +#13#10+'             AND C.OCC_DTE              = A.TOUT_DTE                                                             '
             +#13#10+'             AND B.QTY                 <> 0                                                                      '
             +#13#10+'             AND B.MTR_CD    BETWEEN isnull(rtrim('''+aFROM_MTR  + ''' ), B.MTR_CD )                             '
             +#13#10+'                                 AND isnull(rtrim('''+aTO_MTR    + ''' ), B.MTR_CD )                             '
             +#13#10+'             AND A.TOUT_DTE  BETWEEN isnull(rtrim('''+ aFROM_DTE  + '''  ), A.TOUT_DTE )                         '
             +#13#10+'                                 AND isnull(rtrim('''+ aTO_DTE    + '''  ), A.TOUT_DTE )       ) AA              '
             +#13#10+'    where CC.ACCT_CD   BETWEEN isnull(rtrim('''+aFROM_ACCT + ''' ), CC.ACCT_CD   )                               '
             +#13#10+'                           AND isnull(rtrim('''+aTO_ACCT   + ''' ), CC.ACCT_CD   )                               '
             +#13#10+'      AND CC.ASSET_CLS = ''1''                                                                                   '
             +#13#10+'      AND CC.MTR_CD    BETWEEN isnull(rtrim('''+aFROM_MTR  + ''' ), CC.MTR_CD )                                  '
             +#13#10+'                           AND isnull(rtrim('''+aTO_MTR    + ''' ), CC.MTR_CD )                                  '
             +#13#10+'      AND BB.ASSET_CLS =  CC.ASSET_CLS                                                                           '
             +#13#10+'      AND BB.MTR_CD    =  CC.MTR_CD                                                                              '
             +#13#10+'      AND BB.MTR_SUBCD =  CC.MTR_SUBCD                                                                           ' ;

     if aALL_MTR then   //재고/수불이 없는 품목 포함일경우
        SQL.Text := SQL.Text
             +#13#10+'      AND AA.ASSET_CLS =* CC.ASSET_CLS                                                                           '
             +#13#10+'      AND AA.MTR_CD    =* CC.MTR_CD                                                                              '
             +#13#10+'      AND AA.MTR_SUBCD =* CC.MTR_SUBCD                                                                           '
     else               //재고/수불이 없는 품목 제외일경우
        SQL.Text := SQL.Text
             +#13#10+'      AND AA.ASSET_CLS =  CC.ASSET_CLS                                                                           '
             +#13#10+'      AND AA.MTR_CD    =  CC.MTR_CD                                                                              '
             +#13#10+'      AND AA.MTR_SUBCD =  CC.MTR_SUBCD                                                                           ';
     SQL.Text := SQL.Text
          +#13#10+'    ORDER BY CC.ASSET_CLS, CC.MTR_CD, CC.MTR_SUBCD, AA.PUTIN_DTE, AA.PUTIN_NUM                                   ';
     HideWait;
//SQL.SaveToFile('C:\CDSet_Mtrio.txt');
     Open;


     (*물품수불현황에서 전재고수량과 전재고금액을 조회*)
     CDSet_before.SQL.Clear ;
     CDSet_before.SQL.Text := ' SELECT MTR_CD,                                 '
                            + '       DTE,                                     '
                            + '       B_M_STCK_QTY  T_STCK,                    '
                            + '       B_M_STCK_MONY T_STCK_MONY                '
                            + '  FROM GEMTSTDT                                 '
                            + ' WHERE ASSET_CLS  = '''+CDSet_Mtrio.FieldByname('ASSET_CLS').AsString + '''  '
                            + '   AND MTR_CD     = '''+CDSet_Mtrio.FieldByname('MTR_CD').AsString    + '''  '
                            + '   AND MTR_SUBCD  = '''+CDSet_Mtrio.FieldByname('MTR_SUBCD').AsString + '''  '
                            + '   AND DTE        = (SELECT MAX(A.DTE)         '
                            + '                    FROM GEMTSTDT A             '
                            + '                   WHERE ASSET_CLS  = '''+CDSet_Mtrio.FieldByname('ASSET_CLS').AsString + '''  '
                            + '                     AND MTR_CD     = '''+CDSet_Mtrio.FieldByname('MTR_CD').AsString    + '''  '
                            + '                     AND MTR_SUBCD  = '''+CDSet_Mtrio.FieldByname('MTR_SUBCD').AsString + '''  '
                            + '                     AND DTE        < '''+CDSet_Mtrio.FieldByname('PUTIN_DTE').AsString + ''')  ';



     CDSet_before.Active := True;
     QRLb9.Caption  := aMGT_DEPT;
     QRLb27.Caption  := aMGT_DEPTNM;

      QRLb10.Caption := aFROM_DTE;
      QRLb12.Caption := aTO_DTE;

   end;
end;


procedure TGE4504R0.FormCreate(Sender: TObject);
begin
   QRGroup1.Height := 0; // 누계
   tf_qty := 0;    //총합계변수의 초기화
   tm_qty := 0;
   ncnt := 0;
end;

procedure TGE4504R0.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  f_qty  := 0;    //변수의 초기값
  m_qty  := 0;

  (*물품수불현황에서 전재고수량과 전재고금액을 조회*)
  CDSet_before.SQL.Clear ;
  CDSet_before.SQL.Text := ' SELECT MTR_CD,                                 '
                         + '       DTE,                                     '
                         + '       B_M_STCK_QTY  T_STCK,                    '
                         + ' (' +  FloatToStr(CDSet_Mtrio.FieldByname('PRC').AsFloat) + ' * B_M_STCK_QTY ) T_STCK_MONY                '

                         //+ '       B_M_STCK_MONY T_STCK_MONY                '
                         
                         + '  FROM GEMTSTDT                                 '
                         + ' WHERE ASSET_CLS  = '''+CDSet_Mtrio.FieldByname('ASSET_CLS').AsString + '''  '
                         + '   AND MTR_CD     = '''+CDSet_Mtrio.FieldByname('MTR_CD').AsString    + '''  '
                         + '   AND MTR_SUBCD  = '''+CDSet_Mtrio.FieldByname('MTR_SUBCD').AsString + '''  '
                         + '   AND DTE        = (SELECT MAX(A.DTE)         '
                         + '                    FROM GEMTSTDT A             '
                         + '                   WHERE ASSET_CLS  = '''+CDSet_Mtrio.FieldByname('ASSET_CLS').AsString + '''  '
                         + '                     AND MTR_CD     = '''+CDSet_Mtrio.FieldByname('MTR_CD').AsString    + '''  '
                         + '                     AND MTR_SUBCD  = '''+CDSet_Mtrio.FieldByname('MTR_SUBCD').AsString + '''  '
                         + '                     AND DTE        < '''+CDSet_Mtrio.FieldByname('PUTIN_DTE').AsString + ''')  ';




  CDSet_before.Active := True;

  f_qty := CDSet_before.FieldByName('T_STCK').AsFloat;
  m_qty := CDSet_before.FieldByName('T_STCK_MONY').AsFloat;

  QRLb31.Caption := FormatFloat('#,##0',f_qty);
  QRLb32.Caption := FormatFloat('#,##0',round(m_qty));
end;

procedure TGE4504R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
    if (CDSet_Mtrio.FieldByName('PUTIN_QTY').AsFloat = 0) then
    begin
      f_qty := f_qty - CDSet_Mtrio.FieldByName('TOUT_QTY').AsFloat;   //재고수량을 계산한다. (불출일때)
      m_qty := m_qty - CDSet_Mtrio.FieldByName('TOUT_MONY').AsFloat;  //재고금액을 계산한다.
//      QRLb28.Caption := FormatFloat('#,##0',f_qty);
//2015.06.16
      QRLb28.Caption := FormatFloat('#,##0.##',f_qty);
      QRLb29.Caption := FormatFloat('#,##0',round(m_qty));
   end
   else
   begin
      f_qty := f_qty + CDSet_Mtrio.FieldByName('PUTIN_QTY').AsFloat;         //재고수량을 계산한다. (입고일떄)
      m_qty := m_qty + CDSet_Mtrio.FieldByName('PUTIN_MONY').AsFloat;  //재고금액을 계산한다.
      QRLb28.Caption := FormatFloat('#,##0',f_qty);
      QRLb29.Caption := FormatFloat('#,##0',round(m_qty));
   end;
end;


procedure TGE4504R0.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin

//    QRLb24.Caption := FormatFloat('#,##0',f_qty);
    //2015.06.16
    QRLb24.Caption := FormatFloat('#,##0.##',f_qty);
    QRLb30.Caption := FormatFloat('#,##0',round(m_qty));



    tf_qty := tf_qty + f_qty;
    tm_qty := tm_qty + m_qty;

    QRLabel23.Caption := FormatFloat('#,##0',tm_qty);

    //QRLb1.Caption := FormatFloat('#,##0',tf_qty);
    //2015.06.16
    QRLb1.Caption := FormatFloat('#,##0.##',tf_qty);
    QRLb2.Caption := FormatFloat('#,##0',round(tm_qty));
end;

end.
