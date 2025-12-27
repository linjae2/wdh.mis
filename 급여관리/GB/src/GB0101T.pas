unit GB0101T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, AdvCombo, ColCombo, Grids, BaseGrid, AdvGrid,
  AdvCGrid, Buttons, ExtCtrls, ComCtrls, DB, ADODB, NumEdit, Gauges,
  QuickRpt, Spin, RzButton, AdvObj;

type
  TGB0101S = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    edtID: TEdit;
    chkInRetire: TCheckBox;
    BitBtn6: TBitBtn;
    BitBtn5: TBitBtn;
    AdvColumnGrid1: TAdvColumnGrid;
    Panel4: TPanel;
    bbt_ToExcel: TBitBtn;
    TabSheet2: TTabSheet;
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    lblMsg: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edteID: TEdit;
    edteNM: TEdit;
    edteSSN: TEdit;
    edtEDeptNM: TEdit;
    edteJobNM: TEdit;
    edtePorskNM: TEdit;
    edteIndte: TEdit;
    edteretdte: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cbYear: TComboBox;
    Label2: TLabel;
    Bevel1: TBevel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    CdSet1: TADOQuery;
    nedteAnsal: TNumEdit;
    nedteSal: TNumEdit;
    nedtAnsalT: TNumEdit;
    nedteSudang1: TNumEdit;
    nedteSudang2: TNumEdit;
    lblPerInfo: TLabel;
    Label6: TLabel;
    edteYr: TEdit;
    Label21: TLabel;
    nedtBns: TNumEdit;
    RadioGroup1: TRadioGroup;
    chk_SalZ: TCheckBox;
    chk_BnsZ: TCheckBox;
    TabSheet3: TTabSheet;
    Panel5: TPanel;
    BitBtn7: TBitBtn;
    AdvColumnGrid2: TAdvColumnGrid;
    RadioGroup2: TRadioGroup;
    Label22: TLabel;
    BitBtn9: TBitBtn;
    OpenDialog1: TOpenDialog;
    chk_UnconditionalSave: TCheckBox;
    BitBtn8: TBitBtn;
    Panel6: TPanel;
    Gauge2: TGauge;
    BitBtn10: TBitBtn;
    Label23: TLabel;
    chk_Intern: TCheckBox;
    Label24: TLabel;
    nedteSudang3: TNumEdit;
    Label25: TLabel;
    SpinEditCOPIES: TSpinEdit;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Label27: TLabel;
    CheckBoxFIX: TCheckBox;
    DateTimePickerPRTDATE: TDateTimePicker;
    Label26: TLabel;
    RzBitBtn1: TRzBitBtn;
    CdSet2: TADOQuery;
    Label28: TLabel;
    nedteSudang4: TNumEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AdvColumnGrid1DblClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure bbt_ToExcelClick(Sender: TObject);
    procedure nedteAnsalChange(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure BitBtn10Click(Sender: TObject);
    procedure RzBitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    PorskCD, JobCD: String;

    function  GetSysDate: String;
    function  CanUpdate(Yr: String): Boolean;
    function  UpdateInfo: Boolean;

    procedure InitControl;
    procedure InitCombo;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure ClearPerInfo;
    procedure SetQry(aQry: TADOQuery);
    procedure SetQryPerInfo(ID, Yr: String; aQry: TADOQuery);
    procedure DispGrid(aQry: TADOQuery; aGrid: TAdvColumnGrid);
    procedure DispPerInfo(aQry: TAdoQuery);
    procedure InitPerInfoControl(CanUpdate: Boolean);
    procedure CalcSalInfo(aySal: Integer);

    procedure SetQryAutoF(IsSelected: Boolean; aQry: TAdoQuery);
    procedure DispAutoD(aQry: TAdoQuery; aGrid:TAdvColumnGrid);

    procedure SaveAmtToDB;
    function  IsExistID(aID: String; aType: Integer; IsUnconditionalSave: Boolean=False): Boolean;
    procedure UpdateXlsToDB(aID, aDestField: String; aAmt: Integer);

    procedure UpdateXlsToDB_GBSALBCT(aID, aDestField: String; aAmt: Integer);

    function  ChkValidYear: Boolean;

    function  RepStr(aDest, aFind, aRepStr: String): String;

    procedure  BizInfo(aQry: TADOQuery; var BizNM, Presi: String);

    function fn_get_stvac_bon_ja(JobType, duty_cd: String): Integer;
    function fn_get_tvac_bon_ja(JobType: String): Integer;

    function GetInsRate: Double;
    function GetSWell(aQry: TADOQuery): Integer;

  public
    { Public declarations }
  end;

var
  GB0101S: TGB0101S;

implementation

uses
   mUtils, GBDMT, Math, GASPLHT, comfunc, GB01011B, GB01012B, myQRPrev,
  PGAMAIN;

{$R *.dfm}

procedure TGB0101S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB0101S := nil;
   Action := caFree;
end;

function TGB0101S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

function  TGB0101S.CanUpdate(Yr: String): Boolean;
var
  aYr: String;
begin
   Result := True;
   aYr := Copy(GetSysDate, 1, 4);
   Result := (Yr = aYr);
end;

function  TGB0101S.UpdateInfo: Boolean;
begin
   Result := False;

   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' UPDATE GBMOSALTJ_FIX SET                       ');
      SQL.Add('    NORMAL_SAL = :NORMAL_SAL,                   ');
      SQL.Add('    BNS        = :BNS,                          ');
      SQL.Add('    EDIT_DT    = CONVERT(CHAR(8),GETDATE(),112),');
      SQL.Add('    EDIT_ID    = :EDIT_ID                       ');
      SQL.Add(' WHERE ID = :ID                                 ');
      SQL.Add('   AND YR = :YR                                 ');

      Parameters.ParamByName('NORMAL_SAL').Value := nedteAnsal.Value;
      Parameters.ParamByName('BNS').Value        := nedtBns.Value;
      Parameters.ParamByName('ID').Value         := Trim(edteID.Text);
      Parameters.ParamByName('YR').Value         := Trim(edteYr.Text);
      Parameters.ParamByName('EDIT_ID').Value    := s_UserId;

      ExecSQL;
   end;
   MessageDlg(Format('%s(%s)사원의 연봉정보가 저장되었습니다.', [edteNM.Text, edteID.Text]),
              mtInformation, [mbOk], 0);
   Result := True;
end;

procedure TGB0101S.InitPerInfoControl(CanUpdate: Boolean);
begin
   nedteAnsal.ReadOnly := not CanUpdate;
   BitBtn1.Enabled     := CanUpdate;

   if CanUpdate then
   begin
      lblMsg.Caption   := '변경하실 정보를 수정하신 후 저장 버튼을 누르세요.';
      nedteAnsal.Color := clWhite;
      if nedteAnsal.CanFocus then nedteAnsal.SetFocus;
   end
   else begin
      lblMsg.Caption   := '해당년도 이전 정보는 수정할 수 없습니다.';
      nedteAnsal.Color := clInfoBk;
      if BitBtn2.CanFocus then BitBtn2.SetFocus;
   end;

end;

procedure TGB0101S.InitControl;
var
  i: Integer;
begin
   InitCombo;
   InitGrid(AdvColumnGrid1);
   for i:=0 to PageControl1.ControlCount-1 do
   begin
      (PageControl1.Controls[i] as TTabSheet).TabVisible := False;
   end;
   PageControl1.ActivePageIndex := 0;
   edtID.Text := '';
   if edtID.CanFocus then edtID.SetFocus;
end;

procedure TGB0101S.InitCombo;
var
  i: Integer;
begin
   cbYear.Clear;
   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT DISTINCT(YR) AS YR FROM GBMOSALTJ_FIX ');
      Open;

      if RecordCount < 1 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         cbYear.Items.Add(Trim(FieldByName('YR').AsString));
         Next;
      end;
   end;
   cbYear.ItemIndex := cbYear.Items.Count-1;
end;

procedure TGB0101S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGB0101S.ClearPerInfo;
begin
   PorskCD := '';
   JobCD   := '';
   lblPerInfo.Caption := '';
   edteYr.Text        := '';
   edteID.Text        := '';
   edteNM.Text        := '';
   edteSSN.Text       := '';
   edteDeptNM.Text    := '';
   edteJobNM.Text     := '';
   edtePorskNM.Text   := '';
   edteIndte.Text     := '';
   edteRetDte.Text    := '';
   nedteSudang1.Text  := '';
   nedteSudang2.Text  := '';
   nedteSudang3.Text  := '';
   nedteSudang4.Text  := ''; // 2021.05.18 출납수당 추가...김은성샘 요청..   
   nedteAnsal.Text    := '';
   nedteSal.Text      := '';
   nedtAnsalT.Text    := '';
   chk_Intern.Checked := False;
end;

procedure TGB0101S.SetQryPerInfo(ID, Yr: String; aQry: TADOQuery);
begin
   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT B.ID,                         ');
      SQL.Add('        B.NM,                         ');
      SQL.Add('        B.SSN,                        ');
      SQL.Add('        B.JOBTYPE_CD,                 ');
      SQL.Add('        C.CODNAME        JOBNM,       ');
      SQL.Add('        B.POSRK_CD,                   ');
      SQL.Add('        B.CU_DUTY_CD,                 ');
      SQL.Add('        D.CODNAME        POSRKNM,     ');
      SQL.Add('        B.COST_UNT_CD,                ');
      SQL.Add('        E.DEPT_NM,                    ');
      SQL.Add('        B.IN_HOSPI_DT,                ');
      SQL.Add('        B.RET_DT,                     ');
      SQL.Add('        A.NORMAL_SAL,                 ');
      SQL.Add('        A.BNS,                        ');
      SQL.Add('        A.YR,                         ');
      SQL.Add('        B.DUTY_ALWCD,                 ');
      SQL.Add('        B.OTH5_ALWCD,                 ');
      SQL.Add('        B.BBNS_ALW  ,                 ');
      SQL.Add('        F.INTERN_YN ,                 ');
      SQL.Add('        B.MNTR_ALWCD                  ');  // 2021.05.18 김은성샘 요청...출납수당 추가...
      SQL.Add('   FROM GBMOSALTJ_FIX A,              ');
      SQL.Add('        GBSALBCT B,                   ');
      SQL.Add('        CCCODEST C,                   ');
      SQL.Add('        CCCODEST D,                   ');
      SQL.Add('        CCDEPART E,                   ');
      SQL.Add('        GAINSAMT F                    ');
      SQL.Add('  WHERE C.CODEGUBN = ''005''          ');
      SQL.Add('    AND D.CODEGUBN = ''007''          ');
      SQL.Add('    AND B.JOBTYPE_CD  *= C.CCD        ');
      SQL.Add('    AND B.POSRK_CD    *= D.CCD        ');
      SQL.Add('    AND B.COST_UNT_CD *= E.DEPT_CD    ');
      SQL.Add('    AND A.ID           = F.ID         ');
      SQL.Add('    AND A.ID = B.ID                   ');
      SQL.Add('    AND YR   = :YR                    ');
      SQL.Add('    AND A.ID = :ID                    ');


      Parameters.ParamByName('ID').Value := Trim(ID);
      Parameters.ParamByName('YR').Value := Trim(Yr);
      Open;
   end;
   with CdSet2 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT B.ID,                         ');
      SQL.Add('        B.NM,                         ');
      SQL.Add('        B.SSN,                        ');
      SQL.Add('        B.JOBTYPE_CD,                 ');
      SQL.Add('        C.CODNAME        JOBNM,       ');
      SQL.Add('        B.POSRK_CD,                   ');
      SQL.Add('        B.CU_DUTY_CD,                 ');
      SQL.Add('        D.CODNAME        POSRKNM,     ');
      SQL.Add('        B.COST_UNT_CD,                ');
      SQL.Add('        E.DEPT_NM,                    ');
      SQL.Add('        B.IN_HOSPI_DT,                ');
      SQL.Add('        B.RET_DT,                     ');
      SQL.Add('        A.NORMAL_SAL,                 ');
      SQL.Add('        A.BNS,                        ');
      SQL.Add('        A.YR,                         ');
      SQL.Add('        B.DUTY_ALWCD,                 ');
      SQL.Add('        B.OTH5_ALWCD,                 ');
      SQL.Add('        B.BBNS_ALW  ,                 ');
      SQL.Add('        F.INTERN_YN ,                 ');
      SQL.Add('        B.MNTR_ALWCD,                 ');  // 2021.05.18 김은성샘 요청...출납수당 추가...
      SQL.Add('        K.OTH5_ALW AS OTH5_ALW,       ');
      SQL.Add('        L.DUTY_ALW AS DUTY_ALW        ');
      SQL.Add('   FROM GBMOSALTJ_FIX A,              ');
      SQL.Add('        GBSALBCT B,                   ');
      SQL.Add('        CCCODEST C,                   ');
      SQL.Add('        CCCODEST D,                   ');
      SQL.Add('        CCDEPART E,                   ');
      SQL.Add('        GAINSAMT F,                   ');

      SQL.Add('        (SELECT ID, OTH5_ALW FROM GBMOSALT WHERE ID = :KID AND PY_DT like :KYR || ''%25''   ');
      SQL.Add('                              AND OTH5_ALW > 0 GROUP BY ID HAVING MAX(PY_DT) = PY_DT) K,   ');

      SQL.Add('        (SELECT ID, DUTY_ALW FROM GBMOSALT WHERE ID = :LID AND PY_DT like :LYR || ''%25''   ');
      SQL.Add('                              AND DUTY_ALW > 0 GROUP BY ID HAVING MAX(PY_DT) = PY_DT) L    ');

      SQL.Add('  WHERE C.CODEGUBN = ''005''          ');
      SQL.Add('    AND D.CODEGUBN = ''007''          ');
      SQL.Add('    AND B.JOBTYPE_CD  *= C.CCD        ');
      SQL.Add('    AND B.POSRK_CD    *= D.CCD        ');
      SQL.Add('    AND B.COST_UNT_CD *= E.DEPT_CD    ');
      SQL.Add('    AND A.ID          *= K.ID         ');
      SQL.Add('    AND A.ID          *= L.ID         ');
      SQL.Add('    AND A.ID           = F.ID         ');
      SQL.Add('    AND A.ID = B.ID                   ');
      SQL.Add('    AND YR   = :YR                    ');
      SQL.Add('    AND A.ID = :ID                    ');
      Parameters.ParamByName('ID').Value := Trim(ID);
      Parameters.ParamByName('YR').Value := IntToStr(StrToIntDef(Trim(Yr), 0) - 1);
      Parameters.ParamByName('LID').Value := Trim(ID);
      Parameters.ParamByName('LYR').Value := IntToStr(StrToIntDef(Trim(Yr), 0) - 1);
      Parameters.ParamByName('KID').Value := Trim(ID);
      Parameters.ParamByName('KYR').Value := IntToStr(StrToIntDef(Trim(Yr), 0) - 1);
      Open;
   end;
end;

procedure TGB0101S.SetQry(aQry: TADOQuery);
begin
  aQry.Close;
  aQry.SQL.Clear;
  aQry.SQL.Add(' SELECT B.ID,                         ');
  aQry.SQL.Add('        B.NM,                         ');
  aQry.SQL.Add('        B.SSN,                        ');
  aQry.SQL.Add('        B.JOBTYPE_CD,                 ');
  aQry.SQL.Add('        C.CODNAME        JOBNM,       ');
  aQry.SQL.Add('        B.POSRK_CD,                   ');
  aQry.SQL.Add('        D.CODNAME        POSRKNM,     ');
  aQry.SQL.Add('        B.COST_UNT_CD,                ');
  aQry.SQL.Add('        E.DEPT_NM,                    ');
  aQry.SQL.Add('        B.IN_HOSPI_DT,                ');
  aQry.SQL.Add('        B.RET_DT,                     ');
  aQry.SQL.Add('        A.NORMAL_SAL,                 ');
  aQry.SQL.Add('        A.BNS,                        ');
  aQry.SQL.Add('        A.YR                          ');
  aQry.SQL.Add('   FROM GBMOSALTJ_FIX A,              ');
  aQry.SQL.Add('        GBSALBCT B,                   ');
  aQry.SQL.Add('        CCCODEST C,                   ');
  aQry.SQL.Add('        CCCODEST D,                   ');
  aQry.SQL.Add('        CCDEPART E                    ');
  aQry.SQL.Add('  WHERE C.CODEGUBN = ''005''          ');
  aQry.SQL.Add('    AND D.CODEGUBN = ''007''          ');
  aQry.SQL.Add('    AND B.JOBTYPE_CD  *= C.CCD        ');
  aQry.SQL.Add('    AND B.POSRK_CD    *= D.CCD        ');
  aQry.SQL.Add('    AND B.COST_UNT_CD *= E.DEPT_CD    ');
  aQry.SQL.Add('    AND A.ID = B.ID                   ');
  aQry.SQL.Add('    AND YR   = :YR                    ');

  if not chkInRetire.Checked then begin
     aQry.SQL.Add('    AND RTRIM(B.RET_DT) IS NULL       ');
  end;
  
  if chk_SalZ.Checked then begin
     aQry.SQL.Add('    AND NORMAL_SAL = 0                ');
  end;

  if chk_BnsZ.Checked then begin
     aQry.SQL.Add('    AND BNS = 0                       ');
  end;

  if Trim(edtID.Text) <> '' then begin
     aQry.SQL.Add('   AND (B.ID = :ID OR B.NM = :NM) ');
     aQry.Parameters.ParamByName('ID').Value := Trim(edtID.Text);
     aQry.Parameters.ParamByName('NM').Value := Trim(edtID.Text);
  end;
  if cbYear.ItemIndex > -1 then begin
     aQry.Parameters.ParamByName('YR').Value := Trim(cbYear.Items.Strings[cbYear.ItemIndex]);
  end;
  aQry.Open;
end;

function InsertChar(aStr: String; InIdx: Integer; IncludeStr: String): String;
begin
   Result := '';
   if (Trim(aStr) = '') or (Trim(IncludeStr) = '') then exit;
   Result := Copy(aStr, 1, InIdx-1);
   Result := Result + IncludeStr;
   Delete(aStr, 1, InIdx-1);
   Result := Result + aStr;
end;

function StrToDateF(aStr: String): String;
begin
   Result := '';
   if Trim(aStr) = '' then exit;
   Result := Format('%s-%s-%s', [Copy(aStr,1,4),
                                 Copy(aStr,5,2),
                                 Copy(aStr,7,2)]);
end;

procedure TGB0101S.DispGrid(aQry: TADOQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1]  := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1]  := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1]  := InsertChar(Trim(aQry.FieldByName('SSN').AsString), 7, '-');
      aGrid.Cells[3, i+1]  := Trim(aQry.FieldByName('JOBNM').AsString);
      aGrid.Cells[4, i+1]  := Trim(aQry.FieldByName('POSRKNM').AsString);
      aGrid.Cells[5, i+1]  := Trim(aQry.FieldByName('DEPT_NM').AsString);
      aGrid.Cells[6, i+1]  := StrToDateF(Trim(aQry.FieldByName('IN_HOSPI_DT').AsString));
      aGrid.Cells[7, i+1]  := StrToDateF(Trim(aQry.FieldByName('RET_DT').AsString));
      aGrid.Cells[8, i+1]  := FormatFloat('#,##0', aQry.FieldByName('NORMAL_SAL').AsCurrency);
      aGrid.Cells[9, i+1]  := FormatFloat('#,##0', aQry.FieldByName('BNS').AsCurrency);
      aGrid.Cells[10, i+1] := Trim(aQry.FieldByName('YR').AsString);
      aQry.Next;
   end;
end;

procedure TGB0101S.DispPerInfo(aQry: TAdoQuery);
var
  SWCD, SCCD: String;
  IsIntern: Boolean;
  SUCD: String;   // 2021.05.18 출납수당...김은성샘 요청..
begin
   if aQry.RecordCount < 1 then exit;
   edteID.Text      := Trim(aQry.FieldByName('ID').AsString);
   edteNM.Text      := Trim(aQry.FieldByName('NM').AsString);
   edteSSN.Text     := InsertChar(Trim(aQry.FieldByName('SSN').AsString), 7, '-');
   edteDeptNM.Text  := Trim(aQry.FieldByName('DEPT_NM').AsString);
   edteJobNM.Text   := Trim(aQry.FieldByName('JOBNM').AsString);
   edtePorskNM.Text := Trim(aQry.FieldByName('POSRKNM').AsString);
   edteIndte.Text   := StrToDateF(Trim(aQry.FieldByName('IN_HOSPI_DT').AsString));
   edteRetdte.Text  := StrToDateF(Trim(aQry.FieldByName('RET_DT').AsString));
   PorskCD          := Trim(aQry.FieldByName('POSRK_CD').AsString);
   JobCD            := Trim(aQry.FieldByName('JOBTYPE_CD').AsString);
   nedteAnsal.Value := aQry.FieldByName('NORMAL_SAL').AsCurrency;

   nedtBns.Value    := aQry.FieldByName('BNS').AsCurrency;

   CalcSalInfo(Round(aQry.FieldByName('NORMAL_SAL').AsCurrency));

   edteYr.Text      := Trim(aQry.FieldByName('YR').AsString);

   IsIntern         := AnsiCompareText(aQry.FieldByName('INTERN_YN').AsString, 'Y') = 0;
   lblPerInfo.Caption := Format('%s년도 %s(%s)사원의 연봉정보입니다. ', [Trim(aQry.FieldByName('YR').AsString),
                                                                         Trim(aQry.FieldByName('NM').AsString),
                                                                         Trim(aQry.FieldByName('ID').AsString)]);
   InitPerInfoControl(CanUpdate(Trim(aQry.FieldByName('YR').AsString)));


   PorskCD := Trim(aQry.FieldByName('POSRK_CD').AsString);
   JobCD   := Trim(aQry.FieldByName('JOBTYPE_CD').AsString);

   SWCD    := Trim(aQry.FieldByName('OTH5_ALWCD').AsString);
   SCCD    := Trim(aQry.FieldByName('DUTY_ALWCD').AsString);
   SUCD    := Trim(aQry.FieldByName('MNTR_ALWCD').AsString);     // 2021.05.18 출납수당 ...김은성샘 요청...

   nedteSudang1.Value := fn_get_pynmmt_n('SW', SWCD);            // 장애인진료수당        JOBTYPE_CD
   nedteSudang2.Value := fn_get_pynmmt_n('SC', SCCD);            // 직제수당
   nedteSudang3.Value := aQry.FieldByName('BBNS_ALW').AsInteger; // 상여수당
   nedteSudang4.Value := fn_get_pynmmt_n('SU', SUCD);            // 2021.05.18 출납수당 ...김은성샘 요청...

   chk_Intern.Checked := IsIntern;
//   if IsIntern then
//      nedteSudang1.Value := nedteSudang1.Value * 0.8;

end;
procedure TGB0101S.BitBtn5Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry(CdSet1);
   DispGrid(CdSet1, AdvColumnGrid1);
end;

procedure TGB0101S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB0101S.FormShow(Sender: TObject);
var
   nYear: Word;
begin
     InitControl;


     nYear := StrToIntDef(Copy(DateToStr(Date), 1, 4), 2010);

     DateTimePicker1.Date := EncodeDate(nYear, 1, 1);
     DateTimePicker2.Date := EncodeDate(nYear, 12, 31);

     DateTimePickerPRTDATE.Date := Date;
end;

procedure TGB0101S.AdvColumnGrid1DblClick(Sender: TObject);
begin
   if (AdvColumnGrid1.Row < 1) then exit;
   if (Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) = '') then exit;

   ClearPerInfo;
   SetQryPerInfo(Trim(AdvColumnGrid1.Cells[0,  AdvColumnGrid1.Row]),
                 Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]),
                 CDSet1);
   DispperInfo(CDSet1);

   PageControl1.ActivePageIndex := 1;

end;

procedure TGB0101S.BitBtn2Click(Sender: TObject);
begin

   if (AdvColumnGrid2.RowCount < 2) or
      ((AdvColumnGrid2.RowCount = 2) and
       (Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]) = '')) then
   begin
      MessageDlg('저장할 정보가 없습니다. ', mtInformation, [mbOK], 0);
      exit;
   end;

   if (AdvColumnGrid2.ColCount <> 2) then
   begin
      MessageDlg('잘못된 데이터 형식입니다. 확인하시기 바랍니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   if not ChkValidYear then
   begin
      MessageDlg('당해년도에 급여자료가 생성되지 않았습니다.' + #13#10 +
                 '"자동생성" 후 사용하시기 바랍니다.', mtWarning, [mbOk], 0);
      exit;
   end;

   SaveAmtToDB;

   PageControl1.ActivePageIndex := 0;
end;

procedure TGB0101S.BitBtn1Click(Sender: TObject);
begin
   if not UpdateInfo then exit;
   PageControl1.ActivePageIndex := 0;
   BitBtn5Click(nil);
end;

procedure TGB0101S.CalcSalInfo(aySal: Integer);
var
  tmpVal: Integer;
begin
   tmpVal := aySal;
   if chk_Intern.Checked then
      tmpVal := Ceil((tmpVal + nedteSudang1.Value + nedteSudang3.Value) * 0.8) // 기본급 + 장애인진료수당
   else
      tmpVal := tmpVal + Trunc(nedteSudang1.Value) + Trunc(nedteSudang3.Value);

//   nedteSal.Value   := tmpVal + nedteSudang2.Value;
   nedteSal.Value   := tmpVal + nedteSudang2.Value + nedteSudang4.Value; // 2021.05.18 출납수당 추가..김은성샘 요청....

//   nedteSal.Value   := aySal + nedteSudang1.Value + nedteSudang2.Value;
   nedtAnsalT.Value := (nedteSal.Value) * 12 + nedtBns.Value;
end;

procedure TGB0101S.SetQryAutoF(IsSelected: Boolean; aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      if not IsSelected then
      begin
          SQL.Add(' INSERT INTO GBMOSALTJ_FIX                                      ');
          SQL.Add(' SELECT CONVERT(CHAR(4),GETDATE(),112) AS YR,                   ');
          SQL.Add('        ID,                                                     ');
          SQL.Add('        0 BNS,                                                  ');
          SQL.Add('        0 NORMAL_SAL,                                           ');
          SQL.Add('        CONVERT(CHAR(8),GETDATE(),112) AS EDIT_DT,              ');
          SQL.Add('        ''US001'' AS EDIT_ID                                    ');
          SQL.Add('   FROM GBSALBCT                                                ');
          SQL.Add('  WHERE RTRIM(RET_DT) IS NULL                                   ');
          SQL.Add('    AND JOBTYPE1_CD IN (''1'', ''6'')                           ');
          SQL.Add('    AND LEN(ID) = 7                                             ');
          SQL.Add('    AND ID NOT IN (SELECT B.ID                                  ');
          SQL.Add('                     FROM GBMOSALTJ_FIX B                       ');
          SQL.Add('                    WHERE B.YR = CONVERT(CHAR(4),GETDATE(),112))');

          ExecSQL;
      end
      else begin
          SQL.Add('  SELECT B.ID,                                                       ');
          SQL.Add('         B.NM,                                                       ');
          SQL.Add('         B.SSN,                                                      ');
          SQL.Add('         B.JOBTYPE_CD,                                               ');
          SQL.Add('         C.CODNAME        JOBNM,                                     ');
          SQL.Add('         B.POSRK_CD,                                                 ');
          SQL.Add('         D.CODNAME        POSRKNM,                                   ');
          SQL.Add('         B.COST_UNT_CD,                                              ');
          SQL.Add('         E.DEPT_NM,                                                  ');
          SQL.Add('         B.IN_HOSPI_DT,                                              ');
          SQL.Add('         B.RET_DT,                                                   ');
          SQL.Add('         0                NORMAL_SAL,                                ');
          SQL.Add('         0                BNS,                                       ');          
          SQL.Add('         CONVERT(CHAR(4),GETDATE(),112) YR                           ');
          SQL.Add('    FROM GBSALBCT B,                                                 ');
          SQL.Add('         CCCODEST C,                                                 ');
          SQL.Add('         CCCODEST D,                                                 ');
          SQL.Add('         CCDEPART E                                                  ');
          SQL.Add('   WHERE C.CODEGUBN = ''005''                                        ');
          SQL.Add('     AND D.CODEGUBN = ''007''                                        ');
          SQL.Add('     AND B.JOBTYPE_CD  *= C.CCD                                      ');
          SQL.Add('     AND B.POSRK_CD    *= D.CCD                                      ');
          SQL.Add('     AND B.COST_UNT_CD *= E.DEPT_CD                                  ');
          SQL.Add('     AND RTRIM(B.RET_DT) IS NULL                                     ');
          SQL.Add('     AND B.ID NOT IN (SELECT A.ID                                    ');
          SQL.Add('                        FROM GBMOSALTJ_FIX A                         ');
          SQL.Add('                       WHERE A.YR = CONVERT(CHAR(4),GETDATE(),112))  ');

          Open;
      end;
   end;
end;

procedure TGB0101S.DispAutoD(aQry: TAdoQuery; aGrid:TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[0, i+1]  := Trim(aQry.FieldByName('ID').AsString);
      aGrid.Cells[1, i+1]  := Trim(aQry.FieldByName('NM').AsString);
      aGrid.Cells[2, i+1]  := InsertChar(Trim(aQry.FieldByName('SSN').AsString), 7, '-');
      aGrid.Cells[3, i+1]  := Trim(aQry.FieldByName('JOBNM').AsString);
      aGrid.Cells[4, i+1]  := Trim(aQry.FieldByName('POSRKNM').AsString);
      aGrid.Cells[5, i+1]  := Trim(aQry.FieldByName('DEPT_NM').AsString);
      aGrid.Cells[6, i+1]  := StrToDateF(Trim(aQry.FieldByName('IN_HOSPI_DT').AsString));
      aGrid.Cells[7, i+1]  := StrToDateF(Trim(aQry.FieldByName('RET_DT').AsString));
      aGrid.Cells[8, i+1]  := FormatFloat('#,##0', aQry.FieldByName('NORMAL_SAL').AsCurrency);
      aGrid.Cells[9, i+1]  := Trim(aQry.FieldByName('YR').AsString);
      aQry.Next;
   end;

end;

procedure TGB0101S.SaveAmtToDB;
const
   VALID_ID_LEN = 7;
var
  i, iSCnt: Integer;
  Amt: Integer;
  ID, FieldNM: String;
begin
   iSCnt := 0;

   Gauge2.MaxValue := AdvColumnGrid2.RowCount;
   GAuge2.MinValue := 0;
   for i:=0 to AdvColumnGrid2.RowCount-1 do
   begin
      Gauge2.Progress := i;

      ID := Trim(AdvColumnGrid2.Cells[0, i+1]);
      if Length(ID) <> VALID_ID_LEN then    // 7자리가 아니면 패쑤
         Continue;

      if (Copy(ID, 1, 1) <> 'A') and (not(StrToIntDef(Copy(ID, 1, 1), 0) in [1..9])) then
         Continue;                         // 'A'로시작되지 않거나 숫자가 아니면 패쑤

      if not IsExistID(ID, RadioGroup2.ItemIndex, chk_UnconditionalSave.Checked) then
         Continue;                         // ID가 퇴사자 이거나 존재하지 않으면 패쑤

      Amt := StrToIntDef(Trim(AdvColumnGrid2.Cells[1, i+1]), 0);

      if RadioGroup2.ItemIndex = 0 then
         FieldNM := 'NORMAL_SAL'
      else if RadioGroup2.ItemIndex = 1 then
         FieldNM := 'BNS'
      else
         FieldNM := 'BBNS_ALW';

      if RadioGroup2.ItemIndex in [0,1] then
         UpdateXLSToDB(ID, FieldNM, Amt)
      else
         UpdateXLSToDB_GBSALBCT(ID, FieldNM, Amt);

      Inc(iSCnt);
   end;
   Gauge2.Progress := AdvColumnGrid2.RowCount;

   MessageDlg(Format('%d 건의 데이터가 저장되었습니다.', [iSCnt]), mtInformation, [mbOK], 0);
end;

function TGB0101S.IsExistID(aID: String; aType: Integer; IsUnconditionalSave: Boolean=False): Boolean;
var
   iAmt: Integer;
begin
   Result := False;
   if Trim(aID) = '' then exit;
   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT a.ID,                                  ');
      SQL.Add('        a.NORMAL_SAL,                          ');
      SQL.Add('        a.BNS                                  ');
      SQL.Add('   FROM GBMOSALTJ_FIX a,                       ');
      SQL.Add('        GBSALBCT b                             ');
      SQL.Add('  WHERE a.ID = b.ID                            ');
      SQL.Add('    AND RTRIM(b.RET_DT) IS NULL                ');
      SQL.Add('    AND a.ID = :ID                             ');
      SQL.Add('    AND a.YR = CONVERT(CHAR(4),GETDATE(),112)  ');

      Parameters.ParamByName('ID').Value := aID;

      Open;

      if RecordCount < 1 then exit;

      if aType = 0 then
         iAmt := FieldByName('NORMAL_SAL').AsInteger
      else
         iAmt := FieldByName('BNS').AsInteger;

      if not IsUnconditionalSave and (iAmt > 0) then
         exit;

      Result := True;
   end;
end;

function  TGB0101S.ChkValidYear: Boolean;
begin
   Result := False;
   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT MAX(DISTINCT(YR)) M_YR,             ');
      SQL.Add('       CONVERT(CHAR(4),GETDATE(),112) C_YR  ');
      SQL.Add('  FROM GBMOSALTJ_FIX                        ');

      Open;

      if RecordCount < 1 then
         exit;

      if Trim(FieldByName('M_YR').AsString) = '' then
         exit;

      if Trim(FieldByName('M_YR').AsString) <> Trim(FieldByName('C_YR').AsString) then
         exit;

      Result := True;
   end;
end;

procedure TGB0101S.UpdateXlsToDB(aID, aDestField: String; aAmt: Integer);
begin
   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' UPDATE GBMOSALTJ_FIX SET                   ');
      SQL.Add('    ' + aDestField + ' = ' + IntToStr(aAmt)  );
      SQL.Add('  WHERE ID = :ID                            ');
      SQL.Add('    AND YR = CONVERT(CHAR(4),GETDATE(),112) ');

      Parameters.ParamByName('ID').Value := aID;

      ExecSQL;
   end;
end;

procedure TGB0101S.UpdateXlsToDB_GBSALBCT(aID, aDestField: String; aAmt: Integer);
begin
   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' UPDATE GBSALBCT SET                        ');
      SQL.Add('    ' + aDestField + ' = ' + IntToStr(aAmt)  );
      SQL.Add('  WHERE ID = :ID                            ');

      Parameters.ParamByName('ID').Value := aID;

      ExecSQL;
   end;

end;

procedure TGB0101S.BitBtn3Click(Sender: TObject);
begin
   SetQryAutoF(True, Cdset1);
   if Cdset1.RecordCount < 1 then
   begin
      MessageDlg('새로 생성할 정보가 없습니다.', mtWarning, [mbOK], 0);
      exit;
   end;
   DispGrid(cdset1, AdvColumnGrid1);
   SetQryAutoF(False, Cdset1);
   edtID.Text := '';
   InitCombo;
end;

procedure TGB0101S.bbt_ToExcelClick(Sender: TObject);
begin
   if (AdvColumnGrid1.RowCount <= 1) or (Trim(AdvColumnGrid1.Cells[0,1]) = '') then
   begin
      MessageDlg('변환할 데이터가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 변환 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      GridToExcel(AdvColumnGrid1);
    Finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;

end;

procedure TGB0101S.nedteAnsalChange(Sender: TObject);
begin
   CalcSalInfo(Round(nedteAnsal.Value));
end;

procedure TGB0101S.BitBtn4Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid2);
   PageControl1.ActivePageIndex := 2;
   RadioGroup2.ItemIndex := 0;
   Gauge2.Progress := 0;
end;

procedure TGB0101S.BitBtn7Click(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
   BitBtn5Click(nil);
end;

procedure TGB0101S.BitBtn9Click(Sender: TObject);
var
  ARow: Integer;
begin
   if OpenDialog1.Execute then
   begin
      try
         Screen.Cursor := crHourGlass;
//         AdvCGrid.Clear;
         InitGrid(AdvColumnGrid2);
//         sbFName.Panels.Items[0].Text := OpenDialog1.FileName;
         Self.Update;
         AdvColumnGrid2.LoadFromXLS(OpenDialog1.FileName);
      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

function TGB0101S.RepStr(aDest, aFind, aRepStr: String): String;
begin
   Result := StringReplace(aDest, aFind, aRepStr, [rfReplaceAll ]);
end;

procedure  TGB0101S.BizInfo(aQry: TADOQuery; var BizNM, Presi: String);
begin
   BizNM := '';
   Presi := '';

   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT BIZSNM,  ');
      Sql.Add('        PRESI    ');
      Sql.Add('   FROM CCSNUDHT ');

      Open;

      if  RecordCount < 1 then exit;

      BizNM := Trim(FieldByName('BIZSNM').AsString);
      Presi := Trim(FieldByName('PRESI').AsString);

//showmessage(FormatDateTime('yyyymmdd', DateTimePickerPRTDATE.Date));
      if FormatDateTime('yyyymmdd', DateTimePickerPRTDATE.Date) <= '20100608' then
         Presi := '김명진';

   end;
end;

function TGB0101S.GetInsRate: Double;
begin
   Result := fn_get_Tax_V_Rate('01', '1') +   // 국민연금
             fn_get_Tax_V_Rate('02', '1') +   // 건강보험
            (fn_get_Tax_V_Rate('03', '1') * fn_get_Tax_V_Rate('02', '1') * 0.01) +  // 장기요양보험
             fn_get_Tax_V_Rate('04', '1') +   // 고용보험
             fn_get_Tax_V_Rate('05', '1') ;   // 산재보험
end;

function TGB0101S.GetSWell(aQry: TADOQuery): Integer;
begin
   Result := -1;

   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT AMT_B + AMT_A AMT_T  ');
      Sql.Add('   FROM GBPYWELM             ');
      Sql.Add('  WHERE YR = :YR             ');
      Sql.Add('    AND ID = :ID             ');

      Parameters.ParamByName('YR').Value := Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]);
      Parameters.ParamByName('ID').Value := Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]);


      Open;

      if RecordCount < 1 then exit;

      Result := FieldByName('AMT_T').AsInteger;

   end;
end;

procedure TGB0101S.BitBtn10Click(Sender: TObject);
var
  BizNM, Presi, JobType, Dutycd: String;
  SWAmt, SCAmt, NSal, SBns: Integer;
  SWAmt01, SCAmt01, NSal01, SBns01: Integer;
  NM, SSN, DEPT_NM, JOBNM, IN_HOSPI_DT: String;
  ssExeName, ssExeName1,ssExeName2: string;
  SUAmt: Integer;  // 2021.05.18 출납수당 ...김은성샘 요청...
begin
     if Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) = '' then begin
        MessageDlg('출력대상이 존재하지 않습니다. 조회후 출력하십시오.' , mtInformation, [mbOK], 0);
        exit;
     end;

     try
        BizInfo(CDSet1, BizNM, Presi);

        SetQryPerInfo(Trim(AdvColumnGrid1.Cells[0,  AdvColumnGrid1.Row]),
                      Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]),
                      CDSet1);

        if CDSet1.RecordCount < 1 then
        begin
           MessageDlg('조회하신 사원에 연봉정보가 없습니다. 확인하신 후 작업하세요', mtInformation, [mbOK], 0);
           exit;
        end;

      Screen.Cursor := crHourGlass;
        if not Assigned(GB01011R) then
           GB01011R :=  TGB01011R.Create(Application);

       //2017.11.16 경로 변경
        ssExeName := UpperCase(Application.ExeName);
        ssExeName := StringReplace(ssExeName, 'GB.EXE', '연봉계약 1조.rtf', [rfReplaceAll ]);
        GB01011R.QRRichText1.Lines.LoadFromFile(ssExeName);


        ssExeName1 := UpperCase(Application.ExeName);
        ssExeName1 := StringReplace(ssExeName1, 'GB.EXE', '연봉계약 5조.rtf', [rfReplaceAll ]);
        GB01011R.QRRichText2.Lines.LoadFromFile(ssExeName1);

        ssExeName2 := UpperCase(Application.ExeName);
        ssExeName2 := StringReplace(ssExeName2, 'GB.EXE', '연봉계약 6조.rtf', [rfReplaceAll ]);
        //GB01011R.QRRichText6.Lines.LoadFromFile(ssExeName2);




       {
        GB01011R.QRRichText1.Lines.LoadFromFile('..\media\연봉계약 1조.rtf');
        GB01011R.QRRichText5.Lines.LoadFromFile('..\media\연봉계약 5조.rtf');
        GB01011R.QRRichText6.Lines.LoadFromFile('..\media\연봉계약 6조.rtf');
        }
        if not Assigned(GB01012R) then
           GB01012R :=  TGB01012R.Create(Application);


        SCAmt := fn_get_pynmmt_n('SC', Trim(CdSet1.FieldByName('DUTY_ALWCD').AsString)) * 12;
        SWAmt := fn_get_pynmmt_n('SW', Trim(CdSet1.FieldByName('OTH5_ALWCD').AsString));
        SBns  := CdSet1.FieldByName('BBNS_ALW').AsInteger;
        SUAmt := fn_get_pynmmt_n('SU', Trim(CdSet1.FieldByName('MNTR_ALWCD').AsString)); // 2021.05.18 출납수당 ...김은성샘 요청...

        if CDSet2.RecordCount < 1 then begin
          SCAmt01 := 0;
          SWAmt01 := 0;
          SBns01  := 0;
          NSal01  := 0;
        end else begin
          SCAmt01 := CdSet2.FieldByName('DUTY_ALW'       ).AsInteger * 12;
          SWAmt01 := CdSet2.FieldByName('OTH5_ALW'       ).AsInteger;
          SBns01  := CdSet2.FieldByName('BBNS_ALW').AsInteger;
          NSal01  := CDSet2.FieldByName('NORMAL_SAL').AsInteger;
        end;

        JobType := Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString);
        Dutycd  := Trim(CDSet1.FieldByName('CU_DUTY_CD').AsString);
        NSal    := CDSet1.FieldByName('NORMAL_SAL').AsInteger;

        NM           := Trim(CDSet1.FieldByName('NM').AsString);
        SSN          := Copy(Trim(CDSet1.FieldByName('SSN').AsString),1,6) + '-' + Copy(Trim(CDSet1.FieldByName('SSN').AsString),7,7);
        DEPT_NM      := Trim(CDSet1.FieldByname('DEPT_NM').AsString);
        JOBNM        := Trim(CDSet1.FieldByname('JOBNM').AsString);
        IN_HOSPI_DT  := Trim(CDSet1.FieldByname('IN_HOSPI_DT').AsString);

        if AnsiCompareText(CDSet1.FieldByName('INTERN_YN').AsString, 'Y') = 0 then
        begin
           SWAmt := Trunc(SWAmt *  0.8 * 0.1) * 10;
           NSal  := Trunc(NSal  *  0.8 * 0.1) * 10;
           SBns  := Trunc(NSal  *  0.8 * 0.1) * 10;

           SWAmt01 := Trunc(SWAmt01 *  0.8 * 0.1) * 10;
           NSal01  := Trunc(NSal01  *  0.8 * 0.1) * 10;
           SBns01  := Trunc(NSal01  *  0.8 * 0.1) * 10;
       end;
        SWAmt := SWAmt * 12;
        NSal  := NSal  * 12;
        SBns  := SBns  * 12;

        SWAmt01 := SWAmt01 * 12;
        NSal01  := NSal01  * 12;
        SBns01  := SBns01  * 12;

        if NSal01 = 0 then begin
          SCAmt01 := 0;
          SWAmt01 := 0;
          SBns01  := 0;
          NSal01  := 0;
        end;

        GB01011R.DispEmpInfo(BizNM,
                             Presi,
                             NM,
                             SSN,
                             DEPT_NM,
                             JOBNM,
                             IN_HOSPI_DT,
                             Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]));



        GB01011R.DispSalInfo(Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]), NSal + SCAmt + SWAmt + SBns,
                             NSal01 + SCAmt01 + SWAmt01 + SBns01,
                             NSal  ,
                             SWAmt ,
                             SCAmt ,
                             SBns  ,
                             Trunc((NSal + SCAmt + SWAmt + SBns) / 12),
                             Trunc(NSal/12),
                             Trunc(SWAmt/12),
                             Trunc(SCAmt/12),
                             Trunc(SBns /12));


        //GB01011R.qrlblDate.Caption := InsertComma1(GetSysDate);
        GB01011R.qrlblDate.Caption := FormatDateTime('yyyy.mm.dd', DateTimePickerPRTDATE.Date) + '.';

        GB01012R.DispSalInfo(Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]),
                             DEPT_NM,
                             NM,
                             NSal,                        // 연봉
                             SWAmt,                                                                  // 장애인진료수당
                             SCAmt,                                                                  // 직책수당
                             SBns,
                             GetSWell(CdSet1),                                                       // 선택적복리후생비
                             fn_get_tvac_bon_ja(Trim(JobType)),                 // 명절휴가비
                             fn_get_stvac_bon_ja(Trim(JobType),Trim(Dutycd)),   // 여름휴가비
                             -1,                                                                     // 교육훈련비
                             -1,                                                                     // 기타복리후생비
                             GetInsRate);

        with GBMAIN.QRCompositeReport1 do
        begin
           PrinterSettings.Copies := SpinEditCOPIES.Value;
           Reports.Clear;
           Reports.Add(GB01011R.QuickRep1);
           //Reports.Add(GB01012R.QuickRep1);
           Preview;
           PrinterSettings.Copies := 1;           
        end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

{*----------------------------------------------------------------------------*
   명절휴가비 구하기 - 일반직
   무조건 지급함
 *----------------------------------------------------------------------------*}

function TGB0101S.fn_get_tvac_bon_ja(JobType: String): Integer;
begin
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if ((Trim(JobType) = '01') or
       (Trim(JobType) = '03') or
       (Trim(JobType) = '07') or
       (Trim(JobType) = '16')) then       // 치과의사직
      Result := fn_get_pynmmt_n('E8', 'D')
   else
      Result := fn_get_pynmmt_n('E8', 'G');
end;

{*----------------------------------------------------------------------------*
   여름휴가비 구하기 - 일반직
   무조건 지급함
 *----------------------------------------------------------------------------*}
function TGB0101S.fn_get_stvac_bon_ja(JobType, duty_cd: String): Integer;
begin
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if (Trim(JobType) = '01') then
      Result := fn_get_pynmmt_n('E9', 'P')
   else if ((Trim(JobType) = '03') or
            (Trim(JobType) = '07') or
            (Trim(JobType) = '16') or
                                                   //2100, 3100, 3200, 3300, 3400 (총무과장, 총무팀장, 원무팀장, 보건팀장, 간호팀장)
            (Trim(duty_cd) = '2100') or
            (Trim(duty_cd) = '3100') or
            (Trim(duty_cd) = '3200') or
            (Trim(duty_cd) = '3300') or
            (Trim(duty_cd) = '3400')

           ) then       // 치과의사직, 혹은 팀장급
      Result := fn_get_pynmmt_n('E9', 'D')
   else
      Result := fn_get_pynmmt_n('E9', 'G');
end;



procedure TGB0101S.RzBitBtn1Click(Sender: TObject);
var
   i: Integer;
var
  BizNM, Presi, JobType, Dutycd: String;
  SWAmt, SCAmt, NSal, SBns: Integer;
  SWAmt01, SCAmt01, NSal01, SBns01: Integer;
  NM, SSN, DEPT_NM, JOBNM, IN_HOSPI_DT: String;
  ssExeName, ssExeName1,ssExeName2: string;
  
begin
     try
     BizInfo(CDSet1, BizNM, Presi);
     for i := 1 to AdvColumnGrid1.RowCount - 1 do begin
     if Trim(AdvColumnGrid1.Cells[0, i]) = '' then begin
        MessageDlg('출력대상이 존재하지 않습니다. 조회후 출력하십시오.' , mtInformation, [mbOK], 0);
        exit;
     end;

        if (AdvColumnGrid1.Cells[8, i] = '0') and (AdvColumnGrid1.Cells[9, i] = '0') then Continue;
        SetQryPerInfo(Trim(AdvColumnGrid1.Cells[0,  i]),
                      Trim(AdvColumnGrid1.Cells[10, i]),
                      CDSet1);

        if CDSet1.RecordCount < 1 then
        begin
           MessageDlg('조회하신 사원에 연봉정보가 없습니다. 확인하신 후 작업하세요', mtInformation, [mbOK], 0);
           exit;
        end;

        if CDSet2.RecordCount < 1 then begin
          SCAmt01 := 0;
          SWAmt01 := 0;
          SBns01  := 0;
          NSal01  := 0;
        end else begin
          SCAmt01 := CdSet2.FieldByName('DUTY_ALW'       ).AsInteger * 12;
          SWAmt01 := CdSet2.FieldByName('OTH5_ALW'       ).AsInteger;
          SBns01  := CdSet2.FieldByName('BBNS_ALW').AsInteger;
          NSal01  := CDSet2.FieldByName('NORMAL_SAL').AsInteger;
        end;

      Screen.Cursor := crHourGlass;
        if not Assigned(GB01011R) then
           GB01011R :=  TGB01011R.Create(Application);

       //2019.07.12 경로 변경
        ssExeName := UpperCase(Application.ExeName);
        ssExeName := StringReplace(ssExeName, 'GB.EXE', '연봉계약 1조.rtf', [rfReplaceAll ]);
        GB01011R.QRRichText1.Lines.LoadFromFile(ssExeName);


        ssExeName1 := UpperCase(Application.ExeName);
        ssExeName1 := StringReplace(ssExeName1, 'GB.EXE', '연봉계약 5조.rtf', [rfReplaceAll ]);
        //GB01011R.QRRichText5.Lines.LoadFromFile(ssExeName1);

        ssExeName2 := UpperCase(Application.ExeName);
        ssExeName2 := StringReplace(ssExeName2, 'GB.EXE', '연봉계약 6조.rtf', [rfReplaceAll ]);
        //GB01011R.QRRichText6.Lines.LoadFromFile(ssExeName2);

        GB01011R.QRBand1.Height := 900;
        GB01011R.QRRichText1.Height := 900;

        GB01011R.QRChildBand1.Height := 900;
        GB01011R.QRRichText2.Height := 500;

        if not Assigned(GB01012R) then
           GB01012R :=  TGB01012R.Create(Application);


        SCAmt := fn_get_pynmmt_n('SC', Trim(CdSet1.FieldByName('DUTY_ALWCD').AsString)) * 12;
        SWAmt := fn_get_pynmmt_n('SW', Trim(CdSet1.FieldByName('OTH5_ALWCD').AsString));
        SBns  := CdSet1.FieldByName('BBNS_ALW').AsInteger;

        JobType := Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString);
        Dutycd  := Trim(CDSet1.FieldByName('CU_DUTY_CD').AsString);
        NSal    := CDSet1.FieldByName('NORMAL_SAL').AsInteger;

        NM           := Trim(CDSet1.FieldByName('NM').AsString);
        SSN          := Copy(Trim(CDSet1.FieldByName('SSN').AsString),1,6) + '-' + Copy(Trim(CDSet1.FieldByName('SSN').AsString),7,7);
        DEPT_NM      := Trim(CDSet1.FieldByname('DEPT_NM').AsString);
        JOBNM        := Trim(CDSet1.FieldByname('JOBNM').AsString);
        IN_HOSPI_DT  := Trim(CDSet1.FieldByname('IN_HOSPI_DT').AsString);

        if AnsiCompareText(CDSet1.FieldByName('INTERN_YN').AsString, 'Y') = 0 then
        begin
           SWAmt := Trunc(SWAmt *  0.8 * 0.1) * 10;
           NSal  := Trunc(NSal  *  0.8 * 0.1) * 10;
           SBns  := Trunc(NSal  *  0.8 * 0.1) * 10;

           SWAmt01 := Trunc(SWAmt01 *  0.8 * 0.1) * 10;
           NSal01  := Trunc(NSal01  *  0.8 * 0.1) * 10;
           SBns01  := Trunc(NSal01  *  0.8 * 0.1) * 10;
       end;
        SWAmt := SWAmt * 12;
        NSal  := NSal  * 12;
        SBns  := SBns  * 12;

        SWAmt01 := SWAmt01 * 12;
        NSal01  := NSal01  * 12;
        SBns01  := SBns01  * 12;

        if NSal01 = 0 then begin
          SCAmt01 := 0;
          SWAmt01 := 0;
          SBns01  := 0;
          NSal01  := 0;
        end;

        GB01011R.DispEmpInfo(BizNM,
                             Presi,
                             NM,
                             SSN,
                             DEPT_NM,
                             JOBNM,
                             IN_HOSPI_DT,
                             Trim(AdvColumnGrid1.Cells[10, i]));



        GB01011R.DispSalInfo(Trim(AdvColumnGrid1.Cells[10, i]), NSal + SCAmt + SWAmt + SBns,
                             NSal01 + SCAmt01 + SWAmt01 + SBns01,
                             NSal  ,
                             SWAmt ,
                             SCAmt ,
                             SBns  ,
                             Trunc((NSal + SCAmt + SWAmt + SBns) / 12),
                             Trunc(NSal/12),
                             Trunc(SWAmt/12),
                             Trunc(SCAmt/12),
                             Trunc(SBns /12));


        //GB01011R.qrlblDate.Caption := InsertComma1(GetSysDate);
        GB01011R.qrlblDate.Caption := FormatDateTime('yyyy.mm.dd', DateTimePickerPRTDATE.Date) + '.';

        GB01012R.DispSalInfo(Trim(AdvColumnGrid1.Cells[10, i]),
                             DEPT_NM,
                             NM,
                             NSal,                        // 연봉
                             SWAmt,                                                                  // 장애인진료수당
                             SCAmt,                                                                  // 직책수당
                             SBns,
                             GetSWell(CdSet1),                                                       // 선택적복리후생비
                             fn_get_tvac_bon_ja(Trim(JobType)),                 // 명절휴가비
                             fn_get_stvac_bon_ja(Trim(JobType),Trim(Dutycd)),   // 여름휴가비
                             -1,                                                                     // 교육훈련비
                             -1,                                                                     // 기타복리후생비
                             GetInsRate);



       if SpinEditCOPIES.Value = 1 then
          GB01011R.QuickRep1.Print
       else
       begin
          GB01011R.QuickRep1.Print;
          GB01011R.QuickRep1.Print;
       end;

        //GB01012R.QuickRep1.Print;
     end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

{
procedure TGB0101S.RzBitBtn1Click(Sender: TObject);
var
   i: Integer;
var
  BizNM, Presi, JobType, Dutycd: String;
  SWAmt, SCAmt, NSal, SBns: Integer;
  SWAmt01, SCAmt01, NSal01, SBns01: Integer;
  NM, SSN, DEPT_NM, JOBNM, IN_HOSPI_DT: String;
begin
     try
     BizInfo(CDSet1, BizNM, Presi);
     for i := 1 to AdvColumnGrid1.RowCount - 1 do begin
     if Trim(AdvColumnGrid1.Cells[0, i]) = '' then begin
        MessageDlg('출력대상이 존재하지 않습니다. 조회후 출력하십시오.' , mtInformation, [mbOK], 0);
        exit;
     end;

        if (AdvColumnGrid1.Cells[8, i] = '0') and (AdvColumnGrid1.Cells[9, i] = '0') then Continue;
        SetQryPerInfo(Trim(AdvColumnGrid1.Cells[0,  i]),
                      Trim(AdvColumnGrid1.Cells[10, i]),
                      CDSet1);

        if CDSet1.RecordCount < 1 then
        begin
           MessageDlg('조회하신 사원에 연봉정보가 없습니다. 확인하신 후 작업하세요', mtInformation, [mbOK], 0);
           exit;
        end;

        if CDSet2.RecordCount < 1 then begin
          SCAmt01 := 0;
          SWAmt01 := 0;
          SBns01  := 0;
          NSal01  := 0;
        end else begin
          SCAmt01 := CdSet2.FieldByName('DUTY_ALW'       ).AsInteger * 12;
          SWAmt01 := CdSet2.FieldByName('OTH5_ALW'       ).AsInteger;
          SBns01  := CdSet2.FieldByName('BBNS_ALW').AsInteger;
          NSal01  := CDSet2.FieldByName('NORMAL_SAL').AsInteger;
        end;

      Screen.Cursor := crHourGlass;
        if not Assigned(GB01011R) then
           GB01011R :=  TGB01011R.Create(Application);


        if not Assigned(GB01012R) then
           GB01012R :=  TGB01012R.Create(Application);


        SCAmt := fn_get_pynmmt_n('SC', Trim(CdSet1.FieldByName('DUTY_ALWCD').AsString)) * 12;
        SWAmt := fn_get_pynmmt_n('SW', Trim(CdSet1.FieldByName('OTH5_ALWCD').AsString));
        SBns  := CdSet1.FieldByName('BBNS_ALW').AsInteger;

        JobType := Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString);
        Dutycd  := Trim(CDSet1.FieldByName('CU_DUTY_CD').AsString);
        NSal    := CDSet1.FieldByName('NORMAL_SAL').AsInteger;

        NM           := Trim(CDSet1.FieldByName('NM').AsString);
        SSN          := Copy(Trim(CDSet1.FieldByName('SSN').AsString),1,6) + '-' + Copy(Trim(CDSet1.FieldByName('SSN').AsString),7,7);
        DEPT_NM      := Trim(CDSet1.FieldByname('DEPT_NM').AsString);
        JOBNM        := Trim(CDSet1.FieldByname('JOBNM').AsString);
        IN_HOSPI_DT  := Trim(CDSet1.FieldByname('IN_HOSPI_DT').AsString);

        if AnsiCompareText(CDSet1.FieldByName('INTERN_YN').AsString, 'Y') = 0 then
        begin
           SWAmt := Trunc(SWAmt *  0.8 * 0.1) * 10;
           NSal  := Trunc(NSal  *  0.8 * 0.1) * 10;
           SBns  := Trunc(NSal  *  0.8 * 0.1) * 10;

           SWAmt01 := Trunc(SWAmt01 *  0.8 * 0.1) * 10;
           NSal01  := Trunc(NSal01  *  0.8 * 0.1) * 10;
           SBns01  := Trunc(NSal01  *  0.8 * 0.1) * 10;
       end;
        SWAmt := SWAmt * 12;
        NSal  := NSal  * 12;
        SBns  := SBns  * 12;

        SWAmt01 := SWAmt01 * 12;
        NSal01  := NSal01  * 12;
        SBns01  := SBns01  * 12;

        if NSal01 = 0 then begin
          SCAmt01 := 0;
          SWAmt01 := 0;
          SBns01  := 0;
          NSal01  := 0;
        end;

        GB01011R.DispEmpInfo(BizNM,
                             Presi,
                             NM,
                             SSN,
                             DEPT_NM,
                             JOBNM,
                             IN_HOSPI_DT,
                             Trim(AdvColumnGrid1.Cells[10, i]));



        GB01011R.DispSalInfo(Trim(AdvColumnGrid1.Cells[10, i]), NSal + SCAmt + SWAmt + SBns,
                             NSal01 + SCAmt01 + SWAmt01 + SBns01,
                             NSal  ,
                             SWAmt ,
                             SCAmt ,
                             SBns  ,
                             Trunc((NSal + SCAmt + SWAmt + SBns) / 12),
                             Trunc(NSal/12),
                             Trunc(SWAmt/12),
                             Trunc(SCAmt/12),
                             Trunc(SBns /12));


        //GB01011R.qrlblDate.Caption := InsertComma1(GetSysDate);
        GB01011R.qrlblDate.Caption := FormatDateTime('yyyy.mm.dd', DateTimePickerPRTDATE.Date) + '.';

        GB01012R.DispSalInfo(Trim(AdvColumnGrid1.Cells[10, i]),
                             DEPT_NM,
                             NM,
                             NSal,                        // 연봉
                             SWAmt,                                                                  // 장애인진료수당
                             SCAmt,                                                                  // 직책수당
                             SBns,
                             GetSWell(CdSet1),                                                       // 선택적복리후생비
                             fn_get_tvac_bon_ja(Trim(JobType)),                 // 명절휴가비
                             fn_get_stvac_bon_ja(Trim(JobType),Trim(Dutycd)),   // 여름휴가비
                             -1,                                                                     // 교육훈련비
                             -1,                                                                     // 기타복리후생비
                             GetInsRate);

        GB01011R.QuickRep1.Print;
        //GB01012R.QuickRep1.Print;
     end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

}
end.
