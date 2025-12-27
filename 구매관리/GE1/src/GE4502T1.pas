{==============================================================================
   화일이름 : GE4502T1.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 계정별 검수내역서 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 자산관리입고공통 -- 자산관리입고명세 --
              물품기본정보 -- 거래처정보(+)
 ==============================================================================}
unit GE4502T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, DBCtrls,Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Buttons, Db,    
  Mask, ShellAPI;

type
  TGE4502S1 = class(TForm)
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
    btnPrint1: TBitBtn;
    btnPreview1: TBitBtn;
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
    procedure ed_mgtChange(Sender: TObject);
    procedure btnPreview1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4502S1: TGE4502S1;

implementation

uses
    GE4502B1, GEFunc, DBT1, ge4502b2, DBT0;

{$R *.DFM}

procedure TGE4502S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_ACCT_CD.Close;
   Action := caFree;
   GE4502S1 := nil;
end;

procedure TGE4502S1.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4502S1.btnPreviewClick(Sender: TObject);
var
  sPrnFrom, sPrnEnd, cAcct1, cAcct2, mAcct1, mAcct2 : String;
  sXLS : String;  //2000-01-08이창남 추가
begin
   GE4502R1 := TGE4502R1.Create(Application);

   with GE4502R1 do begin

      //조전을 작은 것부터 입력할수 있도록 변수를 바꿔준다..
      cAcct1 := Cbo_acct1.Text;
      cAcct2 := Cbo_acct2.Text;

      mAcct1 := mke_acct1.Text;
      mAcct2 := mke_acct2.Text;

      if cAcct2 <> '' then
      begin
        if cAcct1 > cAcct2 then
        begin
           cAcct1 := Cbo_acct2.Text;
           cAcct2 := Cbo_acct1.Text;
        end;
      end;

      if mAcct2 = '    -  ' then
      begin
        mAcct2 := mke_acct1.Text;
      end;

      QRLabel4.Caption  := '부    서 :  ' + ed_mgt.Text + '   ' + stc_mgt.Caption;
      QRLabel3.Caption  := '기준일자 : ' + mAcct1 + ' ~ ' + mAcct2;


       //데이터를 가지고 오는 작업
      CDSet1.Active := False;
      if (Cbo_acct1.Text <> '') and (Cbo_acct2.Text = '') then
      begin
         with CDSet1.SQL do begin
          ADD('SELECT                                                                                                         ');
          ADD('          AA.CONT_DTE                     CONT_DTE,                                                            ');
          ADD('          AA.CONT_EDTE                    CONT_EDTE,                                                           ');
          ADD('          AA.CONT_SEND_CD                 CONT_SEND_CD,                                                        ');
          ADD('          AA.DEPT_CD                      DEPT_CD,                                                             ');
          ADD('          AA.YR                           YR,                                                                  ');
          ADD('          convert(float, AA.SEQ)                          SEQ,                                                           ');
          ADD('          AA.CONT_NUM                     CONT_NUM,                                                            ');
          ADD('          AA.TOT_MONY                     TOT_MONY,                                                      ');
          ADD('          AA.MTR_CNT                      MTR_CNT,                                                       ');
//						ADD('select CONV_QTY=(case when isnull(CONV_QTY,1)=0  then 1 else isnull(CONV_QTY,1) end),   ');
          ADD('          MTR_CNT1 = (case when AA.MTR_CNT=1 then '''' else ''(외  ''||convert(char, (AA.MTR_CNT-1))||'' 건)'' end),	   ');
          ADD('          CC.MTR_NM_KOR                   MTR_NM_KOR,                                                          ');
          ADD('          CC.MTR_NM_ENG2                  MTR_NM_ENG2,                                                         ');
          ADD('          EE.ACCT_NM                      ACCT_NM,                                                             ');
          ADD('          AA.ACCT_CD                      ACCT_CD,                                                             ');
          ADD('          DD.VENDOR_NM                    VENDOR_NM                                                            ');
          ADD('FROM ( SELECT  A.CONT_DTE           CONT_DTE,                                                                  ');
          ADD('               A.CONT_EDTE          CONT_EDTE,                                                                 ');
          ADD('               B.CONT_SEND_CD       CONT_SEND_CD,                                                              ');
          ADD('               B.DEPT_CD            DEPT_CD,                                                                   ');
          ADD('               B.YR                 YR,                                                                        ');
          ADD('               convert(float, B.SEQ)                SEQ,                                                                       ');
          ADD('               C.ACCT_CD            ACCT_CD,                                                                   ');
          ADD('               (B.CONT_SEND_CD||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)) CONT_NUM,                               ');
          ADD('               SUM(B.MONY)          TOT_MONY,                                                                  ');
          ADD('               COUNT(B.MTR_CD)      MTR_CNT,                                                                   ');
          ADD('               A.VENDOR_CD VENDOR_CD                                                                           ');
          ADD('         FROM GECDCMNT A, GECDDETT B, GEMTCDIT C                                                               ');
          ADD('        WHERE B.CONT_SEND_CD   = A.CONT_SEND_CD                                                                ');
          ADD('          AND B.DEPT_CD        = A.DEPT_CD                                                                     ');
          ADD('          AND B.YR             = A.YR                                                                          ');
          ADD('          AND B.SEQ            = A.SEQ                                                                         ');
          ADD('          AND C.ASSET_CLS      = B.ASSET_CLS                                                                   ');
          ADD('          AND C.MTR_CD         = B.MTR_CD                                                                      ');
          ADD('          AND C.MTR_SUBCD      = B.MTR_SUBCD                                                                   ');
          ADD('          AND A.CONT_SEND_CD   = ''R''                                                                           ');
          ADD('          AND A.DEPT_CD        = '''+ed_mgt.Text+'''                                                                     ');
          ADD('          AND A.CONT_DTE BETWEEN  '''+mAcct1+''' AND '''+mAcct2+'''                                                ');
          if Trim(cAcct1) <> '' then
	          ADD('          AND C.ACCT_CD  BETWEEN  isnull('''+cAcct1+''', C.ACCT_CD) AND isnull('''+cAcct1+''', C.ACCT_CD)                    ');
          ADD('       GROUP BY A.CONT_DTE, A.CONT_EDTE, B.CONT_SEND_CD, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD ) AA,  ');
          ADD('       GECDDETT BB, GEMTCDIT CC, GEVNDIFT DD, GCCACCTT EE                                                      ');
          ADD('WHERE AA.CONT_SEND_CD = BB.CONT_SEND_CD                                                                        ');
          ADD('  AND AA.DEPT_CD     = BB.DEPT_CD                                                                              ');
          ADD('  AND AA.YR          = BB.YR                                                                                   ');
          ADD('  AND AA.SEQ         = BB.SEQ                                                                                  ');
          ADD('  AND BB.ASSET_CLS   = CC.ASSET_CLS                                                                            ');
          ADD('  AND BB.MTR_CD      = CC.MTR_CD                                                                               ');
          ADD('  AND BB.MTR_SUBCD   = CC.MTR_SUBCD                                                                            ');
          ADD('  AND AA.VENDOR_CD   *= DD.VENDOR_CD                                                                         ');
          ADD('  AND AA.ACCT_CD     *= EE.ACCT_CD                                                                           ');
          ADD('  AND (AA.ACCT_CD||convert(char, BB.LINE_NO))  in (SELECT  G.ACCT_CD||convert(char, MIN(F.LINE_NO))                                          ');
          ADD('                                      FROM GECDDETT F , GEMTCDIT G                                             ');
          ADD('                                     WHERE F.CONT_SEND_CD = BB.CONT_SEND_CD                                    ');
          ADD('                                       AND F.DEPT_CD   = BB.DEPT_CD                                            ');
          ADD('                                       AND F.YR        = BB.YR                                                 ');
          ADD('                                       AND F.SEQ       = BB.SEQ                                                ');
          ADD('                                       AND G.ASSET_CLS = F.ASSET_CLS                                           ');
          ADD('                                       AND G.MTR_CD    = F.MTR_CD                                              ');
          ADD('                                       AND G.MTR_SUBCD = F.MTR_SUBCD                                           ');
          ADD('                                    GROUP BY G.ACCT_CD    )                                           ');
{               ParamByName('deptcd_p').Value      := ed_mgt.Text;
               ParamByName('acctcd_p1').Value     := cAcct1;
               ParamByName('acctcd_p2').Value     := cAcct1;
               ParamByName('putindte_p1').Value   := mAcct1;
               ParamByName('putindte_p2').Value   := mAcct2;}
          end;
      end
      else
      begin
         with CDSet1.SQL do begin
          ADD('SELECT                                                                                                         ');
          ADD('          AA.CONT_DTE                     CONT_DTE,                                                            ');
          ADD('          AA.CONT_EDTE                    CONT_EDTE,                                                           ');
          ADD('          AA.CONT_SEND_CD                 CONT_SEND_CD,                                                        ');
          ADD('          AA.DEPT_CD                      DEPT_CD,                                                             ');
          ADD('          AA.YR                           YR,                                                                  ');
          ADD('          convert(float, AA.SEQ)                          SEQ,                                                           ');
          ADD('          AA.CONT_NUM                     CONT_NUM,                                                            ');
          ADD('          AA.TOT_MONY                     TOT_MONY,                                                      ');
          ADD('          AA.MTR_CNT                      MTR_CNT,                                                       ');
//						ADD('select CONV_QTY=(case when isnull(CONV_QTY,1)=0  then 1 else isnull(CONV_QTY,1) end),   ');
          ADD('          MTR_CNT1 = (case when AA.MTR_CNT=1 then '''' else ''(외  ''||convert(char, (AA.MTR_CNT-1))||'' 건)'' end),	   ');
          ADD('          CC.MTR_NM_KOR                   MTR_NM_KOR,                                                          ');
          ADD('          CC.MTR_NM_ENG2                  MTR_NM_ENG2,                                                         ');
          ADD('          EE.ACCT_NM                      ACCT_NM,                                                             ');
          ADD('          AA.ACCT_CD                      ACCT_CD,                                                             ');
          ADD('          DD.VENDOR_NM                    VENDOR_NM                                                            ');
          ADD('FROM ( SELECT  A.CONT_DTE           CONT_DTE,                                                                  ');
          ADD('               A.CONT_EDTE          CONT_EDTE,                                                                 ');
          ADD('               B.CONT_SEND_CD       CONT_SEND_CD,                                                              ');
          ADD('               B.DEPT_CD            DEPT_CD,                                                                   ');
          ADD('               B.YR                 YR,                                                                        ');
          ADD('               convert(float, B.SEQ)                SEQ,                                                                       ');
          ADD('               C.ACCT_CD            ACCT_CD,                                                                   ');
          ADD('               (B.CONT_SEND_CD||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)) CONT_NUM,                               ');
          ADD('               SUM(B.MONY)          TOT_MONY,                                                                  ');
          ADD('               COUNT(B.MTR_CD)      MTR_CNT,                                                                   ');
          ADD('               A.VENDOR_CD VENDOR_CD                                                                           ');
          ADD('         FROM GECDCMNT A, GECDDETT B, GEMTCDIT C                                                               ');
          ADD('        WHERE B.CONT_SEND_CD   = A.CONT_SEND_CD                                                                ');
          ADD('          AND B.DEPT_CD        = A.DEPT_CD                                                                     ');
          ADD('          AND B.YR             = A.YR                                                                          ');
          ADD('          AND B.SEQ            = A.SEQ                                                                         ');
          ADD('          AND C.ASSET_CLS      = B.ASSET_CLS                                                                   ');
          ADD('          AND C.MTR_CD         = B.MTR_CD                                                                      ');
          ADD('          AND C.MTR_SUBCD      = B.MTR_SUBCD                                                                   ');
          ADD('          AND A.CONT_SEND_CD   = ''R''                                                                           ');
          ADD('          AND A.DEPT_CD        = '''+ed_mgt.Text+'''                                                                     ');
          ADD('          AND A.CONT_DTE BETWEEN  '''+mAcct1+''' AND '''+mAcct2+'''                                                ');
          if Trim(cAcct1) <> '' then
	          ADD('          AND C.ACCT_CD  BETWEEN  isnull('''+cAcct1+''', C.ACCT_CD) AND isnull('''+cAcct2+''', C.ACCT_CD)                    ');
          ADD('       GROUP BY A.CONT_DTE, A.CONT_EDTE, B.CONT_SEND_CD, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD ) AA,  ');
          ADD('       GECDDETT BB, GEMTCDIT CC, GEVNDIFT DD, GCCACCTT EE                                                      ');
          ADD('WHERE AA.CONT_SEND_CD = BB.CONT_SEND_CD                                                                        ');
          ADD('  AND AA.DEPT_CD     = BB.DEPT_CD                                                                              ');
          ADD('  AND AA.YR          = BB.YR                                                                                   ');
          ADD('  AND AA.SEQ         = BB.SEQ                                                                                  ');
          ADD('  AND BB.ASSET_CLS   = CC.ASSET_CLS                                                                            ');
          ADD('  AND BB.MTR_CD      = CC.MTR_CD                                                                               ');
          ADD('  AND BB.MTR_SUBCD   = CC.MTR_SUBCD                                                                            ');
          ADD('  AND AA.VENDOR_CD   *= DD.VENDOR_CD                                                                         ');
          ADD('  AND AA.ACCT_CD     *= EE.ACCT_CD                                                                           ');
          ADD('  AND (AA.ACCT_CD||convert(char, BB.LINE_NO))  in (SELECT  G.ACCT_CD||convert(char, MIN(F.LINE_NO))                                          ');
          ADD('                                      FROM GECDDETT F , GEMTCDIT G                                             ');
          ADD('                                     WHERE F.CONT_SEND_CD = BB.CONT_SEND_CD                                    ');
          ADD('                                       AND F.DEPT_CD   = BB.DEPT_CD                                            ');
          ADD('                                       AND F.YR        = BB.YR                                                 ');
          ADD('                                       AND F.SEQ       = BB.SEQ                                                ');
          ADD('                                       AND G.ASSET_CLS = F.ASSET_CLS                                           ');
          ADD('                                       AND G.MTR_CD    = F.MTR_CD                                              ');
          ADD('                                       AND G.MTR_SUBCD = F.MTR_SUBCD                                           ');
          ADD('                                    GROUP BY G.ACCT_CD    )                                           ');

{               ParamByName('deptcd_p').Value      := ed_mgt.Text;
               ParamByName('acctcd_p1').Value     := cAcct1;
               ParamByName('acctcd_p2').Value     := cAcct2;
               ParamByName('putindte_p1').Value   := mAcct1;
               ParamByName('putindte_p2').Value   := mAcct2;}
        end;
      end;
    CDSet1.Active := True;

   if (rdoSelect.ItemIndex = 0) then
//       CDSet1.IndexFieldNames := 'ACCT_CD;CONT_DTE;CONT_NUM'
   else
//       CDSet1.IndexFieldNames := 'ACCT_CD;CONT_DTE;VENDOR_NM';

   end;   //with의 끝

   if (GE4502R1.CDSet1.RecordCount < 1) then
   begin
      MessageBox(Self.Handle, '출력할 자료가 없습니다.', '확인', MB_ICONINFORMATION);
      Exit;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Excel' then
   begin{ 엑셀저장버튼클릭시... }
      AddTitle(GE4502R1.CDSet1);
      if cAcct1 = cAcct2 then
        sXLS := cAcct1
      else sXLS := cAcct1 + '_' + cAcct2;

      sXLS := sXLS + '계정 납품지시내역서';

      if mAcct1 = mAcct2 then
        sXLS := sXLS + mAcct1
      else sXLS := sXLS + mAcct1 + '_' + mAcct2;
      PutData(GE4502R1.CDSet1, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
//         ShellExecute(handle, PChar('OPEN'), PChar('계정검수내역서' + '.xls'), '', '', SW_SHOW );

   end
   else if (TBitBtn(Sender).Name = 'btnPreview') then
      GE4502R1.QuickRep1.PreviewModal
   else
     GE4502R1.QuickRep1.Print;

   GE4502R1.CDSet1.Active := False;
   GE4502R1.Free;
end;

procedure TGE4502S1.cboAcctFClick(Sender: TObject);
begin
{   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;}
end;

procedure TGE4502S1.ed_mgtKeyPress(Sender: TObject; var Key: Char);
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

procedure TGE4502S1.FormKeyPress(Sender: TObject; var Key: Char);
begin
//   if key = #13 then
//      PostMessage(ActiveControl.Handle,WM_KEYDOWN,VK_TAB,0);
end;

procedure TGE4502S1.mke_acct2Exit(Sender: TObject);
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

procedure TGE4502S1.ed_mgtExit(Sender: TObject);
begin
  ed_mgt.Text := UpperCase(ed_mgt.Text);
end;

procedure TGE4502S1.Cbo_acct2Exit(Sender: TObject);
begin
   if Cbo_acct2.Text = '' then Exit;  // Cbo_acct2에 조건이 없으면 단일 계정과목만을 조회하기 위함


end;

procedure TGE4502S1.Cbo_acct1Click(Sender: TObject);
begin
  Cbo_acct2.Text :=   Cbo_acct1.Text;
end;

procedure TGE4502S1.mke_acct1Exit(Sender: TObject);
begin
   mke_acct2.Text := mke_acct1.Text; //2001-01-이창남 추가.
end;

procedure TGE4502S1.ed_mgtChange(Sender: TObject);
begin
  if (ed_mgt.Text = 'SVNU') then begin
      btnPrint1.Visible         := TRUE;
      btnPrint1.enabled         := TRUE;
      btnPreview1.Visible       := TRUE;
      btnPreview1.enabled       := TRUE;

      btnPrint.Visible         := FALSE;
      btnPrint.enabled         := FALSE;
      btnPreview.Visible       := FALSE;
      btnPreview.enabled       := FALSE;
  end
  else begin
      btnPrint.Visible         := TRUE;
      btnPrint.enabled         := TRUE;
      btnPreview.Visible       := TRUE;
      btnPreview.enabled       := TRUE;

      btnPrint1.Visible        := FALSE;
      btnPrint1.enabled        := FALSE;
      btnPreview1.Visible      := FALSE;
      btnPreview1.enabled      := FALSE;
  end;
end;

procedure TGE4502S1.btnPreview1Click(Sender: TObject);
var
  sPrnFrom, sPrnEnd, cAcct1, cAcct2, mAcct1, mAcct2 : String;
  sXLS : String;  //2000-01-08이창남 추가
begin
   GE4502R2 := TGE4502R2.Create(Application);

   with GE4502R2 do begin

      //조전을 작은 것부터 입력할수 있도록 변수를 바꿔준다..
      cAcct1 := Cbo_acct1.Text;
      cAcct2 := Cbo_acct2.Text;

      mAcct1 := mke_acct1.Text;
      mAcct2 := mke_acct2.Text;

      if cAcct2 <> '' then
      begin
        if cAcct1 > cAcct2 then
        begin
           cAcct1 := Cbo_acct2.Text;
           cAcct2 := Cbo_acct1.Text;
        end;
      end;

      if mAcct2 = '    -  ' then
      begin
        mAcct2 := mke_acct1.Text;
      end;

      QRLabel4.Caption  := '부    서 :  ' + ed_mgt.Text + '   ' + stc_mgt.Caption;
      QRLabel3.Caption  := '기준일자 : ' + mAcct1 + ' ~ ' + mAcct2;

      QRLabel19.Caption  := '부    서 :  ' + ed_mgt.Text + '   ' + stc_mgt.Caption;
      QRLabel20.Caption  := '기준일자 : ' + mAcct1 + ' ~ ' + mAcct2;

       //데이터를 가지고 오는 작업
      CDSet1.Active := False;
      if (Cbo_acct1.Text <> '') and (Cbo_acct2.Text = '') then
      begin
         with CDSet1.SQL do begin
          ADD('SELECT                                                                                                         ');
          ADD('          AA.CONT_DTE                     CONT_DTE,                                                            ');
          ADD('          AA.CONT_EDTE                    CONT_EDTE,                                                           ');
          ADD('          AA.CONT_SEND_CD                 CONT_SEND_CD,                                                        ');
          ADD('          AA.DEPT_CD                      DEPT_CD,                                                             ');
          ADD('          AA.YR                           YR,                                                                  ');
          ADD('          convert(float, AA.SEQ)                          SEQ,                                                           ');
          ADD('          AA.CONT_NUM                     CONT_NUM,                                                            ');
          ADD('          AA.TOT_MONY                     TOT_MONY,                                                      ');
          ADD('          AA.MTR_CNT                      MTR_CNT,                                                       ');
//						ADD('select CONV_QTY=(case when isnull(CONV_QTY,1)=0  then 1 else isnull(CONV_QTY,1) end),   ');
          ADD('          MTR_CNT1 = (case when AA.MTR_CNT=1 then '''' else ''(외  ''||convert(char, (AA.MTR_CNT-1))||'' 건)'' end),	   ');
          ADD('          CC.MTR_NM_KOR                   MTR_NM_KOR,                                                          ');
          ADD('          CC.MTR_NM_ENG2                  MTR_NM_ENG2,                                                         ');
          ADD('          EE.ACCT_NM                      ACCT_NM,                                                             ');
          ADD('          AA.ACCT_CD                      ACCT_CD,                                                             ');
          ADD('          DD.VENDOR_NM                    VENDOR_NM                                                            ');
          ADD('FROM ( SELECT  A.CONT_DTE           CONT_DTE,                                                                  ');
          ADD('               A.CONT_EDTE          CONT_EDTE,                                                                 ');
          ADD('               B.CONT_SEND_CD       CONT_SEND_CD,                                                              ');
          ADD('               B.DEPT_CD            DEPT_CD,                                                                   ');
          ADD('               B.YR                 YR,                                                                        ');
          ADD('               convert(float, B.SEQ)                SEQ,                                                                       ');
          ADD('               C.ACCT_CD            ACCT_CD,                                                                   ');
          ADD('               (B.CONT_SEND_CD||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)) CONT_NUM,                               ');
          ADD('               SUM(B.MONY)          TOT_MONY,                                                                  ');
          ADD('               COUNT(B.MTR_CD)      MTR_CNT,                                                                   ');
          ADD('               A.VENDOR_CD VENDOR_CD                                                                           ');
          ADD('         FROM GECDCMNT A, GECDDETT B, GEMTCDIT C                                                               ');
          ADD('        WHERE B.CONT_SEND_CD   = A.CONT_SEND_CD                                                                ');
          ADD('          AND B.DEPT_CD        = A.DEPT_CD                                                                     ');
          ADD('          AND B.YR             = A.YR                                                                          ');
          ADD('          AND convert(float, B.SEQ)            = A.SEQ                                                                         ');
          ADD('          AND C.ASSET_CLS      = B.ASSET_CLS                                                                   ');
          ADD('          AND C.MTR_CD         = B.MTR_CD                                                                      ');
          ADD('          AND C.MTR_SUBCD      = B.MTR_SUBCD                                                                   ');
          ADD('          AND A.CONT_SEND_CD   = ''R''                                                                           ');
          ADD('          AND A.DEPT_CD        = '''+ed_mgt.Text+'''                                                                     ');
          ADD('          AND A.CONT_DTE BETWEEN  '''+mAcct1+''' AND '''+mAcct2+'''                                                ');
          if Trim(cAcct1) <> '' then
	          ADD('          AND C.ACCT_CD  BETWEEN  isnull('''+cAcct1+''', C.ACCT_CD) AND isnull('''+cAcct1+''', C.ACCT_CD)                    ');
          ADD('       GROUP BY A.CONT_DTE, A.CONT_EDTE, B.CONT_SEND_CD, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD ) AA,  ');
          ADD('       GECDDETT BB, GEMTCDIT CC, GEVNDIFT DD, GCCACCTT EE                                                      ');
          ADD('WHERE AA.CONT_SEND_CD = BB.CONT_SEND_CD                                                                        ');
          ADD('  AND AA.DEPT_CD     = BB.DEPT_CD                                                                              ');
          ADD('  AND AA.YR          = BB.YR                                                                                   ');
          ADD('  AND AA.SEQ         = BB.SEQ                                                                                  ');
          ADD('  AND BB.ASSET_CLS   = CC.ASSET_CLS                                                                            ');
          ADD('  AND BB.MTR_CD      = CC.MTR_CD                                                                               ');
          ADD('  AND BB.MTR_SUBCD   = CC.MTR_SUBCD                                                                            ');
          ADD('  AND AA.VENDOR_CD   *= DD.VENDOR_CD                                                                         ');
          ADD('  AND AA.ACCT_CD     *= EE.ACCT_CD                                                                           ');
          ADD('  AND (AA.ACCT_CD||convert(char, BB.LINE_NO))  in (SELECT  G.ACCT_CD||convert(char, MIN(F.LINE_NO))                                          ');
          ADD('                                      FROM GECDDETT F , GEMTCDIT G                                             ');
          ADD('                                     WHERE F.CONT_SEND_CD = BB.CONT_SEND_CD                                    ');
          ADD('                                       AND F.DEPT_CD   = BB.DEPT_CD                                            ');
          ADD('                                       AND F.YR        = BB.YR                                                 ');
          ADD('                                       AND F.SEQ       = BB.SEQ                                                ');
          ADD('                                       AND G.ASSET_CLS = F.ASSET_CLS                                           ');
          ADD('                                       AND G.MTR_CD    = F.MTR_CD                                              ');
          ADD('                                       AND G.MTR_SUBCD = F.MTR_SUBCD                                           ');
          ADD('                                    GROUP BY G.ACCT_CD    )                                           ');
{               ParamByName('deptcd_p').Value      := ed_mgt.Text;
               ParamByName('acctcd_p1').Value     := cAcct1;
               ParamByName('acctcd_p2').Value     := cAcct1;
               ParamByName('putindte_p1').Value   := mAcct1;
               ParamByName('putindte_p2').Value   := mAcct2;}
          end;
      end
      else
      begin
         with CDSet1.SQL do begin
          ADD('SELECT                                                                                                         ');
          ADD('          AA.CONT_DTE                     CONT_DTE,                                                            ');
          ADD('          AA.CONT_EDTE                    CONT_EDTE,                                                           ');
          ADD('          AA.CONT_SEND_CD                 CONT_SEND_CD,                                                        ');
          ADD('          AA.DEPT_CD                      DEPT_CD,                                                             ');
          ADD('          AA.YR                           YR,                                                                  ');
          ADD('          convert(float, AA.SEQ)                          SEQ,                                                           ');
          ADD('          AA.CONT_NUM                     CONT_NUM,                                                            ');
          ADD('          AA.TOT_MONY                     TOT_MONY,                                                      ');
          ADD('          AA.MTR_CNT                      MTR_CNT,                                                       ');
//						ADD('select CONV_QTY=(case when isnull(CONV_QTY,1)=0  then 1 else isnull(CONV_QTY,1) end),   ');
          ADD('          MTR_CNT1 = (case when AA.MTR_CNT=1 then '''' else ''(외  ''||convert(char, (AA.MTR_CNT-1))||'' 건)'' end),	   ');
          ADD('          CC.MTR_NM_KOR                   MTR_NM_KOR,                                                          ');
          ADD('          CC.MTR_NM_ENG2                  MTR_NM_ENG2,                                                         ');
          ADD('          EE.ACCT_NM                      ACCT_NM,                                                             ');
          ADD('          AA.ACCT_CD                      ACCT_CD,                                                             ');
          ADD('          DD.VENDOR_NM                    VENDOR_NM                                                            ');
          ADD('FROM ( SELECT  A.CONT_DTE           CONT_DTE,                                                                  ');
          ADD('               A.CONT_EDTE          CONT_EDTE,                                                                 ');
          ADD('               B.CONT_SEND_CD       CONT_SEND_CD,                                                              ');
          ADD('               B.DEPT_CD            DEPT_CD,                                                                   ');
          ADD('               B.YR                 YR,                                                                        ');
          ADD('               convert(float, B.SEQ)                SEQ,                                                                       ');
          ADD('               C.ACCT_CD            ACCT_CD,                                                                   ');
          ADD('               (B.CONT_SEND_CD||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ)) CONT_NUM,                               ');
          ADD('               SUM(B.MONY)          TOT_MONY,                                                                  ');
          ADD('               COUNT(B.MTR_CD)      MTR_CNT,                                                                   ');
          ADD('               A.VENDOR_CD VENDOR_CD                                                                           ');
          ADD('         FROM GECDCMNT A, GECDDETT B, GEMTCDIT C                                                               ');
          ADD('        WHERE B.CONT_SEND_CD   = A.CONT_SEND_CD                                                                ');
          ADD('          AND B.DEPT_CD        = A.DEPT_CD                                                                     ');
          ADD('          AND B.YR             = A.YR                                                                          ');
          ADD('          AND B.SEQ            = A.SEQ                                                                         ');
          ADD('          AND C.ASSET_CLS      = B.ASSET_CLS                                                                   ');
          ADD('          AND C.MTR_CD         = B.MTR_CD                                                                      ');
          ADD('          AND C.MTR_SUBCD      = B.MTR_SUBCD                                                                   ');
          ADD('          AND A.CONT_SEND_CD   = ''R''                                                                           ');
          ADD('          AND A.DEPT_CD        = '''+ed_mgt.Text+'''                                                                     ');
          ADD('          AND A.CONT_DTE BETWEEN  '''+mAcct1+''' AND '''+mAcct2+'''                                                ');
          if Trim(cAcct1) <> '' then
	          ADD('          AND C.ACCT_CD  BETWEEN  isnull('''+cAcct1+''', C.ACCT_CD) AND isnull('''+cAcct2+''', C.ACCT_CD)                    ');
          ADD('       GROUP BY A.CONT_DTE, A.CONT_EDTE, B.CONT_SEND_CD, B.DEPT_CD, B.YR, B.SEQ, C.ACCT_CD, A.VENDOR_CD ) AA,  ');
          ADD('       GECDDETT BB, GEMTCDIT CC, GEVNDIFT DD, GCCACCTT EE                                                      ');
          ADD('WHERE AA.CONT_SEND_CD = BB.CONT_SEND_CD                                                                        ');
          ADD('  AND AA.DEPT_CD     = BB.DEPT_CD                                                                              ');
          ADD('  AND AA.YR          = BB.YR                                                                                   ');
          ADD('  AND AA.SEQ         = BB.SEQ                                                                                  ');
          ADD('  AND BB.ASSET_CLS   = CC.ASSET_CLS                                                                            ');
          ADD('  AND BB.MTR_CD      = CC.MTR_CD                                                                               ');
          ADD('  AND BB.MTR_SUBCD   = CC.MTR_SUBCD                                                                            ');
          ADD('  AND AA.VENDOR_CD   *= DD.VENDOR_CD                                                                         ');
          ADD('  AND AA.ACCT_CD     *= EE.ACCT_CD                                                                           ');
          ADD('  AND (AA.ACCT_CD||convert(char, BB.LINE_NO))  in (SELECT  G.ACCT_CD||convert(char, MIN(F.LINE_NO))                                          ');
          ADD('                                      FROM GECDDETT F , GEMTCDIT G                                             ');
          ADD('                                     WHERE F.CONT_SEND_CD = BB.CONT_SEND_CD                                    ');
          ADD('                                       AND F.DEPT_CD   = BB.DEPT_CD                                            ');
          ADD('                                       AND F.YR        = BB.YR                                                 ');
          ADD('                                       AND F.SEQ       = BB.SEQ                                                ');
          ADD('                                       AND G.ASSET_CLS = F.ASSET_CLS                                           ');
          ADD('                                       AND G.MTR_CD    = F.MTR_CD                                              ');
          ADD('                                       AND G.MTR_SUBCD = F.MTR_SUBCD                                           ');
          ADD('                                    GROUP BY G.ACCT_CD    )                                           ');

{               ParamByName('deptcd_p').Value      := ed_mgt.Text;
               ParamByName('acctcd_p1').Value     := cAcct1;
               ParamByName('acctcd_p2').Value     := cAcct2;
               ParamByName('putindte_p1').Value   := mAcct1;
               ParamByName('putindte_p2').Value   := mAcct2;}
        end;
      end;
    CDSet1.Active := True;

   if (rdoSelect.ItemIndex = 0) then
//       CDSet1.IndexFieldNames := 'ACCT_CD;CONT_DTE;CONT_NUM'
   else
//       CDSet1.IndexFieldNames := 'ACCT_CD;CONT_DTE;VENDOR_NM';

   end;   //with의 끝

   if (GE4502R2.CDSet1.RecordCount < 1) then
   begin
      MessageBox(Self.Handle, '출력할 자료가 없습니다.', '확인', MB_ICONINFORMATION);
      Exit;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Excel' then
   begin{ 엑셀저장버튼클릭시... }
{      AddTitle(GE4502R2.CDSet1);
      if cAcct1 = cAcct2 then
        sXLS := cAcct1
      else sXLS := cAcct1 + '_' + cAcct2;

      sXLS := sXLS + '계정 납품지시내역서';

      if mAcct1 = mAcct2 then
        sXLS := sXLS + mAcct1
      else sXLS := sXLS + mAcct1 + '_' + mAcct2;
      PutData(GE4502R2.CDSet1, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
//         ShellExecute(handle, PChar('OPEN'), PChar('계정검수내역서' + '.xls'), '', '', SW_SHOW );
 }
   end
   else if (TBitBtn(Sender).Name = 'btnPreview1') then
      GE4502R2.QuickRep1.PreviewModal
   else
     GE4502R2.QuickRep1.Print;

   GE4502R2.CDSet1.Active := False;
   GE4502R2.Free;
end;

procedure TGE4502S1.FormCreate(Sender: TObject);
begin
// Bbt_Excel.Visible := false;
  ed_mgt.Text := s_DeptCD;
//  ed_mgtKeyPress('#13');
    stc_mgt.Caption := GetDeptNm(ed_mgt.Text);
    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_mgt.Text;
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

end.


