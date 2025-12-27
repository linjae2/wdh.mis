unit GB3100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Spin, DBCtrls,
  Db, DBClient, Mask, ADODB, RzPanel, RzRadGrp;

type
  TGB3100S = class(TForm)
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Label4: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    Panel3: TPanel;
    RzPanel3: TRzPanel;
    rg_Jobtype1: TRzRadioGroup;
    bbt_Exit: TBitBtn;
    rg_Print_File: TRzRadioGroup;
    GroupBox1: TRzGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_Exit1Click(Sender: TObject);
    procedure bbt_Print1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure rg_Jobtype11Click(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3100S: TGB3100S;

implementation

uses GB3100B, GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB3100S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;  
end;

procedure TGB3100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB3100S := nil;
  Action := caFree;
end;

procedure TGB3100S.bbt_Exit1Click(Sender: TObject);
begin
  // 폼을 닫는다.
  GB3100S.Close;
end;

procedure TGB3100S.bbt_Print1Click(Sender: TObject);
var
  sDate:string;
  gJobtype : String; {직종코드 저장용 변수}
  s_Jobtype : String;
begin
     {조회 일자 받아오기}
     sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;

     SysDelay(1);

     {직종판단함수 Call - mUtils}
     gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);

     s_Jobtype := rg_Jobtype1.Items[rg_Jobtype1.itemIndex];

     GB3100R := TGB3100R.Create(Application);
     GB3100R.QuickRep1.PreviewInitialState :=  wsMaximized;
     with GB3100R do
     begin
          (*#+------------------------------------------------------------------------------+
          #|      RPC Name        : gba_sel_GBMOSALT3100                                  |
          #|      Description     : 월별급여테이블을 조회한다.-GB3100B에서 필요함.        |
          #|                        세무보고용 통계                                       |
          #|      Relational Table: GBMOSALT                                              |
          #+------------------------------------------------------------------------------+*)
          with CDSet1 do
          begin
               Try
                    GASPLHS := TGASPLHS.create(Application);
                    GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
                    GASPLHS.Show;
                    GASPLHS.Refresh;
                    Sql.Clear;
                    Sql.Add('   SELECT    B.GRADE                                                 GRADE,          ');
                    Sql.Add('             SUM(CASE A.PY_TAX_YN WHEN ''Y'' THEN 1 ELSE 0 END)          PY_TAX_Y_CNT,   ');
                    //Sql.Add('             SUM(CASE A.PY_TAX_YN WHEN ''N'' THEN 1 ELSE 0 END)          PY_TAX_Y_CNT,   ');
                    Sql.Add('             SUM(CASE A.PY_TAX_YN WHEN ''Y'' THEN A.WK_COM ELSE 0 END)   PY_COM_SUM,     ');
                    Sql.Add('             SUM(A.PY_GATAX_C)                                       PY_GATAX_SUM,   ');
                    Sql.Add('             SUM(A.PY_RES_TAX)                                       PY_RES_TAX_SUM, ');
                    Sql.Add('             SUM(CASE A.PY_TAX_YN WHEN ''N'' THEN 1 ELSE 0 END)       PY_TAX_N_CNT,   ');
                    Sql.Add('             SUM(CASE A.PY_TAX_YN WHEN ''N'' THEN WK_COM ELSE 0 END)  PY_TAX_N_MN,    ');
                    Sql.Add('             SUM(CASE A.BNS_TAX_YN WHEN ''Y'' THEN 1 ELSE 0 END)         BNS_TAX_Y_CNT,  ');
                    Sql.Add('             SUM(CASE A.BNS_TAX_YN WHEN ''Y'' THEN                                             ');
                    Sql.Add('                       (A.BNS+A.SPC_BNS+A.PTRAIN_MN+                                 ');
                    Sql.Add('                        A.ATT_ALW+A.INCNTIV+A.NOREST_ALW) ELSE 0 END) BNS_COM_SUM,    ');
                    Sql.Add('             SUM(A.BNS_GATAX_C)                                       BNS_GATAX_C_SUM,');
                    Sql.Add('             SUM(A.BNS_RES_TAX)                                       BNS_RES_TAX_SUM,');
                    Sql.Add('             SUM(CASE A.BNS_TAX_YN WHEN ''N'' THEN 1 ELSE 0 END)      BNS_TAX_N_CNT,  ');
                    Sql.Add('             SUM(CASE A.BNS_TAX_YN WHEN ''N'' THEN                                            ');
                    Sql.Add('                       (A.BNS+A.SPC_BNS+A.PTRAIN_MN+                                 ');
                    Sql.Add('                        A.ATT_ALW+A.INCNTIV+A.NOREST_ALW) ELSE 0 END) BNS_TAX_N_MN,   ');
                    Sql.Add('             SUM(CASE SIGN(ISNULL(A.WK_COM,0)-530000) WHEN -1 THEN 0 ELSE 1 END)     OVER_530TH   ');
                    Sql.Add('     FROM ( SELECT ID,             /*개인번호*/         ');
                    Sql.Add('                   PY_GATAX,       /*급여갑근세*/       ');
                    Sql.Add('                   PY_TAX_D,       /*급여세액공제*/     ');
                    Sql.Add('                   BNS_GATAX,      /*상여갑근세*/       ');
                    Sql.Add('                   BNS_FUND_MN,    /*상여기금출연*/     ');
                    Sql.Add('                   PY_GATAX_C,     /*갑근세징수액*/     ');
                    Sql.Add('                   PY_RES_TAX,     /*급여주민세*/       ');
                    Sql.Add('                   BNS,            /*상여금*/           ');
                    Sql.Add('                   SPC_BNS,        /*특별상여금*/       ');
                    Sql.Add('                   PTRAIN_MN,      /*체력단련비*/       ');
                    Sql.Add('                   ATT_ALW,        /*정근수당*/         ');
                    Sql.Add('                   INCNTIV,        /*성과급*/           ');
                    Sql.Add('                   NOREST_ALW,     /*연월차수당*/       ');
                    Sql.Add('                   BNS_GATAX_C,    /*상여갑근세징수액*/ ');
                    Sql.Add('                   BNS_RES_TAX,    /*상여주민세*/       ');
                    Sql.Add('                   CASE ISNULL(PY_T_SUM,0) WHEN 0 THEN ''N'' ELSE   ');
                    Sql.Add('                          (CASE ISNULL(PY_GATAX,0) WHEN 0 THEN  ');
                    Sql.Add('                                 (CASE ISNULL(PY_TAX_D,0) WHEN 0 THEN ''N'' ELSE ''Y'' END) ELSE ''Y'' END) END   PY_TAX_YN,  /*급여과세여부(Y)*/ ');
                    Sql.Add('                   CASE ISNULL((BNS+SPC_BNS+PTRAIN_MN+                                                              ');
                    Sql.Add('                               ATT_ALW+INCNTIV+NOREST_ALW),0) WHEN 0 THEN ''N'' ELSE                                                  ');
                    Sql.Add('                               (CASE ISNULL(BNS_GATAX,0) WHEN 0 THEN                                                          ');
                    Sql.Add('                                      (CASE ISNULL(BNS_TAX_D,0) WHEN 0 THEN ''N'' ELSE ''Y'' END) ELSE ''Y'' END) END  BNS_TAX_YN, /*상여과세여부(Y)*/ ');
                    Sql.Add('                   CASE SUBSTRING(JOBTYPE1_CD,1,1) WHEN ''3'' THEN                                         ');
                    Sql.Add('                          (PY_T_SUM - (BNS + SPC_BNS + PTRAIN_MN + ATT_ALW +                        ');
                    Sql.Add('                                       INCNTIV + NOREST_ALW + ATT_ALW)) ELSE                            ');
                    Sql.Add('                          (PY_T_SUM - (BNS + SPC_BNS + PTRAIN_MN + ATT_ALW +                        ');
                    Sql.Add('                                       INCNTIV + NOREST_ALW + TVAC_BON)) END  WK_COM /*평균소득*/      ');
                    Sql.Add('              FROM GBMOSALT                                                                         ');
                    Sql.Add('             WHERE PY_DT       LIKE ' + '''' + Trim(sDate) + '%''                              ');
                    Sql.Add('               AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)          ');
                    Sql.Add('               AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS) ');
                    Sql.Add('               AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)                ');
                    Sql.Add('               AND (PY_T_SUM > 0)                                                                   ');
                    Sql.Add('           )     A,                                                                                 ');
                    Sql.Add('           (/*소득 등급 및 등급별 금액 가져오기*/                                                   ');
                    //Sql.Add('             SET ROWCOUNT 1                                                                         ');
                    //Sql.Add('             SELECT ''0000-'' || (CASE SIGN(ITM_MN - 1000000) WHEN -1 THEN ''0'' ELSE '''' END) || CONVERT(CHAR,(ITM_MN / 1000))  GRADE,  ');
                    Sql.Add('             SELECT ''등급 0''     GRADE,  ');
                    Sql.Add('                   0               FROM_MN,                    ');
                    Sql.Add('                   ITM_MN          TO_MN                       ');
                    Sql.Add('              FROM GBPYNMMT_E2_VIEW                            ');
                    Sql.Add('             WHERE ITM_LAR_CD = ''E2''                         ');
                    Sql.Add('               AND NUM = 1                                     ');
                    Sql.Add('         /*      AND rownum = 1    */                          ');
                    //Sql.Add('             SET ROWCOUNT 0                                    ');
                    Sql.Add('             UNION                                             ');
                    Sql.Add('             /*나머지 등급*/                                   ');
                    //Sql.Add('             SELECT  (CASE SIGN(A.ITM_MN - 1000000) WHEN -1 THEN ''0'' ELSE '''' END) || CONVERT(CHAR,(A.ITM_MN / 1000)) || ''-'' ||    ');
                    //Sql.Add('                     (CASE SIGN(B.ITM_MN - 1000000) WHEN -1 THEN ''0'' ELSE '''' END) || CONVERT(CHAR,(B.ITM_MN / 1000))         GRADE, ');
                    Sql.Add('             SELECT  A.ITM_NM        GRADE, ');
                    Sql.Add('                     A.ITM_MN        FROM_MN,                   ');
                    Sql.Add('                     B.ITM_MN        TO_MN                      ');
                    Sql.Add('              FROM GBPYNMMT_E2_VIEW A, GBPYNMMT_E2_VIEW B       ');
                    Sql.Add('             WHERE A.ITM_LAR_CD = ''E2''                        ');
                    Sql.Add('               AND B.ITM_LAR_CD = ''E2''                        ');
                    Sql.Add('               AND A.NUM = B.NUM - 1  ');
                    //Sql.Add('        /*     AND A.ITM_SMA_CD = chr(ascii(B.ITM_SMA_CD)-1) */ ');
                    Sql.Add('             UNION                                              ');
                    Sql.Add('             /*기타 등급*/                                      ');
                    Sql.Add('             SELECT  ''기      타''  GRADE,                     ');
                    Sql.Add('                     8000001         FROM_MN,                   ');
                    Sql.Add('                     99999999        TO_MN  ) B                 ');
                    Sql.Add('   WHERE  A.WK_COM  >= B.FROM_MN                               ');
                    Sql.Add('     AND  A.WK_COM  <  B.TO_MN                                 ');
                    Sql.Add('   GROUP BY B.GRADE                                             ');
                    Memo1.Text := '';
                    Memo1.Text := Sql.Text;
                    Open;
               Finally
                    GASPLHS.Hide;
                    GASPLHS.Free;
               end;
          end;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               Exit;
          end;

     end;

     {system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB3100R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     GB3100R.qrlb_Y_M.Caption := fnYYm(sDate);
     GB3100R.qrlb_JobNm.Caption := '('+s_Jobtype+')';

     GBDMS.CDSet_Sysdate.Active := False;
     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB3100R.QuickRep1.Preview
     else
          GB3100R.QuickRep1.Print;

     GB3100R.Close;
end;

procedure TGB3100S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB3100S.cbxListEnter(Sender: TObject);
begin
   prPayList_n(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB3100S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB3100S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3100S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB3100S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3100S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB3100S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB3100S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList_n(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB3100S.rg_Jobtype11Click(Sender: TObject);
begin
  if rg_Jobtype1.ItemIndex = 0 Then
  begin
    {'전체'를 선택하면 목록상자, 지급코드, 지급병원, 조회구분을 초기화 시킴}
    cbxList.ItemIndex := -1;
    dblcbx_Pycd.KeyValue := '';
    dblcbx_Hospi_Cls.KeyValue := '';
  end;

  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3100S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn_n(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3100S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn_n(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3100S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB3100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;

end;

end.
