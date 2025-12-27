unit GB2540T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, DBCtrls,
  Spin, Db, DBClient, ADODB;

type
  TGB2540S = class(TForm)
    Panel2: TPanel;
    rg_Print_File: TRadioGroup;
    rg_Jobtype1: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    Label4: TLabel;
    gbx_3301B: TGroupBox;
    Label3: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_New_Pystep: TCheckBox;
    cbx_Id: TCheckBox;
    cbx_Cost_Unt_Cd: TCheckBox;
    cbx_Ssn: TCheckBox;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    Panel1: TPanel;
    bbt_Cancel: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Exit: TBitBtn;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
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
    SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  public
    { Public declarations }
  end;

var
  GB2540S: TGB2540S;

implementation

uses GB2540B, GBDMT, mUtils,mPayList;

{$R *.DFM}

procedure TGB2540S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2540S := nil;
  Action := caFree;
end;

procedure TGB2540S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2540S.Close;
end;

procedure TGB2540S.bbt_PrintClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
  {조회 일자 받아오기}
     sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;

     Try
          Screen.Cursor := crSQLWait;

          {직종판단함수 Call - mUtils}
          gJobtype := JobType1_3Check(rg_JobType1.ItemIndex);

          GB2540R := TGB2540R.Create(Application);
          GB2540R.QuickRep1.PreviewInitialState := wsMaximized;
          with GB2540R do
          begin
               with CDSet1 do
               begin
                    Sql.Clear;
                    if (cbxList.Text <> '') and (CDSet_List.FieldByName('END_CLS').AsString = 'N') Then
                    begin
                    //#+----------------------------------------------------------------------------+
                    //#|      RPC Name        : gba_sel_GBMOSALT2541                                |
                    //#|      Description     : 월별급여테이블을 조회한다.(2540B 에서 필요함)       |
                    //#|                        특근수당 명세서                                     |
                    //#|      AUTHOR          : 모름/수정자 김대현                                  |
                    //#|      Relational Table: GBMOSALT                                            |
                    //#+----------------------------------------------------------------------------+
(*
                         Sql.Add('SELECT      A.GB                    GB,                              ');
                         Sql.Add('            A.ID                    ID,                              ');
                         Sql.Add('            A.JOBTYPE_CD            JOBTYPE_CD,                      ');
                         Sql.Add('            A.JOBTYPE1_CD           JOBTYPE1_CD,                     ');
                         Sql.Add('            A.NM                    NM,                              ');
                         Sql.Add('            A.SSN                   SSN,                             ');
                         Sql.Add('            A.POSRK_CD              POSRK_CD,                        ');
                         Sql.Add('            A.NEW_PYSTEP            NEW_PYSTEP,                      ');
                         Sql.Add('            A.COST_UNT_CD           COST_UNT_CD,                     ');
                         Sql.Add('            A.OT_HOL_WK             OT_HOL_WK,                       ');
                         Sql.Add('            A.OT_OVR_TM             OT_OVR_TM,                       ');
                         Sql.Add('            A.OT_NGT_TM             OT_NGT_TM,                       ');
                         Sql.Add('            A.OT_NORMAL             OT_NORMAL,                       ');
                         Sql.Add('            A.OT_TM1                OT_TM1,                          ');
                         Sql.Add('            A.HOLI_ALW              HOLI_ALW,                        ');
                         Sql.Add('            A.OT_ALW                OT_ALW,                          ');
                         Sql.Add('            A.NGT_ALW               NGT_ALW,                         ');
                         Sql.Add('            A.NNGT_ALW              NNGT_ALW,                        ');
                         Sql.Add('            A.TVAC_WKALW            TVAC_WKALW,                      ');
                         Sql.Add('            B.SERIALNO              SERIALNO                         ');
                         Sql.Add('FROM   ( /*월별급여 Table에 있는 특근자*/                            ');
*)
                         Sql.Add('        SELECT A.* ,  B.SERIALNO        SERIALNO   FROM              ');
                         Sql.Add('        ( SELECT  ''A''                 GB,                          ');
                         Sql.Add('                                        ID,                          ');
                         Sql.Add('                                        JOBTYPE_CD,                  ');
                         Sql.Add('                                        JOBTYPE1_CD,                 ');
                         Sql.Add('                                        NM,                          ');
                         Sql.Add('                                        SSN,                         ');
                         Sql.Add('                                        POSRK_CD,                    ');
                         Sql.Add('                                        NEW_PYSTEP,                  ');
                         Sql.Add('                                        COST_UNT_CD,                 ');
                         Sql.Add('                SUM(OT_HOL_WK)          OT_HOL_WK, /*휴일근무*/      ');
                         Sql.Add('                SUM(OT_OVR_TM)          OT_OVR_TM, /*시간외근무*/    ');
                         Sql.Add('                SUM(OT_NGT_TM)          OT_NGT_TM, /*야간근무*/      ');
                         Sql.Add('                SUM(OT_NORMAL)          OT_NORMAL, /*통상야간근무*/  ');
                         Sql.Add('                SUM(OT_TM1)             OT_TM1,    /*명절근무*/      ');
                         Sql.Add('                SUM(HOLI_ALW)           HOLI_ALW,  /*휴일근무     수당*/ ');
                         Sql.Add('                SUM(OT_ALW)             OT_ALW,    /*시간외근무   수당*/ ');
                         Sql.Add('                SUM(NGT_ALW)            NGT_ALW,   /*야간근무     수당*/ ');
                         Sql.Add('                SUM(NNGT_ALW)           NNGT_ALW,  /*통상야간근무 수당*/ ');
                         Sql.Add('                SUM(TVAC_WKALW)         TVAC_WKALW /*명절근무     수당*/ ');
                         Sql.Add('        FROM  GBMOSALT                                                   ');
                         Sql.Add('        WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('          AND PY_DT       = ' + '''' + Trim(sDate) + '''                 ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('          AND PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('          AND HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''     ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('          AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
                         Sql.Add('          AND (OT_HOL_WK + OT_OVR_TM + OT_NGT_TM + OT_NORMAL + OT_TM1) > 0  ');
                         Sql.Add('          AND (HOLI_ALW + OT_ALW + NGT_ALW + NNGT_ALW + TVAC_WKALW) > 0     ');
                         Sql.Add('        GROUP BY ID, JOBTYPE_CD, JOBTYPE1_CD, NM, SSN,               ');
                         Sql.Add('                 POSRK_CD, NEW_PYSTEP, COST_UNT_CD )  A, CCDEPART B        ');
                         Sql.Add('        WHERE A.COST_UNT_CD *= B.DEPT_CD                                   ');
                         Sql.Add('        UNION                                                               ');
                         Sql.Add('        SELECT A.* , B.SERIALNO        SERIALNO   FROM                  ');
                         Sql.Add('        /*월별급여 Table에 없는 특근자*/                                    ');
                         Sql.Add('        ( SELECT  ''B''                 GB,                                 ');
                         Sql.Add('                                        ID,                                 ');
                         Sql.Add('                                        JOBTYPE_CD,                         ');
                         Sql.Add('                                        JOBTYPE1_CD,                        ');
                         Sql.Add('                                        NM,                                 ');
                         Sql.Add('                                        SSN,                                ');
                         Sql.Add('                                        POSRK_CD,                           ');
                         Sql.Add('                                        NEW_PYSTEP,                         ');
                         Sql.Add('                                        COST_UNT_CD,                        ');
                         Sql.Add('                SUM(OT_HOL_WK)          OT_HOL_WK,      /*휴일근무*/        ');
                         Sql.Add('                SUM(OT_OVR_TM)          OT_OVR_TM,      /*시간외근무*/      ');
                         Sql.Add('                SUM(OT_NGT_TM)          OT_NGT_TM,      /*야간근무*/        ');
                         Sql.Add('                SUM(OT_NORMAL)          OT_NORMAL,      /*통상야간근무*/    ');
                         Sql.Add('                SUM(OT_TM1)             OT_TM1,         /*명절근무*/        ');
                         Sql.Add('                0                       HOLI_ALW,                           ');
                         Sql.Add('                0                       OT_ALW,                             ');
                         Sql.Add('                0                       NGT_ALW,                            ');
                         Sql.Add('                0                       NNGT_ALW,                           ');
                         Sql.Add('                0                       TVAC_WKALW                          ');
                         Sql.Add('        FROM GBSALBCT                                                       ');
                         Sql.Add('        WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('          AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
                         Sql.Add('          AND (OT_HOL_WK + OT_OVR_TM + OT_NGT_TM + OT_NORMAL + OT_TM1) > 0  ');
                         Sql.Add('          AND ID NOT IN ( SELECT ID FROM GBMOSALT                           ');
                         Sql.Add('                            WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('                            AND PY_DT       = ' + '''' + Trim(sDate) + '''  ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('                            AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + ''' ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('                            AND PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('                            AND HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                         Sql.Add('                            AND (OT_HOL_WK + OT_OVR_TM + OT_NGT_TM + OT_NORMAL + OT_TM1) > 0   ');
                         Sql.Add('                            AND (HOLI_ALW + OT_ALW + NGT_ALW + NNGT_ALW + TVAC_WKALW) > 0    ) ');
                         Sql.Add('        GROUP BY ID, JOBTYPE_CD, JOBTYPE1_CD, NM, SSN,                                  ');
                         Sql.Add('                 POSRK_CD, NEW_PYSTEP, COST_UNT_CD ) A, CCDEPART B                             ');
                         Sql.Add('WHERE A.COST_UNT_CD *= B.DEPT_CD                                                              ');
                    end
                    else
                    begin
                    //#+----------------------------------------------------------------------------+
                    //#|      RPC Name        : gba_sel_GBMOSALT2540                                |
                    //#|      Description     : 월별급여테이블을 조회한다.(2540B 에서 필요함)       |
                    //#|                        특근수당 명세서                                     |
                    //#|      AUTHOR          : 모름/수정자 김대현                                  |
                    //#|      Relational Table: GBMOSALT                                            |
                    //#+----------------------------------------------------------------------------+
                         Sql.Add('  SELECT       ''A''                   GB,                            ');
                         Sql.Add('               A.ID                    ID,                            ');
                         Sql.Add('               A.JOBTYPE_CD            JOBTYPE_CD,                    ');
                         Sql.Add('               A.JOBTYPE1_CD           JOBTYPE1_CD,                   ');
                         Sql.Add('               A.NM                    NM,                            ');
                         Sql.Add('               A.SSN                   SSN,                           ');
                         Sql.Add('               A.POSRK_CD              POSRK_CD,                      ');
                         Sql.Add('               A.NEW_PYSTEP            NEW_PYSTEP,                    ');
                         Sql.Add('               A.COST_UNT_CD           COST_UNT_CD,                   ');
                         Sql.Add('               B.OT_HOL_WK             OT_HOL_WK,                     ');
                         Sql.Add('               B.OT_OVR_TM             OT_OVR_TM,                     ');
                         Sql.Add('               B.OT_NGT_TM             OT_NGT_TM,                     ');
                         Sql.Add('               B.OT_NORMAL             OT_NORMAL,                     ');
                         Sql.Add('               B.OT_TM1                OT_TM1,                        ');
                         Sql.Add('               B.HOLI_ALW              HOLI_ALW,                      ');
                         Sql.Add('               B.OT_ALW                OT_ALW,                        ');
                         Sql.Add('               B.NGT_ALW               NGT_ALW,                       ');
                         Sql.Add('               B.NNGT_ALW              NNGT_ALW,                      ');
                         Sql.Add('               B.TVAC_WKALW            TVAC_WKALW,                    ');
                         Sql.Add('               A.SERIALNO              SERIALNO                       ');
                         Sql.Add('    FROM   (/*조회일자중 최신의 개인 정보 가져오기*/                  ');
                         Sql.Add('            SELECT                                                    ');
                         Sql.Add('                    A.ID                    ID,                       ');
                         Sql.Add('                    MIN(A.JOBTYPE_CD)       JOBTYPE_CD,               ');
                         Sql.Add('                    MIN(A.JOBTYPE1_CD)      JOBTYPE1_CD,              ');
                         Sql.Add('                    MIN(A.NM)               NM,                       ');
                         Sql.Add('                    MIN(A.SSN)              SSN,                      ');
                         Sql.Add('                    MIN(A.POSRK_CD)         POSRK_CD,                 ');
                         Sql.Add('                    MIN(A.NEW_PYSTEP)       NEW_PYSTEP,               ');
                         Sql.Add('                    MIN(A.COST_UNT_CD)      COST_UNT_CD,              ');
                         Sql.Add('                    MIN(B.SERIALNO)         SERIALNO                  ');
                         Sql.Add('            FROM GBMOSALT A, CCDEPART B,                              ');
                         Sql.Add('                    ( /*조회일자중 최신의 급여 일자 가져오기*/        ');
                         Sql.Add('                     SELECT  ID, MAX(PY_DT) PY_DT FROM GBMOSALT       ');
                         Sql.Add('                     WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('                       AND PY_DT       LIKE  ' + '''' + Trim(sDate) + '%''  ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('                       AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD) ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('                       AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)      ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('                       AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)  ');
                         Sql.Add('                     GROUP BY ID ) C                                               ');
                         Sql.Add('            WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('              AND A.PY_DT      LIKE ' + '''' + Trim(sDate) + '%''             ');
                         Sql.Add('              AND A.ID         = C.ID                                              ');
                         Sql.Add('              AND A.PY_DT      = C.PY_DT                                           ');
                         Sql.Add('              AND B.DEPT_CD    =* A.COST_UNT_CD                                    ');
                         Sql.Add('            GROUP BY A.ID) A,                                                      ');
                         Sql.Add('            (  /*월별급여 TABLE에서 특근내역 가져오기*/                            ');
                         Sql.Add('              SELECT                                                               ');
                         Sql.Add('                                            ID,                                    ');
                         Sql.Add('                    SUM(OT_HOL_WK)          OT_HOL_WK,      /*휴일근무*/           ');
                         Sql.Add('                    SUM(OT_OVR_TM)          OT_OVR_TM,      /*시간외근무*/         ');
                         Sql.Add('                    SUM(OT_NGT_TM)          OT_NGT_TM,      /*야간근무*/           ');
                         Sql.Add('                    SUM(OT_NORMAL)          OT_NORMAL,      /*통상야간근무*/       ');
                         Sql.Add('                    SUM(OT_TM1)             OT_TM1,         /*명절근무*/           ');
                         Sql.Add('                    SUM(HOLI_ALW)           HOLI_ALW,       /*휴일근무     수당*/  ');  
                         Sql.Add('                    SUM(OT_ALW)             OT_ALW,         /*시간외근무   수당*/  ');
                         Sql.Add('                    SUM(NGT_ALW)            NGT_ALW,        /*야간근무     수당*/  ');
                         Sql.Add('                    SUM(NNGT_ALW)           NNGT_ALW,       /*통상야간근무 수당*/  ');
                         Sql.Add('                    SUM(TVAC_WKALW)         TVAC_WKALW      /*명절근무     수당*/  ');
                         Sql.Add('            FROM GBMOSALT                                                          ');
                         Sql.Add('            WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('              AND PY_DT       LIKE ' + '''' + Trim(sDate) + '%''             ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('              AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD) ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('              AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)               ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('              AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD)           ');
                         Sql.Add('            GROUP BY ID) B                                                         ');
                         Sql.Add('    WHERE A.ID = B.ID                                                              ');
                         Sql.Add('      AND (B.OT_HOL_WK + B.OT_OVR_TM + B.OT_NGT_TM + B.OT_NORMAL + B.OT_TM1) > 0   ');
                         Sql.Add('      AND (B.HOLI_ALW + B.OT_ALW + B.NGT_ALW + B.NNGT_ALW + B.TVAC_WKALW) > 0      ');
                    end;
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
               {출력순서를 지정함}
               //CDSet1.IndexFieldNames := 'GB;'+pn_Seq1.Hint+pn_Seq2.Hint
               //                   +pn_Seq3.Hint;

               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    Screen.Cursor := crArrow;
                    Exit;
               end;
          end;
     Finally
          Screen.Cursor := crArrow;
     end;

     {system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB2540R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     GB2540R.qrlb_Y_M.Caption := fnYYm(sDate);{공통모듈의 함수를 씀}
     GBDMS.CDSet_Sysdate.Active := False;
     Screen.Cursor := crArrow;

     {출력순서를 레포트에 보여주는 부분}
     GB2540R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                    + pn_Seq2.Caption+'  '
                                    + pn_Seq3.Caption;

     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB2540R.QuickRep1.Preview
     else
          GB2540R.QuickRep1.Print;

     GB2540R.Close;
end;

procedure TGB2540S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB2540S.cbx_Jobtype_CdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..3, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 3 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=4 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 3 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 2 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[3,1]:='';
        arr_Pn[3,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
end;

procedure TGB2540S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Cost_Unt_Cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_Unt_Cd.State   := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB2540S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2540S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,1,1,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB2540S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2540S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2540S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2540S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2540S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2540S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2540S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,1,1,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2540S.rg_Jobtype1Click(Sender: TObject);
begin
  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2540S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2540S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2540S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB2540S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;

end.
