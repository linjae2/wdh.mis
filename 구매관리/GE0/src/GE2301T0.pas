unit GE2301T0;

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
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   Spin,
   NumEdit,
   Db,
   ADODB;

type
   TGE2301S0 = class(TForm)
      Panel2: TPanel;
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      bbt_Query: TBitBtn;
      gbx_QueryCondition: TGroupBox;
      gbx_L: TGroupBox;
      gbx_M: TGroupBox;
      gbx_N: TGroupBox;
      gbx_A: TGroupBox;
      StaticText8: TStaticText;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      rg1: TRadioGroup;
      gbx_K: TGroupBox;
      Label16: TLabel;
      Label18: TLabel;
      sedYear1: TSpinEdit;
      stxType1: TStaticText;
      edtNum1: TNumEdit;
      Label1: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      sedYear5: TSpinEdit;
      stxType5: TStaticText;
      stxDept5: TStaticText;
      edtNum5: TNumEdit;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      sedYear4: TSpinEdit;
      stxType4: TStaticText;
      stxDept4: TStaticText;
      edtNum4: TNumEdit;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      sedYear3: TSpinEdit;
      stxType3: TStaticText;
      stxDept3: TStaticText;
      edtNum3: TNumEdit;
      Label15: TLabel;
      Label17: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      sedYear2: TSpinEdit;
      stxType2: TStaticText;
      stxDept2: TStaticText;
      edtNum2: TNumEdit;
      Label21: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      ed_K: TEdit;
      Label24: TLabel;
      ed_A: TEdit;
      Label25: TLabel;
      ed_M: TEdit;
      Label26: TLabel;
      Label27: TLabel;
      ed_L: TEdit;
      ed_N: TEdit;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      Label2: TLabel;
      spb1: TSpeedButton;
      combx_Dept: TComboBox;
      stx_DeptNm: TStaticText;
      Label3: TLabel;
      ed_O: TEdit;
      DS_K: TDataSource;
      DS_L: TDataSource;
      DS_M: TDataSource;
      DS_NC: TDataSource;
      DS_A: TDataSource;
      rg2: TRadioGroup;
      DS_ND: TDataSource;
      dbgd_K: TDBGrid;
      dbgd_A: TDBGrid;
      dbgd_ND: TDBGrid;
      dbgd_NC: TDBGrid;
      dbgd_M: TDBGrid;
      dbgd_L: TDBGrid;
      spbDept1: TSpeedButton;
      DS_Dept: TDataSource;
      CDS_K: TADOQuery;
      CDS_L: TADOQuery;
      CDS_M: TADOQuery;
      CDS_NC: TADOQuery;
      CDS_ND: TADOQuery;
      CDS_A: TADOQuery;
      CDS_Dept: TADOQuery;
      stxDept1: TEdit;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sbt_MulpumClick(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure combx_DeptChange(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure rg2Click(Sender: TObject);
      procedure spbDept1Click(Sender: TObject);
      procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormActivate(Sender: TObject);
      procedure combx_DeptExit(Sender: TObject);
      procedure CDS_KAfterScroll(DataSet: TDataSet);
      procedure CDS_LAfterScroll(DataSet: TDataSet);
      procedure CDS_MAfterScroll(DataSet: TDataSet);
      procedure CDS_NCAfterScroll(DataSet: TDataSet);
      procedure CDS_NDAfterScroll(DataSet: TDataSet);
      procedure CDS_AAfterScroll(DataSet: TDataSet);
      procedure stxDept1Change(Sender: TObject);
   private
      procedure Search_K;                         // 구매
      procedure Search_L;                         // 접수
      procedure Search_M;                         // 품의
      procedure Search_NC;                        // 계약
      procedure Search_ND;                        // 계약
      procedure Search_A;                         // 입고
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE2301S0: TGE2301S0;

implementation

uses DBT1,
   GE8206T0,
   GeFunc,
   DBT2,
   DBT0,
   GegValue;

{$R *.DFM}

procedure TGE2301S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE2301S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM2.CDS_Dept.Active := False;
   CDS_K.Active := False;
   CDS_L.Active := False;
   CDS_M.Active := False;
   CDS_NC.Active := False;
   CDS_ND.Active := False;
   CDS_A.Active := False;

   GE2301S0 := nil;
   Action := caFree;
end;

procedure TGE2301S0.sbt_MulpumClick(Sender: TObject);
begin
   //  FormMulpumShow;
end;

procedure TGE2301S0.rg1Click(Sender: TObject);
begin
   ed_K.Text := '';
   ed_L.Text := '';
   ed_M.Text := '';
   ed_N.Text := '';
   ed_A.Text := '';

   case rg1.ItemIndex of
      0:
         begin                                    // 구매
            gbx_K.Visible := True;
            gbx_L.Visible := False;               // 접수
            gbx_M.Visible := False;               // 품의
            gbx_N.Visible := False;               // 계약
            gbx_A.Visible := False;               // 입고

            dbgd_K.Visible := True;
            dbgd_L.Visible := False;
            dbgd_M.Visible := False;
            dbgd_NC.Visible := False;
            dbgd_ND.Visible := False;
            dbgd_A.Visible := False;
         end;
      1:
         begin                                    // 접수
            gbx_L.Visible := True;
            gbx_K.Visible := False;               // 구매
            gbx_M.Visible := False;               // 품의
            gbx_N.Visible := False;               // 계약
            gbx_A.Visible := False;               // 입고

            dbgd_L.Visible := True;
            dbgd_K.Visible := False;
            dbgd_M.Visible := False;
            dbgd_NC.Visible := False;
            dbgd_ND.Visible := False;
            dbgd_A.Visible := False;
         end;
      2:
         begin                                    // 품의
            gbx_M.Visible := True;
            gbx_K.Visible := False;               // 구매
            gbx_L.Visible := False;               // 접수
            gbx_N.Visible := False;               // 계약
            gbx_A.Visible := False;               // 입고

            dbgd_M.Visible := True;
            dbgd_K.Visible := False;
            dbgd_L.Visible := False;
            dbgd_NC.Visible := False;
            dbgd_ND.Visible := False;
            dbgd_A.Visible := False;
         end;
      3:
         begin                                    // 계약 NC일반 ND 단가
            gbx_N.Visible := True;
            gbx_K.Visible := False;               // 구매
            gbx_L.Visible := False;               // 접수
            gbx_M.Visible := False;               // 품의
            gbx_A.Visible := False;               // 입고
            case rg2.ItemIndex of
               0:
                  begin
                     dbgd_NC.Visible := True;
                     dbgd_ND.Visible := False;
                  end;
               1:
                  begin
                     dbgd_ND.Visible := True;
                     dbgd_NC.Visible := False;
                  end;
            end;
            dbgd_K.Visible := False;
            dbgd_L.Visible := False;
            dbgd_M.Visible := False;
            dbgd_A.Visible := False;
         end;
      4:
         begin                                    // 입고
            gbx_A.Visible := True;
            gbx_K.Visible := False;               // 구매
            gbx_L.Visible := False;               // 접수
            gbx_M.Visible := False;               // 품의
            gbx_N.Visible := False;               // 계약

            dbgd_A.Visible := True;
            dbgd_K.Visible := False;
            dbgd_L.Visible := False;
            dbgd_M.Visible := False;
            dbgd_NC.Visible := False;
            dbgd_ND.Visible := False;
         end;
   end;
end;

procedure TGE2301S0.rg2Click(Sender: TObject);
begin                                             // 계약에서 일반 nc 단가 nd
   case rg2.ItemIndex of
      0:
         begin
            dbgd_NC.Visible := True;
            dbgd_ND.Visible := False;
         end;
      1:
         begin
            dbgd_ND.Visible := True;
            dbgd_NC.Visible := False;
         end;
   end;
end;

procedure TGE2301S0.spb1Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   GE8206S0.ShowModal;
   //GE8206S0.hCallForm := Self.Handle;

   // 인수를 받는다.
   combx_Dept.Text := sDeptCd;
   stxDept1.Text := sDeptCd;

   stxDept5.Caption := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;

   //  GE8206S0.Free;
end;

procedure TGE2301S0.combx_DeptChange(Sender: TObject);
begin                                             // 관련 있는 부서코드에 SET(구매, 입고)
   stxDept1.Text := combx_Dept.Text;
   stxDept5.Caption := combx_Dept.Text;

end;

procedure TGE2301S0.FormCreate(Sender: TObject);
begin                                             // 부서관련 내용 SET
   stxDept2.Caption := gsPU;
   stxDept3.Caption := gsPU;
   stxDept4.Caption := gsPU;
   stxDept5.Caption := gsPU;
   sedYear1.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear2.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear5.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear4.Value := StrToInt(FormatDateTime('YYYY', Date));
   sedYear3.Value := StrToInt(FormatDateTime('YYYY', Date));

   with DM2.CDS_Dept do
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
end;

procedure TGE2301S0.bbt_QueryClick(Sender: TObject);
begin
   ed_M.Text := '';                               // 품의
   ed_K.Text := '';                               // 구매
   ed_L.Text := '';                               // 접수
   ed_O.Text := '';                               // 입찰
   ed_N.Text := '';                               // 계약
   ed_A.Text := '';                               // 입고

   case rg1.ItemIndex of
      0:
         begin                                    // 구매번호
            if combx_Dept.Text <> '' then
               Search_K
            else
            begin
               ShowMessage('구매요구부서를 입력하세요!!');
               Exit;
            end;
         end;
      1:
         begin                                    // 접수번호
            Search_L;
         end;
      2:
         begin                                    // 품의번호
            Search_M;
         end;
      3:
         begin                                    // 계약번호
            case rg2.ItemIndex of
               0: Search_NC;
               1: Search_ND;
            end;
         end;
      4:
         begin                                    // 입고번호
            if combx_Dept.Text <> '' then
               Search_A
            else
            begin
               ShowMessage('구매요구부서를 입력하세요!!');
               Exit;
            end;
         end;
   end;
end;

procedure TGE2301S0.Search_A;
begin                                             // 입고번호로 조회한다.
   CDS_A.Active := False;
   with CDS_A.SQL do
   begin
      Clear;
      ADD(' select DISTINCT                                                      ');
      ADD('        B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD        MTR_NO,   ');
      ADD('	 C.MTR_NM_KOR                            MTR_NM,    ');
      ADD('	 C.SZ                                    SZ,        ');
      ADD('	 C.UNT                                   UNT,       ');
      ADD('        A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)  PUTIN_NO, ');
      ADD('        A.SUB_DOC_NO                               CONT_NO,  ');
      ADD('        B.ACPTNO                                   ACPT_NO,  ');
      ADD('        D.BID_NO                                   BID_NO,  ');
      ADD('        D.BUY_REQ_NO                               BUY_NO,   ');
      ADD('	D.CNSLT_CLS||''-''||D.DEPT_CD||''-''||D.YR||''-''||convert(char, D.SEQ)  CNSLT_NO  ');
      ADD('from    GEMDPICT A, GEMDPIDT B, GEMTCDIT C, GECNSTDT D                ');
      ADD('Where   B.PUTIN_CLS  = A.PUTIN_CLS                                    ');
      ADD('and     B.DEPT_CD    = A.DEPT_CD                                      ');
      ADD('and     B.YR         = A.YR                                           ');
      ADD('and     B.SEQ        = A.SEQ                                          ');
      ADD('and     C.ASSET_CLS  = B.ASSET_CLS                                    ');
      ADD('and     C.MTR_CD     = B.MTR_CD                                       ');
      ADD('and     C.MTR_SUBCD  = B.MTR_SUBCD                                    ');
      ADD('and     C.BUY_REQ_YN = ''Y''                                            ');
      ADD('and     B.ACPTNO     *= D.ACPTNO                                    ');
      ADD('and     A.SUB_DOC_NO  like ''N%''                               ');
      ADD('and     A.PUTIN_CLS  = :I_PUTIN_CLS                             ');
      ADD('and     A.DEPT_CD    = :I_DEPT_CD                               ');
      ADD('and     A.YR         = :I_YR                                    ');
      ADD('and     A.SEQ        = convert(integer, :I_SEQ)                                  ');
      with CDS_A.Parameters do
      begin
         ParamByName('I_PUTIN_CLS').Value := stxType5.Caption;
         ParamByName('I_DEPT_CD').Value := stxDept5.Caption;
         ParamByName('I_YR').Value := IntToStr(sedYear5.Value);
         ParamByName('I_SEQ').Value := Trim(edtNum5.Text);
      end;

   end;

   SQLWriter(CDS_A);

   CDS_A.Active := True;

   if CDS_A.RecordCount < 1 then
   begin
      ShowMessage('입력 하신 번호에 자료가 없습니다!! 확인 후 다시 하세요!!');
      Exit;
   end;

end;

procedure TGE2301S0.Search_NC;
begin                                             // 계약 일반계약으록 조회한다.
   CDS_NC.Active := False;
   with CDS_NC.SQL do
   begin
      Clear;
      ADD('select	DISTINCT                                                    ');
      ADD('  B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD     MTR_NO,    ');
      ADD('	 C.MTR_NM_KOR                            MTR_NM,    ');
      ADD('	 C.SZ                                    SZ,        ');
      ADD('	 C.UNT                                   UNT,       ');
      ADD('	 B.CONT_POINT_QTY                        QTY,       ');
      ADD('	 A.CNSLT_NO                              CNSLT_NO,  ');
      ADD('	 A.BID_NO                                BID_NO,    ');
      ADD('	 A.PUTIN_NO                              PUTIN_NO,	');
      ADD('	 B.ACPTNO                                ACPT_NO,   ');
      ADD('	 D.BUY_CLS||''-''||D.DEPT_CD||''-''||D.YR||''-''||convert(char, D.SEQ) BUY_NO     '); //2005-01-25
      ADD('from	GECDCMNT A, GECDDETT B, GEMTCDIT C, GEBRCMST D              ');
      ADD('where   B.CONT_SEND_CD = A.CONT_SEND_CD                             ');
      ADD('and     B.DEPT_CD      = A.DEPT_CD                                  ');
      ADD('and     B.YR           = A.YR                                       ');
      ADD('and     B.SEQ          = A.SEQ                                      ');
      ADD('and     C.ASSET_CLS    = B.ASSET_CLS                                ');
      ADD('and     C.MTR_CD       = B.MTR_CD                                   ');
      ADD('and     C.MTR_SUBCD    = B.MTR_SUBCD                                ');
      ADD('and     C.BUY_REQ_YN   = ''Y''                                        ');
      ADD('and     B.ACPTNO       *= D.ACPTNO                                ');
      ADD('and     A.CONT_SEND_CD = :I_CONT_SEND_CD                      ');
      ADD('and     A.DEPT_CD      = :I_DEPT_CD                           ');
      ADD('and     A.YR           = :I_YR                                ');
      ADD('and     A.SEQ          = convert(integer, :I_SEQ)                               ');
      with CDS_NC.Parameters do
      begin
         ParamByName('I_CONT_SEND_CD').Value := stxType4.Caption;
         ParamByName('I_DEPT_CD').Value := stxDept4.Caption;
         ParamByName('I_YR').Value := IntToStr(sedYear4.Value);
         ParamByName('I_SEQ').Value := Trim(edtNum4.Text);
      end;
   end;
   SQLWriter(CDS_NC);
   CDS_NC.Active := True;

   if CDS_NC.RecordCount < 1 then
   begin
      ShowMessage('입력 하신 번호에 자료가 없습니다!! 확인 후 다시 하세요!!');
      Exit;
   end;

end;

procedure TGE2301S0.Search_ND;
begin                                             // 계약의 단가계약으로 조회한다.
   CDS_ND.Active := False;
   with CDS_ND.SQL do
   begin
      Clear;
      ADD(' select DISTINCT                                                    ');
      ADD('        B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD  MTR_NO,       ');
      ADD('	 C.MTR_NM_KOR                         MTR_NM,       ');
      ADD('	 C.SZ                                 SZ,           ');
      ADD('	 C.UNT                                UNT,          ');
      ADD('	 B.CONT_QTY                           QTY,          ');
      ADD('	 A.CNSLT_NO                           CNSLT_NO,     ');
      ADD('	 A.BID_NO                             BID_NO,       ');
      ADD('	 B.BUY_REQ_NO                         BUY_NO,       ');
      ADD('	 D.ACPTNO                             ACPT_NO       ');
      ADD('from    GEUNCNCT A, GEUNCNDT B, GEMTCDIT C, GEBRCMST D              ');
      ADD('Where   B.PRC_CONT_CLS = A.PRC_CONT_CLS                             ');
      ADD('and     B.DEPT_CD      = A.DEPT_CD                                  ');
      ADD('and     B.YR           = A.YR                                       ');
      ADD('and     B.SEQ          = A.SEQ                                      ');
      ADD('and     C.ASSET_CLS    = B.ASSET_CLS                                ');
      ADD('and     C.MTR_CD       = B.MTR_CD                                   ');
      ADD('and     C.MTR_SUBCD    = B.MTR_SUBCD                                ');
      ADD('and     C.BUY_REQ_YN   = ''Y''                                        ');
      ADD('and     D.BUY_CLS   =* Substring(B.BUY_REQ_NO,1,1)                   ');
      ADD('and     D.DEPT_CD   =* rtrim(str_Replace(substring(B.BUY_REQ_NO,2,5),''-'', '' ''))        ');
      ADD('and     D.YR        =* Substring(B.BUY_REQ_NO,7,4)                   ');
      ADD('and     D.SEQ       =* convert(integer, Substring(B.BUY_REQ_NO,11,5))       ');
      ADD('and     A.PRC_CONT_CLS = :I_PRC_CONT_CLS                      ');
      ADD('and     A.DEPT_CD      = :I_DEPT_CD                           ');
      ADD('and     A.YR           = :I_YR                                ');
      ADD('and     A.SEQ          = convert(int,:I_SEQ )                         ');
      with CDS_ND.Parameters do
      begin
         ParamByName('I_PRC_CONT_CLS').Value := stxType4.Caption;
         ParamByName('I_DEPT_CD').Value := stxDept4.Caption;
         ParamByName('I_YR').Value := IntToStr(sedYear4.Value);
         ParamByName('I_SEQ').Value := Trim(edtNum4.Text);
      end;
   end;
   SQLWriter(CDS_ND);
   CDS_ND.Active := True;

   if CDS_ND.RecordCount < 1 then
   begin
      ShowMessage('입력 하신 번호에 자료가 없습니다!! 확인 후 다시 하세요!!');
      Exit;
   end;

end;

procedure TGE2301S0.Search_M;
begin                                             // 품의번호로 진행 사항을 점검한다.
   CDS_M.Active := False;
   with CDS_M do
   begin
      SQL.Clear;
      SQL.Text := SQL.Text
         + '    select  DISTINCT                                                                                     '
         + '            B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD       MTR_NO,                               '
         + '            C.MTR_NM_KOR                              MTR_NM,                                            '
         + '            C.SZ                                      SZ,                                                '
         + '            C.UNT                                     UNT,                                               '
         + '            B.CONSULT_QTY                             QTY,                                               '
         + '            B.ACPTNO                                  ACPT_NO,                                           '
         + '            B.CNSLT_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ) CNSLT_NO,            '
         + '            B.BID_NO                                  BID_NO,                                            '
         + '            B.BUY_REQ_NO                              BUY_NO,                                            '
         + '            B.CONT_NO                                 CONT_NO,                                           '
         + '            D.PUTIN_NO                                PUTIN_NO                                           '
         + '      from  GECNSTCT A, GECNSTDT B, GEMTCDIT C, GECDCMNT D                                               '
         + '     where  B.CNSLT_CLS  = A.CNSLT_CLS                                                                   '
         + '       and  B.DEPT_CD    = A.DEPT_CD                                                                     '
         + '       and  B.YR         = A.YR                                                                          '
         + '       and  B.SEQ        = A.SEQ                                                                         '
         + '       and  C.ASSET_CLS  = B.ASSET_CLS                                                                   '
         + '       and  C.MTR_CD     = B.MTR_CD                                                                      '
         + '       and  C.MTR_SUBCD  = B.MTR_SUBCD                                                                   '
         + '       and  C.BUY_REQ_YN = ''Y''                                                                         '
         + '       and  B.CNSLT_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)    *= D.CNSLT_NO     '
         + '       and  A.CNSLT_CLS  = :I_CNSLT_CLS                                                                  '
         + '       and  A.DEPT_CD    = :I_DEPT_CD                                                                    '
         + '       and  A.YR         = :I_YR                                                                         '
         + '       and  A.SEQ        = convert(integer, :I_SEQ)                                                      ';
   end;

   with CDS_M.Parameters do
   begin
      ParamByName('I_CNSLT_CLS').Value := stxType3.Caption;
      ParamByName('I_DEPT_CD').Value := stxDept3.Caption;
      ParamByName('I_YR').Value := IntToStr(sedYear3.Value);
      ParamByName('I_SEQ').Value := Trim(edtNum3.Text);
   end;
   SQLWriter(CDS_M);
   CDS_M.Active := True;

   if CDS_M.RecordCount < 1 then
   begin
      ShowMessage('입력 하신 번호에 자료가 없습니다!! 확인 후 다시 하세요!!');
      Exit;
   end;

end;

procedure TGE2301S0.Search_L;
begin                                             // 접수요구 번호로 진행 사항을 점검한다.
   CDS_L.Active := False;
   with CDS_L do
   begin

      SQL.clear;
      SQL.Text := SQL.Text
         + '   select  DISTINCT                                                                                              '
         + '           A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BUY_NO,                      '
         + '           A.ACPTNO                                 ACPT_NO,                                                     '
         + '           B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD      MTR_NO,                                         '
         + '           B.AUTH_QTY                               QTY,                                                         '
         + '           B.CNSLT_NO                               CNSLT_NO,                                                    '
         + '           B.BID_NO                                 BID_NO,                                                      '
         + '           C.MTR_NM_KOR                             MTR_NM,                                                      '
         + '           C.SZ                                     SZ,                                                          '
         + '           C.UNT                                    UNT,                                                         '
         + '           (case when D.CONT_SEND_CD is null then  null                                                          '
         + '                 else D.CONT_SEND_CD||D.DEPT_CD||replicate(''-'',5-LEN(D.DEPT_CD))||D.YR||convert(varchar,D.SEQ) '
         + '             end )  CONT_NO,                                                                                     '
         + '           (case when D.CONT_SEND_CD is null then  null                                                          '
         + '                 else D.PUTIN_NO                                                                                 '
         + '             end )  PUTIN_NO                                                                                     '
         + '                                                                                                                 '
         + '      from GEBRCMST A, GEBRDEST B, GEMTCDIT C, GECDCMNT D                                                        '
         + '     where B.BUY_CLS    = A.BUY_CLS                                                                              '
         + '       and B.DEPT_CD    = A.DEPT_CD                                                                              '
         + '       and B.YR         = A.YR                                                                                   '
         + '       and B.SEQ        = A.SEQ                                                                                  '
         + '       and C.ASSET_CLS  = B.ASSET_CLS                                                                            '
         + '       and C.MTR_CD     = B.MTR_CD                                                                               '
         + '       and C.MTR_SUBCD  = B.MTR_SUBCD                                                                            '
         + '       and C.BUY_REQ_YN = ''Y''                                                                                  '
         + '       and D.CNSLT_NO   =* B.CNSLT_NO                                                                            '
         + '       and A.ACPTNO     = :I_ACPTNO                                                                              ';
   end;
   with CDS_L.Parameters do
   begin
      ParamByName('I_ACPTNO').Value := stxType2.Caption
         + ConcatDept(stxDept2.Caption)
         + IntToStr(sedYear2.Value)
         + Trim(edtNum2.Text);
   end;
   SQLWriter(CDS_L);
   CDS_L.Active := True;

   if CDS_L.RecordCount < 1 then
   begin
      ShowMessage('입력 하신 번호에 자료가 없습니다!! 확인 후 다시 하세요!!');
      Exit;
   end;

end;

procedure TGE2301S0.Search_K;
begin                                             // 구매요구 번호로 진행 사항을 점검한다.
   CDS_K.Active := False;
   with CDS_K do
   begin
      SQL.Clear;

      SQL.Text := SQL.Text
         + ' select  DISTINCT                                                                                             '
         + '         B.ASSET_CLS||''-''||B.MTR_CD||''-''||B.MTR_SUBCD        MTR_NO,                                      '
         + '         C.MTR_NM_KOR                                            MTR_NM,                                      '
         + '         C.SZ                                                    SZ,                                          '
         + '         C.UNT                                                   UNT,                                         '
         + '         B.AUTH_QTY                                              QTY,                                         '
         + '         A.ACPTNO                                                ACPT_NO,                                     '
         + '         B.CNSLT_NO                                              CNSLT_NO,                                    '
         + '         B.BID_NO                                                BID_NO,                                      '
         + '         (case when D.CONT_SEND_CD is null then  null                                                         '
         + '              else D.CONT_SEND_CD||D.DEPT_CD||replicate(''-'',5-LEN(D.DEPT_CD))||D.YR||convert(varchar,D.SEQ) '
         + '           end )  CONT_NO,                                                                                    '
         + '         (case when D.CONT_SEND_CD is null then  null                                                         '
         + '              else D.PUTIN_NO                                                                                 '
         + '           end )  PUTIN_NO                                                                                    '
         + '     from GEBRCMST A, GEBRDEST B, GEMTCDIT C, GECDCMNT D                                                      '
         + '    where B.BUY_CLS    = A.BUY_CLS                                                                            '
         + '      and B.DEPT_CD    = A.DEPT_CD                                                                            '
         + '      and B.YR         = A.YR                                                                                 '
         + '      and B.SEQ        = A.SEQ                                                                                '
         + '      and C.ASSET_CLS  = B.ASSET_CLS                                                                          '
         + '      and C.MTR_CD     = B.MTR_CD                                                                             '
         + '      and C.MTR_SUBCD  = B.MTR_SUBCD                                                                          '
         + '      and C.BUY_REQ_YN = ''Y''                                                                                '
         + '      and D.CNSLT_NO   =* B.CNSLT_NO                                                                          '
         + '      and A.BUY_CLS    = :I_BUY_CLS                                                                           '
         + '      and A.DEPT_CD    = :I_DEPT_CD                                                                           '
         + '      and A.YR         = :I_YR                                                                                '
         + '      and A.SEQ        = convert(integer, :I_SEQ)                                                             ';

      CDS_K.Parameters.ParamByName('I_BUY_CLS').Value := stxType1.Caption;
      CDS_K.Parameters.ParamByName('I_DEPT_CD').Value := stxDept1.text;
      CDS_K.Parameters.ParamByName('I_YR').Value := IntToStr(sedYear1.Value);
      CDS_K.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum1.Text);
   end;

   SQLWriter(CDS_K);
   CDS_K.Active := True;

   if CDS_K.RecordCount < 1 then
   begin
      ShowMessage('입력 하신 번호에 자료가 없습니다!! 확인 후 다시 하세요!!');
      Exit;
   end;

end;

procedure TGE2301S0.spbDept1Click(Sender: TObject);
begin                                             // 부서코드 조회
   with CDS_Dept do
   begin
      CDS_Dept.Active := False;
      with CDS_Dept.SQL do
      begin
         Clear;
         ADD('Select   DEPT_CD,          ');
         ADD('         DEPT_NM           ');
         ADD('from    CCDEPART                 ');
         ADD('Where   DEPT_CD  = ''' + combx_Dept.Text + '''   ');
         ADD('And     GAR_DTE IS NULL          ');
      end;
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

procedure TGE2301S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbDept1Click(Sender);
end;

procedure TGE2301S0.FormActivate(Sender: TObject);
begin
   if (GE8206S0 = nil) or (Self.Handle <> GE8206S0.hCallForm) then
      Exit;
   combx_Dept.Text := sDeptCd;
   stxDept1.text := sDeptCd;
   stxDept5.Caption := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;
   GE8206S0.hCallForm := 0;
   GE8206S0.Close;
end;

procedure TGE2301S0.combx_DeptExit(Sender: TObject);
begin
   spbDept1Click(Sender);
end;

procedure TGE2301S0.CDS_KAfterScroll(DataSet: TDataSet);
begin
   ed_K.Text := stxType1.Caption + '-'
      + stxDept1.text + '-'
      + IntToStr(sedYear1.Value) + '-'
      + Trim(edtNum1.Text);
   ed_L.Text := CDS_K.FieldByName('ACPT_NO').AsString; // 접수
   ed_M.Text := CDS_K.FieldByName('CNSLT_NO').AsString; // 품의
   ed_O.Text := CDS_K.FieldByName('BID_NO').AsString; // 입찰
   ed_N.Text := CDS_K.FieldByName('CONT_NO').AsString; // 계약
   ed_A.Text := CDS_K.FieldByName('PUTIN_NO').AsString; // 입고
end;

procedure TGE2301S0.CDS_LAfterScroll(DataSet: TDataSet);
begin
   ed_L.Text := stxType2.Caption + '-'
      + stxDept2.Caption + '-'
      + IntToStr(sedYear2.Value) + '-'
      + Trim(edtNum2.Text);
   ed_K.Text := CDS_L.FieldByName('A_BUY_NO').AsString; // 구매
   ed_M.Text := CDS_L.FieldByName('CNSLT_NO').AsString; // 품의
   ed_O.Text := CDS_L.FieldByName('BID_NO').AsString; // 입찰
   ed_N.Text := CDS_L.FieldByName('CONT_NO').AsString; // 계약
   ed_A.Text := CDS_L.FieldByName('PUTIN_NO').AsString; // 입고
end;

procedure TGE2301S0.CDS_MAfterScroll(DataSet: TDataSet);
begin

   ed_M.Text := CDS_M.FieldByName('CNSLT_NO').AsString; // 품의
   ed_K.Text := CDS_M.FieldByName('BUY_NO').AsString; // 구매
   ed_L.Text := CDS_M.FieldByName('ACPT_NO').AsString; // 접수
   ed_O.Text := CDS_M.FieldByName('BID_NO').AsString; // 입찰
   ed_N.Text := CDS_M.FieldByName('CONT_NO').AsString; // 계약
   ed_A.Text := CDS_M.FieldByName('PUTIN_NO').AsString; // 입고
end;

procedure TGE2301S0.CDS_NCAfterScroll(DataSet: TDataSet);
begin
   ed_N.Text := stxType4.Caption + '-'
      + stxDept4.Caption + '-'
      + IntToStr(sedYear4.Value) + '-'
      + Trim(edtNum4.Text);
   ed_M.Text := CDS_NC.FieldByName('CNSLT_NO').AsString; // 품의
   ed_K.Text := CDS_NC.FieldByName('BUY_NO').AsString; // 구매
   ed_L.Text := CDS_NC.FieldByName('ACPT_NO').AsString; // 접수
   ed_O.Text := CDS_NC.FieldByName('BID_NO').AsString; // 입찰
   ed_A.Text := CDS_NC.FieldByName('PUTIN_NO').AsString; // 입고
end;

procedure TGE2301S0.CDS_NDAfterScroll(DataSet: TDataSet);
begin
   ed_N.Text := stxType4.Caption + '-'
      + stxDept4.Caption + '-'
      + IntToStr(sedYear4.Value) + '-'
      + Trim(edtNum4.Text);
   ed_M.Text := CDS_ND.FieldByName('CNSLT_NO').AsString; // 품의
   ed_K.Text := CDS_ND.FieldByName('BUY_NO').AsString; // 구매
   ed_L.Text := CDS_ND.FieldByName('ACPT_NO').AsString; // 접수
   ed_O.Text := CDS_ND.FieldByName('BID_NO').AsString; // 입찰
   ed_A.Text := CDS_ND.FieldByName('PUTIN_NO').AsString; // 입고
end;

procedure TGE2301S0.CDS_AAfterScroll(DataSet: TDataSet);
begin
   ed_M.Text := CDS_A.FieldByName('CNSLT_NO').AsString; // 품의
   ed_K.Text := CDS_A.FieldByName('BUY_NO').AsString; // 구매
   ed_L.Text := CDS_A.FieldByName('ACPT_NO').AsString; // 접수
   ed_O.Text := CDS_A.FieldByName('BID_NO').AsString; // 입찰
   ed_N.Text := CDS_A.FieldByName('CONT_NO').AsString; // 계약
   ed_A.Text := CDS_A.FieldByName('PUTIN_NO').AsString; // 입고
end;

procedure TGE2301S0.stxDept1Change(Sender: TObject);
begin
   combx_Dept.Text := stxDept1.Text;
   stxDept5.Caption := combx_Dept.Text;
   spbDept1Click(Sender);

end;

end.
