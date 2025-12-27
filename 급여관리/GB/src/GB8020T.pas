unit GB8020T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin, Db,
  DBClient, DBCtrls, ADODB;

type
  TGB8020S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_8020R: TBitBtn;
    Panel1: TPanel;
    bbt_Preview: TBitBtn;
    rg_Jobtype1: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    StatusBar1: TStatusBar;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    Label4: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_8020RClick(Sender: TObject);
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
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    procedure CDDataSet_GB8020R_CDSet1_Open_procedure(PY_DT,PY_CD,HOSPI_CLS,JOBTYPE1_CD : String);
  public
    { Public declarations }
  end;

var
  GB8020S: TGB8020S;

implementation

uses GB8020B, GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB8020S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB8020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB8020S := nil;
  Action := caFree;
end;

procedure TGB8020S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB8020S.Close;
end;

procedure TGB8020S.bbt_8020RClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
     {조회 일자 받아오기}
     sDate := fnDateChk(2,mskYM,cbxList,CDSet_List);
     if sDate = '' Then exit;

     {직종판단함수 Call - mUtils}
     gJobtype := JobType1Check(rg_JobType1.ItemIndex);

     GB8020R := TGB8020R.Create(Application);
     GB8020R.QuickRep1.PreviewInitialState :=  wsMaximized;

     CDDataSet_GB8020R_CDSet1_Open_procedure(sDate,dblcbx_Pycd.KeyValue,dblcbx_Hospi_Cls.KeyValue,gJobtype);

     if GB8020R.CDSet1.RecordCount < 1 then
     begin
          ShowMessage('자료가 없습니다.');
          Exit;
     end;

     {system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB8020R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     GB8020R.qrlb_Y_M.Caption := fnYYm(sDate);
     GBDMS.CDSet_Sysdate.Active := False;


     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB8020R.QuickRep1.Preview
     else
          GB8020R.QuickRep1.Print;

     GB8020R.Close;
end;

procedure TGB8020S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB8020S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB8020S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB8020S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB8020S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB8020S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB8020S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB8020S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB8020S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB8020S.rg_Jobtype1Click(Sender: TObject);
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

procedure TGB8020S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB8020S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT8020                                |
#|      Description     : 월별급여테이블을 조회한다.-GB8020B에서 필요함.      |
#|                        항목별, 직종별 인원수 집계표                        |
#|      AUTHOR          : 김대현                                              |
#|      Relational Table: GBMOSALT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB8020S.CDDataSet_GB8020R_CDSet1_Open_procedure(PY_DT,PY_CD,HOSPI_CLS,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with GB8020R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('SELECT   /*항목구분*/                                    B.GB                    GB,    ');
               Sql.Add('         /*항목명*/                                      B.TITLE                 TITLE, ');
               Sql.Add('         /*임원직*/                                      ISNULL(A.IM,0)          IM,    ');
               Sql.Add('         /*보건직=보건직+촉탁보건직*/                    ISNULL(A.BO,0)          BO,    ');
               Sql.Add('         /*사무직=사무직+촉탁사무직*/                    ISNULL(A.SA,0)          SA,    ');
               Sql.Add('         /*약무직=약무직+촉탁약무직*/                    ISNULL(A.YAK,0)         YAK,   ');
               Sql.Add('         /*운영기능직=운영기능직+촉탁운영기능직*/        ISNULL(A.WOO,0)         WOO,   ');
               Sql.Add('         /*간호직=간호직+촉탁간호직*/                    ISNULL(A.GAN,0)         GAN,   ');
               Sql.Add('         /*간호운영기능직*/                              ISNULL(A.GW,0)          GW,    ');
               Sql.Add('         /*본전공=본원전공의+?*/                         ISNULL(A.BON,0)         BON,   ');
               Sql.Add('         /*치과전공의*/                                  ISNULL(A.CHI,0)         CHI,   ');
               Sql.Add('         /*전임의=전임의+연구전임상당+?*/                ISNULL(A.JUN,0)         JUN,   ');
               Sql.Add('         /*소계*/ ISNULL(A.IM+A.BO+A.SA+A.YAK+A.WOO+A.GAN+A.GW+A.BON+A.CHI+A.JUN,0) TOT ');
               Sql.Add('FROM                                                                         ');
               Sql.Add('        (SELECT                                                              ');
               Sql.Add('                                                        GB,                  ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''01'' THEN 1                       ');
               Sql.Add('                                    WHEN ''02'' THEN 1                       ');
               Sql.Add('                                    WHEN ''03'' THEN 1                         ');
               Sql.Add('                                    WHEN ''04'' THEN 1 ELSE 0 END)        IM,  ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''34'' THEN 1                         ');
               Sql.Add('                                    WHEN ''74'' THEN 1 ELSE 0 END)        BO,  ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''31'' THEN 1                         ');
               Sql.Add('                                    WHEN ''35'' THEN 1                         ');
               Sql.Add('                                    WHEN ''36'' THEN 1                         ');
               Sql.Add('                                    WHEN ''37'' THEN 1                         ');
               Sql.Add('                                    WHEN ''38'' THEN 1                         ');
               Sql.Add('                                    WHEN ''47'' THEN 1                         ');
               Sql.Add('                                    WHEN ''71'' THEN 1                         ');
               Sql.Add('                                    WHEN ''75'' THEN 1                         ');
               Sql.Add('                                    WHEN ''76'' THEN 1                         ');
               Sql.Add('                                    WHEN ''77'' THEN 1 ELSE 0 END)        SA,  ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''33'' THEN 1                         ');
               Sql.Add('                                    WHEN ''73'' THEN 1 ELSE 0 END)        YAK, ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''40'' THEN 1                         ');
               Sql.Add('                                    WHEN ''48'' THEN 1                         ');
               Sql.Add('                                    WHEN ''81'' THEN 1 ELSE 0 END)        WOO, ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''32'' THEN 1                         ');
               Sql.Add('                                    WHEN ''72'' THEN 1 ELSE 0 END)        GAN, ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''43'' THEN 1 ELSE 0 END)        GW,  ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''15'' THEN 1                         ');
               Sql.Add('                                    WHEN ''92'' THEN 1 ELSE 0 END)        BON, ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''16'' THEN 1 ELSE 0 END)        CHI, ');
               Sql.Add('                SUM(CASE JOBTYPE_CD WHEN ''14'' THEN 1                         ');
               Sql.Add('                                    WHEN ''15'' THEN 1                         ');
               Sql.Add('                                    WHEN ''16'' THEN 1                         ');
               Sql.Add('                                    WHEN ''46'' THEN 1                         ');
               Sql.Add('                                    WHEN ''97'' THEN 1 ELSE 0 END)        JUN  ');
               Sql.Add('        FROM                                                                   ');
               Sql.Add('                (/*남      성      인      원*/                                ');
               Sql.Add('                SELECT  DISTINCT                                               ');
               Sql.Add('                        ''A01''                         GB,                    ');
               Sql.Add('                                                        A.ID,                    ');
               Sql.Add('                                                        A.JOBTYPE_CD             ');
               Sql.Add('                FROM    GBMOSALT  A, GBSALBCT B                                ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     SUBSTRING(A.SSN,7,1) = ''1''                             ');
               Sql.Add('                AND     A.ID         =   B.ID                                 ');
               Sql.Add('                AND     B.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                                          ');
               Sql.Add('                /*여      성      인      원*/                                 ');
               Sql.Add('                SELECT  DISTINCT                                               ');
               Sql.Add('                        ''A02''                         GB,                    ');
               Sql.Add('                                                        A.ID,                    ');
               Sql.Add('                                                        A.JOBTYPE_CD             ');
               Sql.Add('                FROM    GBMOSALT  A, GBSALBCT B                                ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     SUBSTRING(A.SSN,7,1) = ''2''                              ');
               Sql.Add('                AND     A.ID         =   B.ID                                 ');
               Sql.Add('                AND     B.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                                           ');
               Sql.Add('                /*배  우  자  공  제  인  원*/                                  ');
               Sql.Add('                SELECT  DISTINCT                                                ');
               Sql.Add('                        ''B01''                         GB,                     ');
               Sql.Add('                                                        A.ID,                     ');
               Sql.Add('                                                        A.JOBTYPE_CD              ');
               Sql.Add('                FROM    GBMOSALT A, GBSALBCT B                                  ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     A.SPSE > ''0''                                             ');
               Sql.Add('                AND     A.ID         =   B.ID                                 ');
               Sql.Add('                AND     B.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                                            ');
               Sql.Add('                /*부 양 가 족 인 원 수*/                                         ');
               Sql.Add('                SELECT  DISTINCT                                                 ');
               Sql.Add('                        ''B0''|| CONVERT(CHAR,A.SPRT + 1)  GB,                     ');
               Sql.Add('                                                         A.ID,                     ');
               Sql.Add('                                                         A.JOBTYPE_CD              ');
               Sql.Add('                FROM    GBMOSALT  A, GBSALBCT B                                ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     A.SPRT > 0                                                 ');
               Sql.Add('                AND     A.ID         =   B.ID                                 ');
               Sql.Add('                AND     B.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                                            ');
               Sql.Add('                /*위   험   수   당*/                                            ');
               Sql.Add('                SELECT  DISTINCT                                                 ');
               Sql.Add('                        ''C0''||RTRIM(A.DNGR_ALWCD)       GB,                      ');
               Sql.Add('                                                        A.ID,                      ');
               Sql.Add('                                                        A.JOBTYPE_CD               ');
               Sql.Add('                FROM    GBMOSALT  A, GBSALBCT B                                ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     A.DNGR_ALWCD BETWEEN ''1'' AND ''3''           ');
               Sql.Add('                AND     A.ID         =   B.ID                                 ');
               Sql.Add('                AND     B.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                                ');
               Sql.Add('                /*장  기  근  속*/                                   ');
               Sql.Add('                SELECT  DISTINCT                                     ');
               Sql.Add('                        B.GB                            GB,          ');
               Sql.Add('                        A.ID                            ID,          ');
               Sql.Add('                        A.JOBTYPE_CD                    JOBTYPE_CD   ');
               Sql.Add('                FROM    GBMOSALT A, GBSALBCT C,                      ');
               Sql.Add('                        (SELECT ''D01''                 GB,          ');
               Sql.Add('                                60                      Y1,          ');
               Sql.Add('                                119                     Y2           ');
               Sql.Add('                        UNION                                        ');
               Sql.Add('                        SELECT  ''D02''                 GB,          ');
               Sql.Add('                                120                     Y1,          ');
               Sql.Add('                                179                     Y2           ');
               Sql.Add('                        UNION                                        ');
               Sql.Add('                        SELECT  ''D03''                 GB,          ');
               Sql.Add('                                180                     Y1,          ');
               Sql.Add('                                239                     Y2           ');
               Sql.Add('                        UNION                                        ');
               Sql.Add('                        SELECT  ''D04''                 GB,          ');
               Sql.Add('                                240                     Y1,          ');
               Sql.Add('                                999                     Y2           ');
               Sql.Add('                        ) B                                          ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     DATEDIFF(DD,CONVERT(DATE,SUBSTRING(' + '''' + Trim(PY_DT) + ''',1,6)),CONVERT(DATE,A.IN_HOSPI_DT))  ');
               Sql.Add('                        BETWEEN B.Y1 AND B.Y2                       ');
               Sql.Add('                AND     A.ID         =   C.ID                                 ');
               Sql.Add('                AND     C.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                               ');
               Sql.Add('                /*통  상  임  금*/                                  ');
               Sql.Add('                SELECT  DISTINCT                                    ');
               Sql.Add('                        B.GB                            GB,         ');
               Sql.Add('                        A.ID                            ID,         ');
               Sql.Add('                        A.JOBTYPE_CD                    JOBTYPE_CD  ');
               Sql.Add('                FROM    GBMOSALT A, GBSALBCT C,                     ');
               Sql.Add('                        (SELECT ''E01''                 GB,         ');
               Sql.Add('                                0                       M1,         ');
               Sql.Add('                                299999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E02''                 GB,         ');
               Sql.Add('                                300000                  M1,         ');
               Sql.Add('                                399999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E03''                 GB,         ');
               Sql.Add('                                400000                  M1,         ');
               Sql.Add('                                499999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E04''                 GB,         ');
               Sql.Add('                                500000                  M1,         ');
               Sql.Add('                                599999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E05''                 GB,         ');
               Sql.Add('                                600000                  M1,         ');
               Sql.Add('                                699999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E06''                 GB,         ');
               Sql.Add('                                700000                  M1,         ');
               Sql.Add('                                799999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E07''                 GB,         ');
               Sql.Add('                                800000                  M1,         ');
               Sql.Add('                                899999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E08''                 GB,         ');
               Sql.Add('                                900000                  M1,         ');
               Sql.Add('                                999999                  M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E09''                 GB,         ');
               Sql.Add('                                1000000                 M1,         ');
               Sql.Add('                                1099999                 M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E10''                 GB,         ');
               Sql.Add('                                1100000                 M1,         ');
               Sql.Add('                                1199999                 M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E11''                 GB,         ');
               Sql.Add('                                1200000                 M1,         ');
               Sql.Add('                                1299999                 M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E12''                 GB,         ');
               Sql.Add('                                1300000                 M1,         ');
               Sql.Add('                                1399999                 M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E13''                 GB,         ');
               Sql.Add('                                1400000                 M1,         ');
               Sql.Add('                                1499999                 M2          ');
               Sql.Add('                        UNION                                       ');
               Sql.Add('                        SELECT  ''E14''                 GB,         ');
               Sql.Add('                                1500000                 M1,         ');
               Sql.Add('                                99999999                M2   ) B    ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     A.NORMAL_SAL BETWEEN B.M1 AND B.M2            ');
               Sql.Add('                AND     A.ID         =   C.ID                                 ');
               Sql.Add('                AND     C.RET_DT    IS  NULL                                  ');
               Sql.Add('                UNION                                                 ');
               Sql.Add('                /*기   술   수   당*/                                 ');
               Sql.Add('                SELECT  DISTINCT                                      ');
               Sql.Add('                        ''F0''|| SUBSTRING(LTRIM(A.TECH_ALWCD),1,1)       GB,            ');
               Sql.Add('                                                                        A.ID,          ');
               Sql.Add('                                                                        A.JOBTYPE_CD   ');
               Sql.Add('                FROM    GBMOSALT A, GBSALBCT B                                       ');
               Sql.Add('                WHERE   A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''         ');
               Sql.Add('                AND     A.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',A.PY_CD)  ');
               Sql.Add('                AND     A.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',A.HOSPI_CLS) ');
               Sql.Add('                AND     A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',A.JOBTYPE1_CD) ');
               Sql.Add('                AND     A.ID         =   B.ID                                 ');
               Sql.Add('                AND     B.RET_DT    IS  NULL                                  ');
               Sql.Add('                AND     A.TECH_ALWCD IS NOT NULL) V             ');
               Sql.Add('        GROUP BY GB) A,                                       ');
               Sql.Add('        (/*항   목   명*/                                     ');
               Sql.Add('        SELECT  ''A01''                           GB,         ');
               Sql.Add('                ''남      성      인      원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''A02''                           GB,         ');
               Sql.Add('                ''여      성      인      원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''B01''                           GB,         ');
               Sql.Add('                ''배  우  자  공  제  인  원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''B02''                           GB,         ');
               Sql.Add('                ''부 양 가 족 인 원 수  1 인''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''B03''                           GB,         ');
               Sql.Add('                ''                      2 인''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''B04''                           GB,         ');
               Sql.Add('                ''                      3 인''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''B05''                           GB,         ');
               Sql.Add('                ''                      4 인''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''B06''                           GB,         ');
               Sql.Add('                ''                      5 인''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''C01''                           GB,         ');
               Sql.Add('                ''위   험   수   당   1 등급''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''C02''                           GB,         ');
               Sql.Add('                ''                    2 등급''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''C03''                            GB,        ');
               Sql.Add('                ''                    3 등급''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''D01''                            GB,        ');
               Sql.Add('                ''장  기  근  속  5년 -  9년''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''D02''                            GB,        ');
               Sql.Add('                ''               10년 - 14년''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''D03''                            GB,        ');
               Sql.Add('                ''               15년 - 19년''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''D04''                            GB,        ');
               Sql.Add('                ''               20년   이상''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E01''                            GB,        ');
               Sql.Add('                ''통 상 임 금   30만원  미만''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E02''                            GB,        ');
               Sql.Add('                ''              30 -  39만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E03''                            GB,        ');
               Sql.Add('                ''              40 -  49만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E04''                            GB,        ');
               Sql.Add('                ''              50 -  59만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E05''                            GB,        ');
               Sql.Add('                ''              60 -  69만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E06''                            GB,        ');
               Sql.Add('                ''              70 -  79만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E07''                            GB,        ');
               Sql.Add('                ''              80 -  89만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E08''                            GB,        ');
               Sql.Add('                ''              90 -  99만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E09''                            GB,        ');
               Sql.Add('                ''             100 - 109만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E10''                            GB,        ');
               Sql.Add('                ''             110 - 119만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E11''                            GB,        ');
               Sql.Add('                ''             120 - 129만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E12''                            GB,        ');
               Sql.Add('                ''             130 - 139만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E13''                            GB,        ');
               Sql.Add('                ''             140 - 149만원''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''E14''                            GB,        ');
               Sql.Add('                ''             150만원  이상''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F01''                            GB,        ');
               Sql.Add('                ''전      산     1  (40,000)''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F02''                            GB,        ');
               Sql.Add('                ''               2  (35,000)''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F03''                            GB,        ');
               Sql.Add('                ''               3  (30,000)''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F04''                            GB,        ');
               Sql.Add('                ''기 사 2 급 이 상  (40,000)''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F05''                            GB,        ');
               Sql.Add('                ''기 능 사   이 상  (25,000)''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F06''                            GB,        ');
               Sql.Add('                ''운     전     원  (25,000)''    TITLE       ');
               Sql.Add('        UNION                                                 ');
               Sql.Add('        SELECT  ''F07''                            GB,        ');
               Sql.Add('                ''간호  약무  보건  (15,000)''    TITLE ) B   ');
               Sql.Add('WHERE A.GB *= B.GB       ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;



procedure TGB8020S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB8020S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;

end;

end.
