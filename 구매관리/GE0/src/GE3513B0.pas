//--------------------------------------------------------------------------------//
//  Form Id     : GE3513R0
//  Description : 구매요구관리 계정과목별 계약LISt 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 2
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3513B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,      
    ADODB;

type
  TGE3513R0 = class(TForm)
    CDSet_All: TADOQuery;
    CDSet_AllACCT_CD: TStringField;
    CDSet_AllCONT_CLS: TStringField;
    CDSet_AllDEPT_CD: TStringField;
    CDSet_AllYR: TStringField;
    CDSet_AllSEQ: TIntegerField;
    CDSet_AllCONT_NO: TStringField;
    CDSet_AllCONT_WAY_CD: TStringField;
    CDSet_AllCONT_DTE: TStringField;
    CDSet_AllASSET_CLS: TStringField;
    CDSet_AllMTR_CD: TStringField;
    CDSet_AllMTR_SUBCD: TStringField;
    CDSet_AllMTR_NO: TStringField;
    CDSet_AllMTR_NM_KOR: TStringField;
    CDSet_AllSZ: TStringField;
    CDSet_AllUNT: TStringField;
    CDSet_AllQTY: TFloatField;
    CDSet_AllPRC: TFloatField;
    CDSet_AllMONY: TFloatField;
    CDSet_AllVENDOR_NM: TStringField;
    CDSet_AllBUY_REG_CLS: TStringField;
    CDSet_AllCUR_UNT: TStringField;
    CDSet_AllCODNAME: TStringField;
    CDSet_AllCNSLT_NO: TStringField;
    CDSet_AllBUY_REQ_NO: TStringField;
    CDSet_AllBUY_MONY: TFloatField;
    CDSet_AllCalWay: TStringField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel24: TQRLabel;
    QRL_2: TQRLabel;
    QRLabel27: TQRLabel;
    QRL_3: TQRLabel;
    QRLabel25: TQRLabel;
    QRL_1: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRL_No: TQRLabel;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRBand1: TQRBand;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel32: TQRLabel;
    QRDBText1: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure CDSet_AllCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    dCount :Integer;
    { Public declarations }
  end;

var
  GE3513R0: TGE3513R0;

implementation

uses GE3513T0, DBT2, GeFunc;

{$R *.DFM}

procedure TGE3513R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CDSet_All.Active := False;

  Action   := caFree;
  GE3513R0 := nil;
end;

procedure TGE3513R0.FormCreate(Sender: TObject);
begin
   CDSet_All.Active := False;
   with CDSet_All.SQL do begin
   	Clear;
       ADD('     select     A.ACCT_CD	       ACCT_CD,                                                       ');	
      ADD('        	 A.PRC_CONT_CLS	       CONT_CLS,                                                      ');
      ADD('      	   A.DEPT_CD	       DEPT_CD,                                                               ');
      ADD('      	   A.YR		       YR,                                                                    ');
      ADD('      	   A.SEQ 		       SEQ,                                                           ');
      ADD('          A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,               ');
      ADD('          isnull(B.CUR_UNT,''0'')      CUR_UNT,                                                         ');
      ADD('          E.CODNAME             CODNAME,                                                              ');
      ADD('      	   A.CONT_WAY_CD 	       CONT_WAY_CD,                                                   ');
      ADD('      	   B.CONT_DTE 	       CONT_DTE,                                                              ');
      ADD('      	   B.CNSLT_NO            CNSLT_NO,                                                            ');
      ADD('      	   A.ASSET_CLS 	       ASSET_CLS,                                                             ');
      ADD('      	   A.MTR_CD 	       MTR_CD,                                                                ');
      ADD('      	   A.MTR_SUBCD 	       MTR_SUBCD,                                                             ');
      ADD('      		 A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,                                 ');
      ADD('      	   C.MTR_NM_KOR 	       MTR_NM_KOR,                                                    ');
      ADD('      	   C.SZ 		       SZ,                                                            ');
      ADD('      	   C.UNT 		       UNT,                                                           ');
      ADD('      	   A.CONT_QTY 	       QTY,                                                                   ');
      ADD('      	   A.PRC 		       PRC,                                                           ');
      ADD('      	   B.CONT_MONY 	       MONY,                                                                  ');
      ADD('      	   D.VENDOR_NM   	       VENDOR_NM,                                                     ');
      ADD('      	   ''2''                   BUY_REG_CLS,                                                         ');
      ADD('      	   F.BUY_REQ_NO          BUY_REQ_NO,                                                          ');
      ADD('        	 G.MONY                BUY_MONY                                                       ');
      ADD('        from    GEUNCNDT A, GEUNCNCT B,                                                               ');
      ADD('         (select * from GEMTCDIT C, GEUNCNDT A                                                        ');
      ADD('          where C.BUY_REQ_YN = ''Y''                                                                    ');
      ADD('          and C.MGT_DEPT          = :I_MGT_DEPT                                                              ');
      ADD('        And     A.ASSET_CLS         = C.ASSET_CLS                                                     ');
      ADD('        And     A.MTR_CD            = C.MTR_CD                                                        ');
      ADD('        And     A.MTR_SUBCD         = C.MTR_SUBCD                                                     ');
      ADD(' ) C,                                                                                                 ');
      ADD('         GEVNDIFT D, CCCODEST E, GECNSTDT F, GEBRDEST G, GEMTCDIT Z                                   ');
      ADD('        Where   A.PRC_CONT_CLS      = B.PRC_CONT_CLS                                                  ');	
      ADD('        And     A.DEPT_CD           = B.DEPT_CD                                                       ');
      ADD('        And     A.YR                = B.YR                                                            ');
      ADD('        And     A.SEQ               = B.SEQ                                                           ');
      ADD('        And     A.ACCT_CD           *= C.ACCT_CD                                                      ');
      ADD('        And     B.VENDOR_CD         *= D.VENDOR_CD                                                    ');
      ADD('        And     E.CODEGUBN          = ''157''                                                           ');
      ADD('        And     isnull(B.CUR_UNT,''0'') = E.CCD                                                         ');
      ADD('        And		 B.CONT_DTE Between :CONT_DTE_F and :CONT_DTE_T                               ');
      ADD('        And     A.ACCT_CD  Between :ACCT_CD_F  and :ACCT_CD_T                                       ');
      ADD('        AND     F.CNSLT_CLS        = Substring(B.CNSLT_NO,1,1)                                        ');
      ADD('        AND     F.DEPT_CD          = rtrim(str_Replace(Substring(B.CNSLT_NO,2,5),''-'', '' ''))           ');
      ADD('        AND     F.YR               = Substring(B.CNSLT_NO,7,4)                                        ');
      ADD('        AND     F.SEQ              = convert(integer, Substring(B.CNSLT_NO,11,5))                     ');
      ADD('        AND     A.ASSET_CLS        = F.ASSET_CLS                                                      ');
      ADD('        AND     A.MTR_CD           = F.MTR_CD                                                         ');
      ADD('        AND     A.MTR_SUBCD        = F.MTR_SUBCD                                                      ');
      ADD('        AND     G.BUY_CLS          = Substring(F.BUY_REQ_NO,1,1)                                      ');
      ADD('        AND     G.DEPT_CD          = rtrim(str_Replace(Substring(F.BUY_REQ_NO,2,5),''-'', '' ''))         ');
      ADD('        AND     G.YR               = Substring(F.BUY_REQ_NO,7,4)                                      ');
      ADD('        AND     G.SEQ              = convert(integer, Substring(F.BUY_REQ_NO,11,5))                   ');
      ADD('        AND     G.ASSET_CLS        = F.ASSET_CLS                                                      ');
      ADD('        AND     G.MTR_CD           = F.MTR_CD                                                         ');
      ADD('        AND     G.MTR_SUBCD        = F.MTR_SUBCD                                                      ');
      ADD('                                                                                                      ');
      ADD('       UNION                                                                                          ');
      ADD('                                                                                                      ');
      ADD('       select     A.ACCT_CD             ACCT_CD,                                                      ');
      ADD('      	   A.CONT_SEND_CD        CONT_CLS,                                                            ');
      ADD('      	   A.DEPT_CD             DEPT_CD,                                                             ');
      ADD('      	   A.YR                  YR,                                                                  ');
      ADD('      	   A.SEQ                 SEQ,                                                                 ');
      ADD('          A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,               ');
      ADD('          isnull(B.CUR_UNT,''0'')        CUR_UNT,                                                       ');
      ADD('          E.CODNAME             CODNAME,                                                              ');
      ADD('      	   B.CONT_WAY_CD         CONT_WAY_CD,                                                         ');
      ADD('      	   B.CONT_DTE            CONT_DTE,                                                            ');
      ADD('      	   B.CNSLT_NO            CNSLT_NO,                                                            ');
      ADD('      	   A.ASSET_CLS           ASSET_CLS,                                                           ');
      ADD('      	   A.MTR_CD              MTR_CD,                                                              ');
      ADD('      	   A.MTR_SUBCD           MTR_SUBCD,                                                           ');
      ADD('          A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,                                        ');
      ADD('      	   C.MTR_NM_KOR          MTR_NM_KOR,                                                          ');
      ADD('      	   C.SZ                  SZ,                                                                  ');
      ADD('      	   C.UNT                 UNT,                                                                 ');
      ADD('      	   A.CONT_POINT_QTY      QTY,                                                                 ');
      ADD('      		 A.PRC		      			 PRC,                                         ');
      ADD('      	 	 A.MONY                MONY,                                                          ');
      ADD('      	   D.VENDOR_NM           VENDOR_NM,                                                           ');
      ADD('      	   ''1''                 BUY_REG_CLS,                                                           ');
      ADD('      	   F.BUY_REQ_NO          BUY_REQ_NO,                                                          ');
      ADD('      	 G.MONY                BUY_MONY                                                               ');
      ADD('        from	GECDDETT A, GECDCMNT B,                                                               ');
      ADD('        (select * from GEMTCDIT C, GECDDETT A                                                         ');
      ADD('        where C.BUY_REQ_YN        = ''Y''                                                               ');
      ADD('        And     C.MGT_DEPT          = :II_MGT_DEPT                                                            ');
      ADD('        And     A.ASSET_CLS         = C.ASSET_CLS                                                     ');
      ADD('        And     A.MTR_CD            = C.MTR_CD                                                        ');
      ADD('        And     A.MTR_SUBCD         = C.MTR_SUBCD                                                     ');
      ADD(') C,                                                                                                  ');
      ADD(' GEVNDIFT D, CCCODEST E, GECNSTDT F, GEBRDEST G                                                       ');
      ADD('        Where   A.CONT_SEND_CD      = B.CONT_SEND_CD                                                  ');
      ADD('        And     A.DEPT_CD           = B.DEPT_CD                                                       ');
      ADD('        And     A.YR                = B.YR                                                            ');
      ADD('        And     A.SEQ               = B.SEQ                                                           ');
      ADD('        And     A.ACCT_CD           *= C.ACCT_CD                                                      ');
      ADD('        And     B.VENDOR_CD         *= D.VENDOR_CD                                                    ');
      ADD('        And     E.CODEGUBN          = ''157''                                                           ');
      ADD('        And     isnull(B.CUR_UNT,''0'')    = E.CCD                                                      ');
      ADD('        And     A.CONT_SEND_CD      = ''N''                                                             ');
      ADD('        And		 B.CONT_DTE Between :I_CONT_DTE_F and :I_CONT_DTE_T                           ');
      ADD('        And     A.ACCT_CD  Between :I_ACCT_CD_F  and :I_ACCT_CD_T                                   ');
      ADD('        AND     F.CNSLT_CLS        = Substring(B.CNSLT_NO,1,1)                                        ');
      ADD('        AND     F.DEPT_CD          = rtrim(str_Replace(Substring(B.CNSLT_NO,2,5),''-'', '' ''))           ');
      ADD('        AND     F.YR               = Substring(B.CNSLT_NO,7,4)                                        ');
      ADD('        AND     F.SEQ              = convert(integer, Substring(B.CNSLT_NO,11,5))                     ');
      ADD('        AND     A.ASSET_CLS        = F.ASSET_CLS                                                      ');
      ADD('        AND     A.MTR_CD           = F.MTR_CD                                                         ');
      ADD('        AND     A.MTR_SUBCD        = F.MTR_SUBCD                                                      ');
      ADD('        AND     G.BUY_CLS          = Substring(F.BUY_REQ_NO,1,1)                                      ');
      ADD('        AND     G.DEPT_CD          = rtrim(str_Replace(Substring(F.BUY_REQ_NO,2,5),''-'', '' ''))         ');
      ADD('        AND     G.YR               = Substring(F.BUY_REQ_NO,7,4)                                      ');
      ADD('        AND     G.SEQ              = convert(integer, Substring(F.BUY_REQ_NO,11,5))                   ');
      ADD('        AND     G.ASSET_CLS        = F.ASSET_CLS                                                      ');
      ADD('        AND     G.MTR_CD           = F.MTR_CD                                                         ');
      ADD('        AND     G.MTR_SUBCD        = F.MTR_SUBCD                                                      ');
      ADD('        order   by CONT_DTE                                                                           ');
      with CDSet_All.Parameters do begin
        ParamByName('I_MGT_DEPT').value   := ExtractCd(GE3513S0.cboMgtDept.Text);
        ParamByName('CONT_DTE_F').value   := DateToStr(GE3513S0.DTP_F.Date);
        ParamByName('CONT_DTE_T').value   := DateToStr(GE3513S0.DTP_T.Date);
        ParamByName('ACCT_CD_F').value    := GE3513S0.cboAcctCd1.Text;
        ParamByName('ACCT_CD_T').value    := GE3513S0.cboAcctCd2.Text;
        ParamByName('II_MGT_DEPT').value  := ExtractCd(GE3513S0.cboMgtDept.Text);
        ParamByName('I_CONT_DTE_F').value := DateToStr(GE3513S0.DTP_F.Date);
        ParamByName('I_CONT_DTE_T').value := DateToStr(GE3513S0.DTP_T.Date);
        ParamByName('I_ACCT_CD_F').value  := GE3513S0.cboAcctCd1.Text;
        ParamByName('I_ACCT_CD_T').value  := GE3513S0.cboAcctCd2.Text;
      end;
   end; // with EP_All.SelectRPC.Params do end
   CDSet_All.Active := True;

   with CDSet_All do
   begin
      Filtered := False;
      Filter   := '';
      case GE3513S0.RG_Select.ItemIndex of
        0 : Filter   := 'BUY_REG_CLS = ''1''';   // 일반계약
        1 : Filter   := 'BUY_REG_CLS = ''2''';   // 단가계약
        2 : Filter   := '';                      // 전체
      end;
      Filtered := True;
//      IndexFieldNames := 'ACCT_CD';
   end; //with CDSet_All do end
end;

procedure TGE3513R0.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   dCount := 0;
end;

procedure TGE3513R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   inc(dCount);

   QRL_No.Caption := IntToStr(dCount);
end;

procedure TGE3513R0.CDSet_AllCalcFields(DataSet: TDataSet);
begin // 계약 방법 set
   if CDSet_All.FieldByName('CONT_WAY_CD').AsString = '5' then
        CDSet_All.FieldByName('CalWay').AsString := '수의'
   else CDSet_All.FieldByName('CalWay').AsString := '입찰';
end;

end.
