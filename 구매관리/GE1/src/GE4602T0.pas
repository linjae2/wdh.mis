{==============================================================================
   화일이름 : GE4602T0.PAS
   작 성 일 : 1998년 11월 30일
   화일설명 : 구매/재고 재고 출력관리 공급처 별 물품입고 명세
   수정이력 : 수정일자 : 2005.05.03
              수 정 자 : 심재철
              수정내역 : 계정과목 조회 항목 추가
 ==============================================================================}
unit GE4602T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ADODB,  ShellAPI;


type
  TGE4602S0 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    bbt_preview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    combx_MgtDept: TComboBox;
    DTP_F: TDateTimePicker;
    stx_MgtDeptNm: TStaticText;
    DTP_T: TDateTimePicker;
    combx_vendor_cd: TComboBox;
    stx_vendornm: TStaticText;
    Label3: TLabel;
    Label7: TLabel;
    RG_koeg: TRadioGroup;
    CDSET_VCD: TADOQuery;
    CDSet_VNM: TADOQuery;
    Label5: TLabel;
    Cbo_acct1: TComboBox;
    Cbo_acct2: TComboBox;
    Label6: TLabel;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_previewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_vendor_cdClick(Sender: TObject);
    procedure combx_vendor_cdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4602S0: TGE4602S0;

implementation

uses GE4602B0, GEFunc,  DBT1, DBT0, GeWait;

{$R *.DFM}

procedure TGE4602S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE4602S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4602S0.bbt_previewClick(Sender: TObject);
var
  sXLS :String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4602R0 := TGE4602R0.Create(Application);

  with GE4602R0 do
  begin

    CDSet_IN.Active := False;
    CDSet_IN.SQL.Clear;
    CDSet_IN.SQL.Text := CDSet_IN.SQL.Text
                +#13#10+ ' SELECT  A.ASSET_CLS            ASSET_CLS,                          '
                +#13#10+ '         A.MTR_CD               MTR_CD,                             '
                +#13#10+ '         A.MTR_SUBCD            MTR_SUBCD,                          '
                +#13#10+ '         C.MTR_NM_KOR           MTR_NM_KOR,                         '
                +#13#10+ '         C.MTR_NM_ENG2          MTR_NM_ENG2,                        '
                +#13#10+ '         C.SZ                   SZ,                                 '
                +#13#10+ '         C.UNT                  UNT,                                '
                +#13#10+ '         B.PUTIN_DTE            PUTIN_DTE,                          '
                +#13#10+ '         B.VENDOR_CD            VENDOR_CD,                          '
                +#13#10+ '         E.VENDOR_NM            VENDOR_NM,                          '
                +#13#10+ '         ISNULL(A.QTY,0)        QTY,                                '
                +#13#10+ '         ISNULL(A.PRC,0)        PRC,                                '
                +#13#10+ '         ISNULL(A.PUTIN_MONY,0) PUTIN_MONY,                         '
                +#13#10+ '         A.MAKER_CD             MAKER_CD,                           '
                +#13#10+ '         D.MAKER_NM             MAKER_NM,                           '
                +#13#10+ '         C.ACCT_CD              ACCT_CD                             '
                +#13#10+ '   FROM  GEMDPIDT A, GEMDPICT B, GEMTCDIT C, GEMANCOT D, GEVNDIFT E '
                +#13#10+ '  WHERE  A.PUTIN_CLS  = B.PUTIN_CLS                                 '
                +#13#10+ '    AND  A.DEPT_CD    = B.DEPT_CD                                   '
                +#13#10+ '    AND  A.YR         = B.YR                                        '
                +#13#10+ '    AND  A.SEQ        = B.SEQ                                       '
                +#13#10+ '    AND  A.MAKER_CD  *= D.MAKER_CD                                  '
                +#13#10+ '    AND  B.VENDOR_CD *= E.VENDOR_CD                                 '
                +#13#10+ '    AND  A.ASSET_CLS  = C.ASSET_CLS                                 '
                +#13#10+ '    AND  A.MTR_CD     = C.MTR_CD                                    '
                +#13#10+ '    AND  A.MTR_SUBCD  = C.MTR_SUBCD                                 '
                +#13#10+ '    AND  C.ACCT_CD BETWEEN ISNULL(RTRIM(:I_ACCT_CD1), C.ACCT_CD)    '
                +#13#10+ '                       AND ISNULL(RTRIM(:I_ACCT_CD2), C.ACCT_CD)    '
                +#13#10+ '    AND  C.BUY_REQ_YN = ''Y''                                       '
                +#13#10+ '    AND  B.PUTIN_DTE  BETWEEN :PUTIN_DTE_F AND :PUTIN_DTE_T         '
                +#13#10+ '    AND  B.DEPT_CD    = :I_DEPT_CD                                  '
                +#13#10+ '    AND  B.VENDOR_CD  = ISNULL(RTRIM( :I_VENDOR_CD ) ,B.VENDOR_CD)  '
                +#13#10+ 'ORDER BY VENDOR_NM                                                  ';

//    Memo1.Text := CDSet_IN.SQL.Text;

    CDSet_IN.parameters.ParamByName('I_DEPT_CD').Value   :=
//  cbo_MgtDept.Text;
    Trim(Copy(combx_MgtDept.Text, 1, Pos('-', combx_MgtDept.Text)-1));
    CDSet_IN.parameters.ParamByName('I_VENDOR_CD').Value :=
//  combx_vendor_cd.text;
    Trim(Copy(combx_vendor_cd.Text, 1, Pos('-', combx_vendor_cd.Text)-1));

    CDSet_IN.parameters.ParamByName('I_ACCT_CD1').Value  :=
    Trim(Copy(Cbo_acct1.Text, 1, Pos('-', Cbo_acct1.Text)-1));
    CDSet_IN.parameters.ParamByName('I_ACCT_CD2').Value  :=
    Trim(Copy(Cbo_acct2.Text, 1, Pos('-', Cbo_acct2.Text)-1));
    CDSet_IN.parameters.ParamByName('PUTIN_DTE_F').Value := DateToStr(DTP_F.Date);
    CDSet_IN.parameters.ParamByName('PUTIN_DTE_T').Value := DateToStr(DTP_T.Date);

    CDSet_IN.Active := True;

    case RG_koeg.ItemIndex of
      0 : QRDBText2.DataField := 'MTR_NM_KOR';
      1 : QRDBText2.DataField := 'MTR_NM_ENG2';
    end;

  end;

  HideWait;

  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4602R0.CDSet_IN);

     sXLS := '거래처별 물품입고 명세출력';

     PutData(GE4602R0.CDSet_IN, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
  end
  else if TBitBtn(Sender).Name = 'bbt_preview' then     // 미리보기 버튼 클릭...
     GE4602R0.QuickRep1.PreviewModal
  else
     GE4602R0.QuickRep1.Print;

  GE4602R0.FREE;

end;

procedure TGE4602S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_onlyMgtDept2 do
    begin
      if not(Active) then Open;
      First;
      while not EOF do
      begin
//      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
        combx_MgtDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 관리부서코드
        Next;
      end;
    end;
  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
end;

procedure TGE4602S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4602S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
//  CDSet_Eqal.parameters.ParamByName('DEPTCD').Value := combx_MgtDept.Text;
    CDSet_Eqal.parameters.ParamByName('DEPTCD').Value :=
    Trim(Copy(combx_MgtDept.Text, 1, Pos('-', combx_MgtDept.Text)-1));
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

    // 관리부서별거래처
  CDSet_VCD.Active := False;
//CDSet_VCD.parameters.ParamByName('I_DEPT_CD').value := combx_MgtDept.Text;
  CDSet_VCD.parameters.ParamByName('I_DEPT_CD').value :=
  Trim(Copy(combx_MgtDept.Text, 1, Pos('-', combx_MgtDept.Text)-1));
  CDSet_VCD.active := True;

  with CDSet_VCD do
  begin
    First;
    combx_vendor_cd.Clear;
    combx_vendor_cd.Items.Add(' ');
    while not EOF do
    begin
      if Trim(Copy(FieldbyName('VENDOR_CD').AsString,1,1)) <> '' then
         combx_vendor_cd.Items.Add(FieldbyName('VENDOR_CD').AsString);
      Next;
    end;
  end;

  Cbo_acct1.Items.Clear;
  Cbo_acct2.Items.Clear;

  // 관리부서에 따른 계정과목을 조회한다.
  with DM1, CDSet_ACCT_CD2 do
  begin
    Active := False;
    CDSet_ACCT_CD2.Parameters.ParamByName('I_MGT_DEPT_CD').Value :=
    Trim(Copy(combx_MgtDept.Text, 1, Pos('-', combx_MgtDept.Text)-1));
    CDSet_ACCT_CD2.Parameters.ParamByName('I_ASSET_CLS').Value := '1';

    Active := True;

    if RecordCount <= 0 then exit;
       First;
       Cbo_acct1.Items.Add(' ');
       Cbo_acct2.Items.Add(' ');
       while not EOF do
       begin
         Cbo_acct1.Items.Add(FieldByName('ACCT_CD').AsString);
         Cbo_acct2.Items.Add(FieldByName('ACCT_CD').AsString);
         Next;
       end;
  end;

end;

procedure TGE4602S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4602S0.combx_vendor_cdClick(Sender: TObject);
begin
     if combx_MgtDept.Text = '' then exit;
     CDSet_VNM.Active := False;
//   CDSet_VNM.parameters.ParamByName('VENDORCD').value := combx_vendor_cd.Text;
     CDSet_VNM.parameters.ParamByName('VENDORCD').value :=
     Trim(Copy(combx_vendor_cd.Text, 1, Pos('-', combx_vendor_cd.Text)-1));
     CDSet_VNM.Active := True;
     stx_vendornm.Caption := CDSet_VNM.FieldByName('VENDOR_NM').AsString;
end;

procedure TGE4602S0.combx_vendor_cdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_vendor_cdClick(Sender);
end;


procedure TGE4602S0.FormDestroy(Sender: TObject);
begin
   GE4602S0 := nil;
end;

end.
