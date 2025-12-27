//--------------------------------------------------------------------------------//
//  Form Id     : GE4103S0
//  Description : 반납입고 관리
//  Remark      : 반납입고임에도 불구하고 이동평균단가는 재계산하지 않고 불출처럼 단지 조회만 한다.
//                반납입고등록(1): 사용부서 불출공통 테이블에서 상태가 'Y'가 아닌 것 조회
//                반납입고등록(2):- 사용부서 불출공통 테이블 Update(-> 상태란에다 'Y'로 , 수량)
//                                                           Delete(_> 상태란에다 'N'으로 )
//                                - 수신부서 = 자산관리부서, 반납부서 = 반납요청부서
//                TOUT_CLS_CD     := '5';// 반납불출(사용부서로 ...)
//
//                참조장표 :  사용부서 불출공통의 참조장표   := 청구의 번호
//                            자산관리부 입고공통의 참조장표 := 사용부서 불출 번호
//                            자산관리부 불출공통의 참조장표 := 청구번호
//                            사용부서입고의 참조장표        := 자산관리부 불출번호
//                동시반납불출실행번호는 반납입고번호와 동일함
//  Table       : 전표 번호,
//                이동평균단가,
//                사용부서  불출 공통/명세,
//                사용부서 재고원장,
//                사용부서 일통계(32일자 UPDATE),
//                자산관리부  입고 공통/명세,
//                자산관리부 재고원장,
//                자산관리부 일통계(32일자 UPDATE),
//                불출전표(회계) -> 차변금액에 생성 ,
//                전표테이블(회계),
//  DATE        : 1999, 5, 6
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4103T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     DBSumLst,  
    ADODB, Variants;

type
  TGE4103S0 = class(TForm)
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    DS_UseOut: TDataSource;
    DS_BackIn: TDataSource;
    DBSumList_Mony: TDBSumList;
    DS_BackRsn: TDataSource;
    CDSet_UseOut: TADOQuery;
    CDSet_UseOutA_TOUT_CLS: TStringField;
    CDSet_UseOutA_DEPT_CD: TStringField;
    CDSet_UseOutD_DEPT_NM: TStringField;
    CDSet_UseOutA_YR: TStringField;
    CDSet_UseOutA_SEQ: TIntegerField;
    CDSet_UseOutA_RECE_DEPT_CD: TStringField;
    CDSet_UseOutA_TOUT_DTE: TStringField;
    CDSet_UseOutA_BACK_RSN: TStringField;
    CDSet_UseOutA_MTR_CNT: TIntegerField;
    CDSet_UseOutB_LINE_NO: TIntegerField;
    CDSet_UseOutB_ASSET_CLS: TStringField;
    CDSet_UseOutB_MTR_CD: TStringField;
    CDSet_UseOutB_MTR_SUBCD: TStringField;
    CDSet_UseOutC_MTR_NM_KOR: TStringField;
    CDSet_UseOutC_SZ: TStringField;
    CDSet_UseOutC_UNT: TStringField;
    CDSet_UseOutCaBackOutNo: TStringField;
    CDSet_UseOutLuBackRsn: TStringField;
    CDSet_BackRsn: TADOQuery;
    CDSet_GetAvePrc: TADOQuery;
    PageControl1: TPageControl;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    BitBtn2: TBitBtn;
    bbt_BackSelect: TBitBtn;
    Panel2: TPanel;
    dbgd_BackOut: TDBGrid;
    Panel4: TPanel;
    Label1: TLabel;
    stx_MgtDept: TStaticText;
    bbt_Search1: TBitBtn;
    Panel7: TPanel;
    Label6: TLabel;
    Label11: TLabel;
    Label23: TLabel;
    Label28: TLabel;
    rbt_BackOutNo: TRadioButton;
    rbt_BackOutDept: TRadioButton;
    StaticText8: TStaticText;
    ed_BackOutSeq: TEdit;
    ed_BackOutYr: TEdit;
    combx_UseDept: TComboBox;
    combx_UseDept2: TComboBox;
    stx_UseDeptNm2: TStaticText;
    Panel9: TPanel;
    Label25: TLabel;
    dtp_BackOutFrom: TDateTimePicker;
    dtp_BackOutTo: TDateTimePicker;
    chbx_Date: TCheckBox;
    TabSheet3: TTabSheet;
    Panel1: TPanel;
    dbgd_BackIn: TDBGrid;
    Panel6: TPanel;
    Label26: TLabel;
    Label27: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label10: TLabel;
    Label3: TLabel;
    dtp_Dte: TDateTimePicker;
    stx_MtrCnt: TStaticText;
    stx_MgtDeptNm: TStaticText;
    stx_UseDeptNm: TStaticText;
    stx_BackRsn: TStaticText;
    stx_SumMony: TStaticText;
    Panel8: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    StaticText7: TStaticText;
    ed_Seq: TEdit;
    ed_Yr: TEdit;
    ed_Dept: TEdit;
    bbt_Select2: TBitBtn;
    stx_UseDept: TStaticText;
    stx_BackRsnCd: TStaticText;
    sgd_BackIn: TStringGrid;
    Panel5: TPanel;
    BitBtn3: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_BackOut: TBitBtn;
    bbt_OutDelete: TBitBtn;
    Bbt_Preview: TBitBtn;
    CDSet_BackIn: TADOQuery;
    CDSet_BackInCaMtrCd: TStringField;
    CDSet_BackInLuBackRsn: TStringField;
    CDSet_BackInCLS: TStringField;
    CDSet_BackInUSE_DEPT: TStringField;
    CDSet_BackInYR: TStringField;
    CDSet_BackInSEQ: TIntegerField;
    CDSet_BackInLINE_NO: TIntegerField;
    CDSet_BackInASSET_CLS: TStringField;
    CDSet_BackInMTR_CD: TStringField;
    CDSet_BackInMTR_SUBCD: TStringField;
    CDSet_BackInBACK_RSN: TStringField;
    CDSet_BackInMGT_DEPT: TStringField;
    CDSet_BackInMTR_CNT: TIntegerField;
    CDSet_BackInDTE: TStringField;
    CDSet_BackInMTR_NM_KOR: TStringField;
    CDSet_BackInSZ: TStringField;
    CDSet_BackInUNT: TStringField;
    CDSet_BackInACCT_CD: TStringField;
    CDSet_BackInQTY: TBCDField;
    CDSet_BackInAVE_PRC: TBCDField;
    CDSet_BackInSum_mony: TBCDField;
    CDSet_BackInStateFlag: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure combx_UseDeptClick(Sender: TObject);
    procedure combx_UseDept2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_Search1Click(Sender: TObject);
    procedure bbt_Select2Click(Sender: TObject);
    procedure dtp_DteChange(Sender: TObject);
    procedure dbgd_BackInColExit(Sender: TObject);
    procedure DBSumList_MonySumListChanged(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_BackOutClick(Sender: TObject);
    procedure rbt_BackOutNoClick(Sender: TObject);
    procedure rbt_BackOutDeptClick(Sender: TObject);
    procedure rbt_BackOutDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rbt_BackOutNoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chbx_DateClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure bbt_BackSelectClick(Sender: TObject);
    procedure combx_UseDept2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgd_BackInKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_SeqChange(Sender: TObject);
    procedure bbt_OutDeleteClick(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure CDSet_UseOutCalcFields(DataSet: TDataSet);
    procedure CDSet_BackInAfterEdit(DataSet: TDataSet);
    procedure CDSet_BackInCalcFields(DataSet: TDataSet);
    procedure CDSet_BackInAfterOpen(DataSet: TDataSet);
    procedure CDSet_BackInBeforeDelete(DataSet: TDataSet);
  private
     sNewDte, sOldDte : String;
     SearchTag : Integer;
     DateChangeTag : Integer;  // 불출번호생성시에는 날짜 수정가능하지만, 일단생성되면 날짜변경 불가능 위한 태그

     LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,QTY_MINUS, MONY_MINUS,AVE_PRC,MONY,StateFlag,ACCT_CD : Variant;

     ROW_CNT,USE_CLS,USE_DEPT_CD,USE_YR,USE_SEQ,MGT_CLS,MGT_DEPT_CD,MGT_YR,I_SLP_CLS,
     I_DEPT_CD,I_YR,SUB_DOC_NO_USE,SUB_DOC_NO_MGT,BDTE,TOT_MONY,MTR_CNT,ID,USER_DATE,
     FIS_DTE, YR_MON , MGT_SEQ, TOUT_NO_noseq, TOUT_NO, DTE, TOUT_CLS_CD, SUB_NO_MGT_NoSeq, BACK_RSN: String;

     procedure StringGridInit;
     procedure StaticTextInit;
     procedure GetAvePrc;
     procedure QtyByAvePrc;
     procedure VariantCreate(ROW_CNT : Integer);
     function  SetVariantData(DataSet : TADOQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
     function  ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기

    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4103S0: TGE4103S0;

implementation

uses DBT1, DBT0, ge1_t_06_c, GeFunc, GEWait, GE4103T1;


{$R *.DFM}



procedure TGE4103S0.GetAvePrc;
begin
  // 이동평균단가구하는 루틴...
   with CDSet_BackIn do
   begin
       if not Active then exit;
       CDSet_GetAvePrc.Active := False;
       CDSet_GetAvePrc.SQL.Clear;
       CDSet_GetAvePrc.SQL.Text := ' Select A.OCC_DTE                A_OCC_DTE,             '
                                 + '       isnull(A.T_STCK,  0 )     A_T_STCK,              '
                                 + '       isnull(A.T_STCK_MONY, 0)  A_T_STCK_MONY,         '
                                 + '       isnull(A.AVE_PRC,0)       A_AVE_PRC              '
                                 + '  from GEMAVPRT A                                       '
                                 + ' Where A.ASSET_CLS = :I_ASSET_CLS                       '
                                 + '   And A.MTR_CD    = :I_MTR_CD                          '
                                 + '   And A.MTR_SUBCD = :I_MTR_SUBCD                       '
                                 + '   And A.OCC_DTE   = (Select max(AA.OCC_DTE)            '
                                 + '                       from  GEMAVPRT AA                '
                                 + '                      where  AA.ASSET_CLS = A.ASSET_CLS '
                                 + '                        And  AA.MTR_CD    = A.MTR_CD    '
                                 + '                        And  AA.MTR_SUBCD = A.MTR_SUBCD '
                                 + '                        And  AA.OCC_DTE  <= :I_OCC_DTE) ';
       with CDSet_GetAvePrc.Parameters do
       begin
         ParamByName('I_ASSET_CLS').Value := CDSet_BackIn.FieldByName('ASSET_CLS').Value;
         ParamByName('I_MTR_CD').Value    := CDSet_BackIn.FieldByName('MTR_CD').Value;
         ParamByName('I_MTR_SUBCD').Value := CDSet_BackIn.FieldByName('MTR_SUBCD').Value;
         ParamByName('I_OCC_DTE').Value   := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
       end;
       CDSet_GetAvePrc.Active := True;
       CDSet_BackIn.Edit;
       if CDSet_GetAvePrc.RecordCount = 0 then
         dbgd_BackIn.Fields[5].Value := 0
       else
         dbgd_BackIn.Fields[5].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').Value ; //이동평균단가 셋팅
   end;

end;

// 조회시 불출수량*이동평균단가 결과를 불출금액란에 셋팅하는 루틴..
procedure TGE4103S0.QtyByAvePrc;
begin
  with CDSet_BackIn do
  begin
    if not(Active) then exit;
    First;
    while not EOF do
    begin
      Edit;
      dbgd_BackIn.Fields[6].AsFloat := round(dbgd_BackIn.Fields[4].AsFloat * dbgd_BackIn.Fields[5].AsFloat);
      Next;
    end;
  end;
end;

procedure TGE4103S0.StaticTextInit;
begin
 stx_MgtDeptNm.Caption := '' ;
 stx_UseDept.Caption   := '' ;
 stx_UseDeptNm.Caption := '' ;
 stx_BackRsn.Caption   := '' ;
 stx_BackRsnCd.Caption   := '' ;
end;

procedure TGE4103S0.StringGridInit;
var
   i : Integer;
begin
   with sgd_BackIn, CDSet_BackIn do
   begin
     for i := 1 to (RowCount) do
     begin
      Cells[0,i] := '0';
      Cells[1,i] := '0';
     end;

     DisableControls;
     RowCount := CDSet_BackIn.RecordCount + 2;
     First;
     for i := 1 to (RecordCount) do
     begin
      Cells[0,i] := FieldByName('QTY').Value;
      Cells[1,i] := FieldByName('Sum_mony').Value;
      Next;
     end;
     EnableControls;
   end;
end;

procedure TGE4103S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4103S0 := nil;
end;

procedure TGE4103S0.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TGE4103S0.combx_UseDeptClick(Sender: TObject);
begin
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_UseDept.Text;
    CDSet_Eqal.Active := True;
    stx_UseDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
end;

procedure TGE4103S0.combx_UseDept2Click(Sender: TObject);
begin
   stx_UseDeptNm2.Caption := GetDeptNm(combx_UseDept2.Text);
end;

procedure TGE4103S0.FormCreate(Sender: TObject);
begin
  ShowWait(4);
  Application.ProcessMessages;

  dtp_Dte.Date := Date;
  dtp_BackOutFrom.Date := Date;
  dtp_BackOutTo.Date   := Date;
  DateChangeTag := 0 ;

  with DM1.CDSet_Dept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_UseDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 청구부서
      combx_UseDept2.Items.Add(FieldbyName('DEPT_CD').AsString);  // 청구번호의 부서코드
      Next;
    end;
  end;

  CDSet_BackRsn.Close;
  CDSet_BackRsn.Open;

  HideWait;
end;

procedure TGE4103S0.bbt_Search1Click(Sender: TObject);
begin

  if TBitBtn(Sender).Name = 'bbt_Select1' then
  begin
    ShowWait(1);
    Application.ProcessMessages;
  end;
  if stx_MgtDept.Caption = '' then
  begin
    MessageDlg('수신부서를 입력하십시요!!', mtWarning, [mbOK],0);
    if TBitBtn(Sender).Name = 'bbt_Select1' then
       HideWait;
    exit;
  end;


  with CDSet_UseOut do
  begin
    Active := False;
    SQL.Clear  ;
    SQL.Text := ' select A.TOUT_CLS       A_TOUT_CLS     ,                 '
              + '        A.DEPT_CD        A_DEPT_CD      ,                 '
              + '        D.DEPT_NM        D_DEPT_NM      ,                 '
              + '        A.YR             A_YR           ,                 '
              + '        A.SEQ            A_SEQ          ,                 '
              + '        A.RECE_DEPT_CD   A_RECE_DEPT_CD ,                 '
              + '        A.TOUT_DTE       A_TOUT_DTE     ,                 '
              + '        A.BACK_RSN       A_BACK_RSN     ,                 '
              + '        A.MTR_CNT        A_MTR_CNT      ,                 '
              + '        B.LINE_NO        B_LINE_NO      ,                 '
              + '        B.ASSET_CLS      B_ASSET_CLS    ,                 '
              + '        B.MTR_CD         B_MTR_CD       ,                 '
              + '        B.MTR_SUBCD      B_MTR_SUBCD    ,                 '
              + '        C.MTR_NM_KOR     C_MTR_NM_KOR   ,                 '
              + '        C.SZ             C_SZ           ,                 '
              + '        C.UNT            C_UNT                            '
              + '   from GEUSDOCT A, GEUSDODT B, GEMTCDIT C, CCDEPART D    '
              + '  Where A.TOUT_CLS     = B.TOUT_CLS                       '
              + '    And A.DEPT_CD      = B.DEPT_CD                        '
              + '    And A.YR           = B.YR                             '
              + '    And A.SEQ          = B.SEQ                            '
              + '    And B.ASSET_CLS    = C.ASSET_CLS                      '
              + '    And B.MTR_CD       = C.MTR_CD                         '
              + '    And B.MTR_SUBCD    = C.MTR_SUBCD                      '
              + '    And C.BUY_REQ_YN   = ''Y''                            '
              + '    And A.DEPT_CD      = D.DEPT_CD                        '
              + '    And A.BACK_YN      = ''N''                            '
              + '    And A.TOUT_CLS     = ''C''                            '
              + '    And B.LINE_NO      = (Select Min(BB.LINE_NO)          '
              + '                            From  GEUSDODT BB             '
              + '                           Where B.TOUT_CLS = BB.TOUT_CLS '
              + '                             And  B.DEPT_CD = BB.DEPT_CD  '
              + '                             And  B.YR      = BB.YR       '
              + '                             And  B.SEQ     = BB.SEQ )    '
              + '    And  A.RECE_DEPT_CD = :I_RECE_DEPT_CD                 ';

    if (rbt_BackOutNo.Checked) then   // 반납출고번호
    begin
       SQL.Add(  ' And A.TOUT_CLS = ''C'' '
               + ' And A.DEPT_CD = ''' + combx_UseDept.Text + ''''
               + ' And A.YR      = ''' + ed_BackOutYr.Text  + ''''
               + ' And A.SEQ    >= ' + ed_BackOutSeq.Text
               + ' And A.SEQ    <=  99999' );
    end
    else if (rbt_BackOutDept.Checked) then  // 반납요청부서
    begin
       SQL.Add(  ' And A.DEPT_CD = ''' + combx_UseDept2.Text+ '''' );
    end;

    if (chbx_Date.Checked) then // 반납일자
    begin
        SQL.Add( ' And A.TOUT_DTE >= ''' + FormatDateTime('YYYY-MM-DD',dtp_BackOutFrom.Date) + ''''
               + ' And A.TOUT_DTE <= ''' + FormatDateTime('YYYY-MM-DD',dtp_BackOutTo.Date)   + '''') ;
    end;

    SQL.Add( ' order by A.SEQ' );

    Parameters.ParamByName('I_RECE_DEPT_CD').Value := stx_MgtDept.Caption;
    
    Active := True;
    if TBitBtn(Sender).Name = 'bbt_Select1' then
       HideWait;

    if RecordCount < 1 then
    begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
  end;

end;

procedure TGE4103S0.bbt_Select2Click(Sender: TObject);
begin
  if TBitBtn(Sender).Name = 'bbt_Select2' then
  begin
    ShowWait(1);
    Application.ProcessMessages;
  end;
  stx_SumMony.Caption := '0';

  StaticTextInit;
  Bbt_Delete.Visible := True;

  with CDSet_BackIn do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' select A.PUTIN_CLS            CLS,         '
              + '        A.DEPT_CD              MGT_DEPT,    '
              + '        A.YR                   YR,          '
              + '        A.SEQ                  SEQ,         '
              + '        A.LINE_NO              LINE_NO,     '
              + '        A.ASSET_CLS            ASSET_CLS,   '
              + '        A.MTR_CD               MTR_CD,      '
              + '        A.MTR_SUBCD            MTR_SUBCD,   '
              + '        C.MTR_NM_KOR           MTR_NM_KOR,  '
              + '        C.SZ                   SZ,          '
              + '        C.UNT                  UNT,         '
              + '        C.ACCT_CD              ACCT_CD,     '
              + '        B.SEND_DEPT_CD         USE_DEPT,    '
              + '        B.PUTIN_DTE            DTE,         '
              + '        B.BACK_RSN             BACK_RSN,    '
              + '        B.MTR_CNT              MTR_CNT,     '
              + '        isnull(A.QTY,0)        QTY,         '
              + '        isnull(A.PRC,0)        AVE_PRC,     '
              + '        isnull(A.PUTIN_MONY,0) Sum_mony,    '
              + '        '' ''                  StateFlag    '
              + '   from GEMDPIDT A, GEMDPICT B, GEMTCDIT C  '
              + '  Where A.PUTIN_CLS    = B.PUTIN_CLS        '
              + '    And A.DEPT_CD      = B.DEPT_CD          '
              + '    And A.YR           = B.YR               '
              + '    And A.SEQ          = B.SEQ              '
              + '    And A.ASSET_CLS    = C.ASSET_CLS        '
              + '    And A.MTR_CD       = C.MTR_CD           '
              + '    And A.MTR_SUBCD    = C.MTR_SUBCD        '
              + '    And C.BUY_REQ_YN   = ''Y''              '
              + '    And A.PUTIN_CLS    = ''C''              '
              + '    And A.DEPT_CD      = :I_DEPT_CD         '
              + '    And A.YR           = :I_YR              '
              + '    And A.SEQ          = :I_SEQ             ';

    Parameters.ParamByName('I_DEPT_CD').value := ed_Dept.Text;
    Parameters.ParamByName('I_YR').value      := ed_Yr.Text;
    Parameters.ParamByName('I_SEQ').value     := StrToIntDef(ed_Seq.Text,0);

    Active := True;
    if TBitBtn(Sender).Name = 'bbt_Select2' then
       HideWait;

    if RecordCount < 1 then
    begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      ed_Seq.SelectAll;
      ed_Seq.SetFocus;
      exit;
    end;

    stx_UseDept.Caption   := FieldByName('USE_DEPT').AsString;
    if stx_UseDept.Caption <> '' then
      stx_UseDeptNm.Caption := GetDeptNm(stx_UseDept.Caption);
    stx_BackRsn.Caption   := FieldByName('LuBackRsn').AsString;
    stx_BackRsnCd.Caption := FieldByName('BACK_RSN').AsString;

    bbt_BackOut.Enabled := True;
 end;

  SearchTag := 1;
  stx_MtrCnt.Caption  := IntToStr(CDSet_BackIn.RecordCount);
//  stx_SumMony.Caption := format('%m',[GetTotal]);  // 합계금액
  stx_MgtDeptNm.Caption := GetDeptNm(ed_Dept.Text);

  dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
  QtyByAvePrc;           // 불출수량*이동평균단가 결과를 불출금액란에 셋팅하는 루틴.
  StringGridInit;        // 불출수량과 계산된 불출금액을 셋팅함
  FlagClear(CDSet_BackIn, 'StateFlag'); // 이동평균단가셋팅작업때문에 생긴 'E'를 제거하는 루틴.
  DateChangeTag := 1 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.

end;

procedure TGE4103S0.dtp_DteChange(Sender: TObject);
var
  TempMark : TBookMark;
begin
  sNewDte := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);

  ShowWait(8);   //'이동평균단가를 재계산하고 있습니다.'
  Application.ProcessMessages;

  // 이동평균단가구하는 루틴...
   with CDSet_BackIn do
   begin
     if not Active then exit;
     DisableControls;
     TempMark := GetBookMark;
     First;
     while not EOF do
     begin
{별도의 데이터셋 오픈하던것을  GetAvePrc와 중복되므로 프로시져를 호출하게 변경
       CDSet_GetAvePrc.Active := False;
       with EP_GetAvePrc.SelectRPC.Params do
       begin
         ParamByName('I_ASSET_CLS').Value := CDSet_BackIn.FieldByName('ASSET_CLS').AsString;
         ParamByName('I_MTR_CD').Value    := CDSet_BackIn.FieldByName('MTR_CD').AsString;
         ParamByName('I_MTR_SUBCD').Value := CDSet_BackIn.FieldByName('MTR_SUBCD').AsString;
         ParamByName('I_OCC_DTE').Value   := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
       end;
       CDSet_GetAvePrc.Active := True;
       CDSet_BackIn.Edit;
       dbgd_BackIn.Fields[5].Value := CDSet_GetAvePrc.FieldByName('A_AVE_PRC').Value ;
}
       GetAvePrc;  //구한 이동평균단가*불출수량을 불출금액란에 셋팅하는 루틴       
       dbgd_BackIn.Fields[6].Value := dbgd_BackIn.Fields[4].AsFloat * dbgd_BackIn.Fields[5].AsFloat; // 금액 =수량*이동평균단가
       Next;
     end;
     GotoBookmark(TempMark);
     FreeBookmark(TempMark);
     EnableControls;
   end;
   HideWait;
end;

procedure TGE4103S0.dbgd_BackInColExit(Sender: TObject);
begin
  if CDSet_BackIn.State = dsBrowse then
  begin
     if dbgd_BackIn.SelectedIndex = 6 then
     begin
       if not(CDSet_BackIn.EOF) then
       begin
         SendMessage(dbgd_BackIn.handle, WM_KEYDOWN, VK_HOME,1);
       end
       else Abort;
     end;
     exit;
   end;

  case dbgd_BackIn.SelectedIndex of
    4 : if dbgd_BackIn.Fields[4].Value <> 0 then
        begin // 합계 = 수량 * 이동평균단가
          GetAvePrc; // 이동평균단가 셋팅을 위하여....
          dbgd_BackIn.Fields[6].Value := FloatToStr(round(dbgd_BackIn.Fields[4].AsFloat * dbgd_BackIn.Fields[5].AsFloat));
        end
        else begin
          MessageDlg(''''+'0'+''''+' 이 아닌 수량을 입력하세요.!!', mtWarning, [mbOK],0);
          SendMessage(dbgd_BackIn.handle, WM_KEYDOWN, VK_Right,1);
          PostMessage(dbgd_BackIn.Handle, WM_KeyDown, Vk_Left,0);
        end;
  end; // case ends....

end;

procedure TGE4103S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_BackIn.Active) then exit;

  stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption := IntToStr(CDSet_BackIn.RecordCount);

end;

procedure TGE4103S0.bbt_DeleteClick(Sender: TObject);
var
  rv, row : LongInt;
begin
   if EndDayCheck(EndDay(ed_Dept.Text,FormatDateTime('YYYY-MM-DD',Date)), dtp_Dte.Date) then exit; // 마감일 채크
   if (Trim(ed_Seq.Text)= '') then
   begin
     MessageDlg('삭제할 반납번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;
   if CDSet_BackIn.RecordCount = 0 then Exit;

   ReadyToGo('N'); // 불출지시번호를 삭제함을 나타내는 flag(-'N')표시

   //삭제여부를 재확인한다.
   if MessageDlg('반납입고번호를 삭제하시면 동시실행된 반납출고번호도 삭제됩니다.'+#13+#13+'계속하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
      rv := ge1_t_06_049(ROW_CNT, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ, MGT_CLS,
                         MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                         MTR_SUBCD, QTY, AVE_PRC, MONY, StateFlag, ACCT_CD,
                         SUB_DOC_NO_USE, SUB_DOC_NO_MGT, BDTE, TOT_MONY,
                         MTR_CNT, ID, USER_DATE, FIS_DTE, YR_MON);


     if rv <= 0 then
        MessageDlg('반납입고번호 삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
     else
     begin
       row := ge1_t_06_051(ROW_CNT, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ, MGT_CLS,
                           MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                           MTR_SUBCD, QTY, AVE_PRC, MONY, StateFlag, ACCT_CD, SUB_DOC_NO_USE, SUB_DOC_NO_MGT,
                           BDTE, TOT_MONY, MTR_CNT, ID, USER_DATE, FIS_DTE, YR_MON, TOUT_CLS_CD, SUB_NO_MGT_NoSeq);


       if row <= 0 then
       begin
          MessageDlg('반납입고번호 삭제는 성공했으나'+#13+'#13'+'반납출고번호 삭제중 에러가 발생했습니다.' +#13+#13+'출고번호삭제버튼을 클릭하여 다시 시도하십시요 !!', mtError, [mbOK],0);
          bbt_OutDelete.Enabled := True;
          Exit;
       end
       else begin
         MessageDlg('성공적으로 삭제되었습니다.!!', mtInformation, [mbOK],0);
         StringGridInit;
         DateChangeTag := 0 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
         dtp_Dte.Enabled := True;
         ed_Seq.Text := '';
       end;
     end;
   end;
end;

procedure TGE4103S0.VariantCreate(ROW_CNT : Integer);
begin
   LINE_NO       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ASSET_CLS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_CD        := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MTR_SUBCD     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY           := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   QTY_MINUS     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MONY          := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   MONY_MINUS    := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   StateFlag     := VarArrayCreate([0, ROW_CNT -1], VarOleStr);
   ACCT_CD       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);    // 불출전표
   AVE_PRC       := VarArrayCreate([0, ROW_CNT -1], VarOleStr);    // 불출전표
end;

function TGE4103S0.SetVariantData(DataSet : TAdoQuery; ROW_CNT : Integer ; SingleDelete : String): Boolean;
var
   i, j : Integer;
begin
   Result := False;

   with DataSet do
   begin
     DisableControls;
     if SingleDelete = 'N' then  First;

      i := 0;
      for j := 0 to RecordCount -1 do
      begin
        LINE_NO[i]       := FieldByName('LINE_NO').AsInteger;
        ASSET_CLS[i]     := FieldByName('ASSET_CLS').AsString;
        MTR_CD[i]        := FieldByName('MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('MTR_SUBCD').AsString;
          case SearchTag of
            0 : begin
                  if FieldByName('QTY').AsString = '0' then
                  begin
                    MessageDlg(''''+'0'+''''+' 이 아닌 수량을 입력하세요.!!', mtWarning, [mbOK],0);
                    Result := False;
                    EnableControls;
                    exit;
                  end;
                  QTY[i]         := FieldByName('QTY').AsString;
                  QTY_MINUS[i]   := '0';
                  MONY[i]        := FieldByName('Sum_mony').AsString;
                  MONY_MINUS[i]  := '0';
                end;
            1 : begin
                  { 수량 수정여부 체크....(불출수량-처음불출수량 <>= 0 ?? }
                  if (FieldByName('QTY').AsFloat - StrToFloat(sgd_BackIn.Cells[0,i+1])) = 0 then // 수정이 안된경우..
                  begin
                     QTY[i] := FieldByName('QTY').AsString;
                     QTY_MINUS[i] := '0';
                  end
                  else        // 수량이 수정이 된경우
                  begin
                     QTY_MINUS[i] := FloatToStr(FieldByName('QTY').AsFloat - StrToFloat(sgd_BackIn.Cells[0,i+1]));
                     QTY[i] := FloatToStr(StrToFloat(QTY_MINUS[i])+ StrToFloat(sgd_BackIn.Cells[0,i+1]));
                  end;

                  if (FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_BackIn.Cells[1,i+1])) = 0 then
                  begin
                     MONY[i]  := FieldByName('Sum_mony').AsString;
                     MONY_MINUS[i]  := '0';
                  end
                  else
                  begin
                     MONY_MINUS[i]  := FloatToStr(FieldByName('Sum_mony').AsFloat - StrToFloat(sgd_BackIn.Cells[1,i+1]));
                     MONY[i]  := FloatToStr(StrToFloat(MONY_MINUS[i])+ StrToFloat(sgd_BackIn.Cells[1,i+1]));
                  end;
                end;
          end;
        StateFlag[i]     := 'E'; //FieldByName('StateFlag').AsString;
        ACCT_CD[i]       := FieldByName('ACCT_CD').AsString;
        AVE_PRC[i]       := dbgd_BackIn.Fields[5].Value;
        if singleDelete = 'N' then
           Next
        else begin
          EnableControls;
          exit;
        end;
        inc(i);
      end;
      EnableControls;
      Result := True;
   end;
end;

function TGE4103S0.ReadyToGo(SingleDelete:String): Boolean; // true 그냥 Exit 했을때 if singleDelete = 'y' then 한줄 지우기
var                                                                                // else 입고지시번호 홀랑 지우기
   YNum : Integer;
begin
    Result := True;
    with CDSet_BackIn do
    begin
      if RecordCount = 0 then exit;
      if SingleDelete <>'Y' then  // 반납입고번호삭제 및  SEQ 생성 , 수정
      begin
        First;
        ROW_CNT       := stx_MtrCnt.Caption ; // 물품건수와 동일함.(즉, 선택된 물품의 갯수= row_cnt)
      end else ROW_CNT  := '1' ; // singleDelete인 경우

      if (ROW_CNT = '0') then
      begin
        MessageDlg('불출할 물품을 선택하십시요!!', mtWarning, [mbOK],0);
        exit;
      end;

      USE_CLS       := 'C' ;                      // 사용부서 불출테이블 Update용
      USE_DEPT_CD   := CDSet_UseOut.FieldByName('A_DEPT_CD').AsString ;      // 사용부서 불출테이블 Update용
      USE_YR        := CDSet_UseOut.FieldByName('A_YR').AsString ;         // 사용부서 불출테이블 Update용
      USE_SEQ       := CDSet_UseOut.FieldByName('A_SEQ').AsString;       // 사용부서 불출테이블 Update용
      MGT_CLS       := 'C';
      MGT_DEPT_CD   := FieldByName('MGT_DEPT').AsString;
      MGT_YR        := FieldByName('YR').AsString;
      I_SLP_CLS     := MGT_CLS;
      I_DEPT_CD     := MGT_DEPT_CD;
      I_YR          := MGT_YR;
      MGT_SEQ       := ed_Seq.Text;

      VariantCreate(StrToInt(ROW_CNT));

      DTE           := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date);
      SUB_DOC_NO_USE  := USE_CLS + ConCatDept(USE_DEPT_CD) + USE_YR + USE_SEQ;
      SUB_DOC_NO_MGT  := MGT_CLS + ConCatDept(MGT_DEPT_CD) + MGT_YR + MGT_SEQ;
      SUB_NO_MGT_NoSeq:= MGT_CLS + ConCatDept(MGT_DEPT_CD) + MGT_YR;
      BDTE            := DTE;
      MTR_CNT         := stx_MtrCnt.Caption;
      TOT_MONY        := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
      ID              := s_UserId;
      USER_DATE       := FormatDateTime('YYYY-MM-DD',Date);
      TOUT_CLS_CD     := '5';// 반납불출(사용부서로 ...)
      FIS_DTE         := copy(DTE,1,4)+copy(DTE,6,2)+copy(DTE,9,2);  // 불출전표
      YR_MON          := Copy(DTE,1,7);                              // 물품재고현황일통계테이블->32일자 월통계 Update하기 위함
      BACK_RSN        := stx_BackRsnCd.Caption;
      if not(SetVariantData(CDSet_BackIn, StrToInt(ROW_CNT),SingleDelete)) then exit;
    end; // with cdset end...

    Result := False;
end;

procedure TGE4103S0.bbt_SaveClick(Sender: TObject);
var
  rv : integer;
begin
    if EndDayCheck(EndDay(ed_Dept.Text,FormatDateTime('YYYY-MM-DD',Date)), dtp_Dte.Date) then exit; // 마감일 채크
    if not(CDSet_BackIn.Active) then exit;
    if ReadyToGo('N') then Exit;

   // 기존 SEQ 수정, 삭제, 업데이트...
    if ed_Seq.Text <> '' then
    begin
      ShowWait(2);
      Application.ProcessMessages;

      rv := ge1_t_06_048(ROW_CNT, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ, MGT_CLS,
                         MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                         MTR_SUBCD, QTY, QTY_MINUS, AVE_PRC, MONY, MONY_MINUS,
                         StateFlag, ACCT_CD, SUB_DOC_NO_USE, SUB_DOC_NO_MGT,
                         BDTE, TOT_MONY, MTR_CNT, ID, USER_DATE, FIS_DTE, YR_MON);
      HideWait;


       if rv <= 0 then
         MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
       else if rv = 1 then
       begin
         MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
         bbt_Select2Click(Sender);// stringgrid 초기화
         bbt_BackOut.Enabled := True;
       end;
    end
    else  // 새로생성되는 SEQ....
    begin
      ShowWait(2);
      Application.ProcessMessages;

      rv := ge1_t_06_047(ROW_CNT, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ, MGT_CLS,
                         MGT_DEPT_CD, MGT_YR, I_SLP_CLS, I_DEPT_CD, I_YR,
                         LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, AVE_PRC,
                         MONY, StateFlag, ACCT_CD, SUB_DOC_NO_USE, SUB_DOC_NO_MGT,
                         BDTE, TOT_MONY, MTR_CNT, ID, USER_DATE, FIS_DTE, YR_MON, BACK_RSN);
      HideWait;


        if rv <= 0 then
          MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
        else
        begin
          MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
          ed_Seq.Text := IntToStr(rv); // 새로운 Seq 부여
          bbt_Select2Click(Sender);// stringgrid 초기화
          bbt_BackOut.Enabled := True;
        end;
    end;
end;

procedure TGE4103S0.bbt_BackOutClick(Sender: TObject);
var
   rv : Longint;
begin
  if (ed_Seq.Text = '') or (ed_Dept.Text= '') then
  begin
    MessageDlg('반납입고번호를 입력하십시요.!!', mtWarning, [mbOK],0);
    Exit;
  end;
  if ReadyToGo('N') then Exit;

  if MessageDlg('사용부서로 반납불출을 실행하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
  begin
      if not((stx_BackRsnCd.Caption = '1') or (stx_BackRsnCd.Caption = '2')) then
      begin
        MessageDlg('조제잉여 또는 병동잉여인 경우에만 반품출고 동시실행이 가능합니다.'
                    +#13+#13+'반납사유를 확인하십시요!!', mtWarning, [mbOK],0);
        Exit;
      end;

      ShowWait(2);
      Application.ProcessMessages;

      rv := ge1_t_06_050(ROW_CNT, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ, MGT_CLS,
                         MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                         MTR_SUBCD, QTY, AVE_PRC, MONY, StateFlag, ACCT_CD, SUB_DOC_NO_USE, SUB_DOC_NO_MGT,
                         BDTE, TOT_MONY, MTR_CNT, ID, USER_DATE, FIS_DTE, YR_MON, TOUT_CLS_CD, SUB_NO_MGT_NoSeq, BACK_RSN);
      HideWait;


      if rv <= 0 then
      begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
        bbt_BackOut.Enabled := True;
      end
      else if rv = 1 then
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        bbt_Select2Click(Sender);// stringgrid 초기화
        bbt_BackOut.Enabled := False;
      end;
  end;
end;

procedure TGE4103S0.rbt_BackOutNoClick(Sender: TObject);
begin
  combx_UseDept.SelectAll;
  combx_UseDept.SetFocus;
end;

procedure TGE4103S0.rbt_BackOutDeptClick(Sender: TObject);
begin
  combx_UseDept2.SelectAll;
  combx_UseDept2.SetFocus;
end;

procedure TGE4103S0.rbt_BackOutDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_ESCAPE then
     rbt_BackOutDept.Checked := False;

end;

procedure TGE4103S0.rbt_BackOutNoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_ESCAPE then
     rbt_BackOutNo.Checked := False;
end;

procedure TGE4103S0.chbx_DateClick(Sender: TObject);
begin
  dtp_BackOutFrom.SetFocus;
end;

procedure TGE4103S0.FormShow(Sender: TObject);
begin
  ed_Dept.Text := GetDept(s_UserId);  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  stx_MgtDeptNm.Caption := GetDept(s_UserId);
  PageControl1.ActivePage := TabSheet2;
  ed_Yr.Text := Copy(FormatDateTime('YYYY-MM-DD',dtp_Dte.Date),1,4);
  ed_BackOutYr.Text := Copy(FormatDateTime('YYYY-MM-DD',dtp_Dte.Date),1,4);
  dtp_Dte.Date := Date;

  rbt_BackOutNo.Checked := True;
end;

procedure TGE4103S0.ed_DeptChange(Sender: TObject);
begin
   stx_MgtDept.Caption := ed_Dept.Text;
end;

procedure TGE4103S0.bbt_BackSelectClick(Sender: TObject);
begin
  StaticTextInit;
  Bbt_Delete.Visible := False;

  if not(CDSet_UseOut.Active) then exit;

  if CDSet_UseOut.RecordCount < 1 then
  begin
    MessageDlg('전송할 자료가 없습니다.!!', mtInformation, [mbOK],0);
    exit;
  end;

  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_BackIn do
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' select A.TOUT_CLS               CLS,         '
              + '        A.DEPT_CD                USE_DEPT,    '
              + '        A.YR                     YR,          '
              + '        A.SEQ                    SEQ,         '
              + '        A.LINE_NO                LINE_NO,     '
              + '        A.ASSET_CLS              ASSET_CLS,   '
              + '        A.MTR_CD                 MTR_CD,      '
              + '        A.MTR_SUBCD              MTR_SUBCD,   '
              + '        B.BACK_RSN               BACK_RSN,    '
              + '        B.RECE_DEPT_CD           MGT_DEPT,    '
              + '        B.MTR_CNT                MTR_CNT,     '
              + '        B.TOUT_DTE               DTE,         '
              + '        C.MTR_NM_KOR             MTR_NM_KOR,  '
              + '        C.SZ                     SZ,          '
              + '        C.UNT                    UNT,         '
              + '        C.ACCT_CD                ACCT_CD,     '
              + '        isnull(A.QTY,0)          QTY,         '
              + '        convert(numeric(19,5),0) AVE_PRC,     '
              + '        convert(numeric(16,2),0) Sum_mony,    '
              + '        '' '' StateFlag                       '
              + '   from GEUSDODT A, GEUSDOCT B, GEMTCDIT C    '
              + '  Where A.ASSET_CLS    = C.ASSET_CLS          '
              + '    And A.MTR_CD       = C.MTR_CD             '
              + '    And A.MTR_SUBCD    = C.MTR_SUBCD          '
              + '    And C.BUY_REQ_YN   = ''Y''                '
              + '    And A.TOUT_CLS     = B.TOUT_CLS           '
              + '    And A.DEPT_CD      = B.DEPT_CD            '
              + '    And A.YR           = B.YR                 '
              + '    And A.SEQ          = B.SEQ                '
              + '    And A.TOUT_CLS     = ''C''                '
              + '    And A.DEPT_CD      =:I_DEPT_CD            '
              + '    And A.YR           =:I_YR                 '
              + '    And A.SEQ          =:I_SEQ                ';


    Parameters.ParamByName('I_DEPT_CD').value := CDSet_UseOut.FieldByName('A_DEPT_CD').AsString;
    Parameters.ParamByName('I_YR').value      := CDSet_UseOut.FieldByName('A_YR').AsString;
    Parameters.ParamByName('I_SEQ').value     := CDSet_UseOut.FieldByName('A_SEQ').AsInteger;

    Active := True;

    if RecordCount < 1 then
    begin
      HideWait;
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;

    end;

    stx_MgtDeptNm.Caption := GetDeptNm(stx_MgtDept.Caption); // in 등록(2)
    stx_UseDept.Caption   := FieldByName('USE_DEPT').AsString;
    stx_UseDeptNm.Caption := GetDeptNm(stx_UseDept.Caption);
    stx_BackRsn.Caption   := FieldByName('LuBackRsn').AsString;
    stx_BackRsnCd.Caption   := FieldByName('BACK_RSN').AsString;
  end;

  SearchTag := 0;
  StringGridInit;
  PageControl1.ActivePage := TabSheet3;
  HideWait;
  dtp_DteChange(Sender); // 이동평균단가 셋팅을 위하여....
  StringGridInit;  //  이동평균단가*수량 결과를 셋팅함...
  DateChangeTag := 0 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
  dtp_Dte.Enabled := True;
  ed_Seq.Text := '';

end;

procedure TGE4103S0.combx_UseDept2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then stx_UseDeptNm2.Caption := GetDeptNm(combx_UseDept2.Text);
end;

procedure TGE4103S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then stx_MgtDeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE4103S0.FormActivate(Sender: TObject);
begin
  if not(CDSet_BackRsn.Active) then CDSet_BackRsn.Open;
end;

procedure TGE4103S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then bbt_Select2Click(Sender);
end;

procedure TGE4103S0.dbgd_BackInKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then SendMessage(dbgd_BackIn.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE4103S0.ed_SeqChange(Sender: TObject);
begin
   bbt_BackOut.Enabled := (Trim(ed_Seq.Text) = '');
end;

procedure TGE4103S0.bbt_OutDeleteClick(Sender: TObject);
var rv : Longint;
begin
   if (Trim(ed_Seq.Text)= '') then
   begin
     MessageDlg('삭제할 반납번호를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;
   if CDSet_BackIn.RecordCount = 0 then Exit;

   ReadyToGo('N'); // 불출지시번호를 삭제함을 나타내는 flag(-'N')표시

   rv := ge1_t_06_051(ROW_CNT, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ, MGT_CLS,
                       MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO, ASSET_CLS, MTR_CD,
                       MTR_SUBCD, QTY, AVE_PRC, MONY, StateFlag, ACCT_CD, SUB_DOC_NO_USE, SUB_DOC_NO_MGT,
                       BDTE, TOT_MONY, MTR_CNT, ID, USER_DATE, FIS_DTE, YR_MON, TOUT_CLS_CD, SUB_NO_MGT_NoSeq);



   if rv <= 0 then
      MessageDlg('반납출고번호 삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
   else
   begin
      MessageDlg('성공적으로 삭제되었습니다.!!', mtInformation, [mbOK],0);
      StringGridInit;
      DateChangeTag := 0 ; // 불출번호를 생성할때는 날짜입력가능, but 조회시에는 날짜수정불가능.
      dtp_Dte.Enabled := True;
      ed_Seq.Text := '';
      bbt_OutDelete.Enabled := False;
   end;

end;

procedure TGE4103S0.Bbt_PreviewClick(Sender: TObject);
begin
   if GE4103S1 = nil then
      Application.CreateForm(TGE4103S1, GE4103S1)
   else
      BringWindowToTop(GE4103S1.Handle);
end;

procedure TGE4103S0.CDSet_UseOutCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
    // 반납불출번호
    FieldByName('CaBackOutNo').Value := FieldByName('A_TOUT_CLS').AsString + '-'
                                     +  FieldByName('A_DEPT_CD').AsString + '-'
                                     +  FieldByName('A_YR').AsString + '-'
                                     +  FieldByName('A_SEQ').AsString;
  end;
end;

procedure TGE4103S0.CDSet_BackInAfterEdit(DataSet: TDataSet);
begin
  CDSet_BackIn.FieldByName('StateFlag').Value := 'E' ;
end;

procedure TGE4103S0.CDSet_BackInCalcFields(DataSet: TDataSet);
begin
  With DataSet do
  begin
     // 물품코드
     FieldByName('CaMtrCd').Value := FieldByName('ASSET_CLS').AsString
                                  +  FieldByName('MTR_CD').AsString
                                  +  FieldByName('MTR_SUBCD').AsString;
  end;
end;

procedure TGE4103S0.CDSet_BackInAfterOpen(DataSet: TDataSet);
begin
   if (CDSet_BackIn.RecordCount <= 0) then
     exit;

   if CDSet_BackIn.FieldByName('DTE').AsString <> '' then      // 처음에 date 를 가져올때...
      dtp_Dte.Date := StrToDate(CDSet_BackIn.FieldByName('DTE').AsString);

    sOldDte := FormatDateTime('YYYY-MM-DD',dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.

end;

procedure TGE4103S0.CDSet_BackInBeforeDelete(DataSet: TDataSet);
begin
  if EndDayCheck(EndDay(ed_Dept.Text,FormatDateTime('YYYY-MM-DD',Date)), dtp_Dte.Date) then Abort; // 마감일 채크
end;

end.
