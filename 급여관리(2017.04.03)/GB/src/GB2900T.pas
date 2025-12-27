unit GB2900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Db,
  DBCtrls, DBGrids, Spin, Qrctrls, ADODB;

type
  TGB2900S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    ed_Comment: TEdit;
    Label2: TLabel;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    rg_Jobtype1: TRadioGroup;
    cbxMsg: TComboBox;
    CDSet_List: TADOQuery;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    Label4: TLabel;
    rg_Print_File: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    rg_PayGB: TRadioGroup;
    Memo1: TMemo;
    CDSet1: TADOQuery;
    Memo2: TMemo;
    Timer1: TTimer;
    Timer2: TTimer;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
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
    procedure cbxMsgChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure SmtpClientRequestDone(Sender: TObject; RqType: TSmtpRequest;
      ErrorCode: Word);
    procedure Timer1Timer(Sender: TObject);
    procedure SmtpClientGetData(Sender: TObject; LineNum: Integer;
      MsgLine: Pointer; MaxLen: Integer; var More: Boolean);
    procedure Timer2Timer(Sender: TObject);
  private
    { Private declarations }
    fp             : TextFile  ;    
    SeqCaption, SeqName,Index_String,HemlPath : String;  {출력순서를 받기위한 변수}
    gJobtype,OldHemlString : String;  {급여지급처리 직종을 위한 변수}
    procedure CreateHtmlFile(AQuery : TADOQuery;HemlPath,PYMONTH : String);
    procedure MailSending_Procedure;
  public
    { Public declarations }
    FAllInOneFlag : Boolean;
    sField:String;
    //HostName,FromName,ToName,UserName,Password,CcString,BccString,SubjectString,SignString,PortString : String;
    procedure BuildRcptList;
  end;

var
  GB2900S: TGB2900S;

implementation

uses mUtils, GBDMT, mPayList, PGAMAIN, GASPLHT;

const
  HostName      = 'smtp.dreamwiz.com';
  FromName      = 'blue0222nr@empal.com';
  ToName        = 'blue0222nr@empal.com';
  UserName      = 'blue0222nr';
  Password      = 'tmdghks';
  CcString      = '';
  BccString     = '';
  PortString    = '25' ;
  SubjectString = '급여대장입니다.';
  SignString    = '';

{$R *.DFM}


procedure TGB2900S.BuildRcptList;
var
    Buf : String;
    I   : Integer;
begin
    SmtpClient.RcptName.Clear;
    // Recipient list is the sum of To, Cc and Bcc fields
    Buf := '';
    if Length(Trim(ToName)) > 0 then
        Buf := Trim(ToName);
    if Length(Trim(CcString)) > 0 then
        Buf := Buf + ';' + Trim(CcString);
    if Length(Trim(BccString)) > 0 then
        Buf := Buf + ';' + Trim(BccString);
    if (Length(Buf) > 0) and (Buf[1] = ';') then
        Buf := Trim(Copy(Buf, 2, Length(Buf)));
    while TRUE do begin
        I := Pos(';', Buf);
        if I <= 0 then begin
            SmtpClient.RcptName.Add(Trim(Buf));
            break;
        end
        else begin
            SmtpClient.RcptName.Add(Trim(Copy(Buf, 1, I - 1)));
            Delete(Buf, 1, I);
        end;
    end;
end;


procedure TGB2900S.FormShow(Sender: TObject);
begin
  Timer1.Enabled := True;
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;

  // 책임회계단위 추가
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;

  cbxMsg.ItemIndex := 0;
  OldHemlString := Memo2.Text;
end;

procedure TGB2900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2900S := nil;
  Action := caFree;
end;

procedure TGB2900S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;

procedure TGB2900S.bbt_PrintClick(Sender: TObject);
var
  sDate, sNorestY:string;
  CPath,Htmlpath,HemlString : String;
begin
     {조회 일자 받아오기}
    sDate := fnDateChk(0,mskYM,cbxList,CDSet_List);
    if sDate = '' Then     exit;

    CPath := GetCurrentDir();

    Htmlpath := CPath + '\Html';
    if not DirectoryExists(Htmlpath) then
    begin
      if not CreateDir(Htmlpath) then
      raise Exception.Create('Cannot create ' + Htmlpath);
    end;


    Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          {직종판단함수 Call - mUtils}
          gJobtype := JobType1_3Check(rg_JobType1.ItemIndex);
          // 연월차 연도
          sNorestY := IntToStr(StrToInt(Copy(sDate,1,4)) - 1);

          if rg_Print_File.ItemIndex = 0 then {월별급여를 선택했을 시}
          begin
            if gJobtype = '1' then {일반직을 선택했을 시}
            begin
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        : gba_sel_GBMOSALT2520                                |
          //#|      Description     : 급여개인봉투 출력                                   |
          //#|      Relational Table: GBMOSALT                                            |
          //#|      AUTHOR          : 야정호/수정자 김대현                                |
          //#+----------------------------------------------------------------------------+
                with CDSet1 do
                begin
                       Sql.Clear;
                       Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                       Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                       Sql.Add('                   /*개인번호*/                    C.EMAIL_ADDR            EMAIL_ADDR,     ');
                       Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                       Sql.Add('                   /*직종코드*/                    D.JOBTYPE_NAME          JOBTYPE_NAME,     ');
                       Sql.Add('                   /*직종코드*/                    B.DEPT_NM               DEPT_NM,        ');
                       Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                       Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                       Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                       Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                       Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                       Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                       Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                       Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                       Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                       Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                       Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                       Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                       Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                       Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                       Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                       Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                       Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                       Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                       Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                       Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                       Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                       Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                       Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                       Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                       Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                       Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                       Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                       Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                       Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                       Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                       Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                       Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                       Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                       Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                       Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                       Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                       Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                       Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                       Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                       Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                       Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                       Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                       Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                       Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                       Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                       Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                       Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                       Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                       Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                       Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                       Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                       Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                       Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                       Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                       Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                       Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                       Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                       Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                       Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                       Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                       Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                       Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                       Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                       Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                       Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                       Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                       Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                       Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                       Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                       Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                       Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                       Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                       Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                       Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                       Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                       Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                       Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                       Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                       Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                       Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                       Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                       Sql.Add('                                                                    THEN 5000              ');
                       Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                       Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                       Sql.Add('                                                                    THEN 10000             ');
                       Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                       Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                       Sql.Add('                                                                    THEN 10000             ');
                       Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                       Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                       Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                       Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                       Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                       Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                       Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                       Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                       Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                       Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                       Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                       Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                       Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                       Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                       Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                       Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                       Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                       Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                       Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                       Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                       Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                       Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                       Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                       Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                       Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                       Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                       Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                       Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                       Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                       Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                       Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                       Sql.Add('     FROM GBMOSALT A, CCDEPART B, GAINSAMT C , GAINSAMT_VIEW D                             ');
                       Sql.Add('    WHERE 1    =    1  ');
                       if Trim(sDate) <> '' then
                       Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                       if Trim(dblcbx_Pycd.Text) <> '' then
                       Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                       if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                       Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                       if Trim(gJobtype) <> '' then
                       Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                       Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                       Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                       Sql.Add('      AND A.ID *= C.ID  ');
                       Sql.Add('      AND A.ID *= D.ID  ');
                       if Trim(Index_String) <> '' then
                       Sql.Add('    ORDER BY ' + Index_String );
                       Memo1.Text := '';
                       Memo1.Text := Sql.Text;
                       Open;
                end;
                if CDSet1.RecordCount < 1 then
                begin
                  ShowMessage('자료가 없습니다.');
                  Exit;
                end;
                CreateHtmlFile(CDSet1,Htmlpath,Copy(sDate,1,4) + '년 ' + IntToStr(StrToInt(Copy(sDate,5,2))));

            end
            else if gJobtype = '2' then {전공의를 선택하면}
            begin
                     with CDSet1 do
                     begin
                            Sql.Clear;
                            Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                            Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                            Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                            Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                            Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                            Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                            Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                            Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                            Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                            Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                            Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                            Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                            Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                            Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                            Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                            Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                            Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                            Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                            Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                            Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                            Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                            Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                            Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                            Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                            Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                            Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                            Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                            Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                            Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                            Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                            Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                            Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                            Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                            Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                            Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                            Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                            Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                            Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                            Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                            Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                            Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                            Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                            Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                            Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                            Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                            Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                            Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                            Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                            Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                            Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                            Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                            Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                            Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                            Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                            Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                            Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                            Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                            Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                            Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                            Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                            Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                            Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                            Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                            Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                            Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                            Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                            Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                            Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                            Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                            Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                            Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                            Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                            Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                            Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                            Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                            Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                            Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                            Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                            Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                            Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                            Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                            Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                            Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                            Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 5000              ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                            Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 10000             ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                            Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 10000             ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                            Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                            Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                            Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                            Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                            Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                            Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                            Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                            Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                            Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                            Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                            Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                            Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                            Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                            Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                            Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                            Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                            Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                            Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                            Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                            Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                            Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                            Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                            Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                            Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                            Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                            Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                            Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                            Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                            Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                            Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                            Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                            Sql.Add('    WHERE 1    =    1  ');
                            if Trim(sDate) <> '' then
                            Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                            Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                            if Trim(gJobtype) <> '' then
                            Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                            Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                            Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                            if Trim(Index_String) <> '' then
                            Sql.Add('    ORDER BY ' + Index_String );
                            Memo1.Text := '';
                            Memo1.Text := Sql.Text;
                            Open;
                     end;
                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Exit;
                    end;
                    CDSet1.First;
                    While Not CDSet1.Eof do
                    begin
                    end;
            end
            else if gJobtype = '3' then {교수직을 선택하면}
            begin
                     with CDSet1 do
                     begin
                            Sql.Clear;
                            Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                            Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                            Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                            Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                            Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                            Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                            Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                            Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                            Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                            Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                            Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                            Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                            Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                            Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                            Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                            Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                            Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                            Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                            Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                            Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                            Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                            Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                            Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                            Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                            Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                            Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                            Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                            Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                            Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                            Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                            Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                            Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                            Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                            Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                            Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                            Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                            Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                            Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                            Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                            Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                            Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                            Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                            Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                            Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                            Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                            Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                            Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                            Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                            Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                            Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                            Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                            Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                            Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                            Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                            Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                            Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                            Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                            Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                            Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                            Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                            Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                            Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                            Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                            Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                            Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                            Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                            Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                            Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                            Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                            Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                            Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                            Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                            Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                            Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                            Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                            Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                            Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                            Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                            Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                            Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                            Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                            Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                            Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                            Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 5000              ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                            Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 10000             ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                            Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 10000             ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                            Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                            Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                            Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                            Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                            Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                            Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                            Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                            Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                            Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                            Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                            Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                            Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                            Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                            Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                            Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                            Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                            Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                            Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                            Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                            Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                            Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                            Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                            Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                            Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                            Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                            Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                            Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                            Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                            Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                            Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                            Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                            Sql.Add('    WHERE 1    =    1  ');
                            if Trim(sDate) <> '' then
                            Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                            Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                            if Trim(gJobtype) <> '' then
                            Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                            Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                            Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                            if Trim(Index_String) <> '' then
                            Sql.Add('    ORDER BY ' + Index_String );
                            Memo1.Text := '';
                            Memo1.Text := Sql.Text;
                            Open;
                     end;
                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Exit;
                    end;
            end
            else {시간제를 선택했을 시}
            begin
                     with CDSet1 do
                     begin
                            Sql.Clear;
                            Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                            Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                            Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                            Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                            Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                            Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                            Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                            Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                            Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                            Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                            Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                            Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                            Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                            Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                            Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                            Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                            Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                            Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                            Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                            Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                            Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                            Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                            Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                            Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                            Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                            Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                            Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                            Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                            Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                            Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                            Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                            Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                            Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                            Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                            Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                            Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                            Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                            Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                            Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                            Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                            Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                            Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                            Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                            Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                            Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                            Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                            Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                            Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                            Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                            Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                            Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                            Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                            Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                            Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                            Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                            Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                            Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                            Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                            Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                            Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                            Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                            Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                            Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                            Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                            Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                            Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                            Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                            Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                            Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                            Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                            Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                            Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                            Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                            Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                            Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                            Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                            Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                            Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                            Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                            Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                            Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                            Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                            Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                            Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 5000              ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                            Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 10000             ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                            Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                            Sql.Add('                                                                    THEN 10000             ');
                            Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                            Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                            Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                            Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                            Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                            Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                            Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                            Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                            Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                            Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                            Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                            Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                            Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                            Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                            Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                            Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                            Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                            Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                            Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                            Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                            Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                            Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                            Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                            Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                            Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                            Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                            Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                            Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                            Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                            Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                            Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                            Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                            Sql.Add('    WHERE 1    =    1  ');
                            if Trim(sDate) <> '' then
                            Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                            Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                            if Trim(gJobtype) <> '' then
                            Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                            Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                            Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                            if Trim(Index_String) <> '' then
                            Sql.Add('    ORDER BY ' + Index_String );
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
          end
          else  {소급화일을 선택한 경우}
          begin
            ShowMessage('소급파일은 미완');
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
          if DirectoryExists(Htmlpath) then
          begin
            //MinDeleteFile(Htmlpath,True);
          end;
     End;
end;

procedure TGB2900S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2900S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,1,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB2900S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2900S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2900S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,1,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2900S.rg_Jobtype1Click(Sender: TObject);
begin
  // 교수직은 급역 구분(연월차)를 사용하지 않는다
  if rg_Jobtype1.ItemIndex = 2 Then
  begin
    rg_PayGB.ItemIndex := 0;
    rg_PayGB.Enabled := False;
  end
  else
    rg_PayGB.Enabled := True;

  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2900S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2900S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2900S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2900S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2900S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2900S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2900S.cbxMsgChange(Sender: TObject);
begin
  case cbxMsg.ItemIndex of
    0 : sField := '';            {전체}
    1 : sField := 'BNS';         {상여금}
    2 : sField := 'SPC_BNS';     {특별상여금}
    3 : sField := 'PTRAIN_MN';   {체력단련비}
    4 : sField := 'ATT_ALW';     {정근수당}
    5 : sField := 'INCNTIV';     {성과급}
    6 : sField := 'NOREST_ALW';  {연월차수당}
    7 : sField := 'TVAC_BON';    {명절휴가비}
  end;
end;

procedure TGB2900S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
  SmtpClient.Quit;
end;

procedure TGB2900S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then
          begin
            Memo1.Visible := False;
            Memo2.Visible := False;
          end
          else
          begin
            Memo1.Visible := True;
            Memo2.Visible := True;
          end;
     end;
end;



procedure TGB2900S.CreateHtmlFile(AQuery : TADOQuery;HemlPath,PYMONTH : String);
var
  HemlString,HtmlString1,SendMail_File : String;
  File_Message_String : String;
begin
    Memo1.Lines.Clear;
    AQuery.First;
    While Not AQuery.Eof do
    begin
        Memo2.Text :=  '';
        SendMail_File := '';
        Memo2.Text := OldHemlString;
        //memo2.Text := StringReplace(sString,'0','aaaa', [rfIgnoreCase	]);
        Memo2.Text := StringReplace(Memo2.text,'ATITLE<',PYMONTH + '월 급여 지급명세서' + '<'  , [rfIgnoreCase	]);  //title 변경
        Memo2.Text := StringReplace(Memo2.text,'ANUMBER',f_SpaceFillString2(15,Trim(AQuery.FieldByName('ID').AsString)) , [rfIgnoreCase	]);  //사번 변경
        Memo2.Text := StringReplace(Memo2.text,'AJOB'   ,f_SpaceFillString2(11,Trim(AQuery.FieldByName('JOBTYPE_NAME').AsString))  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'ANAME'  ,f_SpaceFillString2(15,Trim(AQuery.FieldByName('NM').AsString)) , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'ALABEL' ,f_SpaceFillString2(11,Trim(AQuery.FieldByName('POSRK_CD').AsString) + '/' + Trim(AQuery.FieldByName('NEW_PYSTEP').AsString)), [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'ACOSTUNIT',f_SpaceFillString2(34,Trim(AQuery.FieldByName('DEPT_NM').AsString)), [rfIgnoreCase	]);  //직종 변경

        Memo2.Text := StringReplace(Memo2.text,'SPAY1<' ,FormatFloat('#,##0',AQuery.FieldByName('PYMT_BON').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY2<' ,FormatFloat('#,##0',AQuery.FieldByName('BNS').AsFloat + AQuery.FieldByName('ATT_ALW').AsFloat + AQuery.FieldByName('INCNTIV').AsFloat) + '<' , [rfIgnoreCase	]);  //직종 변경 CDSet1.BNS + CDSet1.ATT_ALW + CDSet1.INCNTIV
        Memo2.Text := StringReplace(Memo2.text,'SPAY3<' ,FormatFloat('#,##0',AQuery.FieldByName('SPC_BNS').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY4<' ,FormatFloat('#,##0',AQuery.FieldByName('PTRAIN_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY5<' ,FormatFloat('#,##0',AQuery.FieldByName('OTH1_ALW').AsFloat + AQuery.FieldByName('SP_P_ALW').AsFloat + AQuery.FieldByName('PRMT_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.OTH1_ALW + CDSet1.PRMT_ALW + CDSet1.SP_P_ALW
        Memo2.Text := StringReplace(Memo2.text,'SPAY6<' ,FormatFloat('#,##0',AQuery.FieldByName('DUTY_ALW').AsFloat + AQuery.FieldByName('SP_C_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.DUTY_ALW + CDSet1.SP_C_ALW
        Memo2.Text := StringReplace(Memo2.text,'SPAY7<' ,FormatFloat('#,##0',AQuery.FieldByName('LTERM_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY8<' ,FormatFloat('#,##0',AQuery.FieldByName('LVSPRT_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY9<' ,FormatFloat('#,##0',AQuery.FieldByName('TECH_ALW').AsFloat + AQuery.FieldByName('MNTR_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경   //CDSet1.TECH_ALW + CDSet1.MNTR_ALW
        Memo2.Text := StringReplace(Memo2.text,'SPAY10<',FormatFloat('#,##0',AQuery.FieldByName('SPEC_ALW').AsFloat + AQuery.FieldByName('SP_E_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경    CDSet1.SPEC_ALW + CDSet1.SP_E_ALW
        Memo2.Text := StringReplace(Memo2.text,'SPAY11<',FormatFloat('#,##0',AQuery.FieldByName('DNGR_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY12<',FormatFloat('#,##0',AQuery.FieldByName('FAMLY_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY13<',FormatFloat('#,##0',AQuery.FieldByName('MEAL_SPRT_M').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY14<',FormatFloat('#,##0',AQuery.FieldByName('TRAF_SPRT_M').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY15<',FormatFloat('#,##0',AQuery.FieldByName('TEEN_FEE').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY16<',FormatFloat('#,##0',AQuery.FieldByName('UNIV_SPRT').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY17<',FormatFloat('#,##0',AQuery.FieldByName('AUDT_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY18<',FormatFloat('#,##0',AQuery.FieldByName('SEC_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY19<',FormatFloat('#,##0',AQuery.FieldByName('DWOO_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY20<',FormatFloat('#,##0',AQuery.FieldByName('LDR_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY21<',FormatFloat('#,##0',AQuery.FieldByName('HOLI_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY22<',FormatFloat('#,##0',AQuery.FieldByName('OT_ALW').AsFloat + AQuery.FieldByName('TVAC_WKALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경 CDSet1.OT_ALW + CDSet1.TVAC_WKALW
        Memo2.Text := StringReplace(Memo2.text,'SPAY23<',FormatFloat('#,##0',AQuery.FieldByName('NGT_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY24<',FormatFloat('#,##0',AQuery.FieldByName('NNGT_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY25<',FormatFloat('#,##0',0) + '<'  , [rfIgnoreCase	]);  //효도휴가비..
        //Memo2.Text := StringReplace(Memo2.text,'SPAY25<',FormatFloat('#,##0',AQuery.FieldByName('YMVAC_PYDY').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY26<',FormatFloat('#,##0',AQuery.FieldByName('ONWTCH_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY27<',FormatFloat('#,##0',AQuery.FieldByName('TVAC_WKALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SPAY28<',FormatFloat('#,##0',AQuery.FieldByName('OTH1_ALW').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'SUMPAY<',FormatFloat('#,##0',AQuery.FieldByName('PY_T_SUM').AsFloat + AQuery.FieldByName('ONWTCH_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경 CDSet1.PY_T_SUM + CDSet1.ONWTCH_MN


        Memo2.Text := StringReplace(Memo2.text,'TPAY1<' ,FormatFloat('#,##0',AQuery.FieldByName('PY_GATAX_C').AsFloat + AQuery.FieldByName('BNS_GATAX_C').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
        Memo2.Text := StringReplace(Memo2.text,'TPAY2<' ,FormatFloat('#,##0',AQuery.FieldByName('BNS_RES_TAX').AsFloat + AQuery.FieldByName('PY_RES_TAX').AsFloat) + '<'  , [rfIgnoreCase	]);  //CDSet1.PY_RES_TAX + CDSet1.BNS_RES_TAX
        Memo2.Text := StringReplace(Memo2.text,'TPAY3<' ,FormatFloat('#,##0',AQuery.FieldByName('PY_FUND_MN').AsFloat + AQuery.FieldByName('BNS_FUND_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경 CDSet1.PY_FUND_MN + CDSet1.BNS_FUND_MN
        Memo2.Text := StringReplace(Memo2.text,'TPAY4<' ,FormatFloat('#,##0',AQuery.FieldByName('EMP_INS').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY5<' ,FormatFloat('#,##0',AQuery.FieldByName('JAEH_SVG').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.OTH1_ALW + CDSet1.PRMT_ALW + CDSet1.SP_P_ALW
        Memo2.Text := StringReplace(Memo2.text,'TPAY6<' ,FormatFloat('#,##0',AQuery.FieldByName('WKER_SVG').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.DUTY_ALW + CDSet1.SP_C_ALW
        Memo2.Text := StringReplace(Memo2.text,'TPAY7<' ,FormatFloat('#,##0',AQuery.FieldByName('TEACH_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY8<' ,FormatFloat('#,##0',AQuery.FieldByName('TEACH_LND').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY9<' ,FormatFloat('#,##0',AQuery.FieldByName('CAREINS_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경   //CDSet1.TECH_ALW + CDSet1.MNTR_ALW
        Memo2.Text := StringReplace(Memo2.text,'TPAY10<',FormatFloat('#,##0',AQuery.FieldByName('NPEN_MONY').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경    CDSet1.SPEC_ALW + CDSet1.SP_E_ALW
        Memo2.Text := StringReplace(Memo2.text,'TPAY11<',FormatFloat('#,##0',AQuery.FieldByName('VILBNK_RPY').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY12<',FormatFloat('#,##0',AQuery.FieldByName('UNFEE_DED').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY13<',FormatFloat('#,##0',AQuery.FieldByName('PARKI_DED').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY14<',FormatFloat('#,##0',AQuery.FieldByName('DON_DED').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY15<',FormatFloat('#,##0',AQuery.FieldByName('DEPOSIT').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY16<',FormatFloat('#,##0',AQuery.FieldByName('CREDIT_FS').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY17<',FormatFloat('#,##0',AQuery.FieldByName('OTH_D_MN1').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY18<',FormatFloat('#,##0',AQuery.FieldByName('OTH_D_MN2').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY19<',FormatFloat('#,##0',0) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'TPAY20<',FormatFloat('#,##0',0) + '<'  , [rfIgnoreCase	]);  //직종 변경

        Memo2.Text := StringReplace(Memo2.text,'TSUMPAY<' ,FormatFloat('#,##0',AQuery.FieldByName('D_MONY_SUM').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
        Memo2.Text := StringReplace(Memo2.text,'PSUMPAY<' ,FormatFloat('#,##0',AQuery.FieldByName('NETINCOM').AsFloat + AQuery.FieldByName('ONWTCH_MN').AsFloat) + '<'  , [rfIgnoreCase	]);  //CDSet1.NETINCOM + CDSet1.ONWTCH_MN
        Memo2.Text := StringReplace(Memo2.text,'DAYCNT1<' ,FormatFloat('#,##0',AQuery.FieldByName('OT_HOL_WK').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경 CDSet1.PY_FUND_MN + CDSet1.BNS_FUND_MN
        Memo2.Text := StringReplace(Memo2.text,'DAYCNT2<' ,FormatFloat('#,##0',AQuery.FieldByName('OT_OVR_TM').AsFloat + AQuery.FieldByName('OT_TM1').AsFloat) + '<' , [rfIgnoreCase	]);  //CDSet1.OT_OVR_TM + CDSet1.OT_TM1
        Memo2.Text := StringReplace(Memo2.text,'DAYCNT3<' ,FormatFloat('#,##0',AQuery.FieldByName('OT_NGT_TM').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.OTH1_ALW + CDSet1.PRMT_ALW + CDSet1.SP_P_ALW
        Memo2.Text := StringReplace(Memo2.text,'DAYCNT4<' ,FormatFloat('#,##0',AQuery.FieldByName('OT_NORMAL').AsFloat) + '<'  , [rfIgnoreCase	]);  //직종 변경  CDSet1.DUTY_ALW + CDSet1.SP_C_ALW

        Memo2.Text := StringReplace(Memo2.text,'ADOCNAME<',Trim(ed_Comment.Text) + '<'  , [rfIgnoreCase	]);  //직종 변경
        Memo2.Text := StringReplace(Memo2.text,'ABANKNUM<',Trim(AQuery.FieldByName('PY_BOOK_1').AsString) + '<'  , [rfIgnoreCase	]);  //직종 변경

        SendMail_File := HemlPath + '\' +  Trim(AQuery.FieldByName('ID').AsString) + '.Html';
        memo2.Lines.SaveToFile(SendMail_File);

        File_Message_String :=  Trim(AQuery.FieldByName('ID').AsString) + 'blue0222nr@empal.com';
        //File_Message_String :=  Trim(AQuery.FieldByName('ID').AsString) + Trim(AQuery.FieldByName('EMAIL_ADDR').AsString);
        memo1.Lines.Add(File_Message_String);
        CDSet1.Next;
    end;
    MailSending_Procedure;
end;

procedure TGB2900S.MailSending_Procedure;
var
  i : Integer;
begin
  For i := 0 to Memo1.Lines.Count - 1 do
  begin
        Try
          SmtpClient.HdrFrom         := FromName;
          SmtpClient.HdrTo           := ToName;
          SmtpClient.HdrTo           := CcString;
          SmtpClient.HdrSubject      := SubjectString;
          SmtpClient.SignOn          := SignString;
          SmtpClient.FromName        := FromName;
          SmtpClient.EmailFiles.Add(HemlPath + '\' +  Copy(memo1.Lines.Strings[i],1,5) + '.Html');
          SmtpClient.MailMessage.Add('진심으로 노고에 감사드립니다.');
          //SmtpClient.EmailFiles      := FileAttachMemo.Lines;
          SmtpClient.Host            := HostName;
          SmtpClient.Port            := PortString;
          SmtpClient.Mail;
          Memo1.Lines.Delete(i);
          SmtpClient.HdrFrom         := '';
          SmtpClient.HdrTo           := '';
          SmtpClient.HdrTo           := '';
          SmtpClient.HdrSubject      := '';
          SmtpClient.SignOn          := '';
          SmtpClient.FromName        := '';
          SmtpClient.EmailFiles.Clear;
          SmtpClient.MailMessage.Clear;
          SmtpClient.Host            := '';
          SmtpClient.Port            := '';
          Except
           on E: Exception  do begin
              
           end;
          end;
    end;
end;


procedure TGB2900S.bbt_PreviewClick(Sender: TObject);
begin
        Try
          BuildRcptList;
          SmtpClient.EmailFiles.Clear;
          SmtpClient.HdrFrom         := FromName;
          SmtpClient.HdrTo           := ToName;
          SmtpClient.HdrTo           := CcString;
          SmtpClient.HdrSubject      := SubjectString;
          SmtpClient.SignOn          := SignString;
          SmtpClient.FromName        := FromName;
          SmtpClient.EmailFiles.Add('D:\SUNDH\EXE\UPDATE\Html\02370.html');
          //SmtpClient.EmailFiles      := FileAttachMemo.Lines;
          SmtpClient.Host            := HostName;
          SmtpClient.Port            := PortString;
          SmtpClient.Mail;
          showmessage('완료');
          Except
           on E: Exception  do begin
              ShowMessage('실패');
           end;
          end;


end;

procedure TGB2900S.SmtpClientRequestDone(Sender: TObject;
  RqType: TSmtpRequest; ErrorCode: Word);
begin
    if not FAllInOneFlag then
        Exit;             { No, nothing more to do here }
    { We are in "All-In-One" demo, start next operation }
    { But first check if previous one was OK            }
    if ErrorCode <> 0 then begin
        FAllInOneFlag := FALSE;   { Terminate All-In-One demo }
        Showmessage('Error, stoped All-In-One demo');
        Exit;
    end;
    case RqType of
    smtpConnect:  SmtpClient.Helo;
    smtpHelo:     SmtpClient.MailFrom;
    smtpMailFrom: SmtpClient.RcptTo;
    smtpRcptTo:   SmtpClient.Data;
    smtpData:     SmtpClient.Quit;
    smtpQuit:     Showmessage('All-In-One done !');
    end;
end;

procedure TGB2900S.Timer1Timer(Sender: TObject);
begin
  if not SmtpClient.Connected then
  begin
    SmtpClient.Host            := HostName;
    SmtpClient.Port            := PortString;
    SmtpClient.Connect;
    Timer1.Enabled := False;
  end;
end;

procedure TGB2900S.SmtpClientGetData(Sender: TObject; LineNum: Integer;
  MsgLine: Pointer; MaxLen: Integer; var More: Boolean);
var
    Len : Integer;
begin
    if LineNum > SmtpClient.MailMessage.Count then
    begin
        More := FALSE;
    end
    else begin
        Len := Length(SmtpClient.MailMessage.Strings[LineNum - 1]);
        { Truncate the line if too long (should wrap to next line) }
        if Len >= MaxLen then
            StrPCopy(MsgLine, Copy(SmtpClient.MailMessage.Strings[LineNum - 1], 1, MaxLen - 1))
        else
            StrPCopy(MsgLine, SmtpClient.MailMessage.Strings[LineNum - 1]);
            
    end;
end;

procedure TGB2900S.Timer2Timer(Sender: TObject);
begin
(*
  if Memo1.Lines.Count = 0 then
  begin
    exit;
    Showmessage('완료');
  end
  else
  begin
    MailSending_Procedure;
  end;
*)  
end;

end.
