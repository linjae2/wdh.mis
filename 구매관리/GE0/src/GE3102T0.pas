{==============================================================================
   화일이름 : GE3101T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고관리 구매관리 접수번호등록 괸리
              수정이력 :
              수정일자 : 99/06/08
              수 정 자 :
              수정내역 :
   비고 : 1). 전체
          2). 접수대상 : 접수번호와 일자가 NULL인 것.
          3). 접수완료 : 접수번호와 일자가 NOT NULL인 것.
          4). 접수취소 : 선택된 내용을 접수번호와 일자를 Clear set.
                         접수를 다시 하고자 하는 경우
          5). 무효처리 : 종료에 Y를 선택 후 접수번호 무효처리 선택(전체일 때만 나온다).
                         접수번호가 NULL 일자가 NOT NULL인 것.
          6). 시작 구매요구번호에 의한 조회는 추후에 현업과 상의하여 1건만 나오든지
              전체를 내보내고 시작 구매번호에의한 자료 조회 인지.
 ==============================================================================}
unit GE3102T0;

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
   Menus,
   ADODB;

type
   TGE3102S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      spb_Detail: TSpeedButton;
      CDSet1: TADOQuery;
      CDSet1BUY_NO: TStringField;
      CDSet1BUY_CLS: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1DTE: TStringField;
      CDSet1TOT_MONY: TBCDField;
      CDSet1MTR_CNT: TIntegerField;
      CDSet1BUY_REQ_RSN: TStringField;
      CDSet1REG_CD: TStringField;
      CDSet1BUY_REQ_CLS: TStringField;
      CDSet1BUY_REQ_EXP: TStringField;
      CDSet1ACPTNO: TStringField;
      CDSet1ACPT_NO: TStringField;
      CDSet1ACPT_NO1: TIntegerField;
      CDSet1ACPT_NO2: TIntegerField;
      CDSet1ACPT_DTE: TStringField;
      CDSet1CNSLT_END_CLS: TStringField;
      CDSet1PROC_END_CD: TStringField;
      CDSet1PROC_END_YN: TStringField;
      CDSet1BUD_AGRE_YN: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1ASSET_CLS: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1StateFlag: TStringField;
      CDSet1StateFlag1: TStringField;
      CDSet2: TADOQuery;
      CDSet2BUY_NO: TStringField;
      CDSet2BUY_CLS: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2YR: TStringField;
      CDSet2SEQ: TIntegerField;
      CDSet2DTE: TStringField;
      CDSet2TOT_MONY: TBCDField;
      CDSet2MTR_CNT: TIntegerField;
      CDSet2BUY_REQ_RSN: TStringField;
      CDSet2REG_CD: TStringField;
      CDSet2BUY_REQ_CLS: TStringField;
      CDSet2BUY_REQ_EXP: TStringField;
      CDSet2ACPTNO: TStringField;
      CDSet2ACPT_NO: TStringField;
      CDSet2ACPT_NO1: TIntegerField;
      CDSet2ACPT_NO2: TIntegerField;
      CDSet2ACPT_DTE: TStringField;
      CDSet2CNSLT_END_CLS: TStringField;
      CDSet2PROC_END_CD: TStringField;
      CDSet2PROC_END_YN: TStringField;
      CDSet2BUD_AGRE_YN: TStringField;
      CDSet2BUD_AGRE_NO: TStringField;
      CDSet2ASSET_CLS: TStringField;
      CDSet2DEPT_NM: TStringField;
      CDSet2StateFlag: TStringField;
      CDSet2StateFlag1: TStringField;
      DS1: TDataSource;
      CDSet_Detail: TADOQuery;
      CDSet_DetailBUY_CLS: TStringField;
      CDSet_DetailDEPT_CD: TStringField;
      CDSet_DetailYR: TStringField;
      CDSet_DetailSEQ: TIntegerField;
      CDSet_DetailLINE_NO: TIntegerField;
      CDSet_DetailASSET_CLS: TStringField;
      CDSet_DetailMTR_CD: TStringField;
      CDSet_DetailMTR_SUBCD: TStringField;
      CDSet_DetailCASE_UNT: TStringField;
      CDSet_DetailCONV_QTY: TBCDField;
      CDSet_DetailREQ_DTE: TStringField;
      CDSet_DetailCURR_STCK_QTY: TBCDField;
      CDSet_DetailREQ_QTY: TBCDField;
      CDSet_DetailAUTH_QTY: TBCDField;
      CDSet_DetailMAYB_PRC: TBCDField;
      CDSet_DetailMONY: TBCDField;
      CDSet_DetailCNSLT_SUM_QTY: TBCDField;
      CDSet_DetailCNSLT_END_CLS: TStringField;
      CDSet_DetailCNSLT_NO: TStringField;
      CDSet_DetailBID_NO: TStringField;
      CDSet_DetailSEQ_NO: TIntegerField;
      CDSet_DetailBID_CLS: TStringField;
      CDSet_DetailFXASSET_MGTNO: TStringField;
      CDSet_DetailCNSLT_GRP: TStringField;
      CDSet_DetailACCT_CD: TStringField;
      CDSet_DetailMTR_NM_KOR: TStringField;
      CDSet_DetailSZ: TStringField;
      CDSet_DetailUNT: TStringField;
      CDSet_Detail1: TADOQuery;
      DS2: TDataSource;
      CDS_Dept: TADOQuery;
      DS_Dept: TDataSource;
      CDSet_DetailINS_CLS: TStringField;
      CDSet_DetailBAL_NO: TStringField;
      Panel3: TPanel;
      Panel2: TPanel;
      Label7: TLabel;
      spb1: TSpeedButton;
      spbDept1: TSpeedButton;
      rg2: TRadioGroup;
      gbx2: TGroupBox;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      Label11: TLabel;
      ST1: TStaticText;
      SE1: TSpinEdit;
      S_DEPT_CD: TEdit;
      edSeq1: TEdit;
      edSeq2: TEdit;
      gbx1: TGroupBox;
      Label8: TLabel;
      Label10: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      rg1: TRadioGroup;
      bbtFind: TBitBtn;
      DTP3: TDateTimePicker;
      rg0: TRadioGroup;
      combx_Dept: TComboBox;
      stx_DeptNm: TStaticText;
      chk_F: TCheckBox;
      DBNavigator1: TDBNavigator;
      dbgd1: TDBGrid;
      dbgd_Detail: TDBGrid;
      Splitter1: TSplitter;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtFindClick(Sender: TObject);
      procedure bbtEnterClick(Sender: TObject);
      procedure bbtCancelClick(Sender: TObject);
      procedure dbgd1TitleClick(Column: TColumn);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd1EditButtonClick(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure rg0Click(Sender: TObject);
      procedure combx_DeptChange(Sender: TObject);
      procedure CDSet11ACPT_DTEChange(Sender: TField);
      procedure CDSet21ACPT_DTEChange(Sender: TField);
      procedure CDSet31ACPT_DTEChange(Sender: TField);
      procedure CDSet41ACPT_DTEChange(Sender: TField);
      procedure N3Click(Sender: TObject);
      procedure bbt3106Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure bbtInitClick(Sender: TObject);
      procedure spbDept1Click(Sender: TObject);
      procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure S_DEPT_CDExit(Sender: TObject);
      procedure spb_DetailClick(Sender: TObject);
      procedure spb_Detail_ExitClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet4CalcFields(DataSet: TDataSet);
      procedure CDSet3CalcFields(DataSet: TDataSet);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure FormActivate(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure rg2Click(Sender: TObject);
      procedure combx_DeptClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      procedure EP1_Query;
      procedure EP2_Query;
      procedure EP3_Query;
      procedure EP4_Query;
      procedure Cnslt_yn(DataSet: TDataSet);
      procedure Choice_Click(DataSet: TDataSet);

      procedure Acpt_day;                         // 접수기간 별
      procedure Acpt_no;                          // 접수번호 별
      { Private declarations }
   public
      sASSET_CLS: string;
      rg1_i: string;                              // 자산구분 index
      rg2_i: string;                              // 계약구분 index
      { Public declarations }
   end;

var
   GE3102S0: TGE3102S0;

implementation

uses ge0_t_01_c,
   GE8206T0,
   Gefunc,
   GEgValue,
   GEWait,
   DBT0,
   DBT2,
   GE3507T0,
   GE4411T0,
   GE3103T0,
   GE3101T0;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3102S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3102S0.FormCreate(Sender: TObject);
begin

   DTP1.Date := Date;                             // 시작
   DTP2.Date := Date;                             // 끝
   DTP3.Date := Date;                             // SYSTEM DATE

   SE1.Text := FormatDateTime('YYYY', Date);

   rg1_i := '1';                                  // 취득구분
   rg2_i := '1';                                  // 계약방법

   S_DEPT_CD.Text := gsPU;                        // 구매과
   //   bbtCancel.Visible := False;      // 접수 무효
   //   bbtEnter.Visible  := False;      // 접수 등록

   with DM2, CDS_Dept do
      begin
         if not (Active) then
            Open;

         First;
         while not EOF do
            begin
               combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);
               Next;
            end;
      end;

   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0 do
      begin
         with CDS154 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '154';
                  Open;
               end;
      end;
   rg2Click(Sender);
end;

procedure TGE3102S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM0.CDS154.Close;
   //   CDS_Dept.Active := False;

   Action := caFree;

end;

procedure TGE3102S0.bbtFindClick(Sender: TObject);
begin
   if DateToStr(DTP1.Date) > DateToStr(DTP2.Date) then
      begin
         ShowMessage('기간을 점검하세요!!(FROM > TO)');
         Exit;
      end;

   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try
      case rg0.ItemIndex of
         0:
            begin                                 // 접수기간 별
               Acpt_day;
               DS1.DataSet := CDSet1;
            end;
         1:                                       // 접수번호 별
            begin
               if (EdSeq1.Text = '') and (EdSeq2.Text = '') then
                  begin
                     ShowMessage('접수번호를 입력 후 선택하세요!!');
                     exit;
                  end;
               Acpt_no;
               DS1.DataSet := CDSet2;
            end;
      end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;

end;

procedure TGE3102S0.Acpt_day;
begin
   // 접수 기간 별 조회.
   with CDSet1 do
      begin
         Active := False;
         //ge0_d_01.sql geb_sel_GEBRCMST_09:
         SQL.Clear;
         SQL.Text := ' Select Distinct                                                                            '
            + '   A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,          '
            + '   A.BUY_CLS                                        BUY_CLS,                                '
            + '   A.DEPT_CD                                        DEPT_CD,                                '
            + '   A.YR                                             YR,                                     '
            + '   A.SEQ                                            SEQ,                                    '
            + '   A.DTE                                            DTE,                                    '
            + '   isnull(A.TOT_MONY,0)                             TOT_MONY,                               '
            + '   A.MTR_CNT                                        MTR_CNT,                                '
            + '   A.BUY_REQ_RSN                                    BUY_REQ_RSN,                            '
            + '   A.REG_CD                                         REG_CD,                                 '
            + '   A.BUY_REQ_CLS                                    BUY_REQ_CLS,                            '
            + '   (case A.BUY_REQ_CLS when ''1'' then ''일반''                                             '
            + '                       when ''2'' then ''단가''                                             '
            + '                       when ''3'' then ''선납'' end)    BUY_REQ_EXP,                        '
            + '   A.ACPTNO                                         ACPTNO,                                 '
            + '   substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
            + '   convert(int,rtrim(substring(A.ACPTNO, 7, 4)))    ACPT_NO1,                               '
            + '   convert(int,rtrim(substring(A.ACPTNO, 11, 5)))   ACPT_NO2,                               '
            + '   A.ACPT_DTE                                       ACPT_DTE,                               '
            + '   isnull(A.CNSLT_END_CLS,''N'')                    CNSLT_END_CLS,                          '
            + '   A.PROC_END_CD                                    PROC_END_CD,                            '
            + '   A.PROC_END_YN                                    PROC_END_YN,                            '
            + '   A.BUD_AGRE_YN                                    BUD_AGRE_YN,                            '
            + '   A.BUD_AGRE_NO                                    BUD_AGRE_NO,                            '
            + '   B.ASSET_CLS                                      ASSET_CLS,                              '
            + '   C.DEPT_NM                                        DEPT_NM,                                '
            + '   convert(varchar,'''')                              StateFlag,                            '
            + '   convert(varchar,'''')                              StateFlag1                            '
            + ' from GEBRCMST A, GEBRDEST B, CCDEPART C                                                    '
            + ' where A.BUY_CLS   = B.BUY_CLS                                                              '
            + '   and A.DEPT_CD   = B.DEPT_CD                                                              '
            + '   and A.YR        = B.YR                                                                   '
            + '   and A.SEQ       = B.SEQ                                                                  '
            + '   and A.DEPT_CD   = C.DEPT_CD                                                              '
            + '   and A.ACPTNO    IS NOT  NULL                                                             '
            + '   and A.ACPT_DTE  IS NOT  NULL                                                             '
            + '   and SUBSTRING(A.ACPTNO,1,3) = ''LEZ''                                                      '
            + '   and B.ASSET_CLS = :I_ASSET_CLS                                                           '
            + '   and (case when A.BUY_REQ_CLS =''3'' then ''1'' else A.BUY_REQ_CLS end) = :I_BUY_REQ_CLS  '
            + '   and A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                                 '
            + '   and A.ACPT_DTE between :I_DTE_F  and :I_DTE_T                                            '
            + ' order by ACPT_NO1 , ACPT_NO2                                                               ';

         parameters.ParamByName('I_ASSET_CLS').Value := rg1_i; //초기치는 재고자산
         parameters.ParamByName('I_BUY_REQ_CLS').Value := rg2_i; // 계약구분은 일반
         parameters.ParamByName('I_DTE_F').Value := FormatDateTime('YYYY-MM-DD', DTP1.Date);
         parameters.ParamByName('I_DTE_T').Value := FormatDateTime('YYYY-MM-DD', DTP2.Date);
         parameters.ParamByName('I_DEPT_CD').Value := combx_Dept.Text;
         Active := True;
         //     SQL.SaveToFile('c:\aaa.sql');
         First;
         if RecordCount <> 0 then
            begin                                 // 선택 버튼
               //        bbtChoice.Visible := True;
            end
         else
            begin
               ShowMessage('선택하신 조건에 맞는 자료가 존재하지 않습니다');
               exit;
            end;
      end;                                        // with cdset1 end
end;

procedure TGE3102S0.Acpt_no;
begin
   // 접수 번호 별 조회.
   if chk_F.Checked = true then
      rg2_i := '3';
   with CDSet2 do
      begin
         Active := False;

         //ge0_d_01.sql geb_sel_GEBRCMST_10--EP2
         SQL.Clear;
         SQL.Text := ' Select Distinct                                                                            '
            + '   A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,          '
            + '   A.BUY_CLS                               BUY_CLS,                                         '
            + '   A.DEPT_CD                               DEPT_CD,                                         '
            + '   A.YR                                    YR,                                              '
            + '   A.SEQ                                   SEQ,                                             '
            + '   A.DTE                                   DTE,                                             '
            + '   isnull(A.TOT_MONY,0)                    TOT_MONY,                                        '
            + '   A.MTR_CNT                               MTR_CNT,                                         '
            + '   A.BUY_REQ_RSN                           BUY_REQ_RSN,                                     '
            + '   A.REG_CD                                REG_CD,                                          '
            + '   A.BUY_REQ_CLS                           BUY_REQ_CLS,                                     '
            + '   (case A.BUY_REQ_CLS when ''1'' then ''일반''                                             '
            + '                       when ''2'' then ''단가''                                             '
            + '                       when ''3'' then ''선납'' end)    BUY_REQ_EXP,                        '
            + '   A.ACPTNO                                ACPTNO,                                          '
            + '   substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
            + '   convert(int,rtrim(substring(A.ACPTNO, 7, 4)))    ACPT_NO1,                               '
            + '   convert(int,rtrim(substring(A.ACPTNO, 11, 5)))   ACPT_NO2,                               '
            + '   A.ACPT_DTE                              ACPT_DTE,                                        '
            + '   isnull(A.CNSLT_END_CLS, ''N'')          CNSLT_END_CLS,                                   '
            + '   A.PROC_END_CD                           PROC_END_CD,                                     '
            + '   A.PROC_END_YN                           PROC_END_YN,                                     '
            + '   A.BUD_AGRE_YN                           BUD_AGRE_YN,                                     '
            + '   A.BUD_AGRE_NO                           BUD_AGRE_NO,                                     '
            + '   B.ASSET_CLS                             ASSET_CLS,                                       '
            + '   C.DEPT_NM                               DEPT_NM,                                         '
            + '   convert(varchar,'''')                              StateFlag,                            '
            + '   convert(varchar,'''')                              StateFlag1                            '
            + ' from GEBRCMST A, GEBRDEST B, CCDEPART C                                                    '
            + ' where A.BUY_CLS         = B.BUY_CLS                                                        '
            + '   and A.DEPT_CD         = B.DEPT_CD                                                        '
            + '   and A.YR              = B.YR                                                             '
            + '   and A.SEQ             = B.SEQ                                                            '
            + '   and A.DEPT_CD         = C.DEPT_CD                                                        '
            + '   and A.ACPTNO   IS NOT NULL                                                               '
            + '   and A.ACPT_DTE IS NOT NULL                                                               '
            + '   and B.ASSET_CLS       = :I_ASSET_CLS                                                     '
            + '   and A.BUY_REQ_CLS     = :I_BUY_REQ_CLS  '
            + '   and A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                                 '
            + '   and substring(A.ACPTNO, 1,1) = :ACPT_CLS                                                 '
            + '   and substring(A.ACPTNO, 2,5) = :ACPT_DEPT                                                '
            + '   and substring(A.ACPTNO, 7,4) = :ACPT_YR                                                  '
            + '   and convert(int, substring(A.ACPTNO, 11,5)) between :ACPT_FROM_SEQ and :ACPT_TO_SEQ      '
            + ' order by ACPT_NO1 , ACPT_NO2                                                               ';
         parameters.ParamByName('I_ASSET_CLS').Value := rg1_i;
         parameters.ParamByName('I_BUY_REQ_CLS').Value := rg2_i;
         parameters.ParamByName('I_DEPT_CD').Value := combx_Dept.Text;
         parameters.ParamByName('ACPT_CLS').Value := ST1.Caption;
         parameters.ParamByName('ACPT_DEPT').Value := ConCatDept(S_DEPT_CD.Text);
         parameters.ParamByName('ACPT_YR').Value := SE1.Text;
         parameters.ParamByName('ACPT_FROM_SEQ').Value := StrToIntDef(EdSeq1.Text, 0);
         parameters.ParamByName('ACPT_TO_SEQ').Value := StrToIntDef(EdSeq2.Text, 0);
         Active := True;

         if RecordCount > 0 then
            //bbtChoice.Visible := True // 선택 버튼
         else
            begin
               ShowMessage('선택하신 조건에 맞는 자료가 존재하지 않습니다');
               exit;
            end;
      end;                                        // with cdset1 end
end;

procedure TGE3102S0.EP1_Query;
begin
   // 접수대상
   with CDSet1 do
      begin
         Active := False;
         SQL.Clear;
         //ge0_d_01.sql  GEB_SEL_GEBRCMST_04:   --CDSET1
         SQL.Text := ' SELECT DISTINCT                                                                             '
            + '         A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,     '
            + '         A.BUY_CLS            BUY_CLS,                                                       '
            + '         A.DEPT_CD            DEPT_CD,                                                       '
            + '         A.YR                 YR,                                                            '
            + '         A.SEQ                SEQ,                                                           '
            + '         A.DTE                DTE,                                                           '
            + '         isnull(A.TOT_MONY,0)    TOT_MONY,                                                   '
            + '         A.ACPTNO             ACPTNO,                                                        '
            + '         substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
            + '         A.ACPT_DTE           ACPT_DTE,                                                      '
            + '         A.CNSLT_END_CLS      CNSLT_END_CLS,                                                 '
            + '         B.ASSET_CLS          ASSET_CLS,                                                     '
            + '         B.CNSLT_NO           CNSLT_NO,                                                      '
            + '         C.DEPT_NM            DEPT_NM,                                                       '
            + '         convert(varchar,'''') StateFlag1,                                                   '
            + '         convert(varchar,'''') StateFlag,                                                    '
            + '         substring(A.BUY_NO,1,1)||''-''||substring(A.BUY_NO,2,5)||''-''||substring(A.BUY_NO,7,4)||''-''||substring(A.BUY_NO,11,5) DEPT_BUY_NO '
            + '  FROM   GEBRCMST A, GEBRDEST B, CCDEPART C                                                  '
            + '  WHERE  A.BUY_CLS     = B.BUY_CLS                                                           '
            + '  AND    A.DEPT_CD     = B.DEPT_CD                                                           '
            + '  AND    A.YR          = B.YR                                                                '
            + '  AND    A.SEQ         = B.SEQ                                                               '
            + '  AND    A.DEPT_CD     = C.DEPT_CD                                                           '
            + '  AND    A.ACPTNO     IS NULL                                                                '
            + '  AND    A.ACPT_DTE   IS NULL                                                                '
            + '  AND    A.BUD_AGRE_YN = ''Y''                                                               '
            + '  AND    A.DEPT_CD     = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                              '
            + '  AND    A.DTE BETWEEN :DTE_F  AND :DTE_T                                                    '
            + '  AND    B.ASSET_CLS   LIKE :I_ASSET_CLS                                                     ';
         Parameters.ParamByName('I_DEPT_CD').Value := combx_Dept.Text;
         Parameters.ParamByName('DTE_F').Value := DateToStr(DTP1.Date);
         Parameters.ParamByName('DTE_T').Value := DateToStr(DTP2.Date);
         Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;

         Active := True;
      end;                                        // with end
end;

procedure TGE3102S0.EP2_Query;
begin
   // 접수완료
   with CDSet2 do
      begin
         Active := False;
         SQL.Clear;
         //ge0_d_01.sql GEB_SEL_GEBRCMST_05:  --CDSET2
         SQL.Text := ' SELECT DISTINCT                                                                             '
            + '        A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,      '
            + '        A.BUY_CLS            BUY_CLS,                                                        '
            + '        A.DEPT_CD            DEPT_CD,                                                        '
            + '        A.YR                 YR,                                                             '
            + '        A.SEQ                SEQ,                                                            '
            + '        A.DTE                DTE,                                                            '
            + '        isnull(A.TOT_MONY,0)    TOT_MONY,                                                    '
            + '        A.ACPTNO             ACPTNO,                                                         '
            + '        substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO,  '
            + '        A.ACPT_DTE           ACPT_DTE,                                                       '
            + '        A.CNSLT_END_CLS      CNSLT_END_CLS,                                                  '
            + '        B.ASSET_CLS          ASSET_CLS,                                                      '
            + '        C.DEPT_NM            DEPT_NM,                                                        '
            + '        convert(varchar,'''') StateFlag1,                                                    '
            + '        convert(varchar,'''') StateFlag,                                                     '
            + '        substring(A.BUY_NO,1,1)||''-''||substring(A.BUY_NO,2,5)||''-''||substring(A.BUY_NO,7,4)||''-''||substring(A.BUY_NO,11,5) DEPT_BUY_NO '
            + '   FROM GEBRCMST A, GEBRDEST B, CCDEPART C                                                   '
            + '  WHERE                                                                                      '
            + '        A.BUY_CLS   = B.BUY_CLS                                                              '
            + '    AND A.DEPT_CD   = B.DEPT_CD                                                              '
            + '    AND A.YR        = B.YR                                                                   '
            + '    AND A.SEQ       = B.SEQ                                                                  '
            + '    AND A.DEPT_CD   = C.DEPT_CD                                                              '
            + '    AND A.ACPTNO   IS NOT NULL                                                               '
            + '    AND A.ACPT_DTE IS NOT NULL                                                               '
            + '    AND A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ) , A.DEPT_CD)                                '
            + '    AND A.DTE BETWEEN :DTE_F  AND :DTE_T                                                     '
            + '    AND B.ASSET_CLS   LIKE :I_ASSET_CLS                                                      ';

         Parameters.ParamByName('I_DEPT_CD').Value := combx_Dept.Text;
         Parameters.ParamByName('DTE_F').Value := FormatDateTime('YYYY-MM-DD', DTP1.Date);
         Parameters.ParamByName('DTE_T').Value := FormatDateTime('YYYY-MM-DD', DTP2.Date);
         Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;

         Active := True;
      end;                                        // with end
end;

procedure TGE3102S0.EP3_Query;
begin
   // 접수 무효
{   with CDSet3 do
   begin
     Active := False;
     // ge0_d_01.sql GEB_SEL_GEBRCMST_06:--CDSET3
     SQL.Clear;
     SQL.Text := ' SELECT DISTINCT                                                                          '
               + '        A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,   '
               + '        A.BUY_CLS            BUY_CLS,                                                     '
               + '        A.DEPT_CD            DEPT_CD,                                                     '
               + '        A.YR                 YR,                                                          '
               + '        A.SEQ                SEQ,                                                         '
               + '        A.DTE                DTE,                                                         '
               + '        isnull(A.TOT_MONY,0)    TOT_MONY,                                                 '
               + '        A.ACPTNO             ACPTNO,                                                      '
               + '        substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO,  '
               + '        A.ACPT_DTE           ACPT_DTE,                                                    '
               + '        A.CNSLT_END_CLS      CNSLT_END_CLS,                                               '
               + '        B.ASSET_CLS          ASSET_CLS,                                                   '
               + '        C.DEPT_NM            DEPT_NM,                                                     '
               + '        convert(varchar,'''') StateFlag1,                                                 '
               + '        convert(varchar,'''') StateFlag,                                                  '
               + '        substring(A.BUY_NO,1,1)||''-''||substring(A.BUY_NO,2,5)||''-''||substring(A.BUY_NO,7,4)||''-''||substring(A.BUY_NO,11,5) DEPT_BUY_NO '
               + '   FROM GEBRCMST A, GEBRDEST B, CCDEPART C                                                '
               + '  WHERE                                                                                   '
               + '        A.DEPT_CD   = C.DEPT_CD                                                           '
               + '    AND A.BUY_CLS   = B.BUY_CLS                                                           '
               + '    AND A.DEPT_CD   = B.DEPT_CD                                                           '
               + '    AND A.YR        = B.YR                                                                '
               + '    AND A.SEQ       = B.SEQ                                                               '
               + '    AND A.BUD_AGRE_YN = ''Y''                                                             '
               + '    AND A.BUY_CLS   = :I_BUY_CLS                                                          '
               + '    AND A.DEPT_CD   = :I_DEPT_CD                                                          '
               + '    AND A.YR        = :I_YR                                                               '
               + '    AND A.SEQ       = :I_SEQ                                                              '
               + '    AND B.ASSET_CLS   LIKE :I_ASSET_CLS                                                   ';

     Parameters.ParamByName('I_BUY_CLS').Value   := stxType2.Caption;
     Parameters.ParamByName('I_DEPT_CD').Value   := ed_Dept.Text;
     Parameters.ParamByName('I_YR').Value        := sedYear2.Text;
     Parameters.ParamByName('I_SEQ').Value       := edtNum2.Value;
     Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;

     Active := True;
   end; // with end
   }
end;

procedure TGE3102S0.EP4_Query;
begin
   // 전체
{   with CDSet4 do
   begin
     Active := False;
     //ge0_d_01.sql GEB_SEL_GEBRCMST_07: --CDSET4
     SQL.Clear;
     SQL.Text := ' SELECT DISTINCT                                                                          '
               + '        A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,   '
               + '        A.BUY_CLS            BUY_CLS,                                                     '
               + '        A.DEPT_CD            DEPT_CD,                                                     '
               + '        A.YR                 YR,                                                          '
               + '        A.SEQ                SEQ,                                                         '
               + '        A.DTE                DTE,                                                         '
               + '        isnull(A.TOT_MONY,0)    TOT_MONY,                                                 '
               + '        A.ACPTNO             ACPTNO,                                                      '
               + '        substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
               + '        A.ACPT_DTE           ACPT_DTE,                                                    '
               + '        A.CNSLT_END_CLS      CNSLT_END_CLS,                                               '
               + '        B.ASSET_CLS          ASSET_CLS,                                                   '
               + '        C.DEPT_NM            DEPT_NM,                                                     '
               + '        convert(varchar,'''') StateFlag1,                                                 '
               + '        convert(varchar,'''') StateFlag,                                                  '
               + '        substring(A.BUY_NO,1,1)||''-''||substring(A.BUY_NO,2,5)||''-''||substring(A.BUY_NO,7,4)||''-''||substring(A.BUY_NO,11,5) DEPT_BUY_NO '
               + '   FROM GEBRCMST A, GEBRDEST B, CCDEPART C                                                '
               + '  WHERE                                                                                   '
               + '        A.BUY_CLS   = B.BUY_CLS                                                           '
               + '    AND A.DEPT_CD   = B.DEPT_CD                                                           '
               + '    AND A.YR        = B.YR                                                                '
               + '    AND A.SEQ       = B.SEQ                                                               '
               + '    AND A.DEPT_CD   = C.DEPT_CD                                                           '
               + '    AND A.BUD_AGRE_YN = ''Y''                                                             '
               + '    AND A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD) , A.DEPT_CD)                              '
               + '    AND A.DTE BETWEEN :DTE_F  AND :DTE_T                                                  '
               + '    AND B.ASSET_CLS   LIKE :I_ASSET_CLS                                                   ';
     Parameters.ParamByName('I_DEPT_CD').Value   := combx_Dept.Text;
     Parameters.ParamByName('DTE_F').Value       := DateToStr(DTP1.Date);
     Parameters.ParamByName('DTE_T').Value       := DateToStr(DTP2.Date);
     Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;

     Active := True;
   end; // with end
   }
end;

procedure TGE3102S0.bbtEnterClick(Sender: TObject);
var
   i, rv: integer;
   ACPT_CLS: string;
   ACPT_DEPT_BAR: string;
   ACPT_DEPT: string;
   ACPT_YR: string;
   ACPTNO: string;
   ACPT_DTE: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag: string;
   DataSet: TDataSet;
   oldpos: TBookMark;
begin
   // 접수번호등록은 접수대상 시만 사용하므로 cdset1 임(cdset3는 구매번호 임).
   {
      if CDSet1.Active then DataSet := CDSet1
      else if CDSet3.Active then DataSet := CDSet3
           else if CDSet4.Active then DataSet := CDSet4;

      with DataSet do
      begin
         oldpos := GetBookMark;

         First;
         for i := 0 to RecordCount-1 do
           begin
              if (FieldByName('StateFlag').AsString = 'Y') and
                 (FieldByName('StateFlag1').AsString = 'Y') then
                 begin
                   ShowMessage(BUY_CLS + DEPT_CD + YR + SEQ
                               + ' 선택과 종료를 동시에 선택할수 없습니다');
                   exit;
                 end
              else
              if FieldByName('StateFlag').AsString = 'Y' then
                 begin
                    ACPT_CLS  := 'L';
                    ACPT_DEPT := S_DEPT_CD;         //구매과
                    ACPT_DEPT_BAR := ConCatDept(S_DEPT_CD);
                    ACPT_YR   := COPY(DateToStr(DTP3.Date),1,4);

                    ACPTNO    := '';
                    ACPT_DTE  := FieldByName('ACPT_DTE').AsString;
                    BUY_CLS   := FieldByName('BUY_CLS').AsString;
                    DEPT_CD   := FieldByName('DEPT_CD').AsString;
                    YR        := FieldByName('YR').AsString;
                    SEQ       := FieldByName('SEQ').AsString;
                    StateFlag := FieldByName('StateFlag').AsString;

                    //구매요구 공통을 구매과에서 접수 처리한다
                    rv := ge0_t_01_022(ACPT_CLS,ACPT_DEPT_BAR,ACPT_DEPT,ACPT_YR,
                                       ACPTNO,ACPT_DTE,BUY_CLS,DEPT_CD,YR,SEQ,
                                       StateFlag);

                    if rv <= 0 then
                       showmessage('접수등록 작업에 오류가 발생했습니다.')
                    else begin
                         Edit;
                         FieldByName('ACPTNO').AsString
                             := ACPT_CLS + ConCatDept(ACPT_DEPT) + ACPT_YR + IntToStr(rv);
                         FieldByName('StateFlag').AsString
                             := '';
                         Post;
                    end;
                 end;
              Next;
           end; // for end

           GoToBookMark(oldpos);
           FreeBookMark(oldpos);
      end; // Dataset end
      }
end;

procedure TGE3102S0.bbtCancelClick(Sender: TObject);
var
   i, rv, Check_flg: integer;
   ACPTNO: string;
   ACPT_DTE: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag1: string;
   StateFlag: string;

   DataSet: TDataSet;
   oldpos: TBookMark;
begin
   // 접수번호등록은 접수완료 시만 사용하므로 cdset2 임.
   {
      if CDSet2.Active then DataSet := CDSet2
      else if CDSet3.Active then DataSet := CDSet3
           else if CDSet4.Active then DataSet := CDSet4;

      with DataSet do
      begin
         oldpos := GetBookMark;

         First;
         while not Eof do
         begin
           if (FieldByName('StateFlag').AsString = 'Y')  and
              (FieldByName('CNSLT_END_CLS').AsString = 'Y') then begin
               ShowMessage('이 자료는 품의 완료 상태입니다');
            end
           else
           if ((FieldByName('ACPTNO').AsString = '') and
               (FieldByName('ACPT_DTE').AsString = '')) and
               (FieldByName('StateFlag').AsString = 'Y')  then begin
                ShowMessage('접수번호 등록부터 하세요!!');
            end
           else begin
                 // 접수취소 작업 시 선택 후 접수취소 버튼을 누른다.
                 if FieldByName('StateFlag').AsString = 'Y' then begin // 접수 취소 처리
                       ACPTNO     := '';
                       ACPT_DTE   := '';
                    end;

                 BUY_CLS    := FieldByName('BUY_CLS').AsString;
                 DEPT_CD    := FieldByName('DEPT_CD').AsString;
                 YR         := FieldByName('YR').AsString;
                 SEQ        := FieldByName('SEQ').AsString;
                 StateFlag  := FieldByName('StateFlag').AsString;
                 StateFlag1 := FieldByName('StateFlag1').AsString;

                 if  FieldByName('StateFlag').AsString = 'Y' then begin
                       //구매요구 공통을 구매과에서 접수 처리한  내용을 무효 처리한다.
                        rv := ge0_t_01_023(ACPTNO,ACPT_DTE,BUY_CLS,DEPT_CD,
                                           YR,SEQ,StateFlag,StateFlag1);

                        if rv <= 0 then
                           showmessage('작업에 오류가 발생했습니다.')
                        else
                           begin
                             Edit;
                             FieldByName('ACPTNO').AsString   := ACPTNO;
                             FieldByName('ACPT_DTE').AsString := ACPT_DTE;
                             Post;
                           end;
                     end;
              end;
           Next;
         end;
         GoToBookMark(oldpos);
         FreeBookMark(oldpos);
      end; // DataSet end
      }
end;

procedure TGE3102S0.dbgd1TitleClick(Column: TColumn);
begin
   {   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
      if DS1.DataSet = CDSet1 then
         CDSet1.IndexFieldNames := Column.FieldName
      else
      if DS1.DataSet = CDSet2 then
         CDSet2.IndexFieldNames := Column.FieldName
      else
      if DS1.DataSet = CDSet3 then
         CDSet3.IndexFieldNames := Column.FieldName
      else
         CDSet4.IndexFieldNames := Column.FieldName;
   }
end;

procedure TGE3102S0.Cnslt_yn(DataSet: TDataSet);
begin
   with DataSet do
      begin
         if FieldByName('CNSLT_END_CLS').AsString = 'Y' then
            begin
               FieldByName('CalCnslt_Yn').AsString := '품의완료'
            end
         else
            begin
               FieldByName('CalCnslt_Yn').AsString := '미 품의';
            end;
      end;                                        // with end
end;

procedure TGE3102S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      SendMessage(dbgd1.Handle, WM_KEYDOWN, VK_DOWN, 0);
end;

procedure TGE3102S0.dbgd1EditButtonClick(Sender: TObject);
begin
   {
     if CDSet1.Active then Choice_Click(CDSet1)
     else
       if CDSet2.Active then Choice_Click(CDSet2)
       else
         if CDSet3.Active then Choice_Click(CDSet3)
         else
           if CDSet4.Active then Choice_Click(CDSet4);
           }
end;

procedure TGE3102S0.Choice_Click(DataSet: TDataSet);
begin
   with DataSet do
      begin
         if (FieldByName('StateFlag').Value = 'Y') or
            (FieldByName('StateFlag').Value = 'y') then
            begin
               Edit;
               FieldByName('StateFlag').Value := '';
               FieldByName('ACPT_DTE').AsString := '';
               Post;
            end
         else
            if Trim(FieldByName('StateFlag').Value) = '' then
            begin
               Edit;
               FieldByName('StateFlag').Value := 'Y';
               FieldByName('ACPT_DTE').Asstring := DateToStr(DTP3.Date);
               Post;
            end;
      end;                                        // with end
end;

procedure TGE3102S0.spb1Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   GE8206S0.ShowModal;
   combx_Dept.Text := sDeptCd;
   //  ed_Dept.Text           := GE8206S0.sDeptCd;
   stx_DeptNm.Caption := sDeptNm;

   //  GE8206S0.Free;

end;

procedure TGE3102S0.rg0Click(Sender: TObject);
begin
   case rg0.ItemIndex of
      0:
         begin
            gbx1.Visible := True;
            gbx2.Visible := False;
            DTP1.SetFocus;
         end;
      1:
         begin
            gbx1.Visible := False;
            gbx2.Visible := True;
            S_DEPT_CD.Text := 'EZ';
            edSeq1.SetFocus;
         end;
   end;
end;

procedure TGE3102S0.combx_DeptChange(Sender: TObject);
begin
   {   if combx_Dept.Text = gsPU then
         begin
            ShowMessage('부서코드 구매과로 잘못 입력하셨습니다, 확인 후 다시 하세요!!');
            combx_Dept.SetFocus;
         end
      else  2001-12-14 구매과도 구매요구할수 있음.}
   //   stx_DeptNm.Text := combx_Dept.Text;
end;

procedure TGE3102S0.CDSet11ACPT_DTEChange(Sender: TField);
begin
   with CDSet1 do
      begin
         if FieldByName('ACPT_DTE').AsString <> '' then
            begin
               if FieldByName('DTE').AsString
                  > FieldByName('ACPT_DTE').AsString then
                  begin
                     ShowMessage('접수일자는 요구일자 이후로 입력해야 합니다');
                     Edit;
                     FieldByName('ACPT_DTE').AsString := DateToStr(DTP3.Date);
                  end;
            end;
      end;                                        // with end
end;

procedure TGE3102S0.CDSet21ACPT_DTEChange(Sender: TField);
begin
   with CDSet2 do
      begin
         if FieldByName('ACPT_DTE').AsString <> '' then
            begin
               if FieldByName('DTE').AsString
                  > FieldByName('ACPT_DTE').AsString then
                  begin
                     ShowMessage('접수일자는 요구일자 이후로 입력해야 합니다');
                     Edit;
                     FieldByName('ACPT_DTE').AsString := DateToStr(DTP3.Date);
                  end;
            end;
      end;
end;

procedure TGE3102S0.CDSet31ACPT_DTEChange(Sender: TField);
begin
   {   with CDSet3 do
      begin
         if FieldByName('ACPT_DTE').AsString <> '' then
            begin
               if FieldByName('DTE').AsString
                  > FieldByName('ACPT_DTE').AsString then
                  begin
                     ShowMessage('접수일자는 요구일자 이후로 입력해야 합니다');
                     Edit;
                     FieldByName('ACPT_DTE').AsString := DateToStr(DTP3.Date);
                  end;
            end;
      end;
      }
end;

procedure TGE3102S0.CDSet41ACPT_DTEChange(Sender: TField);
begin
   {   with CDSet4 do
      begin
         if FieldByName('ACPT_DTE').AsString <> '' then
         begin
            if FieldByName('DTE').AsString
               > FieldByName('ACPT_DTE').AsString then
               begin
                  ShowMessage('접수일자는 요구일자 이후로 입력해야 합니다');
                  Edit;
                  FieldByName('ACPT_DTE').AsString := DateToStr(DTP3.Date);
               end;
         end;
      end;
      }
end;

procedure TGE3102S0.N3Click(Sender: TObject);
begin                                             // 접수번호 조회
   if GE4411S0 = nil then
      Application.CreateForm(TGE4411S0, GE4411S0)
   else
      BringWindowToTop(GE4411S0.Handle);

end;

procedure TGE3102S0.bbt3106Click(Sender: TObject);
begin                                             // 품의대상선택/ 품의등록
   if (GE3103S0 = nil) then
      Application.CreateForm(TGE3103S0, GE3103S0)
   else
      BringWindowToTop(GE3103S0.Handle);
end;

procedure TGE3102S0.N1Click(Sender: TObject);
begin                                             // 구매요구 접수대장 출력

   if (GE3507S0 = nil) then
      Application.CreateForm(TGE3507S0, GE3507S0)
   else
      BringWindowToTop(GE3507S0.Handle);

end;

procedure TGE3102S0.bbtInitClick(Sender: TObject);
var
   rv: Integer;
   DataSet: TDataSet;
   oldpos: TBookMark;

   CNSLT_END_CLS: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   StateFlag1: string;
begin
   {
      if CDSet2.Active then DataSet := CDSet2
      else if CDSet3.Active then DataSet := CDSet3
           else if CDSet4.Active then DataSet := CDSet4;

      with DataSet do
      begin
         oldpos := GetBookMark;

         First;
         while not Eof do
         begin
            if (FieldByName('StateFlag1').AsString = 'Y') and
               (FieldByName('CNSLT_END_CLS').AsString = 'Y') then
               begin
                 ShowMessage('이 자료는 품의 완료 상태입니다');
               end
            else
            if ((FieldByName('ACPTNO').AsString = '') and
                (FieldByName('ACPT_DTE').AsString = '')) and
                (FieldByName('StateFlag1').AsString = 'Y')  then
                 begin
                    ShowMessage('접수가 안된 자료 입니다!!');
                 end
            else
              begin
                 if FieldByName('StateFlag1').AsString = 'Y' then
                    begin // 품의완료 처리
                       CNSLT_END_CLS := 'Y';
                       BUY_CLS       := FieldByName('BUY_CLS').AsString;
                       DEPT_CD       := FieldByName('DEPT_CD').AsString;
                       YR            := FieldByName('YR').AsString;
                       SEQ           := FieldByName('SEQ').AsString;
                       StateFlag1    := FieldByName('StateFlag1').AsString;

                       //구매요구 공통 내용을 품의완료 set한다.
                        rv := ge0_t_01_021(CNSLT_END_CLS,
                                           BUY_CLS,
                                           DEPT_CD,
                                           YR,
                                           SEQ,
                                           StateFlag1
                                           );

                        if rv <= 0 then
                           showmessage('작업에 오류가 발생했습니다.')
                        else
                           begin
                             Edit;
                             FieldByName('CNSLT_END_CLS').AsString := 'Y';
                             Post;
                           end;
                     end;
              end;
           Next;
         end;
         GoToBookMark(oldpos);
         FreeBookMark(oldpos);
      end; // DataSet end
      }
end;

procedure TGE3102S0.spbDept1Click(Sender: TObject);
begin                                             // 부서코드 조회
   with CDS_Dept do
      begin
         CDS_Dept.Active := False;
         Parameters.ParamByName('DEPTCD').Value := combx_Dept.Text;
         CDS_Dept.Active := True;

         if RecordCount <> 0 then
            begin
               stx_DeptNm.Caption := FieldByName('DEPT_NM').AsString;
            end
         else
            begin
               ShowMessage('입력 하신 부서코드에 자료가 존재하지 않습니다!!');
               combx_Dept.SetFocus;
            end;
      end;                                        // CDS_Dept end

end;

procedure TGE3102S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbDept1Click(Sender);
end;

procedure TGE3102S0.S_DEPT_CDExit(Sender: TObject);
begin
   //2001-03-28이창남 추가
 //  combx_Dept.Text := ed_Dept.Text;
end;

procedure TGE3102S0.spb_DetailClick(Sender: TObject);
begin
   //2002-01-18 추가
   dbgd_Detail.Visible := True;
   //   spb_Detail_Exit.Visible := True;

end;

procedure TGE3102S0.spb_Detail_ExitClick(Sender: TObject);
begin
   //2002-01-18 추가
   dbgd_Detail.Visible := False;
   //   spb_Detail_Exit.Visible := False;
end;

procedure TGE3102S0.DS1DataChange(Sender: TObject; Field: TField);
var
   DataSet: TDataSet;
begin
   if spb_Detail.Visible then
      begin
         case rg0.ItemIndex of
            0: DataSet := CDSet1;                 // 접수기간 별
            1: DataSet := CDSet2;                 // 접수번호 별
         end;

         CDSet_Detail.Active := False;
         //ge0_d_01.sql geb_sel_GEBRDEST_01:
         CDSet_Detail.SQL.Clear;
         CDSet_Detail.SQL.Text :=
            ' select                                                       '
            + '        A.BUY_CLS               BUY_CLS,                      '
            + '        A.DEPT_CD               DEPT_CD,                      '
            + '        A.YR                    YR,                           '
            + '        A.SEQ                   SEQ,                          '
            + '        A.LINE_NO               LINE_NO,                      '
            + '        A.ASSET_CLS             ASSET_CLS,                    '
            + '        A.MTR_CD                MTR_CD,                       '
            + '        A.MTR_SUBCD             MTR_SUBCD,                    '
            + '        A.CASE_UNT              CASE_UNT,                     '
            + '        isnull(A.CONV_QTY, 0)   CONV_QTY,                     '
            + '        A.REQ_DTE               REQ_DTE,                      '
            + '        A.CURR_STCK_QTY         CURR_STCK_QTY,                '
            + '        isnull(A.REQ_QTY, 0)    REQ_QTY,                      '
            + '        isnull(A.AUTH_QTY, 0)   AUTH_QTY,                     '
            + '        A.MAYB_PRC              MAYB_PRC,                     '
            + '        A.MONY                  MONY,                         '
            + '        isnull(A.CNSLT_SUM_QTY, 0) CNSLT_SUM_QTY,             '
            + '        isnull(A.CNSLT_END_CLS,''N'')  CNSLT_END_CLS,         '
            + '        substring(A.CNSLT_NO,1,1)||''-''||substring(A.CNSLT_NO,2,5)||''-''||substring(A.CNSLT_NO,7,4)||''-''||substring(A.CNSLT_NO,11,5) CNSLT_NO, '
            + '        A.BID_NO                BID_NO,                       '
            + '        A.SEQ_NO                SEQ_NO,                       '
            + '        A.BID_CLS               BID_CLS,                      '
            + '        A.FXASSET_MGTNO         FXASSET_MGTNO,                '
            + '        A.MGT_CLS               CNSLT_GRP,                    '
            + '        B.ACCT_CD               ACCT_CD,                      '
            + '        B.MTR_NM_KOR            MTR_NM_KOR,                   '
            + '        B.SZ                    SZ,                           '
            + '        B.UNT                   UNT,                           '
            + '        ISNULL(B.INS_CLS, ''N'')               INS_CLS,                           '
            + '        substring(C.ACPTNO,11,5)||''-''||convert(char, A.LINE_NO)      BAL_NO                           '
            + ' from GEBRDEST A, GEMTCDIT B, GEBRCMST C                                  '
            + ' where A.ASSET_CLS  = B.ASSET_CLS                             '
            + '   and A.MTR_CD     = B.MTR_CD                                '
            + '   and A.MTR_SUBCD  = B.MTR_SUBCD                             '
            + '   and C.BUY_CLS   = A.BUY_CLS                               '
            + '   and C.DEPT_CD   = A.DEPT_CD                                   '
            + '   and C.YR        = A.YR                                     '
            + '   and C.SEQ       = A.SEQ                                    '
            + '   and B.BUY_REQ_YN = ''Y''                                   '
            + '   and A.BUY_CLS    = :I_BUY_CLS                              '
            + '   and A.DEPT_CD    = :I_DEPT_CD                              '
            + '   and A.YR         = :I_YR                                   '
            + '   and A.SEQ        = :I_SEQ                                  '
            + ' Order By B.ACCT_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD       ';
         CDSet_Detail.parameters.ParamByName('I_BUY_CLS').Value := DataSet.FieldByName('BUY_CLS').AsString;
         CDSet_Detail.parameters.ParamByName('I_DEPT_CD').Value := DataSet.FieldByName('DEPT_CD').AsString;
         CDSet_Detail.parameters.ParamByName('I_YR').Value := DataSet.FieldByName('YR').AsString;
         CDSet_Detail.parameters.ParamByName('I_SEQ').Value := DataSet.FieldByName('SEQ').AsInteger;

         CDSet_Detail.Active := True;

      end;
end;

procedure TGE3102S0.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 비고의 품의 여부
   Cnslt_yn(CDSet1);
end;

procedure TGE3102S0.CDSet4CalcFields(DataSet: TDataSet);
begin
   // 비고의 품의 여부
   //   Cnslt_yn(CDSet4);
end;

procedure TGE3102S0.CDSet3CalcFields(DataSet: TDataSet);
begin
   // 비고의 품의 여부
   //   Cnslt_yn(CDSet3);
end;

procedure TGE3102S0.CDSet2CalcFields(DataSet: TDataSet);
begin
   // 비고의 품의 여부
   Cnslt_yn(CDSet2);
end;

procedure TGE3102S0.FormActivate(Sender: TObject);
begin
   combx_Dept.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;
end;

procedure TGE3102S0.rg1Click(Sender: TObject);
begin
   // 자산구분 index
   case rg1.ItemIndex of
      0: rg1_i := '1';
      1: rg1_i := '2';
      2: rg1_i := '3';
      3: rg1_i := '4';
   end;
end;

procedure TGE3102S0.rg2Click(Sender: TObject);
begin
   case rg2.ItemIndex of
      0:
         begin                                    // 일반 0, 선납 3
            rg2_i := '1';
            if (combx_Dept.Text = '') or (combx_Dept.Text = 'CS') then
               chk_F.Visible := True
            else
               chk_F.Visible := False;
         end;
      1:
         begin
            rg2_i := '2';
            chk_F.State := cbUnchecked;
            chk_F.Visible := False;
         end;
   end;
end;

procedure TGE3102S0.combx_DeptClick(Sender: TObject);
begin
   spbDept1Click(Sender);
end;

procedure TGE3102S0.FormDestroy(Sender: TObject);
begin
   GE3102S0 := nil;
end;

end.

