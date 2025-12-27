{==============================================================================
   화일이름 : GE4603T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 입고금액 별 입고현황 출력
   수정이력 : 수정일자 :  1999.07.19
              수 정 자 :  박 선 미
              수정내역 :
 ==============================================================================}
unit GE4603T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,   ShellAPI,  
  ADODB;

type
  TGE4603S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BBt_print: TBitBtn;
    Label13: TLabel;
    stx_MgtDeptNm: TStaticText;
    Label11: TLabel;
    Label1: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label4: TLabel;
    RadioGroup2: TRadioGroup;
    Label2: TLabel;
    Edit1: TEdit;
    Label5: TLabel;
    Edit2: TEdit;
    Label8: TLabel;
    BBt_Preview: TBitBtn;
    combx_MgtDept: TComboBox;
    Panel2: TPanel;
    SE_Order: TSpinEdit;
    Label7: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    Bbt_Excel: TBitBtn;
    CDSET_IN: TADOQuery;
    CDSET_INACCT_CD: TStringField;
    CDSET_INASSET_CLS: TStringField;
    CDSET_INMTR_CD: TStringField;
    CDSET_INMTR_SUBCD: TStringField;
    CDSET_INMTR_NM_KOR: TStringField;
    CDSET_INMTR_NM_ENG: TStringField;
    CDSET_INSZ: TStringField;
    CDSET_INUNT: TStringField;
    CDSET_INDTE: TStringField;
    CDSET_INVENDOR_CD: TStringField;
    CDSET_INVENDOR_NM: TStringField;
    CDSET_INMAKER_CD: TStringField;
    CDSET_INMAKER_NM: TStringField;
    CDSET_INAVERAGE_PRICE: TFloatField;
    CDSET_INQTY: TFloatField;
    CDSET_INMONY: TFloatField;
    CDSET_INEDI_NO: TStringField;
    CDSET_INFEECD: TStringField;
    CDSET_INPRC_CONT_YN: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure BBt_PreviewClick(Sender: TObject);
    procedure Bbt_ExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4603S0: TGE4603S0;

implementation

uses GE4603B0, DBT9, GeFunc, GE4603B2, DBT1, GEWait, DBT0;

{$R *.DFM}

procedure TGE4603S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4603S0 := nil;
end;

procedure TGE4603S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4603S0 := nil;
end;

procedure TGE4603S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

  with DM9 do begin
    ADOQuery1.Active := False;
    ADOQuery1.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
    ADOQuery1.Active := True;
    stx_MgtDeptNm.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
  end;
end;

procedure TGE4603S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4603S0.FormCreate(Sender: TObject);
begin
//Bbt_Excel.Visible := False;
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

procedure TGE4603S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(Sender);
end;

procedure TGE4603S0.RadioGroup2Click(Sender: TObject);
begin
  Panel2.Visible      := (RadioGroup2.ItemIndex = 1);
  BBt_Preview.Enabled := (RadioGroup2.ItemIndex = 0);
end;

procedure TGE4603S0.Edit1Change(Sender: TObject);
begin
  Edit2.Text := Edit1.Text;
end;

procedure TGE4603S0.BBt_PreviewClick(Sender: TObject);
var
  Mony_Index: String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  CDSet_In.Active := False;
  with CDSet_in.SQL do begin
  	Clear;
    ADD('SELECT                                                           ');
    ADD('     B.ACCT_CD                         ACCT_CD,                  ');
    ADD('     A.ASSET_CLS                       ASSET_CLS,                ');
    ADD('     A.MTR_CD                          MTR_CD,                   ');
    ADD('     A.MTR_SUBCD                       MTR_SUBCD,                ');
    ADD('     B.MTR_NM_KOR                      MTR_NM_KOR,               ');
    ADD('     isnull(B.MTR_NM_ENG2, B.MTR_NM_ENG1) MTR_NM_ENG,               ');
    ADD('     B.SZ                              SZ,                       ');
    ADD('     B.UNT                             UNT,                      ');
    ADD('     A.DTE                             DTE,                      ');
    ADD('     A.VENDOR_CD                       VENDOR_CD,                ');
    ADD('     C.VENDOR_NM                       VENDOR_NM,                ');
    ADD('     B.MAKER_CD                        MAKER_CD,                 ');
    ADD('     D.MAKER_NM                        MAKER_NM,                 ');
    ADD('     convert(float, (A.MONY / A.QTY))  AVERAGE_PRICE,            ');
    ADD('     A.QTY                             QTY,                      ');
    ADD('     A.MONY                            MONY,                     ');
    ADD('     B.EDI_NO                          EDI_NO,                   ');
    ADD('     B.FEECD                           FEECD,                    ');
    ADD('     B.PRC_CONT_YN                     PRC_CONT_YN               ');
    ADD(' FROM                                                             ');
    ADD('  (SELECT                                                        ');
    ADD('     AA.ASSET_CLS               ASSET_CLS,                       ');
    ADD('     AA.MTR_CD                  MTR_CD,                          ');
    ADD('     AA.MTR_SUBCD               MTR_SUBCD,                       ');
    ADD('     SUM(isnull(AA.QTY, 0))        QTY,                          ');
    ADD('     SUM(isnull(AA.PUTIN_MONY, 0)) MONY,                         ');
    ADD('     MAX(BB.PUTIN_DTE)          DTE,                             ');
    ADD('     MAX(BB.VENDOR_CD)          VENDOR_CD                        ');
    ADD('   FROM GEMDPIDT AA, GEMDPICT BB                                 ');
    ADD('   WHERE AA.PUTIN_CLS   =  BB.PUTIN_CLS                          ');
    ADD('     AND AA.DEPT_CD     =  BB.DEPT_CD                            ');
    ADD('     AND AA.YR          =  BB.YR                                 ');
    ADD('     AND AA.SEQ         =  BB.SEQ                                ');
    ADD('     AND isnull(AA.QTY, 0) <> 0                                  ');
    ADD('     AND BB.PUTIN_CLS   =  ''A''                                 ');
    ADD('     ANd BB.DEPT_CD     =  '''+combx_MgtDept.Text+'''            ');
    ADD('     And BB.PUTIN_DTE BETWEEN '''+FormatDateTime('yyyy-mm',DTP_F.Date)+'''||''-01''  ');
    ADD('                          AND '''+FormatDateTime('yyyy-mm',DTP_T.Date)+'''||''-31''  ');
    ADD('   GROUP BY AA.ASSET_CLS, AA.MTR_CD, AA.MTR_SUBCD                ');
    ADD('  ) A,                                                           ');
    ADD('  GEMTCDIT B,                                                    ');
    ADD('  GEVNDIFT C,                                                    ');
    ADD('  GEMANCOT D                                                     ');
    ADD('WHERE A.ASSET_CLS      = B.ASSET_CLS                             ');
    ADD('  And A.MTR_CD         = B.MTR_CD                                ');
    ADD('  And A.MTR_SUBCD      = B.MTR_SUBCD                             ');
    ADD('  And B.ACCT_CD    between isnull(rtrim('''+EDIT1.TEXT+'''), B.ACCT_CD) ');
    ADD('                       and isnull(rtrim('''+EDIT2.TEXT+'''), B.ACCT_CD) ');
    ADD('  AND A.VENDOR_CD      *= C.VENDOR_CD                          ');
    ADD('  AND B.MAKER_CD       *= D.MAKER_CD                           ');

  end;


  case RadioGroup2.ItemIndex of
    0: begin
      GE4603R2 := TGE4603R2.Create(Application);
      CDSet_In.SQL.Add(' order by  ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD ');
      CDSet_In.Active := True;
      GE4603R2.CDS.Clone(CDSet_In);
      GE4603R2.QRLabel9.Caption  := stx_MgtDeptNm.Caption
                                  + '  ( ' + combx_MgtDept.Text + ' )';
      GE4603R2.QRLabel19.Caption := COPY(DateToStr(DTP_F.Date), 1, 7) + '  ~  '
                                  + COPY(DateToStr(DTP_T.Date), 1, 7);
      if (Edit1.Text = '') and (Edit2.Text = '') then
        GE4603R2.QRLabel24.Caption := stx_MgtDeptNm.Caption + ' 관리 계정 전체'
      else GE4603R2.QRLabel24.Caption := EDIT1.TEXT + '  ~  ' + EDIT2.TEXT;


      HideWait;
      if TBitBtn(Sender).Name = 'BBt_Preview' then GE4603R2.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                              else GE4603R2.QuickRep1.Print;
      GE4603R2.Close;
    end;
    1: begin
      GE4603R0 := TGE4603R0.Create(Application);
      CDSet_In.SQL.Add(' order by  MONY, ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD ');
      CDSet_In.Active := True;
      GE4603R0.CDS.Clone(CDSet_In);


      GE4603R0.CDS.First;

      GE4603R0.QRLabel9.Caption  := stx_MgtDeptNm.Caption
                                  + '  ( ' + combx_MgtDept.Text + ' )';
      GE4603R0.QRLabel19.Caption := COPY(DateToStr(DTP_F.Date), 1, 7) + '  ~  '
                                  + COPY(DateToStr(DTP_T.Date), 1, 7);
      GE4603R0.QRLabel22.Caption := SE_Order.Text;
      if (Edit1.Text = '') and (Edit2.Text = '') then
        GE4603R0.QRLabel24.Caption := stx_MgtDeptNm.Caption + ' 관리 계정 전체'
      else GE4603R0.QRLabel24.Caption := EDIT1.TEXT + '  ~  ' + EDIT2.TEXT;

      HideWait;
      
      if TBitBtn(Sender).Name = 'BBt_Preview' then GE4603R0.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                              else GE4603R0.QuickRep1.Print;
      GE4603R0.Close;
    end;
  end;
end;

procedure TGE4603S0.Bbt_ExcelClick(Sender: TObject);
var
  Mony_Index: String;
begin
  CDSet_In.Active := False;
  with CDSet_in.SQL do begin
  	Clear;
    ADD('SELECT                                                           ');
    ADD('     B.ACCT_CD                         ACCT_CD,                  ');
    ADD('     A.ASSET_CLS                       ASSET_CLS,                ');
    ADD('     A.MTR_CD                          MTR_CD,                   ');
    ADD('     A.MTR_SUBCD                       MTR_SUBCD,                ');
    ADD('     B.MTR_NM_KOR                      MTR_NM_KOR,               ');
    ADD('     isnull(B.MTR_NM_ENG2, B.MTR_NM_ENG1) MTR_NM_ENG,               ');
    ADD('     B.SZ                              SZ,                       ');
    ADD('     B.UNT                             UNT,                      ');
    ADD('     A.DTE                             DTE,                      ');
    ADD('     A.VENDOR_CD                       VENDOR_CD,                ');
    ADD('     C.VENDOR_NM                       VENDOR_NM,                ');
    ADD('     B.MAKER_CD                        MAKER_CD,                 ');
    ADD('     D.MAKER_NM                        MAKER_NM,                 ');
    ADD('     convert(float, (A.MONY / A.QTY))                  AVERAGE_PRICE,      ');
    ADD('     A.QTY                             QTY,                ');
    ADD('     A.MONY                            MONY,               ');
    ADD('     B.EDI_NO                          EDI_NO,                   ');
    ADD('     B.FEECD                           FEECD,                    ');	
    ADD('     B.PRC_CONT_YN                     PRC_CONT_YN               ');
    ADD('FROM                                                             ');
    ADD('  (SELECT                                                        ');
    ADD('     AA.ASSET_CLS               ASSET_CLS,                       ');
    ADD('     AA.MTR_CD                  MTR_CD,                          ');
    ADD('     AA.MTR_SUBCD               MTR_SUBCD,                       ');
    ADD('     SUM(isnull(AA.QTY, 0))        QTY,                             ');
    ADD('     SUM(isnull(AA.PUTIN_MONY, 0)) MONY,                            ');
    ADD('     MAX(BB.PUTIN_DTE)          DTE,                             ');
    ADD('     MAX(BB.VENDOR_CD)          VENDOR_CD                        ');
    ADD('   FROM GEMDPIDT AA, GEMDPICT BB                                 ');
    ADD('   WHERE AA.PUTIN_CLS   =  BB.PUTIN_CLS                          ');
    ADD('     AND AA.DEPT_CD     =  BB.DEPT_CD                            ');
    ADD('     AND AA.YR          =  BB.YR                                 ');
    ADD('     AND AA.SEQ         =  BB.SEQ                                ');
    ADD('     AND isnull(AA.QTY, 0) <> 0                                     ');
    ADD('     AND BB.PUTIN_CLS   =  ''A''                                   ');
    ADD('     ANd BB.DEPT_CD     =  '''+combx_MgtDept.Text+'''                            ');
    ADD('     And BB.PUTIN_DTE BETWEEN '''+FormatDateTime('yyyy-mm',DTP_F.Date)+'''||''-01''  ');
    ADD('                          AND '''+FormatDateTime('yyyy-mm',DTP_T.Date)+'''||''-31''  ');
    ADD('   GROUP BY AA.ASSET_CLS, AA.MTR_CD, AA.MTR_SUBCD                ');
    ADD('  ) A,                                                           ');
    ADD('  GEMTCDIT B,                                                    ');
    ADD('  GEVNDIFT C,                                                    ');
    ADD('  GEMANCOT D                                                     ');
    ADD('WHERE A.ASSET_CLS      = B.ASSET_CLS                             ');
    ADD('  And A.MTR_CD         = B.MTR_CD                                ');
    ADD('  And A.MTR_SUBCD      = B.MTR_SUBCD                             ');
    if (Trim(Edit1.Text) <> '') and (Trim(Edit2.Text) <> '') then 
	    ADD('  And B.ACCT_CD        between '''+EDIT1.TEXT+''' and '''+EDIT2.TEXT+'''        ');
    ADD('  AND A.VENDOR_CD      *= C.VENDOR_CD                          ');
    ADD('  AND B.MAKER_CD       *= D.MAKER_CD                           ');
//    ParamByName('I_DEPT_CD').value   := combx_MgtDept.Text;
//    ParamByName('PUTIN_DTE_F').value := FormatDateTime('yyyy-mm',DTP_F.Date);
//    ParamByName('PUTIN_DTE_T').value := FormatDateTime('yyyy-mm',DTP_T.Date);
//    ParamByName('ACCT_CD_F').value   := EDIT1.TEXT;
//    ParamByName('ACCT_CD_T').value   := EDIT2.TEXT;
  end;
  CDSet_In.Active := True;

  case RadioGroup2.ItemIndex of
    0: begin
//         CDSet_In.IndexFieldNames := 'ACCT_CD;MTR_NM_KOR;MTR_CD';
       end;
   else
       begin
//         CDSet_In.AddIndex(Mony_Index, 'Mony', [ixDescending]);
//         CDSet_In.IndexName := Mony_Index;
       end;
   end;

   AddTitle(CDSET_IN);
   PutData(CDSET_IN, '물품별 입고현황');
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES
   then ShellExecute(handle, PChar('OPEN'), PChar('물품별 입고현황' + '.xls'),
                   '', '', SW_SHOW );
end;

end.
