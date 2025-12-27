{==============================================================================
   화일이름 : GE3307T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매 외자관리 외자계약 지출결의 조회
      수정이력 :
      수정일자 :
      수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE3307T0;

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
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   Spin,
   Db,
   DBCtrls,
   NumEdit,
   ADODB;

type
   TGE3307S0 = class(TForm)
      Panel1: TPanel;
      bbtExit: TBitBtn;
      Panel2: TPanel;
      dbgd1: TDBGrid;
      bbt4413: TBitBtn;
      Label8: TLabel;
      Label6: TLabel;
      Label22: TLabel;
      Panel3: TPanel;
      Label9: TLabel;
      Label13: TLabel;
      Label5: TLabel;
      Label1: TLabel;
      Label7: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      BB_Find: TBitBtn;
      DS1: TDataSource;
      DBText1: TDBText;
      DBText2: TDBText;
      DBText3: TDBText;
      DBText4: TDBText;
      DBText5: TDBText;
      DBText6: TDBText;
      DBText7: TDBText;
      DBText8: TDBText;
      DBText9: TDBText;
      dbgd2: TDBGrid;
      DS2: TDataSource;
      DS3: TDataSource;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      stxType: TStaticText;
      sedYear: TSpinEdit;
      edtNum: TNumEdit;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet3: TADOQuery;
      CDSet1CONT_NO: TStringField;
      CDSet1A_CONT_SEND_CD: TStringField;
      CDSet1A_DEPT_CD: TStringField;
      CDSet1A_YR: TStringField;
      CDSet1A_SEQ: TIntegerField;
      CDSet1A_CONT_DTE: TStringField;
      CDSet1A_VENDOR_CD: TStringField;
      CDSet1A_CONT_WAY_CD: TStringField;
      CDSet1A_CONT_SDTE: TStringField;
      CDSet1A_CONT_EDTE: TStringField;
      CDSet1A_CUR_UNT: TStringField;
      CDSet1A_CONT_MONY: TFloatField;
      CDSet1A_EXP_NM: TStringField;
      CDSet1B_VENDOR_NM: TStringField;
      CDSet2SLP_CLS: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2YR: TStringField;
      CDSet2SEQ: TIntegerField;
      CDSet2OG_MONY: TFloatField;
      CDSet2EXP_NM: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2SLP_CLS_CD: TStringField;
      CDSet2CalSlpno: TStringField;
      CDSet2SLP_M_NO: TStringField;
      CDSet3A_SLP_CLS: TStringField;
      CDSet3A_DEPT_CD: TStringField;
      CDSet3A_YR: TStringField;
      CDSet3A_SEQ: TStringField;
      CDSet3A_REM_CD: TStringField;
      CDSet3A_OG_MONY: TFloatField;
      CDSet3B_CODNAME: TStringField;
      CDSet3SLP_T_NO: TStringField;
      stxDept: TEdit;
      procedure bbtExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BB_FindClick(Sender: TObject);
      procedure bbt4413Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DS2DataChange(Sender: TObject; Field: TField);
      procedure CDSet2CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3307S0: TGE3307S0;

implementation

uses DBT2,
   GeFunc,
   GE4413T1,
   DBT0,
   GegValue {, GE4413T0};

{$R *.DFM}

procedure TGE3307S0.bbtExitClick(Sender: TObject);
begin
   release;
   GE3307S0 := nil;
end;

procedure TGE3307S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   action := cafree;
   GE3307S0 := nil;
end;

procedure TGE3307S0.BB_FindClick(Sender: TObject);
begin
   CDSet1.Active := False;
   with CDSet1.SQL do
      begin
         Clear;
         ADD(' Select A.CONT_SEND_CD||A.DEPT_CD||A.YR||convert(char, A.SEQ) CONT_NO,   ');
         ADD('         A.CONT_SEND_CD       A_CONT_SEND_CD,                      ');
         ADD('         A.DEPT_CD            A_DEPT_CD,                           ');
         ADD('         A.YR                 A_YR,                                ');
         ADD('         A.SEQ                A_SEQ,                               ');
         ADD('         A.CONT_DTE           A_CONT_DTE,                          ');
         ADD('         A.VENDOR_CD          A_VENDOR_CD,                         ');
         ADD('         A.CONT_WAY_CD ||'' ''||C.CODNAME       A_CONT_WAY_CD,     ');
         ADD('         A.CONT_SDTE          A_CONT_SDTE,                         ');
         ADD('         A.CONT_EDTE          A_CONT_EDTE,                         ');
         ADD('         A.CUR_UNT            A_CUR_UNT,                           ');
         ADD('         A.CONT_MONY          A_CONT_MONY,                         ');
         ADD('         A.EXP_NM             A_EXP_NM,                            ');
         ADD('         B.VENDOR_NM          B_VENDOR_NM                          ');
         ADD('   from                                                            ');
         ADD('        GECDCMNT A, GEVNDIFT B, CCCODEST C                         ');
         ADD('  Where                                                            ');
         ADD('        (A.VENDOR_CD    = B.VENDOR_CD)                             ');
         ADD('    And (A.CONT_SEND_CD = :I_CONT_SEND_CD)                         ');
         ADD('    And (A.DEPT_CD      = :I_DEPT_CD)                              ');
         ADD('    And (A.YR           = :I_YR)                                   ');
         ADD('    And (A.SEQ          = convert(integer, :I_SEQ))                ');
         ADD('    And (C.CODEGUBN     = ''156''      )                           ');
         ADD('    And (C.CCD          =* A.CONT_WAY_CD )                         ');

         CDSet1.Parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
         CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
         CDSet1.Parameters.ParamByName('I_YR').Value := sedYear.Text;
         CDSet1.Parameters.ParamByName('I_SEQ').Value := edtNum.Text;
      end;
   CDSet1.Active := True;
   if CDSet1.RecordCount < 1 then
      begin
         ShowMessage('계약번호가 존재하지 않습니다!!');
         Exit;
      end;

   CDSet2.Active := False;
   with CDSet2.SQL do
      begin
         Clear;
         ADD(' select SLP_CLS||''-''||DEPT_CD||''-''||YR||''-''||convert(char, SEQ) SLP_M_NO,  ');
         ADD('       SLP_CLS,                                   ');
         ADD('       DEPT_CD,                                   ');
         ADD('       YR,                                        ');
         ADD('       SEQ,                                       ');
         ADD('       OG_MONY,                                   ');
         ADD('       EXP_NM,                                    ');
         ADD('       ACCT_CD,                                   ');
         ADD('       SLP_CLS_CD                                 ');
         ADD('   from                                                     ');
         ADD('        GEOGDCMT                                            ');
         ADD('  where                                                     ');
         ADD('        CONT_NO = :I_CONT_NO                          ');

         CDSet2.Parameters.ParamByName('I_CONT_NO').Value := CDSet1.FieldByName('A_CONT_SEND_CD').AsString
            + ConCatDept(CDSet1.FieldByName('A_DEPT_CD').AsString)
            + CDSet1.FieldByName('A_YR').AsString
            + CDSet1.FieldByName('A_SEQ').AsString;
      end;
   CDSet2.Active := True;
   if CDSet2.RecordCount < 1 then
      begin
         ShowMessage('전표가 존재하지 않습니다!!');
         Exit;
      end;
end;

procedure TGE3307S0.bbt4413Click(Sender: TObject);
begin                                             // 계약번호 조회(세부)
   if GE4413S1 = nil then
      Application.CreateForm(TGE4413S1, GE4413S1);
end;

procedure TGE3307S0.FormCreate(Sender: TObject);
begin
   stxDept.Text := gsPU;
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

procedure TGE3307S0.DS2DataChange(Sender: TObject; Field: TField);
begin
   CDSet3.Active := False;
   with CDSet3.SQL do
      begin
         Clear;
         ADD(' select A.SLP_CLS||A.DEPT_CD||A.YR||convert(char, A.SEQ) SLP_T_NO,');
         ADD(' A.SLP_CLS      A_SLP_CLS,                     ');
         ADD(' A.DEPT_CD      A_DEPT_CD,                     ');
         ADD('	A.YR           A_YR,                          ');
         ADD('	convert(char, A.SEQ)          A_SEQ,                         ');
         ADD('	A.REM_CD       A_REM_CD,                      ');
         ADD('	A.OG_MONY      A_OG_MONY,             ');
         ADD('	A.REM          A_REM,                         ');
         ADD('	B.CODNAME      B_CODNAME                      ');
         ADD('   from                                            ');
         ADD('	GEOGDDET A, CCCODEST B                     ');
         ADD('  where                                            ');
         ADD('        (B.CODEGUBN = ''169'')                       ');
         ADD('    and (A.REM_CD   = B.CCD)                       ');
         ADD('    and (A.SLP_CLS  = ''' + CDSet2.FieldByName('SLP_CLS').AsString + ''')            ');
         ADD('    and (A.DEPT_CD  = ''' + CDSet2.FieldByName('DEPT_CD').AsString + ''')            ');
         ADD('    and (A.YR       = ''' + CDSet2.FieldByName('YR').AsString + ''')                 ');
         ADD('    and (A.SEQ      = convert(integer, ''' + CDSet2.FieldByName('SEQ').AsString + '''))                ');
         {      CDSet3.Parameters.ParamByName('I_SLP_CLS').Value      := CDSet2.FieldByName('SLP_CLS').Value;
               CDSet3.Parameters.ParamByName('I_DEPT_CD').Value      := CDSet2.FieldByName('DEPT_CD').Value;
               CDSet3.Parameters.ParamByName('I_YR').Value           := CDSet2.FieldByName('YR').Value;
               CDSet3.Parameters.ParamByName('I_SEQ').Value          := CDSet2.FieldByName('SEQ').Value;
               }
      end;
   CDSet3.Active := True;

end;

procedure TGE3307S0.CDSet2CalcFields(DataSet: TDataSet);
begin
   (*1-지출,2-전도지출,3-전도정산,4-수입,5-대체*)
   if DataSet.FieldByName('SLP_CLS_CD').AsString = '1' then
      DataSet.FieldByName('CalSLP_CLS_NM').AsString := '지출'
   else
      if DataSet.FieldByName('SLP_CLS_CD').AsString = '2' then
      DataSet.FieldByName('CalSLP_CLS_NM').AsString := '전도금지출'
   else
      if DataSet.FieldByName('SLP_CLS_CD').AsString = '3' then
      DataSet.FieldByName('CalSLP_CLS_NM').AsString := '전도금정산'
   else
      if DataSet.FieldByName('SLP_CLS_CD').AsString = '4' then
      DataSet.FieldByName('CalSLP_CLS_NM').AsString := '수입'
   else
      if DataSet.FieldByName('SLP_CLS_CD').AsString = '5' then
      DataSet.FieldByName('CalSLP_CLS_NM').AsString := '대체';

end;

end.
