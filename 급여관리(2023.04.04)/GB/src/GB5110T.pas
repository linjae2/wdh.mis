unit GB5110T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Spin, RzPanel, Buttons, Grids, BaseGrid,
  AdvGrid, AdvCGrid, DB, ADODB;

type
  TGB5110S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    RzPanel1: TRzPanel;
    sedt_S_Y: TSpinEdit;
    sedt_S_M: TSpinEdit;
    Label3: TLabel;
    Label4: TLabel;
    sedt_S_Y1: TSpinEdit;
    sedt_S_M1: TSpinEdit;
    Label5: TLabel;
    CdSet1: TADOQuery;
    Button1: TButton;
    ADOQuery1: TADOQuery;
    Panel3: TPanel;
    BitBtn4: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitControl;
    procedure InitHeader(aGrid: TAdvColumnGrid);
    procedure SetQry(aQry: TADOQuery);
    procedure DispGrid(aQry: TADOQuery; aGrid: TAdvColumnGrid);

    procedure MakeFileGTAX(SUBMIT_YM, REG_CLS, RPT_CLS: String);    
    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String);
    procedure GetSUBMITList(SUBMIT_YM: String; aQry: TAdoQuery);

    function  MakeFileHeader(BizNo, REG_CLS, SUBMIT_YM, PAY_YM, REVERT_YM,
                             TAXID, BIZNM, ADDR, Phone, Presi, YEAR_END_YN, WriteDate: String): String;

    function GetSubmitTot(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String): String;

    function GetSubmitDetail(TAXCODE: String; PY_INCM_NM, PY_INCM_TAMT, CL_INCM_TAX,
                             CL_FRM_S_TAX, CL_AD_TAX, M_ST_RTN_TAX, PY_INCM_TAX, PY_SFM_TAX: Integer ): String;
    procedure SetQrySubmitList(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String);                             
    function  GetSysDate: String;

    procedure SetQry_GBDUCTTAX(aQry: TADOQuery;  SUBMIT_YM,PAY_YM,REVERT_YM,REG_CLS,RPT_CLS: String);
    procedure SetQry_GBDUCTTAXD(aQry: TADOQuery; SUBMIT_YM,PAY_YM,REVERT_YM,REG_CLS,RPT_CLS: String);
    procedure Disp_GBDUCTTAX(aQry: TADOQuery;  aRepF: TForm);
    procedure Disp_GBDUCTTAXD(aQry: TADOQuery; aRepF: TForm);
  public
    { Public declarations }
  end;

var
  GB5110S: TGB5110S;

implementation

uses
   GBDMT, mUtils, GB5110B;

{$R *.dfm}

procedure TGB5110S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGB5110S.InitControl;
begin
   InitHeader(AdvColumnGrid1);
   InitGrid(AdvColumnGrid1);

   sedt_S_Y.Text  := Copy(GetSysDate,1,4);
   sedt_S_M.Text  := Copy(GetSysDate,5,2);
   sedt_S_Y1.Text := Copy(GetSysDate,1,4);
   sedt_S_M1.Text := Copy(GetSysDate,5,2);
end;

procedure TGB5110S.InitHeader(aGrid: TAdvColumnGrid);
begin
   aGrid.MergeCells(3,0,2,1); // 신고구분
end;

procedure TGB5110S.SetQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('   SELECT A.SUBMIT_YM,                                     ');
      Sql.Add('          A.PAY_YM,                                        ');
      Sql.Add('          A.REVERT_YM,                                     ');
      Sql.Add('          A.REG_CLS,                                       ');
      Sql.Add('          A.RPT_CLS,                                       ');
      Sql.Add('          A.END_CLS,                                       ');
      Sql.Add('          B.PY_INCM_TAX                                    ');
      Sql.Add('     FROM GBDUCTTAX  A,                                    ');
      Sql.Add('          GBDUCTTAXD B                                     ');
      Sql.Add('    WHERE A.SUBMIT_YM BETWEEN :SUBMIT_YM1 AND :SUBMIT_YM2  ');
      Sql.Add('      AND B.TAX_CD    = ''A99''                            ');
      Sql.Add('      AND A.SUBMIT_YM = B.SUBMIT_YM                        ');
      Sql.Add('      AND A.PAY_YM    = B.PAY_YM                           ');
      Sql.Add('      AND A.REVERT_YM = B.REVERT_YM                        ');
      Sql.Add('      AND A.REG_CLS   = B.REG_CLS                          ');
      Sql.Add('      AND A.RPT_CLS   = B.RPT_CLS                          ');


      Parameters.ParamByName('SUBMIT_YM1').Value := sedt_S_Y.Text + FormatFloat('00',sedt_S_M.Value);
      Parameters.ParamByName('SUBMIT_YM2').Value := sedt_S_Y1.Text + FormatFloat('00',sedt_S_M1.Value);

      Open;

   end;
end;

function  TGB5110S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

end;

procedure TGB5110S.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
   function RtnInsertBar(aStr: String): String;
   begin
      if Trim(aStr) = '' then exit;
      Result := Trim(aStr);
      Result := Copy(Result,1,4) + '-' + Copy(Result,5,2);
   end;

   function RtnREGCLS(aType: String): String;
   begin
      if Trim(aType) = '' then exit;
      if Trim(aType) = '1' then
         Result := '매월'
      else
         Result := '반기';
   end;

   function RtnRPTCLS(aType: String): String;
   begin
      if Trim(aType) = '' then exit;
      if Trim(aType) = '1' then
         Result := '정기'
      else
         Result := '수정';
   end;

var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount+1;

   with aQry do
   begin
      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[0,i+1] := RtnInsertBar(FieldByName('SUBMIT_YM').AsString); // 신고년월
         aGrid.Cells[1,i+1] := RtnInsertBar(FieldByName('PAY_YM').AsString);    // 지급년월
         aGrid.Cells[2,i+1] := RtnInsertBar(FieldByName('REVERT_YM').AsString); // 귀속년월
         aGrid.Cells[3,i+1] := RtnREGCLS(Trim(FieldByName('REG_CLS').AsString)); // 신고구분 (1.매월/2.반기)
         aGrid.Cells[4,i+1] := RtnRPTCLS(Trim(FieldByName('RPT_CLS').AsString)); // 신고구분 (1.정기/2.수정)
         aGrid.Cells[5,i+1] := IntToStr(FieldByName('PY_INCM_TAX').AsInteger);    // 소득세납부세액
         aGrid.AddCheckBox(6,i+1,False,False);
         aGrid.SetCheckBoxState(6,i+1,(Trim(FieldByName('END_CLS').AsString)='Y')); // 마감여부

         aGrid.Cells[7,i+1] := Trim(FieldByName('REG_CLS').AsString);           // 신고구분 (1.매월/2.반기)
         aGrid.Cells[8,i+1] := Trim(FieldByName('RPT_CLS').AsString);           // 신고구분 (1.정기/2.수정)

         Next;
      end;
   end;

end;

procedure TGB5110S.SetQry_GBDUCTTAX(aQry: TADOQuery; SUBMIT_YM,PAY_YM,REVERT_YM,REG_CLS,RPT_CLS: String);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT SUBMIT_YM,                           ');
      SQL.Add('        PAY_YM,                              ');
      SQL.Add('        REVERT_YM,                           ');
      SQL.Add('        REG_CLS,                             ');
      SQL.Add('        RPT_CLS,                             ');
      SQL.Add('        REVERT_YR,                           ');
      SQL.Add('        SUB_YN,                              ');
      SQL.Add('        YRENDTAX_YN,                         ');
      SQL.Add('        WRITE_DTE,                           ');
      SQL.Add('        DL_INCM_YN,                          ');
      SQL.Add('        T_B_NRTN_TAX,                        ');
      SQL.Add('        T_RTN_TAX,                           ');
      SQL.Add('        T_SUBSTR_AMT,                        ');
      SQL.Add('        T_GRTN_AMT,                          ');
      SQL.Add('        T_TRT_PROT,                          ');
      SQL.Add('        T_ETC_AMT,                           ');
      SQL.Add('        T_ST_RTN_TAX,                        ');
      SQL.Add('        T_M_ST_RTN_TAX,                      ');
      SQL.Add('        T_S_ST_RTN_TAX,                      ');
      SQL.Add('        T_RTN_APP_AMT,                       ');
      SQL.Add('        END_CLS                              ');
      SQL.Add('   FROM GBDUCTTAX                            ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM              ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                 ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM              ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                ');

      Parameters.ParamByName('SUBMIT_YM').Value := DeleteBar(SUBMIT_YM);
      Parameters.ParamByName('PAY_YM').Value    := DeleteBar(PAY_YM);
      Parameters.ParamByName('REVERT_YM').Value := DeleteBar(REVERT_YM);

      Parameters.ParamByName('REG_CLS').Value   := REG_CLS;    // 정기/수정
      Parameters.ParamByName('RPT_CLS').Value   := RPT_CLS;    // 매월/반기

      Open;
   end;
end;

procedure TGB5110S.SetQry_GBDUCTTAXD(aQry: TADOQuery; SUBMIT_YM,PAY_YM,REVERT_YM,REG_CLS,RPT_CLS: String);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT TAX_CD,                              ');
      SQL.Add('        PY_INCM_NM,                          ');
      SQL.Add('        PY_INCM_TAMT,                        ');
      SQL.Add('        CL_INCM_TAX,                         ');
      SQL.Add('        CL_FRM_S_TAX,                        ');
      SQL.Add('        CL_AD_TAX,                           ');
      SQL.Add('        M_ST_RTN_TAX,                        ');
      SQL.Add('        PY_INCM_TAX,                         ');
      SQL.Add('        PY_SFM_TAX                           ');
      SQL.Add('   FROM GBDUCTTAXD                           ');
      SQL.Add('  WHERE SUBMIT_YM  = :SUBMIT_YM              ');
      SQL.Add('    AND PAY_YM     = :PAY_YM                 ');
      SQL.Add('    AND REVERT_YM  = :REVERT_YM              ');
      SQL.Add('    AND REG_CLS    = :REG_CLS                ');
      SQL.Add('    AND RPT_CLS    = :RPT_CLS                ');
      SQL.Add(' ORDER BY TAX_CD                             ');

      Parameters.ParamByName('SUBMIT_YM').Value := DeleteBar(SUBMIT_YM);
      Parameters.ParamByName('PAY_YM').Value    := DeleteBar(PAY_YM);
      Parameters.ParamByName('REVERT_YM').Value := DeleteBar(REVERT_YM);

      Parameters.ParamByName('REG_CLS').Value   := REG_CLS;    // 정기/수정
      Parameters.ParamByName('RPT_CLS').Value   := RPT_CLS;    // 매월/반기

      Open;
   end;
end;

procedure TGB5110S.Disp_GBDUCTTAX(aQry: TADOQuery; aRepF: TForm);
   function RntValue(Value: String): string;
   begin
      Result := Value;
      if Trim(Value) = '0' then
         Result := '';
   end;

begin
   if aQry.RecordCount < 1 then exit;

   with (aRepF as TGB5110R) do
   begin
      qrlblT_B_NRTN_TAX.Caption   := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_B_NRTN_TAX').AsInteger));     // 전월미환급 세액
      qrlblT_RTN_TAX.Caption      := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_RTN_TAX').AsInteger));        // 기환급 신청세액
      qrlblT_SUBSTR_AMT.Caption   := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_SUBSTR_AMT').AsInteger));     // 차감잔액
      qrlblT_GRTN_AMT.Caption     := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_GRTN_AMT').AsInteger));       // 일반환급
      qrlblT_TRT_PROT.Caption     := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_TRT_PROT').AsInteger));       // 신탁재산
      qrlblT_ETC_AMT.Caption      := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_ETC_AMT').AsInteger));        // 기타
      qrlblT_ST_RTN_TAX.Caption   := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_ST_RTN_TAX').AsInteger));     // 조정대상
      qrlblT_M_ST_RTN_TAX.Caption := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_M_ST_RTN_TAX').AsInteger));   // 당월조정
      qrlblT_S_ST_RTN_TAX.Caption := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_S_ST_RTN_TAX').AsInteger));   // 차월이월 환급세액
      qrlblT_RTN_APP_AMT.Caption  := RntValue(FormatFloat('#,##0', aQry.FieldByName('T_RTN_APP_AMT').AsInteger));    // 환급신청액

   end;
end;

procedure TGB5110S.Disp_GBDUCTTAXD(aQry: TADOQuery; aRepF: TForm);
var
  i: Integer;
  TAX_CD: String;
begin
   if aQry.RecordCount < 1 then exit;

   with (aRepF as TGB5110R) do
   begin
      aQry.First;
      for i:=0 to aQry.RecordCount-1 do
      begin
         TAX_CD := Trim(aQry.FieldByName('TAX_CD').AsString);

         SetQrData(TAX_CD+'1', FormatFloat('#,##0', aQry.FieldByName('PY_INCM_NM').AsInteger));    // 인원(소득지급)
         SetQrData(TAX_CD+'2', FormatFloat('#,##0', aQry.FieldByName('PY_INCM_TAMT').AsInteger));  // 총지급액(소득지급)
         SetQrData(TAX_CD+'3', FormatFloat('#,##0', aQry.FieldByName('CL_INCM_TAX').AsInteger));   // 소득세등(징수세액)
         SetQrData(TAX_CD+'4', FormatFloat('#,##0', aQry.FieldByName('CL_FRM_S_TAX').AsInteger));  // 농어촌특별세(징수세액)
         SetQrData(TAX_CD+'5', FormatFloat('#,##0', aQry.FieldByName('CL_AD_TAX').AsInteger));     // 가산세(징수세액)
         SetQrData(TAX_CD+'6', FormatFloat('#,##0', aQry.FieldByName('M_ST_RTN_TAX').AsInteger));  // 당월조정 환급세액
         SetQrData(TAX_CD+'7', FormatFloat('#,##0', aQry.FieldByName('PY_INCM_TAX').AsInteger));   // 소득세등(가산세포함)
         SetQrData(TAX_CD+'8', FormatFloat('#,##0', aQry.FieldByName('PY_SFM_TAX').AsInteger));    // 농어촌 특별세

         aQry.Next;
      end;
   end;
end;


procedure TGB5110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5110S := nil;
   Action := caFree;
end;

procedure TGB5110S.BitBtn5Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry(CdSet1);
   DispGrid(CdSet1, AdvColumnGrid1);
end;

procedure TGB5110S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB5110S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

{
// 원천징수이행상황신고서-Header  - 350

Format('%2s',   ['21']) +                         // 1.자료구분(2)
Format('%4s',   ['O201']) +                       // 2.서식코드(4)
Format('%-13s', [Replace(gBIZSNO, '-', '')]) +    // 3.납세자ID (13) 사업자등록번호    v
Format('%2s',   ['14']) +                         // 4.세목구분코드(2)
Format('%1s',   [' ']) +                          // 5.신고구분(1): 1-정기, 2-수정     v
Format('%1s',   ['8']) +                          // 6.납세자구분(1): 1-개인, 8-법인
Format('%6s',   ['']) +                           // 7.제출년월(6): YYYYMM             v
Format('%6s',   ['']) +                           // 8.지급년월(6): YYYYMM             v
Format('%6s',   ['']) +                           // 9.귀속년월(6): YYYYMM             v
Format('%-20s', ['']) +                           // 10.사용자ID(20)                   v
Format('%30s',  ['']) +                           // 11.세무대리인성명(30)
Format('%6s',   ['']) +                           // 12.세무대리인관리번호(6)
Format('%14s',  ['']) +                           // 13.세무대리인전화번호(14)
Format('%-30s', ['']) +                           // 14.법인명(상호)(30)               v
Format('%-70s', ['']) +                           // 15.사업장소재지(70)               v
Format('%-14s', ['']) +                           // 16.사업장전화번호(14)             v
Format('%-30s', ['']) +                           // 17.성명(대표자명)(30)             v
Format('%1s',   ['1']) +                          // 18.원천신고구분(1): 1-매월, 2-반기
Format('%10s',  ['']) +                           // 19.세무대리인사업자번호(10)
Format('%4s',   ['']) +                           // 20.귀속년도(4)                    v
Format('%1s',   ['']) +                           // 21.신고서(뒤쪽)작성여부(1)
Format('%1s',   ['']) +                           // 22. 연말정산여부(1): Y/N (A04,A24,A46, 인원,총지급액 > 0이면 'Y')  v
Format('%8s',   ['']) +                           // 23. 작성일자(8)                   v
Format('%4s',   ['9000']) +                       // 24. 세무프로그램코드(4) - 기타(9000)
Format('%-50s', ['']) +                           // 25. 전자메일주소(50)              v
Format('%1s',   ['N']) +                          // 26. 소득처분여부(1)
Format('%15s',  [''])                             // 27. 공란(15)


// 원천징수 이행상황신고서 150
Format('%2s',    ['27']) +                          // 1.자료구분(2)
Format('%4s',    ['O201']) +                        // 2.서식코드(4)
Format('%15s',   ['']) +                            // 3.전월미환급세액12)(15)           v
Format('%15s',   ['']) +                            // 4.기환급신청세액13)(15)           v
Format('%15s',   ['']) +                            // 5.차감후잔액(원천)14)(15)         v
Format('%15s',   ['']) +                            // 6.일반환급세액 15) (15)           v
Format('%15s',   ['']) +                            // 7.신탁재산세액 16) (15)           v
Format('%15s',   ['']) +                            // 8.조정대상환급세액 18) (15)       v
Format('%15s',   ['']) +                            // 9.당월조정환급세액 19) (15)       v
Format('%15s',   ['']) +                            // 10.차월이월환급세액20) (15)       v
Format('%1s',    ['N']) +                           // 11.일괄납부여부(1)
Format('%15s',   ['']) +                            // 12.D(3)기타    (15)               v
Format('%8s',    [''])                              // 13.공란(8)


// 원천징수이행상황신고서_세부
Format('%2s',    ['28']) +                          // 1.자료구분(2)
Format('%4s',    ['O201']) +                        // 2.서식코드(4)
Format('%3s',    ['']) +                            // 3.원천세목코드(3)                v
Format('%15s',   ['']) +                            // 4.인원(15)                       v
Format('%15s',   ['']) +                           //  5.총지급액(15)                   v
Format('%15s',   ['']) +                           //  6.징수세액 (15)                  v
Format('%15s',   ['']) +                           //  7.징수세액(농특세) (15)          v
Format('%15s',   ['']) +                           //  8.가산세 (15)                    v
Format('%15s',   ['']) +                           //  9.당월조정환급세액      (15)     v
Format('%15s',   ['']) +                           //  10.납부세액(소득세 등)  (15)     v
Format('%15s',   ['']) +                           //  11.납부세액(농특세)     (15)     v
Format('%21s',   ['']) +                           //  12.공란                 (21)

}

procedure TGB5110S.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String);
begin
   sBizNo := '';  sBizNM := '';  sPresi := '';  sAddr := '';  sPhone := '';  sTaxID := '';
   with CdSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT BIZSNO,  ');
      Sql.Add('        BIZSNM,  ');
      Sql.Add('        PRESI,   ');
      Sql.Add('        ADDR,    ');
      Sql.Add('        PHONE1,  ');
      Sql.Add('        TAXID    ');
      Sql.Add('   FROM CCSNUDHT ');

      Open;

      if RecordCount < 1 then exit;

      sBizNo := Trim(FieldByName('BIZSNO').AsString);
      sBizNM := Trim(FieldByName('BIZSNM').AsString);
      sPresi := Trim(FieldByName('PRESI').AsString);
      sAddr  := Trim(FieldByName('ADDR').AsString);
      sPhone := Trim(FieldByName('PHONE1').AsString);
      sTaxID := Trim(FieldByName('TAXID').AsString);
   end;

end;

procedure TGB5110S.GetSUBMITList(SUBMIT_YM: String; aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT A.SUBMIT_YM,                                              ');
      Sql.Add('        A.PAY_YM,                                                 ');
      Sql.Add('        A.REVERT_YM,                                              ');
      Sql.Add('        A.REG_CLS,                                                ');
      Sql.Add('        A.RPT_CLS,                                                ');
      Sql.Add('        CASE WHEN (B.PY_INCM_NM > 0) OR (B.PY_INCM_TAMT > 0)      ');
      Sql.Add('             THEN ''Y'' ELSE ''N'' END YEAR_END_YN                ');
      Sql.Add('   FROM GBDUCTTAX  A,                                             ');
      Sql.Add('        (                                                         ');
      Sql.Add('         SELECT SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS,   ');
      Sql.Add('                SUM(PY_INCM_NM)   PY_INCM_NM,                     ');
      Sql.Add('                SUM(PY_INCM_TAMT) PY_INCM_TAMT                    ');
      Sql.Add('           FROM GBDUCTTAXD                                        ');
      Sql.Add('          WHERE TAX_CD IN (''A04'',''A26'',''A46'')               ');
      Sql.Add('            AND SUBMIT_YM = :SUBMIT_YM                            ');
      Sql.Add('          GROUP BY SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS ');
      Sql.Add('        ) B                                                       ');
      Sql.Add('  WHERE A.SUBMIT_YM = :SUBMIT_YM1                                 ');
      Sql.Add('    AND A.END_CLS   = ''Y''                                       ');
      Sql.Add('    AND A.SUBMIT_YM = B.SUBMIT_YM                                 ');
      Sql.Add('    AND A.PAY_YM    = B.PAY_YM                                    ');
      Sql.Add('    AND A.REVERT_YM = B.REVERT_YM                                 ');
      Sql.Add('    AND A.REG_CLS   = B.REG_CLS                                   ');
      Sql.Add('    AND A.RPT_CLS   = B.RPT_CLS                                   ');
      Sql.Add(' ORDER BY A.SUBMIT_YM, A.PAY_YM, A.REVERT_YM                      ');

      Parameters.ParamByName('SUBMIT_YM').Value  := SUBMIT_YM;
      Parameters.ParamByName('SUBMIT_YM1').Value := SUBMIT_YM;

      Open;

   end;

end;

function TGB5110S.MakeFileHeader(BizNo, REG_CLS, SUBMIT_YM, PAY_YM, REVERT_YM,
                                 TAXID, BIZNM, ADDR, Phone, Presi, YEAR_END_YN, WriteDate: String): String;
begin
      // 원천징수이행상황신고서-Header  - 350
   Result := Format('%2s',   ['21'])   +                             // 1.자료구분(2)
             Format('%4s',   ['O201']) +                             // 2.서식코드(4)
             Format('%-13s', [BizNo])  +                             // 3.납세자ID (13) 사업자등록번호
             Format('%2s',   ['14'])   +                             // 4. 세목구분코드(2)
             Format('%1s',   [REG_CLS]) +                            // 5. 신고구분(1): 1-정기, 2-수정
             Format('%1s',   ['8']) +                                // 6. 납세자구분(1): 1-개인, 8-법인
             Format('%6s',   [SUBMIT_YM]) +                          // 7. 제출년월(6): YYYYMM
             Format('%6s',   [PAY_YM]) +                             // 8. 지급년월(6): YYYYMM             v
             Format('%6s',   [REVERT_YM]) +                          // 9. 귀속년월(6): YYYYMM             v
             Format('%-20s', [TaxID]) +                              // 10.사용자ID(20)
             Format('%30s',  ['']) +                                 // 11.세무대리인성명(30)
             Format('%6s',   ['']) +                                 // 12.세무대리인관리번호(6)
             Format('%14s',  ['']) +                                 // 13.세무대리인전화번호(14)
             Format('%-30s', [BizNM]) +                              // 14.법인명(상호)(30)
             Format('%-70s', [Addr])  +                              // 15.사업장소재지(70)
             Format('%-14s', [Phone]) +                              // 16.사업장전화번호(14)
             Format('%-30s', [Presi]) +                              // 17.성명(대표자명)(30)
             Format('%1s',   ['1']) +                                // 18.원천신고구분(1): 1-매월, 2-반기
             Format('%10s',  ['']) +                                 // 19.세무대리인사업자번호(10)
             Format('%4s',   ['']) +                                 // 20.귀속년도(4) - 부표를 첨부하는 경우만
             Format('%1s',   ['']) +                                 // 21.신고서(뒤쪽)작성여부(1)
             Format('%1s',   [YEAR_END_YN]) +                        // 22. 연말정산여부(1): Y/N (A04,A26,A46, 인원,총지급액 > 0이면 'Y')  v
             Format('%8s',   [WriteDate]) +                          // 23. 작성일자(8)
             Format('%4s',   ['9000']) +                             // 24. 세무프로그램코드(4) - 기타(9000)
             Format('%50s',  ['']) +                                 // 25. 전자메일주소(50)
             Format('%1s',   ['N']) +                                // 26. 소득처분여부(1)
             Format('%-30s', ['N']) +                                // 몬지 모르겠음
             Format('%15s',  [''])                                   // 27. 공란(15)
end;

function TGB5110S.GetSubmitTot(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String): String;
begin
   Result := '';
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT T_B_NRTN_TAX,          ');
      Sql.Add('        T_RTN_TAX,             ');
      Sql.Add('        T_SUBSTR_AMT,          ');
      Sql.Add('        T_GRTN_AMT,            ');
      Sql.Add('        T_TRT_PROT,            ');
      Sql.Add('        T_ST_RTN_TAX,          ');
      Sql.Add('        T_M_ST_RTN_TAX,        ');
      Sql.Add('        T_S_ST_RTN_TAX,        ');
      Sql.Add('        T_RTN_APP_AMT,        ');
      Sql.Add('        T_ETC_AMT              ');
      Sql.Add('   FROM GBDUCTTAX              ');
      Sql.Add('  WHERE SUBMIT_YM = :SUBMIT_YM ');
      Sql.Add('    AND PAY_YM    = :PAY_YM    ');
      Sql.Add('    AND REVERT_YM = :REVERT_YM ');
      Sql.Add('    AND REG_CLS   = :REG_CLS   ');
      Sql.Add('    AND RPT_CLS   = :RPT_CLS   ');

      Parameters.ParamByName('SUBMIT_YM').Value := SUBMIT_YM;
      Parameters.ParamByName('PAY_YM'   ).Value := PAY_YM;
      Parameters.ParamByName('REVERT_YM').Value := REVERT_YM;
      Parameters.ParamByName('REG_CLS'  ).Value := REG_CLS;
      Parameters.ParamByName('RPT_CLS'  ).Value := RPT_CLS;

      Open;

      if RecordCount < 1 then exit;

          // 원천징수 이행상황신고서 150
      Result := Format('%2s',  ['27']) +                                                   // 1.자료구분(2)
                Format('%4s',  ['O201']) +                                                 // 2.서식코드(4)
                FormatFloat('000000000000000', FieldByName('T_B_NRTN_TAX'  ).AsInteger) +  // 3.전월미환급세액12)(15)           v
                FormatFloat('000000000000000', FieldByName('T_RTN_TAX'     ).AsInteger) +  // 4.기환급신청세액13)(15)           v
                FormatFloat('000000000000000', FieldByName('T_SUBSTR_AMT'  ).AsInteger) +  // 5.차감후잔액(원천)14)(15)         v
                FormatFloat('000000000000000', FieldByName('T_GRTN_AMT'    ).AsInteger) +  // 6.일반환급세액 15) (15)           v
                FormatFloat('000000000000000', FieldByName('T_TRT_PROT'    ).AsInteger) +  // 7.신탁재산세액 16) (15)           v
                FormatFloat('000000000000000', FieldByName('T_ST_RTN_TAX'  ).AsInteger) +  // 8.조정대상환급세액 18) (15)       v
                FormatFloat('000000000000000', FieldByName('T_M_ST_RTN_TAX').AsInteger) +  // 9.당월조정환급세액 19) (15)       v
                FormatFloat('000000000000000', FieldByName('T_S_ST_RTN_TAX').AsInteger) +  // 10.차월이월환급세액20) (15)       v
                Format('%1s',  ['N']) +                                                    // 11.일괄납부여부(1)
                FormatFloat('000000000000000', FieldByName('T_ETC_AMT' ).AsInteger) +      // 12.D(3)기타    (15)
                FormatFloat('000000000000000', FieldByName('T_RTN_APP_AMT' ).AsInteger) +  //    환급신청액    (15)                              v
                Format('%5s',  [''])  +                                                    // 공란(8) ????
                Format('%8s',  [''])  ;                                                    // 13.공란(8)

   end;
end;

function TGB5110S.GetSubmitDetail(TAXCODE: String; PY_INCM_NM, PY_INCM_TAMT, CL_INCM_TAX,
                                  CL_FRM_S_TAX, CL_AD_TAX, M_ST_RTN_TAX, PY_INCM_TAX, PY_SFM_TAX: Integer ): String;
begin
   Result :=     // 원천징수이행상황신고서_세부
             Format('%2s',                   ['28']) +            // 1.자료구분(2)
             Format('%4s',                   ['O201']) +          // 2.서식코드(4)
             Format('%3s',                   [TAXCODE]) +          // 3.원천세목코드(3)                v
             FormatFloat('000000000000000',  PY_INCM_NM) +      // 4.인원(15)                       v
             FormatFloat('000000000000000',  PY_INCM_TAMT) +    //  5.총지급액(15)                   v
             FormatFloat('000000000000000',  CL_INCM_TAX) +     //  6.징수세액 (15)                  v
             FormatFloat('000000000000000',  CL_FRM_S_TAX) +    //  7.징수세액(농특세) (15)          v
             FormatFloat('000000000000000',  CL_AD_TAX) +       //  8.가산세 (15)                    v
             FormatFloat('000000000000000',  M_ST_RTN_TAX) +    //  9.당월조정환급세액      (15)     v
             FormatFloat('000000000000000',  PY_INCM_TAX) +     //  10.납부세액(소득세 등)  (15)     v
             FormatFloat('000000000000000',  PY_SFM_TAX) +      //  11.납부세액(농특세)     (15)     v
             Format('%21s',                  ['']) ;              //  12.공란                 (21)
end;


procedure TGB5110S.SetQrySubmitList(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT TAX_CD,                ');
      Sql.Add('        PY_INCM_NM,            ');
      Sql.Add('        PY_INCM_TAMT,          ');
      Sql.Add('        CL_INCM_TAX,           ');
      Sql.Add('        CL_FRM_S_TAX,          ');
      Sql.Add('        CL_AD_TAX,             ');
      Sql.Add('        M_ST_RTN_TAX,          ');
      Sql.Add('        PY_INCM_TAX,           ');
      Sql.Add('        PY_SFM_TAX             ');
      Sql.Add('   FROM GBDUCTTAXD             ');
      Sql.Add('  WHERE SUBMIT_YM = :SUBMIT_YM ');
      Sql.Add('    AND PAY_YM    = :PAY_YM    ');
      Sql.Add('    AND REVERT_YM = :REVERT_YM ');
      Sql.Add('    AND REG_CLS   = :REG_CLS   ');
      Sql.Add('    AND RPT_CLS   = :RPT_CLS   ');
      Sql.Add(' ORDER BY TAX_CD               ');

      Parameters.ParamByName('SUBMIT_YM').Value := SUBMIT_YM;
      Parameters.ParamByName('PAY_YM'   ).Value := PAY_YM;
      Parameters.ParamByName('REVERT_YM').Value := REVERT_YM;
      Parameters.ParamByName('REG_CLS'  ).Value := REG_CLS;
      Parameters.ParamByName('RPT_CLS'  ).Value := RPT_CLS;

      Open;

   end;
end;

procedure TGB5110S.MakeFileGTAX(SUBMIT_YM, REG_CLS, RPT_CLS: String);
const
  PREFIX  = 'C:\ERSDATA';
  POSTFIX = '.201';
var
  aFileName: String;
  ATextFile: TextFile;
  TextLine: string;

  i,j: Integer;
  PAY_YM, REVERT_YM, YEAR_END_YN: String;
  sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String;
begin
   if not DirectoryExists(PREFIX) then
      ForceDirectories(PREFIX);

   GetBizInfo(sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID);
   GetSUBMITList(SUBMIT_YM, CdSet1);

   if Cdset1.RecordCount < 1 then
   begin
      MessageDlg('해당월에 (' + Copy(SUBMIT_YM,1,4) + '-' + Copy(SUBMIT_YM,5,2) +
                 ')변환할 내역이 없습니다', mtInformation, [mbOk], 0);
      exit;
   end;

   try
//// 파일및 디렉토리가 있는지 확인함
      aFileName := PREFIX + '\' + SUBMIT_YM + Copy(GetSysDate,7,2) + POSTFIX;
      System.Assign(ATextFile, aFileName);
      Rewrite(ATextFile);                         // 택스트파일 생성

      CdSet1.First;
      for i:=0 to CdSet1.RecordCount-1 do
      begin
         PAY_YM      := Trim(CdSet1.FieldByName('PAY_YM').AsString);
         REVERT_YM   := Trim(CdSet1.FieldByName('REVERT_YM').AsString);
         YEAR_END_YN := Trim(CdSet1.FieldByName('YEAR_END_YN').AsString);


         // 원천징수이행상황신고서-Header  - 350
         TextLine := MakeFileHeader(sBizNo,
                                    REG_CLS,
                                    SUBMIT_YM,
                                    PAY_YM,
                                    REVERT_YM,
                                    sTAXID,
                                    sBIZNM,
                                    sADDR,
                                    sPhone,
                                    sPresi,
                                    YEAR_END_YN,
                                    SUBMIT_YM + Copy(GetSysDate,7,2));

         WriteLn(ATextFile, TextLine);

         TextLine := GetSubmitTot(ADOQuery1, SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS);

         WriteLn(ATextFile, TextLine);

         SetQrySubmitList(ADOQuery1, SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS);

         if ADOQuery1.RecordCount < 1 then exit;


         ADOQuery1.First;
         for j:=0 to ADOQuery1.RecordCount-1 do
         begin
            TextLine := GetSubmitDetail( Trim(ADOQuery1.FieldByName('TAX_CD').AsString),
                                              ADOQuery1.FieldByName('PY_INCM_NM').AsInteger,
                                              ADOQuery1.FieldByName('PY_INCM_TAMT').AsInteger,
                                              ADOQuery1.FieldByName('CL_INCM_TAX').AsInteger,
                                              ADOQuery1.FieldByName('CL_FRM_S_TAX').AsInteger,
                                              ADOQuery1.FieldByName('CL_AD_TAX').AsInteger,
                                              ADOQuery1.FieldByName('M_ST_RTN_TAX').AsInteger,
                                              ADOQuery1.FieldByName('PY_INCM_TAX').AsInteger,
                                              ADOQuery1.FieldByName('PY_SFM_TAX').AsInteger);

            WriteLn(ATextFile, TextLine);

            ADOQuery1.Next;
         end;

         CdSet1.Next;
      end;

   except
      on E: Exception do
      begin
         System.Close(ATextFile);
         exit;
      end;
   end;
   System.Close(ATextFile);
end;

procedure TGB5110S.Button1Click(Sender: TObject);
begin
   MakeFileGTAX('200912','1','1');
end;

procedure TGB5110S.BitBtn4Click(Sender: TObject);
var
  END_CLS: Boolean;
  sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String;
begin
   with AdvColumnGrid1 do
   begin
      if (Trim(Cells[0,Row]) = '') or
         (Trim(Cells[1,Row]) = '') or
         (Trim(Cells[2,Row]) = '') then
      begin
         MessageDlg('출력대상이 존재하지 않습니다.', mtInformation, [mbOk], 0);
         exit;
      end;

      GetCheckBoxState(6, Row, END_CLS);

      if not END_CLS then
      begin
         MessageDlg('마감되지 않은 작업입니다. 마감 작업후 출력하시기 바랍니다. ', mtInformation, [mbOk], 0);
         exit;
      end;

// Cells[0,i+1] 'SUBMIT_YM' // 신고년월
// Cells[1,i+1] 'PAY_YM'    // 지급년월
// Cells[2,i+1] 'REVERT_YM' // 귀속년월
// Cells[7,i+1] 'REG_CLS'   // 신고구분 (1.매월/2.반기)
// Cells[8,i+1] 'RPT_CLS'   // 신고구분 (1.정기/2.수정)

      try
         Screen.Cursor := crHourGlass;

         GetBizInfo(sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID);

         if not Assigned(GB5110R) then
            GB5110R :=  TGB5110R.Create(Application);

         GB5110R.ClearQrControl;
         GB5110R.DispBizInfo(sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID);
         SetQry_GBDUCTTAX(CdSet1, Trim(Cells[0,Row]),
                                  Trim(Cells[1,Row]),
                                  Trim(Cells[2,Row]),
                                  Trim(Cells[7,Row]),
                                  Trim(Cells[8,Row]));
         Disp_GBDUCTTAX(CdSet1, GB5110R);

         SetQry_GBDUCTTAXD(CdSet1, Trim(Cells[0,Row]),
                                   Trim(Cells[1,Row]),
                                   Trim(Cells[2,Row]),
                                   Trim(Cells[7,Row]),
                                   Trim(Cells[8,Row]));
         Disp_GBDUCTTAXD(CdSet1, GB5110R);

         GB5110R.qrlblDate.Caption :=  Copy(Trim(Cells[0,Row]),1,4) + ' 년     ' + Copy(Trim(Cells[0,Row]),6,2) + '월     10 일';
         GB5110R.qrlblREVERT_YM.Caption :=  Copy(Trim(Cells[2,Row]),1,4) + ' 년 ' + Copy(Trim(Cells[2,Row]),6,2) + '월';
         GB5110R.qrlblPAY_YM.Caption :=  Copy(Trim(Cells[1,Row]),1,4) + ' 년 ' + Copy(Trim(Cells[1,Row]),6,2) + '월';

         GB5110R.QuickRep1.Preview;


      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

end.
