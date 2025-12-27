unit GB6170T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Db, DBCGrids, DBClient,ExtCtrls, Mask, DBCtrls,
  Grids, DBGrids, ADODB;

type
  TGB6170S = class(TForm)
    DS1: TDataSource;
    grbx_Basic: TGroupBox;
    Label9: TLabel;
    Label16: TLabel;
    dbed_Ret_Rsn: TDBEdit;
    Panel5: TPanel;
    Label2: TLabel;
    Label38: TLabel;
    bbt_Query: TBitBtn;
    dtp_DT: TDateTimePicker;
    ed_ID: TEdit;
    bbt_Close: TBitBtn;
    DBEdit1: TDBEdit;
    DS_ID: TDataSource;
    GroupBox1: TGroupBox;
    Opdlg_File: TOpenDialog;
    bbt_Clear: TBitBtn;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    Label1: TLabel;
    lb_Cnt: TLabel;
    bbt_Process: TBitBtn;
    Panel1: TPanel;
    lbx_ID: TListBox;
    bbt_Upload: TBitBtn;
    Panel2: TPanel;
    lbx_ErrorID: TListBox;
    Panel4: TPanel;
    ed_OpenFile: TEdit;
    CDSet1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1MID_RET_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1TELEPHONE: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1RET_RSN: TStringField;
    CDSet1T_WK_DAYS: TIntegerField;
    CDSet1RET_ALW: TFloatField;
    CDSet1RET_INCM_D: TFloatField;
    CDSet1RET_INCM_T: TFloatField;
    CDSet1AVR_TAXST: TFloatField;
    CDSet1EXP_WORKAT: TFloatField;
    CDSet1COMPUT_TAX: TFloatField;
    CDSet1TAXD: TFloatField;
    CDSet1GATAX: TFloatField;
    CDSet1RES_TAX: TFloatField;
    CDSet1PA_MON_CNT: TIntegerField;
    CDSet1ACCU_MON: TIntegerField;
    CDSet1ACCU_YR: TIntegerField;
    CDSet1RETMN_APP: TFloatField;
    CDSet1YEAR_YN: TStringField;
    CDSet1HRET_YN: TStringField;
    CDSet1HRET_ALW: TFloatField;
    CDSet1RINSU_MONY: TFloatField;
    CDSet1YMVAC: TFloatField;
    CDSet1AVR_SALARY: TFloatField;
    CDSet1RET_MONY: TFloatField;
    CDSet1B_OTH_PY: TFloatField;
    CDSet1HOLI_PY: TFloatField;
    CDSet1OT_PY: TFloatField;
    CDSet1NGT_PY: TFloatField;
    CDSet1NPEN_BON: TFloatField;
    CDSet1NPEN_PA: TFloatField;
    CDSet1MEAL_SPRT_RET: TFloatField;
    CDSet1TRAF_SPRT_RET: TFloatField;
    CDSet1NOREST_RET: TFloatField;
    CDSet1CAREINS_MN: TFloatField;
    CDSet1PY_RET: TFloatField;
    CDSet1TAX_RET: TFloatField;
    CDSet1CREDIT_ATTMONY: TFloatField;
    CDSet1NORMAL_SAL: TFloatField;
    CDSet1REAL_RET_MN: TFloatField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet_ID: TADOQuery;
    CDSet_IDLu_JikJong: TStringField;
    CDSet_IDLu_JikGub: TStringField;
    CDSet_IDLu_CostUntNm: TStringField;
    CDSet_IDID: TStringField;
    CDSet_IDJOBTYPE_CD: TStringField;
    CDSet_IDNM: TStringField;
    CDSet_IDENG_NM: TStringField;
    CDSet_IDSSN: TStringField;
    CDSet_IDJOBTYPE1_CD: TStringField;
    CDSet_IDPOSRK_CD: TStringField;
    CDSet_IDNEW_PYSTEP: TStringField;
    CDSet_IDOLD_PYSTEP: TStringField;
    CDSet_IDCU_DUTY_CD: TStringField;
    CDSet_IDCOST_UNT_CD: TStringField;
    CDSet_IDIN_HOSPI_DT: TStringField;
    CDSet_IDSPSE: TStringField;
    CDSet_IDDTAX_SPRT: TIntegerField;
    CDSet_IDSPRT: TIntegerField;
    CDSet_IDROLD_SPRT: TIntegerField;
    CDSet_IDCRIPPLE: TIntegerField;
    CDSet_IDF_HUSEH: TStringField;
    CDSet_IDNO_HOUSE: TStringField;
    CDSet_IDDINCME_D: TStringField;
    CDSet_IDPY_BNK_CD1: TStringField;
    CDSet_IDPY_BOOK_1: TStringField;
    CDSet_IDADDR_ZIP: TStringField;
    CDSet_IDADDR2: TStringField;
    CDSet_IDADDR: TStringField;
    CDSet_IDRET_DT: TStringField;
    CDSet1DB_MON_CNT: TBCDField;
    CDSet1RPT_ACCU_MON: TIntegerField;
    CDSet1RPT_ACCU_YR: TIntegerField;
    CDSet1RPT_MON_MONY: TBCDField;
    CDSet1RPT_MINUS_MONY: TBCDField;
    CDSet1RPT_96_TERM: TIntegerField;
    CDSet1RPT_HRET_RMD_MON: TIntegerField;
    CDSet1RPT_RET_ALW_APP: TIntegerField;
    CDSet1RPT_BORA_RET_MONY: TBCDField;
    CDSet1RPT_BORA_RET_ALW: TBCDField;
    CDSet1RPT_BORA_HRET_ALW: TBCDField;
    DBGrid1: TDBGrid;
    CDSet_Comm: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    StringField14: TStringField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    StringField20: TStringField;
    StringField21: TStringField;
    StringField22: TStringField;
    StringField23: TStringField;
    StringField24: TStringField;
    StringField25: TStringField;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IDChange(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure bbt_UploadClick(Sender: TObject);
    procedure bbt_ProcessClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    rv : LongInt;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6170S: TGB6170S;

implementation

uses mUtils, GBDMT, PCLASS1, PCLASS2, GASPLHT;

{$R *.DFM}

procedure TGB6170S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB6170S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
  if Key = vk_Return Then
  begin
    if ActiveControl <> ed_ID Then
      SelectNext(ActiveControl as TWinControl, True, True );
  end;
end;

procedure TGB6170S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6170S := nil;
  Action := caFree;
end;

procedure TGB6170S.bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGB6170S.bbt_ClearClick(Sender: TObject);
begin
  lbx_ID.Clear;
  lbx_ErrorID.Clear;

  bbt_Upload.Enabled  := False;
  bbt_Process.Enabled := False;

  ed_OpenFile.Clear;

  CDSet1.Close;
  CDSet_ID.Close;
end;

procedure TGB6170S.bbt_QueryClick(Sender: TObject);
var
  sDate : String;
begin
     if Length(ed_ID.Text) <> 5 then
     begin
          ShowMessage('개인번호를 제대로 입력하여 주십시요!');
          ed_ID.SelectAll;
          ed_ID.SetFocus;
          exit;
     end;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 처리중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          sDate := DateToStr2(dtp_DT.DateTime);

          {퇴직내역 가져오기}
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        : gba_sel_GBRETIRT                                    |
          //#|      Description     : 퇴직내역테이블을 조회한다.                          |
          //#|      Relational Table: GBRETIRT, GBYRADJT                                  |
          //#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  /*개인번호*/		      A.ID	ID,    ');
               Sql.Add('  	      /*퇴직일자*/			    RET_DT,      ');
               Sql.Add('  	      /*작업일자*/			    ADJMT_DT,    ');
               Sql.Add('  	      /*중간퇴직일자*/		  MID_RET_DT,  ');
               Sql.Add('  	      /*직종코드*/			    JOBTYPE_CD,  ');
               Sql.Add('  	      /*성명*/			        NM,          ');
               Sql.Add('  	      /*주민등록번호*/		  SSN,         ');
               Sql.Add('  	      /*직종구분*/			    JOBTYPE1_CD, ');
               Sql.Add('  	      /*직급코드*/			    POSRK_CD,    ');
               Sql.Add('  	      /*책임회계단위코드*/	COST_UNT_CD, ');
               Sql.Add('  	      /*현재직책코드*/		  CU_DUTY_CD,  ');
               Sql.Add('  	      /*호봉*/			        PYSTEP,      ');
               Sql.Add('  	      /*입사일자*/			    IN_HOSPI_DT, ');
               Sql.Add('  	      /*연락처전화번호*/		TELEPHONE,   ');
               Sql.Add('  	      /*주소*/		B.ADDR	  ADDR,        ');
               Sql.Add('  	      /*퇴직사유*/			    RET_RSN,     ');
               Sql.Add('  	      /*총근무일수*/			  T_WK_DAYS,   ');
               Sql.Add('  	      /*퇴직수당*/			    RET_ALW,     ');
               Sql.Add('  	      /*퇴직소득공제*/		  RET_INCM_D,  ');
               Sql.Add('  	      /*퇴직소득과세표준*/	RET_INCM_T,  ');
               Sql.Add('  	      /*평균과세표준*/		  AVR_TAXST,   ');
               Sql.Add('  	      /*연평균산출세액*/		EXP_WORKAT,  ');
               Sql.Add('  	      /*산출세액*/			    COMPUT_TAX,  ');
               Sql.Add('  	      /*세액공제*/			    TAXD,        ');
               Sql.Add('  	      /*갑근세*/			      GATAX,       ');
               Sql.Add('  	      /*주민세*/			      RES_TAX,     ');
               Sql.Add('  	      /*감액월수*/			    DB_MON_CNT,  ');
               Sql.Add('  	      /*파견월수*/			    PA_MON_CNT,  ');
               Sql.Add('  	      /*누적월수*/			    ACCU_MON,    ');
               Sql.Add('  	      /*누적년수*/			    ACCU_YR,     ');
               Sql.Add('  	      /*퇴직금적용율*/		  RETMN_APP,   ');
               Sql.Add('  	      /*잔여개월을 1년으로*/YEAR_YN,     ');
               Sql.Add('  	      /*명예퇴직여부*/		  HRET_YN,     ');
               Sql.Add('  	      /*명예퇴직수당*/		  HRET_ALW,    ');
               Sql.Add('  	      /*단체퇴직보험금*/		RINSU_MONY,  ');
               Sql.Add('  	      /*년월차*/			      YMVAC,       ');
               Sql.Add('  	      /*평균임금*/			    AVR_SALARY,  ');
               Sql.Add('  	      /*퇴직금*/			      RET_MONY,    ');
               Sql.Add('  	      /*상여금별도지급*/		B_OTH_PY,    ');
               Sql.Add('  	      /*휴일별도지급*/		  HOLI_PY,     ');
               Sql.Add('  	      /*시간외별도지급*/		OT_PY,       ');
               Sql.Add('  	      /*야간별도지급*/		  NGT_PY,      ');
               Sql.Add('  	      /*국민연금퇴직전환금본원부담*/	NPEN_BON, ');
               Sql.Add('  	      /*국민연금퇴직전환금파견부담*/	NPEN_PA,  ');
               Sql.Add('  	      /*급식비 환입*/		    MEAL_SPRT_RET,      ');
               Sql.Add('  	      /*교통비 환입*/		    TRAF_SPRT_RET,      ');
               Sql.Add('  	      /*월차수당 환입*/		  NOREST_RET,         ');
               Sql.Add('  	      /*의료보험료*/			  CAREINS_MN,         ');
               Sql.Add('  	      /*급여 환입*/			    PY_RET,             ');
               Sql.Add('  	      /*세액공제(환입)*/		TAX_RET,            ');
               Sql.Add('  	      /*채권압류금*/			  CREDIT_ATTMONY,     ');
               Sql.Add('  	      /*통상임금*/			    NORMAL_SAL,         ');
               Sql.Add('  	      /*퇴직금실입금액*/                        ');
               Sql.Add('  		    REAL_RET_MN - CREDIT_ATTMONY	REAL_RET_MN,');
               Sql.Add('  	      /*원천징수용 누적월수*/	RPT_ACCU_MON,     ');
               Sql.Add('  	      /*원천징수용 누적년수*/	RPT_ACCU_YR,      ');
               Sql.Add('  	      /*잔여개월분금액*/		RPT_MON_MONY,       ');
               Sql.Add('  	      /*감액금액*/			    RPT_MINUS_MONY,     ');
               Sql.Add('  	      /*96년이후 근무일수*/	RPT_96_TERM,        ');
               Sql.Add('  	      /*명예퇴직시 정년까지의 월수*/	RPT_HRET_RMD_MON, ');
               Sql.Add('  	      /*퇴직수당 적용율*/		RPT_RET_ALW_APP,    ');
               Sql.Add('  	      /*보라매부담 퇴직금*/	RPT_BORA_RET_MONY,  ');
               Sql.Add('  	      /*보라매부담 퇴직수당*/	RPT_BORA_RET_ALW, ');
               Sql.Add('  	      /*보라매부담 명예퇴직수당*/RPT_BORA_HRET_ALW,     ');
               Sql.Add('  	      /*수정일*/			      EDIT_DT,            ');
               Sql.Add('  	   					                EDIT_ID             ');
               Sql.Add('   FROM                                             ');
               Sql.Add('  	(    /*퇴직내역*/                               ');
               Sql.Add('  	  SELECT * FROM  GBRETIRT                       ');
               Sql.Add('        WHERE ID  = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)  ');
               Sql.Add('  	    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(sDate) + ''' || ''%'',ADJMT_DT)) A, ');
               Sql.Add('  	(    /*연말정산 주소*/                                             ');
               Sql.Add('  	  SELECT ID, RTRIM(ADDR2)||'' ''||RTRIM(ADDR) ADDR              ');
               Sql.Add('  	  FROM GBYRADJT                                                ');
               Sql.Add('  	  WHERE ID  = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)   ');
               Sql.Add('  	    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(sDate) + ''' ||''%'',ADJMT_DT)) B   ');
               Sql.Add('   WHERE A.ID = B.ID   ');
               memo1.text := '';
               memo1.text := Sql.Text;
               Open;
          end;
          // 퇴직내역이 있을시 작업일자 검사
          if CDSet1.RecordCount > 0 Then
          begin
               if sDate <> CDSet1ADJMT_DT.Value Then
               begin
                    MessageDlg('작업일자 : ' + InsertBar(CDSet1ADJMT_DT.Value) + chr(13) + chr(13)+
                               '위의 작업일자로 퇴직내역이 입력되어 있습니다!',mtInformation,[mbOK],0);
                    dtp_DT.DateTime := StrToDate2(CDSet1ADJMT_DT.Value);
               end;

               bbt_Upload.Enabled := True;
          end
          else
          begin
               ShowMessage('퇴직내역이 존재하지 않습니다!');
               bbt_ClearClick(Sender);
               ed_ID.SelectAll;
               ed_ID.SetFocus;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB6170S.bbt_UploadClick(Sender: TObject);
var
  sID : String;
  i, j : SmallInt;
begin
     Opdlg_File.Options := [ofFileMustExist];
     Opdlg_File.Filter := 'All files (*.*)|*.*|'+
                          'Text files (*.txt)|*.TXT|';

     if Opdlg_file.Execute then
     begin
          ed_OpenFile.Text := ( Opdlg_File.FileName );
          lbx_ID.Items.LoadFromFile(Opdlg_File.FileName);
          lbx_ErrorID.Clear;
     end
     else
          exit;

     if Length(Trim(ed_OpenFile.Text)) = 0 then
     begin
          ShowMessage('입력할 파일을 선택하십시요!');
          Exit;
     end;

     if not FileExists(Trim(ed_OpenFile.Text))then
     begin
          ShowMessage('파일이 존재하지 않습니다. 확인하세요!');
          Exit;
     end;


     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 대상 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          CDSet_ID.Close;
          DBGrid1.DataSource := nil;

          for i := 0 to lbx_ID.Items.Count - 1 do
          begin
               sID := Copy(Trim(lbx_ID.Items[i]),1,5);

               // 급여기본정보 Table에서 해당 개인의 정보 가져오기
               CDSet_Comm.Active := False;
               CDSet_Comm.Parameters.ParamByName('ID_IN').Value    :=  Trim(sID);
               CDSet_Comm.Active := True;

               //if GBDMS.CDSet_Comm.RecordCount < 0 then
               if Trim(CDSet_Comm.FieldByName('ID').AsString) = '' then
               begin
                    lbx_ErrorID.Items.Add(sID);
               end
               else
               begin
                    if CDSet_ID.Active then  // 만약 CDSet_ID가 열려있다면-즉,CDSet_ID에 data가 있다면
                    begin                             //loCaseInsensitive
                         if CDSet_ID.Locate('ID',sID,[]) = False then
                         begin
                              {개인정보를 CDSet_ID에 추가}
                              CDSet_ID.Append;
                              for j := 0 to CDSet_Comm.FieldCount - 4 do
                                   CDSet_ID.Fields[j].Value := CDSet_Comm.Fields[j].Value;
                              CDSet_ID.Post;
                         end;
                    end
                    else  {CDSet_ID에 처음 data가 들어갈때}
                    begin
                              //CDSet_ID.CloneCursor(GBDMS.CDSet_Comm, False);
                         CDSet_ID.Clone(CDSet_Comm, ltUnspecified);
                         CDSet_ID.Active := True;
                    end;
               end;
          end;

          if CDSet_ID.Active then
          begin
               if CDSet_ID.RecordCount > 0 Then
               begin
                         bbt_Process.Enabled := True;
                         lb_Cnt.Caption := IntToStr(CDSet_ID.RecordCount);
                         CDSet_ID.First;
                         DBGrid1.DataSource := DS_ID;
               end
               else
                         bbt_Process.Enabled := False;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB6170S.bbt_ProcessClick(Sender: TObject);
var
  sDate, sID : String;
  i : SmallInt;
  iResult : integer;
begin
     if MessageDlg('일괄입력 처리를 하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYes Then
     begin

          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 처리중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               sDate := DateToStr2(dtp_DT.DateTime);

               for i := 1 to CDSet_ID.RecordCount do
               begin
                    CDSet_ID.RecNo := i;
                    sID := CDSet_IDID.Value;

                    {퇴직내역 자료 삭제}
                    iResult := FGBRETIRT_D1(sID, sDate);
                    {퇴직금세부내역 자료 삭제}
                    iResult := FGBRETDTT_D1(sID, sDate);

                    // 퇴직내역 자료 삽입
                    //#+----------------------------------------------------------------------------+
                    //#|      RPC Name        :                                 |
                    //#|      Description     : 퇴직내역테이블에 추가한다.                          |
                    //#|                        전공의 퇴직자 일괄 입력에서 사용                    |
                    //#|      Relational Table: GBRETIRT                                            |
                    //#+----------------------------------------------------------------------------+
                    iresult := GBRETIRT6170_I1(s_UserId, ed_ID.Text, sDate, sID);
                    // 퇴직금세부내역 자료 삽입
                    //#+----------------------------------------------------------------------------+
                    //#|      RPC Name        :                                 |
                    //#|      Description     : 퇴직금세부내역테이블에 추가한다.                    |
                    //#|                        전공의 퇴직자 일괄 입력에서 사용                    |
                    //#|      Relational Table: GBRETDTT                                            |
                    //#+----------------------------------------------------------------------------+
                    iResult := GBRETDTT6170_I1(s_UserId, ed_ID.Text, sDate, sID);
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
          MessageDlg('일괄입력 처리를 완료하였습니다.',mtInformation,[mbOK],0);
          CDSet_ID.First;
     end;
end;

procedure TGB6170S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB6170S.ed_IDChange(Sender: TObject);
begin
  bbt_ClearClick(Sender);
end;

end.
