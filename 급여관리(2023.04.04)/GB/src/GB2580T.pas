unit GB2580T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, GradRoundBtn,
  ExtCtrls, ComCtrls, RzPanel, DB, ADODB, ComObj, ShellAPI, AdvObj;

type
  TGB2580S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    GradRoundBtn1: TGradRoundBtn;
    bbt_Query: TGradRoundBtn;
    GradRoundBtn2: TGradRoundBtn;
    Panel4: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    cbIncludeRetroactive: TCheckBox;
    RzPanel1: TRzPanel;
    dtp_Pay_Dt: TDateTimePicker;
    CdSet1: TADOQuery;
    Memo1: TMemo;
    lblTitle: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
      ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure GradRoundBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    fPAYDT: String;

    procedure InitHeader;
    procedure InitControl;

    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure SetQry_GBMOSALT(aQry: TADOQuery);
    procedure DispSalList(aQry: TADOQuery; aGrid: TAdvColumnGrid);

    procedure SetQry_GBSASOCT(aQry: TADOQuery);

    procedure GridToExcel(aGrid: TAdvColumnGrid);

    procedure SetQry_SCure(aQry: TADOQuery; PAYDT: String);
    procedure SetQry_JoinOfMid(aQry: TADOQuery; PAYDT: String);
    procedure SetQry_UnPay(aQry: TADOQuery; PAYDT: String);
    procedure SetQry_D_LAZY(aQry: TADOQuery; PAYDT: String);

    function DispSCure(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
    function DispJoinOfMid(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
    function DispUnPay(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
    function Disp_D_LAZY(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
  public
    { Public declarations }
  end;

var
  GB2580S: TGB2580S;

implementation

uses
   GBDMT, mUtils, comfunc;

{$R *.dfm}

procedure TGB2580S.InitHeader;
var
  i: Integer;
begin
   for i:=0 to 11 do
      AdvColumnGrid1.MergeCells(i,0,1,2);

   AdvColumnGrid1.MergeCells(i  ,0,2,1);
   AdvColumnGrid1.MergeCells(i+2,0,2,1);
   AdvColumnGrid1.MergeCells(i+4,0,2,1);
   AdvColumnGrid1.MergeCells(i+6,0,3,1);
   AdvColumnGrid1.MergeCells(i+9,0,2,1);
   AdvColumnGrid1.MergeCells(i+11,0,1,2);
   AdvColumnGrid1.MergeCells(i+12,0,1,2);
   AdvColumnGrid1.MergeCells(i+13,0,1,2);
   AdvColumnGrid1.MergeCells(i+14,0,1,2);
   AdvColumnGrid1.MergeCells(i+15,0,1,2);


   AdvColumnGrid1.Cells[0,0]   := 'No.';
   AdvColumnGrid1.Cells[1,0]   := '개인번호';
   AdvColumnGrid1.Cells[2,0]   := '이름';
   AdvColumnGrid1.Cells[3,0]   := '연봉총액';
   AdvColumnGrid1.Cells[4,0]   := '기본월액';

//   AdvColumnGrid1.Cells[5,0]   := '급여총계' + #13#10 + '(본봉+수당)';
//   AdvColumnGrid1.Cells[5,0]   := '인상후급여총계' + #13#10 + '(본봉+수당)';
   AdvColumnGrid1.Cells[6,0]   := '인상전급여총계' + #13#10 + '(본봉+수당)';
   AdvColumnGrid1.Cells[7,0]   := '차액';
//   AdvColumnGrid1.Cells[8,0]   := '급여총계'+#13#10+'(본봉+수당)';
   AdvColumnGrid1.Cells[9,0]   := '직제수당';
   AdvColumnGrid1.Cells[10,0]  := '장애인' + #13#10 + '진료수당';
   AdvColumnGrid1.Cells[11,0]  := '장애인의날' + #13#10 + '행사지원수당';

   AdvColumnGrid1.Cells[12,0]  := '휴일,시간외 근무수당';
   AdvColumnGrid1.Cells[14,0]  := '가족수당(+)';
   AdvColumnGrid1.Cells[16,0]  := '국민연금';
   AdvColumnGrid1.Cells[18,0]  := '건강보험';
   AdvColumnGrid1.Cells[21,0]  := '고용보험';

   AdvColumnGrid1.Cells[12,1]  := '근거';
   AdvColumnGrid1.Cells[13,1]  := '금액';
   AdvColumnGrid1.Cells[14,1]  := '근거';
   AdvColumnGrid1.Cells[15,1]  := '금액';
   AdvColumnGrid1.Cells[16,1]  := '개인';
   AdvColumnGrid1.Cells[17,1]  := '사업장';
   AdvColumnGrid1.Cells[18,1]  := '개인';
   AdvColumnGrid1.Cells[19,1]  := '장기요양';
   AdvColumnGrid1.Cells[20,1]  := '사업장';
   AdvColumnGrid1.Cells[21,1]  := '개인';
   AdvColumnGrid1.Cells[22,1]  := '사업장';

   AdvColumnGrid1.Cells[23,0]  := '4대보험'    + #13#10 + '총액';
   AdvColumnGrid1.Cells[24,0]  := '갑근세';
   AdvColumnGrid1.Cells[25,0]  := '주민세'     + #13#10 + '(개인)';
   AdvColumnGrid1.Cells[26,0]  := '공제액 계'  + #13#10 + '(개인)';
   AdvColumnGrid1.Cells[27,0]  := '차인지급액' + #13#10 + '(개인)';
// AdvColumnGrid1.Cells[28,0]  := '차인지급액' + #13#10 + '(개인)';

   AdvColumnGrid1.ColWidths[8] := 0;

   if not cbIncludeRetroactive.Checked then
   begin
      AdvColumnGrid1.Cells[5,0]   := '급여총계'+#13#10+'(본봉+수당)';
      AdvColumnGrid1.ColWidths[6] := 0;
      AdvColumnGrid1.ColWidths[7] := 0;
   end
   else begin
      AdvColumnGrid1.Cells[5,0]   := '인상후급여총계' + #13#10 + '(본봉+수당)';
      AdvColumnGrid1.ColWidths[6] := 120;
      AdvColumnGrid1.ColWidths[7] := 120;
   end;
end;

procedure TGB2580S.InitControl;
begin
   InitHeader;
   InitGrid(AdvColumngRid1);
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Pay_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Close;
end;

procedure TGB2580S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(2, aGrid.RowCount-2);
   aGrid.Row := 2;
   aGrid.RowCount := 3;
end;

procedure TGB2580S.SetQry_GBMOSALT(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                                            ');
      Sql.Add('        A.NM,                                                                            ');
      Sql.Add('        B.PY_DT,                                                                         ');
      Sql.Add('        B.PY_CD,                                                                         ');
      Sql.Add('        CASE WHEN B.JOBTYPE1_CD = ''1'' THEN                                             ');
      Sql.Add(' 	       (  CASE WHEN ISNULL(F.INTERN_YN, ''N'') = ''Y'' THEN C.NORMAL_SAL * 0.8        ');
      Sql.Add(' 	                                                       ELSE C.NORMAL_SAL END          ');
      Sql.Add('     	    + CASE WHEN ISNULL(F.INTERN_YN, ''N'') = ''Y'' THEN ISNULL(E.ITM_MN,0) * 0.8  ');
      Sql.Add('     	                                                   ELSE ISNULL(E.ITM_MN,0) END    ');
      Sql.Add('     	    + ISNULL(D.ITM_MN,0)) * 12                                                    ');
      Sql.Add('     	    ELSE 0 END  YSAL,                                                             ');
      Sql.Add('                                                                                         ');
      Sql.Add('        B.PYMT_BON               MSAL,                                                   ');
      Sql.Add('        C.BNS,                                                                           ');
      Sql.Add('        B.BNS_GATAX_C,                                                                   ');
      Sql.Add('        B.BNS_RES_TAX,                                                                   ');
      Sql.Add('        B.PYMT_BON  +                                                                    ');
      Sql.Add('        B.DUTY_ALW  +                                                                    ');
      Sql.Add('        B.OTH5_ALW  +                                                                    ');
      Sql.Add('        ISNULL(B.SDAY_ALW,0)  +                                                          ');
      Sql.Add('        B.FAMLY_ALW +                                                                    ');
      Sql.Add('        B.OT_ALW    +                                                                    ');
      Sql.Add('        B.HOLI_ALW               TMSAL,                                                  ');
      Sql.Add('        B.DUTY_ALW,                                                                      ');
      Sql.Add('        B.OTH5_ALW,                                                                      ');
      Sql.Add('        B.SDAY_ALW,                                                                      ');
      Sql.Add('        B.HOLI_ALW +                                                                     ');
      Sql.Add('        B.OT_ALW                 OVER_AMT,                                               ');
      Sql.Add('        B.OT_HOL_TM,                                                                     ');
      Sql.Add('        B.OT_OVR_TM,                                                                     ');
      Sql.Add('        B.HOLI_ALW,                                                                      ');
      Sql.Add('        B.OT_ALW,                                                                        ');
      Sql.Add('        B.SPSE,                                                                          ');   // 배우자
      Sql.Add('        B.SPRT,                                                                          ');   // 부양가족
      Sql.Add('        B.FAMLY_ALW,                                                                     ');
      Sql.Add('        B.NPEN_MONY,                                                                     ');
      Sql.Add('        B.SPARE_2,                                                                       ');
      Sql.Add('        B.SPARE_1,                                                                       ');
      Sql.Add('        B.EMP_INS,                                                                       ');
      Sql.Add('        B.NPEN_MONY                                                                      ');
      Sql.Add('        + B.SPARE_2 + B.SPARE_1                                                          ');
      Sql.Add('        + B.EMP_INS              TINSUR,                                                 ');
      Sql.Add('        B.PY_GATAX,                                                                      ');
      Sql.Add('        B.PY_RES_TAX,                                                                    ');
      Sql.Add('        B.D_MONY_SUM,                                                                    ');
      Sql.Add('        B.NETINCOM,                                                                      ');
      Sql.Add('        B.PYMT_HUND,                                                                     ');
      Sql.Add('        B.NORMAL_SAL,                                                                    ');
      Sql.Add('        B.JOBTYPE_CD,                                                                    ');
      Sql.Add('        B.JOBTYPE1_CD                                                                    ');
      Sql.Add('   FROM GBSALBCT A,                                                                      ');
      Sql.Add('        GBMOSALT B,                                                                      ');
      Sql.Add('        GBMOSALTJ_FIX C,                                                                 ');
      Sql.Add('        (                                                                                ');
      Sql.Add('          SELECT *                                                                       ');
      Sql.Add('            FROM GBPYNMMT                                                                ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SW''                                                     ');
      Sql.Add('             AND USE_YN = ''Y''                                                          ');
      Sql.Add('        ) D,                                                                             ');
      Sql.Add('        (                                                                                ');
      Sql.Add('          SELECT *                                                                       ');
      Sql.Add('            FROM GBPYNMMT                                                                ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SC''                                                     ');
      Sql.Add('             AND USE_YN = ''Y''                                                          ');
      Sql.Add('        ) E,                                                                             ');
      Sql.Add('        (                                                                                ');
      Sql.Add('          SELECT *                                                                       ');
      Sql.Add('            FROM GBPYNMMT                                                                ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SS''                                                     ');
      Sql.Add('             AND USE_YN = ''Y''                                                          ');
      Sql.Add('        ) G,                                                                             ');
      Sql.Add('        GAINSAMT F                                                                       ');
      Sql.Add('  WHERE LEN(A.ID) = 7                                                                    ');
      Sql.Add('    AND C.YR = ( SELECT MAX(YR)                                                          ');
      Sql.Add('                   FROM GBMOSALTJ_FIX                                                    ');
      Sql.Add('                  WHERE ID = A.ID)                                                       ');
      Sql.Add('    AND A.ID = C.ID                                                                      ');
      Sql.Add('    AND A.ID = B.ID                                                                      ');
      Sql.Add('    AND A.ID = F.ID                                                                      ');
      Sql.Add('    AND A.OTH5_ALWCD *= D.ITM_SMA_CD                                                     ');
      Sql.Add('    AND A.DUTY_ALWCD *= E.ITM_SMA_CD                                                     ');
      Sql.Add('    AND A.DUTY_ALWCD *= G.ITM_SMA_CD                                                     ');
      Sql.Add('    AND B.JOBTYPE1_CD IN (''1'',''6'')                                                   ');
      Sql.Add('    AND SUBSTRING(B.PY_DT,1,6) = :DEST_PYDT                                              ');
      Sql.Add('    AND B.PY_CD       = ''1''                                                            ');
//      Sql.Add('    AND B.END_CLS = ''Y''                                                                ');
      Sql.Add(' ORDER BY A.JOBTYPE1_CD, A.JOBTYPE_CD, ISNULL(A.POSRK_CD, ''99''),                       ');
      Sql.Add('          ISNULL(A.CU_DUTY_CD, ''9999''),  A.ID                                          ');

      Parameters.ParamByName('DEST_PYDT').Value := fPAYDT;
      Memo1.Lines.Add(aQry.SQL.Text);
      Open;
   end;


end;

procedure TGB2580S.DispSalList(aQry: TADOQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('조회할 내역이 없습니다.',mtInformation, [mbOk], 0);
      exit;
   end;

   lblTitle.Caption := '◈ ' + Copy(fPAYDT,5,2) + '월 급여 세부내역서';

   with aQry do
   begin
      First;

      aGrid.RowCount := aQry.RecordCount+2;

      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[0, i+2]  := IntToStr(i+1);
         aGrid.Cells[1, i+2]  := Trim(FieldByname('ID').AsString);
         aGrid.Cells[2, i+2]  := Trim(FieldByname('NM').AsString);
         aGrid.Cells[3, i+2]  := FormatFloat('#,##0', FieldByName('YSAL').asInteger);
         aGrid.Cells[4, i+2]  := FormatFloat('#,##0', FieldByName('MSAL').asInteger);
         aGrid.Cells[5, i+2]  := FormatFloat('#,##0', FieldByName('TMSAL').asInteger);

         if cbIncludeRetroactive.Checked then
         begin
            aGrid.Cells[6, i+2]  := FormatFloat('#,##0', FieldByName('TMSAL_b').asInteger); // 직제수당
            aGrid.Cells[7, i+2]  := FormatFloat('#,##0', FieldByName('TMSAL_c').asInteger); // 장애인진료수당
         end;

         aGrid.Cells[9, i+2]  := FormatFloat('#,##0', FieldByName('DUTY_ALW').asInteger); // 직제수당
         aGrid.Cells[10, i+2] := FormatFloat('#,##0', FieldByName('OTH5_ALW').asInteger); // 장애인진료수당
         aGrid.Cells[11, i+2] := FormatFloat('#,##0', FieldByName('SDAY_ALW').asInteger); // 장애인의날행사지원수당

         aGrid.Cells[12, i+2] := Format('시간외:%d,휴일:%d', [FieldByName('OT_OVR_TM').asInteger,
                                                               FieldByName('OT_HOL_TM').asInteger]); // 휴일근무수당
         aGrid.Cells[13, i+2] := FormatFloat('#,##0', FieldByName('OVER_AMT').asInteger); // 휴일근무수당

         if (Trim(FieldByName('SPSE').AsString) <> '') and (StrToIntDef(Trim(FieldByName('SPSE').AsString),0) > 0) then
            aGrid.Cells[14, i+2] := '배우자,'
         else
            aGrid.Cells[14, i+2] := '';

         aGrid.Cells[14, i+2] := aGrid.Cells[14, i+2] + Format('부양:%d', [FieldByName('SPRT').asInteger]); // 가족수당
         aGrid.Cells[15, i+2] := FormatFloat('#,##0', FieldByName('FAMLY_ALW').asInteger); // 가족수당

         aGrid.Cells[16, i+2] := FormatFloat('#,##0', FieldByName('NPEN_MONY').asInteger); // 국민연금
         aGrid.Cells[17, i+2] := FormatFloat('#,##0', FieldByName('NPEN_MONY').asInteger); // 국민연금

         aGrid.Cells[18, i+2] := FormatFloat('#,##0', FieldByName('SPARE_2').asInteger); // 건강보험
         aGrid.Cells[19, i+2] := FormatFloat('#,##0', FieldByName('SPARE_1').asInteger); // 건강보험
         aGrid.Cells[20, i+2] := FormatFloat('#,##0', FieldByName('SPARE_2').asInteger +
                                                      FieldByName('SPARE_1').asInteger);

         aGrid.Cells[21, i+2] := FormatFloat('#,##0', FieldByName('EMP_INS').asInteger); // 고용보험
         aGrid.Cells[22, i+2] := FormatFloat('#,##0', fn_get_emp_ja_c(Trim(FieldByname('ID').AsString),
                                                                      Trim(FieldByname('PY_DT').AsString),
                                                                      Trim(FieldByname('PY_CD').AsString))); // 고용보험

         aGrid.Cells[23, i+2] := FormatFloat('#,##0', FieldByName('TINSUR').asInteger * 2); // 4대보험

         aGrid.Cells[24, i+2] := FormatFloat('#,##0', FieldByName('PY_GATAX').asInteger); // 갑근세

         aGrid.Cells[25, i+2] := FormatFloat('#,##0', FieldByName('PY_RES_TAX').asInteger); // 주민세

         aGrid.Cells[26, i+2] := FormatFloat('#,##0', FieldByName('D_MONY_SUM').asInteger); // 공제액계

         aGrid.Cells[27, i+2] := FormatFloat('#,##0', FieldByName('NETINCOM').asInteger); // 차인지급액

         aGrid.Cells[28, i+2] := FieldByName('JOBTYPE_CD').asString;
         aGrid.Cells[29, i+2] := FieldByName('JOBTYPE1_CD').asString;

         Next;
      end;
   end;
end;

procedure TGB2580S.SetQry_GBSASOCT(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT A.ID,                                                                           ');
      Sql.Add('         A.NM,                                                                           ');
      Sql.Add('         B.PY_DT,                                                                        ');
      Sql.Add('         B.PY_CD,                                                                        ');
      Sql.Add('         CASE WHEN B.JOBTYPE1_CD = ''1'' THEN                                            ');
      Sql.Add('  	       (  CASE WHEN ISNULL(F.INTERN_YN, ''N'') = ''Y'' THEN C.NORMAL_SAL * 0.8        ');
      Sql.Add('  	                                                       ELSE C.NORMAL_SAL END          ');
      Sql.Add('      	    + CASE WHEN ISNULL(F.INTERN_YN, ''N'') = ''Y'' THEN ISNULL(E.ITM_MN,0) * 0.8  ');
      Sql.Add('      	                                                   ELSE ISNULL(E.ITM_MN,0) END    ');
      Sql.Add('      	    + ISNULL(D.ITM_MN,0)) * 12                                                    ');
      Sql.Add('      	    ELSE 0 END  YSAL,                                                             ');
      Sql.Add('         B.PYMT_BON               MSAL,                                                  ');
      Sql.Add('         C.BNS,                                                                          ');
      Sql.Add('         B.BNS_GATAX_C,                                                                  ');
      Sql.Add('         B.BNS_RES_TAX,                                                                  ');
      Sql.Add('         B.PYMT_BON  +                                                                   ');
      Sql.Add('         B.DUTY_ALW  +                                                                   ');
      Sql.Add('         B.OTH5_ALW  +                                                                   ');
      Sql.Add('         ISNULL(B.SDAY_ALW,0)  +                                                         ');
      Sql.Add('         B.FAMLY_ALW +                                                                   ');
      Sql.Add('         B.OT_ALW    +                                                                   ');
      Sql.Add('         B.HOLI_ALW               TMSAL,                                                 ');
      Sql.Add('         H.PYMT_BON  +                                                                   ');
      Sql.Add('         H.DUTY_ALW  +                                                                   ');
      Sql.Add('         H.OTH5_ALW  +                                                                   ');
      Sql.Add('         ISNULL(H.SDAY_ALW,0)  +                                                         ');
      Sql.Add('         H.FAMLY_ALW +                                                                   ');
      Sql.Add('         H.OT_ALW    +                                                                   ');
      Sql.Add('         H.HOLI_ALW               TMSAL_b,                                               ');
      Sql.Add('         I.PYMT_BON  +                                                                   ');
      Sql.Add('         I.DUTY_ALW  +                                                                   ');
      Sql.Add('         I.OTH5_ALW  +                                                                   ');
      Sql.Add('         ISNULL(I.SDAY_ALW,0)  +                                                         ');
      Sql.Add('         I.FAMLY_ALW +                                                                   ');
      Sql.Add('         I.OT_ALW    +                                                                   ');
      Sql.Add('         I.HOLI_ALW               TMSAL_c,                                               ');
      Sql.Add('         B.DUTY_ALW,                                                                     ');
      Sql.Add('         B.OTH5_ALW,                                                                     ');
      Sql.Add('         B.SDAY_ALW,                                                                     ');
      Sql.Add('         B.HOLI_ALW +                                                                    ');
      Sql.Add('         B.OT_ALW                 OVER_AMT,                                              ');
      Sql.Add('         B.OT_HOL_TM,                                                                    ');
      Sql.Add('         B.OT_OVR_TM,                                                                    ');
      Sql.Add('         B.HOLI_ALW,                                                                     ');
      Sql.Add('         B.OT_ALW,                                                                       ');
      Sql.Add('         B.SPSE,                                                                         ');
      Sql.Add('         B.SPRT,                                                                         ');
      Sql.Add('         B.FAMLY_ALW,                                                                    ');
      Sql.Add('         B.NPEN_MONY,                                                                    ');
      Sql.Add('         B.SPARE_2,                                                                      ');
      Sql.Add('         B.SPARE_1,                                                                      ');
      Sql.Add('         B.EMP_INS,                                                                      ');
      Sql.Add('         B.NPEN_MONY                                                                     ');
      Sql.Add('         + B.SPARE_2 + B.SPARE_1                                                         ');
      Sql.Add('         + B.EMP_INS              TINSUR,                                                ');
      Sql.Add('         B.PY_GATAX,                                                                     ');
      Sql.Add('         B.PY_RES_TAX,                                                                   ');
      Sql.Add('         B.D_MONY_SUM,                                                                   ');
      Sql.Add('         B.NETINCOM,                                                                     ');
      Sql.Add('         B.PYMT_HUND,                                                                    ');
      Sql.Add('         B.NORMAL_SAL,                                                                   ');
      Sql.Add('         B.JOBTYPE_CD,                                                                   ');
      Sql.Add('         B.JOBTYPE1_CD                                                                   ');
      Sql.Add('    FROM GBSALBCT A,                                                                     ');
      Sql.Add('         GBSASOCT B,                                                                     ');
      Sql.Add('         GBMOSALTJ_FIX C,                                                                ');
      Sql.Add('         (                                                                               ');
      Sql.Add('           SELECT *                                                                      ');
      Sql.Add('             FROM GBPYNMMT                                                               ');
      Sql.Add('            WHERE ITM_LAR_CD = ''SW''                                                    ');
      Sql.Add('              AND USE_YN = ''Y''                                                         ');
      Sql.Add('         ) D,                                                                            ');
      Sql.Add('         (                                                                               ');
      Sql.Add('           SELECT *                                                                      ');
      Sql.Add('             FROM GBPYNMMT                                                               ');
      Sql.Add('            WHERE ITM_LAR_CD = ''SC''                                                    ');
      Sql.Add('              AND USE_YN = ''Y''                                                         ');
      Sql.Add('         ) E,                                                                            ');
      Sql.Add('         (                                                                               ');
      Sql.Add('           SELECT *                                                                      ');
      Sql.Add('             FROM GBPYNMMT                                                               ');
      Sql.Add('            WHERE ITM_LAR_CD = ''SS''                                                    ');
      Sql.Add('              AND USE_YN = ''Y''                                                         ');
      Sql.Add('         ) G,                                                                            ');
      Sql.Add('         GAINSAMT F,                                                                     ');
      Sql.Add('         (                                                                               ');
      Sql.Add('           SELECT *                                                                      ');
      Sql.Add('             FROM GBMOSALT                                                               ');
      Sql.Add('            WHERE SUBSTRING(PY_DT,1,6) = :DEST_PYDT1                                     ');
      Sql.Add('              AND PY_CD = ''1''                                                          ');
      Sql.Add('          ) H,                                                                           ');
      Sql.Add('         (                                                                               ');
      Sql.Add('           SELECT *                                                                      ');
      Sql.Add('             FROM GBMOSALT                                                               ');
      Sql.Add('            WHERE SUBSTRING(PY_DT,1,6) = :DEST_PYDT2                                     ');
      Sql.Add('              AND PY_CD = ''3''                                                          ');
      Sql.Add('          ) I                                                                            ');
      Sql.Add('   WHERE LEN(A.ID) = 7                                                                   ');
      Sql.Add('     AND C.YR = ( SELECT MAX(YR)                                                         ');
      Sql.Add('                    FROM GBMOSALTJ_FIX                                                   ');
      Sql.Add('                   WHERE ID = A.ID)                                                      ');
      Sql.Add('     AND A.ID = C.ID                                                                     ');
      Sql.Add('     AND A.ID = B.ID                                                                     ');
      Sql.Add('     AND A.ID = F.ID                                                                     ');
      Sql.Add('     AND A.OTH5_ALWCD *= D.ITM_SMA_CD                                                    ');
      Sql.Add('     AND A.DUTY_ALWCD *= E.ITM_SMA_CD                                                    ');
      Sql.Add('     AND A.DUTY_ALWCD *= G.ITM_SMA_CD                                                    ');
      Sql.Add('     AND B.ID    = H.ID                                                                  ');
      Sql.Add('     AND B.PY_DT = H.PY_DT                                                               ');
      Sql.Add('     AND B.ID    = I.ID                                                                  ');
      Sql.Add('     AND B.PY_DT = I.PY_DT                                                               ');
      Sql.Add('     AND A.JOBTYPE1_CD IN (''1'',''6'')                                                  ');
      Sql.Add('     AND SUBSTRING(B.PY_DT,1,6) = :DEST_PYDT3                                            ');
      Sql.Add('  ORDER BY A.JOBTYPE1_CD, A.JOBTYPE_CD, ISNULL(A.POSRK_CD, ''99''),                      ');
      Sql.Add('           ISNULL(A.CU_DUTY_CD, ''9999''),  A.ID                                         ');


      Parameters.ParamByName('DEST_PYDT1').Value := fPAYDT;
      Parameters.ParamByName('DEST_PYDT2').Value := fPAYDT;
      Parameters.ParamByName('DEST_PYDT3').Value := fPAYDT;
      Memo1.Lines.Add(aQry.SQL.Text);
      Open;
   end;

end;

procedure TGB2580S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2580S := nil;
   Action := caFree;
end;

procedure TGB2580S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGB2580S.bbt_QueryClick(Sender: TObject);
begin
   fPAYDT := FormatDateTime('YYYYMM', dtp_Pay_Dt.Date);
   InitHeader;
   InitGrid(AdvColumnGrid1);

   if cbIncludeRetroactive.Checked then
      SetQry_GBSASOCT(CdSet1)
   else
      SetQry_GBMOSALT(CdSet1);

   DispSalList(CdSet1, AdvColumnGrid1);
end;

procedure TGB2580S.AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if Trim(AdvColumnGrid1.Cells[27, ARow]) = ''   then exit;

   if Trim(AdvColumnGrid1.Cells[27, ARow]) = '16' then
      ABrush.Color := $00E1F1FF
   else if (Trim(AdvColumnGrid1.Cells[27, ARow]) = '31') or
           (Trim(AdvColumnGrid1.Cells[27, ARow]) = '39') then
      ABrush.Color := clWhite
   else
      ABrush.Color := $00FFE1E1;
end;

procedure TGB2580S.SetQry_SCure(aQry: TADOQuery; PAYDT: String);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      Sql.Add(' SELECT A.ID,                                                                     ');
      Sql.Add('        A.NM,                                                                     ');
      Sql.Add('        CONVERT(CHAR(6),DATEADD(mm,-1,A.PY_DT),112)+''01'' SDAY,                  ');
      Sql.Add('        CONVERT(CHAR(8),DATEADD(dd,-1,CONVERT(CHAR(6),A.PY_DT)+''01''),112) EDAY, ');
      Sql.Add('        RCV_AMT,                                                                  ');
      Sql.Add('        B.NORMAL_SAL,                                                             ');
//      Sql.Add('        CASE WHEN B.NORMAL_SAL < (A.RCV_AMT * 0.7) THEN (A.RCV_AMT * 0.7)         ');
//      Sql.Add('                                                   ELSE B.NORMAL_SAL END SAL      ');
      Sql.Add('        (A.RCV_AMT * 0.7)            SAL                                          ');
      Sql.Add('   FROM GBMOSALT A,                                                               ');
      Sql.Add('        (SELECT *                                                                 ');
      Sql.Add('           FROM GBMOSALTJ_FIX                                                     ');
      Sql.Add('          WHERE YR = ( SELECT MAX(YR)                                             ');
      Sql.Add('                        FROM GBMOSALTJ_FIX )) B                                   ');
      Sql.Add('  WHERE A.JOBTYPE1_CD = ''6''                                                     ');
      Sql.Add('    AND A.ID = B.ID                                                               ');
      Sql.Add('    AND SUBSTRING(A.PY_DT,1,6) = :PAYDT                                           ');

      Parameters.ParamByName('PAYDT').Value := PAYDT;

      Open;
   end;
end;

procedure TGB2580S.SetQry_JoinOfMid(aQry: TADOQuery; PAYDT: String);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      Sql.Add(' SELECT A.ID,                                                 ');
      Sql.Add('        B.NM,                                                 ');
      Sql.Add('        B.IN_HOSPI_DT,                                        ');
      Sql.Add('        A.RETRO_DAYS,                                         ');
      Sql.Add('        A.RETRO_ALW,                                          ');
      Sql.Add('        FLOOR((C.ITM_MN / 30) / 10) * 10 * A.RETRO_DAYS OTH5, ');
      Sql.Add('        FLOOR((D.ITM_MN / 30) / 10) * 10 * A.RETRO_DAYS DUTY, ');
      Sql.Add('        DATEADD(dd, A.RETRO_DAYS-1 ,B.IN_HOSPI_DT)      EDAY  ');
      Sql.Add('   FROM GBMOSALT A,                                           ');
      Sql.Add('        GBSALBCT B,                                           ');
      Sql.Add('        (                                                     ');
      Sql.Add('          SELECT *                                            ');
      Sql.Add('            FROM GBPYNMMT                                     ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SW''                          ');
      Sql.Add('             AND USE_YN = ''Y''                               ');
      Sql.Add('        ) C,                                                  ');
      Sql.Add('        (                                                     ');
      Sql.Add('                   SELECT *                                   ');
      Sql.Add('                     FROM GBPYNMMT                            ');
      Sql.Add('                    WHERE ITM_LAR_CD = ''SC''                 ');
      Sql.Add('                      AND USE_YN = ''Y''                      ');
      Sql.Add('                 ) D                                          ');
      Sql.Add('           WHERE A.ID = B.ID                                  ');
      Sql.Add('             AND SUBSTRING(A.PY_DT,1,6) = :PAYDT              ');
      Sql.Add('             AND A.RETRO_DAYS > 0                             ');
      Sql.Add('             AND A.OTH5_ALWCD *= C.ITM_SMA_CD                 ');
      Sql.Add('             AND A.DUTY_ALWCD *= D.ITM_SMA_CD                 ');

      Parameters.ParamByName('PAYDT').Value := PAYDT;

      Open;
   end;
end;

procedure TGB2580S.SetQry_UnPay(aQry: TADOQuery; PAYDT: String);
begin                                                                                                         
   with aQry do
   begin
      Close;
      SQL.Clear;      
      Sql.Add(' SELECT a.ID,                                 ');
      Sql.Add('        c.NM,                                 ');
      Sql.Add('        a.CLS_CD,                             ');
      Sql.Add('        MAX(d.OTH5_ALW)  OTH5_ALW,            ');
      Sql.Add('        MAX(e.ITM_MN - d.OTH5_ALW)  OTH5_ALW, ');
      Sql.Add('        MAX(f.ITM_MN - d.DUTY_ALW)  DUTY_ALW, ');
      Sql.Add('        MAX(d.UNPAY_ALW) UNPAY_ALW,           ');
      Sql.Add('        COUNT(b.DTE)     DAYS,                ');
      Sql.Add('        MIN(b.DTE)       SDAY,                ');
      Sql.Add('        MAX(b.DTE)       EDAY                 ');
      Sql.Add('   FROM GAWRKSAT a,                           ');
      Sql.Add('        GAWRKSDT b,                           ');
      Sql.Add('        GBSALBCT c,                           ');
      Sql.Add('        GBMOSALT d,                           ');
      Sql.Add('        (                                     ');
      Sql.Add('          SELECT *                            ');
      Sql.Add('            FROM GBPYNMMT                     ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SW''          ');
      Sql.Add('             AND USE_YN = ''Y''               ');
      Sql.Add('        ) e,                                  ');
      Sql.Add('        (                                     ');
      Sql.Add('          SELECT *                            ');
      Sql.Add('            FROM GBPYNMMT                     ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SC''          ');
      Sql.Add('             AND USE_YN = ''Y''               ');
      Sql.Add('        ) f                                   ');
      Sql.Add('  WHERE a.ID     = b.ID                       ');
      Sql.Add('    AND a.ID     = c.ID                       ');
      Sql.Add('    AND a.ID     = d.ID                       ');
      Sql.Add('    AND SUBSTRING(d.PY_DT,1,6)  = :PAY_DT     ');
      Sql.Add('    AND a.CLS_CD = b.CLS_CD                   ');
      Sql.Add('    AND a.SDTE   = b.SDTE                     ');
      Sql.Add('    AND a.CLS_CD IN (''19'', ''05'')          ');
      Sql.Add('    AND a.YN     = ''Y''                      ');
      Sql.Add('    AND d.OTH5_ALWCD *= e.ITM_SMA_CD          ');
      Sql.Add('    AND d.DUTY_ALWCD *= f.ITM_SMA_CD          ');
      Sql.Add('    AND b.DTE BETWEEN :SDAY AND :EDAY         ');
      Sql.Add('  GROUP BY a.ID, c.NM, a.CLS_CD               ');

      Parameters.ParamByName('PAY_DT').Value := PAYDT;


      Parameters.ParamByName('SDAY').Value   := FormatDateTime('YYYYMMDD', IncMonth(StrToDate2(PAYDT+'21'), -1));
      Parameters.ParamByName('EDAY').Value   := PAYDT + '20';

      Open;
   end;
end;

procedure TGB2580S.SetQry_D_LAZY(aQry: TADOQuery; PAYDT: String);
begin                                                                                                         
   with aQry do
   begin
      Close;
      SQL.Clear;      
      Sql.Add(' SELECT a.ID,                                 ');
      Sql.Add('        c.NM,                                 ');
      Sql.Add('        a.CLS_CD,                             ');
      Sql.Add('        MAX(d.OTH5_ALW)  OTH5_ALW,            ');
      Sql.Add('        MAX(e.ITM_MN - d.OTH5_ALW)  OTH5_ALW, ');
      Sql.Add('        MAX(f.ITM_MN - d.DUTY_ALW)  DUTY_ALW, ');
      Sql.Add('        MAX(d.D_LAZY_ALW) D_LAZY_ALW,         ');
      Sql.Add('        COUNT(b.DTE)      DAYS,               ');
      Sql.Add('        MIN(b.DTE)        SDAY,               ');
      Sql.Add('        MAX(b.DTE)        EDAY                ');
      Sql.Add('   FROM GAWRKSAT a,                           ');
      Sql.Add('        GAWRKSDT b,                           ');
      Sql.Add('        GBSALBCT c,                           ');
      Sql.Add('        GBMOSALT d,                           ');
      Sql.Add('        (                                     ');
      Sql.Add('          SELECT *                            ');
      Sql.Add('            FROM GBPYNMMT                     ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SW''          ');
      Sql.Add('             AND USE_YN = ''Y''               ');
      Sql.Add('        ) e,                                  ');
      Sql.Add('        (                                     ');
      Sql.Add('          SELECT *                            ');
      Sql.Add('            FROM GBPYNMMT                     ');
      Sql.Add('           WHERE ITM_LAR_CD = ''SC''          ');
      Sql.Add('             AND USE_YN = ''Y''               ');
      Sql.Add('        ) f                                   ');
      Sql.Add('  WHERE a.ID     = b.ID                       ');
      Sql.Add('    AND a.ID     = c.ID                       ');
      Sql.Add('    AND a.ID     = d.ID                       ');
      Sql.Add('    AND SUBSTRING(d.PY_DT,1,6)  = :PAY_DT     ');
      Sql.Add('    AND a.CLS_CD = b.CLS_CD                   ');
      Sql.Add('    AND a.SDTE   = b.SDTE                     ');
      Sql.Add('    AND a.CLS_CD IN (''19'', ''05'')          ');
      Sql.Add('    AND a.YN     = ''Y''                      ');
      Sql.Add('    AND d.OTH5_ALWCD *= e.ITM_SMA_CD          ');
      Sql.Add('    AND d.DUTY_ALWCD *= f.ITM_SMA_CD          ');
      Sql.Add('    AND b.DTE BETWEEN :SDAY AND :EDAY         ');
      Sql.Add('  GROUP BY a.ID, c.NM, a.CLS_CD               ');

      Parameters.ParamByName('PAY_DT').Value := PAYDT;


      Parameters.ParamByName('SDAY').Value   := FormatDateTime('YYYYMMDD', IncMonth(StrToDate2(PAYDT+'21'), -1));
      Parameters.ParamByName('EDAY').Value   := PAYDT + '20';

      Open;
   end;
end;

function TGB2580S.DispSCure(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
var                                                                                                            
  i: Integer;                                                                                                  
begin
   Result := rowcnt;

   if aQry.RecordCount < 1 then
      exit;

   XL.Range['B' + IntToStr(rowcnt), 'B' + IntToStr(rowcnt)].Value := '※ 근거: 특수치료사';

   XL.Range['C' + IntToStr(rowcnt+1), 'C' + IntToStr(rowcnt+1)].Value := '수납액';
   XL.Range['D' + IntToStr(rowcnt+1), 'D' + IntToStr(rowcnt+1)].Value := '수납기간';
   XL.Range['E' + IntToStr(rowcnt+1), 'E' + IntToStr(rowcnt+1)].Value := '보수액';
   XL.Range['F' + IntToStr(rowcnt+1), 'F' + IntToStr(rowcnt+1)].Value := '비고';

   rowcnt := rowcnt + 2;
   aQRy.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      XL.Range['B' + IntToStr(rowcnt+i), 'B' + IntToStr(rowcnt+i)].Value := Trim(aQry.FieldByName('NM').AsString);
      XL.Range['C' + IntToStr(rowcnt+i), 'C' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('RCV_AMT').AsInteger;
      XL.Range['D' + IntToStr(rowcnt+i), 'D' + IntToStr(rowcnt+i)].Value := Copy(aQry.FieldByName('SDAY').AsString,1,4)  + '-'
                                                                           + Copy(aQry.FieldByName('SDAY').AsString,5,2) + '-'
                                                                           + Copy(aQry.FieldByName('SDAY').AsString,7,2) + '~'
                                                                           + Copy(aQry.FieldByName('EDAY').AsString,1,4) + '-'
                                                                           + Copy(aQry.FieldByName('EDAY').AsString,5,2) + '-'
                                                                           + Copy(aQry.FieldByName('EDAY').AsString,7,2) ;

      XL.Range['E' + IntToStr(rowcnt+i), 'E' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('SAL').AsCurrency;

      if Trunc(aQry.FieldByName('RCV_AMT').AsCurrency * 0.7) < aQry.FieldByName('NORMAL_SAL').AsCurrency then
         XL.Range['F' + IntToStr(rowcnt+i), 'F' + IntToStr(rowcnt+i)].Value := '최저보수액 ' +
                  IntToStr(Trunc(aQry.FieldByName('NORMAL_SAL').AsCurrency / 10000))+ '만원 적용';

      aQry.Next;
   end;
   XL.Range['B' + IntToStr(rowcnt-1), 'F' + IntToStr(rowcnt+aQry.RecordCount-1)].Borders.lineStyle := 1;
   XL.Range['B' + IntToStr(rowcnt-2), 'F' + IntToStr(rowcnt+aQry.RecordCount-1)].Font.Size := 8;
//   XL.Range['B' + IntToStr(rowcnt-1), 'F' + IntToStr(rowcnt+aQry.RecordCount-1)].NumberFormatLocal := '#,##0';
   XL.Range['B' + IntToStr(rowcnt-1), 'F' + IntToStr(rowcnt+aQry.RecordCount-1)].Select;
   XL.Selection.Columns.AutoFit;


   Result := rowcnt + aQry.RecordCount + 1;

end;

function TGB2580S.DispJoinOfMid(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
var
  i: Integer;
begin
   Result := rowcnt;

   if aQry.RecordCount < 1 then
      exit;

   XL.Range['B' + IntToStr(rowcnt), 'B' + IntToStr(rowcnt)].Value := '※ 근거: 중도입사자';

   XL.Range['C' + IntToStr(rowcnt+1), 'C' + IntToStr(rowcnt+1)].Value := '근무일수';
   XL.Range['D' + IntToStr(rowcnt+1), 'D' + IntToStr(rowcnt+1)].Value := '보수가산액';
   XL.Range['F' + IntToStr(rowcnt+1), 'E' + IntToStr(rowcnt+1)].Value := '적용기간';
   XL.Range['F' + IntToStr(rowcnt+1), 'F' + IntToStr(rowcnt+1)].Value := '장애인진료수당가산금액';
   XL.Range['G' + IntToStr(rowcnt+1), 'G' + IntToStr(rowcnt+1)].Value := '직제수당';

   rowcnt := rowcnt + 2;
   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      XL.Range['B' + IntToStr(rowcnt+i), 'B' + IntToStr(rowcnt+i)].Value := Trim(aQry.FieldByName('NM').AsString);
      XL.Range['C' + IntToStr(rowcnt+i), 'C' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('RETRO_DAYS').AsInteger;
      XL.Range['D' + IntToStr(rowcnt+i), 'D' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('RETRO_ALW').AsInteger;
      XL.Range['E' + IntToStr(rowcnt+i), 'E' + IntToStr(rowcnt+i)].Value := Copy(aQry.FieldByName('IN_HOSPI_DT').AsString,1,4)    + '-'
                                                                             + Copy(aQry.FieldByName('IN_HOSPI_DT').AsString,5,2) + '-'
                                                                             + Copy(aQry.FieldByName('IN_HOSPI_DT').AsString,7,2) + '~'
                                                                             + Trim(aQry.FieldByName('EDAY').AsString);

      XL.Range['F' + IntToStr(rowcnt+i), 'F' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('OTH5').AsInteger;
      XL.Range['G' + IntToStr(rowcnt+i), 'G' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('DUTY').AsInteger;

      Next;
   end;
   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Borders.lineStyle := 1;
   XL.Range['B' + IntToStr(rowcnt-2), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Font.Size := 8;
//   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].NumberFormatLocal := '#,##0';
   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Select;
   XL.Selection.Columns.AutoFit;


   Result := rowcnt + aQry.RecordCount + 1;
end;

function TGB2580S.DispUnPay(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
var
  i: Integer;
begin
   Result := rowcnt;

   if aQry.RecordCount < 1 then
      exit;

   XL.Range['B' + IntToStr(rowcnt), 'B' + IntToStr(rowcnt)].Value := '※ 근거: 무급휴가';

   XL.Range['C' + IntToStr(rowcnt+1), 'C' + IntToStr(rowcnt+1)].Value := '근무제외일수';
   XL.Range['D' + IntToStr(rowcnt+1), 'D' + IntToStr(rowcnt+1)].Value := '보수차감액';
   XL.Range['F' + IntToStr(rowcnt+1), 'E' + IntToStr(rowcnt+1)].Value := '적용기간';
   XL.Range['F' + IntToStr(rowcnt+1), 'F' + IntToStr(rowcnt+1)].Value := '장애인진료수당차감금액';
   XL.Range['G' + IntToStr(rowcnt+1), 'G' + IntToStr(rowcnt+1)].Value := '직제수당차감금액';

   rowcnt := rowcnt + 2;
   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      XL.Range['B' + IntToStr(rowcnt+i), 'B' + IntToStr(rowcnt+i)].Value := Trim(aQry.FieldByName('NM').AsString);
      XL.Range['C' + IntToStr(rowcnt+i), 'C' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('DAYS').AsInteger;
      XL.Range['D' + IntToStr(rowcnt+i), 'D' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('UNPAY_ALW').AsInteger;
      XL.Range['E' + IntToStr(rowcnt+i), 'E' + IntToStr(rowcnt+i)].Value := Copy(aQry.FieldByName('SDAY').AsString,1,4)    + '-'
                                                                             + Copy(aQry.FieldByName('SDAY').AsString,5,7) + '-'
                                                                             + Copy(aQry.FieldByName('SDAY').AsString,5,7) + '~'
                                                                             + Copy(aQry.FieldByName('EDAY').AsString,1,4) + '-'
                                                                             + Copy(aQry.FieldByName('EDAY').AsString,5,2) + '-'
                                                                             + Copy(aQry.FieldByName('EDAY').AsString,7,2);

      XL.Range['F' + IntToStr(rowcnt+i), 'F' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('OTH5_ALW').AsInteger;
      XL.Range['G' + IntToStr(rowcnt+i), 'G' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('DUTY_ALW').AsInteger;

      Next;
   end;
   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Borders.lineStyle := 1;
   XL.Range['B' + IntToStr(rowcnt-2), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Font.Size := 8;
//   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].NumberFormatLocal := '#,##0';
   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Select;
   XL.Selection.Columns.AutoFit;


   Result := rowcnt + aQry.RecordCount + 1;

end;

function TGB2580S.Disp_D_LAZY(XL: Variant; rowcnt: Integer; aQry: TAdoQuery): Integer;
var
  i: Integer;
begin
   Result := rowcnt;

   if aQry.RecordCount < 1 then
      exit;

   XL.Range['B' + IntToStr(rowcnt), 'B' + IntToStr(rowcnt)].Value := '※ 근거: 무급휴가';

   XL.Range['C' + IntToStr(rowcnt+1), 'C' + IntToStr(rowcnt+1)].Value := '근무제외일수';
   XL.Range['D' + IntToStr(rowcnt+1), 'D' + IntToStr(rowcnt+1)].Value := '보수차감액';
   XL.Range['F' + IntToStr(rowcnt+1), 'E' + IntToStr(rowcnt+1)].Value := '적용기간';
   XL.Range['F' + IntToStr(rowcnt+1), 'F' + IntToStr(rowcnt+1)].Value := '장애인진료수당차감금액';
   XL.Range['G' + IntToStr(rowcnt+1), 'G' + IntToStr(rowcnt+1)].Value := '직제수당차감금액';

   rowcnt := rowcnt + 2;
   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      XL.Range['B' + IntToStr(rowcnt+i), 'B' + IntToStr(rowcnt+i)].Value := Trim(aQry.FieldByName('NM').AsString);
      XL.Range['C' + IntToStr(rowcnt+i), 'C' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('DAYS').AsInteger;
      XL.Range['D' + IntToStr(rowcnt+i), 'D' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('D_LAZY_ALW').AsInteger;
      XL.Range['E' + IntToStr(rowcnt+i), 'E' + IntToStr(rowcnt+i)].Value := Copy(aQry.FieldByName('SDAY').AsString,1,4)    + '-'
                                                                             + Copy(aQry.FieldByName('SDAY').AsString,5,7) + '-'
                                                                             + Copy(aQry.FieldByName('SDAY').AsString,5,7) + '~'
                                                                             + Copy(aQry.FieldByName('EDAY').AsString,1,4) + '-'
                                                                             + Copy(aQry.FieldByName('EDAY').AsString,5,2) + '-'
                                                                             + Copy(aQry.FieldByName('EDAY').AsString,7,2);

      XL.Range['F' + IntToStr(rowcnt+i), 'F' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('OTH5_ALW').AsInteger;
      XL.Range['G' + IntToStr(rowcnt+i), 'G' + IntToStr(rowcnt+i)].Value := aQry.FieldByName('DUTY_ALW').AsInteger;

      Next;
   end;
   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Borders.lineStyle := 1;
   XL.Range['B' + IntToStr(rowcnt-2), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Font.Size := 8;
//   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].NumberFormatLocal := '#,##0';
   XL.Range['B' + IntToStr(rowcnt-1), 'G' + IntToStr(rowcnt+aQry.RecordCount-1)].Select;
   XL.Selection.Columns.AutoFit;


   Result := rowcnt + aQry.RecordCount + 1;

end;
{
function RATC(Asc: Integer): String;
const
  ALPACNT = 26;
var
  tmpi: Integer;
begin
   Result := '';
   tmpi   := Trunc(Asc / (ALPACNT+1));

   if tmpi > 0 then
      Result := CHAR(64+ (tmpi));

   Result := Result + CHAR(64 + (Asc-(tmpi*ALPACNT)));
end;
}
procedure TGB2580S.GridToExcel(aGrid: TAdvColumnGrid);
var
  i, j,
  icol, irow,
  span, rowcnt : Integer;
  XL: Variant;
  jobtype1: String;
  oldExist: Boolean;
  stMerge : Integer;
  gbrow:    Integer;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;
   if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         XL := CreateOLEObject('Excel.Applicatichon');
         oldExist := False;
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;
   try
      with aGrid do
      begin
         Application.ProcessMessages;
         XL.Visible := False;
         XL.WorkBooks.Add;          // 무조건 생성 시키는 걸로 변경...

         Application.ProcessMessages;

         XL.Visible := False;
         XL.Range['A1', 'A1'].Value     := lblTitle.Caption;
         XL.Range['A1', 'A1'].Font.Size := 14;
         XL.Range['A1', 'A1'].Font.Bold := True;

         icol := 0;

         // 셀 병합
         for i:=0 to aGrid.ColCount-1 do
         begin
            if aGrid.Columns[i].Width = 0 then
               Continue
            else
               Inc(icol);
                 
                             // CHR(64 + i) + IntToStr(i1)
            if not aGrid.IsMergedCell(i,0) or not aGrid.IsMergedNonBaseCell(i,0) then
               XL.Range[RATC(icol)+'2', RATC(icol)+'2'].Value := Trim(aGrid.Cells[i,0]);
            if not aGrid.IsMergedCell(i,1) or not aGrid.IsMergedNonBaseCell(i,1) then
               XL.Range[RATC(icol)+'3', RATC(icol)+'3'].Value := Trim(aGrid.Cells[i,1]);

            if aGrid.IsMergedCell(i,0) and aGrid.IsYMergedCell(i,0) then
               XL.Range[RATC(icol)+'2', RATC(icol)+'3'].MergeCells := True;
//
            if aGrid.IsMergedCell(i,0) and aGrid.IsXMergedCell(i,0) then
               if not(aGrid.IsMergedNonBaseCell(i,0)) then
               begin
                  j    := i+1;
                  span := 0;
                  while (aGrid.IsXMergedCell(j,0) and aGrid.IsMergedNonBaseCell(j,0)) do
                  begin
                     Inc(j);
                     Inc(span);
                  end;
                  XL.Range[RATC(icol)+'2', RATC(icol+span)+'2'].MergeCells := True;
               end;
         end;

         XL.Range['A2', RATC(icol)+IntToStr(aGrid.RowCount+4)].Font.Size := 8;
         XL.Range['A2', RATC(icol)+'3'].Font.Bold := True;
         XL.Range['A2', RATC(icol)+'3'].HorizontalAlignment := $00000003;

// 틀고정
         XL.Range[RATC(aGrid.FixedCols+1) + IntToStr(aGrid.FixedRows+2),
                  RATC(aGrid.FixedCols+1) + IntToStr(aGrid.FixedRows+2)].Select;
         XL.ActiveWindow.FreezePanes := True;

/// 내용
         jobtype1 := '';
         irow  := 2;
         gbrow := 0;
         for i:=2 to aGrid.RowCount do
         begin
            if Trim(aGrid.Cells[28, i]) = '16'  then  // Jobtype_cd // 색변경
               XL.Range['A'+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Interior.Color := $00E1F1FF
            else if (Trim(aGrid.Cells[28, i]) = '31') or
                    (Trim(aGrid.Cells[28, i]) = '39') then
               XL.Range['A'+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Interior.Color := clWhite
            else if (Trim(aGrid.Cells[28, i]) <> '')  then
               XL.Range['A'+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Interior.Color := $00FFE1E1;

            if Trim(aGrid.Cells[29, i]) <> jobtype1 then  // Jobtype1_cd //행 삽입
            begin
               if Trim(jobtype1) <> '' then
               begin
                  Inc(irow);
                  for j:=0 to icol-4 do
                  begin
                     if gbrow = 0 then
//                     XL.Range['A35', 'A35'].Formula := '=SUM(A4:A34)';
                        XL.Range[RATC(4+j)+IntToStr(irow+1), RATC(4+j)+IntToStr(irow+1)].Formula :=
                                 Format('=SUM(%s:%s)', [RATC(4+j)+'4', RATC(4+j)+IntToStr(irow)])
                     else begin
                        XL.Range[RATC(4+j)+IntToStr(irow+1), RATC(4+j)+IntToStr(irow+1)].Formula :=
                                 Format('=SUM(%s:%s)', [RATC(4+j)+intTostr(gbrow), RATC(4+j)+IntToStr(irow)]);
                        XL.Range[RATC(4+j)+IntToStr(irow+2), RATC(4+j)+IntToStr(irow+2)].Formula :=
                                 Format('=SUM(%s,%s)', [RATC(4+j)+intTostr(gbrow-1), RATC(4+j)+IntToStr(irow)]);

                     end;

                  end;
                  gbrow := irow + 1;
               end;
               jobtype1 := Trim(aGrid.Cells[29, i]);
            end;

            // 데이터 입력
            icol := 0;
            for j:=0 to aGrid.ColCount-1 do
            begin
               if aGrid.Columns[j].Width = 0 then
                  Continue
               else
                  Inc(icol);

               XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Value := Trim(aGrid.Cells[j,i]);
            end;
            Inc(irow);
         end;


// 선그리기
         XL.Range['A2', RATC(icol)+IntToStr(aGrid.RowCount+4)].Borders.lineStyle := 1;

         rowcnt := aGrid.RowCount + 4 + 2;
// 특수치료직
         SetQry_SCure(CdSet1, fPAYDT);
         rowcnt := DispSCure(XL, rowcnt, CdSet1);
// 중도 입사자
         SetQry_JoinOfMid(CdSet1, fPAYDT);
         rowcnt := DispJoinOfMid(XL, rowcnt, CdSet1);
// 무급휴가
         SetQry_UnPay(CdSet1, fPAYDT);
         rowcnt := DispUnPay(XL, rowcnt, CdSet1);

// 근태 차감 일수                                          
         SetQry_D_LAZY(CdSet1, fPAYDT);
         rowcnt := Disp_D_LAZY(XL, rowcnt, CdSet1);

         XL.Range['A2', RATC(icol)+IntToStr(rowcnt)].Select;
         XL.Selection.Columns.AutoFit;

//         XL.Range['A2', 'A'+IntToStr(rowcnt)].Select;
         XL.Range['B2', 'B'+IntToStr(rowcnt)].NumberFormatLocal := '@';

//         XL.Range['B2', 'B2'].Select;
         XL.Range['C2', RATC(icol)+IntToStr(rowcnt)].NumberFormatLocal := '#,##0';


   end
   finally
      XL.Visible := True;
   end;
end;

procedure TGB2580S.GradRoundBtn2Click(Sender: TObject);
begin
   if (AdvColumnGrid1.RowCount <= AdvColumnGrid1.FixedRows) or
      (Trim(AdvColumnGrid1.Cells[0,AdvColumnGrid1.FixedRows+1]) = '') then
   begin
      MessageDlg('내역을 조회하신 후 변환하세요.', mtInformation, [mbOk], 0);
      exit;
   end;
   GridToExcel(AdvColumnGrid1);
end;

procedure TGB2580S.FormShow(Sender: TObject);
begin
   InitControl;
end;

end.
