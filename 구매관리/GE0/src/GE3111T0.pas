{==============================================================================
   화일이름 : GE3111T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 수의계약 품의서 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3111T0;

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
   Buttons,
   ExtCtrls,
   ComCtrls,
   Spin,
   Grids,
   DBGrids,
   DBCtrls,
   Db,
   NumEdit,
   Mask,
   QuickRpt,
   ADODB;

type
   TGE3111S0 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      bbtExit: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Panel3: TPanel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label1: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      bbtFind: TBitBtn;
      DBText2: TDBText;
      DS1: TDataSource;
      Label2: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label3: TLabel;
      stxType: TStaticText;
      sedYear: TSpinEdit;
      edtNum: TNumEdit;
      rg4: TRadioGroup;
      DBText1: TDBText;
      DBText8: TDBText;
      DBText6: TDBText;
      DBText3: TDBText;
      DBText9: TDBText;
      DBText4: TDBText;
      DBText5: TDBText;
      Label12: TLabel;
      Label9: TLabel;
      DBLookupComboBox1: TDBLookupComboBox;
      DBEdit1: TDBEdit;
      Label10: TLabel;
      dbgd1: TDBGrid;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet1CONT_NO: TStringField;
      CDSet1REQ_DEPT_CD: TStringField;
      CDSet1CNSLT_NO: TStringField;
      CDSet1CONT_DTE: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1CONT_WAY_CD: TStringField;
      CDSet1CONT_SDTE: TStringField;
      CDSet1CONT_EDTE: TStringField;
      CDSet1CUR_UNT: TStringField;
      CDSet1CONT_MONY: TFloatField;
      CDSet1MTR_CNT: TIntegerField;
      CDSet1EXP_NM: TStringField;
      CDSet1OCC_CD: TStringField;
      CDSet1SEND_END_CD: TStringField;
      CDSet1CONT_CLS: TStringField;
      CDSet1CHRG: TStringField;
      CDSet1ID: TStringField;
      CDSet1USER_DATE: TStringField;
      CDSet1LINE_NO: TIntegerField;
      CDSet1CNSLT_GRP_CD: TStringField;
      CDSet1ASSET_CLS: TStringField;
      CDSet1MTR_CD: TStringField;
      CDSet1MTR_SUBCD: TStringField;
      CDSet1CASE_UNT: TStringField;
      CDSet1CONV_QTY: TFloatField;
      CDSet1ACCT_CD: TStringField;
      CDSet1REQ_QTY: TFloatField;
      CDSet1QTY: TFloatField;
      CDSet1PRC: TFloatField;
      CDSet1MONY: TFloatField;
      CDSet1MAKER_CD: TStringField;
      CDSet1PUTIN_SUM_QTY: TFloatField;
      CDSet1LST_PUTIN_DTE: TStringField;
      CDSet1PUTIN_END_YN: TStringField;
      CDSet1ACPTNO: TStringField;
      CDSet1MTR_NM_KOR: TStringField;
      CDSet1SZ: TStringField;
      CDSet1UNT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1PRESI: TStringField;
      CDSet1ADDR: TStringField;
      CDSet1PHONE1: TStringField;
      CDSet1MAKER_NM: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet2CONT_NO: TStringField;
      CDSet2CNSLT_NO: TStringField;
      CDSet2CONT_DTE: TStringField;
      CDSet2REQ_DEPT_CD: TStringField;
      CDSet2VENDOR_CD: TStringField;
      CDSet2CONT_SDTE: TStringField;
      CDSet2CONT_EDTE: TStringField;
      CDSet2EXT_EDTE: TStringField;
      CDSet2CUR_UNT: TStringField;
      CDSet2CONT_MONY: TFloatField;
      CDSet2MTR_CNT: TIntegerField;
      CDSet2EXP_NM: TStringField;
      CDSet2BID_NO: TStringField;
      CDSet2CHRG: TStringField;
      CDSet2ID: TStringField;
      CDSet2USER_DATE: TStringField;
      CDSet2LINE_NO: TIntegerField;
      CDSet2CONT_WAY_CD: TStringField;
      CDSet2CNSLT_GRP_CD: TStringField;
      CDSet2ASSET_CLS: TStringField;
      CDSet2MTR_CD: TStringField;
      CDSet2MTR_SUBCD: TStringField;
      CDSet2CASE_UNT: TStringField;
      CDSet2CONV_QTY: TFloatField;
      CDSet2ACCT_CD: TStringField;
      CDSet2REQ_QTY: TFloatField;
      CDSet2QTY: TFloatField;
      CDSet2PRC: TFloatField;
      CDSet2MONY: TFloatField;
      CDSet2MAKER_CD: TStringField;
      CDSet2BUY_REQ_NO: TStringField;
      CDSet2MTR_NM_KOR: TStringField;
      CDSet2SZ: TStringField;
      CDSet2UNT: TStringField;
      CDSet2VENDOR_NM: TStringField;
      CDSet2PRESI: TStringField;
      CDSet2ADDR: TStringField;
      CDSet2PHONE1: TStringField;
      CDSet2MAKER_NM: TStringField;
      CDSet2DEPT_NM: TStringField;
      CDSet2CODNAME: TStringField;
      CDS_AcptDte: TADOQuery;
      stxDept: TEdit;
      Bbt_Excel: TBitBtn;
      procedure bbtExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtPreviewClick(Sender: TObject);
      procedure ED1KeyPress(Sender: TObject; var Key: Char);
      procedure bbtFindClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3111S0: TGE3111S0;

implementation

uses GE3111B0,
   Main,
   GE3110B0,
   DBT2,
   DBT0,
   DBT1,   
   GE3112B0,
   gegvalue,
   GeFunc;

{$R *.DFM}

procedure TGE3111S0.bbtExitClick(Sender: TObject);
begin
   release;
   GE3111S0 := nil;
end;

procedure TGE3111S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Active := False;
   CDSet2.Active := False;
   CDS_AcptDte.Active := False;

   Action := caFree;

end;

procedure TGE3111S0.bbtPreviewClick(Sender: TObject);
begin
   if Trim(edtNum.Text) = '0' then
      begin
         ShowMessage('계약번호를 입력후 작업하세요!!');
         Exit;
      end;

   GE3111R0 := TGE3111R0.Create(Application);
   // 접수일자를 조회 한다.
   CDS_AcptDte.Active := False;
   with CDS_AcptDte.Parameters do
      begin
         ParamByName('I_CONT_SEND_CD').Value := Trim(stxType.Caption);
         ParamByName('I_DEPT_CD').Value := Trim(stxDept.Text);
         ParamByName('I_YR').Value := Trim(sedYear.Text);
         ParamByName('I_SEQ').Value := Trim(edtNum.Text);
      end;                                        // with end
   CDS_AcptDte.Active := True;
   GE3111R0.QRL_AcptDte.Caption := CDS_AcptDte.FieldByName('MaxAcptDte').AsString;

   with GE3111R0 do
      begin
         case rg4.ItemIndex of
            0:
               begin
                  //                CDSet1.ProviderName := 'EP1';
                  with CDSet1.SQL do
                     begin
                        Clear;
                        ADD('Select A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                      ');
                        ADD('        A.REQ_DEPT_CD           REQ_DEPT_CD,                                       ');
                        ADD('        A.CNSLT_NO              CNSLT_NO,                                          ');
                        ADD('        A.CONT_DTE              CONT_DTE,                                          ');
                        ADD('        A.VENDOR_CD             VENDOR_CD,                                         ');
                        ADD('        A.CONT_WAY_CD           CONT_WAY_CD,                                       ');
                        ADD('        A.CONT_SDTE             CONT_SDTE,                                         ');
                        ADD('        A.CONT_EDTE             CONT_EDTE,                                         ');
                        ADD('        A.CUR_UNT               CUR_UNT,                                           ');
                        ADD('        A.CONT_MONY             CONT_MONY,                                         ');
                        ADD('        A.MTR_CNT               MTR_CNT,                                           ');
                        ADD('        A.EXP_NM                EXP_NM,                                            ');
                        ADD('        A.OCC_CD                OCC_CD,                                            ');
                        ADD('        A.SEND_END_CD           SEND_END_CD,                                       ');
                        ADD('        A.CONT_CLS 						CONT_CLS,                                          ');
                        ADD('        A.CHRG                  CHRG,                                              ');
                        ADD('        A.ID                    ID,                                                ');
                        ADD('        A.USER_DATE             USER_DATE,                                         ');
                        ADD('        B.LINE_NO               LINE_NO,                                           ');
                        ADD('        B.CNSLT_GRP_CD          CNSLT_GRP_CD,                                      ');
                        ADD('        B.ASSET_CLS             ASSET_CLS,                                         ');
                        ADD('        B.MTR_CD								MTR_CD,                                            ');
                        ADD('        B.MTR_SUBCD             MTR_SUBCD,                                         ');
                        ADD('        B.CASE_UNT              CASE_UNT,                                          ');
                        ADD('        B.CONV_QTY              CONV_QTY,                                          ');
                        ADD('        B.ACCT_CD               ACCT_CD,                                           ');
                        ADD('        B.REQ_QTY               REQ_QTY,                                           ');
                        ADD('        B.CONT_POINT_QTY        QTY,                                               ');
                        ADD('        B.PRC 		              PRC,                                               ');
                        ADD('        B.MONY		              MONY,                                              ');
                        ADD('        B.MAKER_CD	              MAKER_CD,                                          ');
                        ADD('        B.PUTIN_SUM_QTY         PUTIN_SUM_QTY,                                     ');
                        ADD('        B.LST_PUTIN_DTE         LST_PUTIN_DTE,                                     ');
                        ADD('        B.PUTIN_END_YN          PUTIN_END_YN,                                      ');
                        ADD('        B.ACPTNO                ACPTNO,                                            ');
                        ADD('        C.MTR_NM_KOR            MTR_NM_KOR,                                        ');
                        ADD('        C.SZ                    SZ,                                                ');
                        ADD('        C.UNT                   UNT,                                               ');
                        ADD('        D.VENDOR_NM 							VENDOR_NM,                                         ');
                        ADD('        D.PRESI                 PRESI,                                             ');
                        ADD('        D.ADDR                  ADDR,                                              ');
                        ADD('        D.PHONE1                PHONE1,                                            ');
                        ADD('        E.MAKER_NM							MAKER_NM,                                          ');
                        ADD('        F.DEPT_NM               DEPT_NM,                                           ');
                        ADD('        G.CODNAME               CODNAME                                            ');
                        ADD('from   GECDCMNT A, GECDDETT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G  ');
                        ADD('Where  A.CONT_SEND_CD     = B.CONT_SEND_CD                                                 ');
                        ADD('And    A.DEPT_CD          = B.DEPT_CD                                                      ');
                        ADD('And    A.YR               = B.YR                                                           ');
                        ADD('And    A.SEQ              = B.SEQ                                                          ');
                        ADD('And    B.ASSET_CLS        = C.ASSET_CLS                                                    ');
                        ADD('And    B.MTR_CD           = C.MTR_CD                                                       ');
                        ADD('And    B.MTR_SUBCD        = C.MTR_SUBCD                                                    ');
                        ADD('And    A.VENDOR_CD        = D.VENDOR_CD                                                    ');
                        ADD('and    C.BUY_REQ_YN       = ''Y''                                                            ');
                        ADD('And    B.MAKER_CD         *= E.MAKER_CD                                                  ');
                        ADD('And    A.REQ_DEPT_CD      *= F.DEPT_CD                                                   ');
                        ADD('And    G.CODEGUBN         = ''156''                                                          ');
                        ADD('And    A.CONT_WAY_CD      = G.CCD                                                          ');
                        ADD('And    A.CONT_SEND_CD     = ''' + Trim(stxType.Caption) + '''                                          ');
                        ADD('And    A.DEPT_CD          = ''' + Trim(stxDept.Text) + '''                                               ');
                        ADD('And    A.YR               = ''' + Trim(sedYear.Text) + '''                                                    ');
                        ADD('And    A.SEQ              = convert(integer, ''' + Trim(edtNum.Text) + ''')                                                    ');
                        ADD('Order  by B.LINE_NO                                                                        ');
                     end;
                  {              CDSet1.Parameters.ParamByName('I_CONT_SEND_CD').Value := Trim(stxType.Caption);
                                CDSet1.Parameters.ParamByName('I_DEPT_CD').Value      := Trim(stxDept.Text);
                                CDSet1.Parameters.ParamByName('I_YR').Value           := Trim(sedYear.Text);
                                CDSet1.Parameters.ParamByName('I_SEQ').Value          := Trim(edtNum.Text);}
               end;                               // case 0 end
            1:
               begin
                  //                CDSet1.ProviderName := 'EP2';
                  with CDSet1.SQL do
                     begin
                        Clear;
                        ADD(' select A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                       ');
                        ADD('	 A.CNSLT_NO             CNSLT_NO,                                            ');
                        ADD('	 A.CONT_DTE		CONT_DTE,                                            ');
                        ADD('	 A.REQ_DEPT_CD		REQ_DEPT_CD,                                         ');
                        ADD('	 A.VENDOR_CD		VENDOR_CD,                                           ');
                        ADD('	 A.CONT_SDTE		CONT_SDTE,                                           ');
                        ADD('	 A.CONT_EDTE		CONT_EDTE,                                           ');
                        ADD('	 A.EXT_EDTE		EXT_EDTE,                                            ');
                        ADD('	 A.CUR_UNT		CUR_UNT,                                             ');
                        ADD('	 A.CONT_MONY		CONT_MONY,                                           ');
                        ADD('	 A.MTR_CNT		MTR_CNT,                                             ');
                        ADD('	 A.EXP_NM		EXP_NM,                                              ');
                        ADD('	 A.BID_NO		BID_NO,                                              ');
                        ADD('	 A.CHRG			CHRG,                                                ');
                        ADD('	 A.ID			ID,                                                  ');
                        ADD('	 A.USER_DATE		USER_DATE,                                           ');
                        ADD('	 B.LINE_NO		LINE_NO,                                             ');
                        ADD('	 B.CONT_WAY_CD		CONT_WAY_CD,                                         ');
                        ADD('	 B.CNSLT_GRP_CD		CNSLT_GRP_CD,                                        ');
                        ADD('	 B.ASSET_CLS		ASSET_CLS,                                           ');
                        ADD('	 B.MTR_CD		MTR_CD,                                              ');
                        ADD('	 B.MTR_SUBCD		MTR_SUBCD,                                           ');
                        ADD('	 B.CASE_UNT		CASE_UNT,                                            ');
                        ADD('	 B.CONV_QTY		CONV_QTY,                                            ');
                        ADD('	 B.ACCT_CD		ACCT_CD,                                             ');
                        ADD('	 B.REQ_QTY		REQ_QTY,                                             ');
                        ADD('	 B.CONT_QTY		QTY,                                                 ');
                        ADD('	 B.PRC			PRC,                                                 ');
                        ADD('	 B.CONT_MONY		MONY,                                                ');
                        ADD('	 B.MAKER_CD		MAKER_CD,                                            ');
                        ADD('  B.BUY_REQ_NO		BUY_REQ_NO,                                          ');
                        ADD('	 C.MTR_NM_KOR		MTR_NM_KOR,                                          ');
                        ADD('	 C.SZ			SZ,                                                  ');
                        ADD('	 C.UNT			UNT,                                                 ');
                        ADD('  D.VENDOR_NM		VENDOR_NM,                                           ');
                        ADD('  D.PRESI                PRESI,                                               ');
                        ADD('  D.ADDR                 ADDR,                                                ');
                        ADD('  D.PHONE1               PHONE1,                                              ');
                        ADD('  E.MAKER_NM		MAKER_NM,                                            ');
                        ADD('  F.DEPT_NM              DEPT_NM,                                             ');
                        ADD('  G.CODNAME              CODNAME                                              ');
                        ADD('   from                                                                                      ');
                        ADD('	GEUNCNCT A, GEUNCNDT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G   ');
                        ADD('  Where                                                                                      ');
                        ADD('        A.PRC_CONT_CLS = B.PRC_CONT_CLS                                                      ');
                        ADD('    and A.DEPT_CD      = B.DEPT_CD                                                           ');
                        ADD('    and A.YR           = B.YR                                                                ');
                        ADD('    and A.SEQ          = B.SEQ                                                               ');
                        ADD('    and B.ASSET_CLS    = C.ASSET_CLS                                                         ');
                        ADD('    and B.MTR_CD       = C.MTR_CD                                                            ');
                        ADD('    and B.MTR_SUBCD    = C.MTR_SUBCD                                                         ');
                        ADD('    and C.BUY_REQ_YN   = ''Y''                                                                 ');
                        ADD('    and A.VENDOR_CD    = D.VENDOR_CD                                                         ');
                        ADD('    and B.MAKER_CD     *= E.MAKER_CD                                                       ');
                        ADD('    and A.REQ_DEPT_CD  *= F.DEPT_CD                                                        ');
                        ADD('    and G.CODEGUBN     = ''156''                                                               ');
                        ADD('    and B.CONT_WAY_CD  = G.CCD                                                               ');
                        ADD('    and A.PRC_CONT_CLS = ''' + Trim(stxType.Caption) + '''                                               ');
                        ADD('    and A.DEPT_CD      = ''' + Trim(stxDept.Text) + '''                                         ');
                        ADD('    and A.YR           = ''' + Trim(sedYear.Text) + '''                                         ');
                        ADD('    and A.SEQ          = convert(integer, ''' + Trim(edtNum.Text) + ''')                                                         ');
                     end;
                  {
                                CDSet2.Parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType.Caption;
                                CDSet2.Parameters.ParamByName('I_DEPT_CD').Value      := stxDept.Text;
                                CDSet2.Parameters.ParamByName('I_YR').Value           := sedYear.Text;
                                CDSet2.Parameters.ParamByName('I_SEQ').Value          := edtNum.Text;}
               end;                               // case 1 end
         end;                                     // case end
         CDSet1.Active := True;
         CDSet1.First;

         if Sender = Bbt_Excel then
            begin
               QryToExcel(CDset1, 1, '');         //2005-01-28
            end
         else
            if (TBitBtn(Sender).Name = 'bbtPreview') then
            QuickRep1.Preview
         else
            QuickRep1.Print;
         CDSet1.Active := False;

         GE3111R0.Free;
      end;                                        // with GE111R0 end
end;

procedure TGE3111S0.ED1KeyPress(Sender: TObject; var Key: Char);
begin
   bbtFind.SetFocus;
end;

procedure TGE3111S0.bbtFindClick(Sender: TObject);
begin
   case rg4.ItemIndex of
      0:
         begin                                    // 일반계약/납품
            with CDSet1 do
               begin
                  Active := False;
                  with SQL do
                     begin
                        Clear;
                        ADD('Select A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,');
                        ADD('        A.REQ_DEPT_CD           REQ_DEPT_CD,                                              ');
                        ADD('        A.CNSLT_NO              CNSLT_NO,                                                 ');
                        ADD('        A.CONT_DTE              CONT_DTE,                                                 ');
                        ADD('        A.VENDOR_CD             VENDOR_CD,                                                ');
                        ADD('        A.CONT_WAY_CD           CONT_WAY_CD,                                              ');
                        ADD('        A.CONT_SDTE             CONT_SDTE,                                                ');
                        ADD('        A.CONT_EDTE             CONT_EDTE,                                                ');
                        ADD('        A.CUR_UNT               CUR_UNT,                                                  ');
                        ADD('        A.CONT_MONY             CONT_MONY,                                                ');
                        ADD('        A.MTR_CNT               MTR_CNT,                                                  ');
                        ADD('        A.EXP_NM                EXP_NM,                                                   ');
                        ADD('        A.OCC_CD                OCC_CD,                                                   ');
                        ADD('        A.SEND_END_CD           SEND_END_CD,                                              ');
                        ADD('        A.CONT_CLS 						CONT_CLS,                                                  ');
                        ADD('        A.CHRG                  CHRG,                                                     ');
                        ADD('        A.ID                    ID,                                                       ');
                        ADD('        A.USER_DATE             USER_DATE,                                                ');
                        ADD('        B.LINE_NO               LINE_NO,                                                  ');
                        ADD('        B.CNSLT_GRP_CD          CNSLT_GRP_CD,                                             ');
                        ADD('        B.ASSET_CLS             ASSET_CLS,                                                ');
                        ADD('        B.MTR_CD								MTR_CD,                                                    ');
                        ADD('        B.MTR_SUBCD             MTR_SUBCD,                                                ');
                        ADD('        B.CASE_UNT              CASE_UNT,                                                 ');
                        ADD('        B.CONV_QTY              CONV_QTY,                                                 ');
                        ADD('        B.ACCT_CD               ACCT_CD,                                                  ');
                        ADD('        B.REQ_QTY               REQ_QTY,                                                  ');
                        ADD('        B.CONT_POINT_QTY        QTY,                                                      ');
                        ADD('        B.PRC 		              PRC,                                                       ');
                        ADD('        B.MONY		              MONY,                                                      ');
                        ADD('        B.MAKER_CD	              MAKER_CD,                                                ');
                        ADD('        B.PUTIN_SUM_QTY         PUTIN_SUM_QTY,                                            ');
                        ADD('        B.LST_PUTIN_DTE         LST_PUTIN_DTE,                                            ');
                        ADD('        B.PUTIN_END_YN          PUTIN_END_YN,                                             ');
                        ADD('        B.ACPTNO                ACPTNO,                                                   ');
                        ADD('        C.MTR_NM_KOR            MTR_NM_KOR,                                               ');
                        ADD('        C.SZ                    SZ,                                                       ');
                        ADD('        C.UNT                   UNT,                                                      ');
                        ADD('        D.VENDOR_NM 							VENDOR_NM,                                               ');
                        ADD('        D.PRESI                 PRESI,                                                    ');
                        ADD('        D.ADDR                  ADDR,                                                     ');
                        ADD('        D.PHONE1                PHONE1,                                                   ');
                        ADD('        E.MAKER_NM							MAKER_NM,                                                  ');
                        ADD('        F.DEPT_NM               DEPT_NM,                                                  ');
                        ADD('        G.CODNAME               CODNAME                                                   ');
                        ADD('from   GECDCMNT A, GECDDETT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G ');
                        ADD('Where  A.CONT_SEND_CD     = B.CONT_SEND_CD                                                ');
                        ADD('And    A.DEPT_CD          = B.DEPT_CD                                                     ');
                        ADD('And    A.YR               = B.YR                                                          ');
                        ADD('And    A.SEQ              = B.SEQ                                                         ');
                        ADD('And    B.ASSET_CLS        = C.ASSET_CLS                                                   ');
                        ADD('And    B.MTR_CD           = C.MTR_CD                                                      ');
                        ADD('And    B.MTR_SUBCD        = C.MTR_SUBCD                                                   ');
                        ADD('And    A.VENDOR_CD        = D.VENDOR_CD                                                   ');
                        ADD('and    C.BUY_REQ_YN       = ''Y''                                                         ');
                        ADD('And    B.MAKER_CD         *= E.MAKER_CD                                                   ');
                        ADD('And    A.REQ_DEPT_CD      *= F.DEPT_CD                                                    ');
                        ADD('And    G.CODEGUBN         = ''156''                                                       ');
                        ADD('And    A.CONT_WAY_CD      = G.CCD                                                         ');
                        ADD('And    A.CONT_SEND_CD     = :I_CONT_SEND_CD                                               ');
                        ADD('And    A.DEPT_CD          = :I_DEPT_CD                                                    ');
                        ADD('And    A.YR               = :I_YR                                                         ');
                        ADD('And    A.SEQ              = convert(integer, :I_SEQ)                                      ');
                        ADD('Order  by B.LINE_NO                                                                       ');
                     end;
                  CDSet1.Parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
                  CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
                  CDSet1.Parameters.ParamByName('I_YR').Value := sedYear.Text;
                  CDSet1.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
                  Active := True;
                  if RecordCount = 0 then
                     begin
                        ShowMessage('자료가 없습니다, 확인 후 다시 하세요!!');
                        Exit;
                     end
                  else
                     begin
                        DS1.DataSet := CDSet1;
                     end;
               end;                               // with CDSet1 do end
         end;
      1:
         begin                                    // 단가계약
            with CDSet2 do
               begin
                  Active := False;
                  with SQL do
                     begin
                        Clear;
                        ADD(' select A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                       ');
                        ADD('	 A.CNSLT_NO             CNSLT_NO,                                            ');
                        ADD('	 A.CONT_DTE		CONT_DTE,                                            ');
                        ADD('	 A.REQ_DEPT_CD		REQ_DEPT_CD,                                         ');
                        ADD('	 A.VENDOR_CD		VENDOR_CD,                                           ');
                        ADD('	 A.CONT_SDTE		CONT_SDTE,                                           ');
                        ADD('	 A.CONT_EDTE		CONT_EDTE,                                           ');
                        ADD('	 A.EXT_EDTE		EXT_EDTE,                                            ');
                        ADD('	 A.CUR_UNT		CUR_UNT,                                             ');
                        ADD('	 A.CONT_MONY		CONT_MONY,                                           ');
                        ADD('	 A.MTR_CNT		MTR_CNT,                                             ');
                        ADD('	 A.EXP_NM		EXP_NM,                                              ');
                        ADD('	 A.BID_NO		BID_NO,                                              ');
                        ADD('	 A.CHRG			CHRG,                                                ');
                        ADD('	 A.ID			ID,                                                  ');
                        ADD('	 A.USER_DATE		USER_DATE,                                           ');
                        ADD('	 B.LINE_NO		LINE_NO,                                             ');
                        ADD('	 B.CONT_WAY_CD		CONT_WAY_CD,                                         ');
                        ADD('	 B.CNSLT_GRP_CD		CNSLT_GRP_CD,                                        ');
                        ADD('	 B.ASSET_CLS		ASSET_CLS,                                           ');
                        ADD('	 B.MTR_CD		MTR_CD,                                              ');
                        ADD('	 B.MTR_SUBCD		MTR_SUBCD,                                           ');
                        ADD('	 B.CASE_UNT		CASE_UNT,                                            ');
                        ADD('	 B.CONV_QTY		CONV_QTY,                                            ');
                        ADD('	 B.ACCT_CD		ACCT_CD,                                             ');
                        ADD('	 B.REQ_QTY		REQ_QTY,                                             ');
                        ADD('	 B.CONT_QTY		QTY,                                                 ');
                        ADD('	 B.PRC			PRC,                                                 ');
                        ADD('	 B.CONT_MONY		MONY,                                                ');
                        ADD('	 B.MAKER_CD		MAKER_CD,                                            ');
                        ADD('  B.BUY_REQ_NO		BUY_REQ_NO,                                          ');
                        ADD('	 C.MTR_NM_KOR		MTR_NM_KOR,                                          ');
                        ADD('	 C.SZ			SZ,                                                  ');
                        ADD('	 C.UNT			UNT,                                                 ');
                        ADD('  D.VENDOR_NM		VENDOR_NM,                                           ');
                        ADD('  D.PRESI                PRESI,                                               ');
                        ADD('  D.ADDR                 ADDR,                                                ');
                        ADD('  D.PHONE1               PHONE1,                                              ');
                        ADD('  E.MAKER_NM		MAKER_NM,                                            ');
                        ADD('  F.DEPT_NM              DEPT_NM,                                             ');
                        ADD('  G.CODNAME              CODNAME                                              ');
                        ADD('   from                                                                                      ');
                        ADD('	GEUNCNCT A, GEUNCNDT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G   ');
                        ADD('  Where                                                                                      ');
                        ADD('        A.PRC_CONT_CLS = B.PRC_CONT_CLS                                                      ');
                        ADD('    and A.DEPT_CD      = B.DEPT_CD                                                           ');
                        ADD('    and A.YR           = B.YR                                                                ');
                        ADD('    and A.SEQ          = B.SEQ                                                               ');
                        ADD('    and B.ASSET_CLS    = C.ASSET_CLS                                                         ');
                        ADD('    and B.MTR_CD       = C.MTR_CD                                                            ');
                        ADD('    and B.MTR_SUBCD    = C.MTR_SUBCD                                                         ');
                        ADD('    and C.BUY_REQ_YN   = ''Y''                                                                 ');
                        ADD('    and A.VENDOR_CD    = D.VENDOR_CD                                                         ');
                        ADD('    and B.MAKER_CD     *= E.MAKER_CD                                                       ');
                        ADD('    and A.REQ_DEPT_CD  *= F.DEPT_CD                                                        ');
                        ADD('    and G.CODEGUBN     = ''156''                                                               ');
                        ADD('    and B.CONT_WAY_CD  = G.CCD                                                               ');
                        ADD('    and A.PRC_CONT_CLS = :I_PRC_CONT_CLS                                               ');
                        ADD('    and A.DEPT_CD      = :I_DEPT_CD                                                    ');
                        ADD('    and A.YR           = :I_YR                                                         ');
                        ADD('    and A.SEQ          = convert(integer, :I_SEQ)                                                         ');
                     end;

                  CDSet2.Parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType.Caption;
                  CDSet2.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
                  CDSet2.Parameters.ParamByName('I_YR').Value := sedYear.Text;
                  CDSet2.Parameters.ParamByName('I_SEQ').Value := edtNum.Text;
                  Active := True;
                  if RecordCount = 0 then
                     begin
                        ShowMessage('자료가 없습니다, 확인 후 다시 하세요!!');
                        Exit;
                     end
                  else
                     begin
                        DS1.DataSet := CDSet2;
                     end;
               end;                               // with CDSet2 do end
         end;
   end;

end;

procedure TGE3111S0.FormActivate(Sender: TObject);
begin
   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0, CDS156.Parameters do
      begin
         with CDS156 do
            if not (Active) then
               begin
                  ParamByName('I_CODEGUBN').Value := '156';
                  Open;
               end;
      end;
end;

procedure TGE3111S0.FormCreate(Sender: TObject);
begin
   stxDept.Text := gsPU;
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
   stxDept.Text := GetDept(S_UserId);  // 2020.04.21 세미샘 요청 로그인 유저의 부서코드를 가져가도록....수정
end;

procedure TGE3111S0.FormDestroy(Sender: TObject);
begin
   GE3111S0 := nil;
end;

end.
