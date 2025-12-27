//--------------------------------------------------------------------------------//
//  Form Id     : GE3512S0
//  Description : 구매 출력관리 미 계약 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 10
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3512T0;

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
   ADODB,
   QRPrev;

type
   TGE3512S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      Bbt_Print: TBitBtn;
      Bbt_Preview: TBitBtn;
      Label11: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      Label1: TLabel;
      Label9: TLabel;
      Panel_Acct: TPanel;
      Label5: TLabel;
      combx_Dept: TComboBox;
      spb1: TSpeedButton;
      stx_DeptNm: TStaticText;
      ComboBxAcct: TComboBox;
      Label2: TLabel;
      Label3: TLabel;
      spbDept1: TSpeedButton;
      CDS_1: TADOQuery;
      CDS_2: TADOQuery;
      CDS_3512: TADOQuery;
      CDS_Dept: TADOQuery;
      bbtnDateSelector: TBitBtn;
      Bbt_Excel: TBitBtn;
    Memo1: TMemo;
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
      procedure bbtnDateSelectorClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3512S0: TGE3512S0;

implementation

uses GE3512B0,
   DBT1,
   DBT0,
   GE8206T0,
   GeFunc,
   GEWait,
   GECommon;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3512S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_Dept.Active := False;
   CDS_3512.Active := False;
   CDS_1.Active := False;
   CDS_2.Active := False;

   Action := caFree;
   GE3512S0 := nil;
end;

procedure TGE3512S0.BitBtn1Click(Sender: TObject);
begin
   close;
end;

procedure TGE3512S0.Bbt_PreviewClick(Sender: TObject);
var
   fValue: Integer;
begin
   GE3512R0 := TGE3512R0.Create(Application);

   ShowWait(1);
   Application.ProcessMessages;

   try

      // 구매요구 사항을 Query한다.
      CDS_3512.Active := False;
      with CDS_3512 do
      begin
         SQL.Clear;
         sql.BeginUpdate;
         SQL.add(' select    A.BUY_CLS                             A_BUY_CLS,          ' );
         Sql.Add('           A.DEPT_CD                             A_DEPT_CD,          ' );
         Sql.Add('           A.YR                                  A_YR,               ' );
         Sql.Add('           A.SEQ                                 A_SEQ,              ' );
         Sql.Add('           A.ACCT_CD                             A_ACCT_CD,          ' );
         Sql.Add('           A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD  A_MTR_NO,   ' );
         Sql.Add('           A.ASSET_CLS                           A_ASSET_CLS,        ' );
         Sql.Add('           A.MTR_CD                              A_MTR_CD,           ' );
         Sql.Add('           A.MTR_SUBCD                           A_MTR_SUBCD,        ' );
         Sql.Add('           A.AUTH_QTY                            A_AUTH_QTY,         ' );
         Sql.Add('           A.MAYB_PRC                            A_MAYB_PRC,         ' );
         Sql.Add('           A.MONY                                A_MONY,             ' );
         Sql.Add('           A.CNSLT_END_CLS                       A_CNSLT_END_CLS,    ' );
         Sql.Add('           A.CNSLT_SUM_QTY                       A_CNSLT_SUM_QTY,    ' );
         Sql.Add('           B.ACPTNO                              B_ACPTNO,           ' );
         Sql.Add('           B.ACPT_DTE                            B_ACPT_DTE,         ' );
         Sql.Add('           B.BUY_REQ_CLS                         B_BUY_REQ_CLS,      ' );
         Sql.Add('           C.MTR_NM_KOR                          C_MTR_NM_KOR,       ' );
         Sql.Add('           C.SZ                                  C_SZ,               ' );
         Sql.Add('           C.UNT                                 C_UNT,              ' );
         Sql.Add('           D.DEPT_NM                             D_DEPT_NM           ' );
         Sql.Add(' From   GEBRDEST A, GEBRCMST B, GEMTCDIT C, CCDEPART D               ' );
         Sql.Add(' Where  A.BUY_CLS                  =  B.BUY_CLS                      ' );
         Sql.Add(' And    A.DEPT_CD                  =  B.DEPT_CD                      ' );
         Sql.Add(' And    A.YR                       =  B.YR                           ' );
         Sql.Add(' And    A.SEQ                      =  B.SEQ                          ' );
         Sql.Add(' And    A.ASSET_CLS                =  C.ASSET_CLS                    ' );
         Sql.Add(' And    A.MTR_CD                   =  C.MTR_CD                       ' );
         Sql.Add(' And    A.MTR_SUBCD                =  C.MTR_SUBCD                    ' );
         Sql.Add(' And    C.BUY_REQ_YN               =  ''Y''                          ' );
         Sql.Add(' And    A.AUTH_QTY                <>  isnull(A.CNSLT_SUM_QTY,0)      ' );
         Sql.Add(' And    isnull(A.CNSLT_END_CLS,''N'')  <>  ''Y''                     ' );
         Sql.Add(' And    isnull(B.CNSLT_END_CLS,''N'')  <>  ''Y''                     ' );
         Sql.Add(' And    B.ACPTNO               IS NOT NULL                           ' );
         Sql.Add(' And    A.DEPT_CD                  *=  D.DEPT_CD                     ' );
         Sql.Add(' And    B.ACPT_DTE           Between  :ACPT_DTE_F and :ACPT_DTE_T    ' );
         if Trim(combx_Dept.Text) <> '' then
         Sql.Add(' And    A.DEPT_CD                  =  isnull(:I_DEPT_CD, A.DEPT_CD)  ' );
         if Trim(ComboBxAcct.Text) <> '' then
         Sql.Add(' And    A.ACCT_CD                  =  isnull(:I_ACCT_CD, A.ACCT_CD)  ' );
         Sql.Add(' Order  By B.ACPTNO, A.DEPT_CD, A.SEQ                                ' );
         Sql.EndUpdate;
         if Trim(combx_Dept.Text) <> '' then
         Parameters.ParamByName('I_DEPT_CD').value := combx_Dept.Text;
         if Trim(ComboBxAcct.Text) <> '' then
         Parameters.ParamByName('I_ACCT_CD').value := ComboBxAcct.Text;
         Parameters.ParamByName('ACPT_DTE_F').value := DateToStr(DTP_F.Date);
         Parameters.ParamByName('ACPT_DTE_T').value := DateToStr(DTP_T.Date);
         Memo1.Text := Sql.Text;
      end;

      CDS_3512.Active := True;

      if CDS_3512.RecordCount < 1 then
      begin
         //HideWait;
         ShowMessage('해당 기간에 자료가 없습니다!!');
         Exit;
      end;

      // 구매요구 Query한 내용을 단가는 구매요구번호
      //                         일반은 접수번호로 계약유무를 점검한다.
      GE3512R0.CDS_P.Active := False;
      GE3512R0.CDS_P.SQL.Clear;
      GE3512R0.CDS_P.SQL.Text := '  select     D.DEPT_CD                A_DEPT_CD,       '
         + '             A.ACCT_CD                A_ACCT_CD,       '
         + '             A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD  A_MTR_NO, '
         + '             A.AUTH_QTY               A_AUTH_QTY,      '
         + '             A.MONY                   A_MONY,          '
         + '             B.ACPTNO                 B_ACPTNO,        '
         + '             B.ACPT_DTE               B_ACPT_DTE,      '
         + '             C.MTR_NM_KOR             C_MTR_NM_KOR,    '
         + '             C.SZ                     C_SZ,            '
         + '             D.DEPT_NM                D_DEPT_NM        '
         + '   From   GEBRDEST A, GEBRCMST B, GEMTCDIT C, CCDEPART D  '
         + '   Where  A.BUY_CLS                  is null           '
         + '   And    A.BUY_CLS                  =  B.BUY_CLS      '
         + '   And    A.DEPT_CD                  =  B.DEPT_CD      '
         + '   And    A.YR                       =  B.YR           '
         + '   And    A.SEQ                      =  B.SEQ          '
         + '   And    A.ASSET_CLS                =  C.ASSET_CLS    '
         + '   And    A.MTR_CD                   =  C.MTR_CD       '
         + '   And    A.MTR_SUBCD                =  C.MTR_SUBCD    '
         + '   And    C.BUY_REQ_YN               <>  ''Y''         '
         + '   And    A.AUTH_QTY                 <>  isnull(A.CNSLT_SUM_QTY,0)  '
         + '   And    isnull(A.CNSLT_END_CLS,''N'')  <>  ''Y''     '
         + '   And    isnull(B.CNSLT_END_CLS,''N'')  <>  ''Y''     '
         + '   And    B.ACPTNO               IS NOT NULL           '
         + '   And    A.DEPT_CD                  *=  D.DEPT_CD     '
         + '   Order  By B.ACPTNO, A.DEPT_CD, A.SEQ                ';
      GE3512R0.CDS_P.Active := True;

      with CDS_3512 do
      begin
         First;
         while not Eof do
         begin
            if CDS_3512.FieldByName('B_BUY_REQ_CLS').AsString = '1' then
               // 일반계약 완료 여부 점검. BEGIN
            begin
               CDS_1.Active := False;
               CDS_1.SQL.Clear;
               CDS_1.SQL.Text := 'select 	  CONT_SEND_CD,                   '
                  + '          DEPT_CD,                        '
                  + '          YR,                             '
                  + '          SEQ                             '
                  + ' from     GECDDETT                        '
                  + ' Where    ACPTNO      = :I_ACPTNO         '
                  + ' and      ASSET_CLS   = :I_ASSET_CLS      '
                  + ' and      MTR_CD      = :I_MTR_CD         '
                  + ' and      MTR_SUBCD   = :I_MTR_SUBCD      ';
               CDS_1.parameters.ParamByName('I_ACPTNO').Value := CDS_3512.FieldByName('B_ACPTNO').AsString;
               CDS_1.parameters.ParamByName('I_ASSET_CLS').Value := CDS_3512.FieldByName('A_ASSET_CLS').AsString;
               CDS_1.parameters.ParamByName('I_MTR_CD').Value := CDS_3512.FieldByName('A_MTR_CD').AsString;
               CDS_1.parameters.ParamByName('I_MTR_SUBCD').Value := CDS_3512.FieldByName('A_MTR_SUBCD').AsString;
               CDS_1.Active := True;

               if CDS_1.RecordCount < 1 then
               begin                              // 미 계약 임
                  GE3512R0.CDS_P.Append;
                  GE3512R0.CDS_P.FieldByName('A_ACCT_CD').AsString  := CDS_3512.FieldByName('A_ACCT_CD').AsString;
                  GE3512R0.CDS_P.FieldByName('A_MTR_NO').AsString   := CDS_3512.FieldByName('A_MTR_NO').AsString;
                  GE3512R0.CDS_P.FieldByName('A_AUTH_QTY').AsFloat  := CDS_3512.FieldByName('A_AUTH_QTY').AsFloat;
                  GE3512R0.CDS_P.FieldByName('A_MONY').AsFloat      := CDS_3512.FieldByName('A_MONY').AsFloat;
                  GE3512R0.CDS_P.FieldByName('B_ACPTNO').AsString   := CDS_3512.FieldByName('B_ACPTNO').AsString;
                  GE3512R0.CDS_P.FieldByName('B_ACPT_DTE').AsString := CDS_3512.FieldByName('B_ACPT_DTE').AsString;
                  GE3512R0.CDS_P.FieldByName('C_MTR_NM_KOR').AsString  := CDS_3512.FieldByName('C_MTR_NM_KOR').AsString;
                  GE3512R0.CDS_P.FieldByName('C_SZ').AsString     := CDS_3512.FieldByName('C_SZ').AsString;
                  GE3512R0.CDS_P.FieldByName('A_DEPT_CD').AsString  := CDS_3512.FieldByName('A_DEPT_CD').AsString;
                  GE3512R0.CDS_P.FieldByName('D_DEPT_NM').AsString  := CDS_3512.FieldByName('D_DEPT_NM').AsString;
                  GE3512R0.CDS_P.Post;
               end;
            end                                   // 일반계약 완료 여부 점검. END
            else
               if CDS_3512.FieldByName('B_BUY_REQ_CLS').AsString = '2' then
            begin                                 // 단가계약 완료 여부 점검.
               CDS_2.Active := False;
               CDS_2.SQL.Clear;
               CDS_2.SQL.Text := ' select   PRC_CONT_CLS,                   '
                  + '          DEPT_CD,                        '
                  + '          YR,                             '
                  + '          SEQ                             '
                  + ' from     GEUNCNDT                        '
                  + ' Where    BUY_REQ_NO   = :I_BUYREQNO      '
                  + ' and      ASSET_CLS    = :I_ASSET_CLS     '
                  + ' and      MTR_CD       = :I_MTR_CD        '
                  + ' and      MTR_SUBCD    = :I_MTR_SUBCD     ';
               CDS_2.Parameters.ParamByName('I_BUYREQNO').Value := CDS_3512.FieldByName('A_BUY_CLS').AsString
                  + ConcatDept(CDS_3512.FieldByName('A_DEPT_CD').AsString)
                  + CDS_3512.FieldByName('A_YR').AsString
                  + CDS_3512.FieldByName('A_SEQ').AsString;
               CDS_2.Parameters.ParamByName('I_ASSET_CLS').Value := CDS_3512.FieldByName('A_ASSET_CLS').AsString;
               CDS_2.Parameters.ParamByName('I_MTR_CD').Value := CDS_3512.FieldByName('A_MTR_CD').AsString;
               CDS_2.Parameters.ParamByName('I_MTR_SUBCD').Value := CDS_3512.FieldByName('A_MTR_SUBCD').AsString;

               CDS_2.Active := True;

               if CDS_2.RecordCount < 1 then
               begin                              // 미 계약 임
                  GE3512R0.CDS_P.Append;

                  GE3512R0.CDS_P.FieldByName('A_ACCT_CD').AsString   := CDS_3512.FieldByName('A_ACCT_CD').AsString;
                  GE3512R0.CDS_P.FieldByName('A_MTR_NO').AsString    := CDS_3512.FieldByName('A_MTR_NO').AsString;
                  GE3512R0.CDS_P.FieldByName('A_AUTH_QTY').AsFloat   := CDS_3512.FieldByName('A_AUTH_QTY').AsFloat;
                  GE3512R0.CDS_P.FieldByName('B_ACPTNO').AsString    := CDS_3512.FieldByName('B_ACPTNO').AsString;
                  GE3512R0.CDS_P.FieldByName('B_ACPT_DTE').AsString  := CDS_3512.FieldByName('B_ACPT_DTE').AsString;
                  GE3512R0.CDS_P.FieldByName('C_MTR_NM_KOR').AsString  := CDS_3512.FieldByName('C_MTR_NM_KOR').AsString;
                  GE3512R0.CDS_P.FieldByName('C_SZ').AsString       := CDS_3512.FieldByName('C_SZ').AsString;
                  GE3512R0.CDS_P.FieldByName('A_DEPT_CD').AsString  := CDS_3512.FieldByName('A_DEPT_CD').AsString;
                  GE3512R0.CDS_P.FieldByName('D_DEPT_NM').AsString  := CDS_3512.FieldByName('D_DEPT_NM').AsString;

                  GE3512R0.CDS_P.Post;
               end;
            end;                                  // 단가계약 완료 여부 점검. end
            Next;
         end;                                     // while end
      end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;

   with GE3512R0.CDS_P do
   begin
      Filtered := False;
      Filter := '';

      Filtered := True;

      //IndexFieldNames := 'B_ACPTNO;A_DEPT_CD;A_ACCT_CD';  // 날자순  정렬
   end;


   if TBitBtn(Sender).Name = 'Bbt_Preview' then   // 미리보기 버튼 클릭...
      GE3512R0.QuickRep1.Preview
   else
      if TBitBtn(Sender).Name = 'Bbt_Print' then  // 미리보기 버튼 클릭...
      GE3512R0.QuickRep1.Print
   else
      if (TBitBtn(Sender).Name = 'Bbt_Excel') and
      (GE3512R0.CDS_P.Active) and
      (GE3512R0.CDS_P.RecordCount > 0) then
      QryToExcel(GE3512R0.CDS_P, 1, GE3512R0.QuickRep1.ReportTitle + '(' + FormatDateTime('yyyyMMddhhmmsss', now) + ').xls');

   GE3512R0.Close;

end;

procedure TGE3512S0.spb1Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   GE8206S0.ShowModal;

   combx_Dept.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;

   //GE8206S0.Free;

   combx_DeptChange(Sender);
end;

procedure TGE3512S0.combx_DeptChange(Sender: TObject);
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
      end;                                        // while not EOF do end

      //spbDept1Click(Sender);
   end;                                           // with DM2 do END
end;

procedure TGE3512S0.FormCreate(Sender: TObject);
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

procedure TGE3512S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbDept1Click(Sender);
end;

procedure TGE3512S0.spbDept1Click(Sender: TObject);
begin                                             // 부서코드 조회
   if combx_Dept.Text = '' then
      Exit;

   with CDS_Dept do
   begin
      CDS_Dept.Active := False;
      CDS_Dept.SQL.Clear;
      CDS_Dept.SQL.Text := ' Select   DEPT_CD,           '
         + '          DEPT_NM            '
         + '  from    CCDEPART           '
         + '  Where   DEPT_CD = :DEPTCD  '
         + '  And     GAR_DTE IS NULL    ';
      CDS_Dept.Parameters.ParamByName('DEPTCD').Value := combx_Dept.Text;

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
   end;                                           // CDS_Dept end
end;

procedure TGE3512S0.combx_DeptExit(Sender: TObject);
begin
   stx_DeptNm.Caption := '';
   if combx_Dept.Text = '' then
   begin
      //ShowMessage('부서코드를 선택하신 후 작업 하세요!!');
      Exit;
   end;

   spbDept1Click(Sender);
   //DTP_F.SetFocus;
end;

procedure TGE3512S0.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP_f, DTP_t);
end;

procedure TGE3512S0.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      combx_Dept.text := sDeptCd;
   end
   else
   begin
      combx_Dept.text := s_DeptCD;
   end;
   combx_DeptExit(nil);
end;

end.

