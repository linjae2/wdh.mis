unit GBOVERWORK;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Spin, StdCtrls, Mask, RzPanel, ExtCtrls, RzRadGrp, DB, ADODB,
  Grids, AdvObj, BaseGrid, AdvGrid, AdvCGrid, Buttons
, mPayList, RzButton, Menus, tmsAdvGridExcel;

type
  POVPART = ^TOVPART;
  TOVPART = record
    ID, NM: String;
    ot, bt, nt: Double;
    al, ha, sp2, sp1, np, em: Double;
  end;
  AOVPART = array of TOVPART;

  TOVERWORK = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RzPanel1: TRzPanel;
    mskYM: TMaskEdit;
    cbxList: TComboBox;
    spbt_YM: TSpinButton;
    rg_Jobtype1: TRzRadioGroup;
    CDSet_List: TADOQuery;
    Panel3: TPanel;
    bbt_Save: TBitBtn;
    RzMenuButton1: TRzMenuButton;
    btn_excel: TRzMenuButton;
    PopupMenu1: TPopupMenu;
    Import1: TMenuItem;
    Export1: TMenuItem;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    AdvColumnGrid1: TAdvColumnGrid;
    AdvGridExcelIO1: TAdvGridExcelIO;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure cbxListDropDown(Sender: TObject);
    procedure btn_excelClick(Sender: TObject);
    procedure Import1Click(Sender: TObject);
    procedure Export1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    pay: TPaymentItem;
    PAYYM: TDATETIME;
    fovr: AOVPART;

    procedure acg_init();
    procedure acg_clear();
    procedure acg_header();
  public
    { Public declarations }
  end;

var
  OVERWORK: TOVERWORK;

implementation

uses ExcelXP
, GBDMT, uDM
, DateUtils;

{$R *.dfm}

const
  acg_ob = 0; acg_nm = 1;

  acg_ot = 2; acg_bt = 3; acg_nt = 4;

  acg_al = 5; acg_ha = 6;

  //건강보험료, 장기요양보험
  acg_sp2 = 7; acg_sp1 = 8; acg_np = 9; acg_em = 10;


function CheckSignedDottedNum(ch: char): boolean;
begin
  {$IFNDEF DELPHI_UNICODE}
  Result := (ch in ['0'..'9','.','-','e','E','+']);
  {$ENDIF}

  {$IFDEF DELPHI_UNICODE}
  Result := Character.IsNumber(ch) or (ch = '.') or (ch = '-') or (ch = 'e') or (ch = 'E') or (ch = '+');
  {$ENDIF}
end;

function RemoveSeps(s:string):string;
var
  i: Integer;
  Neg: Boolean;
begin
  Result := '';
  Neg := False;

  // delete leading and / or trailing spaces
  s := Trim(s);
  if Length(s) = 0 then Exit;

  // delete currency () negative value brackets  
  if Length(s) > 0 then
  begin
    if (s[1] = '(') and (s[Length(s)] = ')') then
      Neg := True;
  end;

  if s[1] = '-' then begin
    Neg := True;
    Delete(s,1,1);
  end;
  //while (Length(s) > 1) and
  //  not (s[1] in ['0'..'9','e','E']) and not (s[i] = ThousandSeparator) and not (s[i] = DecimalSeparator) do
  //begin
  //  if s[1] = '-' then
  //    Neg := True;
  //  Delete(s,1,1);
  //end;

  for i := 1 to Length(s) do
  begin
    if s[i] <> ThousandSeparator then
      if s[i] = DecimalSeparator then
        Result := Result + '.'
      else
      begin
        if CheckSignedDottedNum(s[i]) then
          Result := Result + s[i]
        else
          Break;
      end;
  end;

  if Neg then
    Result := '-' + Result;
end;

function toInt(s:string): Integer;
var
  ss: String;
begin
  ss := RemoveSeps(s);
  Result := StrToIntDef(ss, 0);
end;

function toFloat(s:string): Extended;
var
  ss: String;
begin
  ss := RemoveSeps(s);
  Result := StrToFloatDef(ss, 0);
end;

procedure TOVERWORK.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  OVERWORK := nil;
  Action := caFree;
end;

procedure TOVERWORK.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then begin
    mskYM.SetFocus;
    mskYM.SelectAll;
  end;

  PAYYM := IncMonth(PAYYM, -1);
  mskYM.Text := FormatDateTime('YYYYMM', PAYYM);

  prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TOVERWORK.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then begin
    mskYM.SetFocus;
    mskYM.SelectAll;
  end;

  PAYYM := IncMonth(PAYYM, 1);
  mskYM.Text := FormatDateTime('YYYYMM', PAYYM);

  prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TOVERWORK.FormCreate(Sender: TObject);
begin
  acg_init();
end;

procedure TOVERWORK.FormActivate(Sender: TObject);
begin
  if not (GBDMS.CDSet_Sysdate.Active) then GBDMS.CDSet_Sysdate.Active := True;
  PAYYM := StartOfTheMonth(GBDMS.CDSet_Sysdate.FieldByName('SDATE').AsDateTime);
  mskYM.Text := FormatDateTime('YYYYMM', PAYYM);
  GBDMS.CDSet_Sysdate.Active := False;

  prPayList_n(0, 0, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
  //cbxList.ItemIndex := -1;
end;

procedure TOVERWORK.cbxListDropDown(Sender: TObject);
begin
  pay := nil;
  acg_clear();
end;

procedure TOVERWORK.cbxListChange(Sender: TObject);
const
  query =     'SELECT A.ID, B.NM'
  + #13#10 +  '     , C.OT, C.BT, C.NT'
  + #13#10 +  '     , A.OT_ALW, A.HOLI_ALW'
  + #13#10 +  '     , A.SPARE_2, A.SPARE_1, A.NPEN_MONY, A.EMP_INS'
  + #13#10 +  'FROM GBMOSALT A JOIN GAINSAMT_VIEW B ON B.ID = A.ID'
  + #13#10 +  ' LEFT JOIN GBOVWORKT C ON C.PY_DT = A.PY_DT AND C.PY_CD = A.PY_CD AND C.ID = A.ID'
  + #13#10 +  'WHERE A.PY_DT = :PY_DT'
  + #13#10 +  '  AND A.PY_CD = :PY_CD';
var
  R, Row: Integer;
  p: POVPART;
begin
  pay := nil;

  if (cbxList.ItemIndex < 0) then exit;
  pay := TPaymentItem(cbxList.Items.Objects[cbxList.ItemIndex]);

  if (pay = nil) then exit;
  acg_clear();

  DM.SEL.SQL.Clear;
  DM.SEL.SQL.Text := query;
  DM.SEL.ParamByName('PY_DT').AsString := FormatDateTime('yyyymmdd', pay.pay_date);
  DM.SEL.ParamByName('PY_CD').AsString := pay.pay_cd;
  DM.SEL.Open();

  if not DM.SEL.Eof then begin
    SetLength(fovr, DM.SEL.RecordCount);
    AdvColumnGrid1.RowCount := DM.SEL.RecordCount + 2;
    Row := 0;
    while not (DM.SEL.Eof) do begin
      p := @fovr[row]; inc(row); R := row + 1;
      p^.ID       := DM.SEL.FieldByName('ID'        ).AsString;
      p^.NM       := DM.SEL.FieldByName('nm'        ).AsString;

      p^.OT       := DM.SEL.FieldByName('OT'        ).AsFloat;
      p^.BT       := DM.SEL.FieldByName('BT'        ).AsFloat;
      p^.NT       := DM.SEL.FieldByName('NT'        ).AsFloat;

      p^.al   := DM.SEL.FieldByName('OT_ALW'    ).AsFloat;
      p^.ha   := DM.SEL.FieldByName('HOLI_ALW'  ).AsFloat;

      p^.sp2  := DM.SEL.FieldByName('SPARE_2'   ).AsFloat;
      p^.sp1  := DM.SEL.FieldByName('SPARE_1'   ).AsFloat;
      p^.np   := DM.SEL.FieldByName('NPEN_MONY' ).AsFloat;
      p^.em   := DM.SEL.FieldByName('EMP_INS'   ).AsFloat;



      AdvColumnGrid1.Objects[acg_ob, R]  := TObject(p);
      AdvColumnGrid1.Cells  [acg_nm, R]  := '  ' + p^.NM + ' [' + p^.ID + ']';

      AdvColumnGrid1.Cells[acg_ot , R]  := FormatFloat('#,###.##', p^.ot);
      AdvColumnGrid1.Cells[acg_bt , R]  := FormatFloat('#,###.##', p^.bt);
      AdvColumnGrid1.Cells[acg_nt , R]  := FormatFloat('#,###.##', p^.nt);

      AdvColumnGrid1.Cells[acg_al , R]  := FormatFloat('#,###', p^.al);
      AdvColumnGrid1.Cells[acg_ha , R]  := FormatFloat('#,###', p^.ha);

      AdvColumnGrid1.Cells[acg_sp2, R]  := FormatFloat('#,###', p^.sp2);
      AdvColumnGrid1.Cells[acg_sp1, R]  := FormatFloat('#,###', p^.sp1);
      AdvColumnGrid1.Cells[acg_np , R]  := FormatFloat('#,###', p^.np);
      AdvColumnGrid1.Cells[acg_em , R]  := FormatFloat('#,###', p^.em);

      DM.SEL.Next;
    end;
    AdvColumnGrid1.ActiveRowShow := True;
    AdvColumnGrid1.ActiveRowColor := clInactiveCaption;
    AdvColumnGrid1.Enabled := true;
  end;
  if DM.SEL.Active then DM.SEL.Close();
  bbt_Save.Enabled := true;
  btn_excel.Enabled := true;
end;

procedure TOVERWORK.acg_init;
begin // 전체 Width = 550
  AdvColumnGrid1.Align := alClient; 
  AdvColumnGrid1.ColCount := 11;
  AdvColumnGrid1.FixedCols := 1;
  AdvColumnGrid1.FixedRows := 2;

  with AdvColumnGrid1.Columns[acg_ob    ] do begin
    Width := 0;
    HeaderAlignment := taCenter;
  end;

  with AdvColumnGrid1.Columns[acg_nm    ] do begin
    Width := 130;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;
  end;

  with AdvColumnGrid1.Columns[acg_ot    ] do begin
    Width := 60;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edFloat;
    Alignment := taRightJustify;
    FloatFormat := '%.2n';
  end;

  with AdvColumnGrid1.Columns[acg_bt    ] do begin
    Width := 60;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edFloat;
    Alignment := taRightJustify;
    FloatFormat := '%.2n';
  end;

  with AdvColumnGrid1.Columns[acg_nt    ] do begin
    Width := 60;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edFloat;
    Alignment := taRightJustify;
    FloatFormat := '%.2n';
  end;

  with AdvColumnGrid1.Columns[acg_al  ] do begin
    Width := 70;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edNumeric;
    Alignment := taRightJustify;
  end;

  with AdvColumnGrid1.Columns[acg_ha  ] do begin
    Width := 70;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edNumeric;
    Alignment := taRightJustify;
  end;

  with AdvColumnGrid1.Columns[acg_sp2  ] do begin
    Width := 70;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edNumeric;
    Alignment := taRightJustify;
  end;

  with AdvColumnGrid1.Columns[acg_sp1  ] do begin
    Width := 70;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edNumeric;
    Alignment := taRightJustify;
  end;

  with AdvColumnGrid1.Columns[acg_np  ] do begin
    Width := 70;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edNumeric;
    Alignment := taRightJustify;
  end;

  with AdvColumnGrid1.Columns[acg_em  ] do begin
    Width := 70;
    HeaderFont.Style := HeaderFont.Style + [fsBold];
    HeaderAlignment := taCenter;

    Editor := edNumeric;
    Alignment := taRightJustify;
  end;

  AdvColumnGrid1.FloatFormat := '%.0n';
  AdvColumnGrid1.MergeCells(acg_nm, 0, 1, 2);
  acg_clear();
end;

procedure TOVERWORK.acg_clear();
begin
  AdvColumnGrid1.Clear();
  AdvColumnGrid1.RowCount := 52;
  AdvColumnGrid1.Enabled := False;

  acg_header();

  bbt_Save.Enabled  := false;
  btn_excel.Enabled := false;
end;

procedure TOVERWORK.acg_header();
begin
  AdvColumnGrid1.MergeCells(acg_nm, 0, 1, 2);
  AdvColumnGrid1.Columns[acg_nm ].Header := '이   름';

  AdvColumnGrid1.MergeCells(acg_ot, 0, 3, 1);
  AdvColumnGrid1.Columns[acg_ot ].Header  := '시      간';
  AdvColumnGrid1.Cells[acg_ot, 1]         := '시간외';
  AdvColumnGrid1.Cells[acg_bt, 1]         := '휴일근무';
  AdvColumnGrid1.Cells[acg_nt, 1]         := '야간근무';

  AdvColumnGrid1.MergeCells(acg_al, 0, 2, 1);
  AdvColumnGrid1.Columns[acg_al].Header   := '수      당';
  AdvColumnGrid1.Cells[acg_al, 1]         := '시간외';
  AdvColumnGrid1.Cells[acg_ha, 1]         := '휴일근무';

  AdvColumnGrid1.MergeCells(acg_sp2, 0, 4, 1);
  AdvColumnGrid1.Columns[acg_sp2].Header  := '공      제';
  AdvColumnGrid1.Cells[acg_sp2, 1]        := '건강보험료';
  AdvColumnGrid1.Cells[acg_sp1, 1]        := '장기요양보험';
  AdvColumnGrid1.Cells[acg_np , 1]        := '국민연금';
  AdvColumnGrid1.Cells[acg_em , 1]        := '고용보험';
end;

procedure TOVERWORK.bbt_SaveClick(Sender: TObject);
const
  dq =        'DELETE FROM GBOVWORKT'
  + #13#10 +  'WHERE PY_DT = :PY_DT AND PY_CD = :PY_CD AND ID = :ID';

  iq =        'IF EXISTS(SELECT 1 FROM GBOVWORKT'
  + #13#10 +  '         WHERE PY_DT = :PY_DT'
  + #13#10 +  '           AND PY_CD = :PY_CD'
  + #13#10 +  '           AND ID = :ID)'
  + #13#10 +  ' UPDATE GBOVWORKT SET'
  + #13#10 +  '    OT = Convert(numeric(6, 2), :OT)'
  + #13#10 +  '  , BT = Convert(numeric(6, 2), :BT)'
  + #13#10 +  '  , NT = Convert(numeric(6, 2), :NT)'
  + #13#10 +  '   WHERE PY_DT = :PY_DT'
  + #13#10 +  '     AND PY_CD = :PY_CD'
  + #13#10 +  '     AND ID = :ID'
  + #13#10 +  'ELSE'
  + #13#10 +  ' INSERT INTO GBOVWORKT(PY_DT, PY_CD, ID, OT, BT, NT)'
  + #13#10 +  ' VALUES(:PY_DT, :PY_CD, :ID'
  + #13#10 +  '   , Convert(numeric(6, 2), :OT)'
  + #13#10 +  '   , Convert(numeric(6, 2), :BT)'
  + #13#10 +  '   , Convert(numeric(6, 2), :NT))';

  uq =        'UPDATE GBMOSALT SET'
  + #13#10 +  '    OT_ALW = :OT_ALW, HOLI_ALW = :HOLI_ALW'
  + #13#10 +  ' ,  SPARE_2 = :SPARE_2, SPARE_1 = :SPARE_1'
  + #13#10 +  ' ,  NPEN_MONY = :NPEN_MONY, EMP_INS = :EMP_INS'

  + #13#10 +  ' , PY_T_SUM = '      // 급여총액
  + #13#10 +  '  IsNull(PYMT_BON, 0) + IsNull(BNS, 0) + IsNull(SPC_BNS, 0) + IsNull(TVAC_BON, 0) + IsNull(STVAC_BON, 0)'
  + #13#10 +  '+ IsNull(DUTY_ALW, 0) + IsNull(OTH5_ALW, 0) + IsNull(BNS_ALW, 0) + IsNull(SDAY_ALW, 0) + IsNull(FAMLY_ALW, 0)'
  + #13#10 +  '+ IsNull(:HOLI_ALW, 0) + IsNull(:OT_ALW, 0) + IsNull(PTM_PTMPY, 0) + IsNull(PTM_OTPY, 0) + IsNull(OTHER_PY2, 0)'
  + #13#10 +  '+ IsNull(TRAF_SPRT_M, 0) + IsNull(TEEN_FEE, 0) + IsNull(UNIV_SPRT, 0) + IsNull(WFARE_ALW, 0)'
  + #13#10 +  '+ IsNull(NOREST_ALW, 0) + IsNull(INCENTIVE, 0) + IsNull(OTH3_ALW, 0) + IsNull(PTRAIN_MN, 0) + IsNull(OTH1_ALW, 0)'
  + #13#10 +  '+ IsNull(PRMT_ALW, 0) + IsNull(LTERM_ALW, 0) + IsNull(LVSPRT_ALW, 0) + IsNull(TECH_ALW, 0) + IsNull(SPEC_ALW, 0)'
  + #13#10 +  '+ IsNull(DNGR_ALW, 0) + IsNull(MEAL_SPRT_M, 0) + IsNull(OTH2_ALW, 0) + IsNull(SP_C_ALW, 0) + IsNull(SP_P_ALW, 0)'
  + #13#10 +  '+ IsNull(SP_E_ALW, 0) + IsNull(HEALTH_ALW, 0) + IsNull(MNTR_ALW, 0)'

  + #13#10 +  ' , D_MONY_SUM = '      // 공제액계
  + #13#10 +  '  IsNull(WFARE_ALW, 0) + IsNull(PY_GATAX_C, 0) + IsNull(BNS_GATAX_C, 0) + IsNull(PY_RES_TAX, 0) + IsNull(BNS_RES_TAX, 0)'
  + #13#10 +  '+ IsNull(:SPARE_2, 0) + IsNull(:SPARE_1, 0) + IsNull(:NPEN_MONY, 0) + IsNull(:EMP_INS, 0) + IsNull(CREDIT_FS, 0) + IsNull(OTH_D_MN1, 0)'
  + #13#10 +  '+ IsNull(RURAL_TAX, 0) + IsNull(BNKLN_DED, 0) + IsNull(DONAT_MONY, 0) + IsNull(CON_TRT_ALW, 0) + IsNull(RETCOM_ALW, 0) + IsNull(RETCOM_D_MN, 0)'
  + #13#10 +  '+ IsNull(OTH_D_MN2, 0) + IsNull(TEACH_MN, 0) + IsNull(TEACH_LND, 0) + IsNull(VILBNK_RPY, 0) + IsNull(UNFEE_DED, 0) + IsNull(PARKI_DED, 0)'
  + #13#10 +  '+ IsNull(HAMSU_DED, 0) + IsNull(LFUND_DED, 0)'

  + #13#10 +  ' , NETINCOM = '      // 실수령액
  + #13#10 +  '  IsNull(PYMT_BON, 0) + IsNull(BNS, 0) + IsNull(SPC_BNS, 0) + IsNull(TVAC_BON, 0) + IsNull(STVAC_BON, 0)'
  + #13#10 +  '+ IsNull(DUTY_ALW, 0) + IsNull(OTH5_ALW, 0) + IsNull(BNS_ALW, 0) + IsNull(SDAY_ALW, 0) + IsNull(FAMLY_ALW, 0)'
  + #13#10 +  '+ IsNull(:HOLI_ALW, 0) + IsNull(:OT_ALW, 0) + IsNull(PTM_PTMPY, 0) + IsNull(PTM_OTPY, 0) + IsNull(OTHER_PY2, 0)'
  + #13#10 +  '+ IsNull(TRAF_SPRT_M, 0) + IsNull(TEEN_FEE, 0) + IsNull(UNIV_SPRT, 0) + IsNull(WFARE_ALW, 0)'
  + #13#10 +  '+ IsNull(NOREST_ALW, 0) + IsNull(INCENTIVE, 0) + IsNull(OTH3_ALW, 0) + IsNull(PTRAIN_MN, 0) + IsNull(OTH1_ALW, 0)'
  + #13#10 +  '+ IsNull(PRMT_ALW, 0) + IsNull(LTERM_ALW, 0) + IsNull(LVSPRT_ALW, 0) + IsNull(TECH_ALW, 0) + IsNull(SPEC_ALW, 0)'
  + #13#10 +  '+ IsNull(DNGR_ALW, 0) + IsNull(MEAL_SPRT_M, 0) + IsNull(OTH2_ALW, 0) + IsNull(SP_C_ALW, 0) + IsNull(SP_P_ALW, 0)'
  + #13#10 +  '+ IsNull(SP_E_ALW, 0) + IsNull(HEALTH_ALW, 0) + IsNull(MNTR_ALW, 0)'
  + #13#10 +  '- ('
  + #13#10 +  '  IsNull(WFARE_ALW, 0) + IsNull(PY_GATAX_C, 0) + IsNull(BNS_GATAX_C, 0) + IsNull(PY_RES_TAX, 0) + IsNull(BNS_RES_TAX, 0)'
  + #13#10 +  '+ IsNull(:SPARE_2, 0) + IsNull(:SPARE_1, 0) + IsNull(:NPEN_MONY, 0) + IsNull(:EMP_INS, 0) + IsNull(CREDIT_FS, 0) + IsNull(OTH_D_MN1, 0)'
  + #13#10 +  '+ IsNull(RURAL_TAX, 0) + IsNull(BNKLN_DED, 0) + IsNull(DONAT_MONY, 0) + IsNull(CON_TRT_ALW, 0) + IsNull(RETCOM_ALW, 0) + IsNull(RETCOM_D_MN, 0)'
  + #13#10 +  '+ IsNull(OTH_D_MN2, 0) + IsNull(TEACH_MN, 0) + IsNull(TEACH_LND, 0) + IsNull(VILBNK_RPY, 0) + IsNull(UNFEE_DED, 0) + IsNull(PARKI_DED, 0)'
  + #13#10 +  '+ IsNull(HAMSU_DED, 0) + IsNull(LFUND_DED, 0)' + ')'

  //+ #13#10 +  ' , NORMAL_SAL = '      // 통상임금 = 본봉 + 직책수당 + 장애인진료수당 + 상여수당 + *장기근속수당 + 가계보조수당 + 기술수당 + *별정수당(능력급) + 위험수당 + *급식보조비 + 별정수당(신규직원) + 출납수당
  //+ #13#10 +  '  IsNull(PYMT_BON, 0) + IsNull(DUTY_ALW, 0) + IsNull(OTH5_ALW, 0) + IsNull(BNS_ALW, 0) + IsNull(LTERM_ALW, 0)'
  //+ #13#10 +  '+ IsNull(LVSPRT_ALW, 0) + IsNull(TECH_ALW, 0) + IsNull(SPEC_ALW, 0) + IsNull(DNGR_ALW, 0)'
  //+ #13#10 +  '+ IsNull(MEAL_SPRT_M, 0) + IsNull(SP_E_ALW, 0) + IsNull(MNTR_ALW, 0)'

  + #13#10 +  ' ,  CAREINS_MN = :SPARE_2 + :SPARE_1'      // 건강보험료(전체)

  + #13#10 +  '   WHERE PY_DT = :PY_DT'
  + #13#10 +  '     AND PY_CD = :PY_CD'
  + #13#10 +  '     AND ID = :ID';

var
  Row, CONT: Integer;
  p: POVPART;

  ot, bt, nt: Double;
  al, ha, sp2, sp1, np, em: Double;
begin
  if (pay = nil) then exit;

  Row := 2;
  CONT := AdvColumnGrid1.RowCount;

  DM.Begin_Tranction();
  try
    while (Row < CONT) do begin
      p := POINTER(AdvColumnGrid1.Objects[acg_ob, Row]);

      ot  := toFloat(AdvColumnGrid1.Cells[acg_ot, Row]);
      bt  := toFloat(AdvColumnGrid1.Cells[acg_bt, Row]);
      nt  := toFloat(AdvColumnGrid1.Cells[acg_nt, Row]);

      al  := toFloat(AdvColumnGrid1.Cells[acg_al , Row]);
      ha  := toFloat(AdvColumnGrid1.Cells[acg_ha , Row]);
      sp2 := toFloat(AdvColumnGrid1.Cells[acg_sp2, Row]);
      sp1 := toFloat(AdvColumnGrid1.Cells[acg_sp1, Row]);
      np  := toFloat(AdvColumnGrid1.Cells[acg_np , Row]);
      em  := toFloat(AdvColumnGrid1.Cells[acg_em , Row]);      

      if (ot <> p^.ot) or (bt <> p^.bt) or (nt <> p^.nt) then begin
        // 변경된 내용이 있다면....
        if (ot = 0) and (bt = 0) and (nt = 0) then begin
          DM.syb.SQL.Text := dq;
          DM.syb.ParamByName('PY_DT').AsString := FormatDateTime('yyyymmdd', pay.pay_date);
          DM.syb.ParamByName('PY_CD').AsString := pay.pay_cd;
          DM.syb.ParamByName('ID'   ).AsString := p^.ID;
          DM.syb.ExecSQL();
        end else
        begin
          DM.syb.SQL.Text := iq;
          DM.syb.ParamByName('PY_DT').AsString := FormatDateTime('yyyymmdd', pay.pay_date);
          DM.syb.ParamByName('PY_CD').AsString := pay.pay_cd;
          DM.syb.ParamByName('ID'   ).AsString := p^.ID;
          DM.syb.ParamByName('OT'   ).AsString := FormatFloat('#,###.##', ot);
          DM.syb.ParamByName('BT'   ).AsString := FormatFloat('#,###.##', bt);
          DM.syb.ParamByName('NT'   ).AsString := FormatFloat('#,###.##', nt);
          DM.syb.ExecSQL();
        end;
      end;
    
      if (al <> p^.al)    or
         (ha <> p^.ha)    or
         (sp2 <> p^.sp2)  or
         (sp1 <> p^.sp1)  or
         (np <> p^.np)    or
         (em <> p^.em) then begin
        // 변경된 내용이 있다면....
        DM.syb.SQL.Text := uq;
        DM.syb.ParamByName('PY_DT'      ).AsString := FormatDateTime('yyyymmdd', pay.pay_date);
        DM.syb.ParamByName('PY_CD'      ).AsString := pay.pay_cd;
        DM.syb.ParamByName('ID'         ).AsString := p^.ID;

        DM.syb.ParamByName('OT_ALW'     ).AsFloat := al;        // 시간외수당
        DM.syb.ParamByName('HOLI_ALW'   ).AsFloat := ha;        // 휴일수당
        DM.syb.ParamByName('SPARE_2'    ).AsFloat := sp2;
        DM.syb.ParamByName('SPARE_1'    ).AsFloat := sp1;
        DM.syb.ParamByName('NPEN_MONY'  ).AsFloat := np;
        DM.syb.ParamByName('EMP_INS'    ).AsFloat := em;

        DM.syb.ExecSQL();

        if DM.syb.RowsAffected <> 1 then raise Exception.Create(p^.ID + ' Error');
      end;
      inc(Row);
    end;
    DM.Commit_Tranction();
  except
    on e: Exception do begin
      DM.Rollback_Tranction();
      ShowMessage('오류 : ' + p^.ID + ' ' + e.Message);
    end;
    
  end;
  cbxList.ItemIndex := -1;
  cbxList.DroppedDown := True;
end;

procedure TOVERWORK.btn_excelClick(Sender: TObject);
begin
//
end;

procedure TOVERWORK.Import1Click(Sender: TObject);
var
  excel: TExcelApplication;
  ebk: ExcelWorkbook;
  esh: ExcelWorksheet;

  ExcelWB: TexcelWorkbook;
  ExcelWS: TexcelWorksheet;

  filename, usname: String;
  lcid :DWORD;

  idx, rx, rg: Integer;
  p: POVPART;
begin
  lcid:=GetUserDefaultLCID;
  if (pay = nil) then exit;

  OpenDialog1.Filter := '*.xls';
  if (OpenDialog1.Execute() = false) then exit;

  filename := OpenDialog1.FileName;
  excel := TExcelApplication.Create(self);
  try
    excel.Visible[lcid] := False;
    excel.DisplayAlerts[lcid] := False;
    ebk := excel.Workbooks.Open(filename,
               EmptyParam, EmptyParam, EmptyParam,
               EmptyParam, EmptyParam, EmptyParam, EmptyParam,
               EmptyParam, EmptyParam, EmptyParam, EmptyParam,
               EmptyParam, EmptyParam, EmptyParam, lcid);
    esh := ebk.Worksheets[1] as ExcelWorksheet;

    if (Trim(String(esh.Cells.Item[1, acg_nm ])) <> Trim(AdvColumnGrid1.Cells[acg_nm, 0])) or
       (Trim(String(esh.Cells.Item[1, acg_ot ])) <> Trim(AdvColumnGrid1.Cells[acg_ot, 0])) or
       (Trim(String(esh.Cells.Item[1, acg_al ])) <> Trim(AdvColumnGrid1.Cells[acg_al, 0])) or
       (Trim(String(esh.Cells.Item[1, acg_sp2])) <> Trim(AdvColumnGrid1.Cells[acg_sp2, 0])) then begin
      excel.Quit;
      exit;
    end;
    for idx := 2 to 10 do begin
      if (String(esh.Cells.Item[2, idx]) <> AdvColumnGrid1.Cells[idx, 1]) then begin
        excel.Quit;
        exit;
      end;
    end;
    rx := 3; idx := 2;
    usname := esh.Cells.Item[rx, acg_nm];
    while trim(usname) <> '' do begin
      OutputDebugString(pchar(usname));

      if (AdvColumnGrid1.Cells[acg_nm, idx] = usname) then begin
        rg := idx; inc(idx);
      end else begin
        rg := idx + 1;
        while rg < AdvColumnGrid1.RowCount do begin
          if (AdvColumnGrid1.Cells[acg_nm, rg] = usname) then break;
          inc(rg);
        end;
      end;
      if (rg < AdvColumnGrid1.RowCount) then begin
        AdvColumnGrid1.Cells[acg_ot , rg]  := FormatFloat('#,###.##', toFloat(String(esh.Cells.Item[rx, acg_ot ])));
        AdvColumnGrid1.Cells[acg_bt , rg]  := FormatFloat('#,###.##', toFloat(String(esh.Cells.Item[rx, acg_bt ])));
        AdvColumnGrid1.Cells[acg_nt , rg]  := FormatFloat('#,###.##', toFloat(String(esh.Cells.Item[rx, acg_nt ])));

        AdvColumnGrid1.Cells[acg_al , rg]  := FormatFloat('#,###', toFloat(String(esh.Cells.Item[rx, acg_al ])));
        AdvColumnGrid1.Cells[acg_ha , rg]  := FormatFloat('#,###', toFloat(String(esh.Cells.Item[rx, acg_ha ])));

        AdvColumnGrid1.Cells[acg_sp2, rg]  := FormatFloat('#,###', toFloat(String(esh.Cells.Item[rx, acg_sp2 ])));
        AdvColumnGrid1.Cells[acg_sp1, rg]  := FormatFloat('#,###', toFloat(String(esh.Cells.Item[rx, acg_sp1 ])));
        AdvColumnGrid1.Cells[acg_np , rg]  := FormatFloat('#,###', toFloat(String(esh.Cells.Item[rx, acg_np ])));
        AdvColumnGrid1.Cells[acg_em , rg]  := FormatFloat('#,###', toFloat(String(esh.Cells.Item[rx, acg_em ])));
      end;
      inc(rx); usname := esh.Cells.Item[rx, acg_nm];
    end;
  finally
    excel.Quit;
  end;
end;

procedure TOVERWORK.Export1Click(Sender: TObject);
var
  filename, ext: String;
begin
  if (pay = nil) then exit;

  SaveDialog1.Filter    := '*.xls';
  SaveDialog1.FileName  := '급여_' + FormatDateTime('yyyy.mm.dd', pay.pay_date) + '_' + pay.pay_cd + '.xls';
  if (SaveDialog1.Execute() = false) then exit;

  filename := SaveDialog1.FileName;
  ext := ExtractFileExt(filename);
  if (ext <> '.xls') then filename := filename + '.xls';


  if (FileExists(filename)) then begin
    DeleteFile(filename)
  end;

  AdvGridExcelIO1.AdvStringGrid := AdvColumnGrid1;
  AdvGridExcelIO1.XLSExport(filename);
end;

end.
