//--------------------------------------------------------------------------------//
//  Form Id     : GE3512S1
//  Description : 구매 출력관리 미 계약 공통 출력
//  Remark      : 구매요구 중 계약이 완료 안된 공통 만 출력
//  DATE        : 1999, 11, 20
//  AUTHOR      : 김태훈
//--------------------------------------------------------------------------------//
unit GE3512T1;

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
   ADODB;

type
   TGE3512S1 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      Label11: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      Label1: TLabel;
      Panel_Acct: TPanel;
      Label5: TLabel;
      combx_Dept: TComboBox;
      spb1: TSpeedButton;
      stx_DeptNm: TStaticText;
      ComboBxAcct: TComboBox;
      Label2: TLabel;
      Label3: TLabel;
      spbDept1: TSpeedButton;
      CDS_Dept: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure combx_DeptChange(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure spbDept1Click(Sender: TObject);
      procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure combx_DeptExit(Sender: TObject);
      procedure FormActivate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3512S1: TGE3512S1;

implementation

uses GE3512B1,
   DBT1,
   GE8206T0,
   GeFunc,
   GEWait,
   DBT0;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3512S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_Dept.Active := False;

   Action := caFree;
   GE3512S1 := nil;
end;

procedure TGE3512S1.BitBtn1Click(Sender: TObject);
begin
   close;
end;

procedure TGE3512S1.Bbt_PreviewClick(Sender: TObject);
begin
   GE3512R1 := TGE3512R1.Create(Application);

   ShowWait(1);
   Application.ProcessMessages;

   try

      // 구매요구 Query한 내용을 단가는 구매요구번호
      //                         일반은 접수번호로 계약유무를 점검한다.
      GE3512R1.CDS_P.Active := False;
      with GE3512R1.CDS_P do
         begin
            SQL.Clear;
            SQL.Text := ' select  /*+ RULE */                                                                 '
               + '           A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||Convert(Char,A.SEQ) BUY_NO,    '
               + '           A.DEPT_CD                                        DEPT_CD,                 '
               + '           A.SEQ                                            SEQ,                     '
               + '           A.ACCT_CD                                        ACCT_CD,                 '
               + '           B.ACPTNO                                         ACPT_NO,                 '
               + '           B.ACPT_DTE                                       ACPT_DTE,                '
               + '           B.TOT_MONY                                       TOT_MONY,                '
               + '           MTR_GUN = (case when (B.MTR_CNT -1) = 0 then max(C.MTR_NM_KOR)            '
               + '                           else Convert(Char, max(C.MTR_NM_KOR))||'' 외  ''||Convert(Char, (B.MTR_CNT -1))||''건'' end),  '
               + '           D.DEPT_NM                                        DEPT_NM                   '
               + '   From   GEBRDEST A, GEBRCMST B, GEMTCDIT C, CCDEPART D                              '
               + '  Where  A.BUY_CLS                  =  B.BUY_CLS                                      '
               + '   And    A.DEPT_CD                  =  B.DEPT_CD                                     '
               + '   And    A.YR                       =  B.YR                                          '
               + '   And    A.SEQ                      =  B.SEQ                                         '
               + '   And    A.ASSET_CLS                =  C.ASSET_CLS                                   '
               + '   And    A.MTR_CD                   =  C.MTR_CD                                      '
               + '   And    A.MTR_SUBCD                =  C.MTR_SUBCD                                   '
               + '   And    C.BUY_REQ_YN               =  ''Y''                                           '
               + '   And    A.AUTH_QTY                <>  isnull(A.CNSLT_SUM_QTY,0)                     '
               + '   And    isnull(B.CNSLT_END_CLS,''N'')  <>  ''Y''                                        '
               + '   And    B.ACPTNO                   IS NOT NULL                                      '
               + '   And    A.DEPT_CD                  *=  D.DEPT_CD                                    '
               + '   And    B.ACPT_DTE           Between  :ACPT_DTE_F and :ACPT_DTE_T                   '
               + '   And    A.DEPT_CD                  =  isnull(:I_DEPT_CD, A.DEPT_CD)                 '
               + '   And    A.ACCT_CD                  =  isnull(:I_ACCT_CD, A.ACCT_CD)                 '
               + '   Group  By A.BUY_CLS, A.DEPT_CD,  A.YR, A.SEQ, A.ACCT_CD,                           '
               + '             B.ACPTNO,  B.ACPT_DTE, B.MTR_CNT,   D.DEPT_NM,                           '
               + '             B.TOT_MONY                                                               '
               + '   Order  By B.ACPTNO, B.ACPT_DTE, A.DEPT_CD,A.SEQ                                   ';
            Parameters.ParamByName('I_DEPT_CD').value := combx_Dept.Text;
            Parameters.ParamByName('I_ACCT_CD').value := ComboBxAcct.Text;
            Parameters.ParamByName('ACPT_DTE_F').value := DateToStr(DTP_F.Date);
            Parameters.ParamByName('ACPT_DTE_T').value := DateToStr(DTP_T.Date);
         end;

      GE3512R1.CDS_P.Active := True;

      if GE3512R1.CDS_P.RecordCount < 1 then
         begin
            //HideWait;
            ShowMessage('해당 기간에 자료가 없습니다!!');
            Exit;
         end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;

   //   GE3512R1.CDS_P.IndexFieldNames := 'ACPT_NO;A_DEPT_CD;ACCT_CD';

       // 미리보기 버튼 클릭...
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GE3512R1.QuickRep1.Preview
   else
      GE3512R1.QuickRep1.Print;

   GE3512R1.Close;
end;

procedure TGE3512S1.spb1Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   GE8206S0.ShowModal;
   combx_Dept.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;

   //GE8206S0.Free;

   combx_DeptChange(Sender);
end;

procedure TGE3512S1.combx_DeptChange(Sender: TObject);
begin
   with DM1 do
      begin
         CDSet_ACCT_CD.Active := False;
         CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_Dept.Text;
         CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := '';
         CDSet_ACCT_CD.Active := True;

         CDSet_ACCT_CD.First;
         ComboBxAcct.Items.Clear;
         while not CDSet_ACCT_CD.EOF do
            begin
               ComboBxAcct.Items.Add(CDSet_ACCT_CD.FieldbyName('ACCT_CD').AsString);
               CDSet_ACCT_CD.Next;
            end;                                  // while not EOF do end

      end;
end;

procedure TGE3512S1.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;

   with DM1.CDSet_onlyMgtDept do
      begin
         if not (Active) then
            Open;

         First;
         while not EOF do
            begin
               combx_Dept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
               Next;
            end;
      end;
end;

procedure TGE3512S1.combx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbDept1Click(Sender);
end;

procedure TGE3512S1.spbDept1Click(Sender: TObject);
begin                                             // 부서코드 조회
   if combx_Dept.Text = '' then
      Exit;

   with CDS_Dept do
      begin
         Active := False;
         CDS_Dept.SQL.Clear;
         CDS_Dept.SQL.Text := ' Select   DEPT_CD,                           '
            + '          DEPT_NM                            '
            + '    from  CCDEPART                           '
            + '   Where  DEPT_CD = :DEPTCD                  ';
         CDS_Dept.Parameters.ParamByName('DEPTCD').Value := combx_Dept.Text;
         Open;
      end;

   //CDS_Dept.Active := True;

   if CDS_Dept.RecordCount <> 0 then
      begin
         stx_DeptNm.Caption := CDS_Dept.FieldByName('DEPT_NM').AsString;
      end
   else
      begin
         ShowMessage('입력 하신 부서코드에 자료가 존재하지 않습니다!!');
         combx_Dept.SetFocus;
      end;
end;

procedure TGE3512S1.combx_DeptExit(Sender: TObject);
begin
   if combx_Dept.Text = '' then
      begin
         ShowMessage('부서코드를 선택하신 후 작업 하세요!!');
         Exit;
      end;

   spbDept1Click(Sender);
end;

procedure TGE3512S1.FormActivate(Sender: TObject);
begin
   combx_Dept.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;
end;

end.
