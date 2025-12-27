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
  Qrctrls, QuickRpt, ExtCtrls, Db,     ADODB ;

type
  TGE3513R0 = class(TForm)
    DS_Cont: TDataSource;
    DS_PRC: TDataSource;
    DS_All: TDataSource;
    CDSet_Cont: TADOQuery;
    CDSet_PRC: TADOQuery;
    CDSet_All: TADOQuery;
    CDSet_ContACCT_CD: TStringField;
    CDSet_ContCONT_CLS: TStringField;
    CDSet_ContDEPT_CD: TStringField;
    CDSet_ContYR: TStringField;
    CDSet_ContCONT_WAY_CD: TStringField;
    CDSet_ContCONT_DTE: TStringField;
    CDSet_ContASSET_CLS: TStringField;
    CDSet_ContMTR_CD: TStringField;
    CDSet_ContMTR_SUBCD: TStringField;
    CDSet_ContMTR_NM_KOR: TStringField;
    CDSet_ContSZ: TStringField;
    CDSet_ContUNT: TStringField;
    CDSet_ContQTY: TFloatField;
    CDSet_ContPRC: TFloatField;
    CDSet_ContMONY: TFloatField;
    CDSet_ContVENDOR_NM: TStringField;
    CDSet_ContCaContNo: TStringField;
    CDSet_ContSEQ: TIntegerField;
    CDSet_PRCACCT_CD: TStringField;
    CDSet_PRCCONT_CLS: TStringField;
    CDSet_PRCDEPT_CD: TStringField;
    CDSet_PRCYR: TStringField;
    CDSet_PRCCONT_WAY_CD: TStringField;
    CDSet_PRCCONT_DTE: TStringField;
    CDSet_PRCASSET_CLS: TStringField;
    CDSet_PRCMTR_CD: TStringField;
    CDSet_PRCMTR_SUBCD: TStringField;
    CDSet_PRCMTR_NM_KOR: TStringField;
    CDSet_PRCSZ: TStringField;
    CDSet_PRCUNT: TStringField;
    CDSet_PRCQTY: TFloatField;
    CDSet_PRCPRC: TFloatField;
    CDSet_PRCMONY: TFloatField;
    CDSet_PRCVENDOR_NM: TStringField;
    CDSet_PRCCaContNo: TStringField;
    CDSet_PRCSEQ: TIntegerField;
    CDSet_AllACCT_CD: TStringField;
    CDSet_AllCONT_CLS: TStringField;
    CDSet_AllDEPT_CD: TStringField;
    CDSet_AllYR: TStringField;
    CDSet_AllCONT_WAY_CD: TStringField;
    CDSet_AllCONT_DTE: TStringField;
    CDSet_AllASSET_CLS: TStringField;
    CDSet_AllMTR_CD: TStringField;
    CDSet_AllMTR_SUBCD: TStringField;
    CDSet_AllMTR_NM_KOR: TStringField;
    CDSet_AllSZ: TStringField;
    CDSet_AllUNT: TStringField;
    CDSet_AllQTY: TFloatField;
    CDSet_AllPRC: TFloatField;
    CDSet_AllMONY: TFloatField;
    CDSet_AllVENDOR_NM: TStringField;
    CDSet_AllCaContNo: TStringField;
    CDSet_AllSEQ: TIntegerField;
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRLabel11: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel29: TQRLabel;
    DetailBand1: TQRBand;
    QRSysData3: TQRSysData;
    QRDBText1: TQRDBText;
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
    SummaryBand1: TQRBand;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    PageFooterBand1: TQRBand;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel23: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet_Cont1CalcFields(DataSet: TDataSet);
    procedure CDSet_PRC1CalcFields(DataSet: TDataSet);
    procedure CDSet_All1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure QRLabel21Print(sender: TObject; var Value: String);
    procedure PageFooterBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel22Print(sender: TObject; var Value: String);
    procedure QRLabel26Print(sender: TObject; var Value: String);
    procedure QRLabel28Print(sender: TObject; var Value: String);
    procedure QRLabel29Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3513R0: TGE3513R0;

implementation

uses DBT1, GE3513T0, DBT0;

{$R *.DFM}

procedure TGE3513R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE3513R0 := nil;
end;

procedure TGE3513R0.CDSet_Cont1CalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    // 계약번호
    FieldByName('CaContNo').Value := FieldByName('CONT_CLS').AsString
                               +  FieldByName('DEPT_CD').AsString
                               +  FieldByName('YR').AsString
                               +  FieldByName('SEQ').AsString;

  end;


end;

procedure TGE3513R0.CDSet_PRC1CalcFields(DataSet: TDataSet);
begin
With DataSet do
  begin
    // 계약번호
    FieldByName('CaContNo').Value := FieldByName('CONT_CLS').AsString
                               +  FieldByName('DEPT_CD').AsString
                               +  FieldByName('YR').AsString
                               +  FieldByName('SEQ').AsString;

  end;
end;

procedure TGE3513R0.CDSet_All1CalcFields(DataSet: TDataSet);
begin
With DataSet do
  begin
    // 계약번호
    FieldByName('CaContNo').Value := FieldByName('CONT_CLS').AsString
                               +  FieldByName('DEPT_CD').AsString
                               +  FieldByName('YR').AsString
                               +  FieldByName('SEQ').AsString;

  end;
end;

procedure TGE3513R0.FormCreate(Sender: TObject);
begin
  nRecNum := 0;
  with GE3513S0 do
  begin
    case rg_Select.ItemIndex of
      0 : begin
            CDSet_Cont.Active := False;
            with CDSet_Cont.SQL do begin
            	Clear;
              ADD('  select 	A.ACCT_CD          ACCT_CD,                    ');
              ADD('		A.CONT_SEND_CD     CONT_CLS,   	/* Y */        ');
              ADD('		A.DEPT_CD          DEPT_CD,           /* Y */  ');
              ADD('		A.YR               YR,                /* Y */  ');
              ADD('		A.SEQ              SEQ,               /* Y */  ');
              ADD('		B.CONT_WAY_CD      CONT_WAY_CD,                ');
              ADD('		A.CONT_DTE         CONT_DTE,                   ');
              ADD('		A.ASSET_CLS        ASSET_CLS,                  ');
              ADD('		A.MTR_CD           MTR_CD,                     ');
              ADD('		A.MTR_SUBCD        MTR_SUBCD,                  ');
              ADD('		C.MTR_NM_KOR       MTR_NM_KOR,                 ');
              ADD('		C.SZ               SZ,                         ');
              ADD('		C.UNT              UNT,                        ');
              ADD('		A.CONT_POINT_QTY   QTY,                        ');
              ADD('		A.PRC		   PRC,                        ');
              ADD('		A.MONY             MONY,                       ');
              ADD('		D.VENDOR_NM        VENDOR_NM                   ');
              ADD('   from                                                        ');
              ADD('	GECDDETT A, GECDCMNT B, GEMTCDIT C, GEVNDIFT D         ');
              ADD('  Where A.CONT_SEND_CD = B.CONT_SEND_CD                        ');
              ADD('   And  A.DEPT_CD      = B.DEPT_CD                             ');
              ADD('   And  A.YR           = B.YR                                  ');
              ADD('   And  A.SEQ          = B.SEQ                                 ');
              ADD('   And  A.ASSET_CLS    = C.ASSET_CLS                           ');
              ADD('   And  A.MTR_CD       = C.MTR_CD                              ');
              ADD('   And  A.MTR_SUBCD    = C.MTR_SUBCD                           ');
              ADD('   And  A.ACCT_CD      = C.ACCT_CD                             ');
              ADD('   And  C.BUY_REQ_YN   = ''Y''                                   ');
              ADD('   And  A.VENDOR_CD    = D.VENDOR_CD                           ');
              ADD('   And  C.MGT_DEPT     = :II_MGT_DEPT                          ');
              ADD('   And	A.CONT_DTE Between :I_CONT_DTE_F and :I_CONT_DTE_T     ');
              ADD('   And  A.ACCT_CD Between :I_ACCT_CD_F and :I_ACCT_CD_T        ');
            end;
            CDSet_Cont.Parameters.ParamByName('II_MGT_DEPT').value :=  DBText1.Field.Value;
            CDSet_Cont.Parameters.ParamByName('I_CONT_DTE_F').value := DateToStr(DTP_F.Date);
            CDSet_Cont.Parameters.ParamByName('I_CONT_DTE_T').value := DateToStr(DTP_T.Date);
            CDSet_Cont.Parameters.ParamByName('I_ACCT_CD_F').value  := DBLCBx_ACCT_F.Text;
            CDSet_Cont.Parameters.ParamByName('I_ACCT_CD_T').value  := DBLCBx_ACCT_T.Text;
            CDSet_Cont.Active := True;
          end;
      1 : begin
            CDSet_PRC.Active := False;
            with CDSet_PRC.SQL do begin
            	Clear;
              ADD(' select 	A.ACCT_CD	ACCT_CD,                  ');
              ADD('		A.PRC_CONT_CLS	CONT_CLS,                 ');
              ADD('		A.DEPT_CD				DEPT_CD,                  ');
              ADD('		A.YR						YR,                       ');
              ADD('		A.SEQ 					SEQ,                      ');
              ADD('		B.CONT_WAY_CD 	CONT_WAY_CD,              ');
              ADD('		A.CONT_DTE 			CONT_DTE,                 ');
              ADD('		A.ASSET_CLS 		ASSET_CLS,                ');
              ADD('		A.MTR_CD 				MTR_CD,                   ');
              ADD('		A.MTR_SUBCD 		MTR_SUBCD,                ');
              ADD('		C.MTR_NM_KOR 		MTR_NM_KOR,               ');
              ADD('		C.SZ 					 	SZ,                       ');
              ADD('		C.UNT 					UNT,                      ');
              ADD('		A.CONT_QTY 			QTY,                      ');
              ADD('		A.PRC 					PRC,                      ');
              ADD('		B.CONT_MONY 		MONY,                     ');
              ADD('		D.VENDOR_NM 		VENDOR_NM                 ');
              ADD('   from                                                   ');
              ADD('	GEUNCNDT A, GEUNCNCT B, GEMTCDIT C, GEVNDIFT D    ');
              ADD('  Where  A.PRC_CONT_CLS = B.PRC_CONT_CLS                  ');
              ADD('   And  A.DEPT_CD      = B.DEPT_CD                        ');
              ADD('   And  A.YR           = B.YR                             ');
              ADD('   And  A.SEQ          = B.SEQ                            ');
              ADD('   And  A.ASSET_CLS    = C.ASSET_CLS                      ');
              ADD('   And  A.MTR_CD       = C.MTR_CD                         ');
              ADD('   And  A.MTR_SUBCD    = C.MTR_SUBCD                      ');
              ADD('   And  C.BUY_REQ_YN   = ''Y''                              ');
              ADD('   And  A.ACCT_CD      = C.ACCT_CD                        ');
              ADD('   And  B.VENDOR_CD    = D.VENDOR_CD                      ');
              ADD('   And  C.MGT_DEPT     = :I_MGT_DEPT                      ');
              ADD('   And	A.CONT_DTE Between :CONT_DTE_F and :CONT_DTE_T    ');
              ADD('   And  A.ACCT_CD Between :ACCT_CD_F and :ACCT_CD_T       ');
						end;
            CDSet_PRC.Parameters.ParamByName('I_MGT_DEPT').value := DBText1.Field.Value;
            CDSet_PRC.Parameters.ParamByName('CONT_DTE_F').value := DateToStr(DTP_F.Date);
            CDSet_PRC.Parameters.ParamByName('CONT_DTE_T').value := DateToStr(DTP_T.Date);
            CDSet_PRC.Parameters.ParamByName('ACCT_CD_F').value  := DBLCBx_ACCT_F.Text;
            CDSet_PRC.Parameters.ParamByName('ACCT_CD_T').value  := DBLCBx_ACCT_T.Text;
            CDSet_PRC.Active := True;
          end;
      2 : begin
            CDSet_All.Active := False;
            with CDSet_All.SQL do begin
            	Clear;
              ADD(' select 	A.ACCT_CD	ACCT_CD,                            ');
              ADD('		A.PRC_CONT_CLS	CONT_CLS,                           ');
              ADD('		A.DEPT_CD	DEPT_CD,                            ');	
              ADD('		A.YR		YR,                                 ');
              ADD('		A.SEQ 		SEQ,                                ');
              ADD('		B.CONT_WAY_CD 	CONT_WAY_CD,                        ');
              ADD('		A.CONT_DTE 	CONT_DTE,                           ');
              ADD('		A.ASSET_CLS 	ASSET_CLS,                          ');
              ADD('		A.MTR_CD 	MTR_CD,                             ');
              ADD('		A.MTR_SUBCD 	MTR_SUBCD,                          ');
              ADD('		C.MTR_NM_KOR 	MTR_NM_KOR,                         ');
              ADD('		C.SZ 		SZ,                                 ');
              ADD('		C.UNT 		UNT,                                ');
              ADD('		A.CONT_QTY 	QTY,                                ');
              ADD('		A.PRC 		PRC,                                ');
              ADD('		B.CONT_MONY 	MONY,                               ');
              ADD('		D.VENDOR_NM 	VENDOR_NM                           ');
              ADD('   from                                                             ');
              ADD('	GEUNCNDT A, GEUNCNCT B, GEMTCDIT C, GEVNDIFT D              ');
              ADD('  Where  A.PRC_CONT_CLS = B.PRC_CONT_CLS                            ');
              ADD('   And  A.DEPT_CD      = B.DEPT_CD                                  ');
              ADD('   And  A.YR           = B.YR                                       ');
              ADD('   And  A.SEQ          = B.SEQ                                      ');
              ADD('   And  A.ASSET_CLS    = C.ASSET_CLS                                ');
              ADD('   And  A.MTR_CD       = C.MTR_CD                                   ');
              ADD('   And  A.MTR_SUBCD    = C.MTR_SUBCD                                ');
              ADD('   And  C.BUY_REQ_YN   = ''Y''                                        ');
              ADD('   And  A.ACCT_CD      = C.ACCT_CD                                  ');
              ADD('   And  B.VENDOR_CD    = D.VENDOR_CD                                ');
              ADD('   And  C.MGT_DEPT     = :I_MGT_DEPT                                ');
              ADD('   And	A.CONT_DTE Between :CONT_DTE_F and :CONT_DTE_T              ');
              ADD('   And  A.ACCT_CD Between :ACCT_CD_F and :ACCT_CD_T                 ');
              ADD('UNION                                                               ');
              ADD(' select 	A.ACCT_CD          ACCT_CD,                         ');
              ADD('		A.CONT_SEND_CD     CONT_CLS,   	             ');
              ADD('		A.DEPT_CD          DEPT_CD,                  ');
              ADD('		A.YR               YR,                       ');
              ADD('		A.SEQ              SEQ,                      ');
              ADD('		B.CONT_WAY_CD      CONT_WAY_CD,                     ');
              ADD('		A.CONT_DTE         CONT_DTE,                        ');
              ADD('		A.ASSET_CLS        ASSET_CLS,                       ');
              ADD('		A.MTR_CD           MTR_CD,                          ');
              ADD('		A.MTR_SUBCD        MTR_SUBCD,                       ');
              ADD('		C.MTR_NM_KOR       MTR_NM_KOR,                      ');
              ADD('		C.SZ               SZ,                              ');
              ADD('		C.UNT              UNT,                             ');
              ADD('		A.CONT_POINT_QTY   QTY,                             ');
              ADD('		A.PRC		   PRC,                        				     ');
              ADD('		A.MONY             MONY,                            ');
              ADD('		D.VENDOR_NM        VENDOR_NM                        ');
              ADD('   from                                                             ');
              ADD('	GECDDETT A, GECDCMNT B, GEMTCDIT C, GEVNDIFT D              ');
              ADD('  Where A.CONT_SEND_CD = B.CONT_SEND_CD                             ');
              ADD('   And  A.DEPT_CD      = B.DEPT_CD                                  ');
              ADD('   And  A.YR           = B.YR                                       ');
              ADD('   And  A.SEQ          = B.SEQ                                      ');
              ADD('   And  A.ASSET_CLS    = C.ASSET_CLS                                ');
              ADD('   And  A.MTR_CD       = C.MTR_CD                                   ');
              ADD('   And  A.MTR_SUBCD    = C.MTR_SUBCD                                ');
              ADD('   And  C.BUY_REQ_YN   = ''Y''                                        ');
              ADD('   And  A.ACCT_CD      = C.ACCT_CD                                  ');
              ADD('   And  A.VENDOR_CD    = D.VENDOR_CD                                ');
              ADD('   And  C.MGT_DEPT     = :II_MGT_DEPT                               ');
              ADD('   And	A.CONT_DTE Between :I_CONT_DTE_F and :I_CONT_DTE_T          ');
              ADD('   And  A.ACCT_CD Between :I_ACCT_CD_F and :I_ACCT_CD_T             ');
				    end;
            CDSet_All.Parameters.ParamByName('I_MGT_DEPT').value := DBText1.Field.Value;
            CDSet_All.Parameters.ParamByName('CONT_DTE_F').value := DateToStr(DTP_F.Date);
            CDSet_All.Parameters.ParamByName('CONT_DTE_T').value := DateToStr(DTP_T.Date);
            CDSet_All.Parameters.ParamByName('ACCT_CD_F').value  := DBLCBx_ACCT_F.Text;
            CDSet_All.Parameters.ParamByName('ACCT_CD_T').value  := DBLCBx_ACCT_T.Text;
            CDSet_All.Parameters.ParamByName('II_MGT_DEPT').value := DBText1.Field.Value;
            CDSet_All.Parameters.ParamByName('I_CONT_DTE_F').value := DateToStr(DTP_F.Date);
            CDSet_All.Parameters.ParamByName('I_CONT_DTE_T').value := DateToStr(DTP_T.Date);
            CDSet_All.Parameters.ParamByName('I_ACCT_CD_F').value  := DBLCBx_ACCT_F.Text;
            CDSet_All.Parameters.ParamByName('I_ACCT_CD_T').value  := DBLCBx_ACCT_T.Text;
            CDSet_All.Active := True;
          end;
    end;
  end;
end;

procedure TGE3513R0.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
 inc(nRecNum);
end;

procedure TGE3513R0.QRLabel21Print(sender: TObject; var Value: String);
begin
 if QRSysData3.Caption <> '0' then
    Value := IntToStr(nRecNum)
  else Value := IntToStr(0);
end;

procedure TGE3513R0.PageFooterBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
     nRecNum := 0;
end;

procedure TGE3513R0.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 bView := (QuickRep1.RecordNumber = QuickRep1.RecordCount);
end;

procedure TGE3513R0.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel17.Enabled := not(bView);
   QRLabel18.Enabled := not(bView);
   QRLabel23.Enabled := not(bView);
end;

procedure TGE3513R0.QRLabel22Print(sender: TObject; var Value: String);
begin
     Value := IntToStr(QuickRep1.RecordCount);
end;

procedure TGE3513R0.QRLabel26Print(sender: TObject; var Value: String);
begin
  Value := DateToStr(GE3513S0.DTP_F.Date);
end;

procedure TGE3513R0.QRLabel28Print(sender: TObject; var Value: String);
begin
   Value := DateToStr(GE3513S0.DTP_T.Date);
end;

procedure TGE3513R0.QRLabel29Print(sender: TObject; var Value: String);
begin
  Value := GE3513S0.DBLCBx_Dept.Text;
end;

end.
