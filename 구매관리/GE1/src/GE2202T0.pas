//--------------------------------------------------------------------------------//
//  Form Id     : GE2202S0
//  Description : 정기발주 납품지시 LIST
//  Remark      : 단가계약이 'Y' 인 물품을 거래처별로 SEQ 생성 , 예상지시수량 = 적정재고량*1.5
//                 자산구분코드 : 재고자산(only)
//  DATE        : 1999, 4, 6
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2202T0;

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
   Db,
   Grids,
   DBGrids,
   DBSumLst;

type
   TGE2202S0 = class(TForm)
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      BitBtn3: TBitBtn;
      Bbt_Preview: TBitBtn;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      bbt_Save: TBitBtn;
      Panel2: TPanel;
      Label3: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label21: TLabel;
      stx_DeptNm: TStaticText;
      dtp_ConDte: TDateTimePicker;
      dtp_SendDte: TDateTimePicker;
      stx_SumMony: TStaticText;
      stx_MtrCnt: TStaticText;
      Panel3: TPanel;
      Label2: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      ed_SeqFrom: TEdit;
      StaticText2: TStaticText;
      sed_Yr: TSpinEdit;
      ed_SeqTo: TEdit;
      stx_DeptF: TStaticText;
      Panel4: TPanel;
      ed_Dept: TEdit;
      ed_DeptF: TEdit;
      combx_AcctCd: TComboBox;
      combx_AcctCd_D: TComboBox;
      BitBtn2: TBitBtn;
      Label1: TLabel;
      dtp_StckDte: TDateTimePicker;
      SpeedButton1: TSpeedButton;
      procedure BitBtn1Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure ed_DeptExit(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE2202S0: TGE2202S0;

implementation

uses GE2202B0,
   Main,
   DBT1,
   ge1_t_01_c,
   GE2203B0,
   GeFunc,
   DBT0,
   GEWait,
   GE2203T0,
   MonAveUseT0;                                   //, MonAveUseT0;

{$R *.DFM}

procedure TGE2202S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE2202S0 := nil;
end;

procedure TGE2202S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   action := cafree;
   GE2202S0 := nil;
end;

procedure TGE2202S0.Bbt_PreviewClick(Sender: TObject);
begin
   ShowWait(7);
   Application.ProcessMessages;

   GE2202R0 := TGE2202R0.Create(Application);

   with GE2202R0.CDSet_SendListD do
      begin
         Active := False;
         SQL.Clear;
         SQL.Text := ' select DISTINCT                                                    '
            + '        A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(VARCHAR,A.SEQ)   CONTSENDNO,  '
            + '        A.CONT_MONY                     A_CONT_MONY     ,           '
            + '        B.ASSET_CLS                     B_ASSET_CLS     ,           '
            + '        B.MTR_CD                        B_MTR_CD        ,           '
            + '        B.ACCT_CD                       B_ACCT_CD       ,           '
            + '        A.VENDOR_CD                     A_VENDOR_CD     ,           '
            + '        A.CONT_DTE                      A_CONT_DTE      ,           '
            + '        A.CONT_EDTE                     A_CONT_EDTE     ,           '
            + '        B.MTR_SUBCD                     B_MTR_SUBCD     ,           '
            + '        C.MTR_NM_KOR                    C_MTR_NM_KOR    ,           '
            + '        C.SZ                            C_SZ            ,           '
            + '        C.UNT                           C_UNT           ,           '
            + '        C.CASE_UNT                      C_CASE_UNT      ,           '
            + '        C.CONV_QTY                      C_CONV_QTY      ,           '
            + '        B.CONT_POINT_QTY                B_CONT_POINT_QTY,           '
            + '        D.B_M_STCK_QTY                  D_CURR_STCK_QTY ,           '
            + '        E.MON_AVR_USE                   D_MON_AVR_USE   ,           '
            + '        B.PRC                           B_PRC           ,           '
            + '        B.MONY                          B_MONY          ,           '
            + '        B.MAKER_CD                      B_MAKER_CD                  '
            + '   from GECDCMNT A, GECDDETT B, GEMTCDIT C, GEMTSTDT D, GEMDPSRT E  '
            + '  Where A.CONT_SEND_CD  = B.CONT_SEND_CD                            '
            + '   And  A.DEPT_CD       = B.DEPT_CD                                 '
            + '   And  A.YR            = B.YR                                      '
            + '   And  A.SEQ           = B.SEQ                                     '
            + '   And  B.ASSET_CLS     = C.ASSET_CLS                               '
            + '   And  B.MTR_CD        = C.MTR_CD                                  '
            + '   And  B.MTR_SUBCD     = C.MTR_SUBCD                               '
            + '   And  C.BUY_REQ_YN    = ''Y''                                     '
            + '   And  B.ASSET_CLS     = D.ASSET_CLS                               '
            + '   And  B.MTR_CD        = D.MTR_CD                                  '
            + '   And  B.MTR_SUBCD     = D.MTR_SUBCD                               '
            + '   And  B.ASSET_CLS     = E.ASSET_CLS                               '
            + '   And  B.MTR_CD        = E.MTR_CD                                  '
            + '   And  B.MTR_SUBCD     = E.MTR_SUBCD                               '
            + '   And  D.DTE           = (Select max(AA.DTE)                       '
            + '                            from  GEMTSTDT AA                       '
            + '                           where  AA.ASSET_CLS = B.ASSET_CLS        '
            + '                             And  AA.MTR_CD    = B.MTR_CD           '
            + '                             And  AA.MTR_SUBCD = B.MTR_SUBCD        '
            + '                             And  AA.DTE      <= A.CONT_DTE  )      '
            + '   And  A.DEPT_CD       = :I_MGT_DEPT                               '
            + '   AND  A.SEQ   BETWEEN :I_SEQ_F and :I_SEQ_T                       '
            + ' order by A.CONT_SEND_CD,A.DEPT_CD,A.YR,A.SEQ,B.ACCT_CD             ';

         Parameters.ParamByName('I_MGT_DEPT').value := ed_Dept.Text;
         Parameters.ParamByName('I_SEQ_F').value := StrToIntDef(ed_SeqFrom.Text, 0);
         Parameters.ParamByName('I_SEQ_T').value := StrToIntDef(ed_SeqTo.Text, 0);

         Active := True;

         if RecordCount < 1 then
            begin
               MessageDlg('출력할 자료가 없습니다.', mtInformation, [mbOK], 0);
               HideWait;
               Exit;
            end;
      end;
   HideWait;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then   // 미리보기 버튼 클릭...
      GE2202R0.QuickRep1.PreviewModal
   else
      GE2202R0.QuickRep1.Print;

   GE2202R0.Close;

end;

procedure TGE2202S0.bbt_SaveClick(Sender: TObject);
var
   I_MGT_DEPT, ACCT_CD_F, ACCT_CD_T, CONT_DTE, CONT_EDTE, STCK_DTE, CONT_SEND_CD, DEPT_CD,
      YR, ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR, cnt, sum, SeqFrom, SeqTo,
      FIS_YR, FIS_MONTH, AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE: string;
   rv, i: Integer;
begin
   { 발행일자 <= 납품일자이어야 함 }
   if dtp_ConDte.Date - dtp_SendDte.Date > 0 then
      begin
         MessageDlg('발행일자는 납품일자보다 이전이어야 합니다.!!', mtWarning, [mbOK], 0);
         Exit;
      end;

   if (combx_AcctCd.Text = '') or (combx_AcctCd_D.Text = '') then
      begin
         MessageDlg('계정과목을 입력하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;
   if MessageDlg('정기발주 납품지시서를 생성하시겠습니까?', mtConfirmation, [mbYES, mbNO], 0) = mrYes then
      begin
         I_MGT_DEPT := ed_Dept.Text;              // SQL 입력 변수
         ACCT_CD_F := combx_AcctCd.Text;
         ACCT_CD_T := combx_AcctCd_D.Text;
         CONT_DTE := DateToStr(dtp_ConDte.Date);  // 발행일자
         CONT_EDTE := DateToStr(dtp_SendDte.Date); // 납품일자
         STCK_DTE := DateToStr(dtp_StckDte.Date); // 재고기준일자
         CONT_SEND_CD := 'R';
         DEPT_CD := ed_Dept.Text;
         YR := Copy(DateToStr(Date), 1, 4);
         ID := s_UserId;
         USER_DATE := DateToStr(Date);
         I_SLP_CLS := 'R';
         I_DEPT_CD := ed_Dept.Text;
         I_YR := Copy(DateToStr(Date), 1, 4);
         // 예산추산지출 Table Insert 변수
         BUD_DTE := copy(CONT_DTE, 1, 4) + copy(CONT_DTE, 6, 2) + copy(CONT_DTE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
         REGDTE := copy(USER_DATE, 1, 4) + copy(USER_DATE, 6, 2) + copy(USER_DATE, 9, 2); // 1999-12-31(string)을 19991231로 바꿈.
         FIS_YR := Copy(USER_DATE, 1, 4);
         COST_UNT := ed_Dept.Text;
         FIS_MONTH := Copy(USER_DATE, 6, 2);
         AGRE_STEP := '6';
         BUD_SEQ_NO := '0';                       // 예산항목번호- 재고자산인 경우 default로 셋팅

         ShowWait(5);
         Application.ProcessMessages;

         rv := ge1_t_01_022(I_MGT_DEPT, ACCT_CD_F, ACCT_CD_T, CONT_DTE, CONT_EDTE, STCK_DTE,
            CONT_SEND_CD, DEPT_CD, YR, ID, USER_DATE, I_SLP_CLS,
            I_DEPT_CD, I_YR, cnt, sum, SeqFrom, SeqTo,
            FIS_YR, FIS_MONTH, AGRE_STEP, COST_UNT, BUD_SEQ_NO, BUD_DTE, REGDTE);

         HideWait;

         if rv <= 0 then
            MessageDlg('생성중 에러가 발생했습니다.!!', mtWarning, [mbOK], 0)
         else
            begin
               MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
               stx_MtrCnt.Caption := cnt;
               stx_SumMony.Caption := format('%m', [StrToCurr(Sum)]);
               ed_SeqFrom.Text := SeqFrom;
               if SeqTo <> '' then
                  ed_SeqTo.Text := SeqTo
               else
                  ed_SeqTo.Text := SeqFrom;
            end;
      end;
end;

procedure TGE2202S0.FormShow(Sender: TObject);
begin
   dtp_ConDte.Date := Date;
   ed_Dept.Text := GetDept(s_UserId);
   ed_DeptF.Text := ed_Dept.Text;
   sed_Yr.Text := Copy(DateToStr(dtp_ConDte.Date), 1, 4);
end;

procedure TGE2202S0.BitBtn2Click(Sender: TObject);
begin
   if (ed_SeqFrom.Text = '') or (ed_SeqTo.Text = '') then
      begin
         MessageDlg('납품지시번호를 입력하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;
   GE2203S0 := TGE2203S0.Create(Application);
   with GE2203S0 do
      begin
         edtOut.Text := ed_Dept.Text;
         SE1.Text := sed_Yr.Text;
         edtSeqF.Text := ed_SeqFrom.Text;
         edtSeqT.Text := ed_SeqTo.Text;
         BB_FindClick(BB_Find);
      end;
end;

procedure TGE2202S0.ed_DeptChange(Sender: TObject);
//var
//   wKey : Word;
begin
   //   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
   //   wKey := VK_RETURN;
   //   ed_DeptKeyDown(Sender, wKey, []);
end;

procedure TGE2202S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      ed_DeptExit(Sender);
end;

procedure TGE2202S0.FormCreate(Sender: TObject);
begin
   dtp_StckDte.Date := Date;
   dtp_SendDte.Date := Date;
   dtp_ConDte.Date := Date;
end;

procedure TGE2202S0.ed_DeptExit(Sender: TObject);
begin
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
   ed_DeptF.Text := ed_Dept.Text;
   combx_AcctCd.Items.Clear;
   combx_AcctCd_D.Items.Clear;

   with DM1.CDSet_ACCT_CD do
      begin
         Active := False;
         Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_Dept.Text;
         Parameters.ParamByName('I_ASSET_CLS').value := '1'; //2005-02-14
         Active := True;
         if RecordCount <= 0 then
            exit;
         First;
         while not EOF do
            begin
               combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
               combx_AcctCd_D.Items.Add(FieldByName('ACCT_CD').AsString);

               Next;
            end;
      end;
end;

procedure TGE2202S0.SpeedButton1Click(Sender: TObject);
begin
   if (MonAveUseS0 = nil) then
      Application.CreateForm(TMonAveUseS0, MonAveUseS0)
   else
      BringWindowToTop(MonAveUseS0.Handle);
end;

end.
