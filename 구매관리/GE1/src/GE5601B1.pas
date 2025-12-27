//--------------------------------------------------------------------------------//
//  Form Id     : GE4501R1
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE5601B1;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Qrctrls, QuickRpt, ExtCtrls, Db, StdCtrls,
    ADODB;

type
    TGE5601R1 = class(TForm)
        CDSet_InOut: TADOQuery;
        DS_InOut: TDataSource;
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
        QRLabel9: TQRLabel;
        qrlblFrom_YM: TQRLabel;
        PageFooterBand1: TQRBand;
        QRLabel5: TQRLabel;
        QRGroup1: TQRGroup;
        QRBand2: TQRBand;
        QRDBText3: TQRDBText;
        QRDBText4: TQRDBText;
        QRDBText5: TQRDBText;
        QRDBText6: TQRDBText;
        QRDBText7: TQRDBText;
        QRShape3: TQRShape;
        QRLabel48: TQRLabel;
        qrlblTO_YM: TQRLabel;
        QRLabel10: TQRLabel;
        QRLabel11: TQRLabel;
        QRLabel12: TQRLabel;
        QRLabel13: TQRLabel;
        QRLabel16: TQRLabel;
        QRLabel17: TQRLabel;
        QRLabel18: TQRLabel;
        QRLabel19: TQRLabel;
        QRLabel20: TQRLabel;
        QRLabel21: TQRLabel;
        QRDBText11: TQRDBText;
        QRDBText2: TQRDBText;
        QRDBText10: TQRDBText;
        QRDBText12: TQRDBText;
        QRDBText13: TQRDBText;
        CDSet_InOutDTE: TStringField;
        CDSet_InOutASSET_CLS: TStringField;
        CDSet_InOutMTR_CD: TStringField;
        CDSet_InOutMTR_SUBCD: TStringField;
        CDSet_InOutDEPT_CD: TStringField;
        CDSet_InOutSUB_DOC_NO: TStringField;
        CDSet_InOutAVE_PRC: TBCDField;
        CDSet_InOutI_QTY: TBCDField;
        CDSet_InOutPUTIN_MONY: TBCDField;
        CDSet_InOutO_QTY: TBCDField;
        CDSet_InOutTOUT_MONY: TBCDField;
        CDSet_InOutT_QTY: TBCDField;
        CDSet_InOutT_MONY: TBCDField;
        QRShape4: TQRShape;
        QRShape5: TQRShape;
        QRShape6: TQRShape;
        QRShape7: TQRShape;
        QRShape8: TQRShape;
        QRShape9: TQRShape;
        QRShape10: TQRShape;
        QRShape11: TQRShape;
        QRShape12: TQRShape;
        QRShape13: TQRShape;
        QRShape14: TQRShape;
        QRShape15: TQRShape;
        QRShape16: TQRShape;
        QRShape17: TQRShape;
        QRShape18: TQRShape;
        QRShape19: TQRShape;
        QRShape20: TQRShape;
        QRShape21: TQRShape;
        QRShape22: TQRShape;
        CDSet_InOutMTR_NM_KOR: TStringField;
        CDSet_InOutSZ: TStringField;
        CDSet_InOutUNT: TStringField;
        QRExpr1: TQRExpr;
        QRDBText1: TQRDBText;
        QRDBText8: TQRDBText;
        procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure FormCreate(Sender: TObject);
        procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
            BandPrinted: Boolean);
        procedure QRLabel21Print(sender: TObject; var Value: string);

    private
    { Private declarations }
        bView: Boolean;
        nRecNum: Integer;
    public
    { Public declarations }
        procedure setQuery(aMGT_DEPT: string;
            aMGT_DEPTNM: string;
            aFROM_YM: string;
            aTO_YM: string;
            aFROM_ITEM: string;
            aTO_ITEM: string;
            aMGT_CLS: string);
    end;

var
    GE5601R1: TGE5601R1;
    sAcct_cd: string;
implementation

uses DBT1, DBT9, DBT0, GeFunc;

{$R *.DFM}

procedure TGE5601R1.setQuery(aMGT_DEPT: string;
    aMGT_DEPTNM: string;
    aFROM_YM: string;
    aTO_YM: string;
    aFROM_ITEM: string;
    aTO_ITEM: string;
    aMGT_CLS: string);
begin

    ShowWait(1);
    Application.ProcessMessages;
    with CDSet_InOut do
    begin
        Close;
        SQL.Clear;
        Sql.Add('   SELECT A.*,B.MTR_NM_KOR,B.SZ,B.UNT FROM (                                                                            ');
        Sql.Add('   select  /*+first_rows*/                                                                                              ');
        Sql.Add('         A.PUTIN_DTE                                                                  DTE,                              ');
        Sql.Add('         B.ASSET_CLS                                                                  ASSET_CLS,                        ');
        Sql.Add('         B.MTR_CD                                                                     MTR_CD,                           ');
        Sql.Add('         B.MTR_SUBCD                                                                  MTR_SUBCD,                        ');
        Sql.Add('         C.VENDOR_NM                                                                  DEPT_CD,                          ');
        Sql.Add('         A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)    SUB_DOC_NO,                       ');
        Sql.Add('         B.PRC                                                                        AVE_PRC,                          ');
        Sql.Add('         B.QTY * (CASE WHEN A.PUTIN_CLS =''C'' THEN -1 ELSE 1 END)                    I_QTY,                            ');
        Sql.Add('         (CASE WHEN A.PUTIN_CLS =''C'' THEN round(B.QTY *D.AVE_PRC,0) *-1 ELSE isnull(B.PUTIN_MONY,0) END) PUTIN_MONY,  ');
        Sql.Add('         convert(numeric(12,2),0  )                                                   O_QTY,                            ');
        Sql.Add('         convert(numeric(16,2),0  )                                                   TOUT_MONY,                        ');
        Sql.Add('          B_M_STCK_QTY                                                                 T_QTY,                           ');
        Sql.Add('          B_M_STCK_MONY                                                                T_MONY                           ');
        Sql.Add('   from GEMDPICT A, GEMDPIDT B, GEVNDIFT C, GEMAVPRT D ,GEMTSTDT E                                                      ');
        Sql.Add('   Where A.PUTIN_CLS = B.PUTIN_CLS                                                                                      ');
        Sql.Add('     And A.DEPT_CD   = B.DEPT_CD                                                                                        ');
        Sql.Add('     And A.YR        = B.YR                                                                                             ');
        Sql.Add('     And A.SEQ       = B.SEQ                                                                                            ');
        Sql.Add('     And A.DEPT_CD   = ' + quotedStr(aMGT_DEPT) + '                                                                     ');
        Sql.Add('     And A.PUTIN_DTE between ' + quotedStr(aFROM_YM) + ' and ' + quotedStr(aTO_YM) + '                                  ');
        Sql.Add('     And C.VENDOR_CD = A.VENDOR_CD                                                                                      ');
        Sql.Add('     And D.ASSET_CLS = B.ASSET_CLS                                                                                      ');
        Sql.Add('     And D.MTR_CD    = B.MTR_CD                                                                                         ');
        Sql.Add('     And D.MTR_SUBCD = B.MTR_SUBCD                                                                                      ');
        Sql.Add('     And D.OCC_DTE   = A.PUTIN_DTE                                                                                      ');
        Sql.Add('     And D.ASSET_CLS = E.ASSET_CLS                                                                                      ');
        Sql.Add('     And D.MTR_CD    = E.MTR_CD                                                                                         ');
        Sql.Add('     And D.MTR_SUBCD = E.MTR_SUBCD                                                                                      ');
        Sql.Add('     And E.DTE       = A.PUTIN_DTE                                                                                      ');
        Sql.Add('     And B.QTY <> 0                                                                                                     ');
        Sql.Add('   UNION ALL                                                                                                            ');
        Sql.Add('   select                                                                                                               ');
        Sql.Add('          B.TOUT_DTE                                                                 DTE,                               ');
        Sql.Add('          A.ASSET_CLS                                                                ASSET_CLS,                         ');
        Sql.Add('          A.MTR_CD                                                                   MTR_CD,                            ');
        Sql.Add('          A.MTR_SUBCD                                                                MTR_SUBCD,                         ');
        Sql.Add('          D.DEPT_NM                                                                  DEPT_CD,                           ');
        Sql.Add('          B.TOUT_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(varchar,B.SEQ)   SUB_DOC_NO,                        ');
        Sql.Add('          C.AVE_PRC                                                                  AVE_PRC,                           ');
        Sql.Add('          convert(numeric(12,2),0)                                                   I_QTY,                             ');
        Sql.Add('          convert(numeric(16,2),0)                                                   PUTIN_MONY,                        ');
        Sql.Add('          A.QTY  * (CASE WHEN B.TOUT_CLS =''C'' THEN -1 ELSE 1 END)                  QTY2,                              ');
        Sql.Add('          round(A.QTY * C.AVE_PRC,0) * (CASE WHEN B.TOUT_CLS =''C'' THEN -1 ELSE 1 END)  TOUT_MONY,                     ');
        Sql.Add('          B_M_STCK_QTY                                                                 T_QTY,                           ');
        Sql.Add('          B_M_STCK_MONY                                                                T_MONY                           ');
        Sql.Add('   from GEMDPODT A, GEMDPOCT B, GEMAVPRT C, CCDEPART D ,GEMTSTDT E                                                      ');
        Sql.Add('   Where A.TOUT_CLS  = B.TOUT_CLS                                                                                       ');
        Sql.Add('     And A.DEPT_CD   = B.DEPT_CD                                                                                        ');
        Sql.Add('     And A.YR        = B.YR                                                                                             ');
        Sql.Add('     And A.SEQ       = B.SEQ                                                                                            ');
        Sql.Add('     And A.DEPT_CD   = ' + quotedStr(aMGT_DEPT) + '                                                                     ');
        Sql.Add('     And C.ASSET_CLS = A.ASSET_CLS                                                                                      ');
        Sql.Add('     And C.MTR_CD    = A.MTR_CD                                                                                         ');
        Sql.Add('     And C.MTR_SUBCD = A.MTR_SUBCD                                                                                      ');
        Sql.Add('     And C.OCC_DTE   = B.TOUT_DTE                                                                                       ');
        Sql.Add('     And E.ASSET_CLS = A.ASSET_CLS                                                                                      ');
        Sql.Add('     And E.MTR_CD    = A.MTR_CD                                                                                         ');
        Sql.Add('     And E.MTR_SUBCD = A.MTR_SUBCD                                                                                      ');
        Sql.Add('     And E.DTE       = B.TOUT_DTE                                                                                       ');
        Sql.Add('     And B.TOUT_DTE between  ' + quotedStr(aFROM_YM) + ' and ' + quotedStr(aTO_YM) + '                                  ');
        Sql.Add('     And D.DEPT_CD   = B.RECE_DEPT_CD                                                                                   ');
        Sql.Add('     And A.QTY <> 0   ) A,GEMTCDIT   B                                                                                  ');
        Sql.Add('   WHERE A.ASSET_CLS = B.ASSET_CLS                                                                                      ');
        Sql.Add('     And A.MTR_CD    = B.MTR_CD                                                                                         ');
        Sql.Add('     And A.MTR_SUBCD = B.MTR_SUBCD                                                                                      ');
        if (Trim(aFROM_ITEM) <> '') and (Trim(aTO_ITEM) <> '') then
        Sql.Add('     And B.MTR_CD between ' + quotedStr(aFROM_ITEM) + ' and ' + quotedStr(aTO_ITEM) + '                                 ');
        if Trim(aMGT_CLS) <> '' then
        Sql.Add('     And B.DRUG_MGT_CLS  = ' + quotedStr(aMGT_CLS) + '                                                                  ');
        Sql.Add('   order by  A.MTR_CD,A.MTR_SUBCD,A.ASSET_CLS,A.DTE,A.SUB_DOC_NO,A.DEPT_CD                                              ');
        Open;
        HideWait;
        qrlblFrom_YM.Caption := aFROM_YM;
        qrlblTO_YM.Caption := aTO_YM;
    end;
end;



procedure TGE5601R1.DetailBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    inc(nRecNum);
end;


procedure TGE5601R1.FormCreate(Sender: TObject);
begin
    nRecNum := 0;
end;


procedure TGE5601R1.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
    BandPrinted: Boolean);
begin
    nRecNum := 0;
end;


procedure TGE5601R1.QRLabel21Print(sender: TObject; var Value: string);
begin
    Value := IntToStr(QuickRep1.RecordCount);
end;


end.

