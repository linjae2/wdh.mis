unit GB8010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,
  ADODB, DB, DBCtrls;

type
  TGB8010S = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_8020R: TBitBtn;
    bbt_Preview: TBitBtn;
    rg_Jobtype1: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    CDSet_List: TADOQuery;
    StatusBar1: TStatusBar;
    Label4: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_8010RClick(Sender: TObject);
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB8010S: TGB8010S;

implementation

uses GB8010B, GBDMT, mUtils, mPayList;

{$R *.DFM}

procedure TGB8010S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Py_Kind.Close;
  GBDMS.CDSet_Py_Kind.Open;
  GBDMS.CDSet101.Close;
  GBDMS.CDSet101.Open;
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB8010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB8010S := nil;
  Action := caFree;
end;

procedure TGB8010S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB8010S.Close;
end;

procedure TGB8010S.bbt_8010RClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
  {조회 일자 받아오기}
  sDate := fnDateChk(2,mskYM,cbxList,CDSet_List);
  if sDate = '' Then
     exit;

  Screen.Cursor := crSQLWait;

  {직종판단함수 Call - mUtils}
  gJobtype := JobType1Check(rg_JobType1.ItemIndex);

  GB8010R := TGB8010R.Create(Application);
  GB8010R.QuickRep1.PreviewInitialState :=  wsMaximized;
  with GB8010R do
  begin
    CDSet1.Active := False;

    CDSet1.Sql.Clear;
    CDSet1.Sql.Add('SELECT  A.JOBCD,             ');
    CDSet1.Sql.Add('        A.JOBNM,             ');
    CDSet1.Sql.Add('        A.H00,               ');
    CDSet1.Sql.Add('        A.H01,               ');
    CDSet1.Sql.Add('        A.H02,               ');
    CDSet1.Sql.Add('        A.H03,               ');
    CDSet1.Sql.Add('        A.H04,               ');
    CDSet1.Sql.Add('        A.H05,               ');
    CDSet1.Sql.Add('        A.H06,               ');
    CDSet1.Sql.Add('        A.H07,               ');
    CDSet1.Sql.Add('        A.H08,               ');
    CDSet1.Sql.Add('        A.H09,               ');
    CDSet1.Sql.Add('        A.H10,               ');
    CDSet1.Sql.Add('        A.H11,               ');
    CDSet1.Sql.Add('        A.H12,               ');
    CDSet1.Sql.Add('        A.H13,               ');
    CDSet1.Sql.Add('        A.H14,               ');
    CDSet1.Sql.Add('        A.H15,               ');
    CDSet1.Sql.Add('        A.H16,               ');
    CDSet1.Sql.Add('        A.H17,               ');
    CDSet1.Sql.Add('        A.H18,               ');
    CDSet1.Sql.Add('        A.H19,               ');
    CDSet1.Sql.Add('        A.H20,               ');
    CDSet1.Sql.Add('        A.H21,               ');
    CDSet1.Sql.Add('        A.H22,               ');
    CDSet1.Sql.Add('        A.H23,               ');
    CDSet1.Sql.Add('        A.H24,               ');
    CDSet1.Sql.Add('        A.H25,               ');
    CDSet1.Sql.Add('        A.H26,               ');
    CDSet1.Sql.Add('        A.H27,               ');
    CDSet1.Sql.Add('        A.H28,               ');
    CDSet1.Sql.Add('        A.H29,               ');
    CDSet1.Sql.Add('        A.H30,               ');
    CDSet1.Sql.Add('        A.H31,               ');
    CDSet1.Sql.Add('        A.H32,               ');
    CDSet1.Sql.Add('        A.H33,               ');
    CDSet1.Sql.Add('        A.H34,               ');
    CDSet1.Sql.Add('        A.H35,               ');
    CDSet1.Sql.Add('        A.H36,               ');
    CDSet1.Sql.Add('        A.H37,               ');
    CDSet1.Sql.Add('        A.H38,               ');
    CDSet1.Sql.Add('        A.H39,               ');
    CDSet1.Sql.Add('        A.H40,               ');
    CDSet1.Sql.Add('        /*00~40 합*/         ');
    CDSet1.Sql.Add('        A.H00 + A.H01 + A.H02 + A.H03 + A.H04 + A.H05 + A.H06 + A.H07 + A.H08 + A.H09 + A.H10 +                             ');
    CDSet1.Sql.Add('        A.H11 + A.H12 + A.H13 + A.H14 + A.H15 + A.H16 + A.H17 + A.H18 + A.H19 + A.H20 +                                     ');
    CDSet1.Sql.Add('        A.H21 + A.H22 + A.H23 + A.H24 + A.H25 + A.H26 + A.H27 + A.H28 + A.H29 + A.H30 +                                     ');
    CDSet1.Sql.Add('        A.H31 + A.H32 + A.H33 + A.H34 + A.H35 + A.H36 + A.H37 + A.H38 + A.H39 + A.H40       HSUM                            ');
    CDSet1.Sql.Add('FROM                                                                                                                        ');
    CDSet1.Sql.Add('        (SELECT                                                                                                             ');
    CDSet1.Sql.Add('                B.CCD || ''-'' || C.CCD                                           JOBCD,                                      ');
    CDSet1.Sql.Add('                B.CODNAME || CASE C.CODNAME WHEN B.CODNAME THEN '''' ELSE '' '' || C.CODNAME END    JOBNM,                      ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''B'' THEN 1 ELSE 0 END)                                       H00,                        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''01'' THEN 1 ELSE 0 END ELSE 0 END)           H01,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''02'' THEN 1 ELSE 0 END ELSE 0 END)           H02,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''03'' THEN 1 ELSE 0 END ELSE 0 END)           H03,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''04'' THEN 1 ELSE 0 END ELSE 0 END)           H04,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''05'' THEN 1 ELSE 0 END ELSE 0 END)           H05,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''06'' THEN 1 ELSE 0 END ELSE 0 END)           H06,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''07'' THEN 1 ELSE 0 END ELSE 0 END)           H07,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''08'' THEN 1 ELSE 0 END ELSE 0 END)           H08,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''09'' THEN 1 ELSE 0 END ELSE 0 END)           H09,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''10'' THEN 1 ELSE 0 END ELSE 0 END)           H10,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''11'' THEN 1 ELSE 0 END ELSE 0 END)           H11,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''12'' THEN 1 ELSE 0 END ELSE 0 END)           H12,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''13'' THEN 1 ELSE 0 END ELSE 0 END)           H13,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''14'' THEN 1 ELSE 0 END ELSE 0 END)           H14,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''15'' THEN 1 ELSE 0 END ELSE 0 END)           H15,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''16'' THEN 1 ELSE 0 END ELSE 0 END)           H16,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''17'' THEN 1 ELSE 0 END ELSE 0 END)           H17,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''18'' THEN 1 ELSE 0 END ELSE 0 END)           H18,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''19'' THEN 1 ELSE 0 END ELSE 0 END)           H19,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''20'' THEN 1 ELSE 0 END ELSE 0 END)           H20,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''21'' THEN 1 ELSE 0 END ELSE 0 END)           H21,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''22'' THEN 1 ELSE 0 END ELSE 0 END)           H22,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''23'' THEN 1 ELSE 0 END ELSE 0 END)           H23,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''24'' THEN 1 ELSE 0 END ELSE 0 END)           H24,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''25'' THEN 1 ELSE 0 END ELSE 0 END)           H25,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''26'' THEN 1 ELSE 0 END ELSE 0 END)           H26,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''27'' THEN 1 ELSE 0 END ELSE 0 END)           H27,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''28'' THEN 1 ELSE 0 END ELSE 0 END)           H28,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''29'' THEN 1 ELSE 0 END ELSE 0 END)           H29,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''30'' THEN 1 ELSE 0 END ELSE 0 END)           H30,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''31'' THEN 1 ELSE 0 END ELSE 0 END)           H31,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''32'' THEN 1 ELSE 0 END ELSE 0 END)           H32,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''33'' THEN 1 ELSE 0 END ELSE 0 END)           H33,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''34'' THEN 1 ELSE 0 END ELSE 0 END)           H34,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''35'' THEN 1 ELSE 0 END ELSE 0 END)           H35,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''36'' THEN 1 ELSE 0 END ELSE 0 END)           H36,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''37'' THEN 1 ELSE 0 END ELSE 0 END)           H37,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''38'' THEN 1 ELSE 0 END ELSE 0 END)           H38,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''39'' THEN 1 ELSE 0 END ELSE 0 END)           H39,        ');
    CDSet1.Sql.Add('                SUM(CASE A.GB WHEN ''A'' THEN CASE A.NEW_PYSTEP WHEN ''40'' THEN 1 ELSE 0 END ELSE 0 END)           H40         ');
    CDSet1.Sql.Add('        FROM                                                                                                                ');
    CDSet1.Sql.Add('                (/*00~40호봉*/                                                                                              ');
    CDSet1.Sql.Add('                SELECT  DISTINCT ''A'' GB, A.JOBTYPE_CD, A.POSRK_CD, A.NEW_PYSTEP, A.ID                                     ');
    CDSet1.Sql.Add('                FROM    GBMOSALT  A, GBSALBCT B                                                                             ');
    CDSet1.Sql.Add('                WHERE   A.PY_DT       LIKE '''+sDate+'''||''%''                                                             ');
    if dblcbx_Pycd.Text <> '' then
    CDSet1.Sql.Add('                AND     A.PY_CD       = isnull(ltrim(rtrim('''+dblcbx_Pycd.KeyValue+''')),A.PY_CD)                          ');
    if dblcbx_Hospi_Cls.Text <> '' then
    CDSet1.Sql.Add('                AND     A.HOSPI_CLS   = isnull(ltrim(rtrim('''+dblcbx_Hospi_Cls.KeyValue+''')),A.HOSPI_CLS)                 ');
    if Trim(gJobtype) <> '' then
    CDSet1.Sql.Add('                AND     A.JOBTYPE1_CD = isnull(ltrim(rtrim('''+gJobtype+''')),A.JOBTYPE1_CD)                                ');
    CDSet1.Sql.Add('                AND     A.ID          =  B.ID                                                                               ');
    CDSet1.Sql.Add('                AND     B.RET_DT  IS NULL                                                                                   ');
    CDSet1.Sql.Add('                AND     (A.NEW_PYSTEP BETWEEN ''01'' AND ''40'' )  ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP BETWEEN ''10'' AND ''19''                                                                    ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP BETWEEN ''20'' AND ''29''                                                                    ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP BETWEEN ''30'' AND ''39''                                                                    ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP = ''40'')                                                                                  ');
    CDSet1.Sql.Add('                UNION                                                                                                       ');
    CDSet1.Sql.Add('                /*그외 호봉 및 호봉이 없는 사람*/                                                                           ');
    CDSet1.Sql.Add('                SELECT  DISTINCT ''B'' GB, A.JOBTYPE_CD, A.POSRK_CD, A.NEW_PYSTEP, A.ID                                     ');
    CDSet1.Sql.Add('                FROM    GBMOSALT  A, GBSALBCT B                                                                             ');
    CDSet1.Sql.Add('                WHERE   A.PY_DT LIKE '''+sDate+'''||''%''                                                                   ');
    CDSet1.Sql.Add('                AND     A.ID          =  B.ID                                                                               ');
    CDSet1.Sql.Add('                AND     B.RET_DT  IS NULL                                                                                   ');
    if dblcbx_Pycd.Text <> '' then
    CDSet1.Sql.Add('                AND     A.PY_CD       = isnull(ltrim(rtrim('''+dblcbx_Pycd.KeyValue+''')),A.PY_CD)                          ');
    if dblcbx_Hospi_Cls.Text <> '' then
    CDSet1.Sql.Add('                AND     A.HOSPI_CLS   = isnull(ltrim(rtrim('''+dblcbx_Hospi_Cls.KeyValue+''')),A.HOSPI_CLS)                 ');
    if Trim(gJobtype) <> '' then
    CDSet1.Sql.Add('                AND     A.JOBTYPE1_CD = isnull(ltrim(rtrim('''+gJobtype+''')),A.JOBTYPE1_CD)                                ');
    CDSet1.Sql.Add('                AND     NOT (A.NEW_PYSTEP BETWEEN ''01'' AND ''09''                                                         ');
    CDSet1.Sql.Add('                OR      A.NEW_PYSTEP BETWEEN ''10'' AND ''40'' )) A,  ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP BETWEEN ''20'' AND ''29''      ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP BETWEEN ''30'' AND ''39''      ');
    //CDSet1.Sql.Add('                OR      NEW_PYSTEP = ''40'')) A,                  ');
    CDSet1.Sql.Add('                CCCODEST B, CCCODEST C                              ');
    CDSet1.Sql.Add('        WHERE   B.CODEGUBN = ''005'' AND A.JOBTYPE_CD = B.CCD       ');
    CDSet1.Sql.Add('        AND     C.CODEGUBN = ''007'' AND A.POSRK_CD = C.CCD         ');
    CDSet1.Sql.Add('        GROUP BY B.CCD || ''-'' || C.CCD,                           ');
    CDSet1.Sql.Add('                B.CODNAME || CASE C.CODNAME WHEN B.CODNAME THEN '''' ELSE '' '' || C.CODNAME END ) A ');
    Screen.Cursor := crSQLWait;
    Memo1.Text := '';
    Memo1.Text := CDSet1.Sql.Text;
    CDSet1.Active := True;

    if CDSet1.RecordCount < 1 then
    begin
      ShowMessage('자료가 없습니다.');
      Screen.Cursor := crArrow;
      Exit;
    end;

  end;

  {system-date를 가져와서 레포트에 찍는 루틴}
  GBDMS.CDSet_Sysdate.Active := True;
  GB8010R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GB8010R.qrlb_Y_M.Caption := fnYYm(sDate);
  GBDMS.CDSet_Sysdate.Active := False;
  Screen.Cursor := crArrow;

  if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
    GB8010R.QuickRep1.Preview
  else
    GB8010R.QuickRep1.Print;

  GB8010R.Close;
end;

procedure TGB8010S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB8010S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB8010S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB8010S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB8010S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB8010S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB8010S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB8010S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB8010S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB8010S.rg_Jobtype1Click(Sender: TObject);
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

procedure TGB8010S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB8010S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB8010S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
