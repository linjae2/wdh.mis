//--------------------------------------------------------------------------------//
//  Form Id     : GE2104S0
//  Description : 구매요구 고정자산 구매요구관리(운영)-취합
//  Remark      : 운영부서구매요구번호: SEQ를 server쪽에서 채번하여 운영부서구매번호를 생성하여
//                GEMBRCMAT에 UPDATE 한다. 
//  DATE        : 1999, 3, 29
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2104T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,      variants,
  ADODB;

type
  TGE2104S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    DBGrid1: TDBGrid;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    DBGrid2: TDBGrid;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    Panel2: TPanel;
    DS_AdmSum: TDataSource;
    DS_MtrQry: TDataSource;
    DS_Sum: TDataSource;
    DBGrid3: TDBGrid;
    Bbt_Assemble: TBitBtn;
    Panel4: TPanel;
    Panel5: TPanel;
    Label8: TLabel;
    Label1: TLabel;
    Label10: TLabel;
    dtp_f: TDateTimePicker;
    dtp_t: TDateTimePicker;
    dtp_Dte: TDateTimePicker;
    Label2: TLabel;
    Combx_AdmDept: TComboBox;
    stx_AdmDept: TStaticText;
    Bbt_Search: TBitBtn;
    Panel3: TPanel;
    Label9: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label11: TLabel;
    StaticText1: TStaticText;
    stx_Seq: TStaticText;
    ed_Yr: TEdit;
    ed_Dept: TEdit;
    Label13: TLabel;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    CDSet_AdmSum: TADOQuery;
    CDSet_Sum: TADOQuery;
    CDSet_AdmSumCaBuyReqNo: TStringField;
    CDSet_AdmSumSelectCd: TStringField;
    CDSet_AdmSumBUY_CLS: TStringField;
    CDSet_AdmSumDEPT_CD: TStringField;
    CDSet_AdmSumYR: TStringField;
    CDSet_AdmSumSEQ: TIntegerField;
    CDSet_AdmSumDTE: TStringField;
    CDSet_AdmSumADM_DEPT: TStringField;
    CDSet_AdmSumPROC_END_YN: TStringField;
    CDSet_AdmSumPROC_END_DTE: TStringField;
    CDSet_AdmSumSUM_BUY_NO: TStringField;
    CDSet_AdmSumSUM_CHO_CD: TStringField;
    CDSet_AdmSumID: TStringField;
    CDSet_AdmSumUSER_DATE: TStringField;
    CDSet_AdmSumStateFlag: TStringField;
    CDSet_AdmSumBUY_REQ_RSN: TStringField;
    CDSet_SumA_ASSET_CLS: TStringField;
    CDSet_SumA_MTR_CD: TStringField;
    CDSet_SumA_MTR_SUBCD: TStringField;
    CDSet_SumA_MTR_NM: TStringField;
    CDSet_SumA_MTR_SZ: TStringField;
    CDSet_SumA_UNT: TStringField;
    CDSet_SumCaBuyReqNo: TStringField;
    CDSet_SumA_LINE_NO: TIntegerField;
    CDSet_SumA_REQ_DTE: TStringField;
    CDSet_SumA_REQ_QTY: TFloatField;
    CDSet_SumB_BUY_CLS: TStringField;
    CDSet_SumB_DEPT_CD: TStringField;
    CDSet_SumB_YR: TStringField;
    CDSet_SumB_SEQ: TIntegerField;
    CDSet_SumB_DTE: TStringField;
    CDSet_SumB_MTR_CNT: TIntegerField;
    CDSet_SumB_PROC_END_YN: TStringField;
    CDSet_SumB_PROC_END_DTE: TStringField;
    CDSet_SumB_SUM_BUY_NO: TStringField;
    CDSet_SumB_SUM_CHO_CD: TStringField;
    CDSet_SumNewSumDte: TStringField;
    CDSet_SumNewLine_No: TStringField;
    CDSet_MtrQry: TADOQuery;
    CDSet_MtrQryA_ASSET_CLS: TStringField;
    CDSet_MtrQryA_MTR_CD: TStringField;
    CDSet_MtrQryA_MTR_SUBCD: TStringField;
    CDSet_MtrQryA_MTR_NM: TStringField;
    CDSet_MtrQryA_MTR_SZ: TStringField;
    CDSet_MtrQryA_UNT: TStringField;
    CDSet_MtrQryCaBuyReqNo: TStringField;
    CDSet_MtrQryA_LINE_NO: TIntegerField;
    CDSet_MtrQryA_REQ_DTE: TStringField;
    CDSet_MtrQryA_REQ_QTY: TFloatField;
    CDSet_MtrQryB_BUY_CLS: TStringField;
    CDSet_MtrQryB_DEPT_CD: TStringField;
    CDSet_MtrQryB_YR: TStringField;
    CDSet_MtrQryB_SEQ: TIntegerField;
    CDSet_MtrQryB_DTE: TStringField;
    CDSet_MtrQryB_MTR_CNT: TIntegerField;
    CDSet_MtrQryB_PROC_END_YN: TStringField;
    CDSet_MtrQryB_PROC_END_DTE: TStringField;
    CDSet_MtrQryB_SUM_BUY_NO: TStringField;
    CDSet_MtrQryB_SUM_CHO_CD: TStringField;
    CDSet_MtrQryNewSumDte: TStringField;
    CDSet_MtrQryNewLine_No: TStringField;
    CDSet_SumACCT_CD: TStringField;
    CDSet_MtrQryACCT_CD: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure Combx_AdmDeptExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure CDSet_AdmSum1CalcFields(DataSet: TDataSet);
    procedure DS_AdmSumDataChange(Sender: TObject; Field: TField);
    procedure BitBtn5Click(Sender: TObject);
    procedure Bbt_AssembleClick(Sender: TObject);
    procedure CDSet_MtrQry1CalcFields(DataSet: TDataSet);
    procedure Combx_AdmDeptChange(Sender: TObject);
    procedure Combx_AdmDeptClick(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure DBGrid1EditButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE2104S0: TGE2104S0;



implementation

uses GE2105T0, DBT1, ge1_t_01_c, GeFunc, GEWait, DBT0;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE2104S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   ge2104S0 := nil;
end;

procedure TGE2104S0.BitBtn1Click(Sender: TObject);
begin
    release;
    GE2104S0 := nil;
end;

procedure TGE2104S0.BitBtn4Click(Sender: TObject);
begin
   if GE2105S0 = nil then
     Application.CreateForm(TGE2105S0, GE2105S0)
   else
     BringWindowToTop(GE2105S0.Handle);

end;

procedure TGE2104S0.Combx_AdmDeptExit(Sender: TObject);
var
 TempMark : TBookMark;
begin
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
  ed_Dept.Text := Combx_AdmDept.Text;
{  with CDSet_UseDept do
  begin
   if not(Active) then
    exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       FieldByName('A_ADM_DEPT').Value := Combx_AdmDept.Text;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;
}

end;

procedure TGE2104S0.FormCreate(Sender: TObject);
begin
// jsr
//Combx_AdmDept.Text := 'BE';
//Combx_MgtDept.Text := 'DGS';

  dtp_Dte.Date := Date;  // 취합일자
  dtp_f.Date   := Date;
  dtp_t.Date   := Date;

  with DM1.CDSet_Dept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_AdmDept.Items.Add(FieldbyName('DEPT_CD').AsString);
      Next;
    end;
  end;
   // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
  ed_Dept.Text := Combx_AdmDept.Text;
end;

procedure TGE2104S0.Bbt_SearchClick(Sender: TObject);
begin
    if (ed_Dept.Text = '') then
    begin
      MessageDlg('부서를 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;

    ShowWait(1);
    Application.ProcessMessages;
    
    CDSet_AdmSum.Active := False;
    with CDSet_AdmSum.SQL do
    begin
    	Clear;
      ADD(' select 	convert(char, '' '') SelectCd,             ');
      ADD('		BUY_CLS,                                         ');
      ADD('		DEPT_CD,                                         ');
      ADD('		YR,                                              ');
      ADD('		SEQ,                                             ');
      ADD('		DTE,                                             ');
      ADD('		ADM_DEPT,                                        ');
      ADD('		BUY_REQ_RSN,                                     ');
      ADD('		PROC_END_YN,                                     ');
      ADD('		PROC_END_DTE,                                    ');
      ADD('		SUM_BUY_NO,                                      ');
      ADD('		SUM_CHO_CD,                                      ');
      ADD('   ID,                                              ');
      ADD('	  USER_DATE,                                       ');
      ADD('		'' '' StateFlag        										       ');
      ADD('from                                                ');
      ADD('	GEBRCMAT                                           ');
      ADD('  Where ADM_DEPT  = '''+Combx_AdmDept.Text+'''      ');
      ADD('   And  DTE between '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''  ');
//      ParamByName('I_ADM_DEPT').value := Combx_AdmDept.Text ;
//      ParamByName('DTE_F').value := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
//      ParamByName('DTE_T').value := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
    end;
    CDSet_AdmSum.Active := True;
    HideWait;
end;

procedure TGE2104S0.CDSet_AdmSum1CalcFields(DataSet: TDataSet);
begin
    With DataSet do
    begin
      // 구매요구번호(신청)
      FieldByName('CaBuyReqNo').Value := FieldByName('BUY_CLS').AsString +'-'
                                      +  FieldByName('DEPT_CD').AsString +'-'
                                      +  FieldByName('YR').AsString +'-'
                                      +  FieldByName('SEQ').AsString;
    end;

end;

procedure TGE2104S0.DS_AdmSumDataChange(Sender: TObject; Field: TField);
begin

    if CDSet_AdmSum.State <> dsBrowse then exit;

    CDSet_MtrQry.Active := False;
    with CDSet_MtrQry.SQL do begin
      	Clear;
        ADD(' select 	A.ASSET_CLS A_ASSET_CLS,               ');
        ADD('		A.MTR_CD        A_MTR_CD,                    ');
        ADD('		A.MTR_SUBCD     A_MTR_SUBCD,                 ');
        ADD('		A.MTR_NM        A_MTR_NM,                    ');
        ADD('		A.MTR_SZ        A_MTR_SZ,                    ');
        ADD('		A.UNT           A_UNT,                       ');
        ADD('		A.LINE_NO       A_LINE_NO,                   ');
        ADD('		A.REQ_DTE       A_REQ_DTE,                   ');
        ADD('		A.REQ_QTY       A_REQ_QTY,                   ');
        ADD('		B.BUY_CLS       B_BUY_CLS,                   ');
        ADD('		B.DEPT_CD       B_DEPT_CD,                   ');
        ADD('		B.YR            B_YR,                        ');
        ADD('		B.SEQ           B_SEQ,                       ');
        ADD('		B.DTE           B_DTE,                       ');
        ADD('		B.MTR_CNT       B_MTR_CNT,                   ');
        ADD('		B.PROC_END_YN   B_PROC_END_YN,               ');
        ADD('		B.PROC_END_DTE  B_PROC_END_DTE,              ');
        ADD('		B.SUM_BUY_NO    B_SUM_BUY_NO,                ');
        ADD('		B.SUM_CHO_CD    B_SUM_CHO_CD,                ');
        ADD('  A.ACCT_CD       ACCT_CD    ,                  ');  //2004-08-12
        ADD('   '' '' NewLine_No,                            ');
        ADD('   '' '' NewSumDte                              ');
        ADD('   from                                         ');
        ADD('	GEBRDEAT A, GEBRCMAT B                         ');
        ADD('  Where A.BUY_CLS = B.BUY_CLS                   ');
        ADD('   And  A.DEPT_CD = B.DEPT_CD                   ');
        ADD('   And  A.YR      = B.YR                        ');
        ADD('   And  A.SEQ     = B.SEQ                       ');
        ADD('   And  B.BUY_CLS = '''+CDSet_AdmSum.FieldByName('BUY_CLS').AsString+'''    ');
        ADD('   And  B.DEPT_CD = '''+CDSet_AdmSum.FieldByName('DEPT_CD').AsString+'''    ');
        ADD('   And  B.YR      = '''+CDSet_AdmSum.FieldByName('YR').AsString+'''         ');
        ADD('   And  B.SEQ     = convert(integer, '''+CDSet_AdmSum.FieldByName('SEQ').AsString+''') ');
				    ADD(' order by A_MTR_CD, A_MTR_NM         ');

    end;
    CDSet_MtrQry.Active := True;

end;


procedure TGE2104S0.BitBtn5Click(Sender: TObject);
var
 ROW_CNT, BUY_CLS, DEPT_CD, YR, DTE, MTR_CNT, MGT_DEPT, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR  : string;
 R_BUY_CLS, R_DEPT_CD, R_YR, R_SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE,ACCT_CD,
 REQ_QTY,  PROC_END_DTE, PROC_END_YN,  SUM_CHO_CD : Variant;
 rv, i : integer;
begin
    if Combx_MgtDept.Text = '' then
    begin
      MessageDlg('관리부서를 입력하십시요.!!', mtWarning, [mbOK],0);
      Exit;
    end;

    if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then exit; // 마감일 채크

    Bbt_AssembleClick(Sender);   // 선택 모으기 루틴

    with CDSet_Sum do
    begin
       if RecordCount = 0 then   //2004-08-12
       begin
          Showmessage('취합대상 사용부서 구매요구서를 선택하십시오.');
          Exit;
       end;
       First;

       ROW_CNT        := IntToStr(RecordCount) ;
       BUY_CLS        := 'K';
       DEPT_CD        := ed_Dept.Text;
       YR             := ed_Yr.Text;

       I_SLP_CLS     := 'K';
       I_DEPT_CD     := ed_Dept.Text;
       I_YR          := ed_Yr.Text;

       R_BUY_CLS      := VarArrayCreate([0, RecordCount -1], VarOleStr);  // 신청구매요구번호
       R_DEPT_CD      := VarArrayCreate([0, RecordCount -1], VarOleStr);
       R_YR           := VarArrayCreate([0, RecordCount -1], VarOleStr);
       R_SEQ          := VarArrayCreate([0, RecordCount -1], VarOleStr);
       LINE_NO        := VarArrayCreate([0, RecordCount -1], VarOleStr);
       ASSET_CLS      := VarArrayCreate([0, RecordCount -1], VarOleStr);
       MTR_CD         := VarArrayCreate([0, RecordCount -1], VarOleStr);
       MTR_SUBCD      := VarArrayCreate([0, RecordCount -1], VarOleStr);
       MTR_NM         := VarArrayCreate([0, RecordCount -1], VarOleStr);
       MTR_SZ         := VarArrayCreate([0, RecordCount -1], VarOleStr);
       UNT            := VarArrayCreate([0, RecordCount -1], VarOleStr);
       REQ_DTE        := VarArrayCreate([0, RecordCount -1], VarOleStr);
       ACCT_CD        := VarArrayCreate([0, RecordCount -1], VarOleStr);       
       REQ_QTY        := VarArrayCreate([0, RecordCount -1], VarOleStr);
       PROC_END_DTE   := VarArrayCreate([0, RecordCount -1], VarOleStr);
       PROC_END_YN    := VarArrayCreate([0, RecordCount -1], VarOleStr);
       SUM_CHO_CD     := VarArrayCreate([0, RecordCount -1], VarOleStr);

       DTE            := DateToStr(dtp_Dte.Date); // 취합일자 - 공통
       MTR_CNT        := IntToStr(RecordCount);
       MGT_DEPT       := Combx_MgtDept.Text;
       ID             := s_UserId;
       USER_DATE      := DateToStr(Date);

       for i := 0 to RecordCount -1 do
       begin
         R_BUY_CLS[i]     := 'K';
         R_DEPT_CD[i]     := FieldByName('B_DEPT_CD').AsString;
         R_YR[i]          := FieldByName('B_YR').AsString;
         R_SEQ[i]         := FieldByName('B_SEQ').AsString;
         LINE_NO[i]       := FieldByName('NewLine_No').AsString;
         ASSET_CLS[i]     := FieldByName('A_ASSET_CLS').AsString;
         MTR_CD[i]        := FieldByName('A_MTR_CD').AsString;
         MTR_SUBCD[i]     := FieldByName('A_MTR_SUBCD').AsString;
         MTR_NM[i]        := FieldByName('A_MTR_NM').AsString;
         MTR_SZ[i]        := FieldByName('A_MTR_SZ').AsString;
         UNT[i]           := FieldByName('A_UNT').AsString;
         REQ_DTE[i]       := DateToStr(dtp_Dte.Date); // 취합일자 - 명세
         ACCT_CD[i]       := FieldByName('ACCT_CD').AsString;   //2004-08-12      
         REQ_QTY[i]       := FieldByName('A_REQ_QTY').AsString;
         PROC_END_DTE[i]  := FieldByName('B_PROC_END_DTE').AsString;
         PROC_END_YN[i]   := 'Y';
         SUM_CHO_CD[i]    := 'Y'; // Y := 취합 완료
         Next;
       end;
    end;// with ends..
    ShowWait(2);
    Application.ProcessMessages;

    rv := ge1_t_01_012(ROW_CNT, BUY_CLS, DEPT_CD, YR, DTE, MTR_CNT, MGT_DEPT, ID, USER_DATE,
                       R_BUY_CLS, R_DEPT_CD, R_YR, R_SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                       MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_DTE, ACCT_CD, REQ_QTY, PROC_END_DTE,
                       PROC_END_YN, SUM_CHO_CD, I_SLP_CLS, I_DEPT_CD, I_YR );
//    RpcCallNoError(Upd, rv, 'ge1_t_01_012', RpcErrorMsg);

    if rv <= 0 then
    begin
      HideWait;
      MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
    end
    else
    begin
      HideWait;
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      stx_Seq.Caption := IntToStr(rv); // 새로운 Seq 부여
			   Bbt_SearchClick(Sender);      
    end;
end;

procedure TGE2104S0.Bbt_AssembleClick(Sender: TObject);
begin
   //  선택에서 'Y'체크한 구매요구번호(사용부서)의 data를 하나로 모으는 루틴
    with CDSet_Sum do
    begin
      Active := False;
      with SQL do
      begin
      	Clear;
        ADD(' select 	A.ASSET_CLS A_ASSET_CLS,      ');
        ADD('		A.MTR_CD        A_MTR_CD,        ');
        ADD('		A.MTR_SUBCD     A_MTR_SUBCD,     ');
        ADD('		A.MTR_NM        A_MTR_NM,        ');
        ADD('		A.MTR_SZ        A_MTR_SZ,        ');
        ADD('		A.UNT           A_UNT,           ');
        ADD('		A.LINE_NO       A_LINE_NO,       ');
        ADD('		A.REQ_DTE       A_REQ_DTE,       ');
        ADD('		A.REQ_QTY       A_REQ_QTY,       ');
        ADD('		B.BUY_CLS       B_BUY_CLS,       ');
        ADD('		B.DEPT_CD       B_DEPT_CD,       ');
        ADD('		B.YR            B_YR,            ');
        ADD('		B.SEQ           B_SEQ,           ');
        ADD('		B.DTE           B_DTE,           ');
        ADD('		B.MTR_CNT       B_MTR_CNT,       ');
        ADD('		B.PROC_END_YN   B_PROC_END_YN,   ');
        ADD('		B.PROC_END_DTE  B_PROC_END_DTE,  ');
        ADD('		B.SUM_BUY_NO    B_SUM_BUY_NO,    ');
        ADD('		B.SUM_CHO_CD    B_SUM_CHO_CD,    ');
        ADD( ' A.ACCT_CD       ACCT_CD   ,      ');
        ADD('   convert(char, '' '') NewLine_No,         ');
        ADD('   convert(char, '' '') NewSumDte           ');
        ADD('   from                           ');
        ADD('	GEBRDEAT A, GEBRCMAT B    ');
        ADD('  Where A.BUY_CLS = B.BUY_CLS     ');
        ADD('   And  A.DEPT_CD = B.DEPT_CD     ');
        ADD('   And  A.YR      = B.YR          ');
        ADD('   And  A.SEQ     = B.SEQ         ');
        ADD('   And  B.BUY_CLS = '' ''    ');
        ADD('   And  B.DEPT_CD = '' ''    ');                               
        ADD('   And  B.YR      = '' ''         ');                          
        ADD('   And  B.SEQ     = convert(integer, '' '') ');                
				ADD(' order by A_MTR_CD, A_MTR_NM         ');                       
//        ParamByName('I_BUY_CLS').value := ' ';                            
//        ParamByName('I_DEPT_CD').value := ' ';                            
//        ParamByName('I_YR').value      := ' ';                            
//        ParamByName('I_SEQ').value     := ' ';                            
      end;                                                                  
      Active := True;                                                       
    end;                                                                    
                                                                            
    with CDSet_AdmSum do                                                    
    begin
      First;
      while not EOF do
      begin
//      	showmessage(Trim(FieldByName('SelectCd').AsString));
        if Trim(FieldByName('SelectCd').AsString) = 'Y' then
        begin
//         CDSet_Sum.AppendData(CDSet_MtrQry.Data,True);        
         CDSet_Sum.Append;
         CDSet_Sum.FieldByName('A_ASSET_CLS').Value     := CDSet_MtrQry.FieldByName('A_ASSET_CLS').Value;
         CDSet_Sum.FieldByName('A_MTR_CD').Value		    := CDSet_MtrQry.FieldByName('A_MTR_CD').Value;
         CDSet_Sum.FieldByName('A_MTR_SUBCD').Value     := CDSet_MtrQry.FieldByName('A_MTR_SUBCD').Value;
         CDSet_Sum.FieldByName('A_MTR_NM').Value 		    := CDSet_MtrQry.FieldByName('A_MTR_NM').Value;
         CDSet_Sum.FieldByName('A_MTR_SZ').Value 		    := CDSet_MtrQry.FieldByName('A_MTR_SZ').Value;
         CDSet_Sum.FieldByName('A_UNT').Value				    := CDSet_MtrQry.FieldByName('A_UNT').Value;
         CDSet_Sum.FieldByName('A_LINE_NO').Value 	    := CDSet_MtrQry.FieldByName('A_LINE_NO').value;
         CDSet_Sum.FieldByName('A_REQ_DTE').Value	 	    := CDSet_MtrQry.FieldByName('A_REQ_DTE').value;
         CDSet_Sum.FieldByName('A_REQ_QTY').Value       := CDSet_MtrQry.FieldByName('A_REQ_QTY').Value; //2004-08-12
         CDSet_Sum.FieldByName('B_BUY_CLS').Value		    := CDSet_MtrQry.FieldByName('B_BUY_CLS').value;
         CDSet_Sum.FieldByName('B_DEPT_CD').Value 	    := CDSet_MtrQry.FieldByName('B_DEPT_CD').value;
         CDSet_Sum.FieldByName('B_YR').Value 				    := CDSet_MtrQry.FieldByName('B_YR').value;
         CDSet_Sum.FieldByName('B_SEQ').Value 			    := CDSet_MtrQry.FieldByName('B_SEQ').value;
         CDSet_Sum.FieldByName('B_DTE').Value 			    := CDSet_MtrQry.FieldByName('B_DTE').value;
         CDSet_Sum.FieldByName('B_MTR_CNT').Value 	    := CDSet_MtrQry.FieldByName('B_MTR_CNT').value;
         CDSet_Sum.FieldByName('B_PROC_END_YN').Value 	:= CDSet_MtrQry.FieldByName('B_PROC_END_YN').value;
         CDSet_Sum.FieldByName('B_PROC_END_DTE').Value 	:= CDSet_MtrQry.FieldByName('B_PROC_END_DTE').value;
         CDSet_Sum.FieldByName('B_SUM_BUY_NO').Value 		:= CDSet_MtrQry.FieldByName('B_SUM_BUY_NO').value;
         CDSet_Sum.FieldByName('B_SUM_CHO_CD').Value 		:= CDSet_MtrQry.FieldByName('B_SUM_CHO_CD').value;
         CDSet_Sum.FieldByName('ACCT_CD').Value 		:= CDSet_MtrQry.FieldByName('ACCT_CD').value;   //2004-08-12         
         CDSet_Sum.FieldByName('NewLine_No').Value 			:= CDSet_MtrQry.FieldByName('NewLine_No').value;
         CDSet_Sum.FieldByName('NewSumDte').Value 			:= CDSet_MtrQry.FieldByName('NewSumDte').value;

        end;
        Next;
      end;
//      CDSet_Sum.IndexFieldNames := 'A_MTR_CD;A_MTR_NM';

      with CDSet_Sum do
      begin
        First;
        while not EOF do
        begin
          Edit;
          FieldByName('NewSumDte').Value      := DateToStr(dtp_Dte.Date);  // 취합일자 셋팅
          FieldByName('B_PROC_END_DTE').Value := DateToStr(dtp_Dte.Date);  // 처리완료일자 셋팅
          FieldByName('NewLine_No').Value     := IntToStr(RecNo);          // line no 셋팅
          FieldByName('B_PROC_END_YN').Value  := 'Y' ;                     // 처리완료여부  셋팅
          FieldByName('B_SUM_CHO_CD').Value   := 'Y' ;                     // 취합선택코드  셋팅
          Next;
        end;
      end;
    end;
end;

procedure TGE2104S0.CDSet_MtrQry1CalcFields(DataSet: TDataSet);
begin
    With DataSet do
    begin
      // 구매요구번호(신청)
      FieldByName('CaBuyReqNo').Value := FieldByName('B_BUY_CLS').AsString
                                      +  FieldByName('B_DEPT_CD').AsString
                                      +  FieldByName('B_YR').AsString
                                      +  FieldByName('B_SEQ').AsString;
    end;
end;

procedure TGE2104S0.Combx_AdmDeptChange(Sender: TObject);
begin
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
  ed_Dept.Text := Combx_AdmDept.Text;

end;

procedure TGE2104S0.Combx_AdmDeptClick(Sender: TObject);
begin
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
  ed_Dept.Text := Combx_AdmDept.Text;
end;

procedure TGE2104S0.ed_DeptChange(Sender: TObject);
begin
  Combx_AdmDept.Text := ed_Dept.Text;
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
  ed_Dept.Text := Combx_AdmDept.Text;  

end;

procedure TGE2104S0.DBGrid1EditButtonClick(Sender: TObject);
begin
  with CDSet_AdmSum do
  begin
    Edit;
    if Trim(FieldByName('SelectCd').Value) = '' then begin
    	if Trim(FieldByName('PROC_END_YN').AsString) = '' then
	       FieldByName('SelectCd').Value := 'Y';
//       showmessage(FieldByName('SelectCd').Value);
       end
    else
      FieldByName('SelectCd').Value := '';
//    Post;
  end;
end;

procedure TGE2104S0.FormShow(Sender: TObject);
begin
  ed_Dept.Text := GetDept(s_UserId);
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
  ed_Dept.Text := Combx_AdmDept.Text;  
  ed_Yr.Text := Copy(DateToStr(Date),1,4);
end;

procedure TGE2104S0.Combx_MgtDeptClick(Sender: TObject);
begin
  if Combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
end;

end.
