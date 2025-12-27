//----------------------------------------------------------------------------//
//  Form Id     : GE2101S0
//  Description : 구매요구관리 일반 계약 구매관리
//  Remark      : 물품코드조회=> (단가계약여부'N'인것을 query 해온다.
//                            => 자산관리부 일통계테이블과 조인.
//                정규구분= '2'(추가), 구매요구구분 = '1'(일반)으로 셋팅.
//                예산추산지출Table 도 Insert, Update, Delete 함.
//  DATE        :
//  AUTHOR      :  
//--------------------------------------------------------------------------------//
unit GE2101T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,     DBSumLst, ADODB, Variants;

type
  TGE2101S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Insert: TBitBtn;
    Bbt_Delete: TBitBtn;
    dbgd_ConAsk: TDBGrid;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    BitBtn6: TBitBtn;
    bbt_Print: TBitBtn;
    Bbt_Preview: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label9: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    StaticText1: TStaticText;
    stx_MtrCnt: TStaticText;
    Bbt_Search: TBitBtn;
    ed_Yr: TEdit;
    ed_Seq: TEdit;
    DS_OldQry: TDataSource;
    DBNavigator1: TDBNavigator;
    DBSumList_Mony: TDBSumList;
    stx_SumMony: TStaticText;
    dtp_Dte: TDateTimePicker;
    ed_BuyRsn: TEdit;
    Label13: TLabel;
    Combx_MgtDept: TComboBox;
    stx_Dept: TStaticText;
    stx_MgtDeptNm: TStaticText;
    ed_Dept: TEdit;
    Label5: TLabel;
    stx_AcptNo: TStaticText;
    Label10: TLabel;
    Label11: TLabel;
    stx_BudAgreNo: TStaticText;
    Label12: TLabel;
    dblcombx_hospi: TDBLookupComboBox;
    Label22: TLabel;
    Combobox1: TComboBox;
    Combx_MgtDeptnm: TComboBox;
    CDSet_OldQry: TADOQuery;
    CDSet_OldQryA_ASSET_CLS: TStringField;
    CDSet_OldQryA_MTR_CD: TStringField;
    CDSet_OldQryA_MTR_SUBCD: TStringField;
    CDSet_OldQryA_LINE_NO: TIntegerField;
    CDSet_OldQryA_DEPT_CD: TStringField;
    CDSet_OldQryB_DTE: TStringField;
    CDSet_OldQryA_REQ_DTE: TStringField;
    CDSet_OldQryA_MGT_CLS: TStringField;
    CDSet_OldQryB_BUY_REQ_RSN: TStringField;
    CDSet_OldQryB_TOT_MONY: TBCDField;
    CDSet_OldQryB_MTR_CNT: TIntegerField;
    CDSet_OldQryC_MTR_NM_KOR: TStringField;
    CDSet_OldQryC_MGT_DEPT: TStringField;
    CDSet_OldQryC_SZ: TStringField;
    CDSet_OldQryC_UNT: TStringField;
    CDSet_OldQryC_ACCT_CD: TStringField;
    CDSet_OldQryA_CASE_UNT: TStringField;
    CDSet_OldQryB_ACPTNO: TStringField;
    CDSet_OldQryB_BUD_AGRE_NO: TStringField;
    CDSet_OldQryA_CONV_QTY: TBCDField;
    CDSet_OldQryA_CURR_STCK_QTY: TBCDField;
    CDSet_OldQryA_REQ_QTY: TBCDField;
    CDSet_OldQryA_MAYB_PRC: TBCDField;
    CDSet_OldQryA_MONY: TBCDField;
    CDSet_OldQryStateFlag: TStringField;
    CDSet_OldQryB_HOSPI: TStringField;
    CDSet_OldQryB_BUD_SEQNO: TIntegerField;
    CDSet_Cloned: TADOQuery;
    CDSet_NewQry: TADOQuery;
    Bbt_Transmit: TBitBtn;
    Label14: TLabel;
    Label15: TLabel;
    Bbt_Cancel_Reason: TBitBtn;
    ed_Trans_Result: TEdit;
    ed_Cancel_Result: TEdit;
    bbt_EZ_Print: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure DBSumList_MonySumListChanged(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure Bbt_DeleteClick(Sender: TObject);
    procedure dtp_DteChange(Sender: TObject);
    procedure ed_BuyRsnExit(Sender: TObject);
    procedure ed_BuyRsnKeyPress(Sender: TObject; var Key: Char);
    procedure ed_SeqKeyPress(Sender: TObject; var Key: Char);
    procedure dbgd_ConAskColExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_DeptClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgd_ConAskKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_DeptChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure ed_DeptExit(Sender: TObject);
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_BuyRsnEnter(Sender: TObject);
    procedure dbgd_ConAskColEnter(Sender: TObject);
    procedure Combx_MgtDeptnmClick(Sender: TObject);
    procedure CDSet_OldQryAfterDelete(DataSet: TDataSet);
    procedure CDSet_OldQryAfterEdit(DataSet: TDataSet);
    procedure CDSet_OldQryAfterOpen(DataSet: TDataSet);
    procedure CDSet_OldQryBeforeCancel(DataSet: TDataSet);
    procedure CDSet_OldQryBeforeDelete(DataSet: TDataSet);
    procedure CDSet_OldQryBeforeInsert(DataSet: TDataSet);
    procedure CDSet_OldQryNewRecord(DataSet: TDataSet);
    procedure Bbt_TransmitClick(Sender: TObject); // flag 입력함..
    procedure Send_Check;
    procedure Bbt_Cancel_ReasonClick(Sender: TObject);
    procedure bbt_EZ_PrintClick(Sender: TObject);
    procedure CDSet_OldQryAfterClose(DataSet: TDataSet);
    procedure Combx_MgtDeptExit(Sender: TObject);
    procedure CDSet_OldQryBeforePost(DataSet: TDataSet);
  private
    procedure SetMoney;
    Function  SelectBud_sqlno(): String;
    function  selectCDSet_NewQry(aASSET_CLS, aMTR_CD, aMTR_SUBCD, aMGT_DEPT, aDTE : String) : Integer;
       { Private declarations }
  public
     sBuyReqRsn, sReqDept, sAssetCls, sAskDate, sNewDte, sOldDte, sSubCd : String;  // insert시 생기는 공백을 채우기위한 변수선언
     iRecCount : Integer;      // line_no 증가 위한 변수
     dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dStateFlag,dBUY_REQ_NO, dMONY : String;  // delete 함수를 위한 변수
     REQ_DTE : Variant; // 신청날짜를 담기위한 변수
     kind : String;     //전송 체크를 위한 변수
     ACPTNO, ACPT_DTE : String;   //전송시 접수번호 및 접수(전송) 날짜 변수
    hCallForm : THandle;     
    { Public declarations }
  end;

var
  GE2101S0: TGE2101S0;

implementation

uses GE8204T0, DBT1, DBT0, ge1_t_01_c, GeFunc, GEgValue, GEWait,
      GE2401B0, ge1_ez_module, GE2108T0;   //, GE2401T0, GE2401B0;

{$R *.DFM}

procedure TGE2101S0.SetMoney;
begin
   with CDSet_OldQry do
   begin
     if not Active then exit;

     DisableControls;
     First;
     while not EOF do
     begin
       Edit;
       dbgd_ConAsk.Columns.Items[10].Field.AsFloat := round(dbgd_ConAsk.Fields[8].AsFloat
                                                               * dbgd_ConAsk.Fields[9].AsFloat);
       Post;
       Next;
     end;
     EnableControls;
   end;
end;

function  TGE2101S0.selectCDSet_NewQry(aASSET_CLS, aMTR_CD, aMTR_SUBCD, aMGT_DEPT, aDTE : String) : Integer;
begin
   Result := 0;
   try
      with CDSet_NewQry do
      begin
         //ge1_d_01.sql geb_sel_GEBRDEST03:
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT                                                       '
                   + '           A.ASSET_CLS                    ASSET_CLS         , '
                   + '           A.MTR_CD                       MTR_CD            , '
                   + '           A.MTR_SUBCD                    MTR_SUBCD         , '
                   + '           A.MTR_NM_KOR                   MTR_NM_KOR        , '
                   + '           A.SZ                           SZ                , '
                   + '           A.UNT                          UNT               , '
                   + '           A.MGT_CLS||A.KIND||A.SAVE_CLS  MGT_CLS           , '
                   + '           A.CASE_UNT                     CASE_UNT          , '
                   + '           A.CONV_QTY                     CONV_QTY          , '
                   + '           A.PRC_CONT_YN                  PRC_CONT_YN       , '
                   + '           A.ACCT_CD                      ACCT_CD           , '
                   + '           A.LST_PRC                      LST_PRC           , '
                   + '           B.B_M_STCK_QTY                 CURR_STCK_QTY       '
                   + ' FROM    GEMTCDIT A                                           '
                   + '        ,GEMTSTDT B                                           '
                   + ' WHERE   A.ASSET_CLS   = B.ASSET_CLS                          '
                   + ' AND     A.MTR_CD      = B.MTR_CD                             '
                   + ' AND     A.MTR_SUBCD   = B.MTR_SUBCD                          '
                   + ' AND     A.ASSET_CLS   = :I_ASSET_CLS                         '
                   + ' AND     A.MTR_CD      = :I_MTR_CD                            '
                   + ' AND     A.MTR_SUBCD   = :I_MTR_SUBCD                         '
                   + ' AND     A.MGT_DEPT    = :I_MGT_DEPT                          '
                   + ' AND     A.BUY_REQ_YN  = ''Y''                                '
//                   + ' AND     A.MGT_CLS     = ''N''                                '
                   + ' AND     B.DTE         = (SELECT  Max(AA.DTE)                 '
                   + '                          FROM    GEMTSTDT  AA                '
                   + '                          WHERE   AA.ASSET_CLS  = A.ASSET_CLS '
                   + '                          AND     AA.MTR_CD     = A.MTR_CD    '
                   + '                          AND     AA.MTR_SUBCD  = A.MTR_SUBCD '
                   + '                          AND     AA.DTE       <= :I_DTE      '
                   + '                         )                                    ';

         Parameters.ParamByName('I_ASSET_CLS').value := aASSET_CLS;
         Parameters.ParamByName('I_MTR_CD').value    := aMTR_CD;
         Parameters.ParamByName('I_MTR_SUBCD').value := aMTR_SUBCD;
         Parameters.ParamByName('I_MGT_DEPT').value  := aMGT_DEPT;
         Parameters.ParamByName('I_DTE').value       := aDTE;
         Open;
         if RecordCount < 1 then // 물품코드가 일통계테이블에 존재 안한다면....
         begin
            Active := False;
            //ge1_d_01.sql geb_sel_GEBRDEST09
            SQL.Clear;
            SQL.Text := ' SELECT  convert(float,0.0)      CURR_STCK_QTY , '
                      + '         ASSET_CLS                             , '
                      + '         MTR_CD                                , '
                      + '         MTR_SUBCD                             , '
                      + '         MTR_NM_KOR                            , '
                      + '         SZ                                    , '
                      + '         UNT                                   , '
                      + '         ACCT_CD                               , '
                      + '         PRC_CONT_YN                           , '
                      + '         CASE_UNT                              , '
                      + '         MGT_CLS||KIND||SAVE_CLS MGT_CLS       , '
                      + '         LST_PRC                               , '
                      + '         CONV_QTY                                '
                      + ' FROM    GEMTCDIT                                '
                      + ' WHERE   BUY_REQ_YN   = ''Y''                    '
//                      + ' AND     MGT_CLS      = ''N''                    '
                      + ' AND     ASSET_CLS    = :I_ASSET_CLS             '
                      + ' AND     MTR_CD       = :I_MTR_CD                '
                      + ' AND     MTR_SUBCD    = :I_MTR_SUBCD             '
                      + ' AND     MGT_DEPT     = :I_MGT_DEPT              ';

            Parameters.ParamByName('I_ASSET_CLS').value := aASSET_CLS;
            Parameters.ParamByName('I_MTR_CD').value    := aMTR_CD;
            Parameters.ParamByName('I_MTR_SUBCD').value := aMTR_SUBCD;
            Parameters.ParamByName('I_MGT_DEPT').value  := aMGT_DEPT;

            Active := True;
         end;

      end;
   except
      on E: Exception do
      begin
         Result := 0;
         Showmessage(E.Message);
         Exit;
      end;
   end;
   Result := 1;
end;

procedure TGE2101S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_OnlyMgtDept.Active := False;

   Action := caFree;
   ge2101S0 := nil;
end;

procedure TGE2101S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE2101S0.BitBtn6Click(Sender: TObject);
begin
  GE8204S0           := ShowClientWindow(TGE8204S0, GE8204S0);
  GE8204S0.Temp_Dept_CD        := Combx_MgtDept.Text;
  GE8204S0.hCallForm := Self.Handle;
  GE8204S0.cboDeptNM.Text := Combx_MgtDept.Text;
  GE8204S0.FormCreate(Sender);
{  2004-09-16 물품코드조회 화면 변경...
   if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                       else BringWindowToTop(GE8201S0.Handle);
   GE8201S0.hCallForm := Self.Handle;
 }   
end;

procedure TGE2101S0.Bbt_PreviewClick(Sender: TObject);
begin
  if (Trim(ed_Seq.Text) = '') or (ed_Dept.Text= '') then begin
      MessageDlg('구매요구번호를 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
  end;

  GE2401R0 := TGE2401R0.Create(Application);

  with GE2401R0.CDSet_Buy do begin
     Close;
     SQL.Clear;
     SQL.Text := ' SELECT   A.BUY_CLS            A_BUY_CLS       '
               + '        , A.DEPT_CD            A_DEPT_CD       '
               + '        , A.YR                 A_YR            '
               + '        , A.SEQ                A_SEQ           '
               + '        , A.DTE                A_DTE           '
               + '        , isnull(A.TOT_MONY,0) A_TOT_MONY      '
               + '        , A.MTR_CNT            A_MTR_CNT       '
               + '        , A.BUY_REQ_RSN        A_BUY_REQ_RSN   '
               + '        , A.BUD_AGRE_NO        A_BUD_AGRE_NO   '
               + '        , C.ACCT_CD            C_ACCT_CD       '
               + '        , isnull(B.MAYB_PRC,0) B_MAYB_PRC      '
               + '        , isnull(B.MONY,0)     B_MONY          '
               + '        , B.REQ_DTE            B_REQ_DTE       '
               + '        , B.CASE_UNT           B_CASE_UNT      '
               + '        , isnull(B.AUTH_QTY,0) B_REQ_QTY       '
               + '        , isnull(B.CONV_QTY,0) CONV_QTY        '
               + '        , C.ASSET_CLS          C_ASSET_CLS     '
               + '        , C.MTR_CD             C_MTR_CD        '
               + '        , C.MTR_SUBCD          C_MTR_SUBCD     '
               + '        , C.MTR_NM_KOR         C_MTR_NM_KOR    '
               + '        , C.SZ                 C_SZ            '
               + '        , C.UNT                C_UNT           '
               + '        , C.CMT                C_CMT           '
               + '        , A.HOSPI              A_HOSPI         '
               + '        , A.BUD_SEQNO          A_BUD_SEQNO     '
               + '        , B.BUD_ACCT_MP        BUD_ACCT_MP     '
               + '        , A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR ||''-''||convert(varchar,A.SEQ)  BuyReqNO '
               + '        , C.MGT_DEPT           MGT_DEPT        '
               + '        , ''''                 USE_DEPT        '
               + '        , ''''                 USE_REQ_DTE     '
               + ' FROM  	GEBRCMST      A                        '
               + '        ,GEBRDEST     B                        '
               + '        ,GEMTCDIT     C                        '
               + ' WHERE   A.BUY_CLS    = B.BUY_CLS              '
               + '   AND   A.DEPT_CD    = B.DEPT_CD              '
               + '   AND   A.YR         = B.YR                   '
               + '   AND   A.SEQ        = B.SEQ                  '
               + '   AND   C.ASSET_CLS  = B.ASSET_CLS            '
               + '   AND   C.MTR_CD     = B.MTR_CD               '
               + '   AND   C.MTR_SUBCD  = B.MTR_SUBCD            '
               + '   And   C.ASSET_CLS  = ''1''                  '  //재고자산 제외2005-01-25               
               + '   AND   C.BUY_REQ_YN = ''Y''                  '
               + '   AND   A.BUY_CLS    = :I_BUY_CLS             '
               + '   AND   A.DEPT_CD    = :I_DEPT_CD             '
               + '   AND   A.YR         = :I_YR                  '
               + '   AND   A.SEQ        = :I_SEQ                 ';

     Parameters.ParamByName('I_BUY_CLS').value := 'K';  //구매
     Parameters.ParamByName('I_DEPT_CD').value := GE2101S0.ed_Dept.Text;
     Parameters.ParamByName('I_YR').value      := GE2101S0.ed_Yr.Text;
     Parameters.ParamByName('I_SEQ').value     := StrToIntDef(GE2101S0.ed_Seq.Text,0);

     Open;

     if RecordCount < 1 then begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
     end;
  end;

  with GE2401R0 do
  begin
     QuickRep1.Prepare;
     nTotPage := IntToStr(QuickRep1.Printer.PageCount);
  end;
  
 // 미리보기 버튼 클릭...
  if TBitBtn(Sender).Name = 'Bbt_Preview' then
       GE2401R0.QuickRep1.PreviewModal
  else GE2401R0.QuickRep1.Print;

  GE2401R0.Close;

end;

procedure TGE2101S0.Bbt_SearchClick(Sender: TObject);
begin
  if TBitBtn(Sender).Name = 'Bbt_Search' then begin
    ShowWait(1);
    Application.ProcessMessages;
  end;
  ed_BuyRsn.Text := '';
  stx_SumMony.Caption := '0';
  with CDSet_OldQry do
  begin
    Active := False;
    SQL.Clear;
    //ge1_d_01.sql geb_sel_GEBRDEST02
    SQl.Text := ' select A.ASSET_CLS               A_ASSET_CLS     ,  '
              + '        A.MTR_CD                  A_MTR_CD        ,  '
              + '        A.MTR_SUBCD               A_MTR_SUBCD     ,  '
              + '        A.LINE_NO                 A_LINE_NO       ,  '
              + '        A.DEPT_CD                 A_DEPT_CD       ,  '
              + '        B.DTE                     B_DTE           ,  '
              + '        A.REQ_DTE                 A_REQ_DTE       ,  '
              + '        A.MGT_CLS                 A_MGT_CLS       ,  '
              + '        B.BUY_REQ_RSN             B_BUY_REQ_RSN   ,  '
              + '        isnull(B.TOT_MONY,0)      B_TOT_MONY      ,  '
              + '        B.MTR_CNT                 B_MTR_CNT       ,  '
              + '        C.MTR_NM_KOR              C_MTR_NM_KOR    ,  '
              + '        C.MGT_DEPT                C_MGT_DEPT      ,  '
              + '        C.SZ                      C_SZ            ,  '
              + '        C.UNT                     C_UNT           ,  '
              + '        C.ACCT_CD                 C_ACCT_CD       ,  '
              + '        A.CASE_UNT                A_CASE_UNT      ,  '
              + '        B.ACPTNO                  B_ACPTNO        ,  '
              + '        B.BUD_AGRE_NO             B_BUD_AGRE_NO   ,  '
              + '        A.CONV_QTY                A_CONV_QTY      ,  '
              + '        isnull(A.CURR_STCK_QTY,0) A_CURR_STCK_QTY ,  '
              + '        isnull(A.AUTH_QTY,0)      A_REQ_QTY       ,  '
              + '        isnull(A.MAYB_PRC,0)      A_MAYB_PRC      ,  '
              + '        isnull(A.MONY,0)          A_MONY          ,  '
              + '        convert(varchar,'''')     StateFlag       ,  '
              + '        B.HOSPI                   B_HOSPI         ,  '
              + '        B.BUD_SEQNO               B_BUD_SEQNO        '
              + '   from GEBRDEST A, GEBRCMST B, GEMTCDIT C           '
              + '  Where A.BUY_CLS      =  B.BUY_CLS                  '
              + '   And  A.DEPT_CD      =  B.DEPT_CD                  '
              + '   And  A.YR           =  B.YR                       '
              + '   And  A.SEQ          =  B.SEQ                      '
              + '   And  A.ASSET_CLS    = ''1''                       '  //재고자산 2005-01-25              
              + '   And  A.ASSET_CLS    =  C.ASSET_CLS                '
              + '   And  A.MTR_CD       =  C.MTR_CD                   '
              + '   And  A.MTR_SUBCD    =  C.MTR_SUBCD                '
              + '   And  C.BUY_REQ_YN   =  ''Y''                      '
              + '   And  B.REG_CD       =  ''2''                      '
              + '   And  B.BUY_REQ_CLS  =  ''1''                      '
              + '   And  A.BUY_CLS      =  ''K''                      '
              + '   And  A.DEPT_CD      = :I_DEPT_CD                  '
              + '   And  A.YR           = :I_YR                       '
              + '   And  A.SEQ          = :I_SEQ                      '
              + ' Order by A_LINE_NO                                  ';

    Parameters.ParamByName('I_DEPT_CD').value := ed_Dept.Text;
    Parameters.ParamByName('I_YR').value      := ed_Yr.Text;
    Parameters.ParamByName('I_SEQ').value     := StrToIntDef(ed_Seq.Text,0);

    Active := True;
    if TBitBtn(Sender).Name = 'Bbt_Search' then HideWait;
    iRecCount := 0;

    if (RecordCount < 1)  then
    begin
      if (TBitBtn(Sender).Name = 'Bbt_Search') then //2005-01-11
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      ed_Seq.SelectAll;
      ed_Seq.SetFocus;

      //2002.06.13
      Combobox1.ItemIndex := 0;
      dblcombx_hospi.KeyValue := 1;
      Combx_MgtDeptnm.ItemIndex   := -1;

      //EZ 전송 Default
      ed_Trans_Result.text := '';
      ed_Cancel_Result.text := '';
      Bbt_Cancel_Reason.Visible := False;
      bbt_Save.Enabled := False;
      if StrToIntDef(ed_Seq.Text,0) = 0 then
         bbt_Save.Enabled := True;  //2005-01-25

      exit;
    end;

    ed_BuyRsn.Text := FieldbyName('B_BUY_REQ_RSN').AsString;
    Combx_MgtDept.Text := FieldbyName('A_DEPT_CD').AsString;
    Combx_MgtDeptExit(Combx_MgtDept);

    if FieldByName('B_HOSPI').AsString > '' then
       dblcombx_hospi.KeyValue := FieldByName('B_HOSPI').AsString;

    //저장시 당해년도 := 1, 전년도이월 := 2 로 되어 있으며
    //ItemIndex는 당해년도 := 0, 전년도이월 := 1  이므로 -1 을 한다
    Combobox1.ItemIndex := FieldByName('B_BUD_SEQNO').AsInteger - 1;

    // 출력순서 정하기 order by
    if RecordCount > 0 then begin
      // insert할때 line_no 증가위해 체크하기위한 것.
      Last;
      iRecCount :=  FieldByName('A_LINE_NO').Value;
    end;

    //EZ전송 여부 Chdck
    //
    Send_Check;
    //
  end;
end;

procedure TGE2101S0.DBSumList_MonySumListChanged(Sender: TObject);
begin
  if not(CDSet_OldQry.Active) then exit;

  stx_SumMony.Caption := format('%m',[DBSumList_Mony.SumCollection.items[0].SumValue]);  // 합계금액
  stx_MtrCnt.Caption := IntToStr(CDSet_OldQry.RecordCount);
   //format('%1.0n',[DBSumList_Mony.SumCollection.items[1].SumValue]);   // 물품건수
end;


Function TGE2101S0.SelectBud_sqlno(): String;
begin
  Result := '';
  if Combobox1.ItemIndex = 0 then
     Result := '1'   // 당해연도
  else
     Result := '1';  // 전년도이월
    // Result := '2';  // 전년도이월
end;

procedure TGE2101S0.bbt_SaveClick(Sender: TObject);
var
  ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, MTR_CNT, DTE, TOT_MONY, BUY_REQ_RSN,
  REG_CD, BUY_REQ_CLS, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, BUD_DTE,
  FIS_YR, FIS_MONTH, AGRE_STEP, COST_UNT, BUD_SEQ_NO, REGDTE, HOSPI, BUD_SEQNO: string;

  LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY, REQ_QTY, MAYB_PRC, MONY,
  StateFlag, ACCT_CD, MGT_CLS, CASE_UNT, CONV_QTY: Variant;

  rv, i : integer;

  EZ_SEND : String;
begin
  SetMoney;
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then exit; // 마감일 채크

  //2005-01-05  예산합의번호는 자체통제예산으로 내부적으로 딴거기때문에 조건에서 제외
  //  if (stx_AcptNo.Caption <> '') or (stx_BudAgreNo.Caption <> '') then begin
  if (trim(stx_AcptNo.Caption) <> '')  and (ed_Cancel_Result.text <> 'Y') then begin   //2005-03-08   반려되지 않은 구매요구번호 조건 추가
     MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!' + #13#13
              + '수정이 불가능합니다.', mtError, [mbOK], 0);
    Exit;
  end;

  if not(CDSet_OldQry.Active) then exit;
  dbgd_ConAskColExit(Sender);
  if CDSet_OldQry.State in [dsEdit, dsInsert] then CDSet_OldQry.Post;

  if (Combx_MgtDept.Text = '') then begin
    MessageDlg('관리부서를 입력하세요.!!', mtWarning, [mbOK],0);
    exit;
  end else
  begin
    with CDSet_OldQry do begin
      if RecordCount < 1 then begin
        MessageDlg('구매요구할 물품을 입력하십시요.!!', mtWarning, [mbOK],0);
        exit;
      end;
      First;
      Edit;
      Post;

      ROW_CNT       := IntToStr(RecordCount) ;
      BUY_CLS       := 'K';
      DEPT_CD       := ed_Dept.Text;
      YR            := ed_Yr.Text;

      I_SLP_CLS     := 'K';
      I_DEPT_CD     := ed_Dept.Text;
      I_YR          := ed_Yr.Text;

      SEQ           := ed_Seq.Text;

      HOSPI         := VarToStr(dblcombx_hospi.KeyValue);
      //BUD_SEQNO     := Combobox1.Items.Strings[Combobox1.ItemIndex];
      BUD_SEQNO     := SelectBud_sqlno();

      LINE_NO       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      ASSET_CLS     := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_CD        := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_SUBCD     := VarArrayCreate([0, RecordCount -1], VarOleStr);
      CURR_STCK_QTY := VarArrayCreate([0, RecordCount -1], VarOleStr);
      REQ_QTY       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MAYB_PRC      := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MONY          := VarArrayCreate([0, RecordCount -1], VarOleStr);
      REQ_DTE       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      StateFlag     := VarArrayCreate([0, RecordCount -1], VarOleStr);
      ACCT_CD       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MGT_CLS       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      CASE_UNT      := VarArrayCreate([0, RecordCount -1], VarOleStr);
      CONV_QTY      := VarArrayCreate([0, RecordCount -1], VarOleStr);

      DTE           := DateToStr(dtp_Dte.Date);
      TOT_MONY      := CurrToStr(DBSumList_Mony.SumCollection.items[0].SumValue);
      MTR_CNT       := IntToStr(RecordCount);
      BUY_REQ_RSN   := ed_BuyRsn.Text;
      REG_CD        := '2'; // '추가 '
      BUY_REQ_CLS   := '1'; // '일반계약 '
      ID            := s_UserId;
      USER_DATE     := DateToStr(Date);

      // 예산추산지출 Table Insert 변수
      BUD_DTE       := copy(DTE, 1, 4)
                     + copy(DTE, 6, 2)
                     + copy(DTE, 9, 2);       // 1999-12-31(string)을 19991231로 바꿈.
      REGDTE        := copy(USER_DATE, 1, 4)
                     + copy(USER_DATE, 6, 2)
                     + copy(USER_DATE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
      FIS_YR        := Copy(USER_DATE,1,4);
      COST_UNT      := ed_Dept.Text;
      FIS_MONTH     := Copy(USER_DATE,6,2);
      AGRE_STEP     := '6';
      BUD_SEQ_NO    := '0' ; // 예산항목번호- 재고자산인 경우 default로 셋팅

      for i := 0 to RecordCount -1 do begin
        LINE_NO[i]       := FieldByName('A_LINE_NO').AsString;
        ASSET_CLS[i]     := '1';
        MTR_CD[i]        := FieldByName('A_MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('A_MTR_SUBCD').AsString;
        CURR_STCK_QTY[i] := FieldByName('A_CURR_STCK_QTY').AsString;
        REQ_QTY[i]       := FieldByName('A_REQ_QTY').AsString;
        if (REQ_QTY[i] = '0') or (REQ_QTY[i] = '') then begin
          MessageDlg(''''+'0'+''''+' 이 아닌 요구수량을 입력하세요.!!', mtWarning, [mbOK],0);
          exit;
        end;
        REQ_DTE[i]       := DTE;
        MAYB_PRC[i]      := FieldByName('A_MAYB_PRC').AsString;
        MONY[i]          := FieldByName('A_MONY').AsString;
        StateFlag[i]     := FieldByName('StateFlag').AsString;
        ACCT_CD[i]       := FieldByName('C_ACCT_CD').AsString;
        MGT_CLS[i]       := FieldByName('A_MGT_CLS').AsString;
        CASE_UNT[i]      := FieldByName('A_CASE_UNT').AsString;
        CONV_QTY[i]      := FieldByName('A_CONV_QTY').AsString;
        Next;
      end;
    end; // with cdset end...

    // 기존 SEQ 수정, 삭제, 업데이트...
    if ed_Seq.Text <> '' then begin
      if (ed_Trans_Result.text = '전송') and (ed_Cancel_Result.text = 'Y') then
      begin
          //기존 SEQ 수정, 삭제, 업데이트가 되었어도 반려된 자료이므로 새로  SEQ받아서 저장한다.
          MessageDlg('이미 전송되어 반려된 자료이므로 새로운 번호로 저장됩니다.!! '+ #13+ #13
                    + '저장후에 전송을 다시 해주시기 바랍니다. ' , mtInformation, [mbOK], 0);
          ShowWait(2);
          Application.ProcessMessages;
          rv := ge1_t_01_003(ROW_CNT, BUY_CLS, DEPT_CD, YR, LINE_NO, ASSET_CLS,
                             MTR_CD, MTR_SUBCD, REQ_DTE, CURR_STCK_QTY, REQ_QTY,
                             MAYB_PRC, MONY, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN,
                             REG_CD, BUY_REQ_CLS, ID, USER_DATE, StateFlag,
                             I_SLP_CLS, I_DEPT_CD, I_YR, FIS_YR, ACCT_CD, MGT_CLS,
                             CASE_UNT, CONV_QTY, FIS_MONTH, AGRE_STEP, COST_UNT,
                             BUD_SEQ_NO, BUD_DTE, REGDTE, HOSPI, BUD_SEQNO);
          HideWait;


          if rv <= 0 then MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
          else begin
            MessageDlg('저장이 성공적으로 이뤄졌습니다.!!',
                       mtInformation, [mbOK], 0);
            ed_Seq.Text := inttostr(rv); // 새로운 Seq 부여
            Bbt_SearchClick(Sender);
          end;
      end else
      begin
          ShowWait(2);
          Application.ProcessMessages;
          if ed_Trans_Result.text = '전송' then
              EZ_SEND := 'Y'
          else EZ_SEND := 'N';
          // 기존 SEQ 수정, 삭제, 업데이트...
          rv := ge1_t_01_001(ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS,
                             MTR_CD, MTR_SUBCD, REQ_DTE, CURR_STCK_QTY, REQ_QTY,
                             MAYB_PRC, MONY, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN,
                             REG_CD, BUY_REQ_CLS, ID, USER_DATE, StateFlag, FIS_YR,
                             ACCT_CD, MGT_CLS, CASE_UNT, CONV_QTY, FIS_MONTH,
                             AGRE_STEP, COST_UNT,BUD_SEQ_NO, BUD_DTE, REGDTE, HOSPI,
                             BUD_SEQNO, ACPTNO, ACPT_DTE, EZ_SEND);
          HideWait;

          if rv <= 0 then MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
          else begin
            MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
            Bbt_SearchClick(Sender);
          end;
      end;
    end
    else begin // 새로생성되는 SEQ....
      ShowWait(2);
      Application.ProcessMessages;
      rv := ge1_t_01_003(ROW_CNT, BUY_CLS, DEPT_CD, YR, LINE_NO, ASSET_CLS,
                         MTR_CD, MTR_SUBCD, REQ_DTE, CURR_STCK_QTY, REQ_QTY,
                         MAYB_PRC, MONY, DTE, TOT_MONY, MTR_CNT, BUY_REQ_RSN,
                         REG_CD, BUY_REQ_CLS, ID, USER_DATE, StateFlag,
                         I_SLP_CLS, I_DEPT_CD, I_YR, FIS_YR, ACCT_CD, MGT_CLS,
                         CASE_UNT, CONV_QTY, FIS_MONTH, AGRE_STEP, COST_UNT,
                         BUD_SEQ_NO, BUD_DTE, REGDTE, HOSPI, BUD_SEQNO);
      HideWait;


      if rv <= 0 then MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!',
                   mtInformation, [mbOK], 0);
        ed_Seq.Text := inttostr(rv); // 새로운 Seq 부여
        Bbt_SearchClick(Sender);
      end;
    end;
  end;
end;

procedure TGE2101S0.bbt_InsertClick(Sender: TObject);
begin
   ed_Seq.Text := '';
   ed_BuyRsn.Text := '';

   Bbt_SearchClick(bbt_Insert);
   CDSet_OldQry.Insert;

   stx_SumMony.Caption := '0';
   stx_MtrCnt.Caption := '0';

   Combx_MgtDept.Text := ed_Dept.Text;

   //2002.06.13
   Combobox1.ItemIndex := 0;
   dblcombx_hospi.KeyValue := 1;
   Combx_MgtDeptnm.ItemIndex   := -1;

   //전송 초기화
   ed_Trans_Result.text := '';
   ed_Cancel_Result.text := '';
   Bbt_Cancel_Reason.Visible := False;
end;

procedure TGE2101S0.Bbt_DeleteClick(Sender: TObject);
var
   ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO  : string;
   rv, i : integer;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then exit; // 마감일 채크

  {예산합의번호 또는 접수번호가 있는 경우는 삭제 불가능}
//2005-01-05  예산합의번호는 자체통제예산으로 내부적으로 딴거기때문에 조건에서 제외
//  if (stx_AcptNo.Caption <> '') or (stx_BudAgreNo.Caption <> '') then
  if (stx_AcptNo.Caption <> '') and (ed_Cancel_Result.text <> 'Y') then
  begin
    MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!'+#13+#13+'삭제가 불가능합니다.', mtError, [mbOK],0);
    Exit;
  end;

  if (Trim(ed_Seq.Text) = '') or (ed_Dept.Text= '')  then
  begin
   MessageDlg('삭제할 구매요구번호를 입력하십시요.!!', mtWarning, [mbOK],0);
   exit;
  end;

  //전송여부에 다른 삭제 제한
  if ed_Trans_Result.text = '전송' then
  begin
    if ed_Cancel_Result.text <> 'Y' then
    begin
      MessageDlg('이미 전송된 구매요구자료입니다.  ' + #13+ #13 +
                 '삭제는 불가능합니다.!!', mtWarning, [mbOK],0);
      Abort;
    end
  end;

  with CDSet_OldQry do
  begin
    if RecordCount = 0 then exit;
    First;
    BUY_CLS       := 'K';
    DEPT_CD       := ed_Dept.Text;
    YR            := ed_Yr.Text;
    SEQ           := ed_Seq.Text;
    BUD_DTE       := DateToStr2(dtp_Dte.Date);
    BUY_REQ_NO    := BUY_CLS + DEPT_CD + YR + SEQ;
   end;

   //삭제여부를 재확인한다.
   if MessageDlg('구매요구번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
     rv := ge1_t_01_004(BUY_CLS, DEPT_CD, YR, SEQ, BUD_DTE, BUY_REQ_NO);


     if rv <= 0 then
       MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
     else begin
       MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
       Bbt_SearchClick(Sender);
     end;
   end;

end;

procedure TGE2101S0.dtp_DteChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
    // 요청날짜가 변경되면 모든레코드에 적용하는 루틴.
     sNewDte := DateToStr(dtp_Dte.Date);
     if sOldDte <> sNewDte then           // sOldDte := 처음 조회해서 가져온 날짜
     begin
       with CDSet_OldQry do
       begin
         if not(Active) then exit;

         TempMark := GetBookmark;
         First;
//         DisableControls;
         while not EOF do
         begin
           Edit;
           if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
             FieldByName('StateFlag').AsString := 'E';
           REQ_DTE := sNewDte;
           Post;
           Next;
         end;
//         EnableControls;
//         GotoBookmark(TempMark);
//         FreeBookmark(TempMark);
       end;
     end;

  dbgd_ConAsk.SelectedIndex := 0;
end;

procedure TGE2101S0.ed_BuyRsnExit(Sender: TObject);
var
 TempMark : TBookMark;
begin
  with CDSet_OldQry do
  begin
   if not(Active) then
    exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       FieldByName('B_BUY_REQ_RSN').Value := ed_BuyRsn.Text;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;

end;

procedure TGE2101S0.ed_BuyRsnKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    ed_BuyRsnExit(Sender);

end;

procedure TGE2101S0.ed_SeqKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    Bbt_SearchClick(Bbt_Search);
end;

procedure TGE2101S0.dbgd_ConAskColExit(Sender: TObject);
var
 sAssetCls, sMtrCd, A_ASSET_CLS,A_MTR_CD,A_MTR_SUBCD : String;
 i : Integer;
begin
  //tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
  if CDSet_OldQry.State = dsBrowse then
  begin
    if dbgd_ConAsk.SelectedIndex = 10 then
    begin
      if not(CDSet_OldQry.EOF) then
      begin
        SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME,1);
      end
      else
        Exit;
        Abort;
    end;
    exit;
  end;

  case dbgd_ConAsk.SelectedIndex of
    0..1 :     // 입력한 자료의 Duplication을 방지/감지하는 Routine ....
           if (Trim(dbgd_ConAsk.Fields[0].text) = '') then
           begin
              MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
              CDSet_OldQry.Cancel;
              exit;
           end
           else begin
             sAssetCls := '1';
             sMtrCd    := dbgd_ConAsk.Fields[0].text;
             if dbgd_ConAsk.Fields[1].text = '' then
                sSubCd    := '01'
             else
                sSubCd    := dbgd_ConAsk.Fields[1].text;
  //           CDSet_OldQry.Edit;
  //           dbgd_ConAsk.Fields[1].text := sSubCd;

             //물품정보 조회
             if selectCDSet_NewQry(sAssetCls, sMtrCd, sSubCd, Combx_MgtDept.Text, DateToStr(dtp_Dte.Date)) < 1 then
                Exit;

             CDSet_OldQry.Edit;
             with dbgd_ConAsk.Columns do
             begin
               Items[1].Field.Value := sSubcd;
               Items[2].Field.Value := CDSet_NewQry.FieldByName('MTR_NM_KOR').value;
               Items[3].Field.Value := CDSet_NewQry.FieldByName('SZ').value;
               Items[4].Field.Value := CDSet_NewQry.FieldByName('UNT').value;
               Items[5].Field.Value := CDSet_NewQry.FieldByName('CASE_UNT').value;
               Items[6].Field.Value := CDSet_NewQry.FieldByName('CURR_STCK_QTY').value;
               Items[7].Field.Value := CDSet_NewQry.FieldByName('MGT_CLS').value;
               Items[9].Field.Value := CDSet_NewQry.FieldByName('LST_PRC').value; // 최근단가
               Items[13].Field.Value := CDSet_NewQry.FieldByName('ACCT_CD').value; // 계정과목
               Items[14].Field.Value := CDSet_NewQry.FieldByName('CONV_QTY').value; // 환산수량
             end;

             if CDSet_NewQry.RecordCount < 1 then // 물품코드정보가 존재 안한다면....
             begin
                if  dbgd_ConAsk.Fields[1].text <> '' then
                begin
                   MessageDlg('물품코드가 존재하지 않습니다.!!'+#13+#13+' 물품코드를 확인후 다시 입력하십시요.!!', mtWarning, [mbOK],0);
                   CDSet_OldQry.Cancel;              // record를 삭제
                   dbgd_ConAsk.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                   exit;
                end;
             end;

             CDSet_Cloned.Clone(CDSet_OldQry);   // 새로운 DataSet을 생성, 커서를 가짐.
             if CDSet_Cloned.Locate('A_ASSET_CLS;A_MTR_CD;A_MTR_SUBCD', VarArrayOf(['1',sMtrCd,sSubCd]),[]) then
             begin
               if dbgd_ConAsk.Fields[1].Text <> '' then
               begin
                  MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK],0);
                  CDSet_OldQry.Cancel;         // record를 삭제
                  dbgd_ConAsk.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
                  Exit;
               end;
             end;

           end;
    8   :  // 요구수량 * 추정단가 = 금액
           if (dbgd_ConAsk.Fields[8].Text <> '') and (dbgd_ConAsk.Fields[8].AsFloat > 0) then
           begin
             dbgd_ConAsk.Columns.Items[10].Field.AsFloat := round(dbgd_ConAsk.Fields[8].AsFloat
                                                       * dbgd_ConAsk.Fields[9].AsFloat);
             CDSet_OldQry.Post;
//             SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_TAB,1);
            end
            else begin
               MessageDlg(''''+'0'+''''+' 이 아닌 요구수량을 입력하십시요.!!', mtWarning, [mbOK],0);
               SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_Left,1);
               PostMessage(dbgd_ConAsk.Handle,WM_KeyDown, Vk_Right,0);
            end;
    9   :  // 요구수량 * 추정단가 = 금액
           if (dbgd_ConAsk.Fields[9].text <> '') and (dbgd_ConAsk.Fields[9].AsFloat > 0) then
           begin
             dbgd_ConAsk.Columns.Items[10].Field.AsFloat := round(dbgd_ConAsk.Fields[8].AsFloat
                                                       * dbgd_ConAsk.Fields[9].AsFloat);
             CDSet_OldQry.Post;
             SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_DOWN,1);
             SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_HOME,1);
            end
            else
            begin
               MessageDlg(''''+'0'+''''+' 이 아닌 추정단가를 입력하세요.!!', mtWarning, [mbOK],0);
               SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_Right,1);
               PostMessage(dbgd_ConAsk.Handle,WM_KeyDown, Vk_Left,0);
            end;
  end; // case ends....
end;

procedure TGE2101S0.FormCreate(Sender: TObject);
begin
  dtp_Dte.Date := Date;
  CDSet_OldQry.Open;
  CDSet_OldQry.Insert;

  Bbt_Cancel_Reason.Visible := False;
  //접수번호, 전송(접수) 날짜 초기화설정
  ACPTNO := '';
  ACPT_DTE := '';

   // 관리부서 코드  from  관리부서별 계정과목

  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString);     // 관리부서코드
      Next;
    end;
  end;

end;

procedure TGE2101S0.combx_DeptClick(Sender: TObject);
begin
  if ed_Dept.Text = '' then exit;

  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := ed_Dept.Text;
    CDSet_Eqal.Active := True;
  end;

end;

procedure TGE2101S0.FormShow(Sender: TObject);
begin
   ed_Dept.Text := s_DeptCD;  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
   ed_Yr.Text   := Copy(DateToStr(dtp_Dte.Date),1,4);
//   ed_Dept.setfocus;
  //2002.06.13
  Combobox1.ItemIndex := 0;
  dblcombx_hospi.KeyValue := 1;

  Combx_MgtDeptExit(Combx_MgtDept);
end;

procedure TGE2101S0.dbgd_ConAskKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_OldQry.Cancel;
  if key = VK_RETURN then SendMessage(dbgd_ConAsk.handle, WM_KEYDOWN, VK_TAB,0);

end;

procedure TGE2101S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptExit(Combx_MgtDept);
end;

procedure TGE2101S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True, True);
  end;
end;

procedure TGE2101S0.ed_DeptChange(Sender: TObject);
begin
  Combx_MgtDept.Text := ed_Dept.Text;

  dbgd_ConAsk.Columns[7].Visible := False // 관리군  2004-08-25 급식영양과 일때만 보여주는데..급식재료는. 관리안하므로 삭제

end;

procedure TGE2101S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
//2004-09-16 기존 GE8201S0  -> GE8204S0로 물품조회 화면 수정
  if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;

  for i := 0 to (GE8204S0.slMarkItem.Count - 1) do begin    // 담아온 내용을 수행
    sSubCD := GE8204S0.slMarkItem.Strings[i];              // 자산구분을 가져온다.
    nPos   := Pos(':', sSubCD);
    sAsset := Copy(sSubCD, 1, (nPos - 1));
    Delete(sSubCD, 1, nPos);

    nPos   := Pos(':', sSubCD);               // 물품코드 7자리
    sCD    := Copy(sSubCD, 1, (nPos - 1));
    Delete(sSubcd, 1, nPos);
    // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.
    if Not(CDSet_OldQry.Active) then Bbt_SearchClick(Sender);
    with CDSet_OldQry do begin
      Insert;
      FieldByName('A_ASSET_CLS').AsString := sAsset;
      FieldByName('A_MTR_CD').AsString    := sCD;
      FieldByName('A_MTR_SUBCD').AsString := sSubCD;
      dbgd_ConAskColExit(dbgd_ConAsk);
      if (State = dsInsert) then Post;
    end;
  end;
end;

procedure TGE2101S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  if Button = nbDelete then
    if CDSet_OldQry.RecordCount = 1 then
    begin
      Bbt_DeleteClick(Sender);
      Abort;
    end;
end;

procedure TGE2101S0.ed_DeptExit(Sender: TObject);
begin
  stx_MgtDeptNm.Caption := GetDeptNm(ed_Dept.Text);

end;

procedure TGE2101S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then   stx_MgtDeptNm.Caption := GetDeptNm(ed_Dept.Text);

end;

procedure TGE2101S0.ed_BuyRsnEnter(Sender: TObject);
begin
  ed_BuyRsn.ImeMode := imSHanguel ;
end;

procedure TGE2101S0.dbgd_ConAskColEnter(Sender: TObject);
begin
  if dbgd_ConAsk.SelectedIndex = 10 then Abort;
end;

procedure TGE2101S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption     := Combx_MgtDeptnm.Text;
end;

procedure TGE2101S0.CDSet_OldQryAfterDelete(DataSet: TDataSet);
begin
//2004-07-08  Bbt_SearchClick(BitBtn6);
  DBSumList_MonySumListChanged(nil);
end;

procedure TGE2101S0.CDSet_OldQryAfterEdit(DataSet: TDataSet);
begin

  with CDSet_OldQry do begin
    if FieldByName('StateFlag').Value <> 'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;

end;

procedure TGE2101S0.CDSet_OldQryAfterOpen(DataSet: TDataSet);
begin
  stx_AcptNo.Caption := '';
  stx_BudAgreNo.Caption := '';

  if CDSet_OldQry.RecordCount  <= 0 then
    exit;

 // 처음에 date 를 가져올때...
  if CDSet_OldQry.FieldByName('B_DTE').AsString <> '' then
    dtp_Dte.Date := StrToDate(CDSet_OldQry.FieldByName('B_DTE').AsString);

  sOldDte := DateToStr(dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
  stx_AcptNo.Caption := CDSet_OldQry.FieldByName('B_ACPTNO').AsString;
  stx_BudAgreNo.Caption := CDSet_OldQry.FieldByName('B_BUD_AGRE_NO').AsString;
end;

procedure TGE2101S0.CDSet_OldQryBeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State = dsInsert then dec(iRecCount);
end;

procedure TGE2101S0.CDSet_OldQryBeforeDelete(DataSet: TDataSet);
var
  rv : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then Abort; // 마감일 채크

//  if (stx_AcptNo.Caption <> '') or (stx_BudAgreNo.Caption <> '') then
  if (Trim(stx_AcptNo.Caption) <> '') and (ed_Cancel_Result.text <> 'Y') then
  begin
    MessageDlg('구매과에 이미 접수된 구매요구번호입니다.!!'+#13+#13+'삭제가 불가능합니다.', mtError, [mbOK],0);
    Abort;
  end
  else
  begin
    if CDSet_OldQry.FieldByName('StateFlag').AsString = 'I' then Exit;   //행추가한것은 그냥 디비삭제 없이 그리드만 Delete하면 된다. 2004-07-08

    //전송여부에 다른 삭제 제한
    if ed_Trans_Result.text = '전송' then
    begin
        if ed_Cancel_Result.text = 'N' then
        begin
            MessageDlg('이미 전송된 구매요구자료입니다.  ' + #13+ #13 +
                       '삭제는 불가능합니다.!!', mtWarning, [mbOK],0);
            Abort;
        end
        else if ed_Cancel_Result.text = 'Y' then
        begin
            MessageDlg('이미 전송되어 반려된 구매요구자료로 삭제는 불가능합니다. ' + #13+ #13 +
                       '새로 입력하여 전송하여 주시기 바랍니다. .!!', mtWarning, [mbOK],0);
            Abort;
        end;
    end;

    if MessageDlg('물품코드 '+ ''''+dbgd_ConAsk.Fields[0].Text+''''+' 의 구매요구를 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
    begin
       with CDSet_OldQry do
       begin
         dBUY_CLS       := 'K';
         dDEPT_CD       := FieldByName('A_DEPT_CD').AsString;
         dYR            := ed_Yr.Text;
         dSEQ           := ed_Seq.Text;
         dLINE_NO       := FieldByName('A_LINE_NO').AsString;
         dMONY          := FieldByName('A_MONY').AsString;
         dBUY_REQ_NO    := dBUY_CLS + dDEPT_CD + dYR + dSEQ ; // 예산추산지출

       // 예산추가지출 테이블 삭제 위한 변수 정의
         dBUD_DTE       := DateToStr2(dtp_Dte.Date);
       end;
       rv := ge1_t_01_002(dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dBUD_DTE, dBUY_REQ_NO, dMONY);

       if rv <= 0 then
       begin
         MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0);
         Abort;
       end
       else begin
         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
       end;
    end else Abort;
  end;

end;

procedure TGE2101S0.CDSet_OldQryBeforeInsert(DataSet: TDataSet);
begin

  if CDSet_OldQry.RecordCount <= 0 then  // null 이 들어가는 것 방지
    ed_Seq.Text := '' ;

  if ed_Seq.Text <> ''  then
  begin
    //전송된 상태 check
    if ed_Trans_Result.text = '전송' then
    begin
        if ed_Cancel_Result.text = 'N' then
        begin
            MessageDlg('이미 전송된 구매요구자료입니다.  ' + #13+ #13 +
                       '입력은 불가능합니다.!!', mtWarning, [mbOK],0);
            Abort;
        end;
    end;

    // Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
    CDSet_OldQry.First;
    sBuyReqRsn := CDSet_OldQry.FieldByName('B_BUY_REQ_RSN').AsString ;
    sReqDept   := CDSet_OldQry.FieldByName('A_DEPT_CD').Value ;
    sAssetCls  := '1';
    sAskDate   := CDSet_OldQry.FieldByName('B_DTE').Value ;
  end
  else // Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
  begin
    CDSet_OldQry.First;
    sBuyReqRsn := ed_BuyRsn.Text;
    sReqDept   := Combx_MgtDept.Text;
    sAssetCls  := '1'; // 재고자산
    sAskDate   := DateToStr(dtp_Dte.Date);
  end;

   sOldDte := DateToStr(dtp_Dte.Date); // 요구날짜의 변경유무를 확인하기위해 먼저 변수에 넣어둠.
   SendMessage(dbgd_ConAsk.Handle, WM_KEYDOWN, VK_HOME,1);
end;

procedure TGE2101S0.CDSet_OldQryNewRecord(DataSet: TDataSet);
begin
  with CDSet_OldQry do
  begin
    Edit;

    if ed_Seq.Text <> '' then
    begin
      //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
      FieldByName('B_BUY_REQ_RSN').Value := sBuyReqRsn;
      FieldByName('A_DEPT_CD').Value := sReqDept ;
      FieldByName('A_ASSET_CLS').Value := '1' ;
      FieldByName('B_DTE').Value := sAskDate ;
    end
    else // SEQ를 신규로 생성하는 경우.
    begin
      Combx_MgtDept.Text := sReqDept ;
      ed_BuyRsn.Text := sBuyReqRsn;
      FieldByName('A_ASSET_CLS').Value := '1';//sAssetCls ;
      dtp_Dte.Date := StrToDate(sAskDate);
    end;
    FieldByName('StateFlag').Value := 'I' ; // insert 될때 Flag 을 삽입...
    inc(iRecCount);
    CDSet_OldQry.FieldByName('A_LINE_NO').Value := iRecCount;
   end;
end;

procedure TGE2101S0.Bbt_TransmitClick(Sender: TObject);
var
    BUY_CLS, DEPT_CD, YR, SEQ, DTE, BUY_REQ_CLS, REG_CD : String;
    rv: Integer;

begin
    BUY_CLS  := 'K';
    DEPT_CD  := ed_Dept.Text;
    YR       := ed_Yr.Text;
    SEQ      := ed_Seq.Text;
    DTE      := FormatDateTime('YYYYMMDD',dtp_Dte.Date);
    BUY_REQ_CLS := '1';      // 일반계약
    REG_CD      := '2';      //수시(추가)

    //전송여부 체크
    if ed_Trans_Result.text = '전송' then
    begin
       MessageDlg('이미 전송된 구매요구자료입니다. 재전송은 불가능합니다.!!', mtWarning, [mbOK],0);
       Exit;
    end;

    if MessageDlg('전송후에는 수정, 삭제가 불가능합니다.'   + #13 + #13
                  +'자료를 전송하시겠습니까? ',  mtConfirmation, [mbYes,mbNo],0) = mrYes then
    begin
        //EZ전송
        ShowWait(10);
        Application.ProcessMessages;

        //접수번호, 전송(접수) 날짜 초기화설정
        ACPTNO := '';
        ACPT_DTE := '';
        //접수번호
        ACPTNO := 'LEZ---' + FormatDateTime('YYYY', DATE) +
                  get_nextSEQ('L', 'EZ', FormatDateTime('YYYY', DATE));
        //접수날짜 (전송날짜)
        ACPT_DTE := FormatDateTime('YYYY-MM-DD', DATE);

        rv := ge1_ez_module_Gebrcmst (BUY_CLS, DEPT_CD, YR, SEQ, DTE, BUY_REQ_CLS, REG_CD, ACPTNO, ACPT_DTE);

        HideWait;

        if rv <= 0 then
            MessageDlg('전송중 에러가 발생했습니다.!!', mtError, [mbOK],0)
        else
        begin
            MessageDlg('전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
            Bbt_SearchClick(Sender);
            bbt_SaveClick(Sender);
        end;
    end;
end;

procedure TGE2101S0.Send_Check;
begin
    //--------------------------------------------------------------------------
     //@EZ전송 여부@
     //EZ전송 미 연결에 의한 작업.
     //
       ed_Cancel_Result.text := '';
       Bbt_Cancel_Reason.Visible := False;

       //미전송된 상태이므로 수정, 삭제, 전송이 가능
       Bbt_Transmit.Enabled := True;
       Bbt_Delete.Enabled := True;
       bbt_Save.Enabled := True;

       //Exit;

    //--------------------------------------------------------------------------

    kind := ge1_ez_module_Gebr_Check('K', ed_Dept.Text, ed_Yr.Text, ed_Seq.text, FormatDateTime('YYYYMMDD',dtp_Dte.Date));
    if kind = '0' then
    begin
       ed_Trans_Result.text := '미전송';
       ed_Cancel_Result.text := '';
       Bbt_Cancel_Reason.Visible := False;

       //미전송된 상태이므로 수정, 삭제, 전송이 가능
       Bbt_Transmit.Enabled := True;
       Bbt_Delete.Enabled := True;
       bbt_Save.Enabled := True;
    end
    else if kind = '1' then
    begin
        ed_Trans_Result.text := '전송';
        ed_Cancel_Result.text := 'N';
        Bbt_Cancel_Reason.Visible := False;

        //이미전송된 상태이고, 반려가 없으므로 수정, 삭제, 전송이 불가능
        Bbt_Transmit.Enabled := False;
        Bbt_Delete.Enabled := False;
        bbt_Save.Enabled := False;
    end
    else
    begin
        ed_Trans_Result.text := '전송';
        ed_Cancel_Result.text := 'Y';
        Bbt_Cancel_Reason.Visible := True;

        //이미전송된 상태이고, 반려가 있으므로, 수정, 저장, 전송이 가능, 삭제는 불가능
        Bbt_Transmit.Enabled := False;
        if (ed_Trans_Result.text = '전송') and
           (ed_Cancel_Result.text = 'Y') then
           Bbt_Delete.Enabled := True
        else
           Bbt_Delete.Enabled := False;
        bbt_Save.Enabled := True;
    end;
end;

procedure TGE2101S0.Bbt_Cancel_ReasonClick(Sender: TObject);
begin
    MessageDlg( copy(kind,9, 200) + #13+#13
    + '반려일자 : ' + copy(kind, 1, 4) + '년 ' + copy(kind, 5, 2) + '월 '
    + copy(kind, 7, 2) + '일',mtInformation, [mbOK],0);
end;

procedure TGE2101S0.bbt_EZ_PrintClick(Sender: TObject);
begin
   if (GE2108S0 = nil) then Application.CreateForm(TGE2108S0, GE2108S0)
                       else BringWindowToTop(GE2108S0.Handle);
  GE2108S0.hCallForm := Self.Handle;
  
end;

procedure TGE2101S0.CDSet_OldQryAfterClose(DataSet: TDataSet);
begin
  //2004-07-07
  stx_AcptNo.Caption    := '';
  stx_BudAgreNo.Caption := '';
end;

procedure TGE2101S0.Combx_MgtDeptExit(Sender: TObject);
begin
  stx_MgtDeptNm.Caption := '';
  if Combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    Combx_MgtDeptnm.text := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
  ed_Dept.Text := Combx_MgtDept.Text;

  dbgd_ConAsk.Columns[7].Visible := False // 관리군  2004-08-25  급식영양과일때만 보이는데..급식은 관리안하므로 삭제
end;

procedure TGE2101S0.CDSet_OldQryBeforePost(DataSet: TDataSet);
begin
   with DataSet do
   begin
      //2005-01-27
      if not (State  in [dsInsert, dsEdit] ) then Edit;
      FieldByName('A_MONY').AsFloat := FieldByName('A_REQ_QTY').AsFloat * FieldByName('A_MAYB_PRC').AsFloat;
   end;
end;

end.


