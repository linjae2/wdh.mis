{==============================================================================
   화일이름 : GE4611T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 불출금액 별 불출현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4611T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,     ADODB, ShellAPI;

type
  TGE4611S0 = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BBt_Preview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    stx_MgtDeptNm: TStaticText;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    RadioGroup2: TRadioGroup;
    Edit1: TEdit;
    Edit2: TEdit;
    combx_MgtDept: TComboBox;
    Panel2: TPanel;
    Label7: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    SE_Order: TSpinEdit;
    CDSET_OUT: TADOQuery;
    CDSET_OUTACCT_CD: TStringField;
    CDSET_OUTASSET_CLS: TStringField;
    CDSET_OUTMTR_CD: TStringField;
    CDSET_OUTMTR_SUBCD: TStringField;
    CDSET_OUTMTR_NM_KOR: TStringField;
    CDSET_OUTMTR_NM_ENG: TStringField;
    CDSET_OUTSZ: TStringField;
    CDSET_OUTUNT: TStringField;
    CDSET_OUTDTE: TStringField;
    CDSET_OUTVENDOR_CD: TStringField;
    CDSET_OUTVENDOR_NM: TStringField;
    CDSET_OUTMAKER_CD: TStringField;
    CDSET_OUTMAKER_NM: TStringField;
    CDSET_OUTAVERAGE_PRICE: TFloatField;
    CDSET_OUTQTY: TFloatField;
    CDSET_OUTMONY: TFloatField;
    Bbt_Excel: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure BBt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4611S0: TGE4611S0;

implementation

uses GE4603B0, GE4603B2, GeFunc, DBT9, DBT1, DBT0, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4611S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4611S0 := nil;
end;

procedure TGE4611S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4611S0 := nil;
end;

procedure TGE4611S0.BBt_PreviewClick(Sender: TObject);
VAR
  MONY_Index, sXLS: String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  CDSet_out.Active := False;
  with CDSet_out.SQL do begin
  	Clear;
    ADD('SELECT                                                        ');
    ADD('     B.ACCT_CD                         ACCT_CD,               ');
    ADD('     A.ASSET_CLS                       ASSET_CLS,             ');
    ADD('     A.MTR_CD                          MTR_CD,                ');
    ADD('     A.MTR_SUBCD                       MTR_SUBCD,             ');
    ADD('     B.MTR_NM_KOR                      MTR_NM_KOR,            ');
    ADD('     isnull(B.MTR_NM_ENG2, B.MTR_NM_ENG1) MTR_NM_ENG,            ');
    ADD('     B.SZ                              SZ,                    ');
    ADD('     B.UNT                             UNT,                   ');
    ADD('     A.DTE                             DTE,                   ');
    ADD('     B.VENDOR_CD                       VENDOR_CD,             ');
    ADD('     C.VENDOR_NM                       VENDOR_NM,             ');
    ADD('     B.MAKER_CD                        MAKER_CD,              ');
    ADD('     D.MAKER_NM                        MAKER_NM,              ');
    ADD('     convert(float, (A.MONY / A.QTY))                  AVERAGE_PRICE,   ');
    ADD('     A.QTY                             QTY,             ');
    ADD('     A.MONY                            MONY             ');
    ADD('FROM                                                          ');
    ADD('  (SELECT                                                     ');
    ADD('     AA.ASSET_CLS              ASSET_CLS,                     ');
    ADD('     AA.MTR_CD                 MTR_CD,                        ');
    ADD('     AA.MTR_SUBCD              MTR_SUBCD,                     ');
    ADD('     SUM(AA.QTY)               QTY,                           ');
    ADD('     SUM(round(AA.QTY * CC.AVE_PRC, 0)) MONY,                 ');
    ADD('     MAX(BB.TOUT_DTE)          DTE                            ');
    ADD('   FROM GEMDPODT AA, GEMDPOCT BB, GEMAVPRT CC                 ');
    ADD('   WHERE AA.TOUT_CLS    = BB.TOUT_CLS                        ');
    ADD('     AND AA.DEPT_CD     = BB.DEPT_CD                         ');
    ADD('     AND AA.YR          = BB.YR                              ');
    ADD('     AND AA.SEQ         = BB.SEQ                             ');
    ADD('     AND CC.ASSET_CLS   = AA.ASSET_CLS                          ');
    ADD('     And CC.MTR_CD      = AA.MTR_CD                             ');
    ADD('     And CC.MTR_SUBCD   = AA.MTR_SUBCD                          ');
    ADD('     And CC.OCC_DTE     = BB.TOUT_DTE                           ');
    ADD('     AND isnull(AA.QTY, 0) <> 0                                  ');
    ADD('     AND BB.TOUT_CLS    =  ''B''                                ');
    ADD('     ANd BB.DEPT_CD     =  '''+combx_MgtDept.Text+'''                         ');
    ADD('     And BB.TOUT_DTE BETWEEN '''+FormatDateTime('yyyy-mm',DTP_F.Date)+'''||''-01'' ');
    ADD('                         AND '''+FormatDateTime('yyyy-mm',DTP_T.Date)+'''||''-31'' ');
    ADD('   GROUP BY AA.ASSET_CLS, AA.MTR_CD, AA.MTR_SUBCD             ');
    ADD('  ) A,                                                        ');
    ADD('  GEMTCDIT B,                                                 ');
    ADD('  GEVNDIFT C,                                                 ');
    ADD('  GEMANCOT D                                                  ');
    ADD('WHERE A.ASSET_CLS      = B.ASSET_CLS                          ');
    ADD('  And A.MTR_CD         = B.MTR_CD                             ');
    ADD('  And A.MTR_SUBCD      = B.MTR_SUBCD                          ');
    if (Trim(Edit1.Text) <> '') and (Trim(Edit2.Text) <> '') then
	    ADD('  And B.ACCT_CD        between '''+EDIT1.TEXT+''' and '''+EDIT2.TEXT+'''        ');
    ADD('  AND B.VENDOR_CD      *= C.VENDOR_CD                       ');
    ADD('  AND B.MAKER_CD       *= D.MAKER_CD                        ');
    Memo1.Text :=  CDSet_out.SQL.Text;
  end;
  CDSet_out.Active := True;

  case RadioGroup2.ItemIndex of
    0: begin
      GE4603R2 := TGE4603R2.Create(Application);
      GE4603R2.CDS.Clone(CDSet_out);
//      GE4603R2.CDS.IndexFieldNames := 'ACCT_CD;MTR_NM_KOR;MTR_CD';

      GE4603R2.QRLabel1.Caption  := '물품별 불출 현황';
      GE4603R2.QRLabel9.Caption  := stx_MgtDeptNm.Caption
                                  + '  ( ' + combx_MgtDept.Text + ' )';
      GE4603R2.QRLabel19.Caption := COPY(DateToStr(DTP_F.Date), 1, 7) + '  ~  '
                                  + COPY(DateToStr(DTP_T.Date), 1, 7);
      if (Edit1.Text = '') and (Edit2.Text = '') then
        GE4603R2.QRLabel24.Caption := stx_MgtDeptNm.Caption + ' 관리 계정 전체'
      else GE4603R2.QRLabel24.Caption := EDIT1.TEXT + '  ~  ' + EDIT2.TEXT;

      GE4603R2.QRLabel16.Caption := '평균불출단가';
      GE4603R2.QRLabel17.Caption := '불출수량';
      GE4603R2.QRLabel14.Caption := '불출금액';

      HideWait;

    if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE4603R2.CDS);

       sXLS := '불출금액별 불출현황 출력';

       PutData(GE4603R2.CDS, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if TBitBtn(Sender).Name = 'BBt_Preview' then GE4603R2.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                              else GE4603R2.QuickRep1.Print;
      GE4603R2.Close;
    end;
    1: begin
      GE4603R0 := TGE4603R0.Create(Application);
      GE4603R0.CDS.Clone(CDSet_out);

//      GE4603R0.CDS.AddIndex(Mony_Index, 'Mony', [ixDescending]);
//      GE4603R0.CDS.IndexName := Mony_Index;
      GE4603R0.CDS.First;

      GE4603R0.QRLabel1.Caption  := '물품별 불출 현황';
      GE4603R0.QRLabel9.Caption  := stx_MgtDeptNm.Caption
                                  + '  ( ' + combx_MgtDept.Text + ' )';
      GE4603R0.QRLabel19.Caption := COPY(DateToStr(DTP_F.Date), 1, 7) + '  ~  '
                                  + COPY(DateToStr(DTP_T.Date), 1, 7);
      GE4603R0.QRLabel22.Caption := SE_Order.Text;
      if (Edit1.Text = '') and (Edit2.Text = '') then
        GE4603R0.QRLabel24.Caption := stx_MgtDeptNm.Caption + ' 관리 계정 전체'
      else GE4603R0.QRLabel24.Caption := EDIT1.TEXT + '  ~  ' + EDIT2.TEXT;
      GE4603R0.QRLabel16.Caption := '평균불출단가';
      GE4603R0.QRLabel17.Caption := '불출수량';
      GE4603R0.QRLabel14.Caption := '불출금액';

      HideWait;
    if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE4603R2.CDS);

       sXLS := '불출금액별 불출현황 출력';

       PutData(GE4603R2.CDS, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if TBitBtn(Sender).Name = 'BBt_Preview' then GE4603R0.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                              else GE4603R0.QuickRep1.Print;
      GE4603R0.Close;
    end;
  end;
end;

procedure TGE4611S0.FormCreate(Sender: TObject);
begin
  PANEL2.Visible := FALSE;

  with DM9.CDSet_onlymgtdept do begin
    if not(Active) then Open;
    First;
    while not EOF do begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
end;

procedure TGE4611S0.RadioGroup2Click(Sender: TObject);
begin
  Panel2.Visible      := (RadioGroup2.ItemIndex = 1);
  BBt_Preview.Enabled := (RadioGroup2.ItemIndex = 0);
end;

procedure TGE4611S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

  with DM9 do begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
end;

procedure TGE4611S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4611S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(Sender);  
end;

procedure TGE4611S0.Edit1Change(Sender: TObject);
begin
  Edit2.Text := Edit1.Text;
end;

procedure TGE4611S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible then Memo1.Visible := False
    else Memo1.Visible := True;
  end;
end;

end.
