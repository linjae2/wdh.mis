{==============================================================================
   화일이름 : GE4502T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 계정별 검수내역서 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 자산관리입고공통 -- 자산관리입고명세 --
              물품기본정보 -- 거래처정보(+)
 ==============================================================================}
unit GE4502T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, DBCtrls,Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Buttons, Db,  
  Mask, ShellAPI;

type
  TGE4502S0 = class(TForm)
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    Label13: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    rdoSelect: TRadioGroup;
    Label3: TLabel;
    rdoName: TRadioGroup;
    ed_mgt: TEdit;
    stc_mgt: TStaticText;
    Cbo_acct1: TComboBox;
    Cbo_acct2: TComboBox;
    mke_acct1: TMaskEdit;
    mke_acct2: TMaskEdit;
    Bbt_Excel: TBitBtn;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Combx_MgtDeptnm: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure cboAcctFClick(Sender: TObject);
    procedure ed_mgtKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure mke_acct2Exit(Sender: TObject);
    procedure ed_mgtExit(Sender: TObject);
    procedure Cbo_acct2Exit(Sender: TObject);
    procedure Cbo_acct1Click(Sender: TObject);
    procedure mke_acct1Exit(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Combx_MgtDeptnmClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4502S0: TGE4502S0;

implementation

uses
    GE4502B0, GEFunc, DBT1, DBT9, DBT0;

{$R *.DFM}

procedure TGE4502S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_ACCT_CD.Close;
   Action := caFree;
   GE4502S0 := nil;

end;

procedure TGE4502S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4502S0.btnPreviewClick(Sender: TObject);
var
  sPrnFrom, sPrnEnd, cAcct1, cAcct2, mAcct1, mAcct2 : String;
  sXLS : String;  //2000-01-08이창남 추가
begin
   GE4502R0 := TGE4502R0.Create(Application);

   with GE4502R0 do begin

      //조전을 작은 것부터 입력할수 있도록 변수를 바꿔준다..
      cAcct1 := Trim(Cbo_acct1.Text);
      cAcct2 := Trim(Cbo_acct2.Text);

      mAcct1 := Trim(mke_acct1.Text);
      mAcct2 := Trim(mke_acct2.Text);

      if cAcct2 <> '' then
      begin
        if cAcct1 > cAcct2 then
        begin
           cAcct1 := Trim(Cbo_acct2.Text);
           cAcct2 := Trim(Cbo_acct1.Text);
        end;
      end;

      if mAcct2 = '    -  ' then
      begin
        mAcct2 := Trim(mke_acct1.Text);
      end;

      QRLabel4.Caption  := '부    서 :  ' + combx_MgtDept.Text + '   ' + stx_MgtDeptNm.Caption;

      QRLabel3.Caption  := '기준일자 : ' + mAcct1 + ' ~ ' + mAcct2;


       //데이터를 가지고 오는 작업
      CDSet1.Active := False;
      if (Cbo_acct1.Text <> '') and (Cbo_acct2.Text = '') then
      begin
         with CDSet1.SQL do
         begin
            ADD('      SELECT                                                                                                                                ');
            ADD('         AA.PUTIN_DTE PUTIN_DTE,                                                                                                            ');
            ADD('         AA.PUTIN_CLS PUTIN_CLS,                                                                                                            ');
            ADD('         AA.DEPT_CD DEPT_CD,                                                                                                                ');
            ADD('         AA.YR YR,                                                                                                                          ');
            ADD('         convert(float, AA.SEQ) SEQ,                                                                                                                  ');
            ADD('         AA.PUTIN_NUM PUTIN_NUM,                                                                                                            ');
            ADD('         AA.TOT_MONY TOT_MONY,                                                                                                       ');
            ADD('         AA.MTR_CNT MTR_CNT,                                                                                                          ');
            ADD('          MTR_CNT1 = (case when AA.MTR_CNT=1 then '''' else ''(외  ''||convert(char, (AA.MTR_CNT-1))||'' 건)'' end),	   ');
            //      ADD('         DECODE( AA.MTR_CNT,1, '','(외  '||( AA.MTR_CNT - 1)||' 건)')       MTR_CNT1,                                                       ');
            ADD('         CC.MTR_NM_KOR MTR_NM_KOR,                                                                                                          ');
            ADD('         CC.MTR_NM_ENG2 MTR_NM_ENG2,                                                                                                        ');
            ADD('         EE.ACCT_NM ACCT_NM,                                                                                                                ');
            ADD('         AA.ACCT_CD ACCT_CD,                                                                                                                ');
            ADD('         DD.VENDOR_NM VENDOR_NM                                                                                                             ');
            ADD('FROM (                                                                                                                                      ');
            ADD('SELECT  A.PUTIN_DTE PUTIN_DTE,                                                                                                              ');
            ADD('        B.PUTIN_CLS PUTIN_CLS,                                                                                                              ');
            ADD('        B.DEPT_CD DEPT_CD,                                                                                                                  ');
            ADD('        B.YR YR,                                                                                                                            ');
            ADD('        B.SEQ SEQ,                                                                                                                          ');
            ADD('        C.ACCT_CD ACCT_CD,                                                                                                                  ');
            ADD('        (B.PUTIN_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)) PUTIN_NUM,                                                                     ');
            ADD('        SUM(B.PUTIN_MONY) TOT_MONY,                                                                                                         ');
            ADD('        COUNT(B.MTR_CD) MTR_CNT,                                                                                                            ');
            ADD('        A.VENDOR_CD VENDOR_CD                                                                                                               ');
            ADD('  FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C                                                                                                   ');
            ADD(' WHERE B.PUTIN_CLS   = A.PUTIN_CLS                                                                                                          ');
            ADD('   AND B.DEPT_CD     = A.DEPT_CD                                                                                                            ');
            ADD('   AND B.YR          = A.YR                                                                                                                 ');
            ADD('   AND B.SEQ         = A.SEQ                                                                                                                ');
            ADD('   AND C.ASSET_CLS    = B.ASSET_CLS                                                                                                         ');
            ADD('   AND C.MTR_CD       = B.MTR_CD                                                                                                            ');
            ADD('   AND C.MTR_SUBCD    = B.MTR_SUBCD                                                                                                         ');
            ADD('   AND A.PUTIN_CLS    = ''A''                                                                                                                 ');
            if (combx_MgtDept.Text) <> '' then
            ADD('   AND A.DEPT_CD      = '''+combx_MgtDept.Text+'''                                                                                                           ');
            ADD('   AND A.PUTIN_DTE BETWEEN  '''+mAcct1+''' AND '''+mAcct2+'''                                                                                   ');
            if Trim(cAcct1) <> '' then
            ADD('   AND C.ACCT_CD BETWEEN isnull('''+cAcct1+''', C.ACCT_CD) AND isnull('''+cAcct1+''', C.ACCT_CD)                                                          ');
            ADD('GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD ) AA, GEMDPIDT BB, GEMTCDIT CC, GEVNDIFT DD, GCCACCTT EE  ');
            ADD('WHERE AA.PUTIN_CLS = BB.PUTIN_CLS                                                                                                           ');
            ADD('AND AA.DEPT_CD     = BB.DEPT_CD                                                                                                             ');
            ADD('AND AA.YR          = BB.YR                                                                                                                  ');
            ADD('AND AA.SEQ         = BB.SEQ                                                                                                                 ');
            ADD('AND BB.ASSET_CLS = CC.ASSET_CLS                                                                                                             ');
            ADD('AND BB.MTR_CD    = CC.MTR_CD                                                                                                                ');
            ADD('AND BB.MTR_SUBCD = CC.MTR_SUBCD                                                                                                             ');
            ADD('AND AA.VENDOR_CD *= DD.VENDOR_CD                                                                                                          ');
            ADD('AND AA.ACCT_CD   *= EE.ACCT_CD                                                                                                            ');
            ADD('  AND (AA.ACCT_CD||convert(char, BB.LINE_NO))  in (SELECT  G.ACCT_CD||convert(char, MIN(F.LINE_NO))                                          ');
            //      ADD('AND (AA.ACCT_CD, BB.LINE_NO)  in (SELECT  G.ACCT_CD, MIN(F.LINE_NO)                                                                         ');
            ADD('                                    FROM GEMDPIDT F , GEMTCDIT G                                                                            ');
            ADD('                                   WHERE F.PUTIN_CLS = BB.PUTIN_CLS                                                                         ');
            ADD('                                     AND F.DEPT_CD   = BB.DEPT_CD                                                                           ');
            ADD('                                     AND F.YR        = BB.YR                                                                                ');
            ADD('                                     AND F.SEQ       = BB.SEQ                                                                               ');
            ADD('                                     AND G.ASSET_CLS = F.ASSET_CLS                                                                          ');
            ADD('                                     AND G.MTR_CD    = F.MTR_CD                                                                             ');
            ADD('                                     AND G.MTR_SUBCD = F.MTR_SUBCD                                                                          ');
            ADD('                                  GROUP BY G.ACCT_CD    )                                                                                   ');

         end;
      end
      else
      begin
         with CDSet1.SQL do
         begin
            ADD('      SELECT                                                                                                                                ');
            ADD('         AA.PUTIN_DTE PUTIN_DTE,                                                                                                            ');
            ADD('         AA.PUTIN_CLS PUTIN_CLS,                                                                                                            ');
            ADD('         AA.DEPT_CD DEPT_CD,                                                                                                                ');
            ADD('         AA.YR YR,                                                                                                                          ');
            ADD('         convert(float, AA.SEQ) SEQ,                                                                                                                  ');
            ADD('         AA.PUTIN_NUM PUTIN_NUM,                                                                                                            ');
            ADD('        AA.TOT_MONY TOT_MONY,                                                                                                       ');
            ADD('         AA.MTR_CNT MTR_CNT,                                                                                                          ');
            ADD('          MTR_CNT1 = (case when AA.MTR_CNT=1 then '''' else ''(외  ''||convert(char, (AA.MTR_CNT-1))||'' 건)'' end),	   ');
            //      ADD('         DECODE( AA.MTR_CNT,1, '','(외  '||( AA.MTR_CNT - 1)||' 건)')       MTR_CNT1,                                                       ');
            ADD('         CC.MTR_NM_KOR MTR_NM_KOR,                                                                                                          ');
            ADD('         CC.MTR_NM_ENG2 MTR_NM_ENG2,                                                                                                        ');
            ADD('         EE.ACCT_NM ACCT_NM,                                                                                                                ');
            ADD('         AA.ACCT_CD ACCT_CD,                                                                                                                ');
            ADD('         DD.VENDOR_NM VENDOR_NM                                                                                                             ');
            ADD('FROM (                                                                                                                                      ');
            ADD('SELECT  A.PUTIN_DTE PUTIN_DTE,                                                                                                              ');
            ADD('        B.PUTIN_CLS PUTIN_CLS,                                                                                                              ');
            ADD('        B.DEPT_CD DEPT_CD,                                                                                                                  ');
            ADD('        B.YR YR,                                                                                                                            ');
            ADD('        B.SEQ SEQ,                                                                                                                          ');
            ADD('        C.ACCT_CD ACCT_CD,                                                                                                                  ');
            ADD('        (B.PUTIN_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)) PUTIN_NUM,                                                                     ');
            ADD('        SUM(B.PUTIN_MONY) TOT_MONY,                                                                                                         ');
            ADD('        COUNT(B.MTR_CD) MTR_CNT,                                                                                                            ');
            ADD('        A.VENDOR_CD VENDOR_CD                                                                                                               ');
            ADD('  FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C                                                                                                   ');
            ADD(' WHERE B.PUTIN_CLS   = A.PUTIN_CLS                                                                                                          ');
            ADD('   AND B.DEPT_CD     = A.DEPT_CD                                                                                                            ');
            ADD('   AND B.YR          = A.YR                                                                                                                 ');
            ADD('   AND B.SEQ         = A.SEQ                                                                                                                ');
            ADD('   AND C.ASSET_CLS    = B.ASSET_CLS                                                                                                         ');
            ADD('   AND C.MTR_CD       = B.MTR_CD                                                                                                            ');
            ADD('   AND C.MTR_SUBCD    = B.MTR_SUBCD                                                                                                         ');
            ADD('   AND A.PUTIN_CLS    = ''A''                                                                                                                 ');
            if (combx_MgtDept.Text) <> '' then
            ADD('   AND A.DEPT_CD      = '''+combx_MgtDept.Text+'''                                                                                                           ');
            ADD('   AND A.PUTIN_DTE BETWEEN  '''+mAcct1+''' AND '''+mAcct2+'''                                                                                   ');
            if Trim(cAcct1) <> '' then
            ADD('   AND C.ACCT_CD BETWEEN isnull('''+cAcct1+''', C.ACCT_CD) AND isnull('''+cAcct2+''', C.ACCT_CD)                                                          ');
            ADD('GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD ) AA, GEMDPIDT BB, GEMTCDIT CC, GEVNDIFT DD, GCCACCTT EE  ');
            ADD('WHERE AA.PUTIN_CLS = BB.PUTIN_CLS                                                                                                           ');
            ADD('AND AA.DEPT_CD     = BB.DEPT_CD                                                                                                             ');
            ADD('AND AA.YR          = BB.YR                                                                                                                  ');
            ADD('AND AA.SEQ         = BB.SEQ                                                                                                                 ');
            ADD('AND BB.ASSET_CLS = CC.ASSET_CLS                                                                                                             ');
            ADD('AND BB.MTR_CD    = CC.MTR_CD                                                                                                                ');
            ADD('AND BB.MTR_SUBCD = CC.MTR_SUBCD                                                                                                             ');
            ADD('AND AA.VENDOR_CD *= DD.VENDOR_CD                                                                                                          ');
            ADD('AND AA.ACCT_CD   *= EE.ACCT_CD                                                                                                            ');
            ADD('  AND (AA.ACCT_CD||convert(char, BB.LINE_NO))  in (SELECT  G.ACCT_CD||convert(char, MIN(F.LINE_NO))                                          ');
            //      ADD('AND (AA.ACCT_CD, BB.LINE_NO)  in (SELECT  G.ACCT_CD, MIN(F.LINE_NO)                                                                         ');
            ADD('                                    FROM GEMDPIDT F , GEMTCDIT G                                                                            ');
            ADD('                                   WHERE F.PUTIN_CLS = BB.PUTIN_CLS                                                                         ');
            ADD('                                     AND F.DEPT_CD   = BB.DEPT_CD                                                                           ');
            ADD('                                     AND F.YR        = BB.YR                                                                                ');
            ADD('                                     AND F.SEQ       = BB.SEQ                                                                               ');
            ADD('                                     AND G.ASSET_CLS = F.ASSET_CLS                                                                          ');
            ADD('                                     AND G.MTR_CD    = F.MTR_CD                                                                             ');
            ADD('                                     AND G.MTR_SUBCD = F.MTR_SUBCD                                                                          ');
            ADD('                                  GROUP BY G.ACCT_CD    )                                                                                   ');
         end;
      end;
      if (rdoSelect.ItemIndex = 0) then
           CDSet1.SQL.Add( 'order by ACCT_CD,PUTIN_DTE,PUTIN_NUM')
      else
           CDSet1.SQL.Add( 'order by ACCT_CD,PUTIN_DTE,VENDOR_NM');

      CDSet1.Active := True;


   end;   //with의 끝

   if (GE4502R0.CDSet1.RecordCount < 1) then
   begin
      MessageBox(Self.Handle, '출력할 자료가 없습니다.', '확인', MB_ICONINFORMATION);
      Exit;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Excel' then
   begin{ 엑셀저장버튼클릭시... }
      AddTitle(GE4502R0.CDSet1);
      if cAcct1 = cAcct2 then
        sXLS := cAcct1
      else sXLS := cAcct1 + '_' + cAcct2;

      sXLS := sXLS + '계정검수내역서';

      if mAcct1 = mAcct2 then
        sXLS := sXLS + mAcct1
      else sXLS := sXLS + mAcct1 + '_' + mAcct2;
      PutData(GE4502R0.CDSet1, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );

   end
   else if (TBitBtn(Sender).Name = 'btnPreview') then
      GE4502R0.QuickRep1.PreviewModal
   else
     GE4502R0.QuickRep1.Print;

   GE4502R0.CDSet1.Active := False;
   GE4502R0.Free;
end;

procedure TGE4502S0.cboAcctFClick(Sender: TObject);
begin
{   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;}
end;

procedure TGE4502S0.ed_mgtKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    stc_mgt.Caption := GetDeptNm(ed_mgt.Text);
    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_mgt.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14      
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        Cbo_acct1.Items.Add(FieldByName('ACCT_CD').AsString);
        Cbo_acct2.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;

  end;
end;

procedure TGE4502S0.FormKeyPress(Sender: TObject; var Key: Char);
begin
//   if key = #13 then
//      PostMessage(ActiveControl.Handle,WM_KEYDOWN,VK_TAB,0);
end;

procedure TGE4502S0.mke_acct2Exit(Sender: TObject);
begin
   if mke_acct2.Text = '    -  ' then Exit;

   if mke_acct1.Text > mke_acct2.Text then
   begin
      MessageDlg('입력하신 날짜가 조건에 맞지 않습니다' + #13 +
                 '먼저 입력하신 '+ mke_acct1.Text +' 보다 이후날짜를 입력하셔야만 합니다.',mtWarning,[mbOk],0);
      mke_acct2.Text := '    -  ';
      mke_acct2.SetFocus;
   end;
end;

procedure TGE4502S0.ed_mgtExit(Sender: TObject);
begin
  ed_mgt.Text := UpperCase(ed_mgt.Text);
end;

procedure TGE4502S0.Cbo_acct2Exit(Sender: TObject);
begin
   if Cbo_acct2.Text = '' then Exit;  // Cbo_acct2에 조건이 없으면 단일 계정과목만을 조회하기 위함
end;

procedure TGE4502S0.Cbo_acct1Click(Sender: TObject);
begin
  Cbo_acct2.Text :=   Cbo_acct1.Text;
end;

procedure TGE4502S0.mke_acct1Exit(Sender: TObject);

begin
   mke_acct2.Text := FormatDateTime('yyyy-mm-dd', LastDay(StrToDate(mke_acct1.Text))); //2001-01-이창남 추가.
   
end;

procedure TGE4502S0.combx_MgtDeptClick(Sender: TObject);
begin
   
   if combx_MgtDept.Text = '' then exit;

   with DM9 do
   begin
     ADOQuery1.Active := False;
     ADOQuery1.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     ADOQuery1.Active := True;
     stx_MgtDeptNm.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
     Combx_MgtDeptnm.text  := ADOQuery1.FieldByName('DEPT_NM').AsString;
   end;

    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := '';  //2005-02-16
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        Cbo_acct1.Items.Add(FieldByName('ACCT_CD').AsString);
        Cbo_acct2.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;

end;

procedure TGE4502S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4502S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption   := Combx_MgtDeptnm.Text;
   combx_MgtDeptClick(sender);
end;

procedure TGE4502S0.FormCreate(Sender: TObject);
begin
mke_acct1.Text := FormatDateTime('yyyy-mm-01', date);
mke_acct2.Text := FormatDateTime('yyyy-mm-dd', LastDay(date));
  with DM9.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      DM9.CDSet_Eqal.Active := False;
      DM9.CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := FieldbyName('MGT_DEPT_CD').AsString;
      DM9.CDSet_Eqal.Active := True;      
      combx_MgtDeptnm.Items.Add(DM9.CDSet_Eqal.FieldByName('DEPT_NM').AsString);     // 관리부서코드
      Next;
    end;
  end;


  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
end;

end.

