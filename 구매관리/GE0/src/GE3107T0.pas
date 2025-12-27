{==============================================================================
   화일이름 : GE3107T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 응찰업체 응찰가 등록.
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :

{ 구매관리 흐름 정리 (GE3103T0 하단에 정리)
   1. 접수 >> 품의 >> 수의계약
   2. 접수 >> 품의 >> 내/외자 가격자료 등록 >> 응찰보증금 등록 >> 응찰가 입력
       >> 낙찰 등록 >> 계약 (일반 or 단가)

      #.입찰 종류(방법) 1).비율 : 약품,위생재료,치과,동위원소,급식,시약 등
                                -- [1].품목별 비율 입찰
                                -- [2].구룹별 비율 입찰
                        2).단가 : 최저 가격 낙찰제
                                -- [3].품목별 단가 입찰
                        3).구룹 -- [4].단가 총액 입찰
                                -- [5].금액 총액 입찰
         ~ 향후 병원에 마진이 많은 절대마진 입찰도 필요
            제1 100 75% 제2 1000 75%일 때 제2의 75%가 마진이 많음(병원에)

      *.GE3104T0 AND GE3105T0에서 입찰방법를 초기치 3으로 SET한다.(계약방법 ?)

     [1]. 품목별 비율입찰(비율)
       ~ GE3107T0 응찰 시 품목(한개) - 제1 제2 제3 제4 제5 응찰비율입력  금액
         (제1 ~ 제5까지 타이틀로 잡고 응찰할 업체를 선택할수 있게한다).
         (비교는 입력한 비율과 가격자료등록에서의 조사비율과 비교한다).

     [2]. 구룹별 비율입찰(비율)
       ~ GE3107 응찰 시 품목(다수) - 제1 제2 제3 제4 제5  응찰비율입력 금액
         ( 품목이 다수이나 제1 ~ 제5에서 생산하는 내용이기에 구룹 별로 정리하여
           입찰하게 된다)
         (제1 ~ 제5까지 타이틀로 잡고 응찰할 업체를 선택할수 있게한다).
         ( 조사가 / 보험 = 조사비율을 가지고 응찰비율과 비교하게 된다.)

     [3]. 품목별 단가 입찰(단가)
        ~ 품며 제조회사 규격 단위 수량 금액을 입력(단가 임)
        (제조회사는 계약 시 점검하여 선택하여 준다)
        (보증금 20배수 금액은 단가 * 수량 = 금액으로 비교하여 준다)

     [4]. 단가 총액 입찰(구룹)
         1구룹 구룹번호 건명(대표 물품 외 몇 종) 단가총액 입력
         (단가총액은 단가를 합친 것을 말하고 소수점 무 임)
         (보증금 계산 : 응찰가 / 예정단가 * 총액으로 품목별 응찰 보증금의 20배수
          금액과 비교한다.)
         ( 단가 총액 입찰 시 예정가 가 100인데 90에 낙찰 시 모든 품목의 단가에
          90%을 적용하여 SET한다)

     [5]. 금액 총액 입찰(구룹)
         ~ 현재 시행하고 있지는 않으나 향후 시행 예정이고
         ( 금액 총액 입찰 시 예정가 가 100인데 90에 낙찰 시 모든 품목의 단가에
          90%을 적용하여 SET한다)

     ~ 낙찰 구분은 y는 낙찰, n은 유찰(보증금), ''입찰대상
 ==============================================================================}
unit GE3107T0;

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
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   Spin,
   NumEdit,
   DBSumLst,
   Menus,
   shellapi,
   variants,
   ADODB;

type
   TGE3107S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbtSave: TBitBtn;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label1: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Panel2: TPanel;
      Label8: TLabel;
      Label7: TLabel;
      rg1: TRadioGroup;
      Label30: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      bbtSearch: TBitBtn;
      dbed1: TDBEdit;
      DS_M: TDataSource;
      DS_T: TDataSource;
      dbed0: TDBEdit;
      DTP1: TDateTimePicker;
      edtNum_Bidseq: TNumEdit;
      Label4: TLabel;
      Label2: TLabel;
      dbed20: TDBEdit;
      Label9: TLabel;
      stMony20: TStaticText;
      stMonyApp: TStaticText;
      PopupMenu1: TPopupMenu;
      N2: TMenuItem;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      dbgd3: TDBGrid;
      TabSheet3: TTabSheet;
      dbgd4: TDBGrid;
      dbgd41: TDBGrid;
      TabSheet4: TTabSheet;
      dbgd5: TDBGrid;
      dbgd51: TDBGrid;
      TabSheet5: TTabSheet;
      dbgd6: TDBGrid;
      dbgd61: TDBGrid;
      dbgd2: TDBGrid;
      ed2: TEdit;
      Label10: TLabel;
      ed1: TEdit;
      ed3: TEdit;
      ed4: TEdit;
      ed5: TEdit;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      DS_LINE: TDataSource;
      DS_GRP: TDataSource;
      SpeedButton1: TSpeedButton;
      sbt1: TSpeedButton;
      sbt2: TSpeedButton;
      sbt3: TSpeedButton;
      sbt4: TSpeedButton;
      sbt5: TSpeedButton;
      spb1: TSpeedButton;
      N1: TMenuItem;
      ListCd1: TListBox;
      ListIns: TListBox;
      ListCd: TListBox;
      ListIns1: TListBox;
      N3: TMenuItem;
      bbt3108: TBitBtn;
      CDS_M: TADOQuery;
      CDS_T: TADOQuery;
      CDS_TA_APP_VEN_NO: TStringField;
      CDS_TA_BID_CLS: TStringField;
      CDS_TA_DEPT_CD: TStringField;
      CDS_TA_YR: TStringField;
      CDS_TA_SEQ: TIntegerField;
      CDS_TA_BID_SEQ: TIntegerField;
      CDS_TA_BID_CLS_CD: TStringField;
      CDS_TA_BID_GRP_CD: TStringField;
      CDS_TA_APP_MONY: TFloatField;
      CDS_TA_APP_RAT: TFloatField;
      CDS_TA_WIN_MIN_MONY: TFloatField;
      CDS_TA_WIN_MONY: TFloatField;
      CDS_TA_WIN_CLS_CD: TStringField;
      CDS_TA_MAKER_CD: TStringField;
      CDS_TA_INS_MONY: TFloatField;
      CDS_TA_REM: TStringField;
      CDS_TStateFlag: TStringField;
      CDS_TW_SEQ_NO: TIntegerField;
      CDS_TW_MTR_NM_KOR: TStringField;
      CDS_TW_SZ: TStringField;
      CDS_TW_UNT: TStringField;
      CDS_TW_QTY: TFloatField;
      CDS_TEXP_NM: TStringField;
      CDS_TW_ASSET_CLS: TStringField;
      CDS_TW_MTR_CD: TStringField;
      CDS_TW_MTR_SUBCD: TStringField;
      CDS_TW_MAKER_NM: TStringField;
      CDS_MA_APP_VEN_NO: TStringField;
      CDS_MA_BID_CLS: TStringField;
      CDS_MA_DEPT_CD: TStringField;
      CDS_MA_YR: TStringField;
      CDS_MA_SEQ: TIntegerField;
      CDS_MA_NAT_CLS: TStringField;
      CDS_MA_APP_DTE: TStringField;
      CDS_MA_APP_EVI_MONY: TFloatField;
      CDS_MA_APP_TOT_MONY: TFloatField;
      CDS_MA_BID_SEQ: TStringField;
      CDS_MA_REM: TStringField;
      CDS_MA_ID: TStringField;
      CDS_MA_USER_DATE: TStringField;
      CDS_MB_VENDOR_NM: TStringField;
      CDS_MB_PRESI: TStringField;
      CDS_MB_ADDR: TStringField;
      CDS_MB_BIZSNO: TStringField;
      CDS_MB_PHONE1: TStringField;
      CDS_MStateFlg: TStringField;
      CDS_LINE: TADOQuery;
      CDS_LINEA_SEQ_NO: TIntegerField;
      CDS_LINEA_ACCT_CD: TStringField;
      CDS_LINEA_BID_CLS_CD: TStringField;
      CDS_LINEA_BID_GRP_CD: TStringField;
      CDS_LINEA_ASSET_CLS: TStringField;
      CDS_LINEA_MTR_CD: TStringField;
      CDS_LINEA_MTR_SUBCD: TStringField;
      CDS_LINEA_MAKER_CD_1: TStringField;
      CDS_LINEA_INS_M1: TFloatField;
      CDS_LINEA_MAKER_CD_2: TStringField;
      CDS_LINEA_INS_M2: TFloatField;
      CDS_LINEA_MAKER_CD_3: TStringField;
      CDS_LINEA_INS_M3: TFloatField;
      CDS_LINEA_MAKER_CD_4: TStringField;
      CDS_LINEA_INS_M4: TFloatField;
      CDS_LINEA_MAKER_CD_5: TStringField;
      CDS_LINEA_INS_M5: TFloatField;
      CDS_LINEA_INS_MONY: TFloatField;
      CDS_LINEA_INS_BO: TFloatField;
      CDS_LINEA_INS_PER: TFloatField;
      CDS_LINEA_INS_S_MONY: TFloatField;
      CDS_LINEA_BEF_PRC: TFloatField;
      CDS_LINEA_QTY: TFloatField;
      CDS_LINEA_SER_PRC: TFloatField;
      CDS_LINEA_SER_RAT: TFloatField;
      CDS_LINEA_MONY: TFloatField;
      CDS_LINEA_WIN_VEN_CD: TStringField;
      CDS_LINEA_WIN_MONY: TFloatField;
      CDS_LINEA_REM: TStringField;
      CDS_LINEA_BUD_AGRE_NO: TStringField;
      CDS_LINEA_BUD_AGRE_MONY: TFloatField;
      CDS_LINEA_CNSLT_NO: TStringField;
      CDS_LINEA_CONT_NO: TStringField;
      CDS_LINEA_NOWIN_CNT: TIntegerField;
      CDS_LINEA_MID_MAN_YN: TStringField;
      CDS_LINEA_END_YN: TStringField;
      CDS_LINEB_ACCT_CD: TStringField;
      CDS_LINEB_MTR_NM_KOR: TStringField;
      CDS_LINEB_SZ: TStringField;
      CDS_LINEB_UNT: TStringField;
      CDS_GRP: TADOQuery;
      CDS_Mak: TADOQuery;
      CDS_GRPA_SEQ_NO: TIntegerField;
      CDS_GRPA_ACCT_CD: TStringField;
      CDS_GRPA_BID_CLS_CD: TStringField;
      CDS_GRPA_BID_GRP_CD: TStringField;
      CDS_GRPA_ASSET_CLS: TStringField;
      CDS_GRPA_MTR_CD: TStringField;
      CDS_GRPA_MTR_SUBCD: TStringField;
      CDS_GRPA_MAKER_CD_1: TStringField;
      CDS_GRPlupMaker1: TStringField;
      CDS_GRPA_INS_M1: TFloatField;
      CDS_GRPA_MAKER_CD_2: TStringField;
      CDS_GRPlupMaker2: TStringField;
      CDS_GRPA_INS_M2: TFloatField;
      CDS_GRPA_MAKER_CD_3: TStringField;
      CDS_GRPlupMaker3: TStringField;
      CDS_GRPA_INS_M3: TFloatField;
      CDS_GRPA_MAKER_CD_4: TStringField;
      CDS_GRPlupMaker4: TStringField;
      CDS_GRPA_INS_M4: TFloatField;
      CDS_GRPA_MAKER_CD_5: TStringField;
      CDS_GRPlupMaker5: TStringField;
      CDS_GRPA_INS_M5: TFloatField;
      CDS_GRPA_INS_MONY: TFloatField;
      CDS_GRPA_INS_BO: TFloatField;
      CDS_GRPA_INS_PER: TFloatField;
      CDS_GRPA_INS_S_MONY: TFloatField;
      CDS_GRPA_BEF_PRC: TFloatField;
      CDS_GRPA_QTY: TFloatField;
      CDS_GRPA_SER_PRC: TFloatField;
      CDS_GRPA_SER_RAT: TFloatField;
      CDS_GRPA_MONY: TFloatField;
      CDS_GRPA_WIN_VEN_CD: TStringField;
      CDS_GRPA_WIN_MONY: TFloatField;
      CDS_GRPA_REM: TStringField;
      CDS_GRPA_BUD_AGRE_NO: TStringField;
      CDS_GRPA_BUD_AGRE_MONY: TFloatField;
      CDS_GRPA_CNSLT_NO: TStringField;
      CDS_GRPA_CONT_NO: TStringField;
      CDS_GRPA_NOWIN_CNT: TIntegerField;
      CDS_GRPA_MID_MAN_YN: TStringField;
      CDS_GRPA_END_YN: TStringField;
      CDS_GRPB_ACCT_CD: TStringField;
      CDS_GRPlupAccNM: TStringField;
      CDS_GRPB_MTR_NM_KOR: TStringField;
      CDS_GRPB_SZ: TStringField;
      CDS_GRPB_UNT: TStringField;
      dbgd1: TDBGrid;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure CDS_T_1AfterEdit(DataSet: TDataSet);
      procedure bbtSaveClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDS_T_1BeforeInsert(DataSet: TDataSet);
      procedure dbgd2TitleClick(Column: TColumn);
      procedure dbgd1TitleClick(Column: TColumn);
      procedure DS_MDataChange(Sender: TObject; Field: TField);
      procedure N2Click(Sender: TObject);
      procedure PageControl1Change(Sender: TObject);
      procedure CDS_T_1AfterClose(DataSet: TDataSet);
      procedure DS_TDataChange(Sender: TObject; Field: TField);
      procedure sbt1Click(Sender: TObject);
      procedure sbt2Click(Sender: TObject);
      procedure sbt3Click(Sender: TObject);
      procedure sbt4Click(Sender: TObject);
      procedure sbt5Click(Sender: TObject);
      procedure ed1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed3KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed4KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed5KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd3KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd4KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd5KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd6KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure spb1Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure CDS_T_1BeforePost(DataSet: TDataSet);
      procedure dbgd3TitleClick(Column: TColumn);
      procedure dbgd4TitleClick(Column: TColumn);
      procedure dbgd5TitleClick(Column: TColumn);
      procedure dbgd6TitleClick(Column: TColumn);
      procedure dbgd3ColExit(Sender: TObject);
      procedure dbgd4ColExit(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure bbt3108Click(Sender: TObject);
   private
      procedure Save_rtn(w_Ven_no: string);

      procedure CDS_M_OPEN;

      procedure Tab1_open;                        // 품목 별 단가 입찰
      procedure Tab2_open;                        // 품목 별 비율 입찰
      procedure Tab3_open;                        // 그룹 별 비율 입찰
      procedure Tab4_open;                        // 그룹 별 단가 입찰
      procedure Tab5_open;                        // 그룹 금액 총액 입찰
      { Private declarations }
   public
      TOT_MONY: Double;
      fTime: string;
      W_MOD: string;
      Check_y: string;
      s_ven_no: string;
      { Public declarations }
   end;

var
   GE3107S0: TGE3107S0;

implementation

uses GE8105T0,
   DBT2,
   ge0_t_01_c_1,
   GeFunc,
   GEWait,
   DBT1,
   gegvalue,
   DBT0,
   GE3108T0,
   GE3401T0;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3107S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   ge3107S0 := nil;
end;

procedure TGE3107S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3107S0.FormCreate(Sender: TObject);
begin
   DTP1.Date := Date;                             // user date
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   stxDept.Caption := gsPU;
   W_MOD := ' ';
end;

procedure TGE3107S0.FormActivate(Sender: TObject);
begin
   edtNum.SetFocus;
end;

procedure TGE3107S0.CDS_M_OPEN;
begin
   CDS_M.Active := False;
   with CDS_M.SQL do
      begin
         Clear;
         ADD(' select A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,                                ');
         ADD('        A.APP_VEN_NO           A_APP_VEN_NO,                                                          ');
         ADD('        A.BID_CLS              A_BID_CLS,                                                             ');
         ADD('        A.DEPT_CD              A_DEPT_CD,                                                             ');
         ADD('        A.YR                   A_YR,                                                                  ');
         ADD('        A.SEQ                  A_SEQ,                                                                 ');
         ADD('        A.NAT_CLS              A_NAT_CLS,                                                             ');
         ADD('        A.APP_DTE              A_APP_DTE,                                                             ');
         ADD('        A.APP_EVI_MONY         A_APP_EVI_MONY,                                                        ');
         ADD('        A.APP_TOT_MONY         A_APP_TOT_MONY,                                                        ');
         ADD('        convert(char, A.BID_SEQ)              A_BID_SEQ,                                                             ');
         ADD('        A.REM                  A_REM,                                                                 ');
         ADD('        A.CASH_CD              A_CASH_CD,                                                             ');
         ADD('        A.ID                   A_ID,                                                                  ');
         ADD('        A.USER_DATE            A_USER_DATE,                                                           ');
         ADD('        B.VENDOR_NM            B_VENDOR_NM,                                                           ');
         ADD('        B.PRESI                B_PRESI,                                                               ');
         ADD('        B.ADDR                 B_ADDR,                                                                ');
         ADD('        Substring(B.BIZSNO,1,3)||''-''||Substring(B.BIZSNO,4,2)||''-''||Substring(B.BIZSNO,6,5) B_BIZSNO,    ');
         ADD('        B.PHONE1               B_PHONE1,                                                                      ');
         ADD('        '' '' StateFlg                                                                   ');
         ADD(' from   GEAPPCCT A, GEVNDIFT B                                                                  ');
         ADD(' where  A.APP_VEN_NO = B.VENDOR_CD                                                              ');
         ADD(' and    A.BID_CLS    = :I_BID_CLS                                                         ');
         ADD(' and    A.DEPT_CD    = :I_DEPT_CD                                                         ');
         ADD(' and    A.YR         = :I_YR                                                              ');
         ADD(' and    A.SEQ        = convert(integer, :I_SEQ)                                                              ');
         CDS_M.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         CDS_M.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         CDS_M.Parameters.ParamByName('I_YR').Value := sedYear.Text;
         CDS_M.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
      end;
   CDS_M.Active := True;
end;

procedure TGE3107S0.bbtSearchClick(Sender: TObject);
var
   wMony20: Single;
begin
   CDS_M_OPEN;

   if CDS_M.RecordCount <> 0 then
      begin                                       // 응찰 자료가 있는 경우
         // 보증금의 20배 금액 계산
         wMony20 := Round(CDS_M.FieldByName('A_APP_EVI_MONY').AsFloat * 20);

         stMony20.Caption                         // 5.0은 float의 길이와 소수이하자리수를 정의한 것(소수점 절사)
         := format('%5.0n', [wMony20]);

         s_Ven_no := CDS_M.FieldByName('A_APP_VEN_NO').AsString;

         bbtSave.Visible := True;
      end
   else
      begin                                       // 응찰 자료가 없는 경우
         showmessage('응찰 자료가 없습니다, 확인 후 다시 작업 하세요!!');
         edtNum.SetFocus;
      end;
end;

procedure TGE3107S0.CDS_T_1AfterEdit(DataSet: TDataSet);
begin
   if fTime <> 'Y' then
      begin
         with CDS_T do
            begin
               FieldByName('StateFlag').Value := 'E';
               W_MOD := 'YES';
            end;
      end;
end;

procedure TGE3107S0.bbtSaveClick(Sender: TObject);
begin
   s_Ven_no := CDS_M.FieldByName('A_APP_VEN_NO').AsString;

   Save_rtn(s_Ven_no);
end;

procedure TGE3107S0.Save_rtn(w_Ven_no: string);
var
   i, rv: integer;
   sWincls: string;
   TOT_MONY: Double;

   ROW_CNT: string;
   APP_TOT_MONY: string;
   ID: string;
   USER_DATE: string;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   REM: Variant;
   APP_VEN_NO: string;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   StateFlag: Variant;

begin
   ShowWait(2);                                   // 작업 중 판넬을 보여준다(저장 중)
   Application.ProcessMessages;

   try
      // 보증금의 20배가 넘게 입찰 시는 모든응찰이 유찰이되서
      // 낙찰구분에 N을 SET한다.
      // 보증금의 20배을 초과 시 색깔을 변환한다.
      if stMony20.Caption >= stMonyApp.Caption then
         begin                                    // 낙찰구분에 '' set  (입찰 대상)
            sWincls := '';
         end
      else
         begin                                    // 낙찰구분에 'N' set (보증금 한도 초과므로 유찰)
            sWincls := 'N';
            ShowMessage('20배수 금액 초과므로 모든 내용을 유찰 처리 함');
         end;

      with CDS_T do
         begin
            DisableControls;

            Filtered := False;
            Filter := '';

            First;
            while not Eof do
               begin                              // 낙찰이 안된 품목에 한하여 set한다.
                  if FieldByName('A_WIN_CLS_CD').AsString <> 'Y' then
                     begin
                        Edit;
                        FieldByName('A_WIN_CLS_CD').AsString := sWincls;
                        Post;
                     end;
                  Next;
               end;

            // 응찰가 내용을 수정 한다.
            ID := s_UserId;
            USER_DATE := DateToStr(DTP1.Date);
            APP_VEN_NO := w_Ven_no;
            BID_CLS := stxType.Caption;
            DEPT_CD := stxDept.Caption;
            YR := sedYear.Text;
            SEQ := edtNum.Text;
            BID_SEQ := edtNum_Bidseq.Text;

            APP_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            APP_RAT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            WIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            INS_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            WIN_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            BID_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            BID_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

            i := 0;
            TOT_MONY := 0;
            First;
            while not (EOF) do
               begin
                  APP_MONY[i] := FieldByName('A_APP_MONY').AsString; // 응찰금액
                  APP_RAT[i] := FieldByName('A_APP_RAT').AsString; // 응찰비율
                  WIN_MONY[i] := FieldByName('A_WIN_MONY').AsString;
                  MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;
                  INS_MONY[i] := FieldByName('A_INS_MONY').AsString;
                  REM[i] := FieldByName('A_REM').AsString;
                  WIN_CLS_CD[i] := FieldByName('A_WIN_CLS_CD').AsString; // 낙찰구분
                  BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString; // 계약방법
                  BID_GRP_CD[i] := FieldByName('A_BID_GRP_CD').AsString; // 그룹

                  // 총응찰금액 합계
                  TOT_MONY := TOT_MONY
                     + FieldByName('A_APP_MONY').AsFloat; // 합계금액
                  Next;
                  Inc(i);                         // i을 증가 시킨다.
               end;                               { while end }

            PageControl1Change(PageControl1);
            EnableControls;

         end;                                     { with end }

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;

   ROW_CNT := IntToStr(i);
   APP_TOT_MONY := FloatToStr(TOT_MONY);

   rv := ge0_t_01_037(ROW_CNT, APP_TOT_MONY, ID, USER_DATE, APP_MONY, APP_RAT,
      WIN_MONY, WIN_CLS_CD, MAKER_CD, INS_MONY, REM, APP_VEN_NO,
      BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ, BID_CLS_CD, BID_GRP_CD,
      StateFlag);

   // 서버를 점검한다.
//    prCheckConnection;

   if rv <= 0 then
      showmessage('저장 작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 저장 되었습니다.');
         FlagClear(CDS_T, 'StateFlag');
         W_MOD := '';
      end;
end;

procedure TGE3107S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      begin
         PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_Tab, 0);
      end;
end;

procedure TGE3107S0.dbgd2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      SendMessage(dbgd2.Handle, WM_KEYDOWN, VK_DOWN, 0);
end;

procedure TGE3107S0.dbgd3KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 하단으로
    // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      SendMessage(dbgd3.Handle, WM_KEYDOWN, VK_DOWN, 0);

   {   case Key of
         vk_Return : SendMessage(dbgd3.Handle, WM_KEYDOWN, VK_DOWN,0);
         vk_Up, vk_Down : Key := 0;
      end;}
end;

procedure TGE3107S0.dbgd4KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 하단으로
   if Key = vk_Return then
      SendMessage(dbgd4.Handle, WM_KEYDOWN, VK_DOWN, 0);
end;

procedure TGE3107S0.dbgd5KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 하단으로
   if Key = vk_Return then
      SendMessage(dbgd5.Handle, WM_KEYDOWN, VK_DOWN, 0);
end;

procedure TGE3107S0.dbgd6KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 하단으로
   if Key = vk_Return then
      SendMessage(dbgd6.Handle, WM_KEYDOWN, VK_DOWN, 0);
end;

procedure TGE3107S0.CDS_T_1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGE3107S0.dbgd2TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;
end;

procedure TGE3107S0.dbgd1TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_M.IndexFieldNames := Column.FieldName;
end;

procedure TGE3107S0.DS_MDataChange(Sender: TObject; Field: TField);
begin
   if PageControl1.Enabled = False then
      PageControl1.Enabled := True;

   if W_MOD = 'YES' then
      begin
         case MessageDlg('변경하신 내용를 저장하시겠습니까?',
            mtConfirmation, [mbYes, mbNo], 0) of
            mrYes: Save_rtn(s_Ven_no);
            mrNo: W_MOD := ' ';
         end;
      end;

   with CDS_T do
      begin
         Active := False;
         with SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                           A_APP_VEN_NO,   ');
               ADD('        A.BID_CLS                              A_BID_CLS,      ');
               ADD('        A.DEPT_CD			       A_DEPT_CD,      ');
               ADD('        A.YR				       A_YR,           ');
               ADD('        A.SEQ				       A_SEQ,          ');
               ADD('        A.BID_SEQ			       A_BID_SEQ,      ');
               ADD('        A.BID_CLS_CD                           A_BID_CLS_CD,   ');
               ADD('        A.BID_GRP_CD                           A_BID_GRP_CD,   ');
               ADD('        A.APP_MONY			       A_APP_MONY,     ');
               ADD('        A.APP_RAT                              A_APP_RAT,      ');
               ADD('        isnull(A.WIN_MIN_MONY, 0)                 A_WIN_MIN_MONY, ');
               ADD('        isnull(A.WIN_MONY, 0) 		       A_WIN_MONY,     ');
               ADD('        A.WIN_CLS_CD			       A_WIN_CLS_CD,   ');
               ADD('        A.MAKER_CD                             A_MAKER_CD,     ');
               ADD('        A.INS_MONY                             A_INS_MONY,     ');
               ADD('        A.REM				       A_REM,          ');
               ADD('        B.MAKER_NM                             W_MAKER_NM,     ');
               ADD('        C.VENDOR_NM                            W_VENDOR_NM,    ');
               ADD('        convert(char, '' '')  StateFlag,                                         ');
               ADD('        convert(integer, 0)   W_SEQ_NO,                                          ');
               ADD('        convert(char, '' '')  W_MTR_NM_KOR,                                      ');
               ADD('        convert(char, '' '')  W_SZ,                                              ');
               ADD('        convert(char, '' '')  W_UNT,                                             ');
               ADD('        convert(float, 0)		 W_QTY,                                             ');
               ADD('        convert(char, '' '')  EXP_NM,                                            ');
               ADD('        convert(char, '' '')  W_ASSET_CLS,                                       ');
               ADD('        convert(char, '' '')  W_MTR_CD,                                          ');
               ADD('        convert(char, '' '')  W_MTR_SUBCD                                        ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C                              ');
               ADD('Where  A.MAKER_CD       *= B.MAKER_CD                                ');
               ADD('and    A.APP_VEN_NO     *= C.VENDOR_CD                               ');
               ADD('and    A.APP_VEN_NO     = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)       ');
               ADD('and    A.BID_CLS        = :I_BID_CLS                             ');
               ADD('and    A.DEPT_CD        = :I_DEPT_CD                             ');
               ADD('and    A.YR             = :I_YR                                  ');
               ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                  ');
               ADD('and    A.BID_SEQ        = convert(integer, :I_BID_SEQ)                              ');
               ADD('Order  by A.BID_CLS_CD, A.BID_GRP_CD                                   ');
               CDS_T.Parameters.ParamByName('I_APP_VEN_NO').Value := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
               CDS_T.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
               CDS_T.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               CDS_T.Parameters.ParamByName('I_YR').Value := sedYear.Text;
               CDS_T.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
               CDS_T.Parameters.ParamByName('I_BID_SEQ').Value := Trim(edtNum_Bidseq.Text);
            end;
         Active := True;

         // 거래처코드를 저장 해 놓고 change 바뀌므로 저장된 내용으로 쓴다.
         s_Ven_no := CDS_M.FieldByName('A_APP_VEN_NO').AsString;

         // 현재 tab에 따라 입찰방법 별로 내용를 보여준다
         PageControl1Change(PageControl1);
         //      dbgd2TitleClick(dbgd2.Columns.Items[0]);

      end;                                        // WITH END
end;

procedure TGE3107S0.N2Click(Sender: TObject);
begin
   //(2) PC에 설치된 기본 웝브라우저로 www3.shinbiro.com/~cozykyd/index.htm
   //   사이트를 엽니다.
   ShellExecute(Handle, 'open',
      'www.koexbank.co.kr/change/indexko.html', nil, nil, SW_SHOWNORMAL);
end;

procedure TGE3107S0.PageControl1Change(Sender: TObject);
begin
   fTime := 'Y';
   // 자료를 입찰방법에
   case PageControl1.ActivePage.PageIndex of
      0:
         begin                                    // 품목별 단가 입찰( 20배수 금액은 단가* 수량)
            ed1.Text := '';
            Tab1_open;
         end;
      1:
         begin                                    // 품목별 비율 입찰
            ed2.Text := '';
            Tab2_open;
         end;
      2:
         begin                                    // 그룹별 비율 입찰
            ed3.Text := '';
            Tab3_open;
         end;
      3:
         begin                                    // 그룹별 단가 총액입찰 ( 20 배수 금액은 응찰가 / 예정단가 * 총액)
            ed4.Text := '';
            Tab4_open;
         end;
      4:
         begin                                    // 금액 총액 입찰
            ed5.Text := '';
            Tab5_open;
         end;
   end;
   fTime := 'N';
   dbgd2TitleClick(dbgd2.Columns[0]);
end;

procedure TGE3107S0.Tab1_open;                    // 품목별 단가 입찰
var
   i: Integer;
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''3''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_WIN_CLS_CD = ''Y''';
            1: Filter := Filter + 'And A_WIN_CLS_CD = ''N''';
         end;
         Filtered := True;

         DisableControls;
         LAST;
         while not (BOF) do                       // for i := 0 to RecordCount -1 do
            begin
               with CDS_LINE do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO              A_SEQ_NO,                          ');
                           ADD('       A.ACCT_CD             A_ACCT_CD,                         ');
                           ADD('       A.BID_CLS_CD          A_BID_CLS_CD,                      ');
                           ADD('       A.BID_GRP_CD          A_BID_GRP_CD,                      ');
                           ADD('       A.ASSET_CLS           A_ASSET_CLS,                       ');
                           ADD('       A.MTR_CD              A_MTR_CD,                          ');
                           ADD('       A.MTR_SUBCD           A_MTR_SUBCD,                       ');
                           ADD('       A.MAKER_CD_1          A_MAKER_CD_1,                      ');
                           ADD('       A.INS_M1              A_INS_M1,                          ');
                           ADD('       A.MAKER_CD_2          A_MAKER_CD_2,                      ');
                           ADD('       A.INS_M2              A_INS_M2,                          ');
                           ADD('       A.MAKER_CD_3          A_MAKER_CD_3,                      ');
                           ADD('       A.INS_M3              A_INS_M3,                          ');
                           ADD('       A.MAKER_CD_4          A_MAKER_CD_4,                      ');
                           ADD('       A.INS_M4              A_INS_M4,                          ');
                           ADD('       A.MAKER_CD_5          A_MAKER_CD_5,                      ');
                           ADD('       A.INS_M5              A_INS_M5,                          ');
                           ADD('       A.INS_MONY            A_INS_MONY,                        ');
                           ADD('       A.INS_BO              A_INS_BO,                          ');
                           ADD('       A.INS_PER             A_INS_PER,                         ');
                           ADD('       A.INS_S_MONY          A_INS_S_MONY,                      ');
                           ADD('       A.BEF_PRC             A_BEF_PRC,                         ');
                           ADD('       A.QTY                 A_QTY,                             ');
                           ADD('       A.SER_PRC             A_SER_PRC,                         ');
                           ADD('       A.SER_RAT             A_SER_RAT,                         ');
                           ADD('       A.MONY                A_MONY,                            ');
                           ADD('       A.WIN_VEN_CD          A_WIN_VEN_CD,                      ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,          							 ');
                           ADD('       A.REM                 A_REM,                             ');
                           ADD('       A.BUD_AGRE_NO         A_BUD_AGRE_NO,                     ');
                           ADD('       A.BUD_AGRE_MONY       A_BUD_AGRE_MONY,                   ');
                           ADD('       A.CNSLT_NO            A_CNSLT_NO,                        ');
                           ADD('       A.CONT_NO             A_CONT_NO,                         ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,       							   ');
                           ADD('       A.MID_MAN_YN          A_MID_MAN_YN,                      ');
                           ADD('       A.END_YN              A_END_YN,                          ');
                           ADD('       B.ACCT_CD             B_ACCT_CD,                         ');
                           ADD('       B.MTR_NM_KOR          B_MTR_NM_KOR,                      ');
                           ADD('       B.SZ                  B_SZ,                              ');
                           ADD('       B.UNT                 B_UNT                              ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                   ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                           ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                              ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                           ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                 ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                            ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                            ');
                           ADD('and    A.YR             = :I_YR                                 ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)              ');
                           ADD('and    A.LINE_NO        = convert(integer, :I_LINE_NO)          ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                         ');
                           CDS_LINE.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_LINE.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_LINE.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_LINE.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_LINE.Parameters.ParamByName('I_LINE_NO').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_LINE.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;
               Edit;
               FieldByName('W_SEQ_NO').AsInteger := CDS_LINE.FieldByName('A_SEQ_NO').AsInteger;

               FieldByName('W_ASSET_CLS').AsString := CDS_LINE.FieldByName('A_ASSET_CLS').AsString;
               FieldByName('W_MTR_CD').AsString := CDS_LINE.FieldByName('A_MTR_CD').AsString;
               FieldByName('W_MTR_SUBCD').AsString := CDS_LINE.FieldByName('A_MTR_SUBCD').AsString;

               FieldByName('W_MTR_NM_KOR').AsString := CDS_LINE.FieldByName('B_MTR_NM_KOR').AsString;
               FieldByName('W_SZ').AsString := CDS_LINE.FieldByName('B_SZ').AsString;
               FieldByName('W_UNT').AsString := CDS_LINE.FieldByName('B_UNT').AsString;
               FieldByName('W_QTY').AsString := CDS_LINE.FieldByName('A_QTY').AsString;
               Post;

               Prior;
            end;

         //      IndexFieldNames := 'W_SEQ_NO';
         EnableControls;
      end;                                        // with CDS_T do

   // 응찰가 항목으로 이동한다.
   dbgd2.SetFocus;
   dbgd2.SelectedIndex := 5;
end;

procedure TGE3107S0.Tab2_open;                    // 품목별 비율 입찰
var
   i: Integer;
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''1''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_WIN_CLS_CD = ''Y''';
            1: Filter := Filter + 'And A_WIN_CLS_CD = ''N''';
         end;
         Filtered := True;

         Last;
         DisableControls;
         while not (BOF) do                       //for i := 0 to RecordCount -1 do
            begin
               with CDS_LINE do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO              A_SEQ_NO,                          ');
                           ADD('       A.ACCT_CD             A_ACCT_CD,                         ');
                           ADD('       A.BID_CLS_CD          A_BID_CLS_CD,                      ');
                           ADD('       A.BID_GRP_CD          A_BID_GRP_CD,                      ');
                           ADD('       A.ASSET_CLS           A_ASSET_CLS,                       ');
                           ADD('       A.MTR_CD              A_MTR_CD,                          ');
                           ADD('       A.MTR_SUBCD           A_MTR_SUBCD,                       ');
                           ADD('       A.MAKER_CD_1          A_MAKER_CD_1,                      ');
                           ADD('       A.INS_M1              A_INS_M1,                          ');
                           ADD('       A.MAKER_CD_2          A_MAKER_CD_2,                      ');
                           ADD('       A.INS_M2              A_INS_M2,                          ');
                           ADD('       A.MAKER_CD_3          A_MAKER_CD_3,                      ');
                           ADD('       A.INS_M3              A_INS_M3,                          ');
                           ADD('       A.MAKER_CD_4          A_MAKER_CD_4,                      ');
                           ADD('       A.INS_M4              A_INS_M4,                          ');
                           ADD('       A.MAKER_CD_5          A_MAKER_CD_5,                      ');
                           ADD('       A.INS_M5              A_INS_M5,                          ');
                           ADD('       A.INS_MONY            A_INS_MONY,                        ');
                           ADD('       A.INS_BO              A_INS_BO,                          ');
                           ADD('       A.INS_PER             A_INS_PER,                         ');
                           ADD('       A.INS_S_MONY          A_INS_S_MONY,                      ');
                           ADD('       A.BEF_PRC             A_BEF_PRC,                         ');
                           ADD('       A.QTY                 A_QTY,                             ');
                           ADD('       A.SER_PRC             A_SER_PRC,                         ');
                           ADD('       A.SER_RAT             A_SER_RAT,                         ');
                           ADD('       A.MONY                A_MONY,                            ');
                           ADD('       A.WIN_VEN_CD          A_WIN_VEN_CD,                      ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,          							 ');
                           ADD('       A.REM                 A_REM,                             ');
                           ADD('       A.BUD_AGRE_NO         A_BUD_AGRE_NO,                     ');
                           ADD('       A.BUD_AGRE_MONY       A_BUD_AGRE_MONY,                   ');
                           ADD('       A.CNSLT_NO            A_CNSLT_NO,                        ');
                           ADD('       A.CONT_NO             A_CONT_NO,                         ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,       							   ');
                           ADD('       A.MID_MAN_YN          A_MID_MAN_YN,                      ');
                           ADD('       A.END_YN              A_END_YN,                          ');
                           ADD('       B.ACCT_CD             B_ACCT_CD,                         ');
                           ADD('       B.MTR_NM_KOR          B_MTR_NM_KOR,                      ');
                           ADD('       B.SZ                  B_SZ,                              ');
                           ADD('       B.UNT                 B_UNT                              ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                   ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                           ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                              ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                           ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                 ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                            ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                            ');
                           ADD('and    A.YR             = :I_YR                                 ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)              ');
                           ADD('and    A.LINE_NO        = convert(integer, :I_LINE_NO)          ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                         ');
                           CDS_LINE.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_LINE.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_LINE.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_LINE.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_LINE.Parameters.ParamByName('I_LINE_NO').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_LINE.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;

               Edit;
               FieldByName('W_SEQ_NO').AsInteger := CDS_LINE.FieldByName('A_SEQ_NO').AsInteger;
               FieldByName('W_ASSET_CLS').AsString := CDS_LINE.FieldByName('A_ASSET_CLS').AsString;
               FieldByName('W_MTR_CD').AsString := CDS_LINE.FieldByName('A_MTR_CD').AsString;
               FieldByName('W_MTR_SUBCD').AsString := CDS_LINE.FieldByName('A_MTR_SUBCD').AsString;
               FieldByName('W_MTR_NM_KOR').AsString := CDS_LINE.FieldByName('B_MTR_NM_KOR').AsString;
               FieldByName('W_SZ').AsString := CDS_LINE.FieldByName('B_SZ').AsString;
               FieldByName('W_UNT').AsString := CDS_LINE.FieldByName('B_UNT').AsString;
               FieldByName('W_QTY').AsString := CDS_LINE.FieldByName('A_QTY').AsString;
               Post;

               Prior;
            end;

         //      IndexFieldNames := 'W_SEQ_NO';
         EnableControls;
      end;                                        // with CDS_T do

   // 응찰가 항목으로 이동한다.
   dbgd3.SetFocus;
   dbgd3.SelectedIndex := 5;
end;

procedure TGE3107S0.Tab3_open;                    // 그룹별 비율 입찰
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''2''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_WIN_CLS_CD = ''Y''';
            1: Filter := Filter + 'And A_WIN_CLS_CD = ''N''';
         end;
         Filtered := True;

         First;
         DisableControls;
         while not EOF do
            begin
               Edit;
               with CDS_GRP do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                           ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                           ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                           ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                           ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                           ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                           ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                           ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                           ADD('       A.INS_M1               A_INS_M1,                                                        ');
                           ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                           ADD('       A.INS_M2               A_INS_M2,                                                        ');
                           ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                           ADD('       A.INS_M3               A_INS_M3,                                                        ');
                           ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                           ADD('       A.INS_M4               A_INS_M4,                                                        ');
                           ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                           ADD('       A.INS_M5               A_INS_M5,                                                        ');
                           ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                           ADD('       A.INS_BO               A_INS_BO,                                                        ');
                           ADD('       A.INS_PER              A_INS_PER,                                                       ');
                           ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                           ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                           ADD('       A.QTY                  A_QTY,                                                           ');
                           ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                           ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                           ADD('       A.MONY                 A_MONY,                                                          ');
                           ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                           ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                           ADD('       A.REM                 A_REM,                                                               ');
                           ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                           ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                           ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                           ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                           ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                           ADD('       A.END_YN               A_END_YN,                                                        ');
                           ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                           ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                           ADD('       B.SZ                   B_SZ,                                                            ');
                           ADD('       B.UNT                  B_UNT,                                                           ');
                           ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                           ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                           ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                           ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                           ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                           ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                           ADD('and    A.YR             = :I_YR                                                      ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                           ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;

               FieldByName('EXP_NM').AsString := CDS_GRP.FieldByName('B_MTR_NM_KOR').AsString
                  + '    외 '
                  + IntToStr(CDS_GRP.RecordCount - 1)
                  + ' 건';
               FieldByName('W_ASSET_CLS').AsString := CDS_GRP.FieldByName('A_ASSET_CLS').AsString;
               FieldByName('W_MTR_CD').AsString := CDS_GRP.FieldByName('A_MTR_CD').AsString;
               FieldByName('W_MTR_SUBCD').AsString := CDS_GRP.FieldByName('A_MTR_SUBCD').AsString;

               Post;

               Next;
            end;

         //      IndexFieldNames := 'A_BID_GRP_CD';
         EnableControls;
      end;                                        // with CDS_T do
   // 응찰가 항목으로 이동한다.
   dbgd4.SetFocus;
   dbgd4.SelectedIndex := 2;
end;

procedure TGE3107S0.Tab4_open;                    // 그룹별 단가 입찰
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''4''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'A_WIN_CLS_CD = ''Y''';
            1: Filter := Filter + 'A_WIN_CLS_CD = ''N''';
         end;
         Filtered := True;

         First;
         DisableControls;
         while not EOF do
            begin
               Edit;
               with CDS_GRP do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                           ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                           ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                           ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                           ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                           ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                           ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                           ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                           ADD('       A.INS_M1               A_INS_M1,                                                        ');
                           ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                           ADD('       A.INS_M2               A_INS_M2,                                                        ');
                           ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                           ADD('       A.INS_M3               A_INS_M3,                                                        ');
                           ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                           ADD('       A.INS_M4               A_INS_M4,                                                        ');
                           ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                           ADD('       A.INS_M5               A_INS_M5,                                                        ');
                           ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                           ADD('       A.INS_BO               A_INS_BO,                                                        ');
                           ADD('       A.INS_PER              A_INS_PER,                                                       ');
                           ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                           ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                           ADD('       A.QTY                  A_QTY,                                                           ');
                           ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                           ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                           ADD('       A.MONY                 A_MONY,                                                          ');
                           ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                           ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                           ADD('       A.REM                 A_REM,                                                               ');
                           ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                           ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                           ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                           ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                           ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                           ADD('       A.END_YN               A_END_YN,                                                        ');
                           ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                           ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                           ADD('       B.SZ                   B_SZ,                                                            ');
                           ADD('       B.UNT                  B_UNT,                                                           ');
                           ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                           ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                           ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                           ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                           ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                           ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                           ADD('and    A.YR             = :I_YR                                                      ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                           ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;

               FieldByName('EXP_NM').AsString := CDS_GRP.FieldByName('B_MTR_NM_KOR').AsString
                  + '    외 '
                  + IntToStr(CDS_GRP.RecordCount - 1)
                  + ' 건';
               FieldByName('W_ASSET_CLS').AsString := CDS_GRP.FieldByName('A_ASSET_CLS').AsString;
               FieldByName('W_MTR_CD').AsString := CDS_GRP.FieldByName('A_MTR_CD').AsString;
               FieldByName('W_MTR_SUBCD').AsString := CDS_GRP.FieldByName('A_MTR_SUBCD').AsString;

               Post;

               Next;
            end;

         //      IndexFieldNames := 'A_BID_GRP_CD';
         EnableControls;
      end;                                        // with CDS_T do
   // 응찰가 항목으로 이동한다.
   dbgd5.SetFocus;
   dbgd5.SelectedIndex := 2;
end;

procedure TGE3107S0.Tab5_open;                    // 금액 총액 입찰
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''5''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_WIN_CLS_CD = ''Y''';
            1: Filter := Filter + 'And A_WIN_CLS_CD = ''N''';
         end;
         Filtered := True;

         First;
         DisableControls;
         while not EOF do
            begin
               Edit;
               with CDS_GRP do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                           ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                           ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                           ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                           ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                           ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                           ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                           ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                           ADD('       A.INS_M1               A_INS_M1,                                                        ');
                           ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                           ADD('       A.INS_M2               A_INS_M2,                                                        ');
                           ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                           ADD('       A.INS_M3               A_INS_M3,                                                        ');
                           ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                           ADD('       A.INS_M4               A_INS_M4,                                                        ');
                           ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                           ADD('       A.INS_M5               A_INS_M5,                                                        ');
                           ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                           ADD('       A.INS_BO               A_INS_BO,                                                        ');
                           ADD('       A.INS_PER              A_INS_PER,                                                       ');
                           ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                           ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                           ADD('       A.QTY                  A_QTY,                                                           ');
                           ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                           ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                           ADD('       A.MONY                 A_MONY,                                                          ');
                           ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                           ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                           ADD('       A.REM                 A_REM,                                                               ');
                           ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                           ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                           ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                           ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                           ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                           ADD('       A.END_YN               A_END_YN,                                                        ');
                           ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                           ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                           ADD('       B.SZ                   B_SZ,                                                            ');
                           ADD('       B.UNT                  B_UNT,                                                           ');
                           ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                           ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                           ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                           ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                           ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                           ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                           ADD('and    A.YR             = :I_YR                                                      ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                           ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;

               FieldByName('EXP_NM').AsString := CDS_GRP.FieldByName('B_MTR_NM_KOR').AsString
                  + '    외 '
                  + IntToStr(CDS_GRP.RecordCount - 1)
                  + ' 건';

               FieldByName('W_ASSET_CLS').AsString := CDS_GRP.FieldByName('A_ASSET_CLS').AsString;
               FieldByName('W_MTR_CD').AsString := CDS_GRP.FieldByName('A_MTR_CD').AsString;
               FieldByName('W_MTR_SUBCD').AsString := CDS_GRP.FieldByName('A_MTR_SUBCD').AsString;

               Post;

               Next;
            end;

         //      IndexFieldNames := 'A_BID_GRP_CD';
         EnableControls;
      end;                                        // with CDS_T do
   dbgd6.SetFocus;
   dbgd6.SelectedIndex := 2;
end;

procedure TGE3107S0.CDS_T_1AfterClose(DataSet: TDataSet);
begin
   //   CDS_T.IndexFieldNames := '';
end;

function sMakerNm(DataSet: TADOQuery; pMakerCd: string): string;
begin
   DataSet.Active := False;
   DataSet.Parameters.ParamByName('I_MAKER_CD').Value := pMakerCd;
   DataSet.Active := True;

   // 결과를 가져오는 데 RESULT는 예약어 임.
   // RESULT에 제조회사 명을 가지고 간다.
   if DataSet.RecordCount > 0 then
      result := DataSet.FieldByName('MAKER_NM').AsString
   else
      result := '';
end;

procedure TGE3107S0.DS_TDataChange(Sender: TObject; Field: TField);
var
   i: Integer;
   pMakerNm: string;
begin
   // 그룹별 입찰 시 하단의 내용을 변경하는 작업.
   if (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '2') or
      (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '4') or
      (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '5') then
      begin
         with CDS_GRP do
            begin
               Active := False;
               with SQL do
                  begin
                     Clear;
                     ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                     ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                     ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                     ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                     ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                     ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                     ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                     ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                     ADD('       A.INS_M1               A_INS_M1,                                                        ');
                     ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                     ADD('       A.INS_M2               A_INS_M2,                                                        ');
                     ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                     ADD('       A.INS_M3               A_INS_M3,                                                        ');
                     ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                     ADD('       A.INS_M4               A_INS_M4,                                                        ');
                     ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                     ADD('       A.INS_M5               A_INS_M5,                                                        ');
                     ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                     ADD('       A.INS_BO               A_INS_BO,                                                        ');
                     ADD('       A.INS_PER              A_INS_PER,                                                       ');
                     ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                     ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                     ADD('       A.QTY                  A_QTY,                                                           ');
                     ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                     ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                     ADD('       A.MONY                 A_MONY,                                                          ');
                     ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                     ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                     ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                     ADD('       A.REM                 A_REM,                                                               ');
                     ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                     ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                     ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                     ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                     ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                     ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                     ADD('       A.END_YN               A_END_YN,                                                        ');
                     ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                     ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                     ADD('       B.SZ                   B_SZ,                                                            ');
                     ADD('       B.UNT                  B_UNT,                                                           ');
                     ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                     ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                     ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                     ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                     ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                     ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                     ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                     ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                     ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                     ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                     ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                     ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                     ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                     ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                     ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                     ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                     ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                     ADD('and    A.YR             = :I_YR                                                      ');
                     ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                     ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                     ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                     CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                     CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                     CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                     CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                     CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                     CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                  end;
               Active := True;
            end;
      end;

   // 그룹별 입찰 시 하단의 내용을 변경하는 작업.
   if (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '1') or
      (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '3') then
      begin
         with CDS_LINE do
            begin
               Active := False;
               with SQL do
                  begin
                     Clear;
                     ADD('select A.SEQ_NO              A_SEQ_NO,                          ');
                     ADD('       A.ACCT_CD             A_ACCT_CD,                         ');
                     ADD('       A.BID_CLS_CD          A_BID_CLS_CD,                      ');
                     ADD('       A.BID_GRP_CD          A_BID_GRP_CD,                      ');
                     ADD('       A.ASSET_CLS           A_ASSET_CLS,                       ');
                     ADD('       A.MTR_CD              A_MTR_CD,                          ');
                     ADD('       A.MTR_SUBCD           A_MTR_SUBCD,                       ');
                     ADD('       A.MAKER_CD_1          A_MAKER_CD_1,                      ');
                     ADD('       A.INS_M1              A_INS_M1,                          ');
                     ADD('       A.MAKER_CD_2          A_MAKER_CD_2,                      ');
                     ADD('       A.INS_M2              A_INS_M2,                          ');
                     ADD('       A.MAKER_CD_3          A_MAKER_CD_3,                      ');
                     ADD('       A.INS_M3              A_INS_M3,                          ');
                     ADD('       A.MAKER_CD_4          A_MAKER_CD_4,                      ');
                     ADD('       A.INS_M4              A_INS_M4,                          ');
                     ADD('       A.MAKER_CD_5          A_MAKER_CD_5,                      ');
                     ADD('       A.INS_M5              A_INS_M5,                          ');
                     ADD('       A.INS_MONY            A_INS_MONY,                        ');
                     ADD('       A.INS_BO              A_INS_BO,                          ');
                     ADD('       A.INS_PER             A_INS_PER,                         ');
                     ADD('       A.INS_S_MONY          A_INS_S_MONY,                      ');
                     ADD('       A.BEF_PRC             A_BEF_PRC,                         ');
                     ADD('       A.QTY                 A_QTY,                             ');
                     ADD('       A.SER_PRC             A_SER_PRC,                         ');
                     ADD('       A.SER_RAT             A_SER_RAT,                         ');
                     ADD('       A.MONY                A_MONY,                            ');
                     ADD('       A.WIN_VEN_CD          A_WIN_VEN_CD,                      ');
                     ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,          								 ');
                     ADD('       A.REM                 A_REM,                              ');
                     ADD('       A.BUD_AGRE_NO         A_BUD_AGRE_NO,                      ');
                     ADD('       A.BUD_AGRE_MONY       A_BUD_AGRE_MONY,                    ');
                     ADD('       A.CNSLT_NO            A_CNSLT_NO,                         ');
                     ADD('       A.CONT_NO             A_CONT_NO,                          ');
                     ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,       							   ');
                     ADD('       A.MID_MAN_YN          A_MID_MAN_YN,                    ');
                     ADD('       A.END_YN              A_END_YN,                        ');
                     ADD('       B.ACCT_CD             B_ACCT_CD,                       ');
                     ADD('       B.MTR_NM_KOR          B_MTR_NM_KOR,                    ');
                     ADD('       B.SZ                  B_SZ,                            ');
                     ADD('       B.UNT                 B_UNT                            ');
                     ADD('from   GEBIDDDT A, GEMTCDIT B                            ');
                     ADD('where  B.ASSET_CLS      = A.ASSET_CLS                    ');
                     ADD('and    B.MTR_CD         = A.MTR_CD                       ');
                     ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                    ');
                     ADD('and    B.BUY_REQ_YN     = ''Y''                            ');
                     ADD('and    A.BID_CLS        = :I_BID_CLS               ');
                     ADD('and    A.DEPT_CD        = :I_DEPT_CD               ');
                     ADD('and    A.YR             = :I_YR                   ');
                     ADD('and    A.SEQ            = convert(integer, :I_SEQ)                    ');
                     ADD('and    A.LINE_NO        = convert(integer, :I_LINE_NO)                ');
                     ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD            ');
                     CDS_LINE.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                     CDS_LINE.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                     CDS_LINE.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                     CDS_LINE.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                     CDS_LINE.Parameters.ParamByName('I_LINE_NO').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                     CDS_LINE.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                  end;
               Active := True;
            end;
      end;

   if (CDS_LINE.Active) and
      (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '1') then
      begin
         CDS_LINE.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
            VarArrayOf([CDS_T.FieldByName('W_ASSET_CLS').AsString,
            CDS_T.FieldByName('W_MTR_CD').AsString,
               CDS_T.FieldByName('W_MTR_SUBCD').AsString]), []);

         dbgd3.Columns.Items[5].PickList.Clear;

         dbgd3.Columns.Items[5].PickList.Add(
            sMakerNm(CDS_Mak, CDS_LINE.FieldByName('A_MAKER_CD_1').AsString));
         dbgd3.Columns.Items[5].PickList.Add(
            sMakerNm(CDS_Mak, CDS_LINE.FieldByName('A_MAKER_CD_2').AsString));
         dbgd3.Columns.Items[5].PickList.Add(
            sMakerNm(CDS_Mak, CDS_LINE.FieldByName('A_MAKER_CD_3').AsString));
         dbgd3.Columns.Items[5].PickList.Add(
            sMakerNm(CDS_Mak, CDS_LINE.FieldByName('A_MAKER_CD_4').AsString));
         dbgd3.Columns.Items[5].PickList.Add(
            sMakerNm(CDS_Mak, CDS_LINE.FieldByName('A_MAKER_CD_5').AsString));

         with ListCd.Items do
            begin
               Clear;
               Add(CDS_LINE.FieldByName('A_MAKER_CD_1').AsString);
               Add(CDS_LINE.FieldByName('A_MAKER_CD_2').AsString);
               Add(CDS_LINE.FieldByName('A_MAKER_CD_3').AsString);
               Add(CDS_LINE.FieldByName('A_MAKER_CD_4').AsString);
               Add(CDS_LINE.FieldByName('A_MAKER_CD_5').AsString);
            end;

         with ListIns.Items do
            begin
               Clear;
               Add(CDS_LINE.FieldByName('A_INS_M1').AsString);
               Add(CDS_LINE.FieldByName('A_INS_M2').AsString);
               Add(CDS_LINE.FieldByName('A_INS_M3').AsString);
               Add(CDS_LINE.FieldByName('A_INS_M4').AsString);
               Add(CDS_LINE.FieldByName('A_INS_M5').AsString);
            end;
      end;

   if (CDS_GRP.Active) and
      (CDS_T.FieldByName('A_BID_CLS_CD').AsString = '2') then
      begin
         CDS_GRP.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
            VarArrayOf([CDS_T.FieldByName('W_ASSET_CLS').AsString,
            CDS_T.FieldByName('W_MTR_CD').AsString,
               CDS_T.FieldByName('W_MTR_SUBCD').AsString]), []);

         dbgd4.Columns.Items[2].PickList.Clear;

         dbgd4.Columns.Items[2].PickList.Add(
            sMakerNm(CDS_Mak, CDS_GRP.FieldByName('A_MAKER_CD_1').AsString));
         dbgd4.Columns.Items[2].PickList.Add(
            sMakerNm(CDS_Mak, CDS_GRP.FieldByName('A_MAKER_CD_2').AsString));
         dbgd4.Columns.Items[2].PickList.Add(
            sMakerNm(CDS_Mak, CDS_GRP.FieldByName('A_MAKER_CD_3').AsString));
         dbgd4.Columns.Items[2].PickList.Add(
            sMakerNm(CDS_Mak, CDS_GRP.FieldByName('A_MAKER_CD_4').AsString));
         dbgd4.Columns.Items[2].PickList.Add(
            sMakerNm(CDS_Mak, CDS_GRP.FieldByName('A_MAKER_CD_5').AsString));

         with ListCd1.Items do
            begin
               Clear;
               Add(CDS_GRP.FieldByName('A_MAKER_CD_1').AsString);
               Add(CDS_GRP.FieldByName('A_MAKER_CD_2').AsString);
               Add(CDS_GRP.FieldByName('A_MAKER_CD_3').AsString);
               Add(CDS_GRP.FieldByName('A_MAKER_CD_4').AsString);
               Add(CDS_GRP.FieldByName('A_MAKER_CD_5').AsString);
            end;

         with ListIns1.Items do
            begin
               Clear;
               Add(CDS_GRP.FieldByName('A_INS_M1').AsString);
               Add(CDS_GRP.FieldByName('A_INS_M2').AsString);
               Add(CDS_GRP.FieldByName('A_INS_M3').AsString);
               Add(CDS_GRP.FieldByName('A_INS_M4').AsString);
               Add(CDS_GRP.FieldByName('A_INS_M5').AsString);
            end;
      end;
end;                                              // DATA CHANGE END

procedure TGE3107S0.sbt1Click(Sender: TObject);
begin
   if not (CDS_T.Locate('W_SEQ_NO', StrToInt(ed1.Text), [loPartialKey])) then
      MessageDlg(ed1.Text + ' 이란 연번이 존재하지 않습니다.', mtWarning, [mbOK], 0);
end;

procedure TGE3107S0.ed1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt1Click(sbt1);
end;

procedure TGE3107S0.sbt2Click(Sender: TObject);
begin
   if not (CDS_T.Locate('W_SEQ_NO', StrToInt(ed2.Text), [loPartialKey])) then
      MessageDlg(ed1.Text + ' 이란 연번이 존재하지 않습니다.', mtWarning, [mbOK], 0);
end;

procedure TGE3107S0.ed2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt2Click(sbt2);
end;

procedure TGE3107S0.sbt3Click(Sender: TObject);
begin
   if not (CDS_T.Locate('A_BID_GRP_CD', ed3.Text, [loPartialKey])) then
      MessageDlg(ed1.Text + ' 이란 그룹이 존재하지 않습니다.', mtWarning, [mbOK], 0);
end;

procedure TGE3107S0.ed3KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt3Click(sbt3);
end;

procedure TGE3107S0.sbt4Click(Sender: TObject);
begin
   if not (CDS_T.Locate('A_BID_GRP_CD', ed4.Text, [loPartialKey])) then
      MessageDlg(ed1.Text + ' 이란 그룹이 존재하지 않습니다.', mtWarning, [mbOK], 0);
end;

procedure TGE3107S0.ed4KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt4Click(sbt4);
end;

procedure TGE3107S0.sbt5Click(Sender: TObject);
begin
   if not (CDS_T.Locate('A_BID_GRP_CD', ed5.Text, [loPartialKey])) then
      MessageDlg(ed1.Text + ' 이란 그룹이 존재하지 않습니다.', mtWarning, [mbOK], 0);
end;

procedure TGE3107S0.ed5KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt5Click(sbt5);
end;

procedure TGE3107S0.spb1Click(Sender: TObject);
var
   sA_Prc, sSer_Prc: Single;

begin
   // ~ 이미 낙찰 된 내용에 대해서도 20배수 점검하는 지.(1차 ~ 2차) ?
   {   while not Eof do
      begin // 낙찰이 안된 품목에 한하여 set한다.
         if FieldByName('A_WIN_CLS_CD').AsString <> 'Y' then
            begin
               Edit;
               FieldByName('A_WIN_CLS_CD').AsString := sWincls;
               Post;
            end;
         Next;
      end;}

   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try

      with CDS_T do
         begin
            DisableControls;

            Filtered := False;
            Filter := '';

            TOT_MONY := 0;
            First;
            while not (EOF) do
               begin
                  {  [1]. 품목별 비율입찰(비율)
                        ~ 응찰한 제조회사의 (보험약가 * 예정수량) * 응찰비율(%을 .으로)로
                          해서 나온 금액으로 한다. !}
                  if FieldByName('A_BID_CLS_CD').AsString = '1' then
                     begin
                        if (FieldByName('A_INS_MONY').AsFloat > 0) and
                           (FieldByName('A_APP_RAT').AsFloat > 0) then
                           begin
                              CDS_LINE.Active := False;
                              with CDS_LINE.Parameters do
                                 begin
                                    ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                                    ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                                    ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                                    ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                                    ParamByName('I_LINE_NO').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                                    ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                                 end;
                              CDS_LINE.Active := True;

                              TOT_MONY := TOT_MONY
                                 + ((FieldByName('A_INS_MONY').AsFloat
                                 * CDS_LINE.FieldByName('A_QTY').AsFloat)
                                 * (FieldByName('A_APP_RAT').AsFloat / 100));
                           end;
                     end;

                  {  [2]. 구룹별 비율입찰(비율)
                       ~ 응찰한 제조회사의 (보험약가 * 예정수량) * 응찰비율(%을 .으로)로
                          해서 나온 금액으로 한다. ! 해당 그룹의 품목을 다 더한 것}
                  if FieldByName('A_BID_CLS_CD').AsString = '2' then
                     begin
                        if (FieldByName('A_INS_MONY').AsFloat > 0) and
                           (FieldByName('A_APP_RAT').AsFloat > 0) then
                           begin
                              CDS_GRP.Active := False;
                              with CDS_GRP.Parameters do
                                 begin
                                    ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                                    ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                                    ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                                    ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                                    ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                                    ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                                 end;
                              CDS_GRP.Active := True;

                              CDS_GRP.First;
                              while not CDS_GRP.Eof do
                                 begin
                                    TOT_MONY := TOT_MONY
                                       + ((FieldByName('A_INS_MONY').AsFloat
                                       * CDS_GRP.FieldByName('A_QTY').AsFloat)
                                       * (FieldByName('A_APP_RAT').AsFloat / 100));

                                    CDS_GRP.Next;
                                 end;             // while end
                           end;
                     end;

                  {  [3]. 품목별 단가 입찰(단가)
                        // 품목별 단가 입찰
                        { 응찰가(단가) * 수량 >> 금액으로 한다.}
                  if FieldByName('A_BID_CLS_CD').AsString = '3' then
                     begin
                        if FieldByName('A_APP_MONY').AsFloat > 0 then
                           begin
                              CDS_LINE.Active := False;
                              with CDS_LINE.Parameters do
                                 begin
                                    ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                                    ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                                    ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                                    ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                                    ParamByName('I_LINE_NO').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                                    ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                                 end;
                              CDS_LINE.Active := True;

                              TOT_MONY := TOT_MONY
                                 + (FieldByName('A_APP_MONY').AsFloat
                                 * CDS_LINE.FieldByName('A_QTY').AsFloat);
                           end;
                     end;

                  {  [4]. 단가 총액 입찰(그룹) (응찰 입력 시 소수점 무)
                        ~ 그룹 응찰단가 / 서울대 조사단가 합 = A
                          품목별조사가 * A = B를 각 품목별로 구해서 응찰가 합에 더한다}
                  if FieldByName('A_BID_CLS_CD').AsString = '4' then
                     begin
                        if FieldByName('A_APP_MONY').AsFloat > 0 then
                           begin
                              CDS_GRP.Active := False;
                              with CDS_GRP.Parameters do
                                 begin
                                    ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                                    ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                                    ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                                    ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                                    ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                                    ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                                 end;
                              CDS_GRP.Active := True;

                              sSer_Prc := 0;
                              CDS_GRP.First;
                              while not CDS_GRP.Eof do
                                 begin
                                    sSer_Prc := sSer_Prc
                                       + CDS_GRP.FieldByName('A_SER_PRC').AsFloat;

                                    CDS_GRP.Next;
                                 end;             // while end

                              sA_Prc := 0;
                              sA_Prc := FieldByName('A_APP_MONY').AsFloat
                                 / sSer_Prc;

                              CDS_GRP.First;
                              while not CDS_GRP.Eof do
                                 begin
                                    TOT_MONY := TOT_MONY
                                       + (CDS_GRP.FieldByName('A_SER_PRC').AsFloat
                                       * sA_Prc);
                                    CDS_GRP.Next;
                                 end;             // while end
                           end;
                     end;

                  {  [5]. 금액 총액 입찰(구룹)
                         ~ 금액을 합한 것}
                  if FieldByName('A_BID_CLS_CD').AsString = '5' then
                     begin
                        TOT_MONY := TOT_MONY
                           + FieldByName('A_APP_MONY').AsFloat;
                     end;

                  Next;
               end;                               { while end }

            stMonyApp.Caption := format('%7.0n', [TOT_MONY]);

            // 보증금의 20배을 초과 시 색깔을 변환한다.
            if stMony20.Caption >= stMonyApp.Caption then
               stMonyApp.Font.Color := clBlue
            else
               stMonyApp.Font.Color := clRed;

            PageControl1Change(PageControl1);
            EnableControls;

         end;                                     // with end

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3107S0.N1Click(Sender: TObject);
begin                                             // 응찰 업체 별 조회
   {   if GE3401S0 = nil then Application.CreateForm(TGE3401S0, GE3401S0)
                        else BringWindowToTop(GE3401S0.Handle);

      GE3401S0.PageControl1.ActivePage :=  GE3401S0.TabSheet1;
      // 입찰내용 set
      GE3401S0.stxType.Caption    := stxType.Caption;
      GE3401S0.stxDept.Caption    := stxDept.Caption;
      GE3401S0.sedYear.Value      := sedYear.Value;
      GE3401S0.edtNum.Text        := edtNum.Text;}
end;

procedure TGE3107S0.N3Click(Sender: TObject);
begin                                             // 응찰 물품별 별 조회
   {   if GE3401S0 = nil then Application.CreateForm(TGE3401S0, GE3401S0)
                        else BringWindowToTop(GE3401S0.Handle);

      GE3401S0.PageControl1.ActivePage :=  GE3401S0.TabSheet2;
      // 입찰내용 set
      GE3401S0.stxType.Caption    := stxType.Caption;
      GE3401S0.stxDept.Caption    := stxDept.Caption;
      GE3401S0.sedYear.Value      := sedYear.Value;
      GE3401S0.edtNum.Text        := edtNum.Text;}
end;

procedure TGE3107S0.CDS_T_1BeforePost(DataSet: TDataSet);
const
   sMaker: string = 'A_MAKER_CD_';
   sIns: string = 'A_INS_M';
var
   i: Integer;
   sTmp: string;
begin
   {   if CDS_LINE.Active then
         begin
            with CDS_LINE do begin
               Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
                       VarArrayOf([CDS_T.FieldByName('W_ASSET_CLS').AsString,
                                   CDS_T.FieldByName('W_MTR_CD').AsString,
                                   CDS_T.FieldByName('W_MTR_SUBCD').AsString]), []);

               for i := 1 to 5 do begin
                  sTmp := sMaker + IntToStr(i);
                  if (FieldByName(sTmp).AsString <> CDS_T.FieldByName('A_MAKER_CD').AsString) then Continue;
                  sTmp := sIns + IntToStr(i);
                  CDS_T.FieldByName('A_INS_MONY').AsFloat := FieldByName(sTmp).AsFloat;
               end;
            end;
         end;}

   if CDS_GRP.Active then
      begin
         with CDS_GRP do
            begin
               Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD',
                  VarArrayOf([CDS_T.FieldByName('W_ASSET_CLS').AsString,
                  CDS_T.FieldByName('W_MTR_CD').AsString,
                     CDS_T.FieldByName('W_MTR_SUBCD').AsString]), []);

               for i := 1 to 5 do
                  begin
                     sTmp := sMaker + IntToStr(i);
                     if (FieldByName(sTmp).AsString <> CDS_T.FieldByName('A_MAKER_CD').AsString) then
                        Continue;
                     sTmp := sIns + IntToStr(i);
                     CDS_T.FieldByName('A_INS_MONY').AsFloat := FieldByName(sTmp).AsFloat;
                  end;
            end;
      end;
end;

procedure TGE3107S0.dbgd3TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;

end;

procedure TGE3107S0.dbgd4TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;

end;

procedure TGE3107S0.dbgd5TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;

end;

procedure TGE3107S0.dbgd6TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;

end;

procedure TGE3107S0.dbgd3ColExit(Sender: TObject);
begin                                             //품목별 비율 입찰 제조회사 및 보험약가 선택
   if CDS_T.State = dsEdit then
      begin
         if CDS_T.FieldByName('W_MAKER_NM').AsString <> '' then
            begin
               CDS_T.FieldByName('A_INS_MONY').AsFloat
                  := StrToFloat(ListIns.Items.Strings[dbgd3.Columns.Items[5].PickList.IndexOf(CDS_T.FieldByName('W_MAKER_NM').AsString)]);
               CDS_T.FieldByName('A_MAKER_CD').AsString
                  := ListCd.Items.Strings[dbgd3.Columns.Items[5].PickList.IndexOf(CDS_T.FieldByName('W_MAKER_NM').AsString)];
            end
         else
            begin
               CDS_T.FieldByName('A_INS_MONY').AsFloat := 0;
               CDS_T.FieldByName('A_MAKER_CD').AsString := '';
            end;
      end;
end;

procedure TGE3107S0.dbgd4ColExit(Sender: TObject);
begin                                             //그룹별 비율 입찰 제조회사 및 보험약가 선택
   if CDS_T.State = dsEdit then
      begin
         if CDS_T.FieldByName('W_MAKER_NM').AsString <> '' then
            begin
               CDS_T.FieldByName('A_INS_MONY').AsFloat
                  := StrToFloat(ListIns1.Items.Strings[dbgd4.Columns.Items[2].PickList.IndexOf(CDS_T.FieldByName('W_MAKER_NM').AsString)]);
               CDS_T.FieldByName('A_MAKER_CD').AsString
                  := ListCd1.Items.Strings[dbgd4.Columns.Items[2].PickList.IndexOf(CDS_T.FieldByName('W_MAKER_NM').AsString)];
            end
         else                                     // 제조회사가 클릭 된 상태 므로 상단의 내용이 listbox의 인덱스를 가지고 있음.
            begin
               CDS_T.FieldByName('A_INS_MONY').AsFloat := 0;
               CDS_T.FieldByName('A_MAKER_CD').AsString := '';
            end;
      end;
end;

procedure TGE3107S0.bbt3108Click(Sender: TObject);
begin                                             // 낙찰가 등록
   if (GE3108S0 = nil) then
      Application.CreateForm(TGE3108S0, GE3108S0)
   else
      BringWindowToTop(GE3108S0.Handle);

   GE3108S0.stxType.Caption := stxType.Caption;
   GE3108S0.stxDept.Caption := stxDept.Caption;
   GE3108S0.sedYear.Text := sedYear.Text;
   GE3108S0.edtNum.Text := edtNum.Text;

   Close;
end;

end.
