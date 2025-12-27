unit GB2530T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Spin,
  DBCtrls, QuickRpt, Db, DBClient, ADODB, Excels, DBGrids, //sButtonControl, sCustomButton,
  RzPanel, RzRadGrp;
//starsock, Ftp, Psock,   

type
  TGB2530S = class(TForm)
    Panel1: TPanel;
    Label4: TLabel;
    dtp_Send_Dt: TDateTimePicker;
    Svdlg_File: TSaveDialog;
    Label3: TLabel;
    dtp_RealPay_Dt: TDateTimePicker;
    Panel2: TPanel;
    Panel3: TPanel;
    Label2: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    StatusBar1: TStatusBar;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    CDSet1: TADOQuery;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1KOR_NM: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1NETINCOM: TBCDField;
    Panel4: TPanel;
    RzPanel4: TRzPanel;
    rg_Print_Sel: TRzRadioGroup;
    Panel5: TPanel;
    RzGroupBox1: TRzGroupBox;
    Label45: TLabel;
    Label42: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    rg_Jobtype1: TRzRadioGroup;
    gbx_3301B: TRzGroupBox;
    Label1: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_New_Pystep: TCheckBox;
    cbx_Ssn: TCheckBox;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_2530R: TBitBtn;
    bbt_Exit: TBitBtn;
    bbt_FileSave: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_Exit1Click(Sender: TObject);
    procedure bbt_2530R1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_Cancel1Click(Sender: TObject);
    procedure bbt_FileSaveClick(Sender: TObject);
    procedure dtp_RealPay_DtChange(Sender: TObject);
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
    procedure rg_JobtypeClick(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SeqCaption, SeqName, Index_String : String;  {출력순서를 받기위한 변수}
    gJobtype    : String;  {직종 체크용 변수}
  public
    { Public declarations }
  end;

var
  GB2530S: TGB2530S;

implementation

uses GB2530B, GBDMT, mUtils, GB2531B,mPayList, GASPLHT, gba_p_06;

{$R *.DFM}

procedure TGB2530S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자와 전송일자에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  dtp_Send_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  dtp_RealPay_Dt.Date:= StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;

  dblcbx_Pycd.KeyValue := '1';
  dblcbx_Hospi_Cls.KeyValue := '1';

end;

procedure TGB2530S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2530S := nil;
  Action := caFree;
end;

procedure TGB2530S.bbt_Exit1Click(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;

procedure TGB2530S.bbt_2530R1Click(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
  {조회 일자 받아오기}
//     sDate := fnDateChk(0,mskYM,cbxList,CDSet_List);
//    sDate := fnGetDate_n(cbxList);
    sDate := fnGetDate_n(cbxList);
     if sDate = '' Then   exit;


     {직종판단함수 Call - mUtils}
     gJobtype := JobType1_3_NCheck(rg_JobType1.ItemIndex);

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          if rg_Print_Sel.ItemIndex = 0 then {은행구좌 입금 명세서 선택시}
          begin
               GB2530R := TGB2530R.Create(Application); {은행구좌 있는 사람들用}
               GB2530R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB2530R do
               begin
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        : gba_sel_GBMOSALT2530                                |
     //#|      Description     : 월별급여테이블을 조회한다.                          |
     //#|                        -GB2530B(은행구좌입금명세서)에서 필요함.            |
     //#|      Relational Table: GBMOSALT                                            |
     //#+----------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add('    SELECT          GB,                                               ');
                         Sql.Add('                    ID,                                               ');
                         Sql.Add('                    NM,                                               ');
                         Sql.Add('                    SSN,                                              ');
                         Sql.Add('                    JOBTYPE_CD,                                       ');
                         Sql.Add('                    JOBTYPE1_CD,                                      ');
                         Sql.Add('                    POSRK_CD,                                         ');
                         Sql.Add('                    NEW_PYSTEP,                                       ');
                         Sql.Add('                    OLD_PYSTEP,                                       ');
                         Sql.Add('                    CU_DUTY_CD,                                       ');
                         Sql.Add('                    COST_UNT_CD,                                      ');
                         Sql.Add('                    IN_HOSPI_DT,                                      ');
                         Sql.Add('                    PY_BNK_CD1,                                       ');
                         Sql.Add('                    PY_BOOK_1,                                        ');
                         Sql.Add('                    ONWTCH_MN,                                        ');
                         Sql.Add('                    PY_T_SUM,                                         ');
                         Sql.Add('                    NETINCOM                                          ');
                         Sql.Add('    FROM  (                                                           ');
                         Sql.Add('            SELECT                                                    ');
                         Sql.Add('                    ''A''                   GB,                       ');
                         Sql.Add('                    A.ID                    ID,                       ');
                         Sql.Add('                    A.NM                    NM,                       ');
                         Sql.Add('                    A.SSN                   SSN,                      ');
                         Sql.Add('                    A.JOBTYPE_CD            JOBTYPE_CD,               ');
                         Sql.Add('                    A.JOBTYPE1_CD           JOBTYPE1_CD,              ');
                         Sql.Add('                    A.POSRK_CD              POSRK_CD,                 ');
                         Sql.Add('                    A.NEW_PYSTEP            NEW_PYSTEP,               ');
                         Sql.Add('                    A.OLD_PYSTEP            OLD_PYSTEP,               ');
                         Sql.Add('                    A.CU_DUTY_CD            CU_DUTY_CD,               ');
                         Sql.Add('                    A.COST_UNT_CD           COST_UNT_CD,              ');
                         Sql.Add('                    A.IN_HOSPI_DT           IN_HOSPI_DT,              ');
                         Sql.Add('                    B.PY_BNK_CD1            PY_BNK_CD1,               ');
                         Sql.Add('                    B.PY_BOOK_1             PY_BOOK_1,                ');
                         Sql.Add('                    A.ONWTCH_MN             ONWTCH_MN,                ');
                         Sql.Add('                    A.PY_T_SUM              PY_T_SUM,                 ');
                         Sql.Add('                    A.NETINCOM              NETINCOM                  ');
                         Sql.Add('             FROM GBMOSALT A, GBSALBCT B                              ');
                         Sql.Add('            WHERE 1       =    1 ');
                         if Trim(sDate) <> '' then
                         Sql.Add('              AND A.PY_DT       = ' + '''' + Trim(sDate) + '''        ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('              AND A.PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''        ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('              AND A.HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''        ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('              AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''        ');
                         Sql.Add('              AND B.ID          = A.ID                                ');
                         Sql.Add('              AND ( B.PY_BNK_CD1 IS NOT NULL                          ');
                         Sql.Add('              AND B.PY_BOOK_1  IS NOT NULL )                          ');
                         Sql.Add('            UNION                                                     ');
                         Sql.Add('            /*은행구좌 불입금*/                                       ');
                         Sql.Add('            SELECT                                                    ');
                         Sql.Add('                    ''B''                   GB,                       ');
                         Sql.Add('                    A.ID                    ID,                       ');
                         Sql.Add('                    A.NM                    NM,                       ');
                         Sql.Add('                    A.SSN                   SSN,                      ');
                         Sql.Add('                    A.JOBTYPE_CD            JOBTYPE_CD,               ');
                         Sql.Add('                    A.JOBTYPE1_CD           JOBTYPE1_CD,              ');
                         Sql.Add('                    A.POSRK_CD              POSRK_CD,                 ');
                         Sql.Add('                    A.NEW_PYSTEP            NEW_PYSTEP,               ');
                         Sql.Add('                    A.OLD_PYSTEP            OLD_PYSTEP,               ');
                         Sql.Add('                    A.CU_DUTY_CD            CU_DUTY_CD,               ');
                         Sql.Add('                    A.COST_UNT_CD           COST_UNT_CD,              ');
                         Sql.Add('                    A.IN_HOSPI_DT           IN_HOSPI_DT,              ');
                         Sql.Add('                    B.PY_BNK_CD1            PY_BNK_CD1,               ');
                         Sql.Add('                    B.PY_BOOK_1             PY_BOOK_1,                ');
                         Sql.Add('                    A.ONWTCH_MN             ONWTCH_MN,                ');
                         Sql.Add('                    A.PY_T_SUM              PY_T_SUM,                 ');
                         Sql.Add('                    A.NETINCOM              NETINCOM                  ');
                         Sql.Add('             FROM GBMOSALT A, GBSALBCT B                              ');
                         Sql.Add('            WHERE 1   =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('              AND A.PY_DT       = ' + '''' + Trim(sDate) + '''        ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('              AND A.PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''        ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('              AND A.HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''        ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('              AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''        ');
                         Sql.Add('              AND B.ID          = A.ID                                ');
                         Sql.Add('              AND ( B.PY_BNK_CD1 IS NULL                              ');
                         Sql.Add('                  OR B.PY_BOOK_1  IS NULL)                            ');
                         Sql.Add('            UNION                                                     ');
                         Sql.Add('            /*당직비 은행구좌 입금*/                                  ');
                         Sql.Add('            SELECT                                                    ');
                         Sql.Add('                    ''A''                   GB,                       ');
                         Sql.Add('                    B.ID                    ID,                       ');
                         Sql.Add('                    B.NM                    NM,                       ');
                         Sql.Add('                    B.SSN                   SSN,                      ');
                         Sql.Add('                    B.JOBTYPE_CD            JOBTYPE_CD,               ');
                         Sql.Add('                    B.JOBTYPE1_CD           JOBTYPE1_CD,              ');
                         Sql.Add('                    B.POSRK_CD              POSRK_CD,                 ');
                         Sql.Add('                    B.NEW_PYSTEP            NEW_PYSTEP,               ');
                         Sql.Add('                    B.OLD_PYSTEP            OLD_PYSTEP,               ');
                         Sql.Add('                    B.CU_DUTY_CD            CU_DUTY_CD,               ');
                         Sql.Add('                    B.COST_UNT_CD           COST_UNT_CD,              ');
                         Sql.Add('                    B.IN_HOSPI_DT           IN_HOSPI_DT,              ');
                         Sql.Add('                    B.PY_BNK_CD1            PY_BNK_CD1,               ');
                         Sql.Add('                    B.PY_BOOK_1             PY_BOOK_1,                ');
                         Sql.Add('                    (C.ITM_MN * A.ONWATCH1 +                          ');
                         Sql.Add('                     D.ITM_MN * A.ONWATCH2) ONWATCH,                  ');
                         Sql.Add('                    0                       PY_T_SUM,                 ');
                         Sql.Add('                    0                       NETINCOM                  ');
                         Sql.Add('            FROM GBSALBCT B, GBPYNMMT C, GBPYNMMT D,                  ');
                         Sql.Add('                    (/*당직비 Table과 월별급여 Table을 비교 하여 당직비에는 있지만   ');
                         Sql.Add('                       월별급여에는 없는 사람을 가져오기*/             ');
                         Sql.Add('                    SELECT ID, ONWATCH1, ONWATCH2 FROM GBONWATT        ');
                         Sql.Add('                    WHERE 1   =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('                      AND YR_MON = SUBSTRING(' + '''' + Trim(sDate) + ''' ,1,6)       ');
                         Sql.Add('                      AND ID NOT IN ( SELECT ID FROM GBMOSALT           ');
                         if Trim(sDate) <> '' then
                         Sql.Add('                                       WHERE PY_DT = ' + '''' + Trim(sDate) + ''' ');
                         Sql.Add('                                    )) A ');
                         Sql.Add('            WHERE B.ID = A.ID                                          ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('              AND B.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''        ');
                         Sql.Add('              AND ( B.PY_BNK_CD1 IS NOT NULL                           ');
                         Sql.Add('                    AND B.PY_BOOK_1 IS NOT NULL )                      ');
                         Sql.Add('              AND C.ITM_LAR_CD = ''EG''  /* 일직,숙직비 코드가 바뀌면 수정해야 함. */ ');
                         Sql.Add('              AND C.ITM_SMA_CD = ''IL''                                  ');
                         Sql.Add('              AND D.ITM_LAR_CD = ''EG''                                  ');
                         Sql.Add('              AND D.ITM_SMA_CD = ''SUK''                                 ');
                         Sql.Add('            UNION                                                      ');
                         Sql.Add('            /*당직비 은행구좌 불입금*/                                 ');
                         Sql.Add('            SELECT                                                     ');
                         Sql.Add('                    ''BB''                  GB,                        ');
                         Sql.Add('                    B.ID                    ID,                        ');
                         Sql.Add('                    B.NM                    NM,                        ');
                         Sql.Add('                    B.SSN                   SSN,                       ');
                         Sql.Add('                    B.JOBTYPE_CD            JOBTYPE_CD,                ');
                         Sql.Add('                    B.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                         Sql.Add('                    B.POSRK_CD              POSRK_CD,                  ');
                         Sql.Add('                    B.NEW_PYSTEP            NEW_PYSTEP,                ');
                         Sql.Add('                    B.OLD_PYSTEP            OLD_PYSTEP,                ');
                         Sql.Add('                    B.CU_DUTY_CD            CU_DUTY_CD,                ');
                         Sql.Add('                    B.COST_UNT_CD           COST_UNT_CD,               ');
                         Sql.Add('                    B.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                         Sql.Add('                    B.PY_BNK_CD1            PY_BNK_CD1,                ');
                         Sql.Add('                    B.PY_BOOK_1             PY_BOOK_1,                 ');
                         Sql.Add('                    (C.ITM_MN * A.ONWATCH1 +                           ');
                         Sql.Add('                     D.ITM_MN * A.ONWATCH2) ONWATCH,                   ');
                         Sql.Add('                    0                       PY_T_SUM,                  ');
                         Sql.Add('                    0                       NETINCOM                   ');
                         Sql.Add('            FROM GBSALBCT B, GBPYNMMT C, GBPYNMMT D,                   ');
                         Sql.Add('                    (/*당직비 Table과 월별급여 Table을 비교 하여 당직비에는 있지만  ');
                         Sql.Add('                       월별급여에는 없는 사람을 가져오기*/              ');
                         Sql.Add('                    SELECT  ID, ONWATCH1, ONWATCH2 FROM GBONWATT        ');
                         Sql.Add('                    WHERE 1    =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add('                      AND YR_MON = SUBSTRING(' + '''' + Trim(sDate) + ''' ,1,6)        ');
                         Sql.Add('                      AND ID NOT IN ( SELECT ID FROM GBMOSALT            ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('                                      WHERE PY_DT = ' + '''' + Trim(sDate) + ''' ');
                         Sql.Add('                                    )) A    ');
                         Sql.Add('            WHERE B.ID = A.ID                                           ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('              AND B.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''        ');
                         Sql.Add('              AND ( B.PY_BNK_CD1 IS NULL                                ');
                         Sql.Add('                    OR B.PY_BOOK_1 IS NULL)                             ');
                         Sql.Add('              AND C.ITM_LAR_CD = ''EG''  /* 일직,숙직비 코드가 바뀌면 수정해야 함. */  ');
                         Sql.Add('              AND C.ITM_SMA_CD = ''IL''                                 ');
                         Sql.Add('              AND D.ITM_LAR_CD = ''EG''                                 ');
                         Sql.Add('              AND D.ITM_SMA_CD = ''SUK'') A                             ');
                         Sql.Add('    WHERE (ONWTCH_MN + NETINCOM > 0 )                                   ');
                         if Trim(Index_String) <> '' then
                         Sql.Add('    ORDER BY GB, PY_BNK_CD1, ' + Index_String  );
                         Memo1.Text := '';
                         Memo1.Text := Sql.Text;
                         Open;

                    end;

                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Exit;
                    end;
               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB2530R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GB2530R.qrlb_Y_M.Caption := Copy(sDate,1,4) + '년 ' +
                                           Copy(sDate,5,2) + '월 ' +
                                           Copy(sDate,7,2) + '일';
               GBDMS.CDSet_Sysdate.Active := False;

               {출력순서를 레포트에 보여주는 부분}
               GB2530R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                              + pn_Seq2.Caption+'  '
                                              + pn_Seq3.Caption;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
               begin
                    //      Application.ProcessMessages;
                    GB2530R.QuickRep1.Preview;
               end
               else
                    GB2530R.QuickRep1.Print;

               GB2530R.Close;
          end
          else {은행구좌 불입 명세서 선택시}
          begin
               GB2531R := TGB2531R.Create(Application); {은행구좌 없는 사람들用}
               GB2531R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB2531R do
               begin
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        : gba_sel_GBMOSALT2531                                |
     //#|      Description     : 월별급여테이블을 조회한다.                          |
     //#|                        -GB2531B(은행구좌불입명세서)에서 필요함.            |
     //#|      Relational Table: GBMOSALT                                            |
     //#+----------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add( '   SELECT          ID,                                               ');
                         Sql.Add( '                   NM,                                               ');
                         Sql.Add( '                   SSN,                                              ');
                         Sql.Add( '                   JOBTYPE_CD,                                       ');
                         Sql.Add( '                   JOBTYPE1_CD,                                      ');
                         Sql.Add( '                   POSRK_CD,                                         ');
                         Sql.Add( '                   NEW_PYSTEP,                                       ');
                         Sql.Add( '                   OLD_PYSTEP,                                       ');
                         Sql.Add( '                   CU_DUTY_CD,                                       ');
                         Sql.Add( '                   COST_UNT_CD,                                      ');
                         Sql.Add( '                   IN_HOSPI_DT,                                      ');
                         Sql.Add( '                   PY_BNK_CD1,                                       ');
                         Sql.Add( '                   PY_BOOK_1,                                        ');
                         Sql.Add( '                   ONWTCH_MN,                                        ');
                         Sql.Add( '                   PY_T_SUM,                                         ');
                         Sql.Add( '                   NETINCOM                                          ');
                         Sql.Add( '   FROM    (/*은행구좌 불입금*/                                      ');
                         Sql.Add( '           SELECT                                                    ');
                         Sql.Add( '                   A.ID                    ID,                       ');
                         Sql.Add( '                   A.NM                    NM,                       ');
                         Sql.Add( '                   A.SSN                   SSN,                      ');
                         Sql.Add( '                   A.JOBTYPE_CD            JOBTYPE_CD,               ');
                         Sql.Add( '                   A.JOBTYPE1_CD           JOBTYPE1_CD,              ');
                         Sql.Add( '                   A.POSRK_CD              POSRK_CD,                 ');
                         Sql.Add( '                   A.NEW_PYSTEP            NEW_PYSTEP,               ');
                         Sql.Add( '                   A.OLD_PYSTEP            OLD_PYSTEP,               ');
                         Sql.Add( '                   A.CU_DUTY_CD            CU_DUTY_CD,               ');
                         Sql.Add( '                   A.COST_UNT_CD           COST_UNT_CD,              ');
                         Sql.Add( '                   A.IN_HOSPI_DT           IN_HOSPI_DT,              ');
                         Sql.Add( '                   B.PY_BNK_CD1            PY_BNK_CD1,               ');
                         Sql.Add( '                   B.PY_BOOK_1             PY_BOOK_1,                ');
                         Sql.Add( '                   A.ONWTCH_MN             ONWTCH_MN,                ');
                         Sql.Add( '                   A.PY_T_SUM              PY_T_SUM,                 ');
                         Sql.Add( '                   A.NETINCOM              NETINCOM                  ');
                         Sql.Add( '            FROM GBMOSALT A, GBSALBCT B                              ');
                         Sql.Add( '           WHERE 1   =    1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add( '             AND A.PY_DT       = ' + '''' + Trim(sDate) + '''        ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add( '             AND A.PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add( '             AND A.HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add( '             AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''  ');
                         Sql.Add( '             AND B.ID = A.ID                                         ');
                         Sql.Add( '             AND ( B.PY_BNK_CD1 IS NULL                              ');
                         Sql.Add( '                   OR B.PY_BOOK_1  IS NULL)                          ');
                         Sql.Add( '           UNION                                                     ');
                         Sql.Add( '           /*당직비 은행구좌 불입금*/                                ');
                         Sql.Add( '           SELECT                                                    ');
                         Sql.Add( '                   B.ID                    ID,                       ');
                         Sql.Add( '                   B.NM                    NM,                       ');
                         Sql.Add( '                   B.SSN                   SSN,                      ');
                         Sql.Add( '                   B.JOBTYPE_CD            JOBTYPE_CD,               ');
                         Sql.Add( '                   B.JOBTYPE1_CD           JOBTYPE1_CD,              ');
                         Sql.Add( '                   B.POSRK_CD              POSRK_CD,                 ');
                         Sql.Add( '                   B.NEW_PYSTEP            NEW_PYSTEP,               ');
                         Sql.Add( '                   B.OLD_PYSTEP            OLD_PYSTEP,               ');
                         Sql.Add( '                   B.CU_DUTY_CD            CU_DUTY_CD,               ');
                         Sql.Add( '                   B.COST_UNT_CD           COST_UNT_CD,              ');
                         Sql.Add( '                   B.IN_HOSPI_DT           IN_HOSPI_DT,              ');
                         Sql.Add( '                   B.PY_BNK_CD1            PY_BNK_CD1,               ');
                         Sql.Add( '                   B.PY_BOOK_1             PY_BOOK_1,                ');
                         Sql.Add( '                   (C.ITM_MN * A.ONWATCH1 +                          ');
                         Sql.Add( '                    D.ITM_MN * A.ONWATCH2) ONWATCH,                  ');
                         Sql.Add( '                   0                       PY_T_SUM,                 ');
                         Sql.Add( '                   0                       NETINCOM                  ');
                         Sql.Add( '           FROM GBSALBCT B, GBPYNMMT C, GBPYNMMT D,                  ');
                         Sql.Add( '                   (/*당직비 Table과 월별급여 Table을 비교 하여 당직비에는 있지만 ');
                         Sql.Add( '                      월별급여에는 없는 사람을 가져오기*/            ');
                         Sql.Add( '                   SELECT   ID,  ONWATCH1,  ONWATCH2  FROM GBONWATT  ');
                         Sql.Add( '                   WHERE 1   =   1  ');
                         if Trim(sDate) <> '' then
                         Sql.Add( '                     AND YR_MON = SUBSTRING(' + '''' + Trim(sDate) + '''  ,1,6)      ');
                         Sql.Add( '                     AND ID NOT IN ( SELECT  ID  FROM GBMOSALT        ');
                         if Trim(sDate) <> '' then
                         Sql.Add( '                                     WHERE PY_DT = ' + '''' + Trim(sDate) + ''' ');
                         Sql.Add( '                                     ) ) A  ');
                         Sql.Add( '           WHERE B.ID = A.ID                                         ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add( '             AND B.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''        ');
                         Sql.Add( '             AND ( B.PY_BNK_CD1 IS NULL                              ');
                         Sql.Add( '                   OR B.PY_BOOK_1 IS NULL)                           ');
                         Sql.Add( '             AND C.ITM_LAR_CD = ''EG''  /* 일직,숙직비 코드가 바뀌면 수정해야 함. */  ');
                         Sql.Add( '             AND C.ITM_SMA_CD = ''IL''                               ');
                         Sql.Add( '             AND D.ITM_LAR_CD = ''EG''                               ');
                         Sql.Add( '             AND D.ITM_SMA_CD = ''SUK'') A                           ');
                         Sql.Add( '   WHERE (ONWTCH_MN + NETINCOM > 0 )                                 ');
                         if Trim(Index_String) <> '' then
                         Sql.Add( '   ORDER BY ' + Index_String  );
                         Memo1.Text := '';
                         Memo1.Text := Sql.Text;
                         Open;
                    end;
                    //EP1.SELECTRPC.Params.ParamByName('PY_DT_i').value := sDate;
                    //EP1.SELECTRPC.Params.ParamByName('PY_CD_i').value := dblcbx_Pycd.KeyValue;
                    //EP1.SELECTRPC.Params.ParamByName('HOSPI_CLS_i').value := dblcbx_Hospi_Cls.KeyValue;
                    //EP1.SELECTRPC.Params.ParamByName('JOBTYPE1_CD_i').value := gJobtype;
                    //{출력순서를 지정함}
                    //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
                    //                          +pn_Seq3.Hint;

                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Exit;
                    end;
               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB2531R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GB2531R.qrlb_Y_M.Caption := Copy(sDate,1,4) + '년 ' +
                                           Copy(sDate,5,2) + '월 ' +
                                           Copy(sDate,7,2) + '일';
               GBDMS.CDSet_Sysdate.Active := False;

               {출력순서를 레포트에 보여주는 부분}
               GB2531R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                              + pn_Seq2.Caption+'  '
                                              + pn_Seq3.Caption;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB2531R.QuickRep1.Preview
               else
                    GB2531R.QuickRep1.Print;

               GB2531R.Close;
          end;
     finally
               GASPLHS.Hide;
               GASPLHS.Free;
     end;
end;

procedure TGB2530S.cbx_Jobtype_CdClick(Sender: TObject);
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

  Index_String := '';
  for i :=1 to 3 do
  begin
          if  (i < 3 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;  
end;

procedure TGB2530S.bbt_Cancel1Click(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;   {직    종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB2530S.dtp_RealPay_DtChange(Sender: TObject);
begin
  dtp_Send_Dt.Date := dtp_RealPay_Dt.Date - 1 ;

  if DayOfWeek(dtp_Send_Dt.Date) = 1 then {전송일자가 일요일이면 토요일로}
    dtp_Send_Dt.Date := dtp_Send_Dt.Date - 1 ;
end;

procedure TGB2530S.bbt_FileSaveClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
  sDate,gJobtype : String;
begin
//     sDate := fnDateChk(0,mskYM,cbxList,CDSet_List);
    sDate := fnGetDate_n(cbxList);
     if sDate = '' Then   exit;
     gJobtype := JobType1_3_NCheck(rg_JobType1.ItemIndex);

  try
    Screen.Cursor := crHourGlass;
    Application.ProcessMessages;

    sysDelay(1);

    with CDSet1 do
    begin
      Sql.Clear;
//      Sql.Add('SELECT A.NM,A.SSN,C.KOR_NM,B.PY_BOOK_1,NETINCOM FROM GBMOSALT A, (SELECT SMAGRP_CD,KOR_NM FROM GBCCODET WHERE LARGRP_CD = ''C'') C');
//      Sql.Add('SELECT C.KOR_NM, B.PY_BOOK_1, A.NM, NETINCOM, A.SSN FROM GBMOSALT A, (SELECT SMAGRP_CD,KOR_NM FROM GBCCODET WHERE LARGRP_CD = ''C'') C');
      // 2008-02-18 은행 입금파일 데이터 생성시 은행 계좌에 "-" 표시를 없애 달라는 신한은행의 요청.
      Sql.Add('SELECT C.KOR_NM, str_replace(B.PY_BOOK_1, "-", null) PY_BOOK_1, A.NM, NETINCOM, A.SSN ');
      Sql.Add('  FROM GBMOSALT A, (SELECT SMAGRP_CD,KOR_NM FROM GBCCODET WHERE LARGRP_CD = ''C'') C');
      // Modify 2006-11-24 신정선 요구사항 신한은행 합병으로 인한 은행 입금파일 엑셀 형식 변경
      Sql.Add(', GBSALBCT B ');
      Sql.Add('WHERE 1 = 1');
      Sql.Add('AND A.ID = B.ID  ');
      Sql.Add('AND LTRIM(RTRIM(B.PY_BNK_CD1)) = LTRIM(RTRIM(C.SMAGRP_CD))');
      if Trim(sDate) <> '' then
      Sql.Add('AND A.PY_DT       = ' + '''' + Trim(sDate) + '''        ');
      if Trim(gJobtype) <> '' then
      Sql.Add('AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''        ');
      Memo1.Text := Sql.Text;
      Open;
      if RecordCount > 0 then
      CDSToExcel(CDSet1);
    end;
  finally
    Screen.Cursor := crDefault;
  end;


end;

procedure TGB2530S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

//    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
//    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
    {입금일자를 선택한 일자로 바꿔줌}
//    dtp_RealPay_Dt.Date := StrToDate2(CDSet_List.FieldByName('PY_DT').Value);
    dtp_RealPay_Dt.Date := StrToDate2(fnGetDate_n(cbxList));
    dtp_RealPay_DtChange(Sender);
  end;
end;

procedure TGB2530S.cbxListEnter(Sender: TObject);
begin
   prPayList_n(0,1,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB2530S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2530S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2530S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2530S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2530S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2530S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2530S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList_n(1,1,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2530S.rg_JobtypeClick(Sender: TObject);
begin
  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) Then
    begin
       prPayList_n(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
       cbxList.ItemIndex := -1;
    end;
end;

procedure TGB2530S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn_n(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2530S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn_n(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2530S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB2530S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.

