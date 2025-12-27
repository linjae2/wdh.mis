unit GE3514B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Qrctrls,
  quickrpt, ExtCtrls, Db,      
    ADODB;

type
  TGE3514R0 = class(TForm)
    CDS_T: TADOQuery;
    CDS_TlupMaker1: TStringField;
    CDS_TBID_NO: TStringField;
    CDS_TA_BID_CLS: TStringField;
    CDS_TA_DEPT_CD: TStringField;
    CDS_TA_YR: TStringField;
    CDS_TA_SEQ: TIntegerField;
    CDS_TA_WRK_DTE: TStringField;
    CDS_TA_TOT_MONY: TFloatField;
    CDS_TB_SEQ_NO: TIntegerField;
    CDS_TB_ACCT_CD: TStringField;
    CDS_TB_BID_CLS_CD: TStringField;
    CDS_TW_BID_CLS_NM: TStringField;
    CDS_TB_BID_GRP_CD: TStringField;
    CDS_TMTR_NO: TStringField;
    CDS_TB_ASSET_CLS: TStringField;
    CDS_TB_MTR_CD: TStringField;
    CDS_TB_MTR_SUBCD: TStringField;
    CDS_TB_MAKER_CD_1: TStringField;
    CDS_TB_INS_M1: TFloatField;
    CDS_TB_MAKER_CD_2: TStringField;
    CDS_TB_INS_M2: TFloatField;
    CDS_TB_MAKER_CD_3: TStringField;
    CDS_TB_INS_M3: TFloatField;
    CDS_TB_MAKER_CD_4: TStringField;
    CDS_TB_INS_M4: TFloatField;
    CDS_TB_MAKER_CD_5: TStringField;
    CDS_TB_INS_M5: TFloatField;
    CDS_TB_INS_MONY: TFloatField;
    CDS_TB_INS_BO: TFloatField;
    CDS_TB_INS_PER: TFloatField;
    CDS_TB_INS_S_MONY: TFloatField;
    CDS_TB_BEF_PRC: TFloatField;
    CDS_TB_SER_PRC: TFloatField;
    CDS_TB_SER_RAT: TFloatField;
    CDS_TB_QTY: TFloatField;
    CDS_TB_MONY: TFloatField;
    CDS_TB_END_YN: TStringField;
    CDS_TC_MTR_NM_KOR: TStringField;
    CDS_TC_SZ: TStringField;
    CDS_TC_UNT: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel26: TQRLabel;
    QRDBText8: TQRDBText;
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText18: TQRDBText;
    QRBand2: TQRBand;
    QRShape1: TQRShape;
    QRLabel9: TQRLabel;
    QRShape2: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRLabel10: TQRLabel;
    QRShape9: TQRShape;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape7: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape4: TQRShape;
    QRShape12: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRShape13: TQRShape;
    QRLabel18: TQRLabel;
    QRShape14: TQRShape;
    QRLabel19: TQRLabel;
    QRShape15: TQRShape;
    QRLabel21: TQRLabel;
    QRShape16: TQRShape;
    QRLabel22: TQRLabel;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel24: TQRLabel;
    QRShape19: TQRShape;
    QRLabel25: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel3: TQRLabel;
    QRDBText21: TQRDBText;
    QRBand3: TQRBand;
    QRLabel20: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel27: TQRLabel;
    procedure FormClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    stxType, stxDept, sedYear, edtNum : String;  
    { Public declarations }
  end;

var
  GE3514R0: TGE3514R0;

implementation

uses  GE3510T0, DBT0;
      //GE3410T0,
{$R *.DFM}

procedure TGE3514R0.FormClick(Sender: TObject);
begin
   CDS_T.Active := False;
end;

procedure TGE3514R0.FormCreate(Sender: TObject);
begin
{
   CDS_T.Active := False;
   with CDS_T.SQL do begin
   	Clear;
      ADD('select  A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,          ');
      ADD(' A.BID_CLS              A_BID_CLS,                                    ');
      ADD('	A.DEPT_CD              A_DEPT_CD,                                    ');
      ADD('	A.YR                   A_YR,                                         ');
      ADD('	A.SEQ                  A_SEQ,                                        ');
      ADD('	A.WRK_DTE              A_WRK_DTE,                                    ');
      ADD('	A.TOT_MONY             A_TOT_MONY,                                   ');
      ADD('	B.SEQ_NO               B_SEQ_NO,                                     ');
      ADD('	B.ACCT_CD              B_ACCT_CD,                                    ');
      ADD('	B.BID_CLS_CD           B_BID_CLS_CD,                                 ');
      ADD(' W_BID_CLS_NM = (case when B.BID_CLS_CD=''1'' then ''품목 비율''                     ');
      ADD('                       when B.BID_CLS_CD=''2'' then ''그룹 비율''                     ');
      ADD('                       when B.BID_CLS_CD=''3'' then ''품목 단가''                     ');
      ADD('                       when B.BID_CLS_CD=''4'' then ''그룹 단가''                     ');
      ADD('                       when B.BID_CLS_CD=''5'' then ''금액 총액'' end),     ');
      ADD('	B.BID_GRP_CD					 B_BID_GRP_CD,                                            ');
      ADD('	B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD     MTR_NO,          ');
      ADD('	B.ASSET_CLS            B_ASSET_CLS,                                    ');
      ADD('	B.MTR_CD               B_MTR_CD,                                       ');
      ADD('	B.MTR_SUBCD            B_MTR_SUBCD,                                    ');
      ADD('	B.MAKER_CD_1           B_MAKER_CD_1,                                   ');
      ADD('	B.INS_M1               B_INS_M1,                                       ');
      ADD('	B.MAKER_CD_2           B_MAKER_CD_2,                                   ');
      ADD('	B.INS_M2               B_INS_M2,                                       ');
      ADD('	B.MAKER_CD_3           B_MAKER_CD_3,                                   ');
      ADD('	B.INS_M3               B_INS_M3,                                       ');
      ADD('	B.MAKER_CD_4           B_MAKER_CD_4,                                   ');
      ADD('	B.INS_M4               B_INS_M4,                                       ');
      ADD('	B.MAKER_CD_5           B_MAKER_CD_5,                                   ');	
      ADD('	B.INS_M5               B_INS_M5,                                       ');
      ADD('	B.INS_MONY             B_INS_MONY,                                     ');
      ADD('	B.INS_BO               B_INS_BO,                                       ');
      ADD('	B.INS_PER              B_INS_PER,                                      ');
      ADD('	B.INS_S_MONY           B_INS_S_MONY,                                   ');
      ADD('	B.BEF_PRC              B_BEF_PRC,                                      ');
      ADD('	B.SER_PRC              B_SER_PRC,                                      ');
      ADD('	B.SER_RAT              B_SER_RAT,                                      ');
      ADD('	B.QTY                  B_QTY,                                          ');
      ADD('	B.MONY                 B_MONY,                                         ');
      ADD('	B.END_YN               B_END_YN,                                       ');
      ADD('	C.MTR_NM_KOR           C_MTR_NM_KOR,                                   ');
      ADD('	C.SZ                   C_SZ,                                           ');
      ADD('	C.UNT                  C_UNT                                           ');
      ADD('	from	GEBIDDCT A, GEBIDDDT B, GEMTCDIT C                                ');
      ADD('    where  	B.BID_CLS    = A.BID_CLS                                          ');
      ADD('    and     B.DEPT_CD    = A.DEPT_CD                                          ');
      ADD('    and     B.YR         = A.YR                                               ');
      ADD('    and     B.SEQ        = A.SEQ                                              ');
      ADD('    and     C.ASSET_CLS  = B.ASSET_CLS                                        ');
      ADD('    and     C.MTR_CD     = B.MTR_CD                                           ');
      ADD('    and     C.MTR_SUBCD  = B.MTR_SUBCD                                        ');
      ADD('    and     C.BUY_REQ_YN = ''Y''                                                ');
      ADD('    and     A.BID_CLS    = :I_BID_CLS                                   ');
      ADD('    and     A.DEPT_CD    = :I_DEPT_CD                                   ');
      ADD('    and     A.YR         = :I_YR                                        ');
      ADD('    and     A.SEQ        = convert(integer, :I_SEQ)                                       ');
      ADD('    Order   by B.BID_CLS_CD, B.BID_GRP_CD                                     ');
      CDS_T.Parameters.ParamByName('I_BID_CLS').Value := stxType;
      CDS_T.Parameters.ParamByName('I_DEPT_CD').Value := stxDept;
      CDS_T.Parameters.ParamByName('I_YR').Value      := sedYear;
      CDS_T.Parameters.ParamByName('I_SEQ').Value     := edtNum;
   end;

   CDS_T.SQL.SaveToFile('c:\ee.sql');
   CDS_T.Active := True;
   }
end;

end.
