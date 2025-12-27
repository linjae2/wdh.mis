unit GB2522T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Db,
    DBCtrls, DBGrids, Spin, Qrctrls, ADODB, QRExport, IdMessage,
    IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
    IdMessageClient, IdSMTP, Gauges, //sButtonControl, sCustomButton,
  RzPanel, RzRadGrp;

type
    TGB2522S = class(TForm)
        Panel1: TPanel;
        Panel2: TPanel;
        ed_Comment: TEdit;
        Label2: TLabel;
        cbxMsg: TComboBox;
        CDSet_List: TADOQuery;
        StatusBar1: TStatusBar;
        Panel3: TPanel;
        mskYM: TMaskEdit;
        spbt_YM: TSpinButton;
        cbxList: TComboBox;
        Panel4: TPanel;
        SMTP: TIdSMTP;
        OpenDialog1: TOpenDialog;
        IdMsgSend: TIdMessage;
        lblTo: TLabel;
        edtTo: TEdit;
        edtSubject: TEdit;
        lblSubject: TLabel;
        Memo1: TMemo;
        rec_jobtype_1: TMemo;
        rec_jobtype_2: TMemo;
        RadioGroup1: TRadioGroup;
        Edit1: TEdit;
        Edit2: TEdit;
        Edit3: TEdit;
        CDSet1: TADOQuery;
        Memo2: TMemo;
        Gauge1: TGauge;
        rec_jobtype_4: TMemo;
        Memo3: TMemo;
        rec_YearPay: TMemo;
        Email_Addr: TCheckBox;
        rec_Total: TMemo;
    rec_Total2: TMemo;
    rec_jobtype_3: TMemo;
    Panel5: TPanel;
    RzPanel3: TRzPanel;
    rg_Jobtype1: TRzRadioGroup;
    RzGroupBox1: TRzGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    rg_Print_File: TRzRadioGroup;
    RzPanel1: TRzPanel;
    bbt_Preview: TBitBtn;
    bbt_Exit: TBitBtn;
    Panel6: TPanel;
    rec_jobtype_10: TMemo;
    SGubn_Chk: TCheckBox;
    rec_jobtype_1_backup: TMemo;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_Exit1Click(Sender: TObject);
        procedure bbt_PrintClick(Sender: TObject);
        procedure FormShow(Sender: TObject);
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
        procedure bbtnOkClick(Sender: TObject);
        procedure edtToKeyPress(Sender: TObject; var Key: Char);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
    procedure rg_Jobtype1Changing(Sender: TObject; NewIndex: Integer;
      var AllowChange: Boolean);
    private
        SeqCaption, SeqName, Index_String: string; {출력순서를 받기위한 변수}
        gJobtype: string; {급여지급처리 직종을 위한 변수}
        st_DeptCd: TStringList; // 책임회계단위 CODE List
        procedure AttachmentFileCreate(Const FileName: String; p: PChar; query:TADOQuery);
        procedure Mail_SMTP_Setting(ID, Filename, subject: string);
      { Private declarations }
    public
      { Public declarations }
        sField: string;
    end;

var
    GB2522S: TGB2522S;

implementation

uses mUtils, GBDMT, mPayList, PGAMAIN, GASPLHT
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGB2522S.AttachmentFileCreate(const FileName: String; p: PChar; query: TADOQuery);
var
  bp: PChar;
  len: Integer;
  FieldName: String;
  Field: TField;
  Value: Variant;
  IsTimeConv: Boolean;
begin
  with TFileStream.Create(FileName, fmCreate) do
  try
    bp := p; len := 0;
    while(p[0] <> #00) do begin
      if (p[0] = '@') then begin
        if (len > 0) then Write(bp[0], len);
        IsTimeConv := False;
        FieldName := '';
        Inc(p);
        if (p[0] = '#') then begin
          IsTimeConv := True;
          Inc(p);
        end;

        while(p[0] in ['A'..'Z', '_', 'a'..'z', '0'..'9']) do begin
          FieldName := FieldName + p[0];
          Inc(p);
        end;
        if (FieldName <> '') then begin
          Field := query.FindField(FieldName);
          FieldName := '';
          if (Field <> Nil) then begin
            if (IsTimeConv = True) then
            begin
              FieldName := FormatFloat('00', Trunc(Field.AsFloat / 60)) + ':' + FormatFloat('00', Field.AsInteger Mod 60);
            end else
            case Field.DataType of
              //FormatFloat('#,###', Field.AsFloat)
              ftFloat, ftCurrency, ftBCD: begin
                FieldName := FormatFloat('#,###.##', Field.AsFloat);
              end;
              else begin
                FieldName := Field.AsString;
              end;
            end;
            //Value := Field.Value;
          end;
          if(FieldName = '') then FieldName := '&nbsp;';
          bp := pChar(FieldName);
          Write(bp[0], Length(FieldName));
        end;
        bp := p; len := 0;
      end else begin
        Inc(p); Inc(len);
      end;
    end;
    if (len > 0) then Write(bp[0], len);
  finally
    Free;
  end;
end;

procedure TGB2522S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value + GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
     GBDMS.CDSet_Sysdate.Active := False;

     st_DeptCd := TStringList.Create;
     // 책임회계단위 추가
     if GBDMS.CDSet098.Active      = False then
     begin
          GBDMS.CDSet098.Active      := True;
     end;
     if GBDMS.CDSet_Py_Kind.Active = False then
     begin
          GBDMS.CDSet_Py_Kind.Active := True;
     end;
     if GBDMS.CDSet101.Active      = False then
     begin
          GBDMS.CDSet101.Active      := True;
     end;

     dblcbx_Hospi_Cls.KeyValue := '1';
     cbxMsg.ItemIndex := 0;
end;

procedure TGB2522S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB2522S := nil;
     ComboBoxClear(cbxList);
     Action := caFree;
end;

procedure TGB2522S.bbt_Exit1Click(Sender: TObject);
begin
     // 폼을 닫는다.
     Close;
end;

procedure TGB2522S.bbt_PrintClick(Sender: TObject);
var
  pay: TPaymentItem;
  subject: String;
  email: String;
  sDate, Calc_ID, sHtml_String, TempString, File_Name, Path_String: string;
  sDoc: String;
  i: Integer;

begin
     if (cbxList.ItemIndex >= 0) then
     begin
          pay := TPaymentItem(cbxList.Items.Objects[cbxList.ItemIndex]);
     end
     else
     begin
          pay := nil;
     end;

     sDate   := '';
     sDoc    := Trim(ed_Comment.Text);
     if (pay <> nil) then
     begin
          sDate   := FormatDateTime('yyyymmdd', pay.pay_date);
     end;
     subject := Trim(edtSubject.Text);

     if (pay <> nil) and (subject = '') then
     begin
          subject := FormatDateTime('yyyy년 m월', pay.pay_date) + ' 급여 지급명세서';
     end;

     {조회 일자 받아오기}
     Path_String := ExtractFileDir(Application.ExeName);// GetCurrentDir;
     Path_String := Path_String + '\mail';
     CreateDir(Path_String);


     sDate := fnGetDate_n(cbxList);

     if RadioGroup1.ItemIndex = 0 then
     begin
          Calc_ID := '';
     end
     else
     begin
          Calc_ID := Trim(edtTo.Text);
     end;

     if (Calc_ID = '') and (RadioGroup1.ItemIndex <> 0) then
     begin
          Exit;
     end;

     Memo1.Lines.Clear();
     sHtml_String := '';
     GASPLHS := TGASPLHS.create(Application);
     GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
     GASPLHS.Show;
     GASPLHS.Refresh;
     try
        gJobtype := JobType1_3_NCheck(rg_JobType1.ItemIndex);

        //sHtml_String := rec_jobtype_1.Text;     //2016.02.23 이전소스
        //2016.02.23 파견직 일반급여(매월 17일) 폼이 다르게 나가도록!!
        //2016.03.24 참고용 : 서울대학교파견직(충무과장, 전산직) 국민연금=>사학연금으로 변경됨.
        //-- 현재 동일변수 사용하며, 2월말까지는 국민연금, 3월부터는 사학연금으로 처리.
        if SGubn_Chk.Checked then
        begin
             sHtml_String := rec_jobtype_10.Text; //파견직 일반급여(매월 17일)
        end
        else begin
             sHtml_String := rec_jobtype_1.Text;
        end;

        with CDSet1 do
        begin
             Sql.Clear;
             Sql.BeginUpdate;
             Sql.Add('SELECT    /*급여일자*/               A.PY_DT                  PY_DT,              ');
             Sql.Add('          /*급여 년*/                SubString(A.PY_DT,1,4)   YEAR,               ');
             Sql.Add('          /*급여 월*/                SubString(A.PY_DT,5,2)   M,                  ');
             Sql.Add('          /*급여지급일*/             CONVERT(VARCHAR(10), CONVERT(DATETIME, A.PY_DT), 102) PAYDT, ');
             Sql.Add('          /*개인번호*/               A.ID                     ID,                 ');
             Sql.Add('          /*직종코드*/               A.JOBTYPE_CD             JOBTYPE_CD,         ');
             Sql.Add('          /*성명*/                   A.NM                     NM,                 ');
             Sql.Add('          /*주민등록번호*/           substring(A.SSN,7,13)    schSSN,             ');
             Sql.Add('          /*직종구분*/               B.JOBTYPE_NAME           JOBTYPE,            ');
             Sql.Add('          /*직종구분*/               B.POSRK_NAME             POSRK,              ');
             Sql.Add('          /*최신호봉*/               A.NEW_PYSTEP             schPYSTEP,          ');
             Sql.Add('          /*구호봉*/                 A.OLD_PYSTEP             OLD_PYSTEP,         ');
             Sql.Add('          /*회계단위코드*/           A.COST_UNT_CD            COST_UNT_CD,        ');
             Sql.Add('          /*명세서E-Mail*/           B.e_mail                 email,              ');
             Sql.Add('          /*지급은행코드1*/          B.COST_UNT_NAME          COST_UNT_NAME ,     ');
             Sql.Add('          /*지급은행코드1*/          A.PY_BNK_CD1             PY_BNK_CD1,         ');
             Sql.Add('          /*지급은행코드2*/          A.PY_BNK_CD2             PY_BNK_CD2,         ');
             Sql.Add('          /*급여이체통장번호1*/      A.PY_BOOK_1              PY_BOOK_1,          ');
             Sql.Add('          /*급여이체통장번호2*/      A.PY_BOOK_2              PY_BOOK_2,          ');
             Sql.Add('          /*직무수당*/               A.JOB_ALW                nchJOB_ALW,         ');
             Sql.Add('          /*진료수당*/               A.TRT_ALW                nchTRT_ALW,         ');
             Sql.Add('          /*지정진료수당*/           A.PRTRT_ALW              nchPRTRT_ALW,       ');
             Sql.Add('          /*기술수당*/               A.TECH_ALW               nchTECH_ALW,        ');
             Sql.Add('          /*기술수당*/               A.JD_ALW                 nchJD_ALW,          ');
             Sql.Add('          /*출납수당*/               A.MNTR_ALW               nchMNTR_ALW,        ');
             Sql.Add('          /*일반직별정수당*/         A.SPEC_ALW               nchSPEC_ALW,        ');
             Sql.Add('          /*감사수당*/               A.AUDT_ALW               nchAUDT_ALW,        ');
             Sql.Add('          /*비서수당*/               A.SEC_ALW                nchSEC_ALW,         ');
             Sql.Add('          /*반장수당*/               A.LDR_ALW                nchLDR_ALW,         ');
             Sql.Add('          /*정액수당*/               A.FXMN_ALW               nchFXMN_ALW,        ');
             Sql.Add('          /*가계보조수당*/           A.LVSPRT_ALW             nchLVSPRT_ALW,      ');
             Sql.Add('          /*급식보조비*/             A.MEAL_SPRT_M            nchMEAL_SPRT_M,     ');
             Sql.Add('          /*교통보조비*/             A.TRAF_SPRT_M            nchTRAF_SPRT_M,     ');
             Sql.Add('          /*위험수당*/               A.DNGR_ALW               nchDNGR_ALW,        ');
             Sql.Add('          /*대우수당*/               A.DWOO_ALW               nchDWOO_ALW,        ');
             Sql.Add('          /*대민지원비*/             A.OTH1_ALW               nchOTH1_ALW,        ');
             Sql.Add('          /*기타수당3*/              A.OTH3_ALW               nchOTH3_ALW,        ');
             Sql.Add('          /*단시간근무시간*/         A.OT_PTM_WTM             nchOT_PTM_WTM,      ');
             Sql.Add('          /*기타수당3*/              A.BNS_ALW                nchBNS_ALW,         ');
             Sql.Add('          /*감정수당1*/              A.OTHER_PY1              nchOTHER_PY1,       ');
             Sql.Add('          /*기타지급*/              (ISNULL(A.BOOK_MAGA,0) + ISNULL(A.OTHER_PY2,0) )   nchOTHER_PY2,  ');
             Sql.Add('          /*중고학자금*/             A.TEEN_FEE               nchTEEN_FEE,        ');
             Sql.Add('          /*대학학자금*/             A.UNIV_SPRT              nchUNIV_SPRT,       ');
             Sql.Add('          /*업무보조비*/             A.PRMT_ALW               nchPRMT_ALW,        ');
             Sql.Add('          /*야간근무수당*/           A.NGT_ALW                nchNGT_ALW,         ');
             Sql.Add('          /*통상야근수당*/           A.NNGT_ALW               nchNNGT_ALW,        ');
             Sql.Add('          /*시간제시간급*/           A.PTM_PTMPY              nchPTM_PTMPY,       ');
             Sql.Add('          /*시간제ＯＴ수당*/         A.PTM_OTPY               nchPTM_OTPY ,       ');
             Sql.Add('          /*가계지원비*/             A.PTRAIN_MN              nchPTRAIN_MN,       ');
             Sql.Add('          /*정근수당*/               A.ATT_ALW                nchATT_ALW,         ');
             Sql.Add('          /*성과급*/                 A.INCNTIV                nchINCNTIV,         ');
             Sql.Add('          /*재형저축*/               A.JAEH_SVG               nchJAEH_SVG,        ');
             Sql.Add('          /*근로자장기저축*/         A.WKER_SVG               nchWKER_SVG,        ');
             Sql.Add('          /*농어촌특별세*/           A.RURAL_TAX              nchRURAL_TAX,       ');
             Sql.Add('          /*비과세*/                 A.EXEMPT                 nchEXEMPT,          ');
             Sql.Add('          /*교원공제금*/             A.TEACH_MN               nchTEACH_MN ,       ');
             Sql.Add('          /*교원공제대출*/           A.TEACH_LND              nchTEACH_LND,       ');
             Sql.Add('          /*의료보험료*/             A.CAREINS_MN             nchCAREINS_MN,      ');
             Sql.Add('          /*마음금고상환*/           A.VILBNK_RPY             nchVILBNK_RPY,      ');
             Sql.Add('          /*노조회비*/               A.UNFEE_DED              nchUNFEE_DED,       ');
             Sql.Add('          /*기숙사비*/               A.DON_DED                nchDON_DED,         ');
             Sql.Add('          /*장기발전기금*/           A.LFUND_DED              nchLFUND_DED,       ');
             Sql.Add('          /*간호협회비*/             A.ASCN_DED               nchASCN_DED,        ');
             Sql.Add('          /*함수회비*/               A.HAMSU_DED              nchHAMSU_DED,       ');
             Sql.Add('          /*주차요금*/               A.PARKI_DED              nchPARKI_DED,       ');
             Sql.Add('          /*은행대출상환*/           A.BNKLN_DED              nchBNKLN_DED,       ');
             Sql.Add('          /*기부금*/                 A.DONAT_MONY             nchDONAT_MONY,      ');
             Sql.Add('          /*기타테니스*/             A.OTH_TENNIS             nchOTH_TENNIS,      ');
             Sql.Add('          /*기타의국*/               A.OTH_DR                 nchOTH_DR,          ');
             Sql.Add('          /*기타내과임상*/           A.OTH_INLAB              nchOTH_INLAB,       ');
             Sql.Add('          /*교수협의회비*/           CASE A.OTH_INLAB WHEN 25000                  ');
             Sql.Add('                                                      THEN 5000                   ');
             Sql.Add('                                                      ELSE 0 END   nchOTH_INLAB1, ');
             Sql.Add('          /*임상교수회비*/           CASE A.OTH_INLAB WHEN 25000                  ');
             Sql.Add('                                                      THEN 10000                  ');
             Sql.Add('                                                      ELSE 0 END   nchOTH_INLAB2, ');
             Sql.Add('          /*교수상조회비*/           CASE A.OTH_INLAB WHEN 25000                  ');
             Sql.Add('                                                      THEN 10000                  ');
             Sql.Add('                                                      ELSE 0 END   nchOTH_INLAB3, ');
             Sql.Add('          /*노조기금*/               A.CON_TRT_ALW            nchCON_TRT_ALW,     ');
             Sql.Add('          /*정산예치금*/             A.DEPOSIT                nchDEPOSIT,         ');
             Sql.Add('          /*산재보험*/               A.INDI_INS               nchINDI_INS,        ');
             Sql.Add('          /*급여총액*/               A.PY_T_SUM               PY_T_SUM,           ');
             Sql.Add('          /*채권가압류*/             A.CREDIT_FS              nchCREDIT_FS,       ');
             Sql.Add('          /*당직비*/                 A.ONWTCH_MN              nchONWTCH_MN,       ');
             Sql.Add('          /*효도휴가비*/             A.TVAC_BON               nchTVAC_BON,        ');
             Sql.Add('          /*효도휴가비*/             A.STVAC_BON              nchSTVAC_BON,       ');
             Sql.Add('          /*선택적복지수당초과*/     A.OTH_WFARE              nchOTH_WFARE,       ');
             Sql.Add('          /*연구보조비*/             A.RSRCH_ALW              nchRSRCH_ALW,       ');
             Sql.Add('          /*봉급조정수당*/           A.NT_TEACH_S             nchNT_TEACH_S,      ');
             Sql.Add('          /*진료관련연구비*/         A.FX_EDU_S               nchFX_EDU_S,        ');
             Sql.Add('          /*교육자재연구비(교자비)*/ A.TEXT_RSRCH             nchTEXT_RSRCH,      ');
             Sql.Add('          /*교수직선택진료연구비*/   A.PROF_RSRCH             nchPROF_RSRCH,      ');
             Sql.Add('          /*본봉        */           ISNULL(A.PYMT_BON,0) + ISNULL(A.PTM_PTMPY,0) PYMT_BON,           ');
             Sql.Add('          /*정기상여    */           A.BNS                    BNS,                ');
             Sql.Add('          /*특별상여    */           A.SPC_BNS                SPC_BNS,            ');
             Sql.Add('          /*명절효도비  */           A.TVAC_BON               TVAC_BON,           ');
             Sql.Add('          /*명절효도비  */    isnull(A.INCENTIVE,0)           INCENTIVE,          ');
             Sql.Add('          /*자기개발비  */    isnull(A.SELF_DEVELOP,0)        SELF_DEVELOP,       ');
             Sql.Add('          /*상여수당    */    isnull(A.BNS_ALW,0)             BNS_ALW,            ');
             Sql.Add('          /*직책수당    */           A.DUTY_ALW               DUTY_ALW,           ');
             Sql.Add('          /*장애인진료수당*/         A.OTH5_ALW               OTH5_ALW,           ');
             Sql.Add('          /*행사지원비  */           A.SDAY_ALW               SDAY_ALW,           ');
             Sql.Add('          /*가족수당    */           A.FAMLY_ALW              FAMLY_ALW,          ');
             Sql.Add('          /*시간외수당  */           A.OT_ALW                 OT_ALW,             ');
             Sql.Add('          /*휴일근무수당*/           A.HOLI_ALW               HOLI_ALW,           ');
             Sql.Add('          /*연월차수당  */           A.NPEN_DCSN              NPEN_DCSN,          ');
             Sql.Add('          /*보건수당    */           A.OTH2_ALW               OTH2_ALW,           ');
             Sql.Add('          /*장기근속수당*/           A.LTERM_ALW              LTERM_ALW,          ');
             Sql.Add('          /*생휴공제    */          -A.OTH_D_MN2              OTH_D_MN2,          ');
             Sql.Add('          /*기타공제    */IsNull(A.OTH_D_MN1, 0)+ IsNull(A.WFARE_ALW,0) OTH_D_MN1,');
             Sql.Add('          /*연차수당    */           A.NOREST_ALW              NOREST_ALW ,       ');
             Sql.Add('          /*선택적복지  */           A.WFARE_ALW               WFARE_ALW,         ');
             Sql.Add('          /*급여조정    */           A.OTHER_PY3               OTHER_PY3,         ');
             Sql.Add('       (IsNull(A.PY_GATAX_C, 0) + IsNull(A.BNS_GATAX_C, 0))    CALC_GATAX  ,      ');
             Sql.Add('                              (ISNULL(A.PY_RES_TAX,0) + ISNULL(A.BNS_RES_TAX,0))   CALC_RES    ,      ');
             Sql.Add('                                     A.RETCOM_ALW                          ,      ');
             Sql.Add('                                     A.RETCOM_D_MN                         ,      ');
             Sql.Add('          /*의료보험료  */           A.SPARE_1                 SPARE_1,           ');
             Sql.Add('          /*의료보험료  */           A.SPARE_2                 SPARE_2,           ');
             Sql.Add('          /*국민연금    */           A.NPEN_MONY               NPEN_MONY,         ');
             Sql.Add('          /*고용보험    */           A.EMP_INS                 EMP_INS,           ');
             Sql.Add('          /*공제액계    */ IsNull(A.D_MONY_SUM, 0)             D_MONY_SUM,        ');
             Sql.Add('          /*실수령액    */            A.NETINCOM               NETINCOM,          ');
             Sql.Add('                                      A.COMMENT                DOC,               ');
             Sql.Add('  /* 시간외, 휴일, 야간 근무시간 */                                               ');
             Sql.Add('                                                      OT, BT, NT       ');

             //Sql.Add(', RIGHT((''00'' + CAST(CAST(OT/60 AS INT)AS VARCHAR)), 2)+'':''+RIGHT((''00'' + CAST(CAST(OT%60 AS INT)AS VARCHAR)), 2) OT');
             //Sql.Add(', RIGHT((''00'' + CAST(CAST(BT/60 AS INT)AS VARCHAR)), 2)+'':''+RIGHT((''00'' + CAST(CAST(BT%60 AS INT)AS VARCHAR)), 2) BT');
             //Sql.Add(', RIGHT((''00'' + CAST(CAST(NT/60 AS INT)AS VARCHAR)), 2)+'':''+RIGHT((''00'' + CAST(CAST(NT%60 AS INT)AS VARCHAR)), 2) NT');
                        //김수민 쌤 요청, 분 단위까지 시간 외 근무시간 표기. 분 단위로 시간을 받아와서 시간 형식으로 변환하여 메일 전송.
             Sql.Add(' FROM GBMOSALT A JOIN GAINSAMT_VIEW B ON A.ID  = B.ID                             ');
             Sql.Add('  LEFT JOIN GBOVWORKT C ON C.PY_DT = A.PY_DT AND C.PY_CD = A.PY_CD AND C.ID = A.ID');

             Sql.Add(' WHERE 1    =    1                                                                ');
             if (sDate <> '') then
             begin
                  Sql.Add('   AND A.PY_DT = ' + '''' + Trim(sDate)   + '''    ');
                  Sql.Add('   AND A.PY_CD = ' + '''' + Pay.pay_cd    + '''    ');
                  //Sql.Add('   AND A.JOBTYPE1_CD = ' + '''' + Pay.job_type + '''         ');
             end;

             if Trim(Calc_ID) <> '' then
             begin
                  Sql.Add(' AND A.ID    = ' + '''' + Trim(Calc_ID) + '''    ');
             end;
             //2019.12.26 오성진쌤 요청 실수령액 있으면 발송되도록 추가
             Sql.Add('      AND (((ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0 ) OR  ');
             Sql.Add('            (ISNULL(A.NETINCOM,0) <> 0 ))   ');
            // Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
             Sql.Add('    ORDER BY A.ID,A.COST_UNT_CD');
             Sql.EndUpdate;
             LogWrite(TraceValue, 'SQL', 'bbt_PrintClick' + CRLF + SQLDebug(CDSet1));
             Memo3.Text := Sql.Text;
             Open;
             if RecordCount > 0 then
             begin
                  Gauge1.MaxValue := RecordCount;
                  Gauge1.MinValue := 0;
                  Gauge1.Progress := 0;
                  First;
                  //if (sDoc <> '') then
                  begin
                       sHtml_String := StringReplace(sHtml_String, '@DOC', Trim(ed_Comment.Text), [rfReplaceAll]);
                       while not Eof do
                       begin
                            email := CDSet1.FieldByName('email').AsString;//CDSet1.FieldByName('email').AsString;
                            Memo1.Lines.Add(CDSet1.FieldByName('ID').AsString + '[' + CDSet1.FieldByName('NM').AsString + ']' + ' Sending ==> ' + email);
                            if (email <> '') or (Email_Addr.Checked) then
                            begin
                                 File_Name := Path_String + '\' + CDSet1.FieldByName('ID').AsString + '[' + CDSet1.FieldByName('PY_DT').AsString + ', ' + CDSet1.FieldByName('NM').AsString + '].html';
                                 AttachmentFileCreate(File_Name, pChar(sHtml_String), CDSet1);
                                 if Not (Email_Addr.Checked) and (email <> '') then
                                 begin
//                                    Mail_SMTP_Setting(email, File_Name, subject);
                                      if CDSet1.FieldByName('email').AsString = CDSet1.FieldByName('ID').AsString then
                                      begin
                                          // 2021.06.02 기존처럼 사원번호만 넘길경우 기본 도메인이 gw.sdh.go.kr 로 타고 가므로...
                                          // 사원번호와 이메일 주소가 동일한경우는 @sdh.go.kr 도메인을 강제로 붙여주도록 처리...
                                          email := email + '@sdh.go.kr';
                                          Mail_SMTP_Setting(email, File_Name, subject);
                                      end
                                      else
                                      begin
                                          Mail_SMTP_Setting(email, File_Name, subject);
                                      end;
                                 end;
                            end;
                            Gauge1.Progress := Gauge1.Progress + 1;
                            Next;
                       end;
                  end;

             end;
        end;
     finally
            //MinDeleteFile(Path_String, True);
            GASPLHS.Hide;
            GASPLHS.Free;
     end;
end;

procedure TGB2522S.cbxListEnter(Sender: TObject);
begin
     if (rg_Print_File.ItemIndex = 0) then
     begin
          prPayList_n(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
     end
     else if (rg_Print_File.ItemIndex = 1) then
     begin
          prSasoList_n(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
     end
     else
     begin
          prPayList_n(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
     end;
end;

procedure TGB2522S.cbxListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
     if Key = vk_delete then
     begin
          cbxList.ItemIndex := -1;
     end;
end;

procedure TGB2522S.mskYMEnter(Sender: TObject);
begin
     mskYM.SelStart := 7;
end;

procedure TGB2522S.mskYMKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
     if Key = vk_Return then
     begin
          if rg_Print_File.ItemIndex = 0 then
          begin
               prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
          end
          else
          begin
               prSasoList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
          end;
     end
     else if key = vk_Up then
     begin
          spbt_YMUpClick(Sender);
     end
     else if key = vk_Down then
     begin
          spbt_YMDownClick(Sender);
     end;
end;

procedure TGB2522S.rg_Jobtype1Click(Sender: TObject);
begin
  //   {직종이 바뀌면 목록상자 초기화}
  //   if CDSet_List.Active = True then
  //       if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) then
  //           cbxList.ItemIndex := -1;
  //   if (rg_Print_File.ItemIndex in [1,2]) then
  //      if rg_JobType1.ItemIndex > 1 then
  //         rg_JobType1.ItemIndex := 0;
end;

procedure TGB2522S.spbt_YMDownClick(Sender: TObject);
begin
     if ActiveControl.Name <> mskYM.Name then
     begin
          mskYM.SetFocus;
     end;
     prDateUpDn_n(-1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
     if rg_Print_File.ItemIndex = 0 then
     begin
          prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
     end
     else
     begin
          prSasoList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
     end;
end;

procedure TGB2522S.spbt_YMUpClick(Sender: TObject);
begin
    if ActiveControl.Name <> mskYM.Name then
    begin
         mskYM.SetFocus;
    end;
    prDateUpDn_n(1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
    if rg_Print_File.ItemIndex = 0 then
    begin
         prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
    end
    else
    begin
         prSasoList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
    end;

end;

procedure TGB2522S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  //  if CDSet_List.Active = True then
  //      if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value then
  //          cbxList.ItemIndex := -1;
end;

procedure TGB2522S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
     if Key = vk_delete then
     begin
          dblcbx_Hospi_Cls.KeyValue := '';
     end;
end;

procedure TGB2522S.dblcbx_PycdClick(Sender: TObject);
begin
  //  if CDSet_List.Active = True then
  //      if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value then
  //          cbxList.ItemIndex := -1;
end;

procedure TGB2522S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
     if Key = vk_delete then
     begin
          dblcbx_Pycd.KeyValue := '';
     end;
end;

procedure TGB2522S.cbxMsgChange(Sender: TObject);
begin
     case cbxMsg.ItemIndex of
       0: sField := '';           {전체}
       1: sField := 'BNS';        {상여금}
       2: sField := 'SPC_BNS';    {특별상여금}
       3: sField := 'NOREST_ALW'; {연월차수당}
       4: sField := 'TVAC_BON';   {명절휴가비}
       5: sField := 'STVAC_BON';  {여름휴가비}
     end;
end;

procedure TGB2522S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet098.Active = False then
     begin
          GBDMS.CDSet098.Active := True;
     end;
     if GBDMS.CDSet_Py_Kind.Active = False then
     begin
          GBDMS.CDSet_Py_Kind.Active := True;
     end;
     if GBDMS.CDSet101.Active = False then
     begin
          GBDMS.CDSet101.Active := True;
     end;
end;

procedure TGB2522S.bbtnOkClick(Sender: TObject);
begin
     with IdMsgSend do
     begin
          Body.Assign(Memo1.Lines);
          From.Text := 'SNUDH@snudh.or.kr';
          ReplyTo.EMailAddresses := 'SNUDH@snudh.or.kr';
          Recipients.EMailAddresses := 'D4403@snudh.org'; { To: header }
          Subject := edtSubject.Text; { Subject: header }
          Priority := TIdMessagePriority(0); { Message Priority }
          CCList.EMailAddresses := ''; {CC}
          BccList.EMailAddresses := ''; {BBC}
          ReceiptRecipient.Text := '';
     end;

     //TIdAttachment.Create(IdMsgSend.MessageParts, 'D:\pay_group2.htm');
     SMTP.AuthenticationType := atNone;
     SMTP.Username := 'Administrator';
     SMTP.Password := 'rkdhsdkdl@~!';

    {General setup}
     SMTP.Host := '172.16.90.154';
     SMTP.Port := 25;

    {now we send the message}
     SMTP.Connect;
     try
        SMTP.Send(IdMsgSend);
     finally
            SMTP.Disconnect;
     end;

end;

procedure TGB2522S.Mail_SMTP_Setting(ID, Filename, subject: string);
begin
     {General setup}
     //SMTP.Host := '58.233.158.71';
//     SMTP.Host := '192.168.2.105';

//   2021.06.02 신규 그룹웨어 메일서버 주소..
     SMTP.Host := '192.168.2.155';
     SMTP.Port := 25;
     
//     2021.06.02 내부에서 내부 그룹웨어 메일로 발송하므로, 별도의 인증과정 필요없음...
//     SMTP.AuthenticationType := atLogin;

{
//     SMTP.Username := '2015114';
//     SMTP.Password := '26235';
//     SMTP.Username := '2017147';
//     SMTP.Password := '9929';
//     SMTP.Username := 'root';
//     SMTP.Password := 'sdh!v123';
}

     IdMsgSend.Clear();
     //IdMsgSend.From.Address := '2015114@58.233.158.71';
//     IdMsgSend.From.Address := '2017147@58.233.158.71';
//     IdMsgSend.From.Name    := '급여담당자';

//   2021.06.02 급여담당자(김은성샘 메일주소..)
     IdMsgSend.From.Address := '2018180@sdh.go.kr';
     IdMsgSend.From.Name    := '급여담당자';
     IdMsgSend.Subject      := subject;

     //IdMsgSend.ReplyTo.EMailAddresses    := '2015114@58.233.158.71';
//     IdMsgSend.ReplyTo.EMailAddresses    := '2017147@58.233.158.71';
     IdMsgSend.ReplyTo.EMailAddresses    := '2018180@sdh.go.kr';
     //test할때 사용
     //IdMsgSend.Recipients.EMailAddresses := 'linjae2@naver.com';
     //IdMsgSend.Recipients.EMailAddresses := 'injae@snudh.org';
     //IdMsgSend.Recipients.EMailAddresses := '200973';//ID;
     // IdMsgSend.Recipients.EMailAddresses := '201091';

     //실서버
     IdMsgSend.Recipients.EMailAddresses := ID;

     IdMsgSend.Priority := mpNormal;//TIdMessagePriority(0);  { Message Priority }

     IdMsgSend.CCList.EMailAddresses := ''; {CC}
     IdMsgSend.BccList.EMailAddresses := ''; {BBC}
     IdMsgSend.ReceiptRecipient.Text := '';

     IdMsgSend.MessageParts.Clear;
     IdMsgSend.Body.Text := '급여명세서 첨부';
     TIdAttachment.Create(IdMsgSend.MessageParts, Filename);

     {now we send the message}
     SMTP.Connect;
     try
        SMTP.Send(IdMsgSend);
     finally
            SMTP.Disconnect;
     end;
end;

procedure TGB2522S.edtToKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then
     begin
          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('SELECT A.ID,A.NM,A.IN_HOSPI_DT,B.JOBTYPE_NAME,B.COST_UNT_NAME FROM ');
               Sql.Add(' GBSALBCT A, GAINSAMT_VIEW B ');
               Sql.Add('WHERE A.ID = B.ID ');
               Sql.Add('  AND A.ID = ''' + Trim(edtTo.Text) + ''' ');
               Open;
               if RecordCount > 0 then
               begin
                    Edit1.Text := FieldByName('NM').AsString;
                    Edit2.Text := InsertBar(FieldByName('IN_HOSPI_DT').AsString);
                    Edit3.Text := FieldByName('COST_UNT_NAME').AsString;
               end;
          end;
     end;
     if edtTo.Text <> '' then
     begin
          RadioGroup1.ItemIndex := 1;
     end
     else
     begin
          RadioGroup1.ItemIndex := 0;
     end;
end;

procedure TGB2522S.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
     if Key = VK_F12 then
     begin
          if Email_Addr.Visible = False then
          begin
               Email_Addr.Visible := True;
          end
          else
          begin
               Email_Addr.Visible := False;
          end;
     end;
end;

procedure TGB2522S.rg_Jobtype1Changing(Sender: TObject; NewIndex: Integer;
  var AllowChange: Boolean);
begin
     if (rg_Print_File.ItemIndex in [1,2]) then
     begin
          if (rg_JobType1.ItemIndex > 1) then
          begin
               AllowChange := False;
          end;
     end;
end;

end.

