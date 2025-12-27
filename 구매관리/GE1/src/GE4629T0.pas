{==========================================================================
   화일이름 : GE4629T0.PAS
   화일설명 : 구매/재고 계정과목 별 물품별 반납액 현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4629T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   ShellAPI;

type
  TGE4629S0 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    bbtPrint: TBitBtn;
    bbtPreview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label1: TLabel;
    Combx_MgtDept: TComboBox;
    rg1: TRadioGroup;
    gbx1: TGroupBox;
    Label3: TLabel;
    ed1: TEdit;
    Label2: TLabel;
    ed2: TEdit;
    stx_MgtDeptNm: TStaticText;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtPreviewClick(Sender: TObject);
    procedure Combx_MgtDeptChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rg1Click(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
   St_Dept_cd : String;
    { Public declarations }
  end;

var
  GE4629S0: TGE4629S0;

implementation

uses GE4629B0, DBT1,GEFunc, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 : 1999.7.27
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
procedure TGE4629S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4629S0 := nil;
end;

procedure TGE4629S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4629S0 := nil;
end;

procedure TGE4629S0.bbtPreviewClick(Sender: TObject);
var sXLS : String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4629R0 := TGE4629R0.Create(Application);

   with GE4629R0 do
   begin
      CDSet_4629.Active := False;
      CDSet_4629.SQL.Clear;
      CDSet_4629.SQL.Text := '  select /*+rule*/                                         '
                           + '         A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) PUTIN_NO, '
                           + '         A.PUTIN_CLS           A_PUTIN_CLS   ,             '
                           + '         A.DEPT_CD             A_DEPT_CD     ,             '
                           + '         A.YR                  A_YR          ,             '
                           + '         A.SEQ                 A_SEQ         ,             '
                           + '         A.ASSET_CLS           A_ASSET_CLS   ,             '
                           + '         A.MTR_CD              A_MTR_CD      ,             '
                           + '         A.MTR_SUBCD           A_MTR_SUBCD   ,             '
                           + '         A.QTY                 A_QTY         ,             '
                           + '         B.PUTIN_DTE           B_PUTIN_DTE   ,             '
                           + '         C.MTR_NM_KOR          C_MTR_NM_KOR  ,             '
                           + '         C.SZ                  C_SZ          ,             '
                           + '         C.UNT                 C_UNT         ,             '
                           + '         C.ACCT_CD             C_ACCT_CD     ,             '
                           + '         D.AVE_PRC             D_AVE_PRC     ,             '
                           + '         round(A.QTY*D.AVE_PRC,0)   MONY     ,             '
                           + '         E.ACCT_NM             E_ACCT_NM                   '
                           + '   from  GEMDPIDT A, GEMDPICT B,                           '
                           + '         GEMTCDIT C, GCCACCTT E, GEMAVPRT  D               '
                           + '   where A.PUTIN_CLS    = B.PUTIN_CLS                      '
                           + '     and A.DEPT_CD      = B.DEPT_CD                        '
                           + '     and A.YR           = B.YR                             '
                           + '     and A.SEQ          = B.SEQ                            '
                           + '     and A.QTY         <>  0                               '
                           + '     and A.ASSET_CLS    = C.ASSET_CLS                      '
                           + '     and A.MTR_CD       = C.MTR_CD                         '
                           + '     and A.MTR_SUBCD    = C.MTR_SUBCD                      '
                           + '     and D.ASSET_CLS    = C.ASSET_CLS                      '
                           + '     and D.MTR_CD       = C.MTR_CD                         '
                           + '     and D.MTR_SUBCD    = C.MTR_SUBCD                      '
                           + '     and D.OCC_DTE      = B.PUTIN_DTE                      '
                           + '     and C.ACCT_CD     *= E.ACCT_CD                        '
                           + '     and A.PUTIN_CLS    = ''C''                            '
                           + '     and A.DEPT_CD      = :I_DEPT_CD                       '
                           + '     and B.PUTIN_DTE between :I_DTE_F and :I_DTE_T         '
                           + ' order by C.ACCT_CD, A.MTR_CD                              ';

      CDSet_4629.Parameters.ParamByName('I_DEPT_CD').value  := Combx_MgtDept.Text;
      CDSet_4629.Parameters.ParamByName('I_DTE_F').value    := FormatDateTime('YYYY-MM-DD',DTP1.Date);
      CDSet_4629.Parameters.ParamByName('I_DTE_T').value    := FormatDateTime('YYYY-MM-DD',DTP2.Date);

      CDSet_4629.Active := True;

      if (rg1.ItemIndex = 0) then // 불출부서 별
      begin
        // 조회 선택에서 계정과목 별을 선택 시 작업한다.
        CDSet_4629.Filtered := False;
        CDSet_4629.Filter   := '';
        CDSet_4629.Filter := CDSet_4629.Filter
                           + 'C_ACCT_CD >= '''
                           + ed1.Text
                           + ''' and C_ACCT_CD <= '''
                           + ed2.Text
                           + '''';

        CDSet_4629.Filtered := True;
      end;

      QRLb9.Caption  := stx_MgtDeptNm.Caption;     // 부서
      QRLb10.Caption := FormatDateTime('YYYY-MM-DD',DTP1.Date);  // 기간 from
      QRLb11.Caption := FormatDateTime('YYYY-MM-DD',DTP2.Date);  // 기간 to

      HideWait;

      if CDSet_4629.RecordCount < 1 then
      begin
         Showmessage('조회자료가 없습니다');
          GE4629R0.Free;
         Exit;
      end;


  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4629R0.CDSet_4629);

     sXLS := '계정과목별 물품별 반납액 현황';

     PutData(GE4629R0.CDSet_4629, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
  end
  else if (TBitBtn(Sender).Name = 'bbtPreview') then
          QuickRep1.PreviewModal
      else
          QuickRep1.Print;
   end;

   GE4629R0.Free;
end;

procedure TGE4629S0.Combx_MgtDeptChange(Sender: TObject);
begin
   {DM2.CDSet3.Active := False;
   with DM2.EP3.SelectRPC.Params do
      begin
        ParamByName('DEPTCD').value    := Combx_MgtDept.Text;
      end;  //with end
   DM2.CDSet3.Active := True;

   St_Mgt_nm.Caption := DM2.CDSet3.FieldByName('DEPT_NM').AsString;}

end;

procedure TGE4629S0.FormCreate(Sender: TObject);
begin
   //St_Dept_cd         := '77777';

   DTP1.Date          := Date;
   DTP2.Date          := Date;

   with DM1.CDSet_onlymgtdept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin

      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
   {DM2.CDSet03.Active := False;
   DM2.CDSet03.Active := True;
   with DM2.CDSet03 do
   begin
     First;
     while not EOF do
     begin
       Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
       Next;
     end;
   end;

   Combx_MgtDept.Text := St_Dept_cd;
   Combx_MgtDeptChange(Sender);  }

end;

procedure TGE4629S0.rg1Click(Sender: TObject);
begin
   case rg1.ItemIndex of
    0 : gbx1.Visible := True;
    1 : gbx1.Visible := False;
   end;
end;

procedure TGE4629S0.Combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

  with DM1 do
  begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;


end;

procedure TGE4629S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

end.
