unit GB2220T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, GradRoundBtn, sButtonControl, sCustomButton, Buttons,
  Grids, BaseGrid, AdvGrid, Mask, DBCtrls, ExtCtrls, ComCtrls, NumEdit,
  AdvCombo, ColCombo, DB, ADODB;

type
  TGB2220S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    gbx_Ot: TGroupBox;
    Label6: TLabel;
    Label17: TLabel;
    Label63: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label49: TLabel;
    dbed_Ot_Hol_Wk: TDBEdit;
    dbed_Ot_Ovr_Tm: TDBEdit;
    dbed_Ot_Ngt_Tm: TDBEdit;
    GroupBox1: TGroupBox;
    Label66: TLabel;
    Label67: TLabel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label21: TLabel;
    Label27: TLabel;
    Label35: TLabel;
    bbt_Insert: TBitBtn;
    BitBtn1: TBitBtn;
    GroupBox2: TGroupBox;
    AdvStringGrid1: TAdvStringGrid;
    GroupBox3: TGroupBox;
    AdvStringGrid2: TAdvStringGrid;
    gbx_Condition: TGroupBox;
    Label85: TLabel;
    Label84: TLabel;
    Label19: TLabel;
    sbt_1111: TSpeedButton;
    Label9: TLabel;
    dbed_Nm: TDBEdit;
    ed_Nm: TEdit;
    BitBtn2: TBitBtn;
    bbt_Exit: TsBitBtn;
    bbt_Save: TsBitBtn;
    bbt_Delete: TsBitBtn;
    bbt_Query: TsBitBtn;
    gbx_Etc: TGroupBox;
    bbt_CareCal: TGradRoundBtn;
    edtCare: TEdit;
    gbx_Main: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label16: TLabel;
    Label14: TLabel;
    Label25: TLabel;
    Label29: TLabel;
    Label18: TLabel;
    Label2: TLabel;
    Label34: TLabel;
    Label20: TLabel;
    Label80: TLabel;
    Label28: TLabel;
    lb_JobNm: TLabel;
    Label58: TLabel;
    Label53: TLabel;
    ed_Ssn: TEdit;
    ed_Inhospid: TEdit;
    edtJobTypeCD: TEdit;
    edtPoskcd: TEdit;
    cbJobTypeNM: TEdit;
    cbPoskNM: TEdit;
    ed_Jobtype1_Cd: TEdit;
    edtDutyCd: TEdit;
    edtDutyNM: TEdit;
    edtcost_unt_cd: TEdit;
    Edit1: TEdit;
    edtJobCD: TEdit;
    edtJobNM: TEdit;
    edtMidRetdte: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Label3: TLabel;
    edtAnSalDte: TEdit;
    edtOldid: TEdit;
    Edit14: TEdit;
    gbx_Work: TGroupBox;
    Label55: TLabel;
    Label70: TLabel;
    Label72: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label79: TLabel;
    Label32: TLabel;
    Label24: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label54: TLabel;
    Label56: TLabel;
    MaskEdit1: TMaskEdit;
    edtAbsDays: TEdit;
    edtWkOth2: TEdit;
    edtWkOth3: TEdit;
    edtCutF: TEdit;
    edtCutT: TEdit;
    edtCutCls: TEdit;
    edtSicF: TEdit;
    edtSicT: TEdit;
    edtSiccls: TEdit;
    edtSusF: TEdit;
    edtSusT: TEdit;
    edtSuscls: TEdit;
    edtSspF: TEdit;
    edtSspT: TEdit;
    edtSspcls: TEdit;
    edtEduF: TEdit;
    edtEduT: TEdit;
    edtEducls: TEdit;
    edtPaF: TEdit;
    edtPaT: TEdit;
    edtPaCls: TEdit;
    edtpaplcls: TEdit;
    edtOth1F: TEdit;
    edtOth1T: TEdit;
    Edit39: TEdit;
    edtUnivFee: TEdit;
    edtOtHolWk: TEdit;
    edtOtOvrTm: TEdit;
    edtOtNgtTm: TEdit;
    Edit44: TEdit;
    edtOtNormal: TEdit;
    edtOtTm1: TEdit;
    edtOtPtmWtm: TEdit;
    edtOtPtmOtm: TEdit;
    edtOtTm2: TEdit;
    edtTeach_No: TEdit;
    edtCareinsNo: TEdit;
    edtPyBook1: TEdit;
    edtLuBnkNm: TEdit;
    edtRetPno: TEdit;
    edtRinSuNo: TEdit;
    edtNpenGrcd: TEdit;
    Edit69: TEdit;
    edtrisucp: TEdit;
    edtBnkcd1: TEdit;
    Label22: TLabel;
    Label5: TLabel;
    Label65: TLabel;
    Label64: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Label26: TLabel;
    Label31: TLabel;
    Label7: TLabel;
    Label15: TLabel;
    Label1: TLabel;
    Label33: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label23: TLabel;
    Label30: TLabel;
    Label40: TLabel;
    Label39: TLabel;
    Label50: TLabel;
    nedtAnSal: TNumEdit;
    edtSpse: TNumEdit;
    nedtDtaxSprt: TNumEdit;
    nedtSprt: TNumEdit;
    nedtDebtCnt: TNumEdit;
    nedtTeachNum: TNumEdit;
    nedtTeachMn: TNumEdit;
    nedtTeachLnd: TNumEdit;
    nedtHamsu: TNumEdit;
    nedtOthPy1: TNumEdit;
    nedtOthDMn1: TNumEdit;
    nedtOthDMn2: TNumEdit;
    nedtDeposit: TNumEdit;
    NumEdit9: TNumEdit;
    NumEdit10: TNumEdit;
    edit: TEdit;
    cbPaplcls: TColumnComboBox;
    cbBank1: TColumnComboBox;
    cbRinsuCp: TColumnComboBox;
    aQry: TADOQuery;
    Timer2: TTimer;
    Timer1: TTimer;
    ed_Id: TEdit;
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
  private
    { Private declarations }
    procedure Initcontrol;
    procedure ClearInputControl;
    procedure ClearGroupBox(gBox: TGroupBox);
    procedure InitGrid(aGrid: TAdvStringGrid);
    procedure InitCombo(LARGRPCD: String; aQry: TAdoQuery; aCombo: TColumnCombobox);
    procedure InitFontColor;

    procedure DispSudang(aQry: TAdoQuery; aGrid: TAdvStringGrid);

    procedure DoGainsamtToGbsalbct(aID: String);
    procedure DispPerInfo(aID: String);
    procedure AdvString2_Insert_Procedure;
    procedure AdvString2_Insert_Pro(lCode, sCode, GValue: string);

    procedure GetDebtorInfo(ID: string);   // 채무내역여부
    procedure GetRetirementAnnuity(Id: String);

    function  JobType1ToNM(aJobTypeCd: String): String;

    function  IsExistGainSamt(aFindStr: String): Boolean;
    function  IsExistGbsalbct(aFindStr: String): Boolean;





  public
    { Public declarations }
  end;

var
  GB2220S: TGB2220S;

implementation

uses GBDMT,
   GB1111T,
   GB1112T,
   mUtils,
   PCLASS1,
   PCLASS2,
   GASPLHT,
   comfunc;

const                                             {상수 선언부분 - 교원공제 관련}
   I_Tmax = 700;                                  {교원공제 최대한계 구좌수. 변경시 값을 바꾸면 됨}
   I_Unit_Mony = 600;                             {교원공제 구좌당 단가. 변경시 값을 바꾸면 됨}   

{$R *.dfm}

{ TGB2220S }

procedure TGB2220S.Initcontrol;
begin
   InitCombo('G', aQry, cbPaplcls);
   InitCombo('C', aQry, cbBank1);
   InitCombo('C', aQry, cbRinsuCp);
   InitGrid(AdvStringGrid1);
   InitGrid(AdvStringGrid2);
   DispSudang(aQry, AdvStringGrid1);
   ClearInputControl;

   ed_ID.Text := '';
   ed_NM.Text := '';

end;

procedure TGB2220S.ClearInputControl;
begin
   InitFontColor;
   lb_JobNm.Caption := '';
   ClearGroupBox(gbx_Condition);
   ClearGroupBox(gbx_Main);
   ClearGroupBox(GroupBox2);
   ClearGroupBox(GroupBox3);
   ClearGroupBox(gbx_Work);
   ClearGroupBox(GroupBox1);
   ClearGroupBox(gbx_Ot);
   ClearGroupBox(gbx_Etc);
end;

procedure TGB2220S.ClearGroupBox(gBox: TGroupBox);
var
  i: Integer;
begin
   for i:=0 to gBox.ControlCount-1 do
   begin
     if (gBox.Controls[i] is TEdit) then
        if (gBox.Controls[i] as TEdit).Tag = 0 then
           (gBox.Controls[i] as TEdit).Text := ''
     else if  (gBox.Controls[i] is TNumEdit) then
        (gBox.Controls[i] as TNumEdit).Text := ''
     else if  (gBox.Controls[i] is TMaskEdit) then
        (gBox.Controls[i] as TMaskEdit).Text := ''
     else if (gBox.Controls[i] is TColumnComboBox) then
        (gBox.Controls[i] as TColumnComboBox).ItemIndex := -1
     else if (gBox.Controls[i] is TAdvStringGrid) then
        (gBox.Controls[i] as TAdvStringGrid).Row := 1;
   end;
end;

procedure TGB2220S.InitGrid(aGrid: TAdvStringGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 0;
end;

procedure TGB2220S.InitCombo(LARGRPCD: String; aQry: TAdoQuery; aCombo: TColumnCombobox);
var
  i: Integer;
begin
   aCombo.Clear;
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT SMAGRP_CD, KOR_NM   ');
      SQL.Add('   FROM GBCCODET            ');
      SQL.Add('  WHERE LARGRP_CD = :LARGRP ');
      SQL.Add(' ORDER BY  KOR_NM           ');

      Parameters.ParamByName('LARGRP').Value := LARGRPCD;
      Open;

      if RecordCount < 1 then exit;
      First;

      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('KOR_NM').AsString);
            Strings.Add(FieldByName('SMAGRP_CD').AsString);
         end;
         Next;

      end;
   end;
   aCombo.ItemIndex := -1;
end;

procedure TGB2220S.InitFontColor;
var
  i: Integer;
begin
   for i := ComponentCount - 1 downto 0 do
   begin
      if (Components[i] is TEdit) then
         if (Components[i] as TEdit).Font.Color = clRed then
            (Components[i] as TEdit).Font.Color := clBlack;

      if (Components[i] is TNumEdit) then
         if (Components[i] as TNumEdit).Font.Color = clRed then
            (Components[i] as TNumEdit).Font.Color := clBlack;


      if (Components[i] is TColumnComboBox) then
         if (Components[i] as TColumnComboBox).Font.Color = clRed then
            (Components[i] as TColumnComboBox).Font.Color := clBlack;
   end;
end;

procedure TGB2220S.DispSudang(aQry: TAdoQuery; aGrid: TAdvStringGrid);
var
  i: Integer;
begin
   with aQry do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add('SELECT                                                                 ');
         Sql.Add(' /* Y */ /*급여항목대분코드*/    A.ITM_LAR_CD              ITM_LAR_CD, ');
         Sql.Add(' /* Y */ /*급여항목세분코드*/    A.ITM_SMA_CD              ITM_SMA_CD, ');
         Sql.Add('         /*급여코드한글명*/      B.KOR_NM                  KOR_NM,     ');
         Sql.Add('         /*급여항목금액*/        ISNULL(A.ITM_MN,0)        ITM_MN,     ');
         Sql.Add('         /*급여항목금액(OLD)*/   ISNULL(A.ITM_OLDMN,0)     ITM_OLDMN,  ');
         Sql.Add('         /*급여항목명*/          A.ITM_NM                  ITM_NM,     ');
         Sql.Add('         /*수정일*/              A.EDIT_DT                 EDIT_DT,    ');
         Sql.Add('         /*수정자*/              A.EDIT_ID                 EDIT_ID     ');
         Sql.Add('  FROM GBPYNMMT A, GBCCODET B                                          ');
         Sql.Add(' WHERE B.LARGRP_CD IN (''T'',''S'')                                    ');
         Sql.Add('   AND RTRIM(B.LARGRP_CD)  = SUBSTRING(RTRIM(A.ITM_LAR_CD),1,1)        ');
         Sql.Add('   AND RTRIM(B.SMAGRP_CD)  = SUBSTRING(RTRIM(A.ITM_LAR_CD),2,1)        ');
         Sql.Add('   AND A.USE_YN = ''Y''                                                ');
         Sql.Add('   AND B.USE_YN = ''Y''                                                ');
         Sql.Add(' ORDER BY A.ITM_LAR_CD,A.ITM_SMA_CD                                    ');
         open;

         if aQry.RecordCount < 1 then
         begin
            aGrid.RowCount := 2;
            exit;
         end;

         aGrid.RowCount := RecordCount + 1;
         aGrid.BeginUpdate;

         First;
         for i:=0 to aQry.RecordCount-1 do
         begin
            aGrid.Cells[0, i+1] := IntToStr(i+1);
            aGrid.Cells[1, i+1] := Copy(Trim(FieldByName('ITM_LAR_CD').AsString), 2, 1) +
                                   Trim(FieldByName('ITM_SMA_CD').AsString);

            aGrid.Cells[2, i + 1] := FieldByName('KOR_NM').AsString;
            aGrid.Cells[3, i + 1] := FieldByName('ITM_NM').AsString;
            aGrid.Cells[4, i + 1] := FormatFloat('#,###.00', FieldByName('ITM_MN').AsFloat);
            aGrid.Cells[5, i + 1] := Copy(FieldByName('ITM_LAR_CD').AsString, 1, 1);
            aGrid.Cells[7, i + 1] := 'N';
            aGrid.Cells[9, i + 1] := Copy(Trim(FieldByName('ITM_LAR_CD').AsString), 2, 1);
            aGrid.AddCheckBox(6, i + 1, True, True);
            aGrid.Cells[8, i + 1] := '';
//            aGrid.Cells[8, i] := '--';
            Next;
         end;

         AdvStringGrid1.EndUpdate;
      finally
         Screen.Cursor := crArrow;
      end;
   end;
end;

function  TGB2220S.IsExistGainSamt(aFindStr: String): Boolean;
begin
   Result := False;
   if Trim(aFindstr) = '' then exit;

   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM GAINSAMT ');
      SQL.Add('  WHERE ID = :ID        ');
      SQL.Add('     OR NM = :NM        ');

      Parameters.ParamByName('ID').Value := aFindStr;
      Parameters.ParamByName('NM').Value := aFindStr;

      Open;

      Result := RecordCount > 0;

   end;
end;

function  TGB2220S.IsExistGbsalbct(aFindStr: String): Boolean;
begin
   Result := False;
   if Trim(aFindstr) = '' then
      exit;

   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM GBSALBCT ');
      SQL.Add('  WHERE ID = :ID        ');
      SQL.Add('     OR NM = :NM        ');

      Parameters.ParamByName('ID').Value := aFindStr;
      Parameters.ParamByName('NM').Value := aFindStr;

      Open;

      Result := RecordCount > 0;

   end;
end;

procedure TGB2220S.DoGainsamtToGbsalbct(aID: String);
begin
   if Trim(aID) = '' then
      exit;

   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' INSERT INTO GBSALBCT (ID,                                                                                         ');
      SQL.Add('                       JOBTYPE_CD,                                                                                 ');
      SQL.Add('                       NM,                                                                                         ');
      SQL.Add('                       SSN,                                                                                        ');
      SQL.Add('                       JOBTYPE1_CD,                                                                                ');
      SQL.Add('                       POSRK_CD,                                                                                   ');
      SQL.Add('                       NEW_PYSTEP,                                                                                 ');
      SQL.Add('                       CU_DUTY_CD,                                                                                 ');
      SQL.Add('                       COST_UNT_CD,                                                                                ');
      SQL.Add('                       PYSTEP_DT,                                                                                  ');
      SQL.Add('                       IN_HOSPI_DT,                                                                                ');
      SQL.Add('                       OLD_ID,                                                                                     ');
      SQL.Add('                       JOB_CD,                                                                                     ');
      SQL.Add('                       ADDR_ZIP,                                                                                   ');
      SQL.Add('                       ADDR)                                                                                       ');
      SQL.Add(' SELECT ID,                                                                                                        ');
      SQL.Add('        JOBTYPE_CD,                                                                                                ');
      SQL.Add('        NM,                                                                                                        ');
      SQL.Add('        SSN,                                                                                                       ');
      SQL.Add('        CASE WHEN JOBTYPE_CD IN (''14'',''15'',''16'',''46'',''92'',''95'',''96'',''97'') THEN ''2''               ');
      SQL.Add('             WHEN JOBTYPE_CD IN (''10'',''11'',''12'',''13'',''20'',''21'',''22'',''23'',''24'',''80'') THEN ''3'' ');
      SQL.Add('             WHEN JOBTYPE_CD IN (''61'',''63'') THEN ''4''                                                         ');
      SQL.Add('             WHEN JOBTYPE_CD IN (''62'',''64'') THEN ''5''                                                         ');
      SQL.Add('                                                ELSE ''1''   END AS JOBTYPE1_CD,                                   ');
      SQL.Add('        POSRK_CD,                                                                                                  ');
      SQL.Add('        PYSTEP      AS NEW_PYSTEP,                                                                                 ');
      SQL.Add('        DUTY_CD1    AS CU_DUTY_CD,                                                                                 ');
      SQL.Add('        DEPT_CD     AS COST_UNT_CD,                                                                                ');
      SQL.Add('        PYSTEP_DTE  AS PYSTEP_DT,                                                                                  ');
      SQL.Add('        IN_DTE      AS IN_HOSPI_DT,                                                                                ');
      SQL.Add('        PREV_ID     AS OLD_ID,                                                                                     ');
      SQL.Add('        JOB_CD,                                                                                                    ');
      SQL.Add('        ADDR_ZIP,                                                                                                  ');
      SQL.Add('        ADDR2 ||'' ''|| ADDR AS ADDR                                                                               ');
      SQL.Add('   FROM GAINSAMT                                                                                                   ');
      SQL.Add('  WHERE ID = :ID                                                                                                   ');

      parameters.ParamByName('ID').Value := aID;
      Open;

   end;
end;

procedure TGB2220S.DispPerInfo(aID: String);
begin

















end;

procedure TGB2220S.AdvString2_Insert_Procedure;
var
   II, k: integer;
   scode: string;
begin
   sRCROW := 1;
   AdvString2_Insert_Pro('C', Trim(CDSet1.FieldByName('DUTY_ALWCD').AsString), 'S'); {C:직책수당}
   AdvString2_Insert_Pro('E', Trim(CDSet1.FieldByName('TECH_ALWCD').AsString), 'S'); {E:기술수당}
   AdvString2_Insert_Pro('U', Trim(CDSet1.FieldByName('MNTR_ALWCD').AsString), 'S'); {U:출납수당}
   AdvString2_Insert_Pro('D', Trim(CDSet1.FieldByName('SPEC_ALWCD').AsString), 'S'); {D:별정수당}
   AdvString2_Insert_Pro('2', Trim(CDSet1.FieldByName('SP_C_ALWCD').AsString), 'S'); {2:별정직책수당}
   AdvString2_Insert_Pro('6', Trim(CDSet1.FieldByName('SP_P_ALWCD').AsString), 'S'); {4:별정업무보조수당}
   AdvString2_Insert_Pro('4', Trim(CDSet1.FieldByName('SP_E_ALWCD').AsString), 'S'); {4:별정전문직수당}
   AdvString2_Insert_Pro('O', Trim(CDSet1.FieldByName('AUDT_ALWCD').AsString), 'S'); {O:감사수당}
   AdvString2_Insert_Pro('P', Trim(CDSet1.FieldByName('SEC_ALWCD').AsString),  'S'); {P:비서수당}
   AdvString2_Insert_Pro('Q', Trim(CDSet1.FieldByName('LDR_ALWCD').AsString),  'S'); {Q:반장수당}
   AdvString2_Insert_Pro('T', Trim(CDSet1.FieldByName('FXMN_ALWCD').AsString), 'S'); {T:정액수당}
   AdvString2_Insert_Pro('F', Trim(CDSet1.FieldByName('DNGR_ALWCD').AsString), 'S'); {F:위험수당}
   AdvString2_Insert_Pro('1', Trim(CDSet1.FieldByName('DWOO_ALWCD').AsString), 'S'); {1:대우수당}
   AdvString2_Insert_Pro('R', Trim(CDSet1.FieldByName('PRMT_ALWCD').AsString), 'S'); {R:업무보조수당}
   AdvString2_Insert_Pro('L', Trim(CDSet1.FieldByName('OTH1_ALWCD').AsString), 'S'); {L:교통보조수당}
   AdvString2_Insert_Pro('V', Trim(CDSet1.FieldByName('OTH2_ALWCD').AsString), 'S'); {L:교통보조수당}

   // 전담수당 코드 추가 2008-01-14 : 의무기록실 안정언 선생 등~
   AdvString2_Insert_Pro('J',  Trim(CDSet1.FieldByName('JD_ALWCD').AsString),   'S'); {J:전담수당}

   AdvString2_Insert_Pro('Y', Trim(CDSet1.FieldByName('DON_DEDCD').AsString),   'T'); {Y:간호기숙사비}
   AdvString2_Insert_Pro('Z', Trim(CDSet1.FieldByName('ASCN_DEDCD').AsString),  'T'); {Z:간호협회비}
   AdvString2_Insert_Pro('3', Trim(CDSet1.FieldByName('HAMSU_DEDCD').AsString), 'T'); {3:함수회비}
   AdvString2_Insert_Pro('2', Trim(CDSet1.FieldByName('PARKI_DEDCD').AsString), 'T'); {2:주차요금}
   AdvString2_Insert_Pro('5', Trim(CDSet1.FieldByName('TENI_DEDCD').AsString),  'T'); {5:테니스회비}
   AdvString2_Insert_Pro('6', Trim(CDSet1.FieldByName('DOCT_DEDCD').AsString),  'T'); {6:의국회비}
   AdvString2_Insert_Pro('7', Trim(CDSet1.FieldByName('IMMI_DEDCD').AsString),  'T'); {7:임상,내과회비}
   AdvString2_Insert_Pro('T', Trim(CDSet1.FieldByName('UNFEE_DEDCD').AsString), 'T'); {Z:노조비}
   AdvStringGrid2.RowCount := sRCROW;
end;


procedure TGB2220S.AdvString2_Insert_Pro(lCode, sCode, GValue: string);
var
   i: integer;
begin
   if (Trim(lcode) = '') or (Trim(sCode) = '') then
      exit;

   with AdvStringGrid2 do
   begin
      BeginUpdate;
      for i := 1 to AdvStringGrid1.RowCount - 1 do
      begin
         if (Trim(AdvStringGrid1.Cells[1, i]) = (Trim(lCode) + Trim(sCode))) and
            (Trim(GValue) = Trim(AdvStringGrid1.Cells[5, i])) then
         begin
            with AdvStringGrid2 do
            begin
               Cells[0, sRCROW] := IntToStr(sRCROW);
               Cells[1, sRCROW] := AdvStringGrid1.Cells[1, i];
               Cells[2, sRCROW] := AdvStringGrid1.Cells[2, i];
               Cells[3, sRCROW] := AdvStringGrid1.Cells[3, i];
               Cells[4, sRCROW] := AdvStringGrid1.Cells[4, i];
               Cells[5, sRCROW] := AdvStringGrid1.Cells[5, i];
               Cells[6, sRCROW] := AdvStringGrid1.Cells[6, i];
               Cells[7, sRCROW] := AdvStringGrid1.Cells[7, i];
               Cells[9, sRCROW] := Trim(sCode);
               AddCheckBox(6, sRCROW, True, True);
               Cells[8, sRCROW] := '';
            end;
            AdvStringGrid2.Cells[8, sRCROW] := '--';
            INC(sRCROW);
            Break;
         end
      end;
      EndUpdate;
   end;
   AdvStringGrid2.Repaint;

end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBDEBTMT1110                                |
//#|      Description     : 채무자 정보테이블을 조회한다. (GB1110T에서 필요함 ) |
//#|                              ★건수와 합계금을 구할 때 진행구분을 판단함★ |
//#|      진행구분이 'B'-본압류로 전이,'H'-해제,'U'-취하,'P'-포기,'M'-결정경정  |
//#|      Relational Table: GBDEBTMT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+

procedure TGB2220S.GetDebtorInfo(ID: string);
begin
   with aQry do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add(' SELECT ISNULL( SUM( CASE DEBT_CLS WHEN ''B'' THEN -1 ');
         Sql.Add('                                   WHEN ''H'' THEN -1 ');
         Sql.Add('                                   WHEN ''U'' THEN -1 ');
         Sql.Add('                                   WHEN ''P'' THEN -1 ');
         Sql.Add('                                   WHEN ''T'' THEN -1 ');
         Sql.Add('                                   WHEN ''M'' THEN  0 ELSE 1 END),0)     CNT ');
         Sql.Add('   FROM  GBDEBTMT                                     ');
         Sql.Add('  WHERE  ID =:ID_IN                                   ');
         Parameters.ParamByName('ID_IN').Value := ID;
         open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBRETNPT1110                                |
//#|      Description     : 퇴직연금 테이블을 조회한다. (GB1110T에서 필요함 )   |
//#|      Relational Table: GBRETNPT                                            |
//#+----------------------------------------------------------------------------+
procedure TGB2220S.GetRetirementAnnuity(Id: String);
begin
   with aQry do
   begin
      try
         Screen.Cursor := crSQLWait;
         Sql.Clear;
         Sql.Add('  SELECT RET_PNO,RET_CP FROM GBRETNPT ');
         Sql.Add('  WHERE  ID =:ID_IN ');
         Parameters.ParamByName('ID_IN').Value := Trim(ed_Id.Text);
         open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;
end;

function  TGB2220S.JobType1ToNM(aJobTypeCd: String): String;
begin
   Result := '';

   if Trim(aJobTypeCd) = '' then exit;

   case StrToInt(aJobTypeCd) of
      1: Result := '일반직';
      2: Result := '전공의';
      3: Result := '교수직';
      4: Result := '단시간Ⅰ';
      5: Result := '단시간Ⅱ';
   end;
end;

procedure TGB2220S.Timer1Timer(Sender: TObject);
begin
   if StatusBar1.SimplePanel then
      StatusBar1.SimplePanel := False
   else
      StatusBar1.SimplePanel := True;
end;

procedure TGB2220S.Timer2Timer(Sender: TObject);
begin
   StatusBar1.Panels.Items[1].Text := DateTimeToStr(Now);
end;

procedure TGB2220S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB2220S.bbt_QueryClick(Sender: TObject);
begin
   if Trim(ed_Id.Text) = '' then
   begin
      MessageDlg('개인번호를 입력하시고 조회하십시오.', mtWarning, [mbOK], 0);
      if ed_ID.CanFocus then ed_ID.SetFocus;
      exit;
   end;

   ClearInputControl;

   if not IsExistGbsalbct(Trim(ed_Id.Text)) then
   begin
      if MessageDlg('급여기본정보에는 해당 직원이 없습니다.' + #13 +
                    '인사기본정보로부터 자료를 이관하시겠습니까?', mtInformation, [mbYes, mbNo], 0) = mrNo then
         exit;
      if not IsExistGainsamt(Trim(ed_Id.Text)) then
      begin
         MessageDlg('개인번호' + ed_Id.Text + '는 인사마스터에도 자료가 없습니다.' + #13 + '확인하십시오!',
                    mtInformation, [mbOk], 0);
         exit;
      end;

      DoGainsamtToGbsalbct(Trim(ed_Id.Text));
   end;
   DispPerInfo(ed_Id.Text);








end;

procedure TGB2220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2220S := nil;
   Action := caFree;
end;

procedure TGB2220S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

end.
