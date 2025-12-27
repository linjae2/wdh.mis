{==============================================================================
   화일이름 : GE3104T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 내자 입찰예정 물품 품의서 등록(2)
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
   비고 :  입찰 추가 시 품의서 명세 및 구매요구자산 명세에 입찰번호를 set
                                 (구매요구명세-- 입찰번호, 순번, 입찰구분
                                  품의서 명세 -- 입찰번호, 전 입찰번호)
           입찰 삭제 시 품의서 명세의 입찰번호를 수정하고 구매요구는 query하여
             입찰번호를 수정한다.(구매요구명세-- 입찰번호, 순번, 입찰구분
                                  품의서 명세 -- 입찰번호, 전 입찰번호)
           입찰내자공통의 처리완료구분과 처리완료일자는 계약 시 set.
                  명세의 완료여부와 계약 사항은 계약 시 set.
                  명세의 낙찰업체, 낙찰금액은 낙찰 시 set.
           명세 만의 추가,삭제는 없음.(왜냐면 증빙 자료에 의한 입찰이므로)
           *. 보험가는 현재 계약된 보험수가이다.(경영기획과)
           *. 보_병은 보험약가1~5중 낮은 금액이 들어가고 보험%로 곱하고
              결과는 보험조사가 로 넣고 이 보험조사가 와 종전가 중 낮은 금액을
              조사가로 SET한다.
           * 금액은 조사가 * 수량이 된다.
           * 보험가는 향후 수가마스터에 보험가가 만들어 지면 작업한다.
           * 약제부 만이 이 화면에서 단가계약구매요구를 할수 있다.
           * 계약방법이 2,4,5이면서 그룹이 없으면 1 set
 ==============================================================================}
unit GE3104T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Grids,
   DBGrids,
   DBCtrls,
   Mask,
   StdCtrls,
   Numedit,
   Spin,
   Buttons,
   ExtCtrls,
   DBSumLst,
   ComCtrls,
   Dialogs,
   Menus,
   ADODB,
   variants;

type
   TGE3104S0 = class(TForm)
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbtInsertM: TBitBtn;
      bbtDeleteM: TBitBtn;
      bbtSave: TBitBtn;
      Panel2: TPanel;
      dsr2: TDataSource;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      stxType: TStaticText;
      sedYear: TSpinEdit;
      edtNum1: TNumEdit;
      edtNum: TNumEdit;
      bbtSearch1: TBitBtn;
      stxDept: TStaticText;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      stxType1: TStaticText;
      sedYear1: TSpinEdit;
      stxDept1: TStaticText;
      Panel3: TPanel;
      bbtSearch: TBitBtn;
      dsr3: TDataSource;
      DBNavigator1: TDBNavigator;
      dbgdDetail: TDBGrid;
      Label7: TLabel;
      Label5: TLabel;
      dbedWrkDte: TDBEdit;
      Label6: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      dbedBud: TDBEdit;
      Label11: TLabel;
      dbedRem: TDBEdit;
      DTP1: TDateTimePicker;
      bbt3106: TBitBtn;
      DS_M_Cnslt: TDataSource;
      DS_T_Cnslt: TDataSource;
      spb1: TSpeedButton;
      spb2: TSpeedButton;
      DS_Maker: TDataSource;
      rg1: TRadioGroup;
      Label25: TLabel;
      spb3: TSpeedButton;
      Label26: TLabel;
      stTotMony: TStaticText;
      stCnslt_no: TStaticText;
      ed1: TEdit;
      spb4: TSpeedButton;
      Numed1: TNumEdit;
      DBSumList1: TDBSumList;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      N3: TMenuItem;
      N4: TMenuItem;
      bbtGroupP: TBitBtn;
      bbtGroupV: TBitBtn;
      bbt3103: TBitBtn;
      CDS_M_Cnslt: TADOQuery;
      CDS_T_Cnslt: TADOQuery;
      CDS_M_REQ: TADOQuery;
      CDS_Maker: TADOQuery;
      CDSet2: TADOQuery;
      CDSet3: TADOQuery;
      CDS_T: TADOQuery;
      CDSet3A_BID_CLS: TStringField;
      CDSet3A_DEPT_CD: TStringField;
      CDSet3A_YR: TStringField;
      CDSet3A_SEQ: TIntegerField;
      CDSet3A_LINE_NO: TIntegerField;
      CDSet3A_SEQ_NO: TIntegerField;
      CDSet3A_ACCT_CD: TStringField;
      CDSet3A_BID_CLS_CD: TStringField;
      CDSet3A_BID_GRP_CD: TStringField;
      CDSet3A_ASSET_CLS: TStringField;
      CDSet3A_MTR_CD: TStringField;
      CDSet3A_MTR_SUBCD: TStringField;
      CDSet3A_MAKER_CD_1: TStringField;
      CDSet3A_INS_M1: TFloatField;
      CDSet3A_MAKER_CD_2: TStringField;
      CDSet3A_INS_M2: TFloatField;
      CDSet3A_MAKER_CD_3: TStringField;
      CDSet3A_INS_M3: TFloatField;
      CDSet3A_MAKER_CD_4: TStringField;
      CDSet3A_INS_M4: TFloatField;
      CDSet3A_MAKER_CD_5: TStringField;
      CDSet3A_INS_M5: TFloatField;
      CDSet3A_INS_MONY: TFloatField;
      CDSet3A_INS_BO: TFloatField;
      CDSet3A_INS_PER: TFloatField;
      CDSet3A_BEF_PRC: TFloatField;
      CDSet3A_QTY: TFloatField;
      CDSet3A_SER_PRC: TFloatField;
      CDSet3A_SER_RAT: TFloatField;
      CDSet3A_MONY: TFloatField;
      CDSet3A_WIN_VEN_CD: TStringField;
      CDSet3A_WIN_MONY: TFloatField;
      CDSet3A_REM: TStringField;
      CDSet3A_BUD_AGRE_NO: TStringField;
      CDSet3A_BUD_AGRE_MONY: TFloatField;
      CDSet3A_CNSLT_NO: TStringField;
      CDSet3A_CONT_NO: TStringField;
      CDSet3A_NOWIN_CNT: TIntegerField;
      CDSet3A_MID_MAN_YN: TStringField;
      CDSet3A_END_YN: TStringField;
      CDSet3B_ACCT_CD: TStringField;
      CDSet3B_MTR_NM_KOR: TStringField;
      CDSet3B_SZ: TStringField;
      CDSet3B_UNT: TStringField;
      CDSet3lupAccNM: TStringField;
      CDSet3lupMaker1: TStringField;
      CDSet3lupMaker2: TStringField;
      CDSet3lupMaker3: TStringField;
      CDSet3lupMaker4: TStringField;
      CDSet3lupMaker5: TStringField;
      CDSet3BUY_REQ_NO: TStringField;
      CDSet3A_INS_S_MONY: TFloatField;
      CDSet3WIN_MIN_MONY: TFloatField;
      CDSet3WIN_CNT: TIntegerField;
      CDSet3MTR_NO: TStringField;
      CDSet3A_WIN_RAT: TFloatField;
      CDSet3A_CHO_MAKER_NO: TIntegerField;
      CDSet3B_INS_PRC: TFloatField;
      CDSet3WIN_VEN_NM: TStringField;
      CDSet3C_MAKER_CD: TStringField;
      CDSet3C_INS_MO: TFloatField;
      CDSet3lupBidNM: TStringField;
      ADOQuery1: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure bbtSearch1Click(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure CDSet2_1AfterClose(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure bbtInsertMClick(Sender: TObject);
      procedure bbtDeleteMClick(Sender: TObject);
      procedure CDSet2_1AfterEdit(DataSet: TDataSet);
      procedure bbtSaveClick(Sender: TObject);
      procedure bbt3106Click(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure spb2Click(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure dbgdDetailKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgdDetailColExit(Sender: TObject);
      procedure CDSet3_1lupBidNMChange(Sender: TField);
      procedure spb4Click(Sender: TObject);
      procedure dbgdDetailTitleClick(Column: TColumn);
      procedure CDSet3_1BeforeInsert(DataSet: TDataSet);
      procedure edtNum1Change(Sender: TObject);
      procedure edtNumChange(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure bbtGroupVClick(Sender: TObject);
      procedure bbt3103Click(Sender: TObject);
   private
      { Private declarations }

      rv: LongInt;
   public
      procedure price_check;
      // 품의공통을 읽어서 입찰공통에 내용을 set한다.
      procedure CDS_M_Cnslt_set;
      procedure CDS_T_Cnslt_set;
      { Public declarations }
   end;

var
   GE3104S0: TGE3104S0;

implementation

uses
   ge0_t_01_c_1,
   DBT2,
   GE8108T0,
   DBT0,
   GeFunc,
   GE3110T0,
   GEWait,
   GE3405T0,
   Main,
   GE3103T0,
   DBT1,
   GE4418T0,
   gegvalue,
   GE3514B0,
   GE3410T0,
   GE3106T0;

{$R *.DFM}

procedure TGE3104S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear1.Value := StrToInt(FormatDateTime('YYYY', Date));

   stxDept1.Caption := gsPU;                      // 구매과

   // System date
   DTP1.Date := Date;

   // 조회 선택에서 연번,구룹(구룹 관련 내용), 전체
   spb3.Visible := False;
   Label25.Visible := False;
   Label26.Visible := False;
   ed1.Visible := False;

   GMAIN.StatusBar1.Panels[0].Text := '입찰방법';
   GMAIN.StatusBar1.Panels[1].Text := '1:품목별비율입찰, 2:그룹별비율입찰, 3:품목별단가입찰, 4:단가총액입찰, 5:금액총액입찰';
end;

procedure TGE3104S0.FormActivate(Sender: TObject);
begin
   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0 do
      begin
         with CDS172 do
            if not (Active) then
               begin
                  CDS172.Parameters.ParamByName('I_CODEGUBN').Value := '172';
                  Open;

                  Filtered := True;
                  Filter := 'CCD < ''6''';        //  수의계약 이하
               end;
      end;
end;

procedure TGE3104S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GMAIN.StatusBar1.Panels[0].Text := '';
   GMAIN.StatusBar1.Panels[1].Text := '';

   with DM0 do
      begin
         CDS172.Close;
      end;

   Action := caFree;
   ge3104S0 := nil;
end;

procedure TGE3104S0.bbtExitClick(Sender: TObject);
begin
   GMAIN.StatusBar1.Panels[0].Text := '';
   GMAIN.StatusBar1.Panels[1].Text := '';

   Close;
end;

procedure TGE3104S0.bbtSearch1Click(Sender: TObject);
begin
   bbtSearch.Enabled := False;                    //품의 조회므로 입찰 안됨.
   edtNum.Enabled := False;
   sedYear.Enabled := False;

   spb2.Visible := True;

   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try

      CDS_M_Cnslt.Active := False;
      with CDS_M_Cnslt.SQL do
         begin
            Clear;
            ADD('select CNSLT_CLS||''-''||DEPT_CD||''-''||YR||''-''||convert(char, SEQ) CNSLT_NO,');
            ADD('        CNSLT_CLS,                                 ');
            ADD('        DEPT_CD,                                   ');
            ADD('        YR,                                        ');
            ADD('        SEQ,                                       ');
            ADD('        OCC_WRK_DTE,                               ');
            ADD('        EXP_NM,                                    ');
            ADD('        PURPOSE,                                   ');
            ADD('        REM,                                       ');
            ADD('        BUY_REQ_CLS,                               ');
            ADD('        CONT_WAY_CD,                               ');
            ADD('        NAT_CLS,                                   ');
            ADD('        TOT_MONY,                                  ');
            ADD('        MTR_CNT,                                   ');
            ADD('        CONT_END_CLS,                              ');
            ADD('        CNSLT_REG_CLS,                             ');
            ADD('        CONT_MTR_CNT,                              ');
            ADD('        BUY_REQ_DEPT,                              ');
            ADD('        ID,                                        ');
            ADD('        USER_DATE                                  ');
            ADD('from   GECNSTCT                                            ');
            ADD('where  CNSLT_CLS   = :I_CNSLT_CLS                    ');
            ADD('and    DEPT_CD     = :I_DEPT_CD                      ');
            ADD('and    YR          = :I_YR                           ');
            ADD('and    SEQ         = convert(integer, :I_SEQ)                           ');
            CDS_M_Cnslt.Parameters.ParamByName('I_CNSLT_CLS').Value := stxType1.Caption;
            CDS_M_Cnslt.Parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Caption;
            CDS_M_Cnslt.Parameters.ParamByName('I_YR').Value := sedYear1.Text;
            CDS_M_Cnslt.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum1.Text);
         end;
      CDS_M_Cnslt.Active := True;

      CDS_T_Cnslt.Active := False;
      with CDS_T_Cnslt.SQL do
         begin
            Clear;
            ADD('select DISTINCT                                              ');
            ADD('       A.CNSLT_CLS           A_CNSLT_CLS,                           ');
            ADD('       A.DEPT_CD             A_DEPT_CD,                             ');
            ADD('       A.YR                  A_YR,                                  ');
            ADD('       A.SEQ                 A_SEQ,                                 ');
            ADD('       A.LINE_NO             A_LINE_NO,                             ');
            ADD('       A.CNSLT_CLS_CD        A_CNSLT_CLS_CD,                        ');
            ADD('       A.CNSLT_GRP           A_CNSLT_GRP,                           ');
            ADD('       A.ASSET_CLS           A_ASSET_CLS,                           ');
            ADD('       A.MTR_CD              A_MTR_CD,                              ');
            ADD('       A.MTR_SUBCD           A_MTR_SUBCD,                           ');
            ADD('       A.CASE_UNT            A_CASE_UNT,                            ');
            ADD('       A.CONV_QTY            A_CONV_QTY,                            ');
            ADD('       A.CONSULT_QTY         A_CONSULT_QTY,                         ');
            ADD('       A.CNSLT_PRC           A_CNSLT_PRC,                           ');
            ADD('       A.CNSLT_MONY          A_CNSLT_MONY,                          ');
            ADD('       A.BUY_REQ_NO          A_BUY_REQ_NO,                          ');
            ADD('       A.CONT_NO             A_CONT_NO,                             ');
            ADD('       A.ACPTNO              A_ACPTNO,                              ');
            ADD('       A.BUY_REQ_QTY         A_BUY_REQ_QTY,                         ');
            ADD('       A.BID_NO              A_BID_NO,                              ');
            ADD('       A.RE_CNSLT_YN         A_RE_CNSLT_YN,                         ');
            ADD('       A.B_BID_NO            A_B_BID_NO,                            ');
            ADD('       A.LOW_APP_MONY        A_LOW_APP_MONY,                        ');
            ADD('       B.MTR_NM_KOR          B_MTR_NM_KOR,                          ');
            ADD('       B.SZ                  B_SZ,                                  ');
            ADD('       B.UNT                 B_UNT,                                 ');
            ADD('       B.ACCT_CD             B_ACCT_CD,                             ');
            ADD('       B.MAKER_CD            B_MAKER_CD,                            ');
            ADD('       isnull(B.INS_PRC,0) B_INS_PRC,                  ');
            ADD('       C.VENDOR_CD           C_VENDOR_CD                                ');
            ADD('from   GECNSTDT A, GEMTCDIT B, GEBRDEST C                    ');
            ADD('Where  A.ASSET_CLS    = B.ASSET_CLS                          ');
            ADD('AND    A.MTR_CD       = B.MTR_CD                             ');
            ADD('AND    A.MTR_SUBCD    = B.MTR_SUBCD                          ');
            ADD('AND    C.BUY_CLS  		 =* Substring(A.BUY_REQ_NO,1,1)             ');
            ADD('AND    C.DEPT_CD  		 =* rtrim(str_Replace(Substring(A.BUY_REQ_NO,2,5),''-'', '' ''))  ');
            ADD('AND    C.YR        	 =* Substring(A.BUY_REQ_NO,7,4)             ');
            ADD('AND    C.SEQ       	 =* convert(integer, (Substring(A.BUY_REQ_NO,11,5))) ');
            ADD('AND    B.BUY_REQ_YN   = ''Y''                                  ');
            ADD('AND    A.CNSLT_CLS    = :I_CNSLT_CLS                   ');
            ADD('AND    A.DEPT_CD      = :I_DEPT_CD                     ');
            ADD('AND    A.YR           = :I_YR                          ');
            ADD('AND    A.SEQ          = convert(integer, :I_SEQ)                          ');
            CDS_T_Cnslt.Parameters.ParamByName('I_CNSLT_CLS').Value := stxType1.Caption;
            CDS_T_Cnslt.Parameters.ParamByName('I_DEPT_CD').Value := stxDept1.Caption;
            CDS_T_Cnslt.Parameters.ParamByName('I_YR').Value := sedYear1.Text;
            CDS_T_Cnslt.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum1.Text);
         end;
      CDS_T_Cnslt.Active := True;

      if (CDS_M_Cnslt.RecordCount <= 0) or
         (CDS_T_Cnslt.RecordCount <= 0) then
         begin
            ShowMessage('품의자료가 없습니다, 확인 후 다시하세요!!');
            CDS_M_Cnslt.Active := False;
            CDS_T_Cnslt.Active := False;
            edtNum1.SetFocus;
            exit;
         end;

      // 입찰 내자(1), 외자(2)를 구분한다.
      if CDS_M_Cnslt.FieldByName('NAT_CLS').AsString = '2' then
         begin
            ShowMessage('외자 관련 자료입니다, 확인 후 다시 하세요');
            edtNum1.SetFocus;
            exit;
         end;

      // 입찰 내자의 일반과 약품을 구분 한다.
      if CDS_T_Cnslt.FieldByName('A_BID_NO').AsString <> '' then
         begin
            ShowMessage((CDS_T_Cnslt.FieldByName('A_BID_NO').AsString)
               + '에 자료가 존재 합니다, 확인 후 다시 하세요');
            edtNum1.SetFocus;
            exit;
         end;

      if CDS_T_Cnslt.FieldByName('A_CONT_NO').AsString <> '' then
         begin
            ShowMessage((CDS_T_Cnslt.FieldByName('A_CONT_NO').AsString)
               + '은  이미 계약된 자료입니다!!, 확인 후 다시 하세요');
            edtNum1.SetFocus;
            exit;
         end;

      // 구매요구부서가 약제부만이 작업한다.
      if CDS_M_Cnslt.FieldByName('BUY_REQ_DEPT').AsString <> 'PHM' then
         begin
            ShowMessage('이 화면은 약제부 단가계약 가격등록 화면입니다');
            edtNum1.SetFocus;
            exit;
         end;

      // 품의공통을 읽어서 입찰공통에 내용을 set한다.
      CDS_M_Cnslt_set;
      CDS_T_Cnslt_set;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3104S0.CDS_M_Cnslt_set;
begin
   // 품의공통을 읽어서 입찰공통에 내용을 set한다.
   if CDS_M_Cnslt.RecordCount <= 0 then
      Exit;

   bbtInsertM.Enabled := True;                    // 삽입
   bbt3106.Visible := True;                       // 보증금등록 이동

   CDSet2.Active := False;
   with CDSet2.SQL do
      begin
         Clear;
         ADD('select BID_CLS,               ');
         ADD('       DEPT_CD,               ');
         ADD('       YR,                    ');
         ADD('       SEQ,                   ');
         ADD('       NAT_CLS,               ');
         ADD('       WRK_DTE,               ');
         ADD('       INS_PER,               ');
         ADD('       TOT_MONY,              ');
         ADD('       PROC_END_CD,           ');
         ADD('       PROC_END_DTE,          ');
         ADD('       CNSLT_NO,              ');
         ADD('       BUD_AGRE_NO,           ');
         ADD('       BUD_AGRE_MONY,         ');
         ADD('       REM,                   ');
         ADD('       ID,                    ');
         ADD('       USER_DATE              ');
         ADD('from   GEBIDDCT                ');
         ADD('where  BID_CLS   = :I_BID_CLS  ');
         ADD('and    DEPT_CD   = :I_DEPT_CD  ');
         ADD('and    YR        = :I_YR       ');
         ADD('and    SEQ       = convert(integer, :I_SEQ)       ');
         CDSet2.Parameters.ParamByName('I_BID_CLS').Value := 'test';
         CDSet2.Parameters.ParamByName('I_DEPT_CD').Value := 'test';
         CDSet2.Parameters.ParamByName('I_YR').Value := '5000';
         CDSet2.Parameters.ParamByName('I_SEQ').Value := '1';
      end;
   CDSet2.Active := True;

   with CDSet2 do
      begin
         Insert;
         FieldByName('BID_CLS').Value := stxType.Caption;
         FieldByName('DEPT_CD').Value := stxDept.Caption;
         FieldByName('YR').Value := IntToStr(sedYear.Value);
         FieldByName('SEQ').Value := edtNum.Text;
         FieldByName('NAT_CLS').Value := CDS_M_Cnslt.FieldByName('NAT_CLS').AsString;
         FieldByName('WRK_DTE').Value := FormatDateTime('YYYY-MM-DD', Date);
         FieldByName('INS_PER').Value := 0;
         //      Numed1.Value                       := FieldByName('INS_PER').AsFloat;
         FieldByName('TOT_MONY').Value := CDS_M_Cnslt.FieldByName('TOT_MONY').AsCurrency;
         stTotMony.Caption := CurrToStr(CDS_M_Cnslt.FieldByName('TOT_MONY').AsCurrency);
         FieldByName('PROC_END_CD').Value := '';
         stCnslt_no.Caption := CDS_M_Cnslt.FieldByName('CNSLT_CLS').AsString
            + ConCatDept(CDS_M_Cnslt.FieldByName('DEPT_CD').AsString)
            + CDS_M_Cnslt.FieldByName('YR').AsString
            + CDS_M_Cnslt.FieldByName('SEQ').AsString;
         FieldByName('CNSLT_NO').Value := CDS_M_Cnslt.FieldByName('CNSLT_CLS').AsString
            + ConCatDept(CDS_M_Cnslt.FieldByName('DEPT_CD').AsString)
            + CDS_M_Cnslt.FieldByName('YR').AsString
            + CDS_M_Cnslt.FieldByName('SEQ').AsString;

         // 구매요구공통에서 예산을 가지는데 CDS_T_Cnslt에서 처리한다.
         FieldByName('BUD_AGRE_NO').Value := '';
         FieldByName('BUD_AGRE_MONY').Value := 0;
         FieldByName('REM').Value := CDS_M_Cnslt.FieldByName('EXP_NM').AsString;
         FieldByName('ID').Value := s_UserId;
         FieldByName('USER_DATE').Value := DateToStr(DTP1.Date);

         Post;
      end;

   CDS_M_Cnslt.Active := False;
end;

procedure TGE3104S0.CDS_T_Cnslt_set;
begin
   // 품의명세을 읽어서 입찰명세에 내용을 set한다.
   if CDS_T_Cnslt.RecordCount <= 0 then
      Exit;

   CDSet3.Active := False;
   with CDSet3.SQL do
      begin
         Clear;
         ADD(' select 	 A.BID_CLS      A_BID_CLS,                                                      ');
         ADD('	 A.DEPT_CD             A_DEPT_CD,                                         ');
         ADD('	 A.YR                  A_YR,                                              ');
         ADD('	 A.SEQ                 A_SEQ,                                             ');
         ADD('	 A.LINE_NO             A_LINE_NO,                                         ');
         ADD('	 A.SEQ_NO              A_SEQ_NO,                                          ');
         ADD('	 A.ACCT_CD             A_ACCT_CD,                                         ');
         ADD('	 A.BID_CLS_CD          A_BID_CLS_CD,                                      ');
         ADD('	 A.BID_GRP_CD          A_BID_GRP_CD,                                      ');
         ADD('  A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,	                ');
         ADD('	 A.ASSET_CLS           A_ASSET_CLS,                                       ');
         ADD('	 A.MTR_CD              A_MTR_CD,                                          ');
         ADD('	 A.MTR_SUBCD           A_MTR_SUBCD,                                       ');
         ADD('	 A.MAKER_CD_1          A_MAKER_CD_1,                                      ');
         ADD('	 A.INS_M1              A_INS_M1,                                          ');
         ADD('	 A.MAKER_CD_2          A_MAKER_CD_2,                                      ');
         ADD('	 A.INS_M2              A_INS_M2,                                          ');
         ADD('	 A.MAKER_CD_3          A_MAKER_CD_3,                                      ');
         ADD('	 A.INS_M3              A_INS_M3,                                          ');
         ADD('	 A.MAKER_CD_4          A_MAKER_CD_4,                                      ');
         ADD('	 A.INS_M4              A_INS_M4,                                          ');
         ADD('	 A.MAKER_CD_5          A_MAKER_CD_5,                                      ');
         ADD('	 A.INS_M5              A_INS_M5,                                          ');
         ADD('  A.INS_MONY            A_INS_MONY,                                        ');
         ADD('	 A.INS_BO              A_INS_BO,                                          ');
         ADD('	 A.INS_PER             A_INS_PER,                                         ');
         ADD('	 A.INS_S_MONY          A_INS_S_MONY,                                      ');
         ADD('	 A.BEF_PRC             A_BEF_PRC,                                         ');
         ADD('	 A.QTY                 A_QTY,                                             ');
         ADD('	 A.SER_PRC             A_SER_PRC,                                         ');
         ADD('	 A.SER_RAT             A_SER_RAT,                                         ');
         ADD('	 A.MONY                A_MONY,                                            ');
         ADD('	 A.WIN_VEN_CD          A_WIN_VEN_CD,                                      ');
         ADD('	 isnull(A.WIN_MONY, 0)   A_WIN_MONY,                                      ');
         ADD('  isnull(A.WIN_RAT, 0)    A_WIN_RAT,                                       ');
         ADD('	 A.REM                 A_REM,                                             ');
         ADD('	 A.BUD_AGRE_NO         A_BUD_AGRE_NO,                                     ');
         ADD('	 A.BUD_AGRE_MONY       A_BUD_AGRE_MONY,                                   ');
         ADD('	 A.CNSLT_NO            A_CNSLT_NO,                                        ');
         ADD('	 A.CONT_NO             A_CONT_NO,                                         ');
         ADD('	 isnull(A.NOWIN_CNT,0)  A_NOWIN_CNT,                                      ');
         ADD('	 A.MID_MAN_YN          A_MID_MAN_YN,                                      ');
         ADD('	 A.END_YN              A_END_YN,                                          ');
         ADD('	 isnull(A.CHO_MAKER_NO,0) A_CHO_MAKER_NO,                                 ');
         ADD('	 B.ACCT_CD             B_ACCT_CD,                                         ');
         ADD('	 B.MTR_NM_KOR          B_MTR_NM_KOR,                                      ');
         ADD('	 B.SZ                  B_SZ,                                              ');
         ADD('	 B.UNT                 B_UNT,                                             ');
         ADD('	 isnull(B.INS_PRC,0)      B_INS_PRC,                                      ');
         ADD('	 isnull(A.WIN_MONY,0) -   A.SER_PRC WIN_MIN_MONY,                         ');
         ADD('	 convert(char, '' '') BUY_REQ_NO,                                         ');
         ADD('	 convert(integer, ''0'')   WIN_CNT,                                       ');
         ADD('	 convert(char, '' '') WIN_VEN_NM,                                         ');
         ADD('  C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1             ');
         ADD('                     when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2             ');
         ADD('                     when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3             ');
         ADD('                     when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4             ');
         ADD('                     when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5             ');
         ADD('                     end),																		              ');
         ADD('  C_INS_MO 	= (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)       ');
         ADD('                     when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)       ');
         ADD('                     when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)       ');
         ADD('                     when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)       ');
         ADD('                     when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0)       ');
         ADD('                     end)																		              ');
         ADD('  from	GEBIDDDT A, GEMTCDIT B                                              ');
         ADD('  where   B.ASSET_CLS  = A.ASSET_CLS                                       ');
         ADD('  and     B.MTR_CD     = A.MTR_CD                                          ');
         ADD('  and     B.MTR_SUBCD  = A.MTR_SUBCD                                       ');
         ADD('  and     B.BUY_REQ_YN = ''Y''                                             ');
         ADD('  and     A.BID_CLS    = :I_BID_CLS                                        ');
         ADD('  and     A.DEPT_CD    = :I_DEPT_CD                                        ');
         ADD('  and     A.YR         = :I_YR                                             ');
         ADD('  and     A.SEQ        = convert(integer, :I_SEQ)                          ');
         CDSet3.Parameters.ParamByName('I_BID_CLS').Value := 'test';
         CDSet3.Parameters.ParamByName('I_DEPT_CD').Value := 'test';
         CDSet3.Parameters.ParamByName('I_YR').Value := '5000';
         CDSet3.Parameters.ParamByName('I_SEQ').Value := '1';
      end;
   CDSet3.Active := True;

   CDS_T_Cnslt.First;
   while not CDS_T_Cnslt.EOF do
      begin
         with CDSet3 do
            begin
               CDSet3.Insert;
               FieldByName('A_BID_CLS').Value := stxType.Caption;
               FieldByName('A_DEPT_CD').Value := stxDept.Caption;
               FieldByName('A_YR').Value := IntToStr(sedYear.Value);
               FieldByName('A_SEQ').Value := 0;
               FieldByName('A_LINE_NO').Value := CDSet3.RecordCount + 1;
               FieldByName('A_SEQ_NO').Value := CDSet3.RecordCount + 1;
               FieldByName('A_ACCT_CD').Value := CDS_T_Cnslt.FieldByName('B_ACCT_CD').AsString;
               FieldByName('A_BID_CLS_CD').Value := '3'; // 품목별 단가로 set.(초기치)
               FieldByName('A_BID_GRP_CD').Value := CDS_T_Cnslt.FieldByName('A_CNSLT_GRP').AsString;
               FieldByName('A_ASSET_CLS').Value := CDS_T_Cnslt.FieldByName('A_ASSET_CLS').AsString;
               FieldByName('A_MTR_CD').Value := CDS_T_Cnslt.FieldByName('A_MTR_CD').AsString;
               FieldByName('A_MTR_SUBCD').Value := CDS_T_Cnslt.FieldByName('A_MTR_SUBCD').AsString;
               FieldByName('A_MAKER_CD_1').Value := CDS_T_Cnslt.FieldByName('B_MAKER_CD').AsString;
               FieldByName('A_INS_M1').Value := 0;

               // 약품 선정 회사를 조회 한다.
               CDS_Maker.Active := False;
               with CDS_Maker.SQL do
                  begin
                     Clear;
                     ADD(' select 	B.ASSET_CLS     ASSET_CLS,                               ');
                     ADD('					B.MTR_CD        MTR_CD,                                  ');
                     ADD('					B.MTR_SUBCD     MTR_SUBCD,                               ');
                     ADD('        Max(case when B.CHO_RANK=1 then B.MAKER_CD end) MAKER_CD1,     ');
                     ADD('        Max(case when B.CHO_RANK=1 then C.MAKER_NM end) MAKER_NM1,     ');
                     ADD('        Max(case when B.CHO_RANK=2 then B.MAKER_CD end) MAKER_CD2,     ');
                     ADD('        Max(case when B.CHO_RANK=2 then C.MAKER_NM end) MAKER_NM2,     ');
                     ADD('        Max(case when B.CHO_RANK=3 then B.MAKER_CD end) MAKER_CD3,     ');
                     ADD('        Max(case when B.CHO_RANK=3 then C.MAKER_NM end) MAKER_NM3,     ');
                     ADD('        Max(case when B.CHO_RANK=4 then B.MAKER_CD end) MAKER_CD4,     ');
                     ADD('        Max(case when B.CHO_RANK=4 then C.MAKER_NM end) MAKER_NM4,     ');
                     ADD('        Max(case when B.CHO_RANK=5 then B.MAKER_CD end) MAKER_CD5,     ');
                     ADD('        Max(case when B.CHO_RANK=5 then C.MAKER_NM end) MAKER_NM5      ');
                     ADD('   from                                                                  ');
                     ADD('  	GEDRGCPT B, GEMANCOT C                                           ');
                     ADD('  where	                                                                 ');
                     ADD('        B.MAKER_CD     = C.MAKER_CD                                      ');
                     ADD('    and B.CHO_RANK    <= 5                                               ');
                     ADD('    and B.ASSET_CLS   = :I_ASSET_CLS                               ');
                     ADD('    and B.MTR_CD      = :I_MTR_CD                                  ');
                     ADD('    and B.MTR_SUBCD   = :I_MTR_SUBCD                               ');
                     ADD('  Group by B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD                            ');
                     CDS_Maker.Parameters.ParamByName('I_ASSET_CLS').Value := CDS_T_Cnslt.FieldByName('A_ASSET_CLS').AsString;
                     CDS_Maker.Parameters.ParamByName('I_MTR_CD').Value := CDS_T_Cnslt.FieldByName('A_MTR_CD').AsString;
                     CDS_Maker.Parameters.ParamByName('I_MTR_SUBCD').Value := CDS_T_Cnslt.FieldByName('A_MTR_SUBCD').AsString;
                  end;
               CDS_Maker.Active := True;

               if CDSet3.FieldByName('A_MAKER_CD_1').AsString = '' then
                  begin
                     CDSet3.FieldByName('A_MAKER_CD_1').Value
                        := CDS_Maker.FieldByName('MAKER_CD1').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_2').Value
                        := CDS_Maker.FieldByName('MAKER_CD2').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_3').Value
                        := CDS_Maker.FieldByName('MAKER_CD3').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_4').Value
                        := CDS_Maker.FieldByName('MAKER_CD4').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_5').Value
                        := CDS_Maker.FieldByName('MAKER_CD5').AsString;
                  end
               else
                  if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                  = CDS_Maker.FieldByName('MAKER_CD1').AsString then
                  begin
                     CDSet3.FieldByName('A_MAKER_CD_2').Value
                        := CDS_Maker.FieldByName('MAKER_CD2').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_3').Value
                        := CDS_Maker.FieldByName('MAKER_CD3').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_4').Value
                        := CDS_Maker.FieldByName('MAKER_CD4').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_5').Value
                        := CDS_Maker.FieldByName('MAKER_CD5').AsString;
                  end
               else
                  if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                  = CDS_Maker.FieldByName('MAKER_CD2').AsString then
                  begin
                     CDSet3.FieldByName('A_MAKER_CD_2').Value
                        := CDS_Maker.FieldByName('MAKER_CD1').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_3').Value
                        := CDS_Maker.FieldByName('MAKER_CD3').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_4').Value
                        := CDS_Maker.FieldByName('MAKER_CD4').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_5').Value
                        := CDS_Maker.FieldByName('MAKER_CD5').AsString;
                  end
               else
                  if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                  = CDS_Maker.FieldByName('MAKER_CD3').AsString then
                  begin
                     CDSet3.FieldByName('A_MAKER_CD_2').Value
                        := CDS_Maker.FieldByName('MAKER_CD1').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_3').Value
                        := CDS_Maker.FieldByName('MAKER_CD2').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_4').Value
                        := CDS_Maker.FieldByName('MAKER_CD4').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_5').Value
                        := CDS_Maker.FieldByName('MAKER_CD5').AsString;
                  end
               else
                  if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                  = CDS_Maker.FieldByName('MAKER_CD4').AsString then
                  begin
                     CDSet3.FieldByName('A_MAKER_CD_2').Value
                        := CDS_Maker.FieldByName('MAKER_CD1').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_3').Value
                        := CDS_Maker.FieldByName('MAKER_CD2').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_4').Value
                        := CDS_Maker.FieldByName('MAKER_CD3').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_5').Value
                        := CDS_Maker.FieldByName('MAKER_CD5').AsString;
                  end
               else
                  if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                  = CDS_Maker.FieldByName('MAKER_CD5').AsString then
                  begin
                     CDSet3.FieldByName('A_MAKER_CD_2').Value
                        := CDS_Maker.FieldByName('MAKER_CD1').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_3').Value
                        := CDS_Maker.FieldByName('MAKER_CD2').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_4').Value
                        := CDS_Maker.FieldByName('MAKER_CD3').AsString;
                     CDSet3.FieldByName('A_MAKER_CD_5').Value
                        := CDS_Maker.FieldByName('MAKER_CD4').AsString;
                  end;

               FieldByName('A_INS_M2').Value := 0;
               FieldByName('A_INS_M3').Value := 0;
               FieldByName('A_INS_M4').Value := 0;
               FieldByName('A_INS_M5').Value := 0;
               FieldByName('A_INS_MONY').Value := 0;
               FieldByName('A_INS_BO').Value := 0;
               FieldByName('A_INS_PER').Value := 0;
               FieldByName('A_INS_S_MONY').Value := 0;
               FieldByName('A_BEF_PRC').Value := CDS_T_Cnslt.FieldByName('A_CNSLT_PRC').AsCurrency;
               FieldByName('A_QTY').Value := CDS_T_Cnslt.FieldByName('A_CONSULT_QTY').AsFloat;
               FieldByName('A_SER_PRC').Value := CDS_T_Cnslt.FieldByName('A_CNSLT_PRC').AsCurrency;
               FieldByName('A_SER_RAT').Value := 0;
               FieldByName('A_MONY').Value := CDS_T_Cnslt.FieldByName('A_CNSLT_MONY').AsCurrency;
               FieldByName('A_WIN_VEN_CD').Value := '';
               FieldByName('A_WIN_MONY').Value := 0;

               // 구매요구공통에서 예산번호를 가져와서 입찰 명세에 set한다.
               CDS_M_REQ.Active := False;
               with CDS_M_REQ.SQL do
                  begin
                     Clear;
                     ADD(' select 	 BUY_CLS,       	 ');
                     ADD('	 DEPT_CD,                ');
                     ADD('	 YR,                     ');
                     ADD('	 SEQ,                    ');
                     ADD('	 DTE,                    ');
                     ADD('	 TOT_MONY,               ');
                     ADD('	 MTR_CNT,                ');
                     ADD('	 BUY_REQ_RSN,            ');
                     ADD('	 REG_CD,                 ');
                     ADD('	 BUY_REQ_CLS,            ');
                     ADD('	 ACPTNO,                 ');
                     ADD('	 ACPT_DTE,               ');
                     ADD('	 CNSLT_END_CLS,          ');
                     ADD('	 PROC_END_CD,            ');
                     ADD('	 PROC_END_YN,            ');
                     ADD('	 BUD_AGRE_YN,            ');
                     ADD('	 BUD_AGRE_NO,            ');
                     ADD('	 SELECT_CLS,             ');
                     ADD('	 USER_DATE,              ');
                     ADD('	 ID                      ');
                     ADD('   from                                  ');
                     ADD('	GEBRCMST                         ');
                     ADD('  where                                  ');
                     ADD('        BUY_CLS = :I_BUY_CLS       ');
                     ADD('    AND DEPT_CD = :I_DEPT_CD       ');
                     ADD('    AND YR      = :I_YR            ');
                     ADD('    AND SEQ     = convert(integer, :I_SEQ)           ');
                     CDS_M_REQ.Parameters.ParamByName('I_BUY_CLS').Value := COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 1, 1);
                     CDS_M_REQ.Parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 2, 5));
                     CDS_M_REQ.Parameters.ParamByName('I_YR').Value := COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 7, 4);
                     CDS_M_REQ.Parameters.ParamByName('I_SEQ').Value := COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 11, 5);
                  end;
               CDS_M_REQ.Active := True;
               FieldByName('A_BUD_AGRE_NO').Value := CDS_M_REQ.FieldByName('BUD_AGRE_NO').AsString;
               FieldByName('A_BUD_AGRE_MONY').Value := CDS_M_REQ.FieldByName('TOT_MONY').AsFloat;

               // 입찰공통에 UPDATE
               with CDSet2 do
                  begin
                     Edit;
                     FieldByName('BUD_AGRE_NO').Value := CDS_M_REQ.FieldByName('BUD_AGRE_NO').AsString;
                     FieldByName('BUD_AGRE_MONY').Value := CDS_M_REQ.FieldByName('TOT_MONY').AsFloat;
                     Post;
                  end;

               FieldByName('A_CNSLT_NO').Value := CDSet2.FieldByName('CNSLT_NO').AsString;
               FieldByName('A_CONT_NO').Value := '';
               FieldByName('A_NOWIN_CNT').Value := 0;
               FieldByName('A_MID_MAN_YN').Value := 'N';
               FieldByName('A_END_YN').Value := 'N';
               FieldByName('B_ACCT_CD').Value := CDS_T_Cnslt.FieldByName('B_ACCT_CD').AsString;
               FieldByName('B_MTR_NM_KOR').Value := CDS_T_Cnslt.FieldByName('B_MTR_NM_KOR').AsString;
               FieldByName('B_SZ').Value := CDS_T_Cnslt.FieldByName('B_SZ').AsString;
               FieldByName('B_UNT').Value := CDS_T_Cnslt.FieldByName('B_UNT').AsString;
               FieldByName('B_INS_PRC').Value := CDS_T_Cnslt.FieldByName('B_INS_PRC').AsString;
               FieldByName('BUY_REQ_NO').Value := CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString;

               CDSet3.Post;

               CDS_T_Cnslt.Next;
            end;                                  // with end
      end;                                        // while end

   CDS_T_Cnslt.Active := False;
end;

procedure TGE3104S0.bbtSearchClick(Sender: TObject);
begin
   bbtSearch1.Enabled := False;                   // 입찰조회므로 품의조회 안됨.
   edtNum1.Enabled := False;
   sedYear1.Enabled := False;

   spb1.Visible := True;

   CDSet2.Active := False;
   CDSet3.Active := False;

   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try

      with CDSet2.SQL do
         begin
            Clear;
            ADD('select BID_CLS,               ');
            ADD('       DEPT_CD,               ');
            ADD('       YR,                    ');
            ADD('       SEQ,                   ');
            ADD('       NAT_CLS,               ');
            ADD('       WRK_DTE,               ');
            ADD('       INS_PER,               ');
            ADD('       TOT_MONY,              ');
            ADD('       PROC_END_CD,           ');
            ADD('       PROC_END_DTE,          ');
            ADD('       CNSLT_NO,              ');
            ADD('       BUD_AGRE_NO,           ');
            ADD('       BUD_AGRE_MONY,         ');
            ADD('       REM,                   ');
            ADD('       ID,                    ');
            ADD('       USER_DATE              ');
            ADD('from   GEBIDDCT                ');
            ADD('where  BID_CLS   = :I_BID_CLS  ');
            ADD('and    DEPT_CD   = :I_DEPT_CD  ');
            ADD('and    YR        = :I_YR       ');
            ADD('and    SEQ       = convert(integer, :I_SEQ)       ');
            CDSet2.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
            CDSet2.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
            CDSet2.Parameters.ParamByName('I_YR').Value := sedYear.Text;
            CDSet2.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
         end;

      with CDSet3.SQL do
         begin
            Clear;
            ADD(' select 	 A.BID_CLS      A_BID_CLS,                                                      ');
            ADD('	 A.DEPT_CD             A_DEPT_CD,                                         ');
            ADD('	 A.YR                  A_YR,                                              ');
            ADD('	 A.SEQ                 A_SEQ,                                             ');
            ADD('	 A.LINE_NO             A_LINE_NO,                                         ');
            ADD('	 A.SEQ_NO              A_SEQ_NO,                                          ');
            ADD('	 A.ACCT_CD             A_ACCT_CD,                                         ');
            ADD('	 A.BID_CLS_CD          A_BID_CLS_CD,                                      ');
            ADD('	 A.BID_GRP_CD          A_BID_GRP_CD,                                      ');
            ADD('  A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,	                ');
            ADD('	 A.ASSET_CLS           A_ASSET_CLS,                                       ');
            ADD('	 A.MTR_CD              A_MTR_CD,                                          ');
            ADD('	 A.MTR_SUBCD           A_MTR_SUBCD,                                       ');
            ADD('	 A.MAKER_CD_1          A_MAKER_CD_1,                                      ');
            ADD('	 A.INS_M1              A_INS_M1,                                          ');
            ADD('	 A.MAKER_CD_2          A_MAKER_CD_2,                                      ');
            ADD('	 A.INS_M2              A_INS_M2,                                          ');
            ADD('	 A.MAKER_CD_3          A_MAKER_CD_3,                                      ');
            ADD('	 A.INS_M3              A_INS_M3,                                          ');
            ADD('	 A.MAKER_CD_4          A_MAKER_CD_4,                                      ');
            ADD('	 A.INS_M4              A_INS_M4,                                          ');
            ADD('	 A.MAKER_CD_5          A_MAKER_CD_5,                                      ');
            ADD('	 A.INS_M5              A_INS_M5,                                          ');
            ADD('  A.INS_MONY            A_INS_MONY,                                        ');
            ADD('	 A.INS_BO              A_INS_BO,                                          ');
            ADD('	 A.INS_PER             A_INS_PER,                                         ');
            ADD('	 A.INS_S_MONY          A_INS_S_MONY,                                      ');
            ADD('	 A.BEF_PRC             A_BEF_PRC,                                         ');
            ADD('	 A.QTY                 A_QTY,                                             ');
            ADD('	 A.SER_PRC             A_SER_PRC,                                         ');
            ADD('	 A.SER_RAT             A_SER_RAT,                                         ');
            ADD('	 A.MONY                A_MONY,                                            ');
            ADD('	 A.WIN_VEN_CD          A_WIN_VEN_CD,                                      ');
            ADD('	 isnull(A.WIN_MONY, 0)   A_WIN_MONY,                                      ');
            ADD('  isnull(A.WIN_RAT, 0)    A_WIN_RAT,                                       ');
            ADD('	 A.REM                 A_REM,                                             ');
            ADD('	 A.BUD_AGRE_NO         A_BUD_AGRE_NO,                                     ');
            ADD('	 A.BUD_AGRE_MONY       A_BUD_AGRE_MONY,                                   ');
            ADD('	 A.CNSLT_NO            A_CNSLT_NO,                                        ');
            ADD('	 A.CONT_NO             A_CONT_NO,                                         ');
            ADD('	 isnull(A.NOWIN_CNT,0)  A_NOWIN_CNT,                                      ');
            ADD('	 A.MID_MAN_YN          A_MID_MAN_YN,                                      ');
            ADD('	 A.END_YN              A_END_YN,                                          ');
            ADD('	 isnull(A.CHO_MAKER_NO,0) A_CHO_MAKER_NO,                                 ');
            ADD('	 B.ACCT_CD             B_ACCT_CD,                                         ');
            ADD('	 B.MTR_NM_KOR          B_MTR_NM_KOR,                                      ');
            ADD('	 B.SZ                  B_SZ,                                              ');
            ADD('	 B.UNT                 B_UNT,                                             ');
            ADD('	 isnull(B.INS_PRC,0)      B_INS_PRC,                                      ');
            ADD('	 isnull(A.WIN_MONY,0) -   A.SER_PRC WIN_MIN_MONY,                         ');
            ADD('	 convert(char, '' '') BUY_REQ_NO,                                         ');
            ADD('	 convert(integer, ''0'')   WIN_CNT,                                       ');
            ADD('	 convert(char, '' '') WIN_VEN_NM,                                         ');
            ADD('  C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1             ');
            ADD('                     when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2             ');
            ADD('                     when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3             ');
            ADD('                     when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4             ');
            ADD('                     when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5             ');
            ADD('                     end),																		              ');
            ADD('  C_INS_MO 	= (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0)       ');
            ADD('                     end)																		              ');
            ADD('  from	GEBIDDDT A, GEMTCDIT B                                              ');
            ADD('  where   B.ASSET_CLS  = A.ASSET_CLS                                       ');
            ADD('  and     B.MTR_CD     = A.MTR_CD                                          ');
            ADD('  and     B.MTR_SUBCD  = A.MTR_SUBCD                                       ');
            ADD('  and     B.BUY_REQ_YN = ''Y''                                             ');
            ADD('  and     A.BID_CLS    = :I_BID_CLS                                        ');
            ADD('  and     A.DEPT_CD    = :I_DEPT_CD                                        ');
            ADD('  and     A.YR         = :I_YR                                             ');
            ADD('  and     A.SEQ        = convert(integer, :I_SEQ)                          ');
            CDSet3.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
            CDSet3.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
            CDSet3.Parameters.ParamByName('I_YR').Value := sedYear.Text;
            CDSet3.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
         end;

      CDSet2.Active := True;
      CDSet3.Active := True;

      if CDSet2.RecordCount > 0 then
         begin                                    // 입찰 내자(1), 외자(2)를 구분한다.
            if CDSet2.FieldByName('NAT_CLS').AsString = '2' then
               begin
                  ShowMessage('외자 관련 자료입니다, 확인 후 다시 하세요');
                  exit;
               end;
         end                                      // CDSet2.RecordCount end
      else
         begin
            ShowMessage('자료가 없습니다, 확인 후 다시 하세요');
            edtNum.SetFocus;
            exit;
         end;

      bbtDeleteM.Enabled := True;
      bbtSave.Enabled := True;

      Numed1.Value := CDSet2.FieldByName('INS_PER').AsFloat;
      stCnslt_no.Caption := CDSet3.FieldByName('A_CNSLT_NO').AsString;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3104S0.CDSet2_1AfterClose(DataSet: TDataSet);
var
   i: Integer;
begin
   for i := 0 to (ComponentCount - 1) do
      begin
         if (Components[i] is TWinControl) and (TWinControl(Components[i]).Tag <> 1) then
            Continue;

         if (Components[i] is TNumEdit) then
            TNumEdit(Components[i]).Text := '0'
         else
            if (Components[i] is TEdit) then
            TEdit(Components[i]).Clear
         else
            if (Components[i] is TStaticText) then
            TStaticText(Components[i]).Caption := '';
      end;
end;

procedure TGE3104S0.bbtInsertMClick(Sender: TObject);
var
   i: Integer;
   sTotMony: Single;
   BID_CLS, DEPT_CD, DEPT_CD_BAR, YR, NAT_CLS, WRK_DTE: string;
   INS_PER, TOT_MONY, COUNT: string;
   CNSLT_NO, BUD_AGRE_NO, REM, ID, USER_DATE: string;

   D_LINE_NO, D_SEQ_NO, D_ACCT_CD, D_BID_CLS_CD, D_BID_GRP_CD, D_ASSET_CLS,
      D_MTR_CD, D_MTR_SUBCD, D_MAKER_CD_1, D_INS_M1, D_MAKER_CD_2,
      D_INS_M2, D_MAKER_CD_3, D_INS_M3, D_MAKER_CD_4, D_INS_M4,
      D_MAKER_CD_5, D_INS_M5, D_INS_MONY, D_INS_BO, D_INS_PER, D_INS_S_MONY,
      D_BEF_PRC, D_SER_PRC, D_SER_RAT, D_MONY, D_REM, D_BUD_AGRE_NO,
      D_QTY, D_END_YN, D_INS_PRC, D_STATE, BID_NO, BUY_CLS, BUY_DEPT, B_YR, B_SEQ,
      CNSLT_CLS, C_YR, C_SEQ: Variant;

begin
   BID_CLS := stxType.Caption;                    // 입찰번호
   DEPT_CD := stxDept.Caption;
   DEPT_CD_BAR := ConCatDept(stxDept.Caption);
   YR := IntToStr(sedYear.Value);
   NAT_CLS := CDSet2.FieldByName('NAT_CLS').AsString; // 수입여부
   WRK_DTE := dbedWrkDte.Text;                    // 작업일자
   INS_PER := CDSet2.FieldByName('INS_PER').AsString; // 보험%
   CNSLT_NO := CDSet2.FieldByName('CNSLT_NO').AsString; // 품의서번호
   BUD_AGRE_NO := dbedBud.Text;                   // 예산합의번호
   REM := dbedRem.Text;                           // 비고
   ID := s_UserId;                                // ID
   USER_DATE := DateToStr(DTP1.Date);             // User_Date

   D_LINE_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_SEQ_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_ACCT_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_BID_CLS_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_BID_GRP_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_ASSET_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MTR_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MTR_SUBCD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MAKER_CD_1 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_M1 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MAKER_CD_2 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_M2 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MAKER_CD_3 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_M3 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MAKER_CD_4 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_M4 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MAKER_CD_5 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_M5 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_MONY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_BO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_PER := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_S_MONY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_BEF_PRC := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_SER_PRC := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_SER_RAT := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MONY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_REM := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_BUD_AGRE_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_QTY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_END_YN := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_PRC := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_STATE := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BID_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BUY_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BUY_DEPT := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   B_YR := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   B_SEQ := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   CNSLT_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   C_YR := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   C_SEQ := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);

   i := 0;
   sTotMony := 0;
   with CDSet3 do
      begin
         First;
         while not (EOF) do
            begin
               D_LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               D_SEQ_NO[i] := FieldByName('A_SEQ_NO').AsString;
               D_ACCT_CD[i] := FieldByName('A_ACCT_CD').AsString;
               D_BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;

               if not ((FieldByName('A_BID_CLS_CD').AsString > '0') and
                  (FieldByName('A_BID_CLS_CD').AsString < '6')) then
                  begin
                     showmessage('계약방법을 확인 후 다시 입력하세요!!');
                     Exit;
                  end;

               if FieldByName('A_BID_CLS_CD').AsString = '' then
                  begin
                     ShowMessage('입찰방법 입력이 누락되었습니다, 확인 후 다시 작업하세요!!');
                     Exit;
                  end;

               if ((FieldByName('A_BID_CLS_CD').AsString = '2') or
                  (FieldByName('A_BID_CLS_CD').AsString = '4') or
                  (FieldByName('A_BID_CLS_CD').AsString = '5')) and
                  (FieldByName('A_BID_GRP_CD').AsString = '') then
                  D_BID_GRP_CD[i] := '1'
               else
                  D_BID_GRP_CD[i] := FieldByName('A_BID_GRP_CD').AsString;

               D_ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
               D_MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               D_MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
               D_MAKER_CD_1[i] := FieldByName('A_MAKER_CD_1').AsString;
               D_INS_M1[i] := FieldByName('A_INS_M1').AsString;
               D_MAKER_CD_2[i] := FieldByName('A_MAKER_CD_2').AsString;
               D_INS_M2[i] := FieldByName('A_INS_M2').AsString;
               D_MAKER_CD_3[i] := FieldByName('A_MAKER_CD_3').AsString;
               D_INS_M3[i] := FieldByName('A_INS_M3').AsString;
               D_MAKER_CD_4[i] := FieldByName('A_MAKER_CD_4').AsString;
               D_INS_M4[i] := FieldByName('A_INS_M4').AsString;
               D_MAKER_CD_5[i] := FieldByName('A_MAKER_CD_5').AsString;
               D_INS_M5[i] := FieldByName('A_INS_M5').AsString;
               D_INS_MONY[i] := FieldByName('A_INS_MONY').AsString;
               D_INS_BO[i] := FieldByName('A_INS_BO').AsString;
               D_INS_PER[i] := FieldByName('A_INS_PER').AsString;
               D_INS_S_MONY[i] := FieldByName('A_INS_S_MONY').AsString;
               D_BEF_PRC[i] := FieldByName('A_BEF_PRC').AsString;
               D_SER_PRC[i] := FieldByName('A_SER_PRC').AsString;
               D_SER_RAT[i] := FieldByName('A_SER_RAT').AsString;
               D_MONY[i] := FieldByName('A_MONY').AsString;
               sTotMony := sTotMony
                  + FieldByName('A_MONY').AsFloat; // 합계금액
               D_REM[i] := FieldByName('A_REM').AsString;
               D_BUD_AGRE_NO[i] := FieldByName('A_BUD_AGRE_NO').AsString;
               D_QTY[i] := FieldByName('A_QTY').AsString;
               D_END_YN[i] := FieldByName('A_END_YN').AsString;
               D_INS_PRC[i] := FieldByName('B_INS_PRC').AsString;
               D_STATE[i] := 'I';
               BID_NO[i] := '';
               BUY_CLS[i] := COPY((FieldByName('BUY_REQ_NO').AsString), 1, 1);
               BUY_DEPT[i] := DeleteBar(COPY((FieldByName('BUY_REQ_NO').AsString), 2, 5));
               B_YR[i] := COPY((FieldByName('BUY_REQ_NO').AsString), 7, 4);
               B_SEQ[i] := COPY((FieldByName('BUY_REQ_NO').AsString), 11, 5);
               CNSLT_CLS[i] := stxType1.Caption;
               C_YR[i] := sedYear1.Value;
               C_SEQ[i] := edtNum1.Text;

               Next;
               Inc(i);                            // i을 증가 시킨다.
            end;                                  { while end }
      end;                                        { with end }

   COUNT := IntToStr(i);
   TOT_MONY := FloatToStr(sTotMony);

   // 공통추가는 명세도 추가다.

   rv := ge0_t_01_030(BID_CLS, DEPT_CD, DEPT_CD_BAR, YR, NAT_CLS, WRK_DTE, INS_PER, TOT_MONY,
      CNSLT_NO, BUD_AGRE_NO, REM, ID, USER_DATE, COUNT,
      D_LINE_NO, D_SEQ_NO, D_ACCT_CD, D_BID_CLS_CD, D_BID_GRP_CD,
      D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD, D_MAKER_CD_1,
      D_INS_M1, D_MAKER_CD_2, D_INS_M2, D_MAKER_CD_3,
      D_INS_M3, D_MAKER_CD_4, D_INS_M4, D_MAKER_CD_5,
      D_INS_M5, D_INS_MONY, D_INS_BO, D_INS_PER, D_INS_S_MONY,
      D_BEF_PRC, D_SER_PRC, D_SER_RAT, D_MONY, D_REM, D_BUD_AGRE_NO,
      D_QTY, D_END_YN, D_INS_PRC, BID_NO, BUY_CLS, BUY_DEPT, B_YR, B_SEQ,
      CNSLT_CLS, C_YR, C_SEQ);

   // 서버를 점검한다.
//   prCheckConnection;

   if rv <= 0 then
      showmessage('입찰추가에 오류가 있습니다.')
   else
      begin
         bbtInsertM.Enabled := False;
         bbtSearch.Enabled := True;
         edtNum.Text := IntToStr(rv);             // 새로운 seq부여
         bbtSearch.Enabled := False;
         showmessage('입찰추가 작업이  완료 되었습니다.');
      end;
end;

procedure TGE3104S0.bbtSaveClick(Sender: TObject);
var
   i: integer;
   sTotMony: Single;
   COUNT: string;
   WRK_DTE: string;
   M_INS_PER: string;
   TOT_MONY: string;
   M_REM: string;
   ID: string;
   USER_DATE: string;
   SEQ_NO: Variant;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   MAKER_CD_1: Variant;
   INS_M1: Variant;
   MAKER_CD_2: Variant;
   INS_M2: Variant;
   MAKER_CD_3: Variant;
   INS_M3: Variant;
   MAKER_CD_4: Variant;
   INS_M4: Variant;
   MAKER_CD_5: Variant;
   INS_M5: Variant;
   INS_MONY: Variant;
   INS_BO: Variant;
   T_INS_PER: Variant;
   INS_S_MONY: Variant;
   BEF_PRC: Variant;
   SER_PRC: Variant;
   SER_RAT: Variant;
   MONY: Variant;
   T_REM: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   D_INS_PRC: Variant;

begin
   BID_CLS := stxType.Caption;                    // 입찰번호
   DEPT_CD := stxDept.Caption;
   YR := IntToStr(sedYear.Value);
   SEQ := edtNum.Text;
   WRK_DTE := dbedWrkDte.Text;                    // 작업일자
   M_INS_PER := CDSet2.FieldByName('INS_PER').AsString; // 보험%
   M_REM := dbedRem.Text;                         // 비고
   ID := s_UserId;                                // ID
   USER_DATE := DateToStr(DTP1.Date);             // User_Date

   SEQ_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BID_CLS_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BID_GRP_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   MAKER_CD_1 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_M1 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   MAKER_CD_2 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_M2 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   MAKER_CD_3 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_M3 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   MAKER_CD_4 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_M4 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   MAKER_CD_5 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_M5 := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_MONY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_BO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   T_INS_PER := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   INS_S_MONY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BEF_PRC := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   SER_PRC := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   SER_RAT := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   MONY := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   T_REM := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   LINE_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   CNSLT_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   C_YR := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   C_SEQ := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_ASSET_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MTR_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MTR_SUBCD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_INS_PRC := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);

   i := 0;
   sTotMony := 0;
   with CDSet3 do
      begin
         First;
         while not (EOF) do
            begin
               BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;

               if not ((FieldByName('A_BID_CLS_CD').AsString > '0') and
                  (FieldByName('A_BID_CLS_CD').AsString < '6')) then
                  begin
                     showmessage('계약방법을 확인 후 다시 입력하세요!!');
                  end;

               if FieldByName('A_BID_CLS_CD').AsString = '' then
                  begin
                     ShowMessage('계약방법 입력이 누락되었습니다, 확인 후 다시 작업하세요!!');
                     Exit;
                  end;

               if ((FieldByName('A_BID_CLS_CD').AsString = '2') or
                  (FieldByName('A_BID_CLS_CD').AsString = '4') or
                  (FieldByName('A_BID_CLS_CD').AsString = '5')) and
                  (FieldByName('A_BID_GRP_CD').AsString = '') then
                  BID_GRP_CD[i] := '1'
               else
                  BID_GRP_CD[i] := FieldByName('A_BID_GRP_CD').AsString;

               SEQ_NO[i] := FieldByName('A_SEQ_NO').AsString;
               MAKER_CD_1[i] := FieldByName('A_MAKER_CD_1').AsString;
               INS_M1[i] := FieldByName('A_INS_M1').AsString;
               MAKER_CD_2[i] := FieldByName('A_MAKER_CD_2').AsString;
               INS_M2[i] := FieldByName('A_INS_M2').AsString;
               MAKER_CD_3[i] := FieldByName('A_MAKER_CD_3').AsString;
               INS_M3[i] := FieldByName('A_INS_M3').AsString;
               MAKER_CD_4[i] := FieldByName('A_MAKER_CD_4').AsString;
               INS_M4[i] := FieldByName('A_INS_M4').AsString;
               MAKER_CD_5[i] := FieldByName('A_MAKER_CD_5').AsString;
               INS_M5[i] := FieldByName('A_INS_M5').AsString;
               INS_MONY[i] := FieldByName('A_INS_MONY').AsString;
               INS_BO[i] := FieldByName('A_INS_BO').AsString;
               T_INS_PER[i] := FieldByName('A_INS_PER').AsString;
               INS_S_MONY[i] := FieldByName('A_INS_S_MONY').AsString;
               BEF_PRC[i] := FieldByName('A_BEF_PRC').AsString;
               SER_PRC[i] := FieldByName('A_SER_PRC').AsString;
               SER_RAT[i] := FieldByName('A_SER_RAT').AsString;
               MONY[i] := FieldByName('A_MONY').AsString;
               T_REM[i] := FieldByName('A_REM').AsString;
               LINE_NO[i] := FieldByName('A_LINE_NO').AsString;

               CNSLT_CLS[i] := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
               C_YR[i] := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
               C_SEQ[i] := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);
               D_ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
               D_MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               D_MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
               D_INS_PRC[i] := FieldByName('B_INS_PRC').AsString;

               sTotMony := sTotMony
                  + FieldByName('A_MONY').AsFloat; // 합계금액

               Next;
               Inc(i);                            // i을 증가 시킨다.
            end;                                  { while end }
      end;                                        { with end }

   COUNT := IntToStr(i);
   TOT_MONY := FloatToStr(sTotMony);

   rv := ge0_t_01_032(COUNT, WRK_DTE, M_INS_PER, TOT_MONY, M_REM, ID, USER_DATE,
      SEQ_NO, BID_CLS_CD, BID_GRP_CD, MAKER_CD_1,
      INS_M1, MAKER_CD_2, INS_M2, MAKER_CD_3, INS_M3,
      MAKER_CD_4, INS_M4, MAKER_CD_5, INS_M5, INS_MONY,
      INS_BO, T_INS_PER, INS_S_MONY, BEF_PRC, SER_PRC,
      SER_RAT, MONY, T_REM, BID_CLS, DEPT_CD, YR, SEQ, LINE_NO,
      CNSLT_CLS, C_YR, C_SEQ, D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD,
      D_INS_PRC);

   // 서버를 점검한다.
//   prCheckConnection;

   if rv <= 0 then
      showmessage('저장작업에 오류가 있습니다.')
   else
      begin
         bbtSave.Enabled := False;
         showmessage('저장 작업이 성공했습니다.');
      end;
end;

procedure TGE3104S0.bbtDeleteMClick(Sender: TObject);
var
   i: integer;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   D_LINE_NO: Variant;
   D_SEQ_NO: Variant;
   COUNT: Single;
   D_ASSET_CLS: Variant;
   D_MTR_CD: Variant;
   D_MTR_SUBCD: Variant;
   BID_NO: string;
   BUY_CLS: Variant;
   BUY_DEPT: Variant;
   B_YR: Variant;
   B_SEQ: Variant;
   CNSLT_CLS: Variant;
   C_YR: Variant;
   C_SEQ: Variant;

begin
   if (MessageBox(Self.Handle, '내자 입찰자료를 모두 삭제할까요?', '삭제',
      mb_IconQuestion + mb_YesNo) = idNo) then
      Exit;

   BID_CLS := stxType.Caption;                    // 입찰번호
   DEPT_CD := stxDept.Caption;
   YR := IntToStr(sedYear.Value);
   SEQ := edtNum.Text;
   BID_NO := '';

   D_LINE_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_SEQ_NO := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_ASSET_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MTR_CD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   D_MTR_SUBCD := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BUY_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   BUY_DEPT := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   B_YR := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   B_SEQ := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   CNSLT_CLS := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   C_YR := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);
   C_SEQ := VarArrayCreate([0, CDSet3.RecordCount - 1], VarOleStr);

   i := 0;
   with CDSet3 do
      begin
         First;
         while not (EOF) do
            begin
               BID_CLS := stxType.Caption;        // 입찰번호
               DEPT_CD := stxDept.Caption;
               YR := IntToStr(sedYear.Value);
               SEQ := edtNum.Text;

               D_LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               D_SEQ_NO[i] := FieldByName('A_SEQ_NO').AsString;
               D_ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
               D_MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               D_MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;

               CNSLT_CLS[i] := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
               DEPT_CD := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
               C_YR[i] := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
               C_SEQ[i] := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);

               CDS_T_Cnslt.Active := False;
               with CDS_T_Cnslt.SQL do
                  begin
                     Clear;
                     ADD('select DISTINCT                                               ');
                     ADD('       A.CNSLT_CLS              A_CNSLT_CLS,                         ');
                     ADD('       A.DEPT_CD                A_DEPT_CD,                           ');
                     ADD('       A.YR                     A_YR,                                ');
                     ADD('       A.SEQ                    A_SEQ,                               ');
                     ADD('       A.LINE_NO                A_LINE_NO,                           ');
                     ADD('       A.CNSLT_CLS_CD           A_CNSLT_CLS_CD,                      ');
                     ADD('       A.CNSLT_GRP              A_CNSLT_GRP,                         ');
                     ADD('       A.ASSET_CLS              A_ASSET_CLS,                         ');
                     ADD('       A.MTR_CD                 A_MTR_CD,                            ');
                     ADD('       A.MTR_SUBCD              A_MTR_SUBCD,                         ');
                     ADD('       A.CASE_UNT               A_CASE_UNT,                          ');
                     ADD('       A.CONV_QTY               A_CONV_QTY,                          ');
                     ADD('       A.CONSULT_QTY            A_CONSULT_QTY,                       ');
                     ADD('       A.CNSLT_PRC              A_CNSLT_PRC,                         ');
                     ADD('       A.CNSLT_MONY             A_CNSLT_MONY,                        ');
                     ADD('       A.BUY_REQ_NO             A_BUY_REQ_NO,                        ');
                     ADD('       A.CONT_NO                A_CONT_NO,                           ');
                     ADD('       A.ACPTNO                 A_ACPTNO,                            ');
                     ADD('       A.BUY_REQ_QTY            A_BUY_REQ_QTY,                       ');
                     ADD('       A.BID_NO                 A_BID_NO,                            ');
                     ADD('       A.RE_CNSLT_YN            A_RE_CNSLT_YN,                       ');
                     ADD('       A.B_BID_NO               A_B_BID_NO,                          ');
                     ADD('       A.LOW_APP_MONY           A_LOW_APP_MONY,                      ');
                     ADD('       B.MTR_NM_KOR             B_MTR_NM_KOR,                        ');
                     ADD('       B.SZ                     B_SZ,                                ');
                     ADD('       B.UNT                    B_UNT,                               ');
                     ADD('       B.ACCT_CD                B_ACCT_CD,                           ');
                     ADD('       B.MAKER_CD               B_MAKER_CD,                          ');
                     ADD('       isnull(B.INS_PRC,0) B_INS_PRC,                   ');
                     ADD('       C.VENDOR_CD 				C_VENDOR_CD                                  ');
                     ADD('from   GECNSTDT A, GEMTCDIT B, GEBRDEST C                     ');
                     ADD('Where  A.ASSET_CLS    = B.ASSET_CLS                           ');
                     ADD('AND    A.MTR_CD       = B.MTR_CD                              ');
                     ADD('AND    A.MTR_SUBCD    = B.MTR_SUBCD                           ');
                     ADD('AND    C.BUY_CLS      =* Substring(A.BUY_REQ_NO,1,1)              ');
                     ADD('AND    C.DEPT_CD      =* rtrim(str_Replace(Substring(A.BUY_REQ_NO,2,5),''-'', '' ''))   ');
                     ADD('AND    C.YR           =* Substring(A.BUY_REQ_NO,7,4)              ');
                     ADD('AND    C.SEQ          =* convert(integer, (Substring(A.BUY_REQ_NO,11,5)))  ');
                     ADD('AND    B.BUY_REQ_YN   = ''Y''                                   ');
                     ADD('AND    A.CNSLT_CLS    = :I_CNSLT_CLS                    ');
                     ADD('AND    A.DEPT_CD      = :I_DEPT_CD                      ');
                     ADD('AND    A.YR           = :I_YR                           ');
                     ADD('AND    A.SEQ          = convert(integer, :I_SEQ)                           ');
                     ;
                     CDS_T_Cnslt.Parameters.ParamByName('I_CNSLT_CLS').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 1, 1);
                     CDS_T_Cnslt.Parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((FieldByName('A_CNSLT_NO').AsString), 2, 5));
                     CDS_T_Cnslt.Parameters.ParamByName('I_YR').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 7, 4);
                     CDS_T_Cnslt.Parameters.ParamByName('I_SEQ').Value := COPY((FieldByName('A_CNSLT_NO').AsString), 11, 5);
                  end;
               CDS_T_Cnslt.Active := True;

               BUY_CLS[i] := COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 1, 1);
               BUY_DEPT[i] := DeleteBar(COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 2, 5));
               B_YR[i] := COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 7, 4);
               B_SEQ[i] := COPY((CDS_T_Cnslt.FieldByName('A_BUY_REQ_NO').AsString), 11, 5);

               Next;
               Inc(i);                            // i을 증가 시킨다.
            end;                                  { while end }
      end;                                        { with end }

   COUNT := i;

   rv := ge0_t_01_031(BID_CLS, DEPT_CD, YR, SEQ, D_LINE_NO, D_SEQ_NO, COUNT,
      D_ASSET_CLS, D_MTR_CD, D_MTR_SUBCD, BID_NO, BUY_CLS,
      BUY_DEPT, B_YR, B_SEQ, CNSLT_CLS, C_YR, C_SEQ);

   // 서버를 점검한다.
//   prCheckConnection;

   if rv <= 0 then
      showmessage('삭제작업에 오류가 있습니다.')
   else
      begin
         bbtDeleteM.Enabled := False;
         CDSet2.Close;
         CDSet3.Close;
         showmessage('삭제 작업이 성공했습니다.');
      end;
end;

procedure TGE3104S0.CDSet2_1AfterEdit(DataSet: TDataSet);
begin
   bbtSave.Enabled := True;
end;

procedure TGE3104S0.bbt3106Click(Sender: TObject);
begin                                             // 응찰보증금 등록
   if (GE3106S0 = nil) then
      Application.CreateForm(TGE3106S0, GE3106S0)
   else
      BringWindowToTop(GE3106S0.Handle);

   GE3106S0.stxType.Caption := stxType.Caption;
   GE3106S0.stxDept.Caption := stxDept.Caption;
   GE3106S0.sedYear.Text := sedYear.Text;
   GE3106S0.edtNum.Text := edtNum.Text;
end;

procedure TGE3104S0.spb1Click(Sender: TObject);
begin
   bbtSearch.Enabled := False;
   sedYear.Enabled := True;
   edtNum.Enabled := True;

   bbtSearch1.Enabled := True;
   sedYear1.Enabled := True;
   edtNum1.Enabled := True;

   //   CDSet2.Active := False;
   //   CDSet2.Active := True;

   //   CDSet3.Active := False;
   //   CDSet3.Active := True;
end;

procedure TGE3104S0.spb2Click(Sender: TObject);
begin
   bbtSearch.Enabled := True;
   sedYear.Enabled := True;
   edtNum.Enabled := True;

   bbtSearch1.Enabled := False;
   sedYear1.Enabled := False;
   edtNum1.Enabled := False;

end;

procedure TGE3104S0.spb3Click(Sender: TObject);
begin
   if CDSet3.Active then
      begin
         with CDSet3 do
            begin
               case rg1.ItemIndex of
                  0:
                     begin                        // 연번 인 경우
                        Filtered := False;
                        Filter := '';
                        //                    IndexFieldNames := 'A_SEQ_NO';
                        Filtered := True;
                     end;
                  1:
                     begin                        // 구룹별 인 경우
                        Filtered := False;
                        Filter := '';
                        Filter := Filter + 'A_BID_GRP_CD >= ''' + ed1.Text
                           + ''' And A_BID_GRP_CD <= '''
                           + ed1.Text + '''';
                        //                    IndexFieldNames := 'A_BID_GRP_CD;A_SEQ_NO';
                        Filtered := True;
                     end;
                  2:
                     begin                        // 계약방법별 인 경우
                        Filtered := False;
                        Filter := '';
                        Filter := Filter + 'A_BID_CLS_CD >= ''' + ed1.Text
                           + ''' And A_BID_CLS_CD <= ''' + ed1.Text
                           + '''';
                        //                    IndexFieldNames := 'A_BID_CLS_CD';
                        Filtered := True;
                     end;
                  3: Filtered := False;
               end;                               // case end
            end;                                  // with CDSet3 end
      end;                                        // if end
end;

procedure TGE3104S0.rg1Click(Sender: TObject);
begin
   case rg1.ItemIndex of
      0:
         begin                                    // 연번
            Label25.Visible := False;
            Label26.Visible := False;
            ed1.Visible := False;
            spb3.Visible := True;
         end;
      1:
         begin                                    // 구룹 별
            Label25.Visible := True;
            Label26.Visible := False;
            ed1.Visible := True;
            spb3.Visible := True;
         end;
      2:
         begin                                    // 계약방법 별
            Label25.Visible := False;
            Label26.Visible := True;
            ed1.Visible := True;
            spb3.Visible := True;
         end;
      3:
         begin                                    // 전체
            CDSet3.Filtered := False;             // 만약 필터를 사용했다면 원 상태로 set.
            Label25.Visible := False;
            Label26.Visible := False;
            ed1.Visible := False;
            spb3.Visible := False;
         end;
   end;                                           // case end
end;

procedure TGE3104S0.DBSumList1SumListChanged(Sender: TObject);
begin
   if CDSet3.Active then
      begin
         // 합계금액
         stTotMony.Caption := format('%m', [DBSumList1.SumCollection.items[0].SumValue]);
      end;
end;

procedure TGE3104S0.dbgdDetailKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      begin
         key := 0;
         PostMessage(dbgdDetail.Handle, WM_KEYDOWN, VK_Tab, 0);
         PostMessage(dbgdDetail.Handle, WM_KEYDOWN, VK_DOWN, 0);
         PostMessage(dbgdDetail.Handle, WM_KEYDOWN, VK_Left, 0);
      end;
end;

procedure TGE3104S0.dbgdDetailColExit(Sender: TObject);
begin
   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
   //  if CDSet3.State = dsInsert then  exit;
   case dbgdDetail.SelectedIndex of
      0:
         begin
            if not ((CDSet3.FieldByName('A_BID_CLS_CD').AsString > '0') and
               (CDSet3.FieldByName('A_BID_CLS_CD').AsString < '6')) then
               begin
                  showmessage('계약방법을 확인 후 다시 입력하세요!!');
               end;
         end;
      12:
         begin
            price_check;
         end;                                     // 보험약가 1 - 보험조사가
      14:
         begin
            price_check;
         end;                                     // 보험약가 2
      16:
         begin
            price_check;
         end;                                     // 보험약가 3
      18:
         begin
            price_check;
         end;                                     // 보험약가 4
      20:
         begin
            price_check;
         end;                                     // 보험약가 5
      23:
         begin                                    // 보험 %
            with CDSet3 do
               begin
                  // 보험 조사가를 계산한다.
                  Edit;
                  FieldByName('A_INS_S_MONY').AsFloat
                     := FieldByName('A_INS_BO').AsFloat
                     * (FieldByName('A_INS_PER').AsFloat / 100);

                  // 보험조사가와 종전가를 비교
                  // 보험조사가 = 0인 경우 종전가 set
                  if FieldByName('A_INS_S_MONY').AsFloat = 0 then
                     FieldByName('A_SER_PRC').AsFloat
                        := FieldByName('A_BEF_PRC').AsFloat
                  else                            // 종전가가 = 0인 경우 종전가 set
                     if FieldByName('A_BEF_PRC').AsFloat = 0 then
                     FieldByName('A_SER_PRC').AsFloat
                        := FieldByName('A_INS_S_MONY').AsFloat
                  else                            // 보험조사가, 종전가 <> 0 인 경우
                     if FieldByName('A_INS_S_MONY').AsFloat
                     < FieldByName('A_BEF_PRC').AsFloat then
                     FieldByName('A_SER_PRC').AsFloat
                        := FieldByName('A_INS_S_MONY').AsFloat
                  else
                     // 종전가를 조사가에
                     FieldByName('A_SER_PRC').AsFloat
                        := FieldByName('A_BEF_PRC').AsFloat;

                  //  조사비율 << (조사가 / 보.병) * 100
                  if (FieldByName('A_SER_PRC').AsFloat <> 0) and
                     (FieldByName('A_INS_BO').AsFloat <> 0) then
                     begin
                        FieldByName('A_SER_RAT').AsFloat
                           := (FieldByName('A_SER_PRC').AsFloat
                           / FieldByName('A_INS_BO').AsFloat) * 100;
                     end
                  else
                     begin
                        FieldByName('A_SER_RAT').AsFloat := 0;
                     end;

                  // 종전가나 보험 조사가 중 낮은 단가로 곱함.
                  FieldByName('A_MONY').AsFloat
                     := FieldByName('A_QTY').AsFloat
                     * FieldByName('A_SER_PRC').AsFloat;

                  Post;
               end;                               // with cdset3 end
         end;                                     // case 23 end
      25:
         begin
            price_check;
         end;                                     // 종전가
      26:
         begin
            // 종전가나 보험 조사가 중 낮은 단가로 곱함.
            with CDSet3 do
               begin
                  Edit;

                  //  조사비율 << (조사가 / 보.병) * 100
                  if (FieldByName('A_SER_PRC').AsFloat <> 0) and
                     (FieldByName('A_INS_BO').AsFloat <> 0) then
                     begin
                        FieldByName('A_SER_RAT').AsFloat
                           := (FieldByName('A_SER_PRC').AsFloat
                           / FieldByName('A_INS_BO').AsFloat) * 100;
                     end
                  else
                     begin
                        FieldByName('A_SER_RAT').AsFloat := 0;
                     end;

                  FieldByName('A_MONY').AsFloat
                     := FieldByName('A_QTY').AsFloat
                     * FieldByName('A_SER_PRC').AsFloat;
                  Post;
               end;
         end;
   end;                                           // case ends....
end;

procedure TGE3104S0.price_check;
var
   i, j: Integer;
   low_value: array[0..9] of Double;

begin
   with CDSet3 do
      begin
         low_value[0] := FieldByName('A_INS_M1').AsFloat;
         low_value[1] := FieldByName('A_INS_M2').AsFloat;
         low_value[2] := FieldByName('A_INS_M3').AsFloat;
         low_value[3] := FieldByName('A_INS_M4').AsFloat;
         low_value[4] := FieldByName('A_INS_M5').AsFloat;

         for i := 0 to 4 do
            begin
               for j := i + 1 to 4 do
                  begin
                     if (low_value[i] = 0) or
                        ((low_value[j] <> 0) and
                        (low_value[i] > low_value[j])) then
                        begin
                           low_value[9] := low_value[i];
                           low_value[i] := low_value[j];
                           low_value[j] := low_value[9];
                        end;
                  end;                            // for j end
            end;                                  // for i end

         Edit;
         FieldByName('A_INS_BO').AsFloat := low_value[0];

         // 보험 조사가를 조사한다.
         FieldByName('A_INS_S_MONY').AsFloat
            := FieldByName('A_INS_BO').AsFloat
            * (FieldByName('A_INS_PER').AsFloat / 100);

         // 보험조사가와 종전가를 비교
         // 보험조사가 = 0인 경우 종전가 set
         if FieldByName('A_INS_S_MONY').AsFloat = 0 then
            FieldByName('A_SER_PRC').AsFloat
               := FieldByName('A_BEF_PRC').AsFloat
         else                                     // 종전가가 = 0인 경우 종전가 set
            if FieldByName('A_BEF_PRC').AsFloat = 0 then
            FieldByName('A_SER_PRC').AsFloat
               := FieldByName('A_INS_S_MONY').AsFloat
         else                                     // 보험조사가, 종전가 <> 0 인 경우
            if FieldByName('A_INS_S_MONY').AsFloat
            < FieldByName('A_BEF_PRC').AsFloat then
            FieldByName('A_SER_PRC').AsFloat
               := FieldByName('A_INS_S_MONY').AsFloat
         else
            // 종전가를 조사가에
            FieldByName('A_SER_PRC').AsFloat
               := FieldByName('A_BEF_PRC').AsFloat;

         //  조사비율 << (조사가 / 보.병) * 100
         if (FieldByName('A_SER_PRC').AsFloat <> 0) and
            (FieldByName('A_INS_BO').AsFloat <> 0) then
            begin
               FieldByName('A_SER_RAT').AsFloat
                  := (FieldByName('A_SER_PRC').AsFloat
                  / FieldByName('A_INS_BO').AsFloat) * 100;
            end
         else
            begin
               FieldByName('A_SER_RAT').AsFloat := 0;
            end;

         // 예정가 << 수량 * 조사가
         FieldByName('A_MONY').AsFloat
            := FieldByName('A_QTY').AsFloat
            * FieldByName('A_SER_PRC').AsFloat;

         post;
      end;                                        // with end
end;

procedure TGE3104S0.CDSet3_1lupBidNMChange(Sender: TField);
begin
   //   showmessage(Sender.AsString);
end;

procedure TGE3104S0.spb4Click(Sender: TObject);
begin
   // 보험 % 적용 routine;
   case MessageDlg('SET 하신 보험 %을 적용하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) of
      mrNo:
         begin
            CDSet2.edit;
            Numed1.Value := CDSet2.FieldByName('INS_PER').AsFloat;
            CDSet2.post;
            Exit;
         end;
   end;

   // 보험 %을 옮겨준다.
   CDSet2.edit;
   CDSet2.FieldByName('INS_PER').AsFloat := Numed1.Value;
   CDSet2.post;

   with CDSet3 do
      begin
         if CDSet3.Active then
            First;
         while not eof do
            begin
               edit;

               // 보험 %을 하단에 적용한다.
               FieldByName('A_INS_PER').AsFloat
                  := CDSet2.FieldByName('INS_PER').AsFloat;
               // 보험 조사가를 계산한다.
               FieldByName('A_INS_S_MONY').AsFloat
                  := FieldByName('A_INS_BO').AsFloat
                  * (CDSet2.FieldByName('INS_PER').AsFloat / 100);

               if FieldByName('A_INS_S_MONY').AsFloat
                  < FieldByName('A_BEF_PRC').AsFloat then
                  FieldByName('A_SER_PRC').AsFloat
                     := FieldByName('A_INS_S_MONY').AsFloat
               else
                  FieldByName('A_SER_PRC').AsFloat
                     := FieldByName('A_BEF_PRC').AsFloat;

               FieldByName('A_MONY').AsFloat
                  := FieldByName('A_QTY').AsFloat
                  * FieldByName('A_SER_PRC').AsFloat;

               post;
               Next;
            end;
      end;                                        // with end
end;

procedure TGE3104S0.dbgdDetailTitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDSet3.IndexFieldNames := Column.FieldName;
end;

procedure TGE3104S0.CDSet3_1BeforeInsert(DataSet: TDataSet);
begin                                             // 품의에 의한 set 일 경우는 삽입이 가능하고 입찰번호를 읽은 후 추가는 안됨.
   if CDS_T_Cnslt.Active then
      Exit
   else
      Abort;
end;

procedure TGE3104S0.edtNum1Change(Sender: TObject);
begin                                             // 품의번호
   if Length(FloatToStr(edtNum1.Value)) = edtNum1.MaxLength then
      bbtSearch1.SetFocus;
end;

procedure TGE3104S0.edtNumChange(Sender: TObject);
begin                                             // 입찰번호
   if Length(FloatToStr(edtNum.Value)) = edtNum.MaxLength then
      bbtSearch.SetFocus;
end;

procedure TGE3104S0.N1Click(Sender: TObject);
begin
   if GE3110S0 = nil then
      Application.CreateForm(TGE3110S0, GE3110S0)
   else
      BringWindowToTop(GE3110S0.Handle);

   // 입찰내용 set
   GE3110S0.stxType.Caption := COPY((CDSet2.FieldByName('CNSLT_NO').AsString), 1, 1);
   GE3110S0.stxDept.Text := DeleteBar(COPY((CDSet2.FieldByName('CNSLT_NO').AsString), 2, 5));
   GE3110S0.sedYear.Value := StrToInt(COPY((CDSet2.FieldByName('CNSLT_NO').AsString), 7, 4));
   GE3110S0.edtNum.Text := COPY((CDSet2.FieldByName('CNSLT_NO').AsString), 11, 5);

   GE3110S0.bbtFindClick(Sender);
end;

procedure TGE3104S0.N2Click(Sender: TObject);
begin
   if GE4418S0 = nil then
      Application.CreateForm(TGE4418S0, GE4418S0)
   else
      BringWindowToTop(GE4418S0.Handle);

end;

procedure TGE3104S0.N3Click(Sender: TObject);
begin                                             // 종전가격자료조회
   if GE3405S0 = nil then
      Application.CreateForm(TGE3405S0, GE3405S0)
   else
      BringWindowToTop(GE3405S0.Handle);

   GE3405S0.PageControl1.ActivePage := GE3405S0.TabSheet4;
   GE3405S0.edAsset.Text := CDSet3.FieldByName('A_ASSET_CLS').AsString;
   GE3405S0.edMtr.Text := CDSet3.FieldByName('A_MTR_CD').AsString;
   GE3405S0.edMtrS.Text := CDSet3.FieldByName('A_MTR_SUBCD').AsString;

   GE3405S0.bbtFind4Click(Sender);

end;

procedure TGE3104S0.N4Click(Sender: TObject);
begin                                             // 내자 입찰예정 가격자료 조회(약품)
   if GE3410S0 = nil then
      Application.CreateForm(TGE3410S0, GE3410S0)
   else
      BringWindowToTop(GE3410S0.Handle);
end;

procedure TGE3104S0.bbtGroupVClick(Sender: TObject);
begin
   //   GE3514R0 := GE3514R0.Create(Application);
   {   if (GE3514R0 = nil) then Application.CreateForm(TGE3514R0, GE3514R0)
                          else BringWindowToTop(GE3514R0.Handle);
                          }
   GE3514R0 := TGE3514R0.Create(Application);
   GE3514R0.CDS_T.Active := False;
   with GE3514R0.CDS_T.SQL do
      begin
         Clear;
         ADD(' select  A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,          ');
         ADD(' A.BID_CLS              A_BID_CLS,                                      ');
         ADD('	A.DEPT_CD              A_DEPT_CD,                                      ');
         ADD('	A.YR                   A_YR,                                           ');
         ADD('	A.SEQ                  A_SEQ,                                          ');
         ADD('	A.WRK_DTE              A_WRK_DTE,                                      ');
         ADD('	A.TOT_MONY             A_TOT_MONY,                                     ');
         ADD('	B.SEQ_NO               B_SEQ_NO,                                       ');
         ADD('	B.ACCT_CD              B_ACCT_CD,                                      ');
         ADD('	B.BID_CLS_CD           B_BID_CLS_CD,                                   ');
         ADD(' W_BID_CLS_NM = (case when B.BID_CLS_CD=''1'' then ''품목 비율''        ');
         ADD('                       when B.BID_CLS_CD=''2'' then ''그룹 비율''       ');
         ADD('                       when B.BID_CLS_CD=''3'' then ''품목 단가''       ');
         ADD('                       when B.BID_CLS_CD=''4'' then ''그룹 단가''       ');
         ADD('                       when B.BID_CLS_CD=''5'' then ''금액 총액'' end), ');
         ADD('	B.BID_GRP_CD					 B_BID_GRP_CD,                                   ');
         ADD('	B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD     MTR_NO,           ');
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
         ADD('	from	GEBIDDCT A, GEBIDDDT B, GEMTCDIT C                               ');
         ADD('  where     B.BID_CLS    = A.BID_CLS                                    ');
         ADD('    and     B.DEPT_CD    = A.DEPT_CD                                    ');
         ADD('    and     B.YR         = A.YR                                         ');
         ADD('    and     B.SEQ        = A.SEQ                                        ');
         ADD('    and     C.ASSET_CLS  = B.ASSET_CLS                                  ');
         ADD('    and     C.MTR_CD     = B.MTR_CD                                     ');
         ADD('    and     C.MTR_SUBCD  = B.MTR_SUBCD                                  ');
         ADD('    and     C.BUY_REQ_YN = ''Y''                                        ');
         ADD('    and     A.BID_CLS    = :I_BID_CLS                                   ');
         ADD('    and     A.DEPT_CD    = :I_DEPT_CD                                   ');
         ADD('    and     A.YR         = :I_YR                                        ');
         ADD('    and     A.SEQ        = convert(integer, :I_SEQ)                     ');
         ADD('    Order   by B.BID_CLS_CD, B.BID_GRP_CD                               ');
         GE3514R0.CDS_T.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         GE3514R0.CDS_T.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         GE3514R0.CDS_T.Parameters.ParamByName('I_YR').Value := sedYear.Text;
         GE3514R0.CDS_T.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
      end;
   GE3514R0.CDS_T.Active := True;

   {   GE3514R0.stxType  := stxType.Caption;
      GE3514R0.stxDept  := stxDept.Caption;
      GE3514R0.sedYear  := sedYear.Text;
      GE3514R0.edtNum   := edtNum.Text;}

   if (TBitBtn(Sender).Name = 'bbtGroupV') then
      GE3514R0.QuickRep1.Preview
   else
      GE3514R0.QuickRep1.Print;

   GE3514R0.Free;

end;

procedure TGE3104S0.bbt3103Click(Sender: TObject);
begin                                             // 품의대상선택/ 품의
   if (GE3103S0 = nil) then
      Application.CreateForm(TGE3103S0, GE3103S0)
   else
      BringWindowToTop(GE3103S0.Handle);

   GE3103S0.ST3.Caption := stxType.Caption;
   GE3103S0.ST4.Text := stxDept.Caption;
   GE3103S0.SE2.Text := sedYear.Text;
   GE3103S0.ed_seq.Text := edtNum.Text;
end;

end.
