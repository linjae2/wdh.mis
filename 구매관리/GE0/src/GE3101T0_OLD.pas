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
unit GE3101T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin, NumEdit, Menus, ADODB;

type
  TGE3101S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbtExit: TBitBtn;
    bbtEnter: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label5: TLabel;
    rg1: TRadioGroup;
    bbtFind: TBitBtn;
    DS1: TDataSource;
    bbtCancel: TBitBtn;
    DTP3: TDateTimePicker;
    bbtInit: TBitBtn;
    gbx1: TGroupBox;
    Label8: TLabel;
    Label10: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    gbx2: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    stxType2: TStaticText;
    sedYear2: TSpinEdit;
    edtNum2: TNumEdit;
    ed_Dept: TEdit;
    Label7: TLabel;
    rg0: TRadioGroup;
    spb1: TSpeedButton;
    stx_DeptNm: TStaticText;
    PopupMenu1: TPopupMenu;
    N3: TMenuItem;
    bbt3106: TBitBtn;
    N1: TMenuItem;
    spbDept1: TSpeedButton;
    DS_Dept: TDataSource;
    DBNavigator1: TDBNavigator;
    dbgd1: TDBGrid;
    spb_Detail: TSpeedButton;
    spb_Detail_Exit: TSpeedButton;
    dbgd_Detail: TDBGrid;
    DS2: TDataSource;
    rg2: TRadioGroup;
    combx_Dept: TComboBox;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet3: TADOQuery;
    CDSet4: TADOQuery;
    CDSet_Accept_no: TADOQuery;
    CDS_Dept: TADOQuery;
    CDSet_Detail: TADOQuery;
    CDSet1BUY_NO: TStringField;
    CDSet1BUY_CLS: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet1DTE: TStringField;
    CDSet1TOT_MONY: TBCDField;
    CDSet1ACPTNO: TStringField;
    CDSet1ACPT_NO: TStringField;
    CDSet1ACPT_DTE: TStringField;
    CDSet1CNSLT_END_CLS: TStringField;
    CDSet1ASSET_CLS: TStringField;
    CDSet1CNSLT_NO: TStringField;
    CDSet1DEPT_NM: TStringField;
    CDSet1StateFlag1: TStringField;
    CDSet1StateFlag: TStringField;
    CDSet1DEPT_BUY_NO: TStringField;
    CDSet1Cal_Asset: TStringField;
    CDSet1CalCnslt_Yn: TStringField;
    CDSet2BUY_NO: TStringField;
    CDSet2BUY_CLS: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2YR: TStringField;
    CDSet2SEQ: TIntegerField;
    CDSet2DTE: TStringField;
    CDSet2TOT_MONY: TBCDField;
    CDSet2ACPTNO: TStringField;
    CDSet2ACPT_NO: TStringField;
    CDSet2ACPT_DTE: TStringField;
    CDSet2CNSLT_END_CLS: TStringField;
    CDSet2ASSET_CLS: TStringField;
    CDSet2DEPT_NM: TStringField;
    CDSet2StateFlag1: TStringField;
    CDSet2StateFlag: TStringField;
    CDSet2DEPT_BUY_NO: TStringField;
    CDSet2Cal_Asset: TStringField;
    CDSet2CalCnslt_Yn: TStringField;
    CDSet3BUY_NO: TStringField;
    CDSet3BUY_CLS: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3YR: TStringField;
    CDSet3SEQ: TIntegerField;
    CDSet3DTE: TStringField;
    CDSet3TOT_MONY: TBCDField;
    CDSet3ACPTNO: TStringField;
    CDSet3ACPT_NO: TStringField;
    CDSet3ACPT_DTE: TStringField;
    CDSet3CNSLT_END_CLS: TStringField;
    CDSet3ASSET_CLS: TStringField;
    CDSet3DEPT_NM: TStringField;
    CDSet3StateFlag1: TStringField;
    CDSet3StateFlag: TStringField;
    CDSet3DEPT_BUY_NO: TStringField;
    CDSet3Cal_Asset: TStringField;
    CDSet3CalCnslt_Yn: TStringField;
    CDSet4BUY_NO: TStringField;
    CDSet4BUY_CLS: TStringField;
    CDSet4DEPT_CD: TStringField;
    CDSet4YR: TStringField;
    CDSet4SEQ: TIntegerField;
    CDSet4DTE: TStringField;
    CDSet4TOT_MONY: TBCDField;
    CDSet4ACPTNO: TStringField;
    CDSet4ACPT_NO: TStringField;
    CDSet4ACPT_DTE: TStringField;
    CDSet4CNSLT_END_CLS: TStringField;
    CDSet4ASSET_CLS: TStringField;
    CDSet4DEPT_NM: TStringField;
    CDSet4StateFlag1: TStringField;
    CDSet4StateFlag: TStringField;
    CDSet4DEPT_BUY_NO: TStringField;
    CDSet4Cal_Asset: TStringField;
    CDSet4CalCnslt_Yn: TStringField;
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
    CDS_DeptDEPT_CD: TStringField;
    CDS_DeptDEPT_NM: TStringField;
    CDSet1BUD_AGRE_YN: TStringField;
    CDSet4BUD_AGRE_YN: TStringField;
    CDSet2BUD_AGRE_YN: TStringField;
    CDSet3BUD_AGRE_YN: TStringField;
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
    procedure ed_DeptExit(Sender: TObject);
    procedure spb_DetailClick(Sender: TObject);
    procedure spb_Detail_ExitClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet4CalcFields(DataSet: TDataSet);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure combx_DeptExit(Sender: TObject);
  private
    procedure EP1_Query;
    procedure EP2_Query;
    procedure EP3_Query;
    procedure EP4_Query;
    procedure Cnslt_yn(DataSet: TDataSet);
    procedure Choice_Click(DataSet: TDataSet);
    { Private declarations }
  public
    S_DEPT_CD, sASSET_CLS: String;
    { Public declarations }
  end;

var
  GE3101S0: TGE3101S0;

implementation

uses ge0_t_01_c, GE8206T0, Gefunc, GEgValue, GEWait, DBT0, DBT2, GE3507T0,
  GE4411T0, GE3103T0;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE3101S0.bbtExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE3101S0.FormCreate(Sender: TObject);
begin
  DTP1.Date         := Date;       // 시작
  DTP2.Date         := Date;       // 끝
  DTP3.Date         := Date;       // SYSTEM DATE

  sedYear2.Text     := FormatDateTime('YYYY', Date);

  S_DEPT_CD         := gsPU;       // 구매과
  bbtCancel.Visible := False;      // 접수 무효
  bbtEnter.Visible  := False;      // 접수 등록

  with DM2,CDS_Dept do
  begin
    if not(Active) then Open;

    First;
    while not EOF do
    begin
      combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);
      Next;
    end;
  end;

  // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
  with DM0 do begin
    with CDS154 do
      if not(Active) then begin
        Parameters.ParamByName('I_CODEGUBN').Value := '154';
        Open;
      end;
  end;
end;

procedure TGE3101S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM0.CDS154.Close;
  CDS_Dept.Active := False;

  Action := caFree;
  ge3101S0 := nil;
end;

procedure TGE3101S0.bbtFindClick(Sender: TObject);
begin
  CDSet1.Active := False; // 접수대상 별 조회
  CDSet2.Active := False; // 접수완료 별 조회
  CDSet3.Active := False; // 구매번호 별 조회
  CDSet4.Active := False; // 전체

  if rg2.ItemIndex = 0 then        sASSET_CLS := '1'   //재고
  else if rg2.ItemIndex = 1 then   sASSET_CLS := '2'   //고정
  else if rg2.ItemIndex = 2 then   sASSET_CLS := '3'   //부외
  else if rg2.ItemIndex = 3 then   sASSET_CLS := '4'   //직접
  else if rg2.ItemIndex = 4 then   sASSET_CLS := '%';  //전체

  dbgd1.Columns[9].Color := clWhite;

  //접수대상으로 조회조건 선택시에는 종료처리 선택못하게 변경함 어차피 품의완료처리 버튼도 안살아나니깐
  //2004-07-14
  dbgd1.Columns[9].ReadOnly  := (rg1.ItemIndex = 0) ;
  if (rg1.ItemIndex = 0) then
    dbgd1.Columns[9].Color := clBtnFace;


  ShowWait(1); // 작업 중 판넬을 보여준다(조회 중)
  Application.ProcessMessages;

  try
    if rg0.ItemIndex = 1 then
    begin
      // 구매요구번호로 조회한다.
      ed_Dept.Text    := combx_Dept.Text;
      EP3_Query;
      if CDSet3.RecordCount < 1 then
      begin
        showmessage('구매요구 번호에 맞는 자료가 없습니다');
        Exit;
      end;

      DS1.DataSet := CDSet3;

      bbtEnter.Visible  := True;       // 접수번호 등록
      bbtInit.Visible   := True;       // 접수취소
      bbtCancel.Visible := True;       // 접수번호 무효

      exit;
    end;    // case 2 end}

    if rg0.ItemIndex = 0 then
    begin
      case rg1.ItemIndex of
        0 : begin
              // 접수대상(접수일자와 접수번호가 null인 것)
              EP1_Query;
              DS1.DataSet := CDSet1;
              if CDSet1.RecordCount < 1 then
              begin
                showmessage('접수 대상 자료가 없습니다');
                Exit;
              end;

              bbtInit.Visible   := False;      // 접수취소
              bbtCancel.Visible := False;      // 접수번호 무효
              bbtEnter.Visible  := True;       // 접수번호 등록
            end;    // case 0 end
        1 : begin
              // 접수완료(접수일자와 접수번호가 not null인 것)
              EP2_Query;
              DS1.DataSet := CDSet2;
              if CDSet2.RecordCount < 1 then
              begin
                showmessage('접수 완료 자료가 없습니다');
                Exit;
              end;

              bbtInit.Visible   := True;       // 접수취소
              bbtCancel.Visible := True;       // 접수번호 무효
              bbtEnter.Visible  := False;      // 접수번호 등록
            end;    // case 1 end
        2 : begin
              // 전체
              EP4_Query;
              DS1.DataSet := CDSet4;
              if CDSet4.RecordCount < 1 then
              begin
                showmessage('접수 자료가 없습니다');
                Exit;
              end;

              bbtInit.Visible   := True;      // 접수취소
              bbtCancel.Visible := True;      // 접수번호 무효
              bbtEnter.Visible  := True;      // 접수번호 등록
            end;    // case 3 end
      end;
    end;

  finally // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
    HideWait;  // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
  end;
end;

procedure TGE3101S0.EP1_Query;
begin
{
//  GE3101T0.pas
  // 접수대상
  with CDSet1 do
  begin
    Active := False;
    SQL.Clear;
    //ge0_d_01.sql  GEB_SEL_GEBRCMST_04:   --CDSET1
    SQL.Text := ' SELECT DISTINCT                                                                            '
              + '        A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,     '
              + '        A.BUY_CLS            BUY_CLS,                                                       '
              + '        A.DEPT_CD            DEPT_CD,                                                       '
              + '        A.YR                 YR,                                                            '
              + '        A.SEQ                SEQ,                                                           '
              + '        A.DTE                DTE,                                                           '
              + '        isnull(A.TOT_MONY,0)    TOT_MONY,                                                   '
              + '        A.ACPTNO             ACPTNO,                                                        '
              + '        substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
              + '        A.ACPT_DTE           ACPT_DTE,                                                      '
              + '        A.CNSLT_END_CLS      CNSLT_END_CLS,                                                 '
              + '        B.ASSET_CLS          ASSET_CLS,                                                     '
              + '        B.CNSLT_NO           CNSLT_NO,                                                      '
              + '        C.DEPT_NM            DEPT_NM,                                                       '
              + '        convert(varchar,'''') StateFlag1,                                                   '
              + '        convert(varchar,'''') StateFlag,                                                    '
              + '        substring(A.BUY_NO,1,1)||''-''||substring(A.BUY_NO,2,5)||''-''||substring(A.BUY_NO,7,4)||''-''||substring(A.BUY_NO,11,5) DEPT_BUY_NO '
              + '  FROM  GEBRCMST A, GEBRDEST B, CCDEPART C                                                  '
              + '  WHERE A.BUY_CLS     = B.BUY_CLS                                                           '
              + '  AND   A.DEPT_CD     = B.DEPT_CD                                                           '
              + '  AND   A.YR          = B.YR                                                                '
              + '  AND   A.SEQ         = B.SEQ                                                               '
              + '  AND   A.DEPT_CD     = C.DEPT_CD                                                           '
              + '  AND   A.ACPTNO     IS NULL                                                                '
              + '  AND   A.ACPT_DTE   IS NULL                                                                '
              + '  AND   A.BUD_AGRE_YN = ''Y''                                                               '
              + '  AND   A.DEPT_CD     = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                              '
              + '  AND   A.DTE BETWEEN :DTE_F  AND :DTE_T                                                    '
              + '  AND   B.ASSET_CLS   LIKE :I_ASSET_CLS                                                     ';
    Parameters.ParamByName('I_DEPT_CD').Value   := combx_Dept.Text;
    Parameters.ParamByName('DTE_F').Value       := DateToStr(DTP1.Date);
    Parameters.ParamByName('DTE_T').Value       := DateToStr(DTP2.Date);
    Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;
//=======}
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
               + '      , BUD_AGRE_YN '
               + '  FROM   GEBRCMST A, GEBRDEST B, CCDEPART C                                                  '  
               + '  WHERE  A.BUY_CLS     = B.BUY_CLS                                                           '
               + '  AND    A.DEPT_CD     = B.DEPT_CD                                                           '
               + '  AND    A.YR          = B.YR                                                                '
               + '  AND    A.SEQ         = B.SEQ                                                               '
               + '  AND    A.DEPT_CD     = C.DEPT_CD                                                           '
               + '  AND    A.ACPTNO     IS NULL                                                                '
               + '  AND    A.ACPT_DTE   IS NULL                                                                '
               +  '  AND    A.BUD_AGRE_YN = ''Y''                                                               '
               + '  AND    A.DEPT_CD     = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                              '
               + '  AND    A.DTE BETWEEN :DTE_F  AND :DTE_T                                                    '
               + '  AND    B.ASSET_CLS   LIKE :I_ASSET_CLS                                                     ';
     Parameters.ParamByName('I_DEPT_CD').Value   := combx_Dept.Text;
     Parameters.ParamByName('DTE_F').Value       := DateToStr(DTP1.Date);
     Parameters.ParamByName('DTE_T').Value       := DateToStr(DTP2.Date);
     Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;
//>>>>>>> 1.4

    Active := True;
  end; // with end
end;

procedure TGE3101S0.EP2_Query;
begin
{//<<<<<<< GE3101T0.pas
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
    Parameters.ParamByName('I_DEPT_CD').Value   := combx_Dept.Text;
    Parameters.ParamByName('DTE_F').Value       := FormatDateTime('YYYY-MM-DD',DTP1.Date);
    Parameters.ParamByName('DTE_T').Value       := FormatDateTime('YYYY-MM-DD',DTP2.Date);
    Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;
=======}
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
               + '      , BUD_AGRE_YN '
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

     Parameters.ParamByName('I_DEPT_CD').Value   := combx_Dept.Text;
     Parameters.ParamByName('DTE_F').Value       := FormatDateTime('YYYY-MM-DD',DTP1.Date);
     Parameters.ParamByName('DTE_T').Value       := FormatDateTime('YYYY-MM-DD',DTP2.Date);
     Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;
//>>>>>>> 1.4

    Active := True;
  end; // with end
end;

procedure TGE3101S0.EP3_Query;
begin
{<<<<<<< GE3101T0.pas
  // 접수 무효
  with CDSet3 do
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
=======}
   // 접수 무효
   with CDSet3 do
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
               + '      , isNull(rTrim(BUD_AGRE_YN), ''N'') BUD_AGRE_YN'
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
//>>>>>>> 1.4

    Active := True;
  end; // with end
end;

procedure TGE3101S0.EP4_Query;
begin
<<<<<<< GE3101T0.pas
  // 전체
  with CDSet4 do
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
=======
   // 전체
   with CDSet4 do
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
               + '      , isNull(rTrim(BUD_AGRE_YN), ''N'') BUD_AGRE_YN'
               + '   FROM GEBRCMST A, GEBRDEST B, CCDEPART C                                                '
               + '  WHERE                                                                                   '
               + '        A.BUY_CLS   = B.BUY_CLS                                                           '
               + '    AND A.DEPT_CD   = B.DEPT_CD                                                           '
               + '    AND A.YR        = B.YR                                                                '
               + '    AND A.SEQ       = B.SEQ                                                               '
               + '    AND A.DEPT_CD   = C.DEPT_CD                                                           '
//               + '    AND A.BUD_AGRE_YN = ''Y''                                                             '
               + '    AND A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD) , A.DEPT_CD)                              '
               + '    AND A.DTE BETWEEN :DTE_F  AND :DTE_T                                                  '
               + '    AND B.ASSET_CLS   LIKE :I_ASSET_CLS                                                   '
               + '  ORDER BY A.BUY_CLS, A.DEPT_CD, A.YR, A.SEQ                                             ';
     Parameters.ParamByName('I_DEPT_CD').Value   := combx_Dept.Text;
     Parameters.ParamByName('DTE_F').Value       := DateToStr(DTP1.Date);
     Parameters.ParamByName('DTE_T').Value       := DateToStr(DTP2.Date);
     Parameters.ParamByName('I_ASSET_CLS').Value := sASSET_CLS;
>>>>>>> 1.4

    Active := True;
  end; // with end
end;

procedure TGE3101S0.bbtEnterClick(Sender: TObject);
var
  i, rv : integer;
  ACPT_CLS: String;   ACPT_DEPT_BAR: String;
  ACPT_DEPT: String;  ACPT_YR: String;
  ACPTNO: String;	    ACPT_DTE: String;
  BUY_CLS: String;	  DEPT_CD: String;
  YR: String;      	  SEQ: String;
  StateFlag: String;
  DataSet : TDataSet;
  oldpos : TBookMark;
begin
  try
    Screen.Cursor := crHourGlass;
    // 접수번호등록은 접수대상 시만 사용하므로 cdset1 임(cdset3는 구매번호 임).
    if CDSet1.Active then DataSet := CDSet1
    else if CDSet3.Active then DataSet := CDSet3
    else if CDSet4.Active then DataSet := CDSet4;

    with DataSet do
    begin
      DisableControls;
      oldpos := GetBookMark;
      if State in [dsInsert, dsEdit] then Post;  //2004-07-07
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

<<<<<<< GE3101T0.pas
            if rv <= 0 then
              showmessage('접수등록 작업에 오류가 발생했습니다.')
            else
            begin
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
  finally
    DataSet.EnableControls;
    Screen.Cursor := crDefault;
  end;
=======
      with DataSet do
      begin
         DisableControls;
         oldpos := GetBookMark;
         if State in [dsInsert, dsEdit] then Post;  //2004-07-07
         First;
         for i := 0 to RecordCount-1 do
           begin
              ACPT_DTE  := FieldByName('ACPT_DTE').AsString;
              BUY_CLS   := FieldByName('BUY_CLS').AsString;
              DEPT_CD   := FieldByName('DEPT_CD').AsString;
              YR        := FieldByName('YR').AsString;
              SEQ       := FieldByName('SEQ').AsString;
              StateFlag := FieldByName('StateFlag').AsString;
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
                    if(FieldByName('BUD_AGRE_YN').AsString = 'Y') then
                    begin
                    ACPT_CLS  := 'L';
                    ACPT_DEPT := S_DEPT_CD;         //구매과
                    ACPT_DEPT_BAR := ConCatDept(S_DEPT_CD);
                    ACPT_YR   := COPY(DateToStr(DTP3.Date),1,4);

                    ACPTNO    := '';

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
                    end
                    else begin
                        ShowMessage('구매 요구번호 ''' + BUY_CLS + DEPT_CD + YR + SEQ  + ''' 에 대하여' + #10#13
                                       + '  예산 합의가 선행되어야 합니다.');
                    end;
                 end;
              Next;
           end; // for end

           GoToBookMark(oldpos);
           FreeBookMark(oldpos);
      end; // Dataset end
   finally
      DataSet.EnableControls ;
      Screen.Cursor := crDefault;
   end;
>>>>>>> 1.4
end;

procedure TGE3101S0.bbtCancelClick(Sender: TObject);
var
  i, rv, Check_flg : integer;
  ACPTNO: String;
  ACPT_DTE: String;	        BUY_CLS: String;
  DEPT_CD: String; 	        YR: String;
  SEQ: String;     	        StateFlag1: String;
  StateFlag: String;

  DataSet : TDataSet;
  oldpos : TBookMark;
begin
  try
    // 접수번호등록은 접수완료 시만 사용하므로 cdset2 임.
    if CDSet2.Active then DataSet := CDSet2
    else if CDSet3.Active then DataSet := CDSet3
    else if CDSet4.Active then DataSet := CDSet4;

    with DataSet do
    begin
      oldpos := GetBookMark;
      DisableControls;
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

            if FieldByName('StateFlag').AsString = 'Y' then begin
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
  finally
      DataSet.EnableControls;
  end;
end;

procedure TGE3101S0.dbgd1TitleClick(Column: TColumn);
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

procedure TGE3101S0.Cnslt_yn(DataSet: TDataSet);
begin
  with DataSet do
  begin
    if  FieldByName('CNSLT_END_CLS').AsString = 'Y' then
    begin
      FieldByName('CalCnslt_Yn').AsString := '품의완료'
    end
    else
    begin
      FieldByName('CalCnslt_Yn').AsString := '미 품의';
    end;
  end; // with end
end;

procedure TGE3101S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
  if Key = vk_Return then  SendMessage(dbgd1.Handle, WM_KEYDOWN, VK_DOWN,0);
end;

procedure TGE3101S0.dbgd1EditButtonClick(Sender: TObject);
var
  TmpDataSet : TDataSet;
begin
  TmpDataSet := dbgd1.DataSource.DataSet;
  if dbgd1.SelectedField = TmpDataSet.FieldByName('StateFlag') then    //선택란 수정시
  begin
    Choice_Click( TmpDataSet);
  end
  else if dbgd1.SelectedField = TmpDataSet.FieldByName('StateFlag1') then   //종료란 수정시
  begin
    if Trim(TmpDataSet.FieldByName('ACPTNO').AsString ) = '' then Exit;         //접수번호 없는것도 제외
    if Trim(TmpDataSet.FieldByName('CNSLT_END_CLS').AsString) = 'Y' then Exit;  //품의완료된것은 제외
    TmpDataSet.Edit ;
    if TmpDataSet.FieldByName('StateFlag1').AsString = 'Y' then
    begin
      TmpDataSet.FieldByName('StateFlag1').AsString := ''
    end
    else if Trim(TmpDataSet.FieldByName('StateFlag1').AsString) = '' then  //종료가 안된것은 'Y'설정
      TmpDataSet.FieldByName('StateFlag1').AsString := 'Y';
    TmpDataSet.Post ;
  end;


{2004-07-14
  if CDSet1.Active then Choice_Click(CDSet1)
  else
    if CDSet2.Active then Choice_Click(CDSet2)
    else
      if CDSet3.Active then Choice_Click(CDSet3)
      else
        if CDSet4.Active then Choice_Click(CDSet4);
}
end;

procedure TGE3101S0.Choice_Click(DataSet: TDataSet);
begin
  with DataSet do
  begin
    if UpperCase(FieldByName('StateFlag').Value) = 'Y' then
    begin
      Edit;
      FieldByName('StateFlag').Value   := '' ;
      FieldByName('ACPT_DTE').AsString := '';
      Post;
    end
    else if Trim(FieldByName('StateFlag').Value) = '' then
    begin
      Edit;
      FieldByName('StateFlag').Value   := 'Y';
      FieldByName('ACPT_DTE').Asstring := DateToStr(DTP3.Date);
      Post;
    end;
  end; // with end
end;

procedure TGE3101S0.spb1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
//  GE8206S0.ShowModal;
  // 인수를 받는다.
  GE8206S0.hCallForm := Self.Handle;

  combx_Dept.Text    := GE8206S0.sDeptCd;
  ed_Dept.Text           := GE8206S0.sDeptCd;
  stx_DeptNm.Caption := GE8206S0.sDeptNm;

//  GE8206S0.Free;

end;

procedure TGE3101S0.rg0Click(Sender: TObject);
begin
  case rg0.ItemIndex of
    0 : begin
           gbx1.Visible := True;
           gbx2.Visible := False;
           DTP1.SetFocus;
        end;
    1 : begin
           gbx1.Visible := False;
           gbx2.Visible := True;
           ed_Dept.SetFocus;
        end;
  end;
end;

procedure TGE3101S0.combx_DeptChange(Sender: TObject);
begin
{   if combx_Dept.Text = gsPU then
      begin
         ShowMessage('부서코드 구매과로 잘못 입력하셨습니다, 확인 후 다시 하세요!!');
         combx_Dept.SetFocus;
      end
   else  2001-12-14 구매과도 구매요구할수 있음.}
      ed_Dept.Text := combx_Dept.Text;
end;

procedure TGE3101S0.CDSet11ACPT_DTEChange(Sender: TField);
begin
  with CDSet1 do
  begin
    if FieldByName('ACPT_DTE').AsString <> '' then
    begin
      if FieldByName('DTE').AsString > FieldByName('ACPT_DTE').AsString then
      begin
        ShowMessage('접수일자는 요구일자 이후로 입력해야 합니다');
        Edit;
        FieldByName('ACPT_DTE').AsString := DateToStr(DTP3.Date);
      end;
    end;
  end; // with end
end;

procedure TGE3101S0.CDSet21ACPT_DTEChange(Sender: TField);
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

procedure TGE3101S0.CDSet31ACPT_DTEChange(Sender: TField);
begin
  with CDSet3 do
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

procedure TGE3101S0.CDSet41ACPT_DTEChange(Sender: TField);
begin
  with CDSet4 do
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

procedure TGE3101S0.N3Click(Sender: TObject);
begin // 접수번호 조회
  if GE4411S0 = nil then Application.CreateForm(TGE4411S0, GE4411S0)
                    else BringWindowToTop(GE4411S0.Handle);
end;

procedure TGE3101S0.bbt3106Click(Sender: TObject);
begin // 품의대상선택/ 품의등록
  if (GE3103S0 = nil) then Application.CreateForm(TGE3103S0, GE3103S0)
                      else BringWindowToTop(GE3103S0.Handle);
end;

procedure TGE3101S0.N1Click(Sender: TObject);
begin // 구매요구 접수대장 출력
  if (GE3507S0 = nil) then Application.CreateForm(TGE3507S0, GE3507S0)
                      else BringWindowToTop(GE3507S0.Handle);
end;

procedure TGE3101S0.bbtInitClick(Sender: TObject);
var
  rv : Integer;
  DataSet : TDataSet;
  oldpos : TBookMark;

  CNSLT_END_CLS: String;
  BUY_CLS: String;
  DEPT_CD: String;
  YR: String;
  SEQ: String;
  StateFlag1: String;
  liInx : Integer;
begin
  try
    liInx := 0;
    if CDSet2.Active then DataSet := CDSet2
    else if CDSet3.Active then DataSet := CDSet3
    else if CDSet4.Active then DataSet := CDSet4;

    with DataSet do
    begin
      oldpos := GetBookMark;
      DisableControls;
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
                Inc(liInx);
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

    if liInx = 0 then
    begin
      Showmessage('품의완료할 접수내역을 선택하십시오. 종료란에 ''Y''설정을 해주십시오. ');
      Exit;
    end;
  finally
    DataSet.EnableControls ;
  end;
end;

procedure TGE3101S0.spbDept1Click(Sender: TObject);
begin // 부서코드 조회
  try
    stx_DeptNm.Caption := '';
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
    end; // CDS_Dept end
  except
    ShowMessage('입력 하신 부서코드에 자료가 존재하지 않습니다!!');
    combx_Dept.SetFocus;
  end;
end;

procedure TGE3101S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then spbDept1Click(Sender);
end;

procedure TGE3101S0.ed_DeptExit(Sender: TObject);
begin
  //2001-03-28이창남 추가
  combx_Dept.Text := ed_Dept.Text;
end;

procedure TGE3101S0.spb_DetailClick(Sender: TObject);
begin
  //2002-01-18 추가
  dbgd_Detail.Visible     := True;
  spb_Detail_Exit.Visible := True;
end;

procedure TGE3101S0.spb_Detail_ExitClick(Sender: TObject);
begin
  //2002-01-18 추가
  dbgd_Detail.Visible     := False;
  spb_Detail_Exit.Visible := False;
end;

procedure TGE3101S0.DS1DataChange(Sender: TObject; Field: TField);
begin
  //2002-01-18 추가
  with CDSet_Detail do begin
    Active := False;
    //ge0_d_01.sql geb_sel_GEBRDEST_01:
    SQL.Clear;
    SQL.Text := ' select                                                       '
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
              + '        A.CNSLT_END_CLS         CNSLT_END_CLS,                '
              + '        substring(A.CNSLT_NO,1,1)||''-''||substring(A.CNSLT_NO,2,5)||''-''||substring(A.CNSLT_NO,7,4)||''-''||substring(A.CNSLT_NO,11,5) CNSLT_NO, '
              + '        A.BID_NO                BID_NO,                       '
              + '        A.SEQ_NO                SEQ_NO,                       '
              + '        A.BID_CLS               BID_CLS,                      '
              + '        A.FXASSET_MGTNO         FXASSET_MGTNO,                '
              + '        A.MGT_CLS               CNSLT_GRP,                    '
              + '        B.ACCT_CD               ACCT_CD,                      '
              + '        B.MTR_NM_KOR            MTR_NM_KOR,                   '
              + '        B.SZ                    SZ,                           '
              + '        B.UNT                   UNT                           '
              + ' from GEBRDEST A, GEMTCDIT B                                  '
              + ' where A.ASSET_CLS  = B.ASSET_CLS                             '
              + '   and A.MTR_CD     = B.MTR_CD                                '
              + '   and A.MTR_SUBCD  = B.MTR_SUBCD                             '
              + '   and B.BUY_REQ_YN = ''Y''                                   '
              + '   and A.BUY_CLS    = :I_BUY_CLS                              '
              + '   and A.DEPT_CD    = :I_DEPT_CD                              '
              + '   and A.YR         = :I_YR                                   '
              + '   and A.SEQ        = :I_SEQ                                  '
              + ' Order By B.ACCT_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD       ';
    Parameters.ParamByName('I_BUY_CLS').Value := DS1.DataSet.FieldByName('BUY_CLS').AsString;
    Parameters.ParamByName('I_DEPT_CD').Value := DS1.DataSet.FieldByName('DEPT_CD').AsString;
    Parameters.ParamByName('I_YR').Value      := DS1.DataSet.FieldByName('YR').AsString;
    Parameters.ParamByName('I_SEQ').Value     := DS1.DataSet.FieldByName('SEQ').AsInteger;

    Active := True;
  end;
end;

procedure TGE3101S0.CDSet1CalcFields(DataSet: TDataSet);
begin
  // 비고의 품의 여부
  Cnslt_yn(CDSet1);
end;

procedure TGE3101S0.CDSet4CalcFields(DataSet: TDataSet);
begin
  // 비고의 품의 여부
  Cnslt_yn(CDSet4);
end;

procedure TGE3101S0.CDSet3CalcFields(DataSet: TDataSet);
begin
  // 비고의 품의 여부
  Cnslt_yn(CDSet3);
end;

procedure TGE3101S0.CDSet2CalcFields(DataSet: TDataSet);
begin
  // 비고의 품의 여부
  Cnslt_yn(CDSet2);
end;

procedure TGE3101S0.FormActivate(Sender: TObject);
begin
  if (GE8206S0 = nil) or (Self.Handle <> GE8206S0.hCallForm) then Exit;
  combx_Dept.Text    := GE8206S0.sDeptCd;
  ed_Dept.Text       := GE8206S0.sDeptCd;
  stx_DeptNm.Caption := GE8206S0.sDeptNm;
  GE8206S0.hCallForm := 0;
  GE8206S0.Close;
end;

procedure TGE3101S0.combx_DeptExit(Sender: TObject);
begin
  spbDept1Click(Sender);      //2004-07-14
end;

end.
