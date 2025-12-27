unit GB2560T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Spin,
  DBCtrls, Db, DBClient, ADODB, Excels;

type
  TGB2560S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Print: TBitBtn;
    Panel1: TPanel;
    bbt_Preview: TBitBtn;
    bbt_Cancel: TBitBtn;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Label4: TLabel;
    rg_Print_File: TRadioGroup;
    rg_Print_Sel: TRadioGroup;
    gbx_3401B: TGroupBox;
    Label2: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_Cost_unt_cd: TCheckBox;
    cbx_New_Pystep: TCheckBox;
    pn_Seq4: TPanel;
    rg_Jobtype1: TRadioGroup;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Cost_unt_cdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure mskYMEnter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB2560S: TGB2560S;

implementation

uses GB2561B, GB2562B, GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB2560S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB2560S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2560S := nil;
  Action := caFree;
end;

procedure TGB2560S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2560S.Close;
end;

procedure TGB2560S.bbt_PrintClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
     {조회 일자 받아오기}
     sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;


     {직종판단함수 Call - mUtils}
     gJobtype := JobType1Check(rg_JobType1.ItemIndex);

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          if rg_Print_Sel.ItemIndex = 0 then
          begin          {노동조합비 공제명세서를 선택한 경우}
               GB2561R := TGB2561R.Create(Application);
               GB2561R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB2561R do
               begin
                    //#+----------------------------------------------------------------------------+
                    //#|      RPC Name        : gba_sel_GBMOSALT2561                                |
                    //#|      Description     : 월별급여테이블을 조회한다.(2561B 에서 필요함)       |
                    //#|      Relational Table: GBMOSALT                                            |
                    //#|      Author          : 모름/수정자 김대현                                  |
                    //#+----------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;

                         Sql.Add('    SELECT     B.ID                    ID,             ');
                         Sql.Add('               B.JOBTYPE_CD            JOBTYPE_CD,     ');
                         Sql.Add('               B.NM                    NM,             ');
                         Sql.Add('               B.SSN                   SSN,            ');
                         Sql.Add('               B.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                         Sql.Add('               B.POSRK_CD              POSRK_CD,       ');
                         Sql.Add('               B.NEW_PYSTEP            NEW_PYSTEP,     ');
                         Sql.Add('               B.COST_UNT_CD           COST_UNT_CD,    ');
                         Sql.Add('               B.IN_HOSPI_DT           IN_HOSPI_DT,    ');
                         Sql.Add('               B.PY_BOOK_1             PY_BOOK_1,      ');
                         Sql.Add('               B.PY_BNK_CD1            PY_BNK_CD1,     ');
                         Sql.Add('               A.PYMT_BON              PYMT_BON,       ');
                         Sql.Add('               A.UNFEE_DED             UNFEE_DED,      ');
                         Sql.Add('               C.SERIALNO              SERIALNO        ');
                         Sql.Add('    FROM  (  /*개인별 본봉, 노조비 합계 구하기*/       ');
                         Sql.Add('            SELECT  ID                      ID,        ');
                         Sql.Add('                    SUM(PYMT_BON)           PYMT_BON,  ');
                         Sql.Add('                    SUM(UNFEE_DED)          UNFEE_DED  ');
                         Sql.Add('            FROM GBMOSALT                              ');
                         Sql.Add('            WHERE PY_DT       LIKE ' + '''' + Trim(sDate) + '%''  ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('              AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)   ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('              AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)  ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('              AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD) ');
                         Sql.Add('           GROUP BY ID                                      ');
                         Sql.Add('            HAVING SUM(UNFEE_DED) > 0   ) A,                ');
                         Sql.Add('            ( /*조회일자중 최신의 개인 정보 가져오기*/       ');
                         Sql.Add('              SELECT    A.ID                    ID,          ');
                         Sql.Add('                        MIN(A.JOBTYPE_CD)       JOBTYPE_CD,  ');
                         Sql.Add('                        MIN(A.NM)               NM,          ');
                         Sql.Add('                        MIN(A.SSN)              SSN,         ');
                         Sql.Add('                        MIN(A.JOBTYPE1_CD)      JOBTYPE1_CD, ');
                         Sql.Add('                        MIN(A.POSRK_CD)         POSRK_CD,    ');
                         Sql.Add('                        MIN(A.NEW_PYSTEP)       NEW_PYSTEP,  ');
                         Sql.Add('                        MIN(A.PY_BOOK_1)        PY_BOOK_1,  ');
                         Sql.Add('                        MIN(A.PY_BNK_CD1)       PY_BNK_CD1,  ');
                         Sql.Add('                        MIN(A.COST_UNT_CD)      COST_UNT_CD, ');
                         Sql.Add('                        MIN(A.IN_HOSPI_DT)      IN_HOSPI_DT  ');
                         Sql.Add('               FROM GBMOSALT A,                              ');
                         Sql.Add('                 ( /*조회일자중 최신의 급여 일자 가져오기*/  ');
                         Sql.Add('                    SELECT  ID,  MAX(PY_DT)      PY_DT       ');
                         Sql.Add('                    FROM GBMOSALT                            ');
                         Sql.Add('                    WHERE PY_DT       LIKE  ' + '''' + Trim(sDate) + '%''    ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('                      AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)   ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('                      AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS) ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('                      AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)   ');
                         Sql.Add('                    GROUP BY ID) B                                     ');
                         Sql.Add('               WHERE A.PY_DT LIKE ' + '''' + Trim(sDate) + '%''  ');
                         Sql.Add('                 AND A.ID    = B.ID               ');
                         Sql.Add('                 AND A.PY_DT = B.PY_DT            ');
                         Sql.Add('               GROUP BY A.ID) B, CCDEPART C       ');
                         Sql.Add('     WHERE A.ID = B.ID                            ');
                         Sql.Add('       AND C.DEPT_CD =* B.COST_UNT_CD             ');
                         memo1.Text := '';
                         memo1.Text := Sql.Text;
                         Open;
                    end;
                    {출력순서를 지정함}
                    //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
                    //                          +pn_Seq3.Hint+pn_Seq4.Hint;
                    if CDSet1.RecordCount <= 0 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Screen.Cursor := crArrow;
                         Exit;
                    end;

               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB2561R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GB2561R.qrlb_Y_M.Caption := fnYYm(sDate);
               GBDMS.CDSet_Sysdate.Active := False;

               {출력순서를 레포트에 보여주는 부분}
               GB2561R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                              +pn_Seq2.Caption+'  '
                                              +pn_Seq3.Caption+'  '
                                              +pn_Seq4.Caption;


               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB2561R.QuickRep1.Preview
               else
                    GB2561R.QuickRep1.Print;

               GB2561R.Close;
          end
          else           {노조 가입현황 통계를 선택한 경우}
          begin
               GB2562R := TGB2562R.Create(Application);
               GB2562R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB2562R do
               begin
                    //#+----------------------------------------------------------------------------+
                    //#|      RPC Name        : gba_sel_GBMOSALT2562                                |
                    //#|      Description     : 월별급여테이블을 조회/노조비공제현황                |
                    //#|                        (2562B 에서 필요함)                                 |
                    //#|      Relational Table: GBMOSALT                                            |
                    //#|      Author          : 김대현                                              |
                    //#+----------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add('    SELECT    /* 직종코드 */          A.JOBTYPE_CD            JOBTYPE_CD,    ');
                         Sql.Add('              /* 총인원 */            A.TOT_PL                Tot_pl,        ');
                         Sql.Add('              /* 가입대상외수 */      A.REGEXCEP              RegExcep,      ');
                         Sql.Add('              /* 가입대상수 */        A.REGLIST               RegList,       ');
                         Sql.Add('              /* 미가입자수 */        A.NOREG                 NoReg,         ');
                         Sql.Add('              /* 현가입자수 */        A.REG                   Reg,           ');
                         Sql.Add('              /* 여자 가입자수 */     A.REG2                  Reg2,          ');
                         Sql.Add('              /* 노동조합비공제액*/   B.UNFEE_TOT             UNFEE_TOT      ');
                         Sql.Add('    FROM  ( /*직종별 가입 현황*/                                             ');
                         Sql.Add('            SELECT  JOBTYPE_CD,                                              ');
                         Sql.Add('                    COUNT(ID)                                               TOT_PL,  ');
                         Sql.Add('                    SUM(CASE GB WHEN ''N'' THEN 1 ELSE 0 END)               REGEXCEP,');
                         Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN 1 ELSE 0 END)               REGLIST, ');
                         Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN (CASE UNFEE_DEDCD WHEN NULL THEN 1 ELSE 0 END) ELSE 0 END)    NOREG, ');
                         Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN (CASE UNFEE_DEDCD WHEN NULL THEN 0 ELSE 1 END) ELSE 0 END)    REG,   ');
                         Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN (CASE UNFEE_DEDCD WHEN NULL THEN 0 ELSE                              ');
                         Sql.Add('                                      (CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END)END) ELSE 0 END)  REG2      ');
                         Sql.Add('            FROM   ( SELECT  DISTINCT JOBTYPE_CD, ID, SSN, UNFEE_DEDCD,               ');
                         Sql.Add('                            CASE SIGN(CONVERT(INTEGER,POSRK_CD)-34) WHEN -1 THEN ''N'' ELSE ''Y'' END GB    ');
                         Sql.Add('                     FROM GBMOSALT                                                    ');
                         Sql.Add('                     WHERE PY_DT       LIKE  ' + '''' + Trim(sDate) + '%''       ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('                       AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)   ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('                       AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)  ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('                       AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)) A');
                         Sql.Add('            GROUP BY JOBTYPE_CD) A,                                                           ');
                         Sql.Add('            ( /*직종별 노조비 합계*/                                                          ');
                         Sql.Add('              SELECT  JOBTYPE_CD,  SUM(UNFEE_DED)    UNFEE_TOT                                ');
                         Sql.Add('                FROM GBMOSALT                                                                 ');
                         Sql.Add('               WHERE PY_DT       LIKE ' + '''' + Trim(sDate) + ' %''                      ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('                 AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)  ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('                 AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)  ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('                 AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)  ');
                         Sql.Add('               GROUP BY JOBTYPE_CD) B                                                  ');
                         Sql.Add('    WHERE A.JOBTYPE_CD = B.JOBTYPE_CD                                                   ');
                         Sql.Add('    ORDER BY A.JOBTYPE_CD                                                               ');
                         memo1.Text := '';
                         memo1.Text := Sql.Text;
                         Open;
                    end;
                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Screen.Cursor := crArrow;
                         Exit;
                    end;
               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB2562R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GB2562R.qrlb_Y_M.Caption := fnYYm(sDate);
               GBDMS.CDSet_Sysdate.Active := False;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB2562R.QuickRep1.Preview
               else
                    GB2562R.QuickRep1.Print;

               GB2562R.Close;
               end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

end;

procedure TGB2560S.cbx_Cost_unt_cdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];
end;

procedure TGB2560S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Cost_unt_cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_unt_cd.State   := cbUnchecked;
  cbx_Jobtype_Cd.Checked  := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB2560S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2560S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2560S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2560S.rg_Jobtype1Click(Sender: TObject);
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

procedure TGB2560S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2560S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2560S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2560S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2560S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2560S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2560S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2560S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB2560S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB2560S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;
end;

procedure TGB2560S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
  sDate,gJobtype : String;
begin
     sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;
     gJobtype := JobType1Check(rg_JobType1.ItemIndex);

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    if rg_Print_Sel.ItemIndex = 0 then
    begin          {노동조합비 공제명세서를 선택한 경우}
         GB2561R := TGB2561R.Create(Application);
         GB2561R.QuickRep1.PreviewInitialState :=  wsMaximized;
         with GB2561R do
         begin
            with CDSet1 do
            begin
               Sql.Clear;

               Sql.Add('    SELECT     B.ID                    ID,             ');
               Sql.Add('               B.JOBTYPE_CD            JOBTYPE_CD,     ');
               Sql.Add('               B.NM                    NM,             ');
               Sql.Add('               B.SSN                   SSN,            ');
               Sql.Add('               B.JOBTYPE1_CD           JOBTYPE1_CD,    ');
               Sql.Add('               B.POSRK_CD              POSRK_CD,       ');
               Sql.Add('               B.NEW_PYSTEP            NEW_PYSTEP,     ');
               Sql.Add('               B.COST_UNT_CD           COST_UNT_CD,    ');
               Sql.Add('               B.IN_HOSPI_DT           IN_HOSPI_DT,    ');
               Sql.Add('               A.PYMT_BON              PYMT_BON,       ');
               Sql.Add('               A.UNFEE_DED             UNFEE_DED,      ');
               Sql.Add('               C.SERIALNO              SERIALNO        ');
               Sql.Add('    FROM  (  /*개인별 본봉, 노조비 합계 구하기*/       ');
               Sql.Add('            SELECT  ID                      ID,        ');
               Sql.Add('                    SUM(PYMT_BON)           PYMT_BON,  ');
               Sql.Add('                    SUM(UNFEE_DED)          UNFEE_DED  ');
               Sql.Add('            FROM GBMOSALT                              ');
               Sql.Add('            WHERE PY_DT       LIKE ' + '''' + Trim(sDate) + '%''  ');
               if Trim(dblcbx_Pycd.Text) <> '' then
               Sql.Add('              AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)   ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
               Sql.Add('              AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)  ');
               if Trim(gJobtype) <> '' then
               Sql.Add('              AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD) ');
               Sql.Add('           GROUP BY ID                                      ');
               Sql.Add('            HAVING SUM(UNFEE_DED) > 0   ) A,                ');
               Sql.Add('            ( /*조회일자중 최신의 개인 정보 가져오기*/       ');
               Sql.Add('              SELECT    A.ID                    ID,          ');
               Sql.Add('                        MIN(A.JOBTYPE_CD)       JOBTYPE_CD,  ');
               Sql.Add('                        MIN(A.NM)               NM,          ');
               Sql.Add('                        MIN(A.SSN)              SSN,         ');
               Sql.Add('                        MIN(A.JOBTYPE1_CD)      JOBTYPE1_CD, ');
               Sql.Add('                        MIN(A.POSRK_CD)         POSRK_CD,    ');
               Sql.Add('                        MIN(A.NEW_PYSTEP)       NEW_PYSTEP,  ');
               Sql.Add('                        MIN(A.COST_UNT_CD)      COST_UNT_CD, ');
               Sql.Add('                        MIN(A.IN_HOSPI_DT)      IN_HOSPI_DT  ');
               Sql.Add('               FROM GBMOSALT A,                              ');
               Sql.Add('                 ( /*조회일자중 최신의 급여 일자 가져오기*/  ');
               Sql.Add('                    SELECT  ID,  MAX(PY_DT)      PY_DT       ');
               Sql.Add('                    FROM GBMOSALT                            ');
               Sql.Add('                    WHERE PY_DT       LIKE  ' + '''' + Trim(sDate) + '%''    ');
               if Trim(dblcbx_Pycd.Text) <> '' then
               Sql.Add('                      AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)   ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
               Sql.Add('                      AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS) ');
               if Trim(gJobtype) <> '' then
               Sql.Add('                      AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)   ');
               Sql.Add('                    GROUP BY ID) B                                     ');
               Sql.Add('               WHERE A.PY_DT LIKE ' + '''' + Trim(sDate) + '%''  ');
               Sql.Add('                 AND A.ID    = B.ID               ');
               Sql.Add('                 AND A.PY_DT = B.PY_DT            ');
               Sql.Add('               GROUP BY A.ID) B, CCDEPART C       ');
               Sql.Add('     WHERE A.ID = B.ID                            ');
               Sql.Add('       AND C.DEPT_CD =* B.COST_UNT_CD             ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
              First;
              DisableControls;
              iRow := 1;
              Cnt := 1;

              for iCol := 0 to FieldCount-1 do
              begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
                // Title
                  AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                  Inc(Cnt);
                end;
              end;
              iRow := 2;

                 First ;
              while not EOF do
              begin
                Cnt := 1;
                for iCol := 0 to FieldCount-1 do
                begin
                  if (Fields[iCol].tag <> 0)  then
                  begin
                    Continue;
                  end;

                  if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                  else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                  else
                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                  Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1;  //다음 row로 이동
              end;
            end;
         end;
    end
    else
    begin
       GB2562R := TGB2562R.Create(Application);
       GB2562R.QuickRep1.PreviewInitialState :=  wsMaximized;
       with GB2562R do
       begin
            with CDSet1 do
            begin
               Sql.Clear;
               Sql.Add('    SELECT    /* 직종코드 */          A.JOBTYPE_CD            JOBTYPE_CD,    ');
               Sql.Add('              /* 총인원 */            A.TOT_PL                Tot_pl,        ');
               Sql.Add('              /* 가입대상외수 */      A.REGEXCEP              RegExcep,      ');
               Sql.Add('              /* 가입대상수 */        A.REGLIST               RegList,       ');
               Sql.Add('              /* 미가입자수 */        A.NOREG                 NoReg,         ');
               Sql.Add('              /* 현가입자수 */        A.REG                   Reg,           ');
               Sql.Add('              /* 여자 가입자수 */     A.REG2                  Reg2,          ');
               Sql.Add('              /* 노동조합비공제액*/   B.UNFEE_TOT             UNFEE_TOT      ');
               Sql.Add('    FROM  ( /*직종별 가입 현황*/                                             ');
               Sql.Add('            SELECT  JOBTYPE_CD,                                              ');
               Sql.Add('                    COUNT(ID)                                               TOT_PL,  ');
               Sql.Add('                    SUM(CASE GB WHEN ''N'' THEN 1 ELSE 0 END)               REGEXCEP,');
               Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN 1 ELSE 0 END)               REGLIST, ');
               Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN (CASE UNFEE_DEDCD WHEN NULL THEN 1 ELSE 0 END) ELSE 0 END)    NOREG, ');
               Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN (CASE UNFEE_DEDCD WHEN NULL THEN 0 ELSE 1 END) ELSE 0 END)    REG,   ');
               Sql.Add('                    SUM(CASE GB WHEN ''Y'' THEN (CASE UNFEE_DEDCD WHEN NULL THEN 0 ELSE                              ');
               Sql.Add('                                      (CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END)END) ELSE 0 END)  REG2      ');
               Sql.Add('            FROM   ( SELECT  DISTINCT JOBTYPE_CD, ID, SSN, UNFEE_DEDCD,               ');
               Sql.Add('                            CASE SIGN(CONVERT(INTEGER,POSRK_CD)-34) WHEN -1 THEN ''N'' ELSE ''Y'' END GB    ');
               Sql.Add('                     FROM GBMOSALT                                                    ');
               Sql.Add('                     WHERE PY_DT       LIKE  ' + '''' + Trim(sDate) + '%''       ');
               if Trim(dblcbx_Pycd.Text) <> '' then
               Sql.Add('                       AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)   ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
               Sql.Add('                       AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)  ');
               if Trim(gJobtype) <> '' then
               Sql.Add('                       AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)) A');
               Sql.Add('            GROUP BY JOBTYPE_CD) A,                                                           ');
               Sql.Add('            ( /*직종별 노조비 합계*/                                                          ');
               Sql.Add('              SELECT  JOBTYPE_CD,  SUM(UNFEE_DED)    UNFEE_TOT                                ');
               Sql.Add('                FROM GBMOSALT                                                                 ');
               Sql.Add('               WHERE PY_DT       LIKE ' + '''' + Trim(sDate) + ' %''                      ');
               if Trim(dblcbx_Pycd.Text) <> '' then
               Sql.Add('                 AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)  ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
               Sql.Add('                 AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)  ');
               if Trim(gJobtype) <> '' then
               Sql.Add('                 AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)  ');
               Sql.Add('               GROUP BY JOBTYPE_CD) B                                                  ');
               Sql.Add('    WHERE A.JOBTYPE_CD = B.JOBTYPE_CD                                                   ');
               Sql.Add('    ORDER BY A.JOBTYPE_CD                                                               ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;

              First;
              DisableControls;
              iRow := 1;
              Cnt := 1;

              for iCol := 0 to FieldCount-1 do
              begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 0) then
                begin
                // Title
                  AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
                  Inc(Cnt);
                end;
              end;
              iRow := 2;

                 First ;
              while not EOF do
              begin
                Cnt := 1;
                for iCol := 0 to FieldCount-1 do
                begin
                  if (Fields[iCol].tag <> 0)  then
                  begin
                    Continue;
                  end;

                  if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                    AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
                  else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                    AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
                  else
                    AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

                  Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1;  //다음 row로 이동
              end;
            end;
       end;
    end;
  finally
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

end.
