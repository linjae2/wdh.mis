unit SMRUSUGA;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls;

type
  TSMRFSUGA = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    BitBtnClose: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    PanelSUGA: TPanel;
    PanelENG: TPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    Panel17: TPanel;
    Panel18: TPanel;
    Panel23: TPanel;
    Panel25: TPanel;
    Panel26: TPanel;
    Panel27: TPanel;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    ComboBox3: TComboBox;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    ComboBox4: TComboBox;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    ComboBox5: TComboBox;
    ComboBox6: TComboBox;
    ComboBox7: TComboBox;
    ComboBox8: TComboBox;
    ComboBox9: TComboBox;
    ComboBox10: TComboBox;
    Edit12: TEdit;
    Edit13: TEdit;
    DateTimePicker1: TDateTimePicker;
    BitBtn2: TBitBtn;
    BitBtn4: TBitBtn;
    ComboBox11: TComboBox;
    Panel19: TPanel;
    Panel20: TPanel;
    ComboBox12: TComboBox;
    Panel21: TPanel;
    ComboBox13: TComboBox;
    Panel22: TPanel;
    ComboBox14: TComboBox;
    BitBtn5: TBitBtn;
    Panel24: TPanel;
    Panel28: TPanel;
    Panel29: TPanel;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Image1: TImage;
    Image2: TImage;
    Panel30: TPanel;
    Edit17: TEdit;
    Panel31: TPanel;
    Edit18: TEdit;
    Panel32: TPanel;
    Edit19: TEdit;
    PanelMsg: TPanel;
    Panel34: TPanel;
    procedure ControlClick(Sender: TObject);
    procedure ControlKeyPress(Sender: TObject; var Key: Char);
    procedure ControlExit(Sender: TObject);
    procedure BitBtnCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure ComboBox4Click(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
    oBeforeControl: TObject;
    procedure Get_ComboGrp;
    procedure StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
    { Private declarations }
  public
    procedure ClearALL;
    procedure SEL_ACSUGAMT;
    procedure SEL_SLXITEMT;
    
    procedure SEL_SRXEXCDT;
    procedure SEL_DG;
    procedure SEL_IJ;
    procedure SEL_MDXDIEMT;
    procedure SEL_SLXBCODT;
  end;

var
  SMRFSUGA: TSMRFSUGA;

implementation

{$R *.DFM}

uses smr_dta_server_c, SMRUSLIP, SMRUCOMM, ComFunc, DLLUnit;

procedure TSMRFSUGA.ControlClick(Sender: TObject);
begin
  if Sender is TCustomEdit then
    if Sender <> oBeforeControl then begin
      TCustomEdit(Sender).SelectAll;
      oBeforeControl := Sender;
    end;
end;

procedure TSMRFSUGA.ControlKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    if Sender is TWinControl then begin
      SelectNext(TWinControl(Sender), TRUE, TRUE);
      Key := #0;
    end;
end;

procedure TSMRFSUGA.ControlExit(Sender: TObject);
begin
  oBeforeControl := Sender;
end;

procedure TSMRFSUGA.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TSMRFSUGA.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFSUGA := nil;
end;

procedure TSMRFSUGA.BitBtn2Click(Sender: TObject);
var
  rows: integer;
  va_suganame: Variant;
  va_sugagrp: Variant;
  va_recdtype: Variant;
  va_inputtyp: Variant;
  va_slipcode: Variant;
  va_meddept1: Variant;
  va_meddept2: Variant;
  va_ordyn: Variant;
  va_formgubn1: Variant;
  va_formgubn2: Variant;
  va_unitqty: Variant;
  va_icdtcode: Variant;
  va_efectcode: Variant;
  va_checkqty: Variant;
  va_abcino: Variant;
  va_dostype: Variant;
  va_drugtype: Variant;
  va_drugkind: Variant;
  va_opinion: Variant;
  va_prexamyn: Variant;
  va_spccode1: Variant;
  va_spccode2: Variant;
  va_unitpri: Variant;
  va_rsvyn: Variant;
  va_firstyn: Variant;
  va_secondyn: Variant;
  va_dentyn: Variant;
  va_appldate: Variant;
  va_count: Variant;
  va_emcyn: Variant;
  va_ctcode: Variant;
  va_seqct: Variant;
  va_slpitmyn: Variant;
  va_sutkflag: Variant;
  va_itemcode: Variant;
begin
  ClearALL;

  //보험수가존재여부 확인
  rows := acsuga_yn(Edit1.Text, va_count);
  PanelMsg.Caption := '';
  if va_count[0] = 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '보험과 suga 없음';
  end;

  //처방수가존재여부 확인
  rows := suga_select(Edit1.Text,
    va_suganame, va_sugagrp, va_recdtype,
    va_inputtyp, va_slipcode, va_meddept1,
    va_meddept2, va_ordyn, va_formgubn1,
    va_formgubn2, va_unitqty, va_icdtcode,
    va_efectcode, va_checkqty, va_abcino,
    va_dostype, va_drugtype, va_drugkind,
    va_opinion, va_prexamyn, va_spccode1,
    va_spccode2, va_unitpri, va_rsvyn,
    va_firstyn, va_secondyn, va_dentyn,
    va_appldate, va_emcyn, va_ctcode,
    va_seqct, va_slpitmyn, va_sutkflag, va_itemcode);

  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;
  //화면에 보낸다.
  Edit2.Text := va_suganame[0];
  StrToCombo(va_sugagrp[0], ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  Edit3.Text := va_slipcode[0];
  Edit4.Text := va_meddept1[0];
  Edit5.Text := va_meddept2[0];
  StrToCombo(va_ordyn[0], ComboBox4, 1);
  Edit6.Text := va_formgubn1[0];
  Edit7.Text := va_formgubn2[0];
  Edit8.Text := va_unitqty[0];
  Edit9.Text := va_icdtcode[0];
  Edit10.Text := va_efectcode[0];
  Edit11.Text := va_checkqty[0];
  Edit17.Text := va_slpitmyn[0];
  Edit18.Text := va_sutkflag[0];
  StrToCombo(va_abcino[0], ComboBox5, 1);
  StrToCombo(va_dostype[0], ComboBox6, 1);
  StrToCombo(va_drugtype[0], ComboBox7, 1);
  StrToCombo(va_drugkind[0], ComboBox8, 1);
  StrToCombo(va_opinion[0], ComboBox9, 1);
  StrToCombo(va_prexamyn[0], ComboBox10, 1);
  Edit12.Text := va_spccode1[0];
  Edit13.Text := va_spccode2[0];
  if va_appldate[0] = '' then
    DateTimePicker1.Date := Now()
  else
    DateTimePicker1.Date := StrToDate(va_appldate[0]);
  StrToCombo(va_rsvyn[0], ComboBox11, 1);
  StrToCombo(va_firstyn[0], ComboBox12, 1);
  StrToCombo(va_secondyn[0], ComboBox13, 1);
  StrToCombo(va_dentyn[0], ComboBox14, 1);

  Edit14.Text := va_emcyn[0];
  Edit15.Text := va_ctcode[0];
  Edit16.Text := va_seqct[0];
  Edit19.Text := va_itemcode[0];
end;

procedure TSMRFSUGA.FormCreate(Sender: TObject);
begin
  //처방분류를 ComboBox에 가져온다.
  Get_ComboGrp;

  //화면을 지운다.
  ClearALL;
end;

procedure TSMRFSUGA.Get_ComboGrp;
var
  i, rows: integer;
var
  va_sugagrp: Variant;
var
  va_sugagrpnm: Variant;
begin
  //RPC CALL
  rows := sugr_select(va_sugagrp, va_sugagrpnm);

  //일단 지운후 값을 채운다.
  ComboBox1.Clear;
  for i := 0 to rows - 1 do begin
    ComboBox1.Items.Add(va_sugagrp[i] + ' ' + va_sugagrpnm[i]);
  end;
end;

//String값을 ComBoBox의 지정위치까지의 값과 비교후 하여 ComboBox를 선택한다.

procedure TSMRFSUGA.StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
var
  i: integer;
begin
  for i := 0 to Sender.Items.Count - 1 do begin
    if Sender.Items[i] = '' then Continue;

    if temp_str = copy(Sender.Items[i], 1, pos) then begin
      //Sender.Text := Sender.Items[i];
      Sender.ItemIndex := i;
      exit;
    end;
  end;
  Sender.Text := '';
end;

procedure TSMRFSUGA.BitBtn1Click(Sender: TObject);
var
  rows: integer;
  va_count: Variant;
  v_appldate: string;
  va_suganame, va_sugagrp, va_recdtype, va_inputtyp,
    va_slipcode, va_meddept1, va_meddept2, va_ordyn,
    va_formgubn1, va_formgubn2, va_unitqty, va_icdtcode,
    va_efectcode, va_checkqty, va_abcino, va_dostype,
    va_drugtype, va_drugkind, va_opinion, va_prexamyn,
    va_spccode1, va_spccode2, va_unitpri, va_rsvyn,
    va_firstyn, va_secondyn, va_dentyn, va_appldate: Variant;
begin
  v_appldate := FormatDateTime('yyyy/mm/dd', DateTimePicker1.Date);

  rows := suga_cnt(Edit1.Text, va_count);
  if IsRpcError('suga_cnt', rows) then Exit;

  if va_count[0] = '0' then begin
    ShowMessage('보험수가에 미등록된 코드입니다.!!!');
    exit;
  end;

  //SINGLE이면서 협진료인 경우 처방가능을 'Y'로 할때 경고MESSAGE를 보인다.
  rows := smr_ordyn(Edit1.Text, va_count);
  //ShowMessage(va_count[0]);
  //exit;
  if (va_count[0] = 1) and (ComboBox4.Text = 'Y') then begin
    if MessageDlg('협진료(SINGLE)을 처방가능으로 하시겠습니까?',
      mtWarning, [mbYes, mbNo], 0) = mrNO then exit;
  end;

  //공통적으로 반드시 있어야 하는 값을 Check한다.
  if (Edit1.Text = '') or (Edit2.Text = '') or
    (ComboBox1.Text = '') or (ComboBox4.Text = '') then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '공통필수항목(1,2,3,6)이 누락.';
    exit;
  end;

  //약주사 항목시 반드시 있어야 하는 값을 Check한다.
  if (Copy(ComboBox1.Text, 1, 3) = 'DG1') or
    (Copy(ComboBox1.Text, 1, 3) = 'IJ1') then begin
    if (ComboBox5.Text = '') or
      (ComboBox6.Text = '') or
      (ComboBox7.Text = '') or
      (ComboBox8.Text = '') or
      (Edit6.Text = '') or
      (Edit7.Text = '') or
      (Edit8.Text = '') or
      (Edit10.Text = '') or
      (Edit11.Text = '') then begin
      PanelMsg.Caption := '';
      MessageBeep(MB_ICONEXCLAMATION);
      PanelMsg.Caption := '약/주사 필수항목(A,B,C,D,E,F,H,I,J)이 누락!!!.';
      exit;
    end;
  end;

  //수정한다.
  rows := suga_update(
    Edit2.Text,
    copy(ComboBox1.Text, 1, 3),
    copy(ComboBox2.Text, 1, 1),
    copy(ComboBox3.Text, 1, 1),
    Edit3.Text,
    Edit4.Text,
    Edit5.Text,
    copy(ComboBox4.Text, 1, 1),
    Edit6.Text,
    Edit7.Text,
    Edit8.Text,
    Edit9.Text,
    Edit10.Text,
    Edit11.Text,
    copy(ComboBox5.Text, 1, 1),
    copy(ComboBox6.Text, 1, 1),
    copy(ComboBox7.Text, 1, 1),
    copy(ComboBox8.Text, 1, 1),
    copy(ComboBox9.Text, 1, 1),
    copy(ComboBox10.Text, 1, 1),
    Edit12.Text,
    Edit13.Text,
    '',
    copy(ComboBox11.Text, 1, 1),
    'Y',
    'Y',
    'Y',
    v_appldate,
    Edit1.Text);

  if IsRpcError('suga_update', rows) then Exit;

  PanelMsg.Caption := '';
  if rows > 0 then
    PanelMsg.Caption := '정상적으로 수정작업이 처리되었습니다!!!'
  else begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '수정실패:전산실로 연락하십시요!!!';
  end;
end;

procedure TSMRFSUGA.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  Edit1.Text := uppercase(Edit1.Text);
  rows := suga_delete(Edit1.Text);
  PanelMsg.Caption := '';
  if rows > 0 then
    PanelMsg.Caption := '정상적으로 삭제작업이 되었습니다.'
  else if rows = 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '삭제실패:존재하지 않는 코드입니다.!!!';
  end
  else begin
    MessageBeep(MB_ICONEXCLAMATION);
    ShowMessage('삭제실패:시스템에 문제가 있습니다.');
  end;
end;

procedure TSMRFSUGA.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = 13 then BitBtn2Click(Sender);
end;

procedure TSMRFSUGA.BitBtn4Click(Sender: TObject);
begin
  if (SMRFSLIP = nil) then
    Application.CreateForm(TSMRFSLIP, SMRFSLIP);
  SMRFSLIP.ShowModal;
end;

procedure TSMRFSUGA.ClearALL;
begin
  //화면을 지운다.
  Edit2.Text := '';
  Edit3.Text := '';
  Edit4.Text := '';
  Edit5.Text := '';
  Edit6.Text := '';
  Edit7.Text := '';
  Edit8.Text := '';
  Edit9.Text := '';
  Edit10.Text := '';
  Edit11.Text := '';
  Edit12.Text := '';
  Edit13.Text := '';
  Edit14.Text := '';
  Edit15.Text := '';
  Edit16.Text := '';
  Edit17.Text := '';
  Edit18.Text := '';
  Edit19.Text := '';
  ComboBox2.ItemIndex := 0;
  ComboBox3.ItemIndex := 0;
  ComboBox4.ItemIndex := 0;
  ComboBox5.ItemIndex := 0;
  ComboBox6.ItemIndex := 0;
  ComboBox7.ItemIndex := 0;
  ComboBox8.ItemIndex := 0;
  ComboBox9.ItemIndex := 0;
  ComboBox10.ItemIndex := 0;
  ComboBox11.ItemIndex := 0;
  ComboBox12.ItemIndex := 0;
  ComboBox13.ItemIndex := 0;
  ComboBox14.ItemIndex := 0;
  DateTimePicker1.Date := Now();
end;

procedure TSMRFSUGA.BitBtn5Click(Sender: TObject);
var
  rt: string;
begin
  //화면입력상태를 확인한다.
  PanelMsg.Caption := '';
  
  if (Edit1.Text = '') or (ComboBox1.Text = '') then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '수가코드(1)와 수가분류(3)를 입력후 조회하세요.!!!';
    exit;
  end;

  //수가분류별로 자료를 가져온다.
  rt := uppercase(copy(ComboBox1.Text, 1, 3));
  
  if (rt = 'AN1') or (rt = 'OP1') or (rt = 'MA1') or
    (rt = 'PSY') or (rt = 'TP1') then
    SEL_ACSUGAMT
  else if (rt = 'BL1') or (rt = 'BP1') or
    (rt = 'BP2') or (rt = 'BN1') then
    SEL_SLXITEMT
  else if (rt = 'BS1') or (rt = 'BN2') or
    (rt = 'BR1') or (rt = 'PH1') then
    SEL_SRXEXCDT
  else if (rt = 'DG1') then
    SEL_DG
  else if (rt = 'IJ1') then
    SEL_IJ
  else if (rt = 'BL2') then
    SEL_SLXBCODT
  else if (rt = 'DT1') or (rt = 'DIE') then
    SEL_MDXDIEMT;
end;

procedure TSMRFSUGA.SEL_ACSUGAMT;
var
  rows: integer;
  v_sugacode: string;
  va_sugagrp: Variant;
  va_suganame: Variant;
  va_recdtype: Variant;
  va_inputtyp: Variant;
begin
  //조건이 될 값을 구한다.
  v_sugacode := Edit1.Text;
  v_sugacode := uppercase(v_sugacode);

  //RPC CALL
  rows := suga_acsugamt(v_sugacode,
    va_sugagrp,
    va_suganame,
    va_recdtype,
    va_inputtyp);

  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;

  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(va_sugagrp[0], ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
end;

procedure TSMRFSUGA.SEL_SLXITEMT;
var
  rows: integer;
  v_sugacode, v_sugagrp: string;
  va_suganame: Variant;
  va_recdtype: Variant;
  va_inputtyp: Variant;
  va_ordyn: Variant;
  va_prexamyn: Variant;
  va_spccode1: Variant;
  va_spccode2: Variant;
  va_rsvexayn: Variant;
begin
  //조건이 될 값을 구한다.
  Edit1.Text := uppercase(Edit1.Text);
  v_sugacode := Edit1.Text;
  v_sugagrp := uppercase(copy(ComboBox1.Text, 1, 3));

  //RPC CALL
  rows := suga_slxitemt(v_sugacode, v_sugagrp,
    va_suganame,
    va_recdtype,
    va_inputtyp,
    va_ordyn,
    va_prexamyn,
    va_spccode1,
    va_spccode2,
    va_rsvexayn);

  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;

  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(v_sugagrp, ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  //추가사항
  StrToCombo(va_ordyn[0], ComboBox4, 1);
  StrToCombo(va_prexamyn[0], ComboBox10, 1);
  Edit12.Text := va_spccode1[0];
  Edit13.Text := va_spccode2[0];
  StrToCombo(va_rsvexayn[0], ComboBox11, 1);
end;

procedure TSMRFSUGA.SEL_SRXEXCDT;
var
  rows: integer;
var
  v_sugacode, v_sugagrp: string;
var
  va_suganame: Variant;
var
  va_recdtype: Variant;
var
  va_inputtyp: Variant;
var
  va_ordyn: Variant;
var
  va_opinion: Variant;
var
  va_roomcode: Variant;
begin
  //조건이 될 값을 구한다.
  Edit1.Text := uppercase(Edit1.Text);
  v_sugacode := Edit1.Text;
  v_sugagrp := uppercase(copy(ComboBox1.Text, 1, 3));

  //RPC CALL
  rows := suga_srxexcdt(v_sugacode, v_sugagrp,
    va_suganame,
    va_recdtype,
    va_inputtyp,
    va_ordyn,
    va_opinion,
    va_roomcode);

  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;

  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(v_sugagrp, ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  //추가사항
  Edit4.Text := va_roomcode[0];
  StrToCombo(va_ordyn[0], ComboBox4, 1);
  StrToCombo(va_opinion[0], ComboBox9, 1);
end;

procedure TSMRFSUGA.SEL_DG;
var
  rows: integer;
  v_sugacode, v_sugagrp: string;
  va_suganame: Variant;
  va_recdtype: Variant;
  va_inputtyp: Variant;
  va_ordyn: Variant;
  va_bottunit: Variant;
  va_tablunit: Variant;
  va_tablqty: Variant;
  va_efccode: Variant;
  va_chkqty: Variant;
  va_dostype: Variant;
  va_drugtype: Variant;
  va_drugkind: Variant;
  va_abcino: Variant;
  va_hosp1: Variant;
  va_hosp2: Variant;
  va_hosp3: Variant;
begin
  //조건이 될 값을 구한다.
  Edit1.Text := uppercase(Edit1.Text);
  v_sugacode := Edit1.Text;
  v_sugagrp := uppercase(copy(ComboBox1.Text, 1, 3));

  //RPC CALL
  rows := suga_sddgcdmt_dg(v_sugacode,
    va_suganame,
    va_recdtype,
    va_inputtyp,
    va_ordyn,
    va_bottunit,
    va_tablunit,
    va_tablqty,
    va_efccode,
    va_chkqty,
    va_dostype,
    va_drugtype,
    va_drugkind,
    va_abcino,
    va_hosp1,
    va_hosp2,
    va_hosp3);

  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;
  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(v_sugagrp, ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  //추가사항
  StrToCombo(va_ordyn[0], ComboBox4, 1);
  Edit6.Text := va_bottunit[0];
  Edit7.Text := va_tablunit[0];
  Edit8.Text := va_tablqty[0];
  Edit10.Text := va_efccode[0];
  Edit11.Text := va_chkqty[0];
  StrToCombo(va_dostype[0], ComboBox6, 1);
  StrToCombo(va_drugtype[0], ComboBox7, 1);
  StrToCombo(va_drugkind[0], ComboBox8, 1);
  StrToCombo(va_abcino[0], ComboBox5, 1);
  StrToCombo(va_hosp1[0], ComboBox12, 1);
  StrToCombo(va_hosp2[0], ComboBox13, 1);
  StrToCombo(va_hosp3[0], ComboBox14, 1);
end;

procedure TSMRFSUGA.SEL_IJ;
var
  rows: integer;
var
  v_sugacode, v_sugagrp: string;
var
  va_suganame: Variant;
var
  va_recdtype: Variant;
var
  va_inputtyp: Variant;
var
  va_ordyn: Variant;
var
  va_bottunit: Variant;
var
  va_tablunit: Variant;
var
  va_tablqty: Variant;
var
  va_efccode: Variant;
var
  va_chkqty: Variant;
var
  va_dostype: Variant;
var
  va_drugtype: Variant;
var
  va_drugkind: Variant;
var
  va_abcino: Variant;
var
  va_hosp1: Variant;
var
  va_hosp2: Variant;
var
  va_hosp3: Variant;
begin
  //조건이 될 값을 구한다.
  Edit1.Text := uppercase(Edit1.Text);
  v_sugacode := Edit1.Text;
  v_sugagrp := uppercase(copy(ComboBox1.Text, 1, 3));

  //RPC CALL
  rows := suga_sddgcdmt_ij(v_sugacode,
    va_suganame,
    va_recdtype,
    va_inputtyp,
    va_ordyn,
    va_bottunit,
    va_tablunit,
    va_tablqty,
    va_efccode,
    va_chkqty,
    va_dostype,
    va_drugtype,
    va_drugkind,
    va_abcino,
    va_hosp1,
    va_hosp2,
    va_hosp3);

  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;
  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(v_sugagrp, ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  //추가사항
  StrToCombo(va_ordyn[0], ComboBox4, 1);
  Edit6.Text := va_bottunit[0];
  Edit7.Text := va_tablunit[0];
  Edit8.Text := va_tablqty[0];
  Edit10.Text := va_efccode[0];
  Edit11.Text := va_chkqty[0];
  StrToCombo(va_dostype[0], ComboBox6, 1);
  StrToCombo(va_drugtype[0], ComboBox7, 1);
  StrToCombo(va_drugkind[0], ComboBox8, 1);
  StrToCombo(va_abcino[0], ComboBox5, 1);
  StrToCombo(va_hosp1[0], ComboBox12, 1);
  StrToCombo(va_hosp2[0], ComboBox13, 1);
  StrToCombo(va_hosp3[0], ComboBox14, 1);
end;

procedure TSMRFSUGA.SEL_SLXBCODT;
var
  rows: integer;
var
  v_sugacode, v_sugagrp: string;
var
  va_suganame: Variant;
var
  va_recdtype: Variant;
var
  va_inputtyp: Variant;
var
  va_ordyn: Variant;
begin
  //조건이 될 값을 구한다.
  Edit1.Text := uppercase(Edit1.Text);
  v_sugacode := Edit1.Text;
  v_sugagrp := uppercase(copy(ComboBox1.Text, 1, 3));

  //RPC CALL
  rows := suga_slxbcodt(v_sugacode,
    va_suganame,
    va_recdtype,
    va_inputtyp,
    va_ordyn);

  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;
  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(v_sugagrp, ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  //추가사항
  StrToCombo(va_ordyn[0], ComboBox4, 1);
end;

procedure TSMRFSUGA.SEL_MDXDIEMT;
var
  rows: integer;
var
  v_sugacode, v_sugagrp: string;
var
  va_suganame: Variant;
var
  va_recdtype: Variant;
var
  va_inputtyp: Variant;
var
  va_ordyn: Variant;
begin
  //조건이 될 값을 구한다.
  Edit1.Text := uppercase(Edit1.Text);
  v_sugacode := Edit1.Text;
  v_sugagrp := uppercase(copy(ComboBox1.Text, 1, 3));

  //RPC CALL
  rows := suga_mdxdiemt(v_sugacode, v_sugagrp,
    va_suganame,
    va_recdtype,
    va_inputtyp,
    va_ordyn);
  PanelMsg.Caption := '';
  if rows <= 0 then begin
    MessageBeep(MB_ICONEXCLAMATION);
    PanelMsg.Caption := '해당자료가 없읍니다.!!!';
    exit;
  end;
  //일단화면을 지운다.
  ClearALL;

  //화면에 보낸다.
  Edit1.Text := v_sugacode;
  Edit2.Text := va_suganame[0];
  StrToCombo(v_sugagrp, ComboBox1, 3);
  StrToCombo(va_recdtype[0], ComboBox2, 1);
  StrToCombo(va_inputtyp[0], ComboBox3, 1);
  //추가사항
  StrToCombo(va_ordyn[0], ComboBox4, 1);
end;

procedure TSMRFSUGA.ComboBox4Click(Sender: TObject);
var
  va_count: Variant;
var
  rows: integer;
begin
  if ComboBox4.Text = 'Y' then begin
    rows := suga_cntwj(Edit1.Text, va_count);
    if IsRpcError('suga_cntwj', rows) then Exit;
    if va_count[0] = '0' then begin
      ShowMessage('보험과/각실에서 처방가능으로 등록되지 않았습니다.');
      StrToCombo('N', ComboBox4, 1);
    end;
  end;
end;

procedure TSMRFSUGA.Image1Click(Sender: TObject);
var
  rows, rows1: integer;
var
  va_sugacode: Variant;
begin
  //보험수가존재여부 확인후 화면에 코드를 보낸다.
  PanelMsg.Caption := '';
  rows := suga_before(Edit1.Text, va_sugacode);
  if va_sugacode[0] = '' then begin
    rows1 := suga_last(va_sugacode);
    if IsRpcError('suga_last', rows1) then Exit;
    if rows1 < 0 then begin
      PanelMsg.Caption := '더이상 자료가 없읍니다';
      exit;
    end;
  end;

  Edit1.Text := va_sugacode[0];
  ClearALL;
  BitBtn2Click(Sender);
end;

procedure TSMRFSUGA.Image2Click(Sender: TObject);
var
  rows, rows1: integer;
var
  va_sugacode: Variant;
begin
  PanelMsg.Caption := '';
  rows := suga_after(Edit1.Text, va_sugacode);

  if va_sugacode[0] = '' then begin
    rows1 := suga_first(va_sugacode);
    if IsRpcError('suga_first', rows1) then Exit;
    if rows1 < 0 then begin
      PanelMsg.Caption := '더이상 자료가 없읍니다';
      exit;
    end;
  end;

  Edit1.Text := va_sugacode[0];
  ClearALL;
  BitBtn2Click(Sender); //조회버튼
end;

procedure TSMRFSUGA.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.

