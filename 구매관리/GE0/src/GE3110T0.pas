{==============================================================================
   화일이름 : GE3110T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 물품구입 품의서 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3110T0;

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
   Db,
   DBCtrls,
   quickrpt,
   NumEdit,
   ADODB;

type
   TGE3110S0 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      bbtExit: TBitBtn;
      BB_Print: TBitBtn;
      BB_Preview: TBitBtn;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      DBGrid1: TDBGrid;
      Panel3: TPanel;
      Label2: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label4: TLabel;
      stxType: TStaticText;
      sedYear: TSpinEdit;
      bbtFind: TBitBtn;
      DBText1: TDBText;
      DBText2: TDBText;
      DBText5: TDBText;
      DBText6: TDBText;
      edtNum: TNumEdit;
      gbx1: TGroupBox;
      Label3: TLabel;
      chkbx0: TCheckBox;
      chkbx1: TCheckBox;
      chkbx2: TCheckBox;
      chkbx3: TCheckBox;
      chkbx4: TCheckBox;
      chkbx5: TCheckBox;
      chkbx6: TCheckBox;
      Label1: TLabel;
      DBText3: TDBText;
      DBText4: TDBText;
      DS1: TDataSource;
      Label5: TLabel;
      Label10: TLabel;
      Label12: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      rg1: TRadioGroup;
      rg3: TRadioGroup;
      DBText7: TDBText;
      BB_Print_Sub: TBitBtn;
      BB_Preview_Sub: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1CNSLT_NO: TStringField;
      CDSet1A_CNSLT_CLS: TStringField;
      CDSet1A_DEPT_CD: TStringField;
      CDSet1A_YR: TStringField;
      CDSet1A_SEQ: TIntegerField;
      CDSet1A_OCC_WRK_DTE: TStringField;
      CDSet1A_EXP_NM: TStringField;
      CDSet1A_PURPOSE: TStringField;
      CDSet1A_REM: TStringField;
      CDSet1A_CONT_WAY_CD: TStringField;
      CDSet1A_NAT_CLS: TStringField;
      CDSet1A_TOT_MONY: TFloatField;
      CDSet1A_MTR_CNT: TIntegerField;
      CDSet1A_CONT_END_CLS: TStringField;
      CDSet1A_CNSLT_REG_CLS: TStringField;
      CDSet1A_CONT_MTR_CNT: TFloatField;
      CDSet1A_BUY_REQ_DEPT: TStringField;
      CDSet1A_BUY_REQ_CLS: TStringField;
      CDSet1A_ID: TStringField;
      CDSet1A_USER_DATE: TStringField;
      CDSet1B_LINE_NO: TIntegerField;
      CDSet1B_CNSLT_CLS_CD: TStringField;
      CDSet1B_CNSLT_GRP: TStringField;
      CDSet1B_ASSET_CLS: TStringField;
      CDSet1B_MTR_CD: TStringField;
      CDSet1B_MTR_SUBCD: TStringField;
      CDSet1B_CASE_UNT: TStringField;
      CDSet1B_CONV_QTY: TFloatField;
      CDSet1B_CONSULT_QTY: TFloatField;
      CDSet1B_CNSLT_PRC: TFloatField;
      CDSet1B_CNSLT_MONY: TFloatField;
      CDSet1B_BUY_REQ_NO: TStringField;
      CDSet1B_CONT_NO: TStringField;
      CDSet1B_ACPTNO: TStringField;
      CDSet1B_BUY_REQ_QTY: TFloatField;
      CDSet1B_BID_NO: TStringField;
      CDSet1B_RE_CNSLT_YN: TStringField;
      CDSet1B_LOW_APP_MONY: TFloatField;
      CDSet1C_MTR_NM_KOR: TStringField;
      CDSet1C_SZ: TStringField;
      CDSet1C_UNT: TStringField;
      CDSet1C_ACCT_CD: TStringField;
      CDSet1D_DEPT_NM: TStringField;
      CDSet1CNSLT_SUM_QTY: TFloatField;
      CDSet1StateFlag: TStringField;
      CDSet1StateFlag1: TStringField;
      CDSet1A_BUD_MONY_CD: TStringField;
      CDSet1LuAcct_nm: TStringField;
      stxDept: TEdit;
      procedure bbtExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BB_PreviewClick(Sender: TObject);
      procedure bbtFindClick(Sender: TObject);
      procedure ED1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure BB_Preview_SubClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3110S0: TGE3110S0;

implementation

uses GE3110B0,
   DBT2,
   GE3110B1,
   DBT0,
   GE3110B2,
   gegvalue,
   Main;

{$R *.DFM}

procedure TGE3110S0.bbtExitClick(Sender: TObject);
begin
   release;
   GE3110S0 := nil;
end;

procedure TGE3110S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0 do
   begin
      CDS170.Close;
   end;

   // 계정과목 코드
   DM2.CDSet01.Active := False;

   CDSet1.Active := False;

   Action := caFree;

end;

procedure TGE3110S0.BB_PreviewClick(Sender: TObject);
const
   P = 782;
const
   P1 = 788;
const
   P2 = 805;
var
   i, j: Integer;
begin
   //if not assigned(GE3110R1) then GE3110R1 := TGE3110R1.Create(Application);
   //if not assigned(GE3110R0) then GE3110R0 := TGE3110R0.Create(Application);
   //2006-04-10 assigned() 처리 삭제...
   GE3110R1 := TGE3110R1.Create(Application);
   GE3110R0 := TGE3110R0.Create(Application);

   //GE3110R1.QuickRep1.PreviewInitialState := wsMaximized;
   //GE3110R0.QuickRep1.PreviewInitialState := wsMaximized;

   if CDSet1.RecordCount > 17 then
   begin
      GE3110R1.QRSysData5.Enabled := False;
      GE3110R1.QRLabel31.Enabled := False;
      GE3110R1.QRLabel32.Enabled := False;
      GE3110R1.QRLabel33.Enabled := False;
      GE3110R1.QRLabel34.Enabled := False;
      GE3110R1.QRShape18.Enabled := False;
   end
   else
   begin
      j := 0;
      for i := 1 to CDSet1.RecordCount - 1 do
      begin
         GE3110R1.QRShape18.Top := P - (j * 46);
         GE3110R1.QRSysData5.Top := P1 - (j * 46);
         GE3110R1.QRLabel31.Top := P2 - (j * 46);
         GE3110R1.QRLabel32.Top := P2 - (j * 46);
         GE3110R1.QRLabel33.Top := P2 - (j * 46);
         GE3110R1.QRLabel34.Top := P2 - (j * 46);

         j := j + 1;
      end;
   end;

   if CDSet1.RecordCount = 1 then
   begin
      GE3110R1.QRShape18.Top := P;
      GE3110R1.QRSysData5.Top := P1;
      GE3110R1.QRLabel31.Top := P2;
      GE3110R1.QRLabel32.Top := P2;
      GE3110R1.QRLabel33.Top := P2;
      GE3110R1.QRLabel34.Top := P2;
   end;

   GE3110R0.CDSet2.Active := False;
   with GE3110R0.CDSet2.SQL do
   begin
      Clear;
      ADD(' select  A.CNSLT_CLS       A_CNSLT_CLS,              ');
      ADD('         A.DEPT_CD         A_DEPT_CD,                ');
      ADD('         A.YR              A_YR,                     ');
      ADD('         A.SEQ             A_SEQ,                    ');
      ADD('         A.OCC_WRK_DTE     A_OCC_WRK_DTE,            ');
      ADD('      	  A.EXP_NM          A_EXP_NM,                 ');
      ADD('      	  A.PURPOSE         A_PURPOSE,                ');
      ADD('      	  A.REM             A_REM,                    ');
      ADD('      	  A.CONT_WAY_CD     A_CONT_WAY_CD,            ');
      ADD('      	  A.NAT_CLS         A_NAT_CLS,                ');
      ADD('      	  A.TOT_MONY        A_TOT_MONY,               ');
      ADD('      	  A.MTR_CNT         A_MTR_CNT,                ');
      ADD('      	  A.BUD_MONY_CD     A_BUD_MONY_CD             ');
      ADD('   from                                       ');
      ADD('	GECNSTCT A                            ');
      ADD('  where                                       ');
      ADD('        (A.CNSLT_CLS   = :I_CNSLT_CLS)  ');
      ADD('    and (A.DEPT_CD     = :I_DEPT_CD)    ');
      ADD('    and (A.YR          = :I_YR)         ');
      ADD('    and (A.SEQ         = convert(integer, :I_SEQ))        ');
   end;
   with GE3110R0.CDSet2.Parameters do
   begin
      ParamByName('I_CNSLT_CLS').Value := stxType.Caption;
      ParamByName('I_DEPT_CD').Value := stxDept.Text;
      ParamByName('I_YR').Value := sedYear.Text;
      ParamByName('I_SEQ').Value := edtNum.Text;
   end;
   GE3110R0.CDSet2.Active := True;

   //   GE3110R0.QRL_1.Enabled  := False;   // 부장 전결
   //   GE3110R0.QRL_2.Enabled  := False;   // 처장 전결
   GE3110R0.QRImg0.Enabled := False;
   GE3110R0.QRImg1.Enabled := False;
   GE3110R0.QRImg2.Enabled := False;
   GE3110R0.QRImg3.Enabled := False;
   GE3110R0.QRImg4.Enabled := False;
   //   GE3110R0.QRImg5.Enabled := False;
   GE3110R0.QRImg6.Enabled := False;

   case rg1.ItemIndex of
      0:
         begin                                    // 전결
            case rg3.ItemIndex of
               0:
                  begin                           // 부장전결 (부장 란 전결, 처장 란 사선)
                     //                  GE3110R0.QRL_1.Enabled  := True;   // 부장 전결
                     //                  GE3110R0.QRL_2.Enabled  := False;  // 처장 전결

                     GE3110R0.QRImg4.Enabled := False; // 부장(사선)
                     //                  GE3110R0.QRImg5.Enabled := True;   // 행정처장(사선)
                  end;
               1:
                  begin                           // 처장전결 (처장 란 전결, 처장 란 사선)
                     //                  GE3110R0.QRL_1.Enabled  := False;  // 부장 전결
                     //                  GE3110R0.QRL_2.Enabled  := True;   // 처장 전결

                     GE3110R0.QRImg4.Enabled := False; // 부장(사선)
                     //                   GE3110R0.QRImg5.Enabled := True;   // 행정처장(사선)
                  end;
            end;
         end;
      1:
         begin                                    // 사선
            if chkbx0.State = cbchecked then
               GE3110R0.QRImg0.Enabled := True    // 감사
            else
               if chkbx1.State = cbchecked then
               GE3110R0.QRImg1.Enabled := True    // 계
            else
               if chkbx2.State = cbchecked then
               GE3110R0.QRImg2.Enabled := True    // 계장
            else
               if chkbx3.State = cbchecked then
               GE3110R0.QRImg3.Enabled := True    // 과장
            else
               if chkbx4.State = cbchecked then
               GE3110R0.QRImg4.Enabled := True    // 부장
            else
               //                     if chkbx5.State = cbchecked then GE3110R0.QRImg5.Enabled := True   // 행정처장
               //                     else
               if chkbx6.State = cbchecked then
               GE3110R0.QRImg6.Enabled := True;   // 원장
         end;
   end;

   GE3110R0.QRMemo1.Lines.Add(CDSet1.FieldByName('A_REM').AsString);

   GMAIN.QRCompositeReport1.Reports.Clear;
   GMAIN.QRCompositeReport1.Reports.Add(GE3110R1.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3110R0.QuickRep1);
   
   if (TBitBtn(Sender).Name = 'BB_Preview') then  //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
      GMAIN.QRCompositeReport1.Preview
   else
   begin
      GE3110R0.QuickRep1.Print;
      GE3110R1.QuickRep1.Print;
      //      GMAIN.QRCompositeReport1.Print;
   end;

   GE3110R0.CDSet2.Active := False;

   GE3110R1.Free;
   GE3110R0.Free;
end;

procedure TGE3110S0.bbtFindClick(Sender: TObject);
begin
   CDSet1.Active := False;
   with CDSet1.SQL do
   begin
      Clear;
      ADD(' select A.CNSLT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CNSLT_NO,     ');
      ADD('      A.CNSLT_CLS               A_CNSLT_CLS,                                 ');
      ADD('      A.DEPT_CD                 A_DEPT_CD,                                   ');
      ADD('      A.YR                      A_YR,                                        ');
      ADD('      A.SEQ                     A_SEQ,                                       ');
      ADD('      A.OCC_WRK_DTE             A_OCC_WRK_DTE,                               ');
      ADD('    	 A.EXP_NM                  A_EXP_NM,                                    ');
      ADD('    	 A.PURPOSE                 A_PURPOSE,                                   ');
      ADD('    	 A.REM                     A_REM,                                       ');
      ADD('    	 A.BUY_REQ_CLS             A_BUY_REQ_CLS,                               ');
      ADD('    	 A.CONT_WAY_CD             A_CONT_WAY_CD,                               ');
      ADD('    	 A.NAT_CLS                 A_NAT_CLS,                                   ');
      ADD('    	 A.TOT_MONY                A_TOT_MONY,                                  ');
      ADD('    	 A.MTR_CNT                 A_MTR_CNT,                                   ');
      ADD('    	 A.CONT_END_CLS            A_CONT_END_CLS,                              ');
      ADD('    	 A.CNSLT_REG_CLS           A_CNSLT_REG_CLS,                             ');
      ADD('    	 convert(float, A.CONT_MTR_CNT)            A_CONT_MTR_CNT,                              ');
      ADD('    	 A.BUY_REQ_DEPT            A_BUY_REQ_DEPT,                              ');
      ADD('    	 A.BUD_MONY_CD             A_BUD_MONY_CD,                               ');
      ADD('      A.ID                      A_ID,                                        ');
      ADD('      A.USER_DATE               A_USER_DATE,                                 ');
      ADD('      B.LINE_NO                 B_LINE_NO,                                   ');
      ADD('      B.CNSLT_CLS_CD            B_CNSLT_CLS_CD,                              ');
      ADD('      B.CNSLT_GRP               B_CNSLT_GRP,                                 ');
      ADD('      Substring(B.CNSLT_GRP, 1, 1)  MGT_CLS,                        ');
      ADD('    	 B.ASSET_CLS               B_ASSET_CLS,                             ');
      ADD('    	 B.MTR_CD                  B_MTR_CD,                                ');
      ADD('    	 B.MTR_SUBCD               B_MTR_SUBCD,                             ');
      ADD('      B.CASE_UNT                B_CASE_UNT,                              ');
      ADD('      isnull(B.CONV_QTY, 0) 		 B_CONV_QTY,                           ');
      ADD('	     B.CONSULT_QTY             B_CONSULT_QTY,                               ');
      ADD('	     B.CNSLT_PRC               B_CNSLT_PRC,                                 ');
      ADD('	     B.CNSLT_MONY              B_CNSLT_MONY,                                ');
      ADD('	     B.BUY_REQ_NO              B_BUY_REQ_NO,                                ');
      ADD('	     B.CONT_NO                 B_CONT_NO,                                   ');
      ADD('	     B.ACPTNO                  B_ACPTNO,                                    ');
      ADD('	     B.BUY_REQ_QTY             B_BUY_REQ_QTY,                               ');
      ADD('	     B.BID_NO                  B_BID_NO,                                    ');
      ADD('	     B.RE_CNSLT_YN             B_RE_CNSLT_YN,                               ');
      ADD('	     B.LOW_APP_MONY		         B_LOW_APP_MONY,                 ');
      ADD('	     C.MTR_NM_KOR              C_MTR_NM_KOR,                                ');
      ADD('	     C.SZ                      C_SZ,                                        ');
      ADD('	     C.UNT                     C_UNT,                                       ');
      ADD('	     C.ACCT_CD                 C_ACCT_CD,                                   ');
      ADD('	     D.DEPT_NM                 D_DEPT_NM,                                   ');
      ADD('      '' '' StateFlag,                                          ');
      ADD('      '' '' StateFlag1,                                         ');
      ADD('      convert(float, ''0.0'') CNSLT_SUM_QTY                                       ');
      ADD('   from                                                                  ');
      ADD('	GECNSTCT A, GECNSTDT B, GEMTCDIT C, CCDEPART D                   ');
      ADD('  where                                                                  ');
      ADD('        A.CNSLT_CLS    = B.CNSLT_CLS                                     ');
      ADD('    and A.DEPT_CD      = B.DEPT_CD                                       ');
      ADD('    and A.YR           = B.YR                                            ');
      ADD('    and A.SEQ          = B.SEQ                                           ');
      ADD('    and B.ASSET_CLS    = C.ASSET_CLS                                     ');
      ADD('    and B.MTR_CD       = C.MTR_CD                                        ');
      ADD('    and B.MTR_SUBCD    = C.MTR_SUBCD                                     ');
      ADD('    and C.BUY_REQ_YN   = ''Y''                                             ');
      ADD('    and A.BUY_REQ_DEPT = D.DEPT_CD                                       ');
      ADD('    and A.CNSLT_CLS    = ''' + stxType.Caption + '''                              ');
      ADD('    and A.DEPT_CD      = ''' + stxDept.Text + '''                                ');
      ADD('    and A.YR           = ''' + sedYear.Text + '''                                     ');
      ADD('    and A.SEQ          = convert(integer, ''' + edtNum.Text + ''')                                     ');
      //      CDSet1.SQL.SaveToFile('c:\ggg.sql');
      //      CDSet1.Parameters.ParamByName('I_CNSLT_CLS').Value := stxType.Caption;
      //      CDSet1.Parameters.ParamByName('I_DEPT_CD').Value   := stxDept.Caption;
      //      CDSet1.Parameters.ParamByName('I_YR').Value        := sedYear.Value;
      //      CDSet1.Parameters.ParamByName('I_SEQ').Value       := edtNum.Text;

   end;
   CDSet1.Active := True;

   if CDSet1.RecordCount < 1 then
   begin
      ShowMessage('해당하는 자료가 없습니다!!, 확인 후 다시하세요!!');

      BB_Print.Enabled := False;
      BB_Preview.Enabled := False;
      BB_Print_Sub.Enabled := False;
      BB_Preview_Sub.Enabled := False;

      edtNum.SetFocus;
      exit;
   end
   else
   begin
      BB_Print.Enabled := True;
      BB_Preview.Enabled := True;
      BB_Print_Sub.Enabled := True;
      BB_Preview_Sub.Enabled := True;
   end;
end;

procedure TGE3110S0.ED1KeyPress(Sender: TObject; var Key: Char);
begin
   bbtFind.SetFocus;
end;

procedure TGE3110S0.CDSet1CalcFields(DataSet: TDataSet);
begin
   CDSet1.FieldByName('Cal_yr').Value := COPY((CDSet1.FieldByName('A_OCC_WRK_DTE').Value), 1, 4);
   CDSet1.FieldByName('Cal_mm').Value := COPY((CDSet1.FieldByName('A_OCC_WRK_DTE').Value), 6, 2);
   CDSet1.FieldByName('Cal_dd').Value := COPY((CDSet1.FieldByName('A_OCC_WRK_DTE').Value), 9, 2);
end;

procedure TGE3110S0.FormCreate(Sender: TObject);
begin
   stxDept.Text := gsPU;
   BB_Print.Enabled := False;
   BB_Preview.Enabled := False;
   BB_Print_Sub.Enabled := False;
   BB_Preview_Sub.Enabled := False;

   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0, CDS170.Parameters do
   begin
      with CDS170 do
         if not (Active) then
         begin
            ParamByName('I_CODEGUBN').Value := '170';
            Open;
         end;
   end;

   // 계정과목 코드
   DM2.CDSet01.Active := True;
end;

procedure TGE3110S0.rg1Click(Sender: TObject);
begin
   case rg1.ItemIndex of
      0:
         begin
            gbx1.Visible := False;
            rg3.Visible := True;
         end;
      1:
         begin
            gbx1.Visible := True;
            rg3.Visible := False;
         end;
   end;
end;

procedure TGE3110S0.BB_Preview_SubClick(Sender: TObject);
begin                                             // 첨부 자료 출력
   GE3110R2 := TGE3110R2.Create(Application);

   GE3110R2.CDSet1.Active := False;
   with GE3110R2.CDSet1.SQL do
   begin
      Clear;
      ADD(' select A.CNSLT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CNSLT_NO,            ');
      ADD(' A.CNSLT_CLS             A_CNSLT_CLS,                                          ');
      ADD(' A.DEPT_CD               A_DEPT_CD,                                            ');
      ADD(' A.YR                    A_YR,                                                 ');
      ADD(' A.SEQ                   A_SEQ,                                                ');
      ADD(' A.OCC_WRK_DTE           A_OCC_WRK_DTE,                                        ');
      ADD('	A.EXP_NM                A_EXP_NM,                                             ');
      ADD('	A.PURPOSE               A_PURPOSE,                                            ');
      ADD('	A.REM                   A_REM,                                                ');
      ADD('	A.BUY_REQ_CLS           A_BUY_REQ_CLS,                                        ');
      ADD('	A.CONT_WAY_CD           A_CONT_WAY_CD,                                        ');
      ADD('	A.NAT_CLS               A_NAT_CLS,                                            ');
      ADD('	A.TOT_MONY              A_TOT_MONY,                                           ');
      ADD('	A.MTR_CNT               A_MTR_CNT,                                            ');
      ADD('	A.CONT_END_CLS          A_CONT_END_CLS,                                       ');
      ADD('	A.CNSLT_REG_CLS         A_CNSLT_REG_CLS,                                      ');
      ADD('	convert(float, A.CONT_MTR_CNT)          A_CONT_MTR_CNT,                                       ');
      ADD('	A.BUY_REQ_DEPT          A_BUY_REQ_DEPT,                                       ');
      ADD('	A.BUD_MONY_CD           A_BUD_MONY_CD,                                        ');
      ADD(' A.ID                    A_ID,                                                 ');
      ADD(' A.USER_DATE             A_USER_DATE,                                          ');
      ADD(' B.LINE_NO               B_LINE_NO,                                            ');
      ADD(' B.CNSLT_CLS_CD          B_CNSLT_CLS_CD,                                       ');
      ADD(' B.CNSLT_GRP             B_CNSLT_GRP,                                          ');
      ADD(' Substring(B.CNSLT_GRP,1,1) MGT_CLS,                               ');
      ADD('	B.ASSET_CLS             B_ASSET_CLS,                                      ');
      ADD('	B.MTR_CD                B_MTR_CD,                                         ');
      ADD('	B.MTR_SUBCD             B_MTR_SUBCD,                                      ');
      ADD(' B.CASE_UNT              B_CASE_UNT,                                       ');
      ADD(' isnull(B.CONV_QTY, 0) B_CONV_QTY,                                  ');
      ADD('	B.CONSULT_QTY           B_CONSULT_QTY,                                         ');
      ADD('	B.CNSLT_PRC             B_CNSLT_PRC,                                           ');
      ADD('	B.CNSLT_MONY            B_CNSLT_MONY,                                          ');
      ADD('	B.BUY_REQ_NO            B_BUY_REQ_NO,                                          ');
      ADD('	B.CONT_NO               B_CONT_NO,                                             ');
      ADD('	B.ACPTNO                B_ACPTNO,                                              ');
      ADD('	B.BUY_REQ_QTY           B_BUY_REQ_QTY,                                         ');
      ADD('	B.BID_NO                B_BID_NO,                                              ');
      ADD('	B.RE_CNSLT_YN           B_RE_CNSLT_YN,                                         ');
      ADD('	B.LOW_APP_MONY		      B_LOW_APP_MONY,	                         ');
      ADD('	C.MTR_NM_KOR            C_MTR_NM_KOR,                                          ');
      ADD('	C.SZ                    C_SZ,                                                  ');
      ADD('	C.UNT                   C_UNT,                                                 ');
      ADD('	C.ACCT_CD               C_ACCT_CD,                                             ');
      ADD('	D.DEPT_NM               D_DEPT_NM,                                             ');
      ADD(' '' '' StateFlag,                                                 ');
      ADD(' '' '' StateFlag1,                                                ');
      ADD(' convert(float, ''0.0'') CNSLT_SUM_QTY                                              ');
      ADD('   from                                                                         ');
      ADD('	GECNSTCT A, GECNSTDT B, GEMTCDIT C, CCDEPART D                          ');
      ADD('  where                                                                         ');
      ADD('        A.CNSLT_CLS    = B.CNSLT_CLS                                            ');
      ADD('    and A.DEPT_CD      = B.DEPT_CD                                              ');
      ADD('    and A.YR           = B.YR                                                   ');
      ADD('    and A.SEQ          = B.SEQ                                                  ');
      ADD('    and B.ASSET_CLS    = C.ASSET_CLS                                            ');
      ADD('    and B.MTR_CD       = C.MTR_CD                                               ');
      ADD('    and B.MTR_SUBCD    = C.MTR_SUBCD                                            ');
      ADD('    and C.BUY_REQ_YN   = ''Y''                                                    ');
      ADD('    and A.BUY_REQ_DEPT = D.DEPT_CD                                              ');
      ADD('    and A.CNSLT_CLS    = :I_CNSLT_CLS                                     ');
      ADD('    and A.DEPT_CD      = :I_DEPT_CD                                       ');
      ADD('    and A.YR           = :I_YR                                            ');
      ADD('    and A.SEQ          = convert(integer, :I_SEQ)                                            ');
      ADD(' order by B_CNSLT_GRP, C_MTR_NM_KOR												');
   end;

   with GE3110R2.CDSet1.Parameters do
   begin
      ParamByName('I_CNSLT_CLS').Value := stxType.Caption;
      ParamByName('I_DEPT_CD').Value := stxDept.text;
      ParamByName('I_YR').Value := sedYear.Text;
      ParamByName('I_SEQ').Value := edtNum.Text;
      GE3110R2.CDSet1.Active := True;

      //      GE3110R2.CDSet1.IndexFieldNames  := 'B_CNSLT_GRP;C_MTR_NM_KOR';

      if GE3110R2.CDSet1.RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         GE3110R2.Free;
         exit;
      end;
   end;

   // QR로 바꿈 아니면 1장 만 나옴.
   if TBitBtn(Sender).Name = 'BB_Preview_Sub' then
      GE3110R2.QR_1.Preview
   else
      GE3110R2.QR_1.Print;

   GE3110R2.Free;
end;

procedure TGE3110S0.FormDestroy(Sender: TObject);
begin
   GE3110S0 := nil;
end;

end.

