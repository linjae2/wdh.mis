//--------------------------------------------------------------------------------//
//  Form Id     : GE4605S0
//  Description : 재고 출력관리 물품불출명세출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//--------------------------------------------------------------------------------//
unit GE4605T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   ADODB, ShellAPI;

type
  TGE4605S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    RadioGroup1: TRadioGroup;
    Label4: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    combx_Dept: TComboBox;
    SpeedButton2: TSpeedButton;
    stx_DeptNm: TStaticText;
    stx_MgtDeptNm: TStaticText;
    Label5: TLabel;
    RadioGroup2: TRadioGroup;
    combx_MgtDept: TComboBox;
    Label6: TLabel;
    Panel2: TPanel;
    Label8: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_DeptClick(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4605S0: TGE4605S0;

implementation

uses GE4605B0, GE8206T0, DBT1, GEFunc, GEWait;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4605S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4605S0 := nil;
end;

procedure TGE4605S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE4605S0.Bbt_PreviewClick(Sender: TObject);
var sXLS : String;
begin

   if stx_MgtDeptNm.Caption = '' then exit;

   ShowWait(1);
   Application.ProcessMessages;

   GE4605R0 := TGE4605R0.Create(Application);
     with GE4605R0 do
     begin
       CDSet_Out.Active := False;
       CDSet_Out.SQL.Clear;
       CDSet_Out.SQL.Text := ' select  A.TOUT_CLS             A_TOUT_CLS       ,      '
                           + '         A.DEPT_CD              A_DEPT_CD        ,      '
                           + '         A.YR                   A_YR             ,      '
                           + '         A.SEQ                  A_SEQ            ,      '
                           + '         A.LINE_NO              A_LINE_NO        ,      '
                           + '         B.TOUT_DTE             B_TOUT_DTE       ,      '
                           + '         B.RECE_DEPT_CD         B_RECE_DEPT_CD   ,      '
                           + '         A.ASSET_CLS            A_ASSET_CLS      ,      '
                           + '         A.MTR_CD               A_MTR_CD         ,      '
                           + '         A.MTR_SUBCD            A_MTR_SUBCD      ,      '
                           + '         C.MTR_NM_KOR           C_MTR_NM_KOR     ,      '
                           + '         C.MTR_NM_ENG2          C_MTR_NM_ENG2    ,      '
                           + '         C.SZ                   C_SZ             ,      '
                           + '         C.UNT                  C_UNT            ,      '
                           + '         D.AVE_PRC              D_AVE_PRC        ,      '
                           + '         A.QTY                  A_QTY            ,      '
                           + '         round(A.QTY*D.AVE_PRC,0)  MONY                 '
                           + '   from  GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GEMAVPRT D '
                           + '  Where  A.TOUT_CLS   = B.TOUT_CLS                      '
                           + '    And  A.DEPT_CD    = B.DEPT_CD                       '
                           + '    And  A.YR         = B.YR                            '
                           + '    And  A.SEQ        = B.SEQ                           '
                           + '    And  A.ASSET_CLS  = C.ASSET_CLS                     '
                           + '    And  A.MTR_CD     = C.MTR_CD                        '
                           + '    And  A.MTR_SUBCD  = C.MTR_SUBCD                     '
                           + '    And  D.ASSET_CLS  = C.ASSET_CLS                     '
                           + '    And  D.MTR_CD     = C.MTR_CD                        '
                           + '    And  D.MTR_SUBCD  = C.MTR_SUBCD                     '
                           + '    And  D.OCC_DTE    = B.TOUT_DTE                      '
                           + '    And  C.BUY_REQ_YN = ''Y''                           '
                           + '    And  A.TOUT_CLS   <> ''C''                          '
                           + '    And  C.MGT_DEPT   = :DEPTCD                         '
                           + '    And  B.RECE_DEPT_CD like :I_RECE_DEPT_CD            '
                           + '    And  B.TOUT_DTE between :TOUT_DTE_F and :TOUT_DTE_T ';

        // 출력순서 정하기 order by
        IF RadioGroup2.ItemIndex = 0 THEN
        begin
          case RadioGroup1.ItemIndex of
            0 : CDSet_Out.SQL.Add( ' Order by A_SEQ, A_LINE_NO, C_MTR_NM_KOR' );
            1 : CDSet_Out.SQL.Add( ' Order by B_TOUT_DTE,A_SEQ,C_MTR_NM_KOR,A_LINE_NO');
            2 : CDSet_Out.SQL.Add( ' Order by B_RECE_DEPT_CD,B_TOUT_DTE,A_SEQ,A_LINE_NO,C_MTR_NM_KOR');
          end;
        end
        ELSE
        begin
          case RadioGroup1.ItemIndex of
            0 : CDSet_Out.SQL.Add( ' Order by A_SEQ,A_LINE_NO,C_MTR_NM_ENG2');
            1 : CDSet_Out.SQL.Add( ' Order by B_TOUT_DTE,A_SEQ,C_MTR_NM_ENG2,A_LINE_NO');
            2 : CDSet_Out.SQL.Add( ' Order by B_RECE_DEPT_CD,B_TOUT_DTE,A_SEQ,A_LINE_NO,C_MTR_NM_ENG2');
          end;
       end;

       CDSet_Out.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
       CDSet_Out.Parameters.ParamByName('TOUT_DTE_F').value := FormatDateTime('YYYY-MM-DD', DTP_F.Date);
       CDSet_Out.Parameters.ParamByName('TOUT_DTE_T').value := FormatDateTime('YYYY-MM-DD', DTP_T.Date);

       IF TRIM(combx_Dept.Text) <> '' THEN
         CDSet_Out.Parameters.ParamByName('I_RECE_DEPT_CD').value := combx_Dept.Text
       ELSE
         CDSet_Out.Parameters.ParamByName('I_RECE_DEPT_CD').value := '%'; // 전체
         
      CDSet_Out.Active := True;
      HideWait;
      IF (EDIT1.TEXT <> '') AND (EDIT2.TEXT <> '') THEN
      BEGIN
        CDSet_OUT.Filtered := FALSE;
        CDSet_OUT.filter := 'A_MTR_CD >= ''' + EDIT1.TEXT
                          + ''' AND A_MTR_CD <= ''' + EDIT2.TEXT + '''';
        CDSet_OUT.Filtered := true;
      END;

      if CDSet_OUT.RecordCount < 1 then
      begin
         ShowMessage('조회 자료가 없습니다.');
         GE4605R0.Close;
         Exit;
      end;

       // 그룹
       case RadioGroup1.ItemIndex of
         0 : BEGIN    //불출번호
               qrgroup2.Expression := 'CDSet_Out.CaOutNo';
               QRGROUP1.Enabled := FALSE;
               QRBand3.Enabled := FALSE;
             END;
         1 : BEGIN    //불출일자
               qrgroup1.Expression := 'CDSet_Out.B_TOUT_DTE';
               qrgroup2.Expression := 'CDSet_Out.CaOutNo';
               QRLabel27.CAPTION := '불출일자별 합계 = >';
               QRGROUP1.Enabled := TRUE;
               QRBand3.Enabled := TRUE;
             END;
         2 : BEGIN    // 청구부서
               qrgroup1.Expression := 'CDSet_Out.B_RECE_DEPT_CD';
               qrgroup2.Expression := 'CDSet_Out.CaOutNo';
               QRLabel27.CAPTION := '청구부서별 합계 = >';
               QRGROUP1.Enabled := TRUE;
               QRBand3.Enabled := TRUE;
             END;
       end;
     end;


    if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE4605R0.CDSet_Out);

       sXLS := '물품불출 명세 출력';

       PutData(GE4605R0.CDSet_Out, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
       GE4605R0.QuickRep1.PreviewModal
    else
       GE4605R0.QuickRep1.Print;

     GE4605R0.Close;

end;

procedure TGE4605S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := Date;
  DTP_T.Date := Date;
end;

procedure TGE4605S0.FormCreate(Sender: TObject);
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

    with DM1.CDSet_Dept do
    begin
        if not(Active) then Open;
        First;
        while not EOF do
        begin
        combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);
        Next;
        end;
    end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);    
end;


procedure TGE4605S0.combx_DeptClick(Sender: TObject);
begin
  if combx_Dept.Text = '' then exit;

  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_Dept.Text;
    CDSet_Eqal.Active := True;
    stx_DeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
end;


procedure TGE4605S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_DeptClick(Sender);
end;



procedure TGE4605S0.SpeedButton2Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
  GE8206S0.ShowModal;
  combx_Dept.Text    := sDeptCd;
  stx_DeptNm.Caption := sDeptNm;
end;



procedure TGE4605S0.FormActivate(Sender: TObject);
begin
    with DM1.CDSEt_onlymgtDept do
    begin
    if not(Active) then Open;
    END;
end;

procedure TGE4605S0.combx_MgtDeptClick(Sender: TObject);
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
      LABEL6.Visible := TRUE;
      PANEL2.Visible := TRUE;
   END
   ELSE
   BEGIN
      EDIT1.Clear;
      EDIT2.CLEAR;
      LABEL6.VISIBLE := FALSE;
      PANEL2.Visible := FALSE;
   END;
end;

procedure TGE4605S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

end.
