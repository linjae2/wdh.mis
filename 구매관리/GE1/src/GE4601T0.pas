//--------------------------------------------------------------------------------//
//  Form Id     : GE4601S0
//  Description : 재고 출력관리 물품입고명세출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//--------------------------------------------------------------------------------//
unit GE4601T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ShellAPI;

type
  TGE4601S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    Label3: TLabel;
    RadioGroup2: TRadioGroup;
    Panel2: TPanel;
    Edit1: TEdit;
    Label8: TLabel;
    Edit2: TEdit;
    Label4: TLabel;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4601S0: TGE4601S0;

implementation

uses GE4601B0, DBT1, GEFunc, GEWait;

{$R *.DFM}

procedure TGE4601S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4601S0 := nil;
end;

procedure TGE4601S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4601S0 := nil;
end;

procedure TGE4601S0.Bbt_PreviewClick(Sender: TObject);
var sXLS :String;
begin
  ShowWait(1);
  Application.ProcessMessages;
  GE4601R0 := TGE4601R0.Create(Application);

  with GE4601R0 do
  begin
    CDSet_MtrIn.Active := False;
    CDSet_MtrIn.SQL.clear;
    CDSet_MtrIn.SQL.Text := ' select A.PUTIN_CLS 	   A_PUTIN_CLS 	 ,                    '
                          + '	      A.DEPT_CD          A_DEPT_CD     ,                  '
                          + '       A.YR               A_YR          ,                  '
                          + '       A.SEQ              A_SEQ         ,                  '
                          + '       A.VENDOR_CD        A_VENDOR_CD   ,                  '
                          + '       A.PUTIN_DTE        A_PUTIN_DTE   ,                  '
                          + '       B.LINE_NO          B_LINE_NO     ,                  '
                          + '       B.QTY              B_QTY         ,                  '
                          + '       B.PRC              B_PRC         ,                  '
                          + '       B.PUTIN_MONY       B_PUTIN_MONY  ,                  '
                          + '       B.MAKER_CD         B_MAKER_CD    ,                  '
                          + '       C.MTR_NM_KOR       C_MTR_NM_KOR  ,                  '
                          + '       C.MTR_NM_ENG2      C_MTR_NM_ENG2 ,                  '
                          + '       C.SZ               C_SZ          ,                  '
                          + '       C.UNT              C_UNT         ,                  '
                          + '       C.ASSET_CLS        C_ASSET_CLS   ,                  '
                          + '       C.MTR_CD           C_MTR_CD      ,                  '
                          + '       C.MTR_SUBCD        C_MTR_SUBCD   ,                  '
                          + '       D.VENDOR_NM        D_VENDOR_NM   ,                  '
                          + '       E.MAKER_NM         E_MAKER_NM                       '
                          + '  from GEMDPICT A, GEMDPIDT B, GEMTCDIT C,                 '
                          + '       GEVNDIFT D, GEMANCOT E                              '
                          + ' Where   A.PUTIN_CLS  = B.PUTIN_CLS                        '
                          + '   And   A.DEPT_CD    = B.DEPT_CD                          '
                          + '   And   A.YR         = B.YR                               '
                          + '   And   A.SEQ        = B.SEQ                              '
                          + '   And   B.ASSET_CLS  = C.ASSET_CLS                        '
                          + '   And   B.MTR_CD     = C.MTR_CD                           '
                          + '   And   B.MTR_SUBCD  = C.MTR_SUBCD                        '
                          + '   AND   B.MAKER_CD  *= E.MAKER_CD                         '
                          + '   And  A.VENDOR_CD  *= D.VENDOR_CD                        '
                          + '   AND   A.PUTIN_CLS  = ''A''                              '
                          + '   And   C.BUY_REQ_YN = ''Y''                              '
                          + '   And   A.DEPT_CD    = C.MGT_DEPT                         '
                          + '   And   B.DEPT_CD    = :I_MGT_DEPT                        '
                          + '   And   A.PUTIN_DTE between :PUTIN_DTE_F and :PUTIN_DTE_T ';
    case GE4601S0.RadioGroup2.ItemIndex of
      0 : BEGIN
            CDSet_MtrIn.SQL.Add (' Order by A_PUTIN_CLS, A_DEPT_CD, A_YR, A_SEQ, B_LINE_NO');  //입고번호
            QRGROUP2.Enabled := FALSE;
            QRBand3.Enabled := FALSE;
          END;
      1 : begin
            CDSet_MtrIn.SQL.Add (' Order by A_PUTIN_DTE,A_VENDOR_CD,A_SEQ,B_LINE_NO');   //입고일자 + 공급처
          end;
    end;

    CDSet_MtrIn.Parameters.ParamByName('I_MGT_DEPT').value := combx_MgtDept.text;
    CDSet_MtrIn.Parameters.ParamByName('PUTIN_DTE_F').value := FormatDateTime('YYYY-MM-DD',DTP_F.Date);
    CDSet_MtrIn.Parameters.ParamByName('PUTIN_DTE_T').value := FormatDateTime('YYYY-MM-DD',DTP_T.Date);
    CDSet_MtrIn.Active := True;

    IF (EDIT1.TEXT <> '') AND (EDIT2.TEXT <> '') THEN
    BEGIN
    CDSet_MtrIn.Filtered := FALSE;
    CDSet_MtrIn.filter := 'C_MTR_CD >= ''' + EDIT1.TEXT
                          + ''' AND C_MTR_CD <= ''' + EDIT2.TEXT + '''';
    CDSet_MtrIn.Filtered := true;
    END;
    HideWait;

    if CDSet_MtrIn.RecordCount < 1 then
    begin
       Showmessage('조회 자료가 없습니다.');
       GE4601R0.Close;
       Exit;
    end;
  end;

  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }

//////// 2007-08-20 (+)
     GE4601R0.CDSet_MtrIn.FieldByName('CaMtrCd').Visible := False;
     GE4601R0.CDSet_MtrIn.FieldByName('CaSum').Visible := False;
     GE4601R0.CDSet_MtrIn.FieldByName('A_PUTIN_CLS').Visible := False;
     GE4601R0.CDSet_MtrIn.FieldByName('A_DEPT_CD').Visible := False;
     GE4601R0.CDSet_MtrIn.FieldByName('A_YR').Visible := False;
     GE4601R0.CDSet_MtrIn.FieldByName('A_SEQ').Visible := False;

///////

     AddTitle(GE4601R0.CDSet_MtrIn);

     sXLS := '물품입고 명세 출력';

     PutData(GE4601R0.CDSet_MtrIn, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
  end
  else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4601R0.QuickRep1.PreviewModal
  else
     GE4601R0.QuickRep1.Print;

   GE4601R0.Close;
end;


procedure TGE4601S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;



procedure TGE4601S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_onlymgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
  //DM1.CDSet_MGT_Dept.Open;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
end;



procedure TGE4601S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

   IF combx_MgtDept.Text = 'DR' THEN
   BEGIN
      LABEL4.Visible := TRUE;
      PANEL2.Visible := TRUE;
   END
   ELSE
   BEGIN
      EDIT1.Clear;
      EDIT2.CLEAR;
      LABEL4.VISIBLE := FALSE;
      PANEL2.Visible := FALSE;
   END;

end;



procedure TGE4601S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

end.
