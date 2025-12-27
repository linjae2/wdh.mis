{==============================================================================
   화일이름 : GE4613T0.PAS
   작 성 일 : 1998년 11월 30일
   화일설명 : 구매/재고 재고 출력관리 일일 물품 입출고 현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4613T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask;

type
  TGE4613S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label11: TLabel;
    dtp_Dte: TDateTimePicker;
    Label2: TLabel;
    ed_ACCT_CD_F: TEdit;
    Label3: TLabel;
    ed_ACCT_CD_T: TEdit;
    BitBtn2: TBitBtn;
    bbtPreview: TBitBtn;
    BitBtn9: TBitBtn;
    Label1: TLabel;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Label6: TLabel;
    Label7: TLabel;
    RG_as: TRadioGroup;
    gbx1: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    ed_mtr1: TEdit;
    ed_mtr2: TEdit;
    RG_koeg: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtPreviewClick(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure RG_asClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4613S0: TGE4613S0;

implementation

uses GE4613B0, DBT1, GeFunc,GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4613S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4613S0 := nil;
end;

procedure TGE4613S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4613S0.bbtPreviewClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;
   GE4613R0 := TGE4613R0.Create(Application);

   with GE4613R0 do
   begin
      CDSet_DayQty.Active  := False;
      CDSet_DayQty.SQL.Clear;
      CDSet_DayQty.SQL.Text := ' SELECT /*+ordered*/ DISTINCT                                                '
                             + '        B.ASSET_CLS                                        ASSET_CLS,        '
                             + '        B.MTR_CD                                           MTR_CD,           '
                             + '        B.MTR_SUBCD                                        MTR_SUBCD,        '
                             + '        C.MTR_NM_ENG2                                      MTR_NM_ENG2,      '
                             + '        C.MTR_NM_KOR                                       MTR_NM_KOR,       '
                             + '        C.SZ                                               SZ,               '
                             + '        C.UNT                                              UNT,              '
                             + '        D.MAKER_NM                                         MAKER_NM,         '
                             + '        sum(B.QTY)                                         PUTIN_QTY,        '
                             + '        sum(B.PUTIN_MONY)                                  PUTIN_MONY,       '
                             + '        convert(float,0.0)                                 TOUT_QTY,         '
                             + '        convert(float,0.0)                                 TOUT_MONY,        '
                             + '        F.T_STCK                                           STCK_QTY,         '
                             + '        F.T_STCK_MONY                                      STCK_MONY         '
                             + '   FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C, GEMANCOT D,GEMAVPRT F            '
                             + '  WHERE A.PUTIN_CLS            = B.PUTIN_CLS                                 '
                             + '    AND A.DEPT_CD              = B.DEPT_CD                                   '
                             + '    AND A.YR                   = B.YR                                        '
                             + '    AND A.SEQ                  = B.SEQ                                       '
                             + '    AND B.ASSET_CLS            = C.ASSET_CLS                                 '
                             + '    AND B.MTR_CD               = C.MTR_CD                                    '
                             + '    AND B.MTR_SUBCD            = C.MTR_SUBCD                                 '
                             + '    AND D.MAKER_CD             =* B.MAKER_CD                                  '
                             + '    AND F.ASSET_CLS            = B.ASSET_CLS                                 '
                             + '    AND F.MTR_CD               = B.MTR_CD                                    '
                             + '    AND F.MTR_SUBCD            = B.MTR_SUBCD                                 '
                             + '    AND F.OCC_DTE              = A.PUTIN_DTE                                 '
                             + '    AND C.MGT_DEPT       =  :I_DEPT                                          '
                             + '    AND C.ACCT_CD   BETWEEN isnull(rtrim( :ACCT_CD_F ) ,C.ACCT_CD)           '
                             + '                        AND isnull(rtrim( :ACCT_CD_T ) ,C.ACCT_CD)           '
                             + '    AND B.MTR_CD    BETWEEN isnull(rtrim( :MTR_CD_F  ) ,B.MTR_CD )           '
                             + '                        AND isnull(rtrim( :MTR_CD_T  ) ,B.MTR_CD )           '
                             + '    AND A.PUTIN_DTE = :I_DTE                                                 '
                             + '   group by B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.MTR_NM_ENG2, C.MTR_NM_KOR, '
                             + '       C.SZ, C.UNT, D.MAKER_NM, F.T_STCK, F.T_STCK_MONY                      '
                             + '  UNION ALL                                                                  '
                             + ' SELECT  B.ASSET_CLS                                         ASSET_CLS,      '
                             + '         B.MTR_CD                                            MTR_CD,         '
                             + '         B.MTR_SUBCD                                         MTR_SUBCD,      '
                             + '         D.MTR_NM_ENG2                                       MTR_NM_ENG2,    '
                             + '         D.MTR_NM_KOR                                        MTR_NM_KOR,     '
                             + '         D.SZ                                                SZ,             '
                             + '         D.UNT                                               UNT,            '
                             + '         convert(varchar,'''')                               MAKER_NM,       '
                             + '         convert(float,0.0)                                  PUTIN_QTY,      '
                             + '         convert(float,0.0)                                  PUTIN_MONY,     '
                             + '         sum(B.QTY)                                          TOUT_QTY,       '
                             + '         SUM(B.TOUT_MONY)                                    TOUT_MONY,      '
                             + '         C.T_STCK                                            STCK_QTY,       '
                             + '         C.T_STCK_MONY                                       STCK_MONY       '
                             + '   FROM GEMDPOCT A, GEMDPODT B, GEMAVPRT C, GEMTCDIT D                       '
                             + '  WHERE A.TOUT_CLS             = B.TOUT_CLS                                  '
                             + '    AND A.DEPT_CD              = B.DEPT_CD                                   '
                             + '    AND A.YR                   = B.YR                                        '
                             + '    AND A.SEQ                  = B.SEQ                                       '
                             + '    AND C.MTR_CD               = B.MTR_CD                                    '
                             + '    AND C.ASSET_CLS            = B.ASSET_CLS                                 '
                             + '    AND C.MTR_SUBCD            = B.MTR_SUBCD                                 '
                             + '    AND D.ASSET_CLS            = B.ASSET_CLS                                 '
                             + '    AND D.MTR_CD               = B.MTR_CD                                    '
                             + '    AND D.MTR_SUBCD            = B.MTR_SUBCD                                 '
                             + '    AND C.OCC_DTE              = A.TOUT_DTE                                  '
                             + '    AND D.MGT_DEPT             = :I_DEPT1                                    '
                             + '    AND D.ACCT_CD   BETWEEN isnull(rtrim( :ACCT_CD_F1 ), D.ACCT_CD )         '
                             + '                        AND isnull(rtrim( :ACCT_CD_T1 ), D.ACCT_CD )         '
                             + '    AND B.MTR_CD    BETWEEN isnull(rtrim( :MTR_CD_F1  ), B.MTR_CD  )         '
                             + '                        AND isnull(rtrim( :MTR_CD_T1  ), B.MTR_CD  )         '
                             + '    AND A.TOUT_DTE = :I_DTE1                                                 '
                             + '   group by B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, D.MTR_NM_ENG2, D.MTR_NM_KOR, '
                             + '           D.SZ,D.UNT, C.AVE_PRC, C.T_STCK, C.T_STCK_MONY                    ';

                               
      with CDSet_DayQty.Parameters do
      begin
        ParamByName('I_DTE').Value  := DateToStr(dtp_Dte.Date);
        ParamByName('I_DEPT').Value := Combx_MgtDept.Text;
        ParamByName('ACCT_CD_F').Value := ed_ACCT_CD_F.Text;
        ParamByName('ACCT_CD_T').Value := ed_ACCT_CD_T.Text;
        ParamByName('MTR_CD_F').Value := ed_mtr1.Text;
        ParamByName('MTR_CD_T').Value := ed_mtr2.Text;

        ParamByName('I_DTE1').Value  := DateToStr(dtp_Dte.Date);
        ParamByName('I_DEPT1').Value := Combx_MgtDept.Text;
        ParamByName('ACCT_CD_F1').Value := ed_ACCT_CD_F.Text;
        ParamByName('ACCT_CD_T1').Value := ed_ACCT_CD_T.Text;
        ParamByName('MTR_CD_F1').Value := ed_mtr1.Text;
        ParamByName('MTR_CD_T1').Value := ed_mtr2.Text;
      end;
      CDSet_DayQty.Active  := True;
//      CDSet_DayQty.IndexfieldNames := 'MTR_CD';
      HideWait;
      case RG_koeg.ItemIndex of //한글 영문 조회
        0 : QRDBText2.DataField := 'MTR_NM_KOR';
        1 : QRDBText2.DataField := 'MTR_NM_ENG2';
      end;

      if (TBitBtn(Sender).Name = 'bbtPreview') then
          QuickRep1.PreviewModal
      else
          QuickRep1.Print;
      Free;
   end;

end;

procedure TGE4613S0.Combx_MgtDeptClick(Sender: TObject);
begin
  if Combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TGE4613S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptClick(Combx_MgtDept);

end;

procedure TGE4613S0.FormCreate(Sender: TObject);
begin
  dtp_Dte.Date  := Date;

  // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);  
end;

procedure TGE4613S0.RG_asClick(Sender: TObject);
begin
   gbx1.Visible := (RG_as.ItemIndex = 1);
   ed_mtr1.Text := '';
   ed_mtr2.Text := '';

end;

end.
