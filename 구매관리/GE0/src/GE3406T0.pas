//--------------------------------------------------------------------------------//
//  Form Id     : GE3406S0
//  Description : 지정업체 계약사항 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 11
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3406T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   DBCtrls,
   Db,
   DBSumLst,
   ADODB;

type
   TGE3406S0 = class(TForm)
      Panel1: TPanel;
      DBGrid1: TDBGrid;
      Panel2: TPanel;
      Label2: TLabel;
      Label4: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      bbt_Exit: TBitBtn;
      bbt_Query: TBitBtn;
      DS_Contract: TDataSource;
      spbVend1: TSpeedButton;
      spb3: TSpeedButton;
      edVendor_cd: TEdit;
      edVendor_nm: TEdit;
      DS_Vend: TDataSource;
      DBSumList1: TDBSumList;
      Panel3: TPanel;
      stTot_mony: TStaticText;
      Label10: TLabel;
      stMtr_cnt: TStaticText;
      Label8: TLabel;
      CDSet_Contract: TADOQuery;
      CDSet_ContractACCT_CD: TStringField;
      CDSet_ContractCONT_CLS: TStringField;
      CDSet_ContractDEPT_CD: TStringField;
      CDSet_ContractYR: TStringField;
      CDSet_ContractSEQ: TIntegerField;
      CDSet_ContractCONT_NO: TStringField;
      CDSet_ContractCONT_DTE: TStringField;
      CDSet_ContractASSET_CLS: TStringField;
      CDSet_ContractMTR_CD: TStringField;
      CDSet_ContractMTR_SUBCD: TStringField;
      CDSet_ContractMTR_NO: TStringField;
      CDSet_ContractMTR_NM_KOR: TStringField;
      CDSet_ContractSZ: TStringField;
      CDSet_ContractUNT: TStringField;
      CDSet_ContractQTY: TFloatField;
      CDSet_ContractPRC: TFloatField;
      CDSet_ContractMONY: TFloatField;
      CDS_Vend: TADOQuery;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_QueryClick(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure edVendor_cdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure spbVend1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3406S0: TGE3406S0;

implementation

uses DBT1,
   GE8207T0,
   DBT0;

{$R *.DFM}

procedure TGE3406S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3406S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_Contract.Active := False;
   CDS_Vend.Active := False;
   Action := caFree;
end;

procedure TGE3406S0.bbt_QueryClick(Sender: TObject);
begin
   if Trim(edVendor_cd.Text) = '' then
   begin
      ShowMessage('계약처를 입력하세요');
      Exit;
   end;
   if DateToStr(DTP_F.Date) > DateToStr(DTP_T.Date) then
   begin
      ShowMessage('계약의 시작일자가 마지막 일자 보다 큽니다');
      Exit;
   end;

   CDSet_Contract.Active := False;
   with CDSet_Contract.SQL do
   begin
      Clear;
      ADD(' select 	 A.ACCT_CD          ACCT_CD,                             ');
      ADD('		 A.CONT_SEND_CD     CONT_CLS,                            ');
      ADD('		 A.DEPT_CD          DEPT_CD,                             ');
      ADD('		 A.YR               YR,                                  ');
      ADD('	   A.SEQ              SEQ,                                 ');
      ADD('    A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,	 ');
      ADD('		 B.CONT_DTE         CONT_DTE,                            ');
      ADD('		 A.ASSET_CLS        ASSET_CLS,                           ');
      ADD('		 A.MTR_CD           MTR_CD,                              ');
      ADD('		 A.MTR_SUBCD        MTR_SUBCD,                           ');
      ADD('    A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,	         ');
      ADD('		 C.MTR_NM_KOR       MTR_NM_KOR,                          ');
      ADD('		 C.SZ               SZ,                                  ');
      ADD('		 C.UNT              UNT,                                 ');
      ADD('	   A.CONT_POINT_QTY   QTY,                                 ');
      ADD('	   A.PRC		  			  PRC,                                 ');
      ADD('	   A.MONY             MONY                                 ');
      ADD('   from                                                                  ');
      ADD('	GECDDETT A, GECDCMNT B, (select * from GEMTCDIT where BUY_REQ_YN = ''Y'') C, GEMTCDIT D                               ');
      ADD('  Where                                                                  ');
      ADD('        A.CONT_SEND_CD = B.CONT_SEND_CD                                  ');
      ADD('   And  A.DEPT_CD      = B.DEPT_CD                                       ');
      ADD('   And  A.YR           = B.YR                                            ');
      ADD('   And  A.SEQ          = B.SEQ                                           ');
      ADD('   And  A.ASSET_CLS    = D.ASSET_CLS                                     ');
      ADD('   And  A.MTR_CD       = D.MTR_CD                                        ');
      ADD('   And  A.MTR_SUBCD    = D.MTR_SUBCD                                     ');
      ADD('   And  D.ASSET_CLS    *= C.ASSET_CLS                                     ');
      ADD('   And  D.MTR_CD       *= C.MTR_CD                                        ');
      ADD('   And  D.MTR_SUBCD    *= C.MTR_SUBCD                                     ');
      ADD('--   And  D.BUY_REQ_YN   = ''Y''                                             ');
      ADD('   And  A.ACCT_CD     *= C.ACCT_CD                                    ');
      ADD('   And  A.CONT_SEND_CD = ''N''                                             ');
      ADD('   And  B.VENDOR_CD    = ''' + edVendor_cd.Text + '''                                    ');
      ADD('   And	B.CONT_DTE Between ''' + FormatDateTime('yyyy-mm-dd', DTP_F.Date) + ''' and ''' + FormatDateTime('yyyy-mm-dd', DTP_T.Date) + '''               ');
      ADD('UNION ALL                                                                   ');
      ADD('select  	 A.ACCT_CD	ACCT_CD,                                 ');
      ADD('		 A.PRC_CONT_CLS	CONT_CLS,                                ');
      ADD('		 A.DEPT_CD	DEPT_CD,                                 ');
      ADD('		 A.YR		YR,                                      ');
      ADD('		 A.SEQ 		SEQ,                                     ');
      ADD('    A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,	 ');
      ADD('		 B.CONT_DTE 	CONT_DTE,                                ');
      ADD('		 A.ASSET_CLS 	ASSET_CLS,                               ');
      ADD('		 A.MTR_CD 	MTR_CD,                                  ');
      ADD('		 A.MTR_SUBCD 	MTR_SUBCD,                               ');
      ADD('    A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,             ');
      ADD('		 C.MTR_NM_KOR 	MTR_NM_KOR,                              ');
      ADD('		 C.SZ 		SZ,                                      ');
      ADD('		 C.UNT 		UNT,                                     ');
      ADD('	 	 A.CONT_QTY 	QTY,                                     ');
      ADD('		 A.PRC 		PRC,                                     ');
      ADD('		 A.CONT_MONY 	MONY                                     ');
      ADD('   from                                                                  ');
      ADD('	GEUNCNDT A, GEUNCNCT B, (select * from GEMTCDIT where BUY_REQ_YN = ''Y'') C, GEMTCDIT D                               ');
      ADD('  Where                                                                  ');
      ADD('        A.PRC_CONT_CLS = B.PRC_CONT_CLS                                  ');
      ADD('   And  A.DEPT_CD      = B.DEPT_CD                                       ');
      ADD('   And  A.YR           = B.YR                                            ');
      ADD('   And  A.SEQ          = B.SEQ                                           ');
      ADD('   And  A.ASSET_CLS    = D.ASSET_CLS                                     ');
      ADD('   And  A.MTR_CD       = D.MTR_CD                                        ');
      ADD('   And  A.MTR_SUBCD    = D.MTR_SUBCD                                     ');
      ADD('   And  D.ASSET_CLS    *= C.ASSET_CLS                                     ');
      ADD('   And  D.MTR_CD       *= C.MTR_CD                                        ');
      ADD('   And  D.MTR_SUBCD    *= C.MTR_SUBCD                                     ');
      ADD('--   And  D.BUY_REQ_YN   = ''Y''                                             ');
      ADD('   And  A.ACCT_CD      *= C.ACCT_CD                                    ');
      ADD('   And  B.VENDOR_CD    = ''' + edVendor_cd.Text + '''                                   ');
      ADD('   And	 B.CONT_DTE Between ''' + FormatDateTime('yyyy-mm-dd', DTP_F.Date) + ''' and ''' + FormatDateTime('yyyy-mm-dd', DTP_T.Date) + '''             ');

      {      ParamByName('I_VENDOR_CD').value   := edVendor_cd.Text;
            ParamByName('I_CONT_DTE_F').value  := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
            ParamByName('I_CONT_DTE_T').value  := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
            ParamByName('II_VENDOR_CD').value  := edVendor_cd.Text;
            ParamByName('II_CONT_DTE_F').value := DateToStr(DTP_F.Date);
            ParamByName('II_CONT_DTE_T').value := DateToStr(DTP_T.Date);
            }
   end;
   CDSet_Contract.Active := True;

   if CDSet_Contract.RecordCount < 1 then
   begin
      ShowMessage('해당 조건에 찾고자 하는 자료가 없습니다!!');
   end;
end;

procedure TGE3406S0.spb3Click(Sender: TObject);
begin
   Application.CreateForm(TGE8207S0, GE8207S0);
   //  GE8207S0.ShowModal;
   GE8207S0.hCallForm := Self.Handle;

   edVendor_cd.Text := GE8207S0.sVenCd;
   edVendor_nm.Text := GE8207S0.sVenNm;

   //  GE8207S0.Free;
end;

procedure TGE3406S0.edVendor_cdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbVend1Click(Sender);
end;

procedure TGE3406S0.spbVend1Click(Sender: TObject);
begin
   // 거래처코드 조회
   with CDS_Vend do
   begin
      CDS_Vend.Active := False;
      with CDS_Vend.SQL do
      begin
         Clear;
         ADD(' select 	VENDOR_CD,      ');
         ADD('		VENDOR_NM,            ');
         ADD('		REG_DEPT_CD,          ');
         ADD('		REG_USR,              ');
         ADD('		REGDTE,               ');
         ADD('		VALID,                ');
         ADD('		BIZSNO,               ');
         ADD('		PRESI,                ');
         ADD('		ADDR,                 ');
         ADD('		ZIPCODE,              ');
         ADD('		PHONE1,               ');
         ADD('		PHONE2,               ');
         ADD('		FAX1,                 ');
         ADD('		FAX2,                 ');
         ADD('		BIZ_CLS,              ');
         ADD('		BIZ_TYPE,             ');
         ADD('		EMAIL,                ');
         ADD('		VENDOR_CLS_CD,        ');
         ADD('		CHK1_YN,              ');
         ADD('		CHK2_YN,              ');
         ADD('		ACCNO,                ');
         ADD('		BNK_CD,               ');
         ADD('		SVG_OWNR,             ');
         ADD('		OLD_VENDOR_CD         ');
         ADD('   from                  ');
         ADD('	GEVNDIFT                ');
         ADD('  where                  ');
         ADD('        VENDOR_CD = :I_VENDOR_CD  ');
         CDS_Vend.Parameters.ParamByName('I_VENDOR_CD').Value := edVendor_cd.Text;
      end;
      CDS_Vend.Active := True;

      if RecordCount <> 0 then
      begin
         edVendor_nm.Text := FieldByName('VENDOR_NM').AsString;
      end
      else
      begin
         ShowMessage('입력 하신 거래처코드에 자료가 존재하지 않습니다!!');
         edVendor_cd.SetFocus;
      end;
   end;                                           // cds_vend end
end;

procedure TGE3406S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;                            // 시작
   DTP_T.Date := Date;                            // 끝
end;

procedure TGE3406S0.DBGrid1TitleClick(Column: TColumn);
begin
   //      CDSet_Contract.IndexFieldNames := Column.FieldName
end;

procedure TGE3406S0.DBSumList1SumListChanged(Sender: TObject);
begin
   if CDSet_Contract.Active then
   begin
      // 합계금액
      stTot_mony.Caption := format('%m', [DBSumList1.SumCollection.items[0].SumValue]);
      stMtr_cnt.Caption := IntToStr(CDSet_Contract.RecordCount);
   end;
end;

procedure TGE3406S0.FormActivate(Sender: TObject);
begin
   if (GE8207S0 = nil) or (Self.Handle <> GE8207S0.hCallForm) then
      Exit;
   edVendor_cd.Text := GE8207S0.sVenCd;
   edVendor_nm.Text := GE8207S0.sVenNm;
end;

procedure TGE3406S0.FormDestroy(Sender: TObject);
begin
   GE3406S0 := nil;
end;

end.
