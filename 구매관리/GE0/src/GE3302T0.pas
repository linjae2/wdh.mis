{==============================================================================
   화일이름 : GE3302T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 외자관리 전도금 지출 결의서 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3302T0;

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
   ExtCtrls,
   Grids,
   DBGrids,
   ComCtrls,
   Spin,
   StdCtrls,
   Buttons,
   Db,
   Mask,
   DBCtrls,
   quickrpt,
   DBSumLst,
   NumEdit,
   variants,
   ADODB;

type
   TGE3302S0 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label2: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      ED04: TEdit;
      ST01: TStaticText;
      SE03: TSpinEdit;
      Label12: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      DTE1: TDateTimePicker;
      dbgd: TDBGrid;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      bbtExit: TBitBtn;
      bbtDelete: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      DS1: TDataSource;
      bbtFind: TBitBtn;
      DS2: TDataSource;
      bbtSave: TBitBtn;
      SE3: TSpinEdit;
      ED6: TEdit;
      ED7: TEdit;
      ED8: TEdit;
      ST5: TStaticText;
      ST10: TStaticText;
      ED4: TEdit;
      ST1: TStaticText;
      bbtSlip_Find: TBitBtn;
      bbtCont_Find: TBitBtn;
      bbtFind1: TBitBtn;
      DBNavigator1: TDBNavigator;
      Label10: TLabel;
      Label15: TLabel;
      stVenNm: TStaticText;
      Label4: TLabel;
      ED12: TEdit;
      Label9: TLabel;
      NumEd1: TNumEdit;
      Label16: TLabel;
      combx_SlpbMonyCd: TComboBox;
      bbtNew: TBitBtn;
      stxTot: TStaticText;
      ST02: TEdit;
      ST2: TEdit;
      st_nosave: TStaticText;
      Label18: TLabel;
      st_slpno: TStaticText;
      st_slpregdte: TStaticText;
      DBSumList2: TDBSumList;
      DBSumList1: TDBSumList;
      CDSet1: TADOQuery;
      CDSet1CONT_NO: TStringField;
      CDSet1REQ_DEPT_CD: TStringField;
      CDSet1CNSLT_NO: TStringField;
      CDSet1CONT_DTE: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1VENDOR_NM: TStringField;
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
      CDSet1PRESI: TStringField;
      CDSet1ADDR: TStringField;
      CDSet1PHONE1: TStringField;
      CDSet1MAKER_NM: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet2: TADOQuery;
      CDSet2A_SLP_CLS: TStringField;
      CDSet2A_DEPT_CD: TStringField;
      CDSet2A_YR: TStringField;
      CDSet2A_CONT_NO: TStringField;
      CDSet2A_BMONY_SLPNO: TStringField;
      CDSet2A_BMONY_SLI_DTE: TStringField;
      CDSet2A_MAK_DTE: TStringField;
      CDSet2A_OG_MONY: TFloatField;
      CDSet2A_AMOUNT: TFloatField;
      CDSet2A_EXP_NM: TStringField;
      CDSet2A_CTNT: TStringField;
      CDSet2A_ACCT_CD: TStringField;
      CDSet2A_US_VEN_CD: TStringField;
      CDSet2A_US_VEN_EXP: TStringField;
      CDSet2A_US_VEN_NM: TStringField;
      CDSet2A_LC_DTE: TStringField;
      CDSet2A_LC_NO: TStringField;
      CDSet2A_BL_NO: TStringField;
      CDSet2A_SLP_CLS_CD: TStringField;
      CDSet2A_PUTIN_DTE: TStringField;
      CDSet2A_DELAY_DAYS: TIntegerField;
      CDSet2A_DELAY_MONY: TFloatField;
      CDSet2A_SLP_SEQ_NO: TIntegerField;
      CDSet2A_USER_DATE: TStringField;
      CDSet2A_ID: TStringField;
      CDSet2B_REM_CD: TStringField;
      CDSet2B_OG_MONY: TFloatField;
      CDSet2LuRem_nm: TStringField;
      CDSet2A_SEQ: TIntegerField;
      CDSet2B_REM: TStringField;
      CDSet2A_SLP_BMONY_CD: TStringField;
      CDSet2SLP_REGDTE: TStringField;
      CDSet2SLPNO: TStringField;
      CDSet2D_SLP_ACT_CD: TStringField;
      CDSet3: TADOQuery;
      CDSet3A_SLP_CLS: TStringField;
      CDSet3A_DEPT_CD: TStringField;
      CDSet3A_YR: TStringField;
      CDSet3A_SEQ: TIntegerField;
      CDSet3A_CONT_NO: TStringField;
      CDSet3A_BMONY_SLPNO: TStringField;
      CDSet3A_BMONY_SLI_DTE: TStringField;
      CDSet3A_MAK_DTE: TStringField;
      CDSet3A_OG_MONY: TFloatField;
      CDSet3A_AMOUNT: TFloatField;
      CDSet3A_EXP_NM: TStringField;
      CDSet3A_CTNT: TStringField;
      CDSet3A_ACCT_CD: TStringField;
      CDSet3A_US_VEN_CD: TStringField;
      CDSet3A_US_VEN_NM: TStringField;
      CDSet3A_US_VEN_EXP: TStringField;
      CDSet3A_LC_DTE: TStringField;
      CDSet3A_LC_NO: TStringField;
      CDSet3A_BL_NO: TStringField;
      CDSet3A_SLP_CLS_CD: TStringField;
      CDSet3A_PUTIN_DTE: TStringField;
      CDSet3A_DELAY_DAYS: TIntegerField;
      CDSet3A_DELAY_MONY: TFloatField;
      CDSet3A_SLP_SEQ_NO: TIntegerField;
      CDSet3A_USER_DATE: TStringField;
      CDSet3A_ID: TStringField;
      CDSet3B_REM_CD: TStringField;
      CDSet3B_OG_MONY: TFloatField;
      CDSet3LuRem_nm: TStringField;
      CDSet3B_REM: TStringField;
      CDSet3C_VENDOR_NM: TStringField;
      CDSet3A_SLP_BMONY_CD: TStringField;
      CDSet3Stateflag: TStringField;
      CDSet3SLP_REGDTE: TStringField;
      CDSet3SLPNO: TStringField;
      CDSet3D_SLP_ACT_CD: TStringField;
      CDSet4: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      IntegerField1: TIntegerField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      StringField7: TStringField;
      FloatField1: TFloatField;
      FloatField2: TFloatField;
      StringField8: TStringField;
      StringField9: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      StringField12: TStringField;
      StringField13: TStringField;
      StringField14: TStringField;
      StringField15: TStringField;
      StringField16: TStringField;
      StringField17: TStringField;
      StringField18: TStringField;
      IntegerField2: TIntegerField;
      FloatField3: TFloatField;
      IntegerField3: TIntegerField;
      StringField19: TStringField;
      StringField20: TStringField;
      StringField21: TStringField;
      FloatField4: TFloatField;
      StringField22: TStringField;
      StringField23: TStringField;
      StringField24: TStringField;
      StringField25: TStringField;
      StringField26: TStringField;
      StringField27: TStringField;
      StringField28: TStringField;
      StringField29: TStringField;
      procedure bbtExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtPreviewClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbtFindClick(Sender: TObject);
      procedure bbtDeleteClick(Sender: TObject);
      procedure DTE1KeyPress(Sender: TObject; var Key: Char);
      procedure DBE6KeyPress(Sender: TObject; var Key: Char);
      procedure DBE7KeyPress(Sender: TObject; var Key: Char);
      procedure DBE8KeyPress(Sender: TObject; var Key: Char);
      procedure DBE11KeyPress(Sender: TObject; var Key: Char);
      procedure bbtNewClick(Sender: TObject);
      procedure SE03KeyPress(Sender: TObject; var Key: Char);
      procedure ED04KeyPress(Sender: TObject; var Key: Char);
      procedure ED04Change(Sender: TObject);
      procedure bbtSaveClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtSlip_FindClick(Sender: TObject);
      procedure bbtCont_FindClick(Sender: TObject);
      procedure bbtFind1Click(Sender: TObject);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure DBSumList2SumListChanged(Sender: TObject);
      procedure ED11Click(Sender: TObject);
      procedure DTE1Change(Sender: TObject);
      procedure CDSet2LuRem_nmChange(Sender: TField);
      procedure CDSet3LuRem_nmChange(Sender: TField);
      procedure dbgdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet3AfterInsert(DataSet: TDataSet);
      procedure CDSet3BeforeDelete(DataSet: TDataSet);
      procedure CDSet3AfterEdit(DataSet: TDataSet);
   private
      procedure Data_set_change(DataSet: TDataSet);
      procedure Clear_rtn;

      { Private declarations }
   public
      dSLP_CLS, dDEPT_CD, dYR, dSEQ, dVA_REM_CD: string;
      { Public declarations }
   end;

var

   GE3302S0: TGE3302S0;

implementation
uses GE3309B0,
   DBT0,
   ge0_p_80_c,
   GE3309B1,
   GeFunc,
   DBT1,
   GegValue,
   GEwait, Main;
{$R *.DFM}

procedure TGE3302S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3302S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
   begin
      CDS169.Close;
      CDS117.Close;
   end;

   action := cafree;
   GE3302S0 := nil;
end;

procedure TGE3302S0.Data_set_change(DataSet: TDataSet);
var
   Fcklm: string;
begin

   GE3309R0.QuickRep1.DataSet := DataSet;
   GE3309R0.QRDBT1.DataSet := DataSet;
   GE3309R0.QRDBT2.DataSet := DataSet;
   GE3309R0.QRDBT3.DataSet := DataSet;
   GE3309R0.QRDBT4.DataSet := DataSet;
   GE3309R0.QRDBT5.DataSet := DataSet;
   GE3309R0.QRDBT6.DataSet := DataSet;
   GE3309R0.QRDBT7.DataSet := DataSet;
   // GE3309R0.QRDBT8.DataSet     := DataSet;
   // GE3309R0.QRDBT9.DataSet     := DataSet;
   GE3309R0.QRDBT10.DataSet := DataSet;
   GE3309R0.QRDBT11.DataSet := DataSet;

   GE3309R1.QuickRep1.DataSet := DataSet;
   GE3309R1.QRDBT1.DataSet := DataSet;
   GE3309R1.QRDBT2.DataSet := DataSet;
   GE3309R1.QRDBT3.DataSet := DataSet;
   GE3309R1.QRDBT4.DataSet := DataSet;
   GE3309R1.QRDBT5.DataSet := DataSet;
   GE3309R1.QRDBT6.DataSet := DataSet;
   GE3309R1.QRDBT7.DataSet := DataSet;
   GE3309R1.QRDBT8.DataSet := DataSet;
   GE3309R1.QRDBT9.DataSet := DataSet;
   GE3309R1.QRDBT10.DataSet := DataSet;
   GE3309R1.QRDBT11.DataSet := DataSet;
   GE3309R1.QRDBT12.DataSet := DataSet;
   GE3309R1.QRDBT13.DataSet := DataSet;
   GE3309R1.QRDBT14.DataSet := DataSet;

   Fcklm := fnCoKorLan_Mony(DataSet.FieldByName('A_OG_MONY').AsCurrency);

   GE3309R0.QRL_Mony.Caption := Fcklm
      + '( '
      + Format('%m', [DataSet.FieldByName('A_OG_MONY').AsCurrency])
   + ' )';
end;

procedure TGE3302S0.bbtPreviewClick(Sender: TObject);

begin
   GE3309R0 := TGE3309R0.Create(Application);
   GE3309R1 := TGE3309R1.Create(Application);

   // 작업에 따라 Dataset변경.
   if bbtNew.Visible = True then
      Data_set_change(GE3302S0.CDSet2)
   else
      Data_set_change(GE3302S0.CDSet3);

   //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
   GMAIN.QRCompositeReport1.Reports.Clear;   
   GMAIN.QRCompositeReport1.Reports.Add(GE3309R0.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3309R1.QuickRep1);
   if (TBitBtn(Sender).Name = 'bbtPreview') then
      GMAIN.QRCompositeReport1.Preview
   else
      GMAIN.QRCompositeReport1.Print;

   GE3309R0.Free;
   GE3309R1.Free;
end;

procedure TGE3302S0.FormShow(Sender: TObject);
begin
   DTE1.Date := date;
end;

procedure TGE3302S0.bbtFindClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;
      // 계약번호을 읽어온다.
      CDSet1.Active := False;
      with CDSet1.SQL do
      begin
         Clear;
         Text := gec_sel_GECDCMNT_03;             //Query 문설정...ge0_p_80_c에 선언되어있음2004-07-19
         CDSet1.Parameters.ParamByName('I_CONT_SEND_CD').Value := ST01.Caption;
         CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := ST02.Text;
         CDSet1.Parameters.ParamByName('I_YR').Value := SE03.Text;
         CDSet1.Parameters.ParamByName('I_SEQ').Value := ED04.Text;
      end;
      CDSet1.Active := True;

      if CDSet1.RecordCount = 0 then
      begin
         ShowMessage('계약번호가 없습니다, 확인 후 다시하세요!!');
         ED04.SetFocus;
         bbtNEW.Enabled := false;
         HideWait();
         Exit;
      end;

      // 지출결의를 조회한다.
      DS2.DataSet := CDSet2;
      CDSet2.Active := False;
      with CDSet2.SQL do
      begin
         Clear;
         Text := geo_sel_GEOGDCMT_02;             //Query 문설정...ge0_p_80_c에 선언되어있음2004-07-19
      end;
      CDSet2.Parameters.ParamByName('I_CONT_NO').Value := ST01.Caption
         + ConCatDept(ST02.Text)
         + SE03.Text
         + ED04.Text;
      CDSet2.Parameters.ParamByName('I_SLP_CLS_CD').Value := '2'; //2004-07-19
      CDSet2.Active := True;

      // 지출결의 내용이 없을 경우 입력하기 위한 작업.(총금액, 건명, 계정코드, 계약처코드)
      if CDSet2.RecordCount = 0 then
      begin
         CDSet2.Insert;
         //      ST5.Caption     := Format('%m', [CDSet1.FieldByName('A_CONT_MONY').AsCurrency]);
         ED6.Text := CDSet1.FieldByName('EXP_NM').AsString;
         ED7.Text := '별첨';
         ED8.Text := CDSet1.FieldByName('ACCT_CD').AsString;
         ST10.Caption := CDSet1.FieldByName('VENDOR_CD').AsString;
         stVenNm.Caption := CDSet1.FieldByName('VENDOR_NM').AsString;

         //2004-07-19 회계전표번호 추가
         //-----------------------------------------------
         st_slpregdte.Caption := '';
         st_slpno.Caption := '';
         st_nosave.Caption := '전표번호생성해야함 신규';
         DBNavigator1.Enabled := True;
         //-----------------------------------------------

         //전표 내용이 없을 때 생성 버튼을 변경.
         //2004-07-19
         bbtNew.Visible := True;
         bbtDelete.Visible := False;
         bbtSave.Visible := False;
         // 작업일자로 추가를 위해 이동한다.
         DTE1.SetFocus;
      end
      else
      begin

         //----------------------------------------------------------

//      ST5.Caption   := CDSet2.FieldByName('A_OG_MONY').AsString;
         ED6.Text := CDSet2.FieldByName('A_EXP_NM').AsString;
         ED7.Text := CDSet2.FieldByName('A_CTNT').AsString;
         ED8.Text := CDSet2.FieldByName('A_ACCT_CD').AsString;
         ST10.Caption := CDSet2.FieldByName('A_US_VEN_CD').AsString;
         //      ED11.Text     := CDSet2.FieldByName('A_US_VEN_EXP').AsString;
         ED12.Text := CDSet2.FieldByName('A_US_VEN_NM').AsString;

         //2004-07-19 회계전표번호 추가
         //------------------------------------------------------------------
         st_slpregdte.Caption := CDSet2.FieldByName('SLP_REGDTE').AsString;
         if CDSet2.FieldByName('SLP_REGDTE').AsString > '' then
            st_slpno.Caption := Copy(CDSet2.FieldByName('SLPNO').AsString, 1, 8) + '-'
               + Copy(CDSet2.FieldByName('SLPNO').AsString, 9, 1) + '-'
               + Copy(CDSet2.FieldByName('SLPNO').AsString, 10, 3);
         //------------------------------------------------------------------

         if CDSet2.FieldByName('D_SLP_ACT_CD').AsString >= '3' then
         begin
            st_nosave.Caption := '지출처리가 완료되어 수정할 수없습니다.';
         end
         else
         begin
            st_nosave.Caption := '지출처리미완료';
            DBNavigator1.Enabled := True;
            //2004-07-19
            bbtNew.Visible := True;
            bbtDelete.Visible := False;
            bbtSave.Visible := False;
         end;

      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGE3302S0.bbtDeleteClick(Sender: TObject);
var
   rv, i: integer;
   ImsiOgmony: Double;

   ROW_CNT: string;
   US: string;
   SLP_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant;
   Stateflag: Variant;
   SLP_REGDTE: string;
   FIS_DTE: string;
   SLP_CD: string;
   SEQNO: string;
begin
   try
      Screen.Cursor := crHourGlass;
      if MessageDlg('전표를 삭제하시겠습니까?', mtConfirmation,
         [mbYes, mbNo], 0) = mrYes then
      begin
         if CDSet3.State in [dsInsert, dsEdit] then
            CDSet3.Post;
         US := 'D';
         SLP_CLS := ST1.Caption;
         DEPT_CD := ST2.Text;
         YR := SE3.Text;
         SEQ := ED4.Text;

         with CDSet3 do
         begin
            //계약번호을 지출결의에 SET.
            CONT_NO := FieldByName('A_CONT_NO').AsString;
            BMONY_SLPNO := FieldByName('A_BMONY_SLPNO').AsString;
            BMONY_SLI_DTE := FieldByName('A_BMONY_SLI_DTE').AsString;
            MAK_DTE := DateToStr(DTE1.DATE);      //작성일자을 SET.

            AMOUNT := FieldByName('A_AMOUNT').AsString;
            EXP_NM := ED6.Text;                   //건명을 SET.
            CTNT := ED7.Text;                     //내역을 SET.
            ACCT_CD := ED8.Text;                  //계정코드SET.
            US_VEN_CD := ST10.Caption;            //계약처코드를 SET.
            US_VEN_EXP := '';                     //ED11.Text;                               //상대처내용을 SET.
            US_VEN_NM := ED12.Text;               //상대처이름을 SET.
            LC_DTE := FieldByName('A_LC_DTE').AsString;
            LC_NO := FieldByName('A_LC_NO').AsString;
            BL_NO := FieldByName('A_BL_NO').AsString;
            SLP_CLS_CD := '2';
            PUTIN_DTE := FieldByName('A_PUTIN_DTE').AsString;
            DELAY_DAYS := FieldByName('A_DELAY_DAYS').AsString;
            DELAY_MONY := FieldByName('A_DELAY_MONY').AsString;
            SLP_SEQ_NO := Trim(NumEd1.Text);
            SLP_BMONY_CD := IntToStr(combx_SlpbMonyCd.Items.indexof(combx_SlpbMonyCd.Text) + 1);

            ID := s_UserId;
            USER_DATE := DateToStr(DTE1.DATE);

            SLP_REGDTE := st_slpregdte.Caption;
            FIS_DTE := Copy(st_slpno.Caption, 1, 8);
            SLP_CD := Copy(st_slpno.Caption, 10, 1);
            SEQNO := Copy(st_slpno.Caption, 12, 3);

            //지출결의 명세의 내용을 옮길 배열 정의.
            VA_REM_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            VA_OG_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            Stateflag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

            ImsiOgmony := 0.0;

            VA_REM_CD[0] := FieldByName('B_REM_CD').AsString;
            VA_OG_MONY[0] := FieldByName('B_OG_MONY').AsString;
            REM[0] := FieldByName('B_REM').AsString;
            Stateflag[0] := 'D';

            ImsiOgmony := ImsiOgmony
               + FieldByName('B_OG_MONY').AsFloat;

            ROW_CNT := '0';
            OG_MONY := FloatToStr(ImsiOgmony);

            rv := ge0_p_GEOGDCMT(ROW_CNT,
               US,
               SLP_CLS,
               DEPT_CD,
               YR,
               SEQ,
               CONT_NO,
               BMONY_SLPNO,
               BMONY_SLI_DTE,
               MAK_DTE,
               OG_MONY,
               AMOUNT,
               EXP_NM,
               CTNT,
               ACCT_CD,
               US_VEN_CD,
               US_VEN_EXP,
               US_VEN_NM,
               LC_DTE,
               LC_NO,
               BL_NO,
               SLP_CLS_CD,
               PUTIN_DTE,
               DELAY_DAYS,
               DELAY_MONY,
               SLP_SEQ_NO,
               SLP_BMONY_CD,
               ID,
               USER_DATE,
               SLP_REGDTE,
               FIS_DTE,
               SLP_CD,
               SEQNO,
               VA_REM_CD,
               VA_OG_MONY,
               REM,
               Stateflag);

            if rv <= 0 then
            begin
               ShowMessage('회계전표 전체삭제 작업에 오류가 발생했습니다.' + IntToStr(rv));
               Exit;
            end;
            showmessage('지출전표 삭제 작업 완료');
            // 화면내용을 CLEAR한다.
            Clear_rtn;

            // Cdset을 전표번호 조회로 이동하면서 DBGride를 clear한다.
            //DS2.DataSet  := CDSet2;
         end;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGE3302S0.DTE1KeyPress(Sender: TObject; var Key: Char);
begin
   // if KEY = #13 then
   //    ED6.SetFocus;
end;

procedure TGE3302S0.DBE6KeyPress(Sender: TObject; var Key: Char);
begin
   // if KEY = #13 then
   //    ED7.SetFocus;
end;

procedure TGE3302S0.DBE7KeyPress(Sender: TObject; var Key: Char);
begin
   // if KEY = #13 then
   //    DBLCB8.SetFocus;

end;

procedure TGE3302S0.DBE8KeyPress(Sender: TObject; var Key: Char);
begin
   // if KEY = #13 then
   //    DBE11.SetFocus;
end;

procedure TGE3302S0.DBE11KeyPress(Sender: TObject; var Key: Char);
begin
   // if KEY = #13 then
   //    DBGrid1.SetFocus;

end;

procedure TGE3302S0.bbtNewClick(Sender: TObject);
var
   rv, i: integer;
   sOgmony: Single;
   ROW_CNT: string;
   US: string;
   SLP_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant;
   Stateflag: Variant;
   SLP_REGDTE: string;
   FIS_DTE: string;
   SLP_CD: string;
   SEQNO: string;
begin
   try
      Screen.Cursor := crHourglass;
      if CDSet3.State in [dsInsert, dsEdit] then
         CDSet3.Post;
      // DBgrid에 메시지를  key가 down된 석으로 보내라.
      SendMessage(dbgd.Handle, WM_KEYDOWN, VK_UP, 0);
      // 계약내용을 이용한 지출결의 전표의 생성.

      //지출결의 명세의 카운트.
      ROW_CNT := IntToStr(CDSet2.RecordCount);
      //전표번호에서 지출결의 LAST_SEQ을 가져온다.

      //지출결의 공통 및 명세 SET. 구매과 set.
      US := 'I';
      SLP_CLS := ST1.Caption;
      DEPT_CD := ST2.Text;
      YR := SE3.Text;
      SEQ := ED4.Text;

      //계약번호을 지출결의에 SET.
      CONT_NO := ST01.Caption
         + ConCatDept(ST02.Text)
         + SE03.Text
         + ED04.Text;

      BMONY_SLPNO := '';
      BMONY_SLI_DTE := '';

      MAK_DTE := DateToStr(DTE1.DATE);            //작성일자을 SET.

      OG_MONY := ST5.Caption;
      AMOUNT := '0';
      EXP_NM := ED6.Text;                         //건명을 SET.
      CTNT := ED7.Text;                           //내역을 SET.
      ACCT_CD := ED8.Text;                        //계정코드를 SET.
      US_VEN_CD := ST10.Caption;                  //계약처코드를 SET.
      US_VEN_EXP := '';                           //ED11.Text;         //상대처내용을 SET.
      US_VEN_NM := ED12.Text;                     //상대처이름을 SET.
      LC_DTE := '';
      LC_NO := '';
      BL_NO := '';
      SLP_CLS_CD := '2';
      PUTIN_DTE := '';
      DELAY_DAYS := '0';
      DELAY_MONY := '0';
      SLP_SEQ_NO := trim(NumEd1.Text);
      SLP_BMONY_CD := IntToStr(combx_SlpbMonyCd.Items.indexof(combx_SlpbMonyCd.Text) + 1);
      ID := s_UserId;
      USER_DATE := DateToStr(DTE1.DATE);

      SLP_REGDTE := st_slpregdte.Caption;
      FIS_DTE := Copy(st_slpno.Caption, 1, 8);
      SLP_CD := Copy(st_slpno.Caption, 10, 1);
      SEQNO := Copy(st_slpno.Caption, 12, 3);

      //지출결의 명세의 내용을 옮길 배열 정의.
      VA_REM_CD := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);
      VA_OG_MONY := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);
      REM := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);
      Stateflag := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

      // 적요 유무를 점검한다.
      if not (CDSet2.FieldByName('B_OG_MONY').AsFloat > 0) then
      begin
         ShowMessage('적요 란을 확인후 다시하세요!!');
         Exit;
      end;

      // 계약번호에 의한 지출번호 작성 시만 사용한다.

      CDSet2.First;
      for i := 0 to CDSet2.RecordCount - 1 do
      begin
         VA_REM_CD[i] := CDSet2.FieldByName('B_REM_CD').AsString;
         VA_OG_MONY[i] := CDSet2.FieldByName('B_OG_MONY').AsString;
         REM[i] := CDSet2.FieldByName('B_REM').AsString;
         Stateflag[i] := 'I';
         CDSet2.Next;
      end;

      rv := ge0_p_GEOGDCMT(ROW_CNT,
         US,
         SLP_CLS,
         DEPT_CD,
         YR,
         SEQ,
         CONT_NO,
         BMONY_SLPNO,
         BMONY_SLI_DTE,
         MAK_DTE,
         OG_MONY,
         AMOUNT,
         EXP_NM,
         CTNT,
         ACCT_CD,
         US_VEN_CD,
         US_VEN_EXP,
         US_VEN_NM,
         LC_DTE,
         LC_NO,
         BL_NO,
         SLP_CLS_CD,
         PUTIN_DTE,
         DELAY_DAYS,
         DELAY_MONY,
         SLP_SEQ_NO,
         SLP_BMONY_CD,
         ID,
         USER_DATE,
         SLP_REGDTE,
         FIS_DTE,
         SLP_CD,
         SEQNO,
         VA_REM_CD,
         VA_OG_MONY,
         REM,
         Stateflag);
      if rv <= 0 then
      begin
         showmessage('회계전표 추가 작업에 오류가 발생했습니다.' + IntToStr(rv));
         Exit;
      end;
      showmessage('(구매)전도금지출결의서 추가 작업 완료, 번호를 확인 하세요!!');
      ED4.Text := IntToStr(rv);                   // 새로운 seq부여
      //출력을 위한 자료 copy.
      SendMessage(dbgd.Handle, WM_KEYDOWN, VK_UP, 0);
      bbtFind1Click(Sender);
      ED4.Text := IntToStr(rv);                   // 새로운 seq부여
      bbtSlip_FindClick(Sender);

      bbtPreview.Visible := True;
      bbtPrint.Visible := True;
      //gbx1.Visible       := True; // 결재란(감사)

      bbtNew.Visible := False;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGE3302S0.SE03KeyPress(Sender: TObject; var Key: Char);
begin
   // if KEY = #13 then
   //    ED1.SetFocus;
end;

procedure TGE3302S0.ED04KeyPress(Sender: TObject; var Key: Char);
begin
   // if (ED1.Text <> '') and (KEY = #13) then
   //    BBFind.SetFocus;

end;

procedure TGE3302S0.ED04Change(Sender: TObject);
begin
   // if ED1.Text = '' then
   //    ED1.SetFocus;
end;

procedure TGE3302S0.bbtSaveClick(Sender: TObject);
var
   rv, i: integer;
   ImsiOgmony: Double;

   ROW_CNT: string;
   US: string;
   SLP_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant;
   Stateflag: Variant;
   SLP_REGDTE: string;
   FIS_DTE: string;
   SLP_CD: string;
   SEQNO: string;
begin
   try
      Screen.Cursor := crHourglass;
      //전표번호를 옮겨준다.
      if CDSet3.State in [dsInsert, dsEdit] then
         CDSet3.Post;
      US := 'U';
      SLP_CLS := ST1.Caption;
      DEPT_CD := ST2.Text;
      YR := SE3.Text;
      SEQ := ED4.Text;

      with CDSet3 do
      begin
         //계약번호을 지출결의에 SET.
         CONT_NO := FieldByName('A_CONT_NO').AsString;
         BMONY_SLPNO := FieldByName('A_BMONY_SLPNO').AsString;
         BMONY_SLI_DTE := FieldByName('A_BMONY_SLI_DTE').AsString;
         MAK_DTE := DateToStr(DTE1.DATE);         //작성일자을 SET.

         AMOUNT := FieldByName('A_AMOUNT').AsString;
         EXP_NM := ED6.Text;                      //건명을 SET.
         CTNT := ED7.Text;                        //내역을 SET.
         ACCT_CD := ED8.Text;                     //계정코드SET.
         US_VEN_CD := ST10.Caption;               //계약처코드를 SET.
         US_VEN_EXP := '';                        //ED11.Text;                               //상대처내용을 SET.
         US_VEN_NM := ED12.Text;                  //상대처이름을 SET.
         LC_DTE := FieldByName('A_LC_DTE').AsString;
         LC_NO := FieldByName('A_LC_NO').AsString;
         BL_NO := FieldByName('A_BL_NO').AsString;
         SLP_CLS_CD := '2';
         PUTIN_DTE := FieldByName('A_PUTIN_DTE').AsString;
         DELAY_DAYS := FieldByName('A_DELAY_DAYS').AsString;
         DELAY_MONY := FieldByName('A_DELAY_MONY').AsString;
         SLP_SEQ_NO := Trim(NumEd1.Text);
         SLP_BMONY_CD := IntToStr(combx_SlpbMonyCd.Items.indexof(combx_SlpbMonyCd.Text) + 1);

         ID := s_UserId;
         USER_DATE := DateToStr(DTE1.DATE);

         SLP_REGDTE := st_slpregdte.Caption;
         FIS_DTE := Copy(st_slpno.Caption, 1, 8);
         SLP_CD := Copy(st_slpno.Caption, 10, 1);
         SEQNO := Copy(st_slpno.Caption, 12, 3);

         //지출결의 명세의 내용을 옮길 배열 정의.
         VA_REM_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         VA_OG_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         Stateflag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         ImsiOgmony := 0.0;
         First;

         for i := 0 to RecordCount - 1 do
         begin
            VA_REM_CD[i] := FieldByName('B_REM_CD').AsString;
            VA_OG_MONY[i] := FieldByName('B_OG_MONY').AsString;
            REM[i] := FieldByName('B_REM').AsString;
            Stateflag[i] := FieldByName('Stateflag').AsString;
            ImsiOgmony := ImsiOgmony
               + FieldByName('B_OG_MONY').AsFloat;
            Next;
         end;

         ROW_CNT := IntToStr(RecordCount);
         OG_MONY := FloatToStr(ImsiOgmony);

         rv := ge0_p_GEOGDCMT(ROW_CNT,
            US,
            SLP_CLS,
            DEPT_CD,
            YR,
            SEQ,
            CONT_NO,
            BMONY_SLPNO,
            BMONY_SLI_DTE,
            MAK_DTE,
            OG_MONY,
            AMOUNT,
            EXP_NM,
            CTNT,
            ACCT_CD,
            US_VEN_CD,
            US_VEN_EXP,
            US_VEN_NM,
            LC_DTE,
            LC_NO,
            BL_NO,
            SLP_CLS_CD,
            PUTIN_DTE,
            DELAY_DAYS,
            DELAY_MONY,
            SLP_SEQ_NO,
            SLP_BMONY_CD,
            ID,
            USER_DATE,
            SLP_REGDTE,
            FIS_DTE,
            SLP_CD,
            SEQNO,
            VA_REM_CD,
            VA_OG_MONY,
            REM,
            Stateflag);

         if rv <= 0 then
         begin
            showmessage('회계전표 수정 작업에 오류가 발생했습니다.' + IntToStr(rv));
            exit;
         end;
         showmessage('구매저장 작업 완료');
         bbtFind1Click(Sender);
         ED4.Text := SEQ;
         bbtSlip_FindClick(Sender);
         FlagClear(CDSet3, 'StateFlag');
      end;                                        // with cdset3 end
   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGE3302S0.FormCreate(Sender: TObject);
begin
   ST02.Text := gsPU;
   ST2.Text := gsPU;
   SE3.Value := StrToInt(FormatDateTime('YYYY', Date));
   SE03.Value := StrToInt(FormatDateTime('YYYY', Date));

   // 계약사항 버튼
   bbtCont_Find.Visible := True;                  //파란 색
   bbtFind.Visible := False;

   // 전표번호 버튼
   bbtFind1.Visible := True;                      //파란 색
   bbtSlip_Find.Visible := False;

   //하단의 버튼을 set한다.
   bbtNew.Visible := False;
   bbtDelete.Visible := False;
   bbtSave.Visible := False;
   bbtPrint.Visible := False;
   bbtPreview.Visible := False;

   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0 do
   begin
      with CDS169 do
      begin
         Active := False;
         CDS169.Parameters.ParamByName('I_CODEGUBN').Value := '169';
         Active := True;

         //            IndexFieldNames := 'CCD';
      end;
   end;

   // 자금종류을 가져오는 rtn
   with DM0, CDS117.Parameters do
   begin
      with CDS117 do
         if not (Active) then
         begin
            ParamByName('I_CODEGUBN').Value := '117';
            Open;

            First;
            while not EOF do
            begin
               combx_SlpbMonyCd.Items.Add(FieldbyName('CODNAME').AsString);

               Next;
            end;
            combx_SlpbMonyCd.Text := combx_SlpbMonyCd.Items[0];
         end;
   end;
end;

procedure TGE3302S0.bbtSlip_FindClick(Sender: TObject);
begin
   // EDIT에 관련된 버튼 만을 남긴다.
   bbtNew.Visible := False;
   bbtDelete.Visible := True;
   bbtSave.Visible := True;

   // 수정, 삭제 시 전표번호를 이용해서 자료를 가져올 때.
   // 지출결의 공통과 명세을 함께 가져온다.
   DS2.DataSet := CDSet3;
   CDSet3.Active := False;
   with CDSet3.SQL do
   begin
      Clear;
      Text := geo_sel_GEOGDCMT_03;                //Query 문설정...ge0_p_80_c에 선언되어있음2004-07-19
      CDSet3.Parameters.ParamByName('I_SLP_CLS').Value := ST1.Caption;
      CDSet3.Parameters.ParamByName('I_DEPT_CD').Value := ST2.Text;
      CDSet3.Parameters.ParamByName('I_YR').Value := SE3.Text;
      CDSet3.Parameters.ParamByName('I_SEQ').Value := ED4.Text;
      CDSet3.Parameters.ParamByName('I_SLP_CLS_CD').Value := '2'; // 전도금지출결의서
   end;
   CDSet3.Active := True;

   if CDSet3.RecordCount = 0 then
   begin
      showmessage('전표 자료가 없습니다.');
      // 화면내용을 CLEAR한다.
      Clear_rtn;

      // Cdset을 전표번호 조회로 이동하면서 DBGride를 clear한다.
//        DS2.DataSet  := CDSet2;
      Exit;
   end
   else
   begin
      //      ST5.Caption        := Format('%m', [CDSet3.FieldByName('A_OG_MONY').AsCurrency]); // 총 금액
      NumEd1.Text := CDSet3.FieldByName('A_SLP_SEQ_NO').AsString;
      ED6.Text := CDSet3.FieldByName('A_EXP_NM').AsString; // 건명
      ED7.Text := CDSet3.FieldByName('A_CTNT').AsString; // 내역
      ED8.Text := CDSet3.FieldByName('A_ACCT_CD').AsString; // 계정과목
      ST10.Caption := CDSet3.FieldByName('A_US_VEN_CD').AsString; // 계약처코드
      stVenNm.Caption := CDSet3.FieldByName('C_VENDOR_NM').AsString; // 계약처코드
      //      ED11.Text          := CDSet3.FieldByName('A_US_VEN_EXP').AsString;   // 계약처 내용
      ED12.Text := CDSet3.FieldByName('A_US_VEN_NM').AsString; // 계약처 내용

      //--------------------------------------------------------------------
      st_slpregdte.Caption := CDSet3.FieldByName('SLP_REGDTE').AsString;
      if CDSet3.FieldByName('SLP_REGDTE').AsString > '' then
         st_slpno.Caption := Copy(CDSet3.FieldByName('SLPNO').AsString, 1, 8) + '-'
            + Copy(CDSet3.FieldByName('SLPNO').AsString, 9, 1) + '-'
            + Copy(CDSet3.FieldByName('SLPNO').AsString, 10, 3);
      DBNavigator1.Enabled := True;
      if CDSet3.FieldByName('D_SLP_ACT_CD').AsString >= '3' then
      begin
         st_nosave.Caption := '지출처리가 완료되어 수정할 수없습니다.';
         DBNavigator1.Enabled := False;
      end
      else
         st_nosave.Caption := '지출처리미완료';
      //구매계약번호 표시
      ST01.Caption := Copy(CDSet3.FieldByName('A_CONT_NO').AsString, 1, 1);
      ST02.Text := DeleteBar(Copy(CDSet3.FieldByName('A_CONT_NO').AsString, 2, 5));
      SE03.Text := Copy(CDSet3.FieldByName('A_CONT_NO').AsString, 7, 4);
      ED04.Text := Copy(CDSet3.FieldByName('A_CONT_NO').AsString, 11, 5);

      //--------------------------------------------------------------------

      DS2.DataSet := CDSet3;

      //2004-07-19
      bbtNew.Visible := False;
      bbtDelete.Visible := (CDSet3.FieldByName('D_SLP_ACT_CD').AsString < '3');
      bbtSave.Visible := (CDSet3.FieldByName('D_SLP_ACT_CD').AsString < '3');

      bbtPrint.Visible := True;
      bbtPreview.Visible := True;
   end;
end;

procedure TGE3302S0.bbtCont_FindClick(Sender: TObject);
begin
   ED04.Enabled := True;
   ED4.Enabled := False;

   //계약참조 관련 버튼 set.
     // 계약사항 버튼을 변경.
   bbtCont_Find.Visible := False;
   bbtFind.Visible := True;
   bbtPrint.Visible := False;
   bbtPreview.Visible := False;

   //지출전표 관련 버튼 set.
     // 전표조회 버튼을 변경.
   bbtSlip_Find.Visible := False;
   bbtFind1.Visible := True;

   // 생성에 관련된 버튼 만을 남긴다.
   bbtNew.Visible := True;
   bbtDelete.Visible := False;
   bbtSave.Visible := False;

   // 화면내용을 CLEAR한다.
   Clear_rtn;

   // Cdset을 전표번호 조회로 이동하면서 DBGride를 clear한다.
   // 또는 DS2.Enable := False;로 한다.
   DS2.DataSet := CDSet2;

   //계약번호 입력으로 FOCUS.
   ED04.SetFocus;
end;

procedure TGE3302S0.bbtFind1Click(Sender: TObject);
begin
   ED4.Enabled := True;
   ED04.Enabled := False;

   //지출전표 참조 관련 버튼 set.
   // 지출전표조회 버튼을 변경.
   bbtSlip_Find.Visible := True;
   bbtFind1.Visible := False;
   bbtPrint.Visible := False;
   bbtPreview.Visible := False;

   // 계약사항 버튼을 변경.
   bbtCont_Find.Visible := True;
   bbtFind.Visible := False;

   // 생성에 관련된 버튼 만을 남긴다.
   bbtNew.Visible := False;
   bbtDelete.Visible := True;
   bbtSave.Visible := True;

   // 화면내용을 CLEAR한다.
   Clear_rtn;
   DS2.DataSet := CDSet3;

   ED4.SetFocus;
end;

procedure TGE3302S0.DBSumList1SumListChanged(Sender: TObject);
begin
   if CDSet2.Active then
   begin
      ST5.Caption := FormatFloat('###0', DBSumList1.SumCollection.items[0].SumValue);
      stxTot.Caption := format('%m', [DBSumList1.SumCollection.items[0].SumValue]); // 합계금액
   end;
end;

procedure TGE3302S0.DBSumList2SumListChanged(Sender: TObject);
begin
   if CDSet3.Active then
   begin
      ST5.Caption := FormatFloat('###0', DBSumList2.SumCollection.items[0].SumValue);
      stxTot.Caption := format('%m', [DBSumList2.SumCollection.items[0].SumValue]); // 합계금액      ST5.Caption := FormatFloat('###0',DBSumList2.SumCollection.items[0].SumValue);
   end;
end;

procedure TGE3302S0.ED11Click(Sender: TObject);
begin

   bbtSaveClick(bbtSave);
end;

procedure TGE3302S0.Clear_rtn;
begin
   ST5.Caption := '';
   ST10.Caption := '';

   ED6.Text := '';
   ED7.Text := '';
   ED8.Text := '';
   // ED11.Text    := '';
   ED12.Text := '';

   //2004-07-19
   st_slpno.Caption := '';
   st_slpregdte.Caption := '';
   st_nosave.Caption := '';
   stxTot.Caption := '';
   stVenNm.Caption := '';

   ED04.Text := '';
   ED4.Text := '';
   CDSet1.Close;
   CDSet2.Close;
   CDSet3.Close;

   // 생성에 관련된 버튼을 모두 안보이기 한다 2004-07-19
   bbtNew.Visible := False;
   bbtDelete.Visible := False;
   bbtSave.Visible := False;

end;

procedure TGE3302S0.DTE1Change(Sender: TObject);
begin
   if (ED4.Text = '') or (ED4.Text = '0') then
      SE3.Value := StrToInt(FormatDateTime('YYYY', DTE1.Date));

end;

procedure TGE3302S0.CDSet2LuRem_nmChange(Sender: TField);
begin
   if dbgd.SelectedIndex <> 0 then
      exit;
   SendMessage(dbgd.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE3302S0.CDSet3LuRem_nmChange(Sender: TField);
begin
   if dbgd.SelectedIndex <> 0 then
      exit;
   SendMessage(dbgd.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE3302S0.dbgdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(dbgd.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGE3302S0.CDSet3AfterInsert(DataSet: TDataSet);
begin
   CDSet3.FieldByName('StateFlag').Value := 'I';
   CDSet3.FieldByName('A_CONT_NO').Value := ST01.Caption +
      ConCatDept(ST02.Text) +
      SE03.Text +
      ED04.Text;
end;

procedure TGE3302S0.CDSet3BeforeDelete(DataSet: TDataSet);
var
   rv, i: integer;
   ImsiOgmony: Double;
   ROW_CNT: string;
   US: string;
   SLP_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   CONT_NO: string;
   BMONY_SLPNO: string;
   BMONY_SLI_DTE: string;
   MAK_DTE: string;
   OG_MONY: string;
   AMOUNT: string;
   EXP_NM: string;
   CTNT: string;
   ACCT_CD: string;
   US_VEN_CD: string;
   US_VEN_EXP: string;
   US_VEN_NM: string;
   LC_DTE: string;
   LC_NO: string;
   BL_NO: string;
   SLP_CLS_CD: string;
   PUTIN_DTE: string;
   DELAY_DAYS: string;
   DELAY_MONY: string;
   SLP_SEQ_NO: string;
   SLP_BMONY_CD: string;
   ID: string;
   USER_DATE: string;
   VA_REM_CD: Variant;
   VA_OG_MONY: Variant;
   REM: Variant;
   Stateflag: Variant;
   SLP_REGDTE: string;
   FIS_DTE: string;
   SLP_CD: string;
   SEQNO: string;
begin
   try
      Screen.Cursor := crHourglass;
      //전표번호를 옮겨준다.
      if CDSet3.State in [dsInsert, dsEdit] then
         CDSet3.Post;
      if CDSet3.FieldByName('StateFlag').AsString = 'I' then
         Exit;                                    //2004-07-19신규행 추가건 삭제시는 Exit
      if CDSet3.RecordCount = 1 then
      begin
         bbtDeleteClick(nil);                     //2004-07-19 전체 한행존재시 한행삭제 하면 전표번호 삭제로직으로
         Abort;
      end;

      US := 'U';
      SLP_CLS := ST1.Caption;
      DEPT_CD := ST2.Text;
      YR := SE3.Text;
      SEQ := ED4.Text;

      with CDSet3 do
      begin
         //계약번호을 지출결의에 SET.
         CONT_NO := FieldByName('A_CONT_NO').AsString;
         BMONY_SLPNO := FieldByName('A_BMONY_SLPNO').AsString;
         BMONY_SLI_DTE := FieldByName('A_BMONY_SLI_DTE').AsString;
         MAK_DTE := DateToStr(DTE1.DATE);         //작성일자을 SET.

         AMOUNT := FieldByName('A_AMOUNT').AsString;
         EXP_NM := ED6.Text;                      //건명을 SET.
         CTNT := ED7.Text;                        //내역을 SET.
         ACCT_CD := ED8.Text;                     //계정코드SET.
         US_VEN_CD := ST10.Caption;               //계약처코드를 SET.
         US_VEN_EXP := '';                        //ED11.Text;                               //상대처내용을 SET.
         US_VEN_NM := ED12.Text;                  //상대처이름을 SET.
         LC_DTE := FieldByName('A_LC_DTE').AsString;
         LC_NO := FieldByName('A_LC_NO').AsString;
         BL_NO := FieldByName('A_BL_NO').AsString;
         SLP_CLS_CD := '2';
         PUTIN_DTE := FieldByName('A_PUTIN_DTE').AsString;
         DELAY_DAYS := FieldByName('A_DELAY_DAYS').AsString;
         DELAY_MONY := FieldByName('A_DELAY_MONY').AsString;
         SLP_SEQ_NO := Trim(NumEd1.Text);
         SLP_BMONY_CD := IntToStr(combx_SlpbMonyCd.Items.indexof(combx_SlpbMonyCd.Text) + 1);

         ID := s_UserId;
         USER_DATE := DateToStr(DTE1.DATE);

         SLP_REGDTE := st_slpregdte.Caption;
         FIS_DTE := Copy(st_slpno.Caption, 1, 8);
         SLP_CD := Copy(st_slpno.Caption, 10, 1);
         SEQNO := Copy(st_slpno.Caption, 12, 3);

         //지출결의 명세의 내용을 옮길 배열 정의.
         VA_REM_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         VA_OG_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         Stateflag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         ImsiOgmony := 0.0;

         VA_REM_CD[0] := FieldByName('B_REM_CD').AsString;
         VA_OG_MONY[0] := FieldByName('B_OG_MONY').AsString;
         REM[0] := FieldByName('B_REM').AsString;
         Stateflag[0] := 'D';

         CDSet4.Clone(CDSet3);
         CDSet4.First;
         for i := 0 to CDSet4.Recordcount - 1 do
         begin
            if VA_REM_CD[0] <> CDSet4.FieldByName('B_REM_CD').AsString then
               ImsiOgmony := ImsiOgmony + CDSet4.FieldByName('B_OG_MONY').AsFloat;
            CDSet4.Next;
         end;

         ROW_CNT := '1';
         OG_MONY := FloatToStr(ImsiOgmony);

         rv := ge0_p_GEOGDCMT(ROW_CNT,
            US,
            SLP_CLS,
            DEPT_CD,
            YR,
            SEQ,
            CONT_NO,
            BMONY_SLPNO,
            BMONY_SLI_DTE,
            MAK_DTE,
            OG_MONY,
            AMOUNT,
            EXP_NM,
            CTNT,
            ACCT_CD,
            US_VEN_CD,
            US_VEN_EXP,
            US_VEN_NM,
            LC_DTE,
            LC_NO,
            BL_NO,
            SLP_CLS_CD,
            PUTIN_DTE,
            DELAY_DAYS,
            DELAY_MONY,
            SLP_SEQ_NO,
            SLP_BMONY_CD,
            ID,
            USER_DATE,
            SLP_REGDTE,
            FIS_DTE,
            SLP_CD,
            SEQNO,
            VA_REM_CD,
            VA_OG_MONY,
            REM,
            Stateflag);

         if rv <= 0 then
         begin
            ShowMessage('회계전표 1건 삭제 작업에 오류가 발생했습니다.' + IntToStr(rv));
            exit;
         end;
         ShowMessage('구매1건삭제 작업 완료');
         CDSet3.Active := False;

         bbtFind1Click(DataSet);
         ED4.Text := SEQ;
         bbtSlip_FindClick(DataSet);
         FlagClear(CDSet3, 'StateFlag');
         Abort;
      end;                                        // with cdset3 end
   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGE3302S0.CDSet3AfterEdit(DataSet: TDataSet);
begin
   if CDSet3.FieldByName('StateFlag').Value <> 'I' then
      CDSet3.FieldByName('StateFlag').Value := 'E';
end;

end.
