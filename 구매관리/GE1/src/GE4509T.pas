//--------------------------------------------------------------------------------//
//  Form Id     : GE4509T
//  Description :  자산관리부  계정별 반납현황
//  Remark      :
//--------------------------------------------------------------------------------//
unit GE4509T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,  Provider ;

type
  TGE4509S = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    BitBtn9: TBitBtn;
    Label3: TLabel;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    rg_BackRsn: TRadioGroup;
    Label7: TLabel;
    RG_koeg: TRadioGroup;
    Combx_MgtDeptnm: TComboBox;
    Cbo_acct1: TComboBox;
    Label4: TLabel;
    Cbo_acct2: TComboBox;
    Label2: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure combx_MgtDeptChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Combx_MgtDeptnmClick(Sender: TObject);
    procedure Cbo_acct1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4509S: TGE4509S;

implementation

uses GE4509B0, DBT1, GEFunc, GEgValue, DBT0, GEWait;

{$R *.DFM}

procedure TGE4509S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4509S := nil;
end;

procedure TGE4509S.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4509S := nil;
end;

procedure TGE4509S.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4509R0 := TGE4509R0.Create(Application);
  with GE4509R0 do begin
    CDSet1.Filter := '';
    CDSet1.Filtered := False;
    CDSet1.Active := False;
    CDSet1.SQL.Clear;
    CDSet1.SQL.Text := ' SELECT AA.ACCT_CD       ACCT_CD,                                                                '
                     + '         EE.ACCT_NM       ACCT_NM,                                                               '
                     + '         AA.PUTIN_DTE     PUTIN_DTE,                                                             '
                     + '         AA.SEND_DEPT_CD  SEND_DEPT_CD,                                                          '
                     + '         CC.MTR_NM_KOR|| ( case when AA.MTR_CNT =1 then ''''                                     '
                     + '                                     else '' 외  ''||convert(varchar,( AA.MTR_CNT - 1))||'' 종'' '
                     + '                            end ) MTR_NM_KOR,                                                    '
                     + '         CC.MTR_NM_ENG2||( case when AA.MTR_CNT =1 then ''''                                     '
                     + '                                     else '' 외  ''||convert(varchar,( AA.MTR_CNT - 1))||'' 종'' '
                     + '                            end ) MTR_NM_ENG2,                                                   '
                     + '         AA.BACK_RSN      BACK_RSN,                                                              '
                     + '         AA.MTR_CNT       MTR_CNT,                                                               '
                     + '         AA.TOT_MONY      TOT_MONY                                                               '
                     + '  FROM (                                                                                         '
                     + '         SELECT A.PUTIN_DTE       PUTIN_DTE,                                                     '
                     + '                B.PUTIN_CLS       PUTIN_CLS,                                                     '
                     + '                B.DEPT_CD         DEPT_CD,                                                       '
                     + '                B.YR              YR,                                                            '
                     + '                B.SEQ             SEQ,                                                           '
                     + '                C.ACCT_CD         ACCT_CD,                                                       '
                     + '                A.SEND_DEPT_CD    SEND_DEPT_CD,                                                  '
                     + '                A.BACK_RSN        BACK_RSN,                                                      '
                     + '                SUM(B.PUTIN_MONY) TOT_MONY,                                                      '
                     + '                COUNT(B.MTR_CD)   MTR_CNT                                                        '
                     + '           FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C                                               '
                     + '          WHERE B.PUTIN_CLS   = A.PUTIN_CLS                                                      '
                     + '            AND B.DEPT_CD     = A.DEPT_CD                                                        '
                     + '            AND B.YR          = A.YR                                                             '
                     + '            AND B.SEQ         = A.SEQ                                                            '
                     + '            AND C.ASSET_CLS   = B.ASSET_CLS                                                      '
                     + '            AND C.MTR_CD      = B.MTR_CD                                                         '
                     + '            AND C.MTR_SUBCD   = B.MTR_SUBCD                                                      '
                     + '            AND A.PUTIN_CLS   = ''C''                                                            '
                     + '            AND A.DEPT_CD     = :I_DEPT_CD                                                       '
                     + '            AND A.PUTIN_DTE BETWEEN  :DTE_F AND :DTE_T                                           '
                     + '            AND C.ACCT_CD BETWEEN isnull(rtrim( :ACCT_F ), C.ACCT_CD)                            '
                     + '                              AND isnull(rtrim( :ACCT_T ), C.ACCT_CD)                            '
                     + '            GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ,                           '
                     + '                     C.ACCT_CD, A.SEND_DEPT_CD, A.BACK_RSN ) AA,                                 '
                     + '        GEMDPIDT BB, GEMTCDIT CC,  GCCACCTT EE                                                   '
                     + '  WHERE AA.PUTIN_CLS = BB.PUTIN_CLS                                                              '
                     + '    AND AA.DEPT_CD     = BB.DEPT_CD                                                              '
                     + '    AND AA.YR          = BB.YR                                                                   '
                     + '    AND AA.SEQ         = BB.SEQ                                                                  '
                     + '    AND BB.ASSET_CLS   = CC.ASSET_CLS                                                            '
                     + '    AND BB.MTR_CD      = CC.MTR_CD                                                               '
                     + '    AND BB.MTR_SUBCD   = CC.MTR_SUBCD                                                            '
                     + '    AND AA.ACCT_CD    *= EE.ACCT_CD                                                              '
                     + '    AND (AA.ACCT_CD ||''-''|| convert(varchar,BB.LINE_NO) )                                      '
                     + '                           IN (SELECT  G.ACCT_CD ||''-''|| convert(varchar,MIN(F.LINE_NO))       '
                     + '                                 FROM GEMDPIDT F , GEMTCDIT G                                    '
                     + '                                WHERE F.PUTIN_CLS = BB.PUTIN_CLS                                 '
                     + '                                  AND F.DEPT_CD   = BB.DEPT_CD                                   '
                     + '                                  AND F.YR        = BB.YR                                        '
                     + '                                  AND F.SEQ       = BB.SEQ                                       '
                     + '                                  AND G.ASSET_CLS = F.ASSET_CLS                                  '
                     + '                                  AND G.MTR_CD    = F.MTR_CD                                     '
                     + '                                  AND G.MTR_SUBCD = F.MTR_SUBCD                                  '
                     + '                             GROUP BY G.ACCT_CD    )                                             '
                     + ' ORDER BY AA.ACCT_CD,     AA.PUTIN_DTE                                                           ';

    with CDSet1.Parameters do begin
      ParamByName('I_DEPT_CD').value  := combx_MgtDept.Text;
      ParamByName('DTE_F').value := DateToStr(DTP_F.Date);
      ParamByName('DTE_T').value := DateToStr(DTP_T.Date);
      ParamByName('ACCT_F').value := cbo_acct1.Text;
      ParamByName('ACCT_T').value := cbo_acct2.Text;
    end;
    CDSet1.Active := True;

    case rg_BackRsn.ItemIndex of
      1: begin
         CDSet1.Filter := 'BACK_RSN = ''1'' or  BACK_RSN = ''2''';
         QRLabel1.Caption := '계정별 잉여반납 현황';
         end;
      2: begin
         CDSet1.Filter := 'BACK_RSN <> ''1'' and  BACK_RSN <> ''2''';
         QRLabel1.Caption := '계정별 기타반납 현황';
         end;
    end;
    CDSet1.Filtered := True;

    if CDSet1.RecordCount < 1 then begin
      MessageDlg('자료가 없습니다.!!', mtWarning, [mbOK],0);
      HideWait;
      Exit;
    end;
  end;

  HideWait;
  if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4509R0.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                          else GE4509R0.QuickRep1.Print;
  GE4509R0.Close;
end;

procedure TGE4509S.combx_MgtDeptChange(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;
  with DM1 do begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    Combx_MgtDeptnm.text  := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
  if combx_MgtDept.Text = gsPHM then RG_koeg.ItemIndex := 1 ;

    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
      Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14      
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

procedure TGE4509S.FormCreate(Sender: TObject);
begin
  DTP_F.Date := Date;
  DTP_T.Date := Date;

  // 관리부서 코드  from  관리부서별 계정과목 
  with DM1.CDSet_OnlyMgtDept do begin
    if not(Active) then Open;
    First;
    while not EOF do begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString);     // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptChange(sender);
end;

procedure TGE4509S.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MgtDeptChange(Sender);
end;

procedure TGE4509S.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption   := Combx_MgtDeptnm.Text;
   combx_MgtDeptChange(sender);
end;

procedure TGE4509S.Cbo_acct1Change(Sender: TObject);
begin
   Cbo_acct2.TEXT := Cbo_acct1.TEXT;
end;

end.
