//--------------------------------------------------------------------------------//
//  Form Id     : GE3510R0
//  Description : 구매 출력관리 업체별 계약명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3510B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db,    
  ADODB;

type
  TGE3510R0 = class(TForm)
    CDSet_Vdr_All: TADOQuery;
    QuickRep1: TQuickRep;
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
    QRDBText13: TQRDBText;
    QRL_No: TQRLabel;
    QRBand1: TQRBand;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel4: TQRLabel;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRGroup1: TQRGroup;
    QRLabel3: TQRLabel;
    QRDBText1: TQRDBText;
    QRBand2: TQRBand;
    QRExpr1: TQRExpr;
    QRLabel5: TQRLabel;
    QRExpr2: TQRExpr;
    CDSet_Vdr_AllACCT_CD: TStringField;
    CDSet_Vdr_AllCONT_CLS: TStringField;
    CDSet_Vdr_AllDEPT_CD: TStringField;
    CDSet_Vdr_AllYR: TStringField;
    CDSet_Vdr_AllSEQ: TIntegerField;
    CDSet_Vdr_AllCONT_NO: TStringField;
    CDSet_Vdr_AllCONT_DTE: TStringField;
    CDSet_Vdr_AllCONT_EDTE: TStringField;
    CDSet_Vdr_AllASSET_CLS: TStringField;
    CDSet_Vdr_AllMTR_CD: TStringField;
    CDSet_Vdr_AllMTR_SUBCD: TStringField;
    CDSet_Vdr_AllMTR_NO: TStringField;
    CDSet_Vdr_AllMTR_NM_KOR: TStringField;
    CDSet_Vdr_AllSZ: TStringField;
    CDSet_Vdr_AllUNT: TStringField;
    CDSet_Vdr_AllQTY: TFloatField;
    CDSet_Vdr_AllPRC: TFloatField;
    CDSet_Vdr_AllMONY: TFloatField;
    CDSet_Vdr_AllMAKER_CD: TStringField;
    CDSet_Vdr_AllVENDOR_NM: TStringField;
    CDSet_Vdr_AllVENDOR_CD: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    dCount: Integer;
    { Public declarations }
  end;

var
  GE3510R0: TGE3510R0;

implementation

uses GE3510T0, DBT1, DBT0;

{$R *.DFM}

procedure TGE3510R0.FormCreate(Sender: TObject);
begin
   CDSet_Vdr_All.Active := False;
   with GE3510S0 do
      begin
         with CDSet_Vdr_All do
         begin
             Active := False;
             SQL.clear;
             //계약/납품지시명세 테이블을 조회한다.
             SQL.Text := '  select 	  A.ACCT_CD          ACCT_CD,               '
                       + '       		  A.CONT_SEND_CD     CONT_CLS,              '
                       + '            A.DEPT_CD          DEPT_CD,               '
                       + '            A.YR               YR,                    '
                       + '            A.SEQ              SEQ,                   '
                       + '            A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||CONVERT(CHAR, A.SEQ) CONT_NO,     '
                       + '            B.CONT_DTE         CONT_DTE,              '
                       + '            B.CONT_EDTE        CONT_EDTE,             '
                       + '            A.ASSET_CLS        ASSET_CLS,             '
                       + '            A.MTR_CD           MTR_CD,                '
                       + '            A.MTR_SUBCD        MTR_SUBCD,             '
                       + '            A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,        '
                       + '            C.MTR_NM_KOR       MTR_NM_KOR,            '
                       + '            C.SZ               SZ,                    '
                       + '            C.UNT              UNT,                   '
                       + '            A.CONT_POINT_QTY   QTY,                   '
                       + '            A.PRC		           PRC,                   '
                       + '            A.MONY             MONY,                  '
                       + '            A.MAKER_CD         MAKER_CD,              '
                       + '            B.VENDOR_CD        VENDOR_CD,             '
                       + '            D.VENDOR_NM        VENDOR_NM              '
                       + '     from                                             '
                       + '            GECDDETT A, GECDCMNT B, GEMTCDIT C, GEVNDIFT D '
                       + '    Where                                             '
                       + '            A.CONT_SEND_CD = B.CONT_SEND_CD           '
                       + '       And  A.DEPT_CD      = B.DEPT_CD                '
                       + '       And  A.YR           = B.YR                     '
                       + '       And  A.SEQ          = B.SEQ                    '
                       + '       And  A.ASSET_CLS    = C.ASSET_CLS              '
                       + '       And  A.MTR_CD       = C.MTR_CD                 '
                       + '       And  A.MTR_SUBCD    = C.MTR_SUBCD              '
//                       + '       And  C.BUY_REQ_YN   = ''Y''                    '
                       + '       And  B.VENDOR_CD    *= D.VENDOR_CD             '
                       + '       And  A.CONT_SEND_CD = ''N''                    '
                       + '       And  B.VENDOR_CD    = ISNULL(:I_VENDOR_CD, B.VENDOR_CD)            '
                       + '       And	 B.CONT_DTE Between :I_CONT_DTE_F and :I_CONT_DTE_T           '
                       + '     UNION ALL                                                               '
                       + '    select  A.ACCT_CD	         ACCT_CD,                                   '
                       + '            A.PRC_CONT_CLS	   CONT_CLS,                                  '
                       + '            A.DEPT_CD	         DEPT_CD,                                   '
                       + '            A.YR		           YR,                                        '
                       + '            A.SEQ 		         SEQ,                                       '
                       + '            A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||CONVERT(CHAR, A.SEQ) CONT_NO,       '
                       + '            B.CONT_EDTE 	     CONT_EDTE,                                 '
                       + '            B.CONT_DTE 	       CONT_DTE,                                  '
                       + '            A.ASSET_CLS 	     ASSET_CLS,                                 '
                       + '            A.MTR_CD 	         MTR_CD,                                    '
                       + '            A.MTR_SUBCD 	     MTR_SUBCD,                                 '
                       + '            A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,      '
                       + '            C.MTR_NM_KOR 	     MTR_NM_KOR,                                '
                       + '            C.SZ 		           SZ,                                        '
                       + '            C.UNT 		         UNT,                                       '
                       + '            A.CONT_QTY 	       QTY,                                       '
                       + '            A.PRC 		         PRC,                                       '
                       + '            A.CONT_MONY 	     MONY,                                      '
                       + '             A.MAKER_CD        MAKER_CD,                                  '
                       + '            B.VENDOR_CD        VENDOR_CD,                                 '
                       + '            D.VENDOR_NM 	     VENDOR_NM                                  '
                       + '       from                                                               '
                       + '            GEUNCNDT A, GEUNCNCT B, GEMTCDIT C, GEVNDIFT D                '
                       + '      Where                                                               '
                       + '            A.PRC_CONT_CLS = B.PRC_CONT_CLS                               '
                       + '       And  A.DEPT_CD      = B.DEPT_CD                                    '
                       + '       And  A.YR           = B.YR                                         '
                       + '       And  A.SEQ          = B.SEQ                                        '
                       + '       And  A.ASSET_CLS    = C.ASSET_CLS                                  '
                       + '       And  A.MTR_CD       = C.MTR_CD                                     '
                       + '       And  A.MTR_SUBCD    = C.MTR_SUBCD                                  '
//                       + '       And  C.BUY_REQ_YN   = ''Y''                                        '
                       + '       And  B.VENDOR_CD    *= D.VENDOR_CD                                 '
                       + '       And  B.VENDOR_CD    = ISNULL(:II_VENDOR_CD, B.VENDOR_CD)           '
                       + '       And	B.CONT_DTE Between :II_CONT_DTE_F and :II_CONT_DTE_T          '
                       + '  order by  VENDOR_CD,CONT_DTE,CONT_NO                                    ';

             Parameters.ParamByName('I_VENDOR_CD').value   := GE3510S0.edVendor_cd.Text;
             Parameters.ParamByName('I_CONT_DTE_F').value  := DateToStr(DTP_F.Date);
             Parameters.ParamByName('I_CONT_DTE_T').value  := DateToStr(DTP_T.Date);
             Parameters.ParamByName('II_VENDOR_CD').value  := edVendor_cd.Text;
             Parameters.ParamByName('II_CONT_DTE_F').value := DateToStr(DTP_F.Date);
             Parameters.ParamByName('II_CONT_DTE_T').value := DateToStr(DTP_T.Date);
         end;
      end;
   CDSet_Vdr_All.Active          := True;
//   CDSet_Vdr_All.IndexFieldNames := 'VENDOR_CD;CONT_DTE;CONT_NO';
end;

procedure TGE3510R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   inc(dCount);

   QRL_No.Caption := IntToStr(dCount);
end;

procedure TGE3510R0.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   dCount := 0;
end;

end.
