//--------------------------------------------------------------------------------//
//  Form Id     : GE3511R0
//  Description : 구매 출력관리 제조회사별 계약명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3511B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,    
  ADODB;

type
  TGE3511R0 = class(TForm)
    CDSet_Maker_All: TADOQuery;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRBand2: TQRBand;
    QRL_1: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel22: TQRLabel;
    QRGroup1: TQRGroup;
    QRLabel13: TQRLabel;
    QRDBText14: TQRDBText;
    QRBand1: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel3: TQRLabel;
    QRDBText3: TQRDBText;
    CDSet_Maker_AllACCT_CD: TStringField;
    CDSet_Maker_AllCONT_CLS: TStringField;
    CDSet_Maker_AllDEPT_CD: TStringField;
    CDSet_Maker_AllYR: TStringField;
    CDSet_Maker_AllSEQ: TIntegerField;
    CDSet_Maker_AllCONT_NO: TStringField;
    CDSet_Maker_AllCONT_DTE: TStringField;
    CDSet_Maker_AllCONT_EDTE: TStringField;
    CDSet_Maker_AllASSET_CLS: TStringField;
    CDSet_Maker_AllMTR_CD: TStringField;
    CDSet_Maker_AllMTR_SUBCD: TStringField;
    CDSet_Maker_AllMTR_NO: TStringField;
    CDSet_Maker_AllMTR_NM_KOR: TStringField;
    CDSet_Maker_AllSZ: TStringField;
    CDSet_Maker_AllUNT: TStringField;
    CDSet_Maker_AllQTY: TBCDField;
    CDSet_Maker_AllPRC: TBCDField;
    CDSet_Maker_AllMONY: TBCDField;
    CDSet_Maker_AllMAKER_CD: TStringField;
    CDSet_Maker_AllVENDOR_NM: TStringField;
    CDSet_Maker_AllMAKER_NM: TStringField;
    QRL_No: TQRLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    dCount: Integer;
    nRecNum : Integer;
    bView : Boolean;
    { Public declarations }
  end;

var
  GE3511R0: TGE3511R0;

implementation

uses GE3511T0, DBT1, DBT0;

{$R *.DFM}

procedure TGE3511R0.FormCreate(Sender: TObject);
begin
   nRecNum := 0;

   CDSet_Maker_All.Active := False;
   with  CDSet_Maker_All do
   begin
       SQL.clear;
       //계약/납품지시명세 테이블을 조회한다. (제조회사별 계약명세출력- 업체 전체)
       SQL.Text := 'SELECT      A.ACCT_CD          ACCT_CD,                              '
                 + '            A.CONT_SEND_CD     CONT_CLS,                             '
                 + '            A.DEPT_CD          DEPT_CD,                              '
                 + '            A.YR               YR,                                   '
                 + '            A.SEQ              SEQ,                                  '
                 + '            A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||Convert(char,A.SEQ) CONT_NO,    '
                 + '            B.CONT_DTE         CONT_DTE,                             '
                 + '            B.CONT_EDTE        CONT_EDTE,                            '
                 + '            A.ASSET_CLS        ASSET_CLS,                            '
                 + '            A.MTR_CD           MTR_CD,                               '
                 + '            A.MTR_SUBCD        MTR_SUBCD,                            '
                 + '            A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,     '
                 + '            C.MTR_NM_KOR       MTR_NM_KOR,                           '
                 + '            C.SZ               SZ,                                   '
                 + '            C.UNT              UNT,                                  '
                 + '            A.CONT_POINT_QTY   QTY,                                  '
                 + '            A.PRC		           PRC,                                  '
                 + '            A.MONY             MONY,                                 '
                 + '            A.MAKER_CD         MAKER_CD,                             '
                 + '            D.VENDOR_NM        VENDOR_NM,                            '
                 + '            E.MAKER_NM         MAKER_NM                              '
                 + '        FROM                                                      '
                 + '         GECDDETT A, GECDCMNT B, (select * from GEMTCDIT where BUY_REQ_YN   = ''Y'') C, GEVNDIFT D, GEMANCOT E, GEMTCDIT G    '
                 + '         Where                                                       '
                 + '               A.CONT_SEND_CD = B.CONT_SEND_CD                       '
                 + '          And  A.DEPT_CD      = B.DEPT_CD                            '
                 + '          And  A.YR           = B.YR                                 '
                 + '          And  A.SEQ          = B.SEQ                                '
                 + '          And  A.ASSET_CLS    = G.ASSET_CLS                          '
                 + '          And  A.MTR_CD       = G.MTR_CD                             '
                 + '          And  A.MTR_SUBCD    = G.MTR_SUBCD                          '
                 + '          And  G.ASSET_CLS    *= C.ASSET_CLS                         '
                 + '          And  G.MTR_CD       *= C.MTR_CD                            '
                 + '          And  G.MTR_SUBCD    *= C.MTR_SUBCD                         '
                 + '          And  A.ACCT_CD      *= C.ACCT_CD                           '
                 + '          And  B.VENDOR_CD    *= D.VENDOR_CD                         '
                 + '          And  A.MAKER_CD     *= E.MAKER_CD                          '
                 + '          And  A.CONT_SEND_CD = ''N''                                '
                 + '          And  A.MAKER_CD     <> '' ''                               '
                 + '          And  A.MAKER_CD     = isnull(:I_MAKER_CD, A.MAKER_CD)      '
                 + '          And	 B.CONT_DTE     Between :I_CONT_DTE_F and :I_CONT_DTE_T   '
                 + ' UNION                                                               '
                 + ' SELECT     A.ACCT_CD	         ACCT_CD,                              '
                 + '            A.PRC_CONT_CLS	   CONT_CLS,                             '
                 + '            A.DEPT_CD	         DEPT_CD,                              '
                 + '            A.YR		           YR,                                   '
                 + '            A.SEQ 		         SEQ,                                  '
                 + '            A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||Convert(Char,A.SEQ) CONT_NO,   '
                 + '            B.CONT_EDTE 	     CONT_EDTE,                            '
                 + '            B.CONT_DTE 	       CONT_DTE,                             '
                 + '            A.ASSET_CLS 	     ASSET_CLS,                            '
                 + '            A.MTR_CD 	         MTR_CD,                               '
                 + '            A.MTR_SUBCD 	     MTR_SUBCD,                            '
                 + '            A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,     '
                 + '            C.MTR_NM_KOR 	     MTR_NM_KOR,                           '
                 + '            C.SZ 		           SZ,                                   '
                 + '            C.UNT 		         UNT,                                  '
                 + '            A.CONT_QTY 	       QTY,                                  '
                 + '            A.PRC 		         PRC,                                  '
                 + '            B.CONT_MONY 	     MONY,                                 '
                 + '            A.MAKER_CD         MAKER_CD,                             '
                 + '            D.VENDOR_NM 	     VENDOR_NM,                            '
                 + '            E.MAKER_NM         MAKER_NM                              '
                 + '      FROM                                                       '
                 + '        GEUNCNDT A, GEUNCNCT B, (select * from GEMTCDIT where BUY_REQ_YN   = ''Y'') C, GEVNDIFT D, GEMANCOT E, GEMTCDIT G   '
                 + '         Where                                                       '
                 + '               A.PRC_CONT_CLS = B.PRC_CONT_CLS                       '
                 + '          And  A.DEPT_CD      = B.DEPT_CD                            '
                 + '          And  A.YR           = B.YR                                 '
                 + '          And  A.SEQ          = B.SEQ                                '
                 + '          And  A.ASSET_CLS    = G.ASSET_CLS                          '
                 + '          And  A.MTR_CD       = G.MTR_CD                             '
                 + '          And  A.MTR_SUBCD    = G.MTR_SUBCD                          '
                 + '          And  G.ASSET_CLS    *= C.ASSET_CLS                         '
                 + '          And  G.MTR_CD       *= C.MTR_CD                            '
                 + '          And  G.MTR_SUBCD    *= C.MTR_SUBCD                         '
                 + '          And  A.ACCT_CD      *= C.ACCT_CD                           '
                 + '          And  B.VENDOR_CD    *= D.VENDOR_CD                         '
                 + '          And  A.MAKER_CD     *= E.MAKER_CD                          '
                 + '          And  A.MAKER_CD     <> '' ''                               '
                 + '          And  A.MAKER_CD     = isnull(:II_MAKER_CD, A.MAKER_CD)     '
                 + '          And	 B.CONT_DTE     Between :II_CONT_DTE_F and :II_CONT_DTE_T '
                 + ' ORDER BY MAKER_CD                                                   ';

      Parameters.ParamByName('I_MAKER_CD').value    := GE3511S0.edMaker_Cd.Text;
      Parameters.ParamByName('I_CONT_DTE_F').value  := DateToStr(GE3511S0.DTP_F.Date);
      Parameters.ParamByName('I_CONT_DTE_T').value  := DateToStr(GE3511S0.DTP_T.Date);
      Parameters.ParamByName('II_MAKER_CD').value   := GE3511S0.edMaker_Cd.Text;
      Parameters.ParamByName('II_CONT_DTE_F').value := DateToStr(GE3511S0.DTP_F.Date);
      Parameters.ParamByName('II_CONT_DTE_T').value := DateToStr(GE3511S0.DTP_T.Date);
   end;

   CDSet_Maker_All.Active := True;

end;

procedure TGE3511R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_Maker_All.Active := False;
end;

procedure TGE3511R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   inc(dCount);
   QRL_No.Caption := IntToStr(dCount);
end;


end.
