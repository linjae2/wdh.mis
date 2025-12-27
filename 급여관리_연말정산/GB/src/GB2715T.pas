unit GB2715T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, DBAdvGrid, DBGrids, DB, DBGridEH,
  DBSumLst, ADODB, ComCtrls, Mask, RzEdit, RzSpnEdt, StdCtrls, RzTabs,
  RzPanel, DBCtrls, RzRadGrp, GradRoundBtn, ExtCtrls;

type
  TGB2715S = class(TForm)
    pn_1: TPanel;
    GradRoundBtn1: TGradRoundBtn;
    GradRoundBtn2: TGradRoundBtn;
    GradRoundBtn3: TGradRoundBtn;
    GradRoundBtn4: TGradRoundBtn;
    GradRoundBtn5: TGradRoundBtn;
    GradRoundBtn6: TGradRoundBtn;
    dtp_Pay_Dt: TDateTimePicker;
    rg_JobType: TRzRadioGroup;
    dblcbx_Pycd: TDBLookupComboBox;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzPanel3: TRzPanel;
    ed_Pay_Dt: TEdit;
    StatusBar1: TStatusBar;
    pn_3: TPanel;
    RzPageControl1: TRzPageControl;
    TabSheet3: TRzTabSheet;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    bbt_Result: TGradRoundBtn;
    st_Result: TStaticText;
    st_Result_W: TStaticText;
    st_Result_M: TStaticText;
    Memo2: TMemo;
    TabSheet4: TRzTabSheet;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    bbt_Y_Result: TGradRoundBtn;
    st_Y_Result: TStaticText;
    st_Y_Result_W: TStaticText;
    st_Y_Result_M: TStaticText;
    sped_Year: TRzSpinEdit;
    pn_2: TPanel;
    pn_JobCls: TPanel;
    pn_Bonus: TPanel;
    rg_Kita1: TRzRadioGroup;
    rg_Kita2: TRzRadioGroup;
    RzPanel4: TRzPanel;
    RzPanel5: TRzPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label10: TLabel;
    Label12: TLabel;
    Animate1: TAnimate;
    CDSetY_Result: TADOQuery;
    CDSetY_ResultPY_DT: TStringField;
    CDSetY_ResultJOBTYPE1_CD: TStringField;
    CDSetY_ResultEND_CLS: TStringField;
    CDSetY_ResultMAN: TIntegerField;
    CDSetY_ResultWOMAN: TIntegerField;
    CDSetY_ResultACOUNT: TIntegerField;
    CDSetY_ResultJOBNAME: TStringField;
    CDSet_Result: TADOQuery;
    CDSet_ResultJOBTYPE_CD: TStringField;
    CDSet_ResultEND_CLS: TStringField;
    CDSet_ResultMAN: TIntegerField;
    CDSet_ResultWOMAN: TIntegerField;
    CDSet_ResultACOUNT: TIntegerField;
    CDSet_ResultJOBNAME: TStringField;
    DS_Result: TDataSource;
    DS_Y_Result: TDataSource;
    DBSL_Y_Result: TDBSumList;
    DBSL_Result: TDBSumList;
    DBGridEH1: TDBGridEH;
    DBGEH_Mon: TDBGridEH;
    CDSet_id: TADOQuery;
    CDSet_idID: TStringField;
    CDSet_idNM: TStringField;
    CDSet_idLu_JikJong: TStringField;
    CDSet_idLu_JikGub: TStringField;
    CDSet_idNEW_PYSTEP: TStringField;
    CDSet_idIN_HOSPI_DT: TStringField;
    CDSet_idLu_CostUntCd: TStringField;
    CDSet_idLu_Lg_Jobtype: TStringField;
    CDSet_idJOBTYPE_CD: TStringField;
    CDSet_idJOBTYPE1_CD: TStringField;
    CDSet_idPOSRK_CD: TStringField;
    CDSet_idCOST_UNT_CD: TStringField;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2Lu_JikJong: TStringField;
    CDSet2Lu_JikGub: TStringField;
    CDSet2NEW_PYSTEP: TStringField;
    CDSet2IN_HOSPI_DT: TStringField;
    CDSet2Lu_CostUntCd: TStringField;
    CDSet2Lu_Lg_Jobtype: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2JOBTYPE1_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    DS2: TDataSource;
    DS_Id: TDataSource;
    CDSet_Minus: TADOQuery;
    CDSet_MinusID: TStringField;
    CDSet_MinusNM: TStringField;
    CDSet_MinusLu_JikJong: TStringField;
    CDSet_MinusLu_JikGub: TStringField;
    CDSet_MinusNEW_PYSTEP: TStringField;
    CDSet_MinusLu_CostUntCd: TStringField;
    CDSet_MinusPY_T_SUM: TFloatField;
    CDSet_MinusD_MONY_SUM: TFloatField;
    CDSet_MinusCREDIT_FS: TFloatField;
    CDSet_MinusNETINCOM: TFloatField;
    CDSet_MinusJOBTYPE_CD: TStringField;
    CDSet_MinusCOST_UNT_CD: TStringField;
    CDSet_MinusPOSRK_CD: TStringField;
    DS_Minus: TDataSource;
    PageControl1: TRzPageControl;
    RzTabSheet1: TRzTabSheet;
    pn_PersonAct: TPanel;
    bbt_Id_Insert: TGradRoundBtn;
    bbt_Id_Delete: TGradRoundBtn;
    bbt_Clear: TGradRoundBtn;
    ed_Id: TEdit;
    RzPanel6: TRzPanel;
    DBGrid1: TDBGrid;
    DBAdvGrid1: TDBAdvGrid;
    RzTabSheet2: TRzTabSheet;
    pn_MinusView: TPanel;
    bbt_Result_Minus: TGradRoundBtn;
    DBGridEH2: TDBGridEH;
    DBAdvGrid2: TDBAdvGrid;
    ListBox1: TListBox;
    Memo1: TMemo;
    CDSet_End: TADOQuery;
    CDSet_EndEND_COUNT: TIntegerField;
    DS_End: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_Pay_DtEnter(Sender: TObject);
    procedure dtp_Pay_DtChange(Sender: TObject);
    procedure dtp_Pay_DtExit(Sender: TObject);
    procedure rg_JobTypeClick(Sender: TObject);
    procedure bbt_ResultClick(Sender: TObject);
    procedure bbt_Y_ResultClick(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure bbt_Result_MinusClick(Sender: TObject);
    procedure GradRoundBtn3Click(Sender: TObject);
    procedure GradRoundBtn6Click(Sender: TObject);
    procedure GradRoundBtn2Click(Sender: TObject);
    procedure GradRoundBtn5Click(Sender: TObject);
    procedure GradRoundBtn4Click(Sender: TObject);
    procedure GradRoundBtn1Click(Sender: TObject);
  private
    { Private declarations }
     ROW_CNT: string;
     ITEM_LIST: Variant;
     oerrorid: Variant;
     gJobtype: string; {급여지급처리 직종을 위한 변수}
     s_Bns_Kind: string; {교수직 상여구분을 위한 변수}

  public
    { Public declarations }
  end;

var
  GB2715S: TGB2715S;

implementation

uses mUtils, GBDMT, GB2310T, GASPLHT, gbs_p_01, gbs_p_02, gbs_px_01, gbe_p_01, gba_p_05,comfunc,
     GB2100T, gbs_p_05, gbs_p_ja_01, gbs_px_ja_01, gbs_p_ja_06;

{$R *.dfm}

procedure TGB2715S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2715S := nil;
   Action  := caFree;
end;

procedure TGB2715S.FormShow(Sender: TObject);
begin
   {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Pay_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   GBDMS.CDSet_Sysdate.Active := False;

   {지급코드는 '일반급여'가 기본적으로 나타나게}
   dblcbx_Pycd.KeyValue := '1';

   gJobtype := ''; {급여지급처리 직종을 초기화 시킴}
   if GBDMS.Lockup_Query.Active = False  then GBDMS.Lockup_Query.Active := True;
   if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.CDSet_Lg_Job.Active = False  then GBDMS.CDSet_Lg_Job.Active := True;
end;

procedure TGB2715S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
//   if GBDMS.Lockup_Query.Active = True  then GBDMS.Lockup_Query.Active := False;
//   if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
//   if GBDMS.CDSet_Lg_Job.Active = True  then GBDMS.CDSet_Lg_Job.Active := False;
end;

procedure TGB2715S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      Memo1.Visible    := not memo1.Visible;
      ListBox1.Visible := not ListBox1.Visible;
   end;
end;

procedure TGB2715S.ed_Pay_DtEnter(Sender: TObject);
begin
   dtp_Pay_Dt.Left := ed_Pay_Dt.Left; {왼쪽 위치에 보여준다}
   dtp_Pay_Dt.Top := ed_Pay_Dt.Top; {높이를 찾아가도록 함}
   dtp_Pay_Dt.BringToFront;
   dtp_Pay_Dt.Visible := True;

   {SetFocus를 시켜주어야지 dtp_Pay_DtExit procedure가 유효해진다.}
   dtp_Pay_Dt.SetFocus;
end;

procedure TGB2715S.dtp_Pay_DtChange(Sender: TObject);
begin
   dtp_Pay_Dt.Visible := False; {datetimepicker를 빠져나오면 visible을 false로}
   ed_Pay_Dt.Text := DateToStr(dtp_Pay_Dt.Date);
end;

procedure TGB2715S.dtp_Pay_DtExit(Sender: TObject);
begin
   dtp_Pay_Dt.Visible := False; {datetimepicker를 빠져나오면 visible을 false로}
   ed_Pay_Dt.Text     := DateToStr(dtp_Pay_Dt.Date);
end;

procedure TGB2715S.rg_JobTypeClick(Sender: TObject);
begin
   if not (rg_JobType.ItemIndex < 2) then
   begin
      rg_Kita1.ItemIndex := 0;
      rg_Kita2.ItemIndex := 0;
   end;

   rg_Kita1.Enabled := (rg_JobType.ItemIndex < 2);
   rg_Kita2.Enabled := (rg_JobType.ItemIndex < 2);

   CDSet2.Active         := False;
   bbt_Id_Delete.Enabled := False;
   bbt_Clear.Enabled     := False;
end;

procedure TGB2715S.bbt_ResultClick(Sender: TObject);
begin
   {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
    if Length(ed_Pay_Dt.Text) = 0 then
    begin
        MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
        ed_Pay_DtEnter(Sender);
        Exit;
    end;

   {직종판단}
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
    with CDSet_Result do
    begin
        try
            GASPLHS := TGASPLHS.create(Application);
            GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
            GASPLHS.Show;
            GASPLHS.Refresh;
            Memo1.Text := '';
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('  SELECT /*대분직종   */ JOBTYPE_CD    JOBTYPE_CD,                                                 ');
            Sql.Add('         /*마감여부   */ END_CLS       END_CLS,                                                    ');
            Sql.Add('         /*남자 인원수*/ SUM(MAN)      MAN,                                                        ');
            Sql.Add('         /*여자 인원수*/ SUM(WOMAN)    WOMAN,                                                      ');
            Sql.Add('         /*인원수     */ SUM(ACOUNT)   ACOUNT                                                      ');
            Sql.Add('   FROM (                                                                                          ');
            Sql.Add('          SELECT /*대분직종   */ JOBTYPE_CD                   JOBTYPE_CD,                          ');
            Sql.Add('                 /*마감여부   */ END_CLS                      END_CLS,                             ');
            Sql.Add('                 /*남자 인원수*/ SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END ) MAN,  ');
            Sql.Add('                 /*여자 인원수*/ 0                            WOMAN,                               ');
            Sql.Add('                 /*인원수     */ COUNT(*)                     ACOUNT                               ');
            Sql.Add('           FROM GBMOSALT                                                                           ');
            Sql.Add('          WHERE PY_DT = '       + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''                   ');
            Sql.Add('            AND PY_CD = '       + '''' + Trim(dblcbx_pycd.KeyValue)        + '''                   ');
            Sql.Add('            AND JOBTYPE1_CD = ' + '''' + Trim(gJobType)                    + '''                   ');
            Sql.Add('            AND SUBSTRING(SSN,7,1) = ''1''                                                         ');
            Sql.Add('           GROUP BY JOBTYPE_CD, END_CLS                                                            ');
            Sql.Add('          UNION ALL                                                                                ');
            Sql.Add('          SELECT /*대분직종   */ JOBTYPE_CD                   JOBTYPE_CD,                          ');
            Sql.Add('                 /*마감여부   */ END_CLS                      END_CLS,                             ');
            Sql.Add('                 /*남자 인원수*/ 0                            MAN,                                 ');
            Sql.Add('                 /*여자 인원수*/ SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END ) WOMAN,');
            Sql.Add('                 /*인원수     */ COUNT(*)                     ACOUNT                               ');
            Sql.Add('            FROM GBMOSALT                                                                          ');
            Sql.Add('           WHERE PY_DT = '       + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''                  ');
            Sql.Add('             AND PY_CD = '       + '''' + Trim(dblcbx_pycd.KeyValue)        + '''                  ');
            Sql.Add('             AND JOBTYPE1_CD = ' + '''' + Trim(gJobType)                    + '''                  ');
            Sql.Add('             AND SUBSTRING(SSN,7,1) = ''2''                                                        ');
            Sql.Add('           GROUP BY  JOBTYPE_CD, END_CLS  ) A                                                      ');
            Sql.Add('   GROUP BY  JOBTYPE_CD, END_CLS                                                                   ');

            Sql.EndUpdate;
            Memo1.text := Sql.text;
            Open;
        finally
            GASPLHS.Hide;
            GASPLHS.Free;
        end;
    end;

    if CDSet_Result.RecordCount < 1 then
    begin
        ShowMessage('월별급여내역에 해당 자료가 없습니다');
        Exit;
    end;
end;

procedure TGB2715S.bbt_Y_ResultClick(Sender: TObject);
begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                            |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|      Relational Table: GBSASOCT                                            |
   //#+----------------------------------------------------------------------------+
   with CDSetY_Result do
   begin
      try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         memo1.Text := '';
         Sql.Clear;
         Sql.Add(' SELECT /*급여지급일  */    PY_DT                                PY_DT,                       ');
         Sql.Add('        /*대분직종    */    JOBTYPE1_CD                          JOBTYPE1_CD,                 ');
         Sql.Add('        /*마감여부     */   END_CLS                              END_CLS,                     ');
         Sql.Add('        /*남자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )   MAN,');
         Sql.Add('        /*여자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 0 ELSE 1 END ) WOMAN,');
         Sql.Add('        /*인원수     */     COUNT(*)                             ACOUNT                       ');
         Sql.Add('  FROM GBSASOCT                                                                               ');
         Sql.Add('  WHERE PY_DT LIKE ISNULL(' + '''' + Trim(IntToStr(sped_Year.IntValue)) + '%'',PY_DT)         ');
         Sql.Add('    AND PY_CD = ISNULL(   ' + '''' + Trim(dblcbx_Pycd.KeyValue)         + ''', PY_CD )        ');
         Sql.Add('   AND JOBTYPE1_CD =      ' + '''' + Trim(gJobType)                     + '''                 ');
         Sql.Add('  GROUP BY PY_DT, JOBTYPE1_CD, END_CLS                                                        ');
         Memo1.Text := Sql.Text;
         Open;
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
      end;
   end;

   if CDSetY_Result.RecordCount < 1 then
   begin
      ShowMessage('월별급여내역에 해당 자료가 없습니다');
      Exit;
   end;
end;

procedure TGB2715S.bbt_Id_InsertClick(Sender: TObject);
var
  i, j: Integer;
begin
   if Length(ed_Id.Text) < 7 then
   begin
      MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtInformation, [mbOk], 0);
      Exit;
   end;

   {직종판단}
   gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);

   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 급여기본정보테이블을 조회한다.- GB2100T에서 필요    |
   //#|      Relational Table: GBSALBCT                                            |
   //#+----------------------------------------------------------------------------+
   with CDSet_Id do
   begin
      try
         Screen.Cursor := crSqlWait;
         memo1.Text := '';
         Sql.Clear;
         Sql.Add('  SELECT    /*개인번호        */       ID,             ');
         Sql.Add('            /*직종코드        */       JOBTYPE_CD,     ');
         Sql.Add('            /*성명            */       NM,             ');
         Sql.Add('            /*주민등록번호    */       SSN,            ');
         Sql.Add('            /*직종구분        */       JOBTYPE1_CD,    ');
         Sql.Add('            /*직급코드        */       POSRK_CD,       ');
         Sql.Add('            /*최신호봉        */       NEW_PYSTEP,     ');
         Sql.Add('            /*책임회계단위코드*/       COST_UNT_CD,    ');
         Sql.Add('            /*입사일자        */       IN_HOSPI_DT     ');
         Sql.Add('  FROM GBSALBCT                                        ');
         Sql.Add('  WHERE ID = ' + '''' + Trim(Ed_id.Text) + '''   ');
         Sql.Add('    AND JOBTYPE1_CD =' + '''' + Trim(gJobType) + '''  ');
         memo1.Text := Sql.Text;
         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   if CDSet_Id.RecordCount < 1 then
   begin
      ShowMessage('소급기본정보에 해당 직원이 없거나'
           + #13 + '선택하신 직종에 없는 개인번호입니다');
      Exit;
   end
   else
   begin
        if CDSet2.Active then {만약 CDSet2가 열려있다면-즉,CDSet2에 data가 있다면}
        begin
             //ID Check; {Duplication check}
             if CDSet2.Locate('ID', VarArrayOf([CDSet_Id.FieldByName('ID').Value])[0], []) then
             begin
                  ShowMessage('같은 값이 존재합니다.');
                  Abort;
             end;

             for j := 0 to CDSet_Id.RecordCount - 1 do
             begin
                  CDSet2.Append;
                  for i := 0 to CDSet_Id.FieldCount - 1 do
                  begin
                       CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
                  end;
                  CDSet2.Post;

                  if CDSet_Id.RecordCount > 1 then
                  begin
                       if not CDSet_Id.EOF then
                            CDSet_Id.Next;
                  end;
             end;
        end
        else {CDSet2에 처음 data가 들어갈때}
        begin
             CDSet2.Clone(CDSet_Id, ltUnspecified);
             CDSet2.Active := True;
        end;
   end;
   bbt_Id_Delete.Enabled := True;
   bbt_Clear.Enabled := True;

   ed_Id.SetFocus;
   ed_Id.SelectAll;
end;

procedure TGB2715S.bbt_Id_DeleteClick(Sender: TObject);
begin
   if not CDSet2.Active then exit;

   if CDSet2.RecordCount > 1 then {만약에 CDSet에 있는 data가 1건보다 크다면}
   begin
      CDSet2.Delete;
   end
   else if CDSet2.RecordCount = 1 then {만약에 CDSet에 data가 1건 있다면}
   begin
      CDSet2.delete;
      CDSet2.Active := False;
      bbt_Id_Delete.Enabled := False;
      bbt_Clear.Enabled := False;
   end;
end;

procedure TGB2715S.bbt_ClearClick(Sender: TObject);
begin
    CDSet2.Active := False;
    bbt_Id_Delete.Enabled := False;
    bbt_Clear.Enabled := False;
   //  ed_Id.Clear; {개인번호도 보여지길 원치 않으면 clear함.}
    ed_Id.SetFocus;
    ed_Id.SelectAll;

end;

procedure TGB2715S.bbt_Result_MinusClick(Sender: TObject);
begin
   {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
    if Length(ed_Pay_Dt.Text) = 0 then
    begin
        MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
        ed_Pay_DtEnter(Sender);
        Exit;
    end;

   {직종판단}
    gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        : gba_sel_GBMOSALT2100_MINUS                          |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
    with CDSet_Minus do
    begin
        try
            Screen.Cursor := crSQLWait;
            Memo1.text := '';
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('     SELECT  /*직종  */        JOBTYPE_CD,  ');
            Sql.Add('             /*개인번호*/      ID,          ');
            Sql.Add('             /*성명  */        NM,          ');
            Sql.Add('             /*책임회계단위*/  COST_UNT_CD, ');
            Sql.Add('             /*직급  */        POSRK_CD,    ');
            Sql.Add('             /*최신호봉*/      NEW_PYSTEP,  ');
            Sql.Add('             /*급여총액*/      PY_T_SUM,    ');
            Sql.Add('             /*채권가압류*/    CREDIT_FS,   ');
            Sql.Add('             /*공제액계*/      D_MONY_SUM,  ');
            Sql.Add('             /*실수령액*/      NETINCOM     ');
            Sql.Add('       FROM GBSASOCT                        ');
            Sql.Add('      WHERE PY_DT =  ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + '''  ');
            Sql.Add('        AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
            Sql.Add('        AND HOSPI_CLS = ISNULL(''1'', HOSPI_CLS ) ');
            Sql.Add('        AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''    ');
            Sql.Add('        AND NETINCOM < 0                    ');
            Sql.EndUpdate;
            memo1.Text := Sql.Text;
            Open;
        finally
            Screen.Cursor := crArrow;
        end;
    end;

    if CDSet_Minus.RecordCount < 1 then
    begin
        ShowMessage('월별급여내역에 해당 자료가 없습니다');
        Exit;
    end;
end;

procedure TGB2715S.GradRoundBtn3Click(Sender: TObject);
var
  rc: double;
  oerrmsg, aMsg: string;
  ipay_dt, ipay_cd, ispc_rate,
       ibns_kind, ikita1, ikita2, iid_wk: string;
  Cnt, i, j: Integer;
  msg_str1: string;
  msg_str2: string;
  msg_str3: string;
  {교수직용 변수}
  msg_str4: string;
  ijobtype1_cd, iid_calc, ijiyul: string;
  iid_text : Integer;
begin
   {급여지급일자에 값이 입력되지 않았으면 급여가 계산되지 않도록}
   if Length(ed_Pay_Dt.Text) = 0 then
   begin
      MessageDlg('소급지급일자를 입력하십시요', mtWarning, [mbOK], 0);
      ed_Pay_DtEnter(Sender);
      Exit;
   end;
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                             |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|                        급여 마감처리 확인 작업                             |
   //#|      Relational Table: GBSASOCT                                            |
   //#+----------------------------------------------------------------------------+
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '소급 내역 계산 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      with CDSet_End do
      begin
         try
            Memo1.Text := '';
            Sql.Clear;
            Sql.Add(' SELECT  COUNT(*)   END_COUNT                                      ');
            Sql.Add('   FROM GBSASOCT                                                   ');
            Sql.Add('  WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + ''' ');
            Sql.Add('    AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue)        + ''' ');
            Sql.Add('    AND ISNULL(END_CLS,''N'') = ''Y''                              ');
            Memo1.Text := Sql.Text;
            Open;
         finally
         end;
      end;

      if CDSet_EndEnd_count.Value > 0 then
      begin
         MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
         Exit;
      end;

      Cnt := 0;
      ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

      if not CDSet2.IsEmpty then
      begin
         CDSet2.First;
         ITEM_LIST := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

         while not CDSet2.EOF do
         begin
            ITEM_LIST[Cnt] := CDSet2ID.Value;
            Inc(Cnt);
            CDSet2.Next;
         end;
      end;

      ROW_CNT := IntToStr(Cnt);

      if rg_Jobtype.ItemIndex < 0 then
      begin
         MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
         Exit;
      end;

      {직종판단함수 Call}
      gJobtype     := JobType1_3_NCheck(rg_JobType.ItemIndex);
      ijobtype1_cd := gJobtype;

      ipay_dt      := DateToStr2(dtp_Pay_Dt.Date);
      ipay_cd      := dblcbx_Pycd.KeyValue;
      ispc_rate    := '';//ed_Spc_Rate.Text;
      ibns_kind    := '';//IntToStr(rg_Act_Bonus.ItemIndex + 1);
      ikita1       := IntToStr(rg_Kita1.ItemIndex + 1);
      ikita2       := IntToStr(rg_Kita2.ItemIndex + 1);
      iid_wk       := s_UserId; //작업자


      //msg_str1 := fnRadioValue(rg_Act_Bonus); {상여처리 구분 명칭}
      //msg_str2 := fnRadioValue(rg_Kita1); {기타처리1 구분 명칭}
      //msg_str3 := fnRadioValue(rg_Kita2); {기타처리2 구분 명칭}
      //msg_str4 := fnRadioValue(rg_Acc_Bonus); {교수직 상여처리 구분 명칭}


      if (CDSet2.Active) and (gJobtype <> '3') then
      begin
         if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                       dblcbx_Pycd.Text + '조건으로 ' + #13 +
                       '상여처리   → ' + msg_str1 + #13 +
                       '기타처리1  → ' + msg_str2 + #13 +
                       '기타처리2  → ' + msg_str3 + #13 +
                       ROW_CNT + '명의 개인별 소급내역을 계산하시겠습니까?',
                       mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;
      end
      else
      begin
         if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                       dblcbx_Pycd.Text + '조건으로 ' + #13 +
                       '상여처리   → ' + msg_str1 + #13 +
                       '기타처리1  → ' + msg_str2 + #13 +
                       '기타처리2  → ' + msg_str3 + #13 +
                       '전체 소급내역를 계산하시겠습니까?',
                       mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;
      end;
      if (gJobtype = '1') then {일반직을 선택한 경우}
      begin
         rc := gbs_calc01_proc_ja(oerrmsg,
                                  ipay_dt,
                                  ipay_cd,
                                  gJobtype,
                                  ROW_CNT, // 처리할 개인번호 갯수
                                  ITEM_LIST, // 처리할 개인번호 배열
                                  ispc_rate,
                                  ikita1,
                                  ikita2,
                                  iid_wk,
                                  0,
                                  ListBox1);
         if rc <> 0 then
            aMsg := oerrmsg
         else
            aMsg := '일반직 소급 내역의 계산이 완료되었습니다.';
      end

      else if (gJobtype = '6') then {특수치료직을 선택한 경우}
      begin

         rc := gbs_calc06_proc_ja(oerrmsg, //var oerrmsg: String;
                                  ipay_dt,
                                  ipay_cd,
                                  gJobtype,
                                  ROW_CNT, // 처리할 개인번호 갯수
                                  ITEM_LIST, // 처리할 개인번호 배열
                                  ispc_rate,
                                  ikita1,
                                  ikita2,
                                  iid_wk    );

         if rc <> 0 then
            aMsg := oerrmsg
         else
            aMsg := '특수치료직 소급 내역의 계산이 완료되었습니다.';
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;

      if Trim(aMsg) <> '' then
         Showmessage(aMsg);
   end;
   { 작업 후 월별급여인원을 확인하기 위해 }
   bbt_ResultClick(Sender);
end;

procedure TGB2715S.GradRoundBtn6Click(Sender: TObject);
var
  rc: longint;
  oerrmsg, aMsg: string;
  ipay_dt, ipay_cd, iid_wk, ikita2: string;
  Cnt: Integer;
  i_option: string;
begin
   {급여지급일자에 값이 입력되지 않았으면 세금이 계산되지 않도록}
   if Length(ed_Pay_Dt.Text) = 0 then
   begin
      MessageDlg('소급지급일자를 입력하십시요', mtWarning, [mbOK], 0);
      ed_Pay_DtEnter(Sender);
      Exit;
   end;
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                             |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|                        급여 마감처리 확인 작업                             |
   //#|      Relational Table: GBSASOCT                                            |
   //#+----------------------------------------------------------------------------+
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '세금 계산 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      with CDSet_End do
      begin
         try
            Memo1.Text := '';
            Sql.Clear;
            Sql.Add(' SELECT COUNT(*)   END_COUNT                                       ');
            Sql.Add('   FROM GBSASOCT                                                   ');
            Sql.Add('  WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + ''' ');
            Sql.Add('    AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue)        + ''' ');
            Sql.Add('    AND ISNULL(END_CLS,''N'') = ''Y''                              ');
            Open;
            memo1.Text := Sql.Text;
         finally
         end;
      end;
      if CDSet_EndEnd_count.Value > 0 then
      begin
           MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
           Exit;
      end;

      if rg_Jobtype.ItemIndex < 0 then
      begin
           MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
           Exit;
      end;

      {처리대상 직종 판단-mUtils.pas}
      gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);

      Cnt := 0;

      ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

      if (not CDSet2.IsEmpty) and
         (PageControl1.ActivePage = RzTabSheet1) then {개인별 처리 page면}
      begin
         if not CDSet2.IsEmpty then
         begin
            CDSet2.First;
            ITEM_LIST := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

            while not CDSet2.EOF do
            begin
               ITEM_LIST[Cnt] := CDSet2ID.Value;
               Inc(Cnt);
               CDSet2.Next;
            end;
         end;
      end
      else if (not CDSet_Minus.IsEmpty) and
           (PageControl1.ActivePage = RzTabSheet2) then {마이너스 확인page면}
      begin
         CDSet_Minus.First;
         if not CDSet_Minus.IsEmpty then
         begin
            CDSet2.First;
            ITEM_LIST := VarArrayCreate([0, CDSet_Minus.RecordCount - 1], VarOleStr);

            while not CDSet_Minus.EOF do
            begin
               ITEM_LIST[Cnt] := CDSet_MinusID.Value;
               Inc(Cnt);
               CDSet_Minus.Next;
            end;
         end;
      end;

      ROW_CNT := IntToStr(Cnt);


      ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
      ipay_cd := dblcbx_Pycd.KeyValue;
      iid_wk := s_UserId; //작업자 개인번호 등록 요!!!!!

//      if cbx_Jan.Checked then
//         i_option := '1';

      //ShowMessage( 'i_option = '+i_option );

      if (CDSet2.Active) and
         (PageControl1.ActivePage = RzTabSheet1) then {개인별처리가 Active}
      begin
         if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                       dblcbx_Pycd.Text + '조건으로 ' + #13
                       + ROW_CNT + '명의 개인별 세금을 계산하시겠습니까?',
                       mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;
      end
      else if (CDSet_Minus.Active) and
         (PageControl1.ActivePage = RzTabSheet2) then {마이너스확인 Active}
      begin
         if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                       dblcbx_Pycd.Text + '조건으로 ' + #13
                       + ROW_CNT + '명의 마이너스금액자 세금을 계산하시겠습니까?',
                       mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;
      end
      else
      begin
         if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                       dblcbx_Pycd.Text + '조건으로 ' + #13 +
                       '전체 세금을 계산하시겠습니까?',
                       mtConfirmation, [mbYes, mbNo], 0) = mrNo then Exit;
      end;

      // call rpc
      {작업 중 패널을 보여주고 animate 실행하는 프로시져 실행 - mUtils.pas 참조}
      rc := gbsx_calc01_proc_ja(oerrmsg, //var oerrmsg: String;
                             ipay_dt,
                             ipay_cd,
                             gJobtype,
                             i_option, // 잔액계산 여부
                             ROW_CNT, // 처리할 개인번호 갯수
                             ITEM_LIST, // 처리할 개인번호 배열
                             iid_wk,
                             ikita2,
                             '',//Edit1.Text,
                             ListBox1);
      if rc <> 0 then
         aMsg := oerrmsg
      else
         aMsg := '세금계산이 완료되었습니다.';
   finally
      GASPLHS.Hide;
      GASPLHS.Free;

      if Trim(aMsg) <> '' then
         ShowMessage(aMsg);
   end;
   { 작업 후 월별급여인원을 확인하기 위해 }
   bbt_ResultClick(Sender);

end;

procedure TGB2715S.GradRoundBtn2Click(Sender: TObject);
var
  rc: longint;
  oerrmsg, aMsg: string;
  ipay_dt, ipay_cd, iid_wk: string;
begin
   {급여지급일자에 값이 입력되지 않았으면 급여가 계산되지 않도록}
   if Length(ed_Pay_Dt.Text) = 0 then
   begin
      MessageDlg('급여지급일자를 입력하십시요', mtWarning, [mbOK], 0);
      ed_Pay_DtEnter(Sender);
      Exit;
   end;

   try
      ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
      ipay_cd := dblcbx_Pycd.KeyValue;
      iid_wk  := s_UserId; //작업자 개인번호 등록 요!!!!!

      if MessageDlg('급여일자 ' + ed_Pay_Dt.Text + ' 의 ' + #13 +
                    '급여마감작업을 실시하시겠습니까?',
                     mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;

      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      // call rpc
      rc := gbe_p_2100_proc(oerrmsg, //var oerrmsg: String;
                            ipay_dt,
                            ipay_cd,
                            iid_wk);

      // 서버를 점검한다.
      if rc <> 0 then {g_error를 return받는다.}
         aMsg := '마감작업시 에러발생 전산실로 문의!.'
      else
         aMsg := oerrmsg;
      { 작업 후 월별급여인원을 확인하기 위해 }
   finally
      GASPLHS.Hide;
      GASPLHS.Free;

      if Trim(aMsg) <> '' then
         ShowMessage(aMsg);

   end;
   bbt_ResultClick(Sender);

end;

procedure TGB2715S.GradRoundBtn5Click(Sender: TObject);
var
  s_Id: string;
  rc: longint;
  oerrmsg, aMsg: string;
  ipay_dt, ipay_cd, iid_calc: string;
begin
   {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
   if Length(ed_Pay_Dt.Text) = 0 then
   begin
      MessageDlg('삭제하고자 하는 소급지급일자를 입력하십시요', mtWarning, [mbOK], 0);
      ed_Pay_DtEnter(Sender);
      Exit;
   end;

   {직종판단}
   gJobtype := JobType1_3_NCheck(rg_JobType.ItemIndex);

   if rg_Jobtype.ItemIndex < 0 then
   begin
      MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
      Exit;
   end;

   s_Id := ''; {s_Id의 초기화}
   if length(ed_Id.Text) > 0 then {개인번호가 입력되어 있으면}
      s_Id := '개인번호 ' + ed_Id.Text;

   if MessageDlg(ed_Pay_Dt.Text + ' ' + dblcbx_Pycd.Text + ' ' +
                 rg_JobType.Items[rg_JobType.ItemIndex] + ' '
                 + s_Id + '의' + #13 + '월별소급 DATA를 정말로 삭제하시겠습니까?',
                 mtWarning, [mbYes, mbNo], 0) = mrNo then
      Exit
   else
   begin
      try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '소급 내역 삭제 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;

         ipay_dt  := DateToStr2(dtp_Pay_Dt.Date);
         ipay_cd  := dblcbx_Pycd.KeyValue;
         iid_calc := ed_Id.Text;

         rc := gb_p_2110_proc(oerrmsg, //var oerrmsg: String;
                              ipay_dt,
                              ipay_cd,
                              gJobtype,
                              iid_calc);

         if rc <> 0 then
            aMsg := oerrmsg
         else
            aMsg := '월별소급내역의 해당 자료가 삭제 되었습니다';

      finally
         GASPLHS.Hide;
         GASPLHS.Free;

         if Trim(aMsg) <> '' then
            ShowMessage(aMsg);
      end;
   end;
   { 작업 후 월별급여인원을 확인하기 위해 }
   bbt_ResultClick(Sender);
end;

procedure TGB2715S.GradRoundBtn4Click(Sender: TObject);
begin
   if GB2310S = nil then
   begin
      GB2310S := TGB2310S.Create(Application);
      GB2310S.dtp_Pydt.Date := dtp_Pay_Dt.Date;
      GB2310S.dblcbx_Pycd.KeyValue := dblcbx_Pycd.KeyValue;
      GB2310S.rg_JobType.ItemIndex := rg_Jobtype.ItemIndex;
      GB2310S.ed_Id.Text := ed_Id.Text;
      (*    if Length(GB2310S.ed_Id.Text) > 0 then
            gb2310s.bbt_QueryClick(Sender);*)
      GB2310S.Show;
   end
   else
   begin
      GB2310S.WindowState := wsNormal;
      GB2310S.Show;
   end;
end;

procedure TGB2715S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

end.
