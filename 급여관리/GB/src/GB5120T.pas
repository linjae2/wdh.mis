unit GB5120T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Spin, StdCtrls, RzPanel, ExtCtrls, GradRoundBtn, DB, ADODB;

type
  TGB5120S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RzGroupBox1: TRzGroupBox;
    RzPanel1: TRzPanel;
    RzGroupBox2: TRzGroupBox;
    RzPanel2: TRzPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    edt_BizNM: TEdit;
    edt_BizNo: TEdit;
    edt_Addr: TEdit;
    edt_Phone: TEdit;
    edt_Pri: TEdit;
    edt_TAXID: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    sedt_S_Y: TSpinEdit;
    sedt_S_M: TSpinEdit;
    Label9: TLabel;
    Label10: TLabel;
    GradRoundBtn1: TGradRoundBtn;
    GradRoundBtn2: TGradRoundBtn;
    ADOQuery1: TADOQuery;
    CdSet1: TADOQuery;
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure GradRoundBtn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;

    procedure DispBizInfo(aQry: TAdoQuery);
    function  GetSysDate: String;
    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String);
    procedure GetSUBMITList(SUBMIT_YM: String; aQry: TAdoQuery);
    function  MakeFileHeader(BizNo, REG_CLS, SUBMIT_YM, PAY_YM, REVERT_YM,
                                 TAXID, BIZNM, ADDR, Phone, Presi, YEAR_END_YN, WriteDate: String): String;
    function  GetSubmitTot(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String): String;
    function  GetSubmitDetail(TAXCODE: String; PY_INCM_NM, PY_INCM_TAMT, CL_INCM_TAX,
                                               CL_FRM_S_TAX, CL_AD_TAX, M_ST_RTN_TAX, PY_INCM_TAX, PY_SFM_TAX: Integer ): String;
    procedure SetQrySubmitList(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String);
    function  MakeFileGTAX(SUBMIT_YM, REG_CLS, RPT_CLS: String): String;



  public
    { Public declarations }
  end;

var
  GB5120S: TGB5120S;

implementation

uses
   GBDMT, mUtils;

{$R *.dfm}

function  TGB5120S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

end;

procedure TGB5120S.InitControl;
begin
   sedt_S_Y.Text  := Copy(GetSysDate,1,4);
   sedt_S_M.Text  := Copy(GetSysDate,5,2);

   edt_BizNM.Text := '';
   edt_BizNo.Text := '';
   edt_Addr.Text  := '';
   edt_Phone.Text := '';
   edt_Pri.Text   := '';
   edt_TAXID.Text := '';
end;

procedure TGB5120S.DispBizInfo(aQry: TAdoQuery);
begin
   with aQry do begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT BIZSNO, BIZSNM, PRESI, ADDR, PHONE1, TAXID');
      Sql.Add('   FROM CCSNUDHT ');

      Open;

      if RecordCount < 1 then exit;

      edt_BizNo.Text := Copy(Trim(FieldByName('BIZSNO').AsString),1,3) + '-' +
                        Copy(Trim(FieldByName('BIZSNO').AsString),4,2) + '-' +
                        Copy(Trim(FieldByName('BIZSNO').AsString),6,5);

      edt_BizNM.Text := Trim(FieldByName('BIZSNM').AsString);
      edt_Pri.Text   := Trim(FieldByName('PRESI').AsString);
      edt_Addr.Text  := Trim(FieldByName('ADDR').AsString);
      edt_Phone.Text := Trim(FieldByName('PHONE1').AsString);
      edt_TAXID.Text := Trim(FieldByName('TAXID').AsString);
   end;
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

procedure TGB5120S.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String);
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

procedure TGB5120S.GetSUBMITList(SUBMIT_YM: String; aQry: TAdoQuery);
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
      //Sql.Add('    AND A.END_CLS   = ''Y''                                       ');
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

function TGB5120S.MakeFileHeader(BizNo, REG_CLS, SUBMIT_YM, PAY_YM, REVERT_YM,
                                 TAXID, BIZNM, ADDR, Phone, Presi, YEAR_END_YN, WriteDate: String): String;
begin
      // 원천징수이행상황신고서-Header  - 350
   Result := Format('%2s',   ['21'])   +                             //  1. 자료구분(2)
             Format('%4s',   ['O201']) +                             //  2. 서식코드(4)
             Format('%-13s', [BizNo])  +                             //  3. 납세자ID (13) 사업자등록번호
             Format('%2s',   ['14'])   +                             //  4. 세목구분코드(2)
             Format('%1s',   [REG_CLS]) +                            //  5. 신고구분(1): 1-정기, 2-수정
             Format('%1s',   ['8']) +                                //  6. 납세자구분(1): 1-개인, 8-법인

             Format('%6s',   [SUBMIT_YM]) +                          //  7. 제출년월(6): YYYYMM
             Format('%6s',   [PAY_YM]) +                             //  8. 지급년월(6): YYYYMM             v
             Format('%6s',   [REVERT_YM]) +                          //  9. 귀속년월(6): YYYYMM             v

             Format('%-20s', [TaxID]) +                              // 10. 사용자ID(20)
             Format('%30s',  ['']) +                                 // 11. 세무대리인성명(30)
             Format('%6s',   ['']) +                                 // 12. 세무대리인관리번호(6)
             Format('%14s',  ['']) +                                 // 13. 세무대리인전화번호(14)

             Format('%-30s', [BizNM]) +                              // 14. 법인명(상호)(30)
             Format('%-70s', [Addr])  +                              // 15. 사업장소재지(70)
             Format('%-14s', [Phone]) +                              // 16. 사업장전화번호(14)
             Format('%-30s', [Presi]) +                              // 17. 성명(대표자명)(30)

             Format('%1s',   ['1']) +                                // 18. 원천신고구분(1): 1-매월, 2-반기
             Format('%10s',  ['']) +                                 // 19. 세무대리인사업자번호(10)
             Format('%4s',   ['']) +                                 // 20. 귀속년도(4) - 부표를 첨부하는 경우만
             Format('%1s',   ['']) +                                 // 21. 신고서(뒤쪽)작성여부(1)
             Format('%1s',   [YEAR_END_YN]) +                        // 22. 연말정산여부(1): Y/N (A04,A26,A46, 인원,총지급액 > 0이면 'Y')  v
             Format('%8s',   [WriteDate]) +                          // 23. 작성일자(8)
             Format('%4s',   ['9000']) +                             // 24. 세무프로그램코드(4) - 기타(9000)
             Format('%50s',  ['']) +                                 // 25. 전자메일주소(50)

             Format('%1s',   ['N']) +                                 // 26. 소득처분여부(1)
             Format('%1s',   ['N']) +                                 // 27. 환급신청여부
             Format('%3s',   ['']) +                                  // 28. 예입처(은행코드)
             Format('%20s',   ['']) +                                 // 29. 계좌번호
             Format('%1s',   ['N']) +                                 // 30. 차월이월환급세액승계명세여부

             Format('%20s',  ['']);                                   // 31. 공란(20)
end;

function TGB5120S.GetSubmitTot(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String): String;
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
      Result := Format('%2s',  ['27']) +                                                    //  1. 자료구분(2)
                Format('%4s',  ['O201']) +                                                  //  2. 서식코드(4)
                FormatFloat('000000000000000', FieldByName('T_B_NRTN_TAX'  ).AsInteger) +   //  3. 전월미환급세액12)(15)           v
                FormatFloat('000000000000000', FieldByName('T_RTN_TAX'     ).AsInteger) +   //  4. 기환급신청세액13)(15)           v
                FormatFloat('000000000000000', FieldByName('T_SUBSTR_AMT'  ).AsInteger) +   //  5. 차감후잔액(원천)14)(15)         v
                FormatFloat('000000000000000', FieldByName('T_GRTN_AMT'    ).AsInteger) +   //  6. 일반환급세액 15) (15)           v
                FormatFloat('000000000000000', FieldByName('T_TRT_PROT'    ).AsInteger) +   //  7. 신탁재산세액 16) (15)           v
                FormatFloat('000000000000000', FieldByName('T_ST_RTN_TAX'  ).AsInteger) +   //  8. 조정대상환급세액 18) (15)       v
                FormatFloat('000000000000000', FieldByName('T_M_ST_RTN_TAX').AsInteger) +   //  9. 당월조정환급세액 19) (15)       v
                FormatFloat('000000000000000', FieldByName('T_S_ST_RTN_TAX').AsInteger) +   // 10. 차월이월환급세액20) (15)
                Format('%1s',  ['N']) +                                                     // 11. 일괄납부여부(1)
                FormatFloat('000000000000000', FieldByName('T_ETC_AMT' ).AsInteger) +       // 12. D(3)기타    (15)
                FormatFloat('000000000000000', FieldByName('T_RTN_APP_AMT' ).AsInteger) +   // 13. 환급신청액  (15)
                // 14. 사업자단위과세여부
                // 15. (17) 그밖의 환급세액 합병 등.
                Format('%7s',  ['']);                                                       // 16  공란.
   end;
end;

function TGB5120S.GetSubmitDetail(TAXCODE: String; PY_INCM_NM, PY_INCM_TAMT, CL_INCM_TAX,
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


procedure TGB5120S.SetQrySubmitList(aQry: TAdoQuery; SUBMIT_YM, PAY_YM, REVERT_YM, REG_CLS, RPT_CLS: String);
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

function TGB5120S.MakeFileGTAX(SUBMIT_YM, REG_CLS, RPT_CLS: String): String;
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

   if Cdset1.RecordCount < 1 then begin
      MessageDlg('해당월에 (' + Copy(SUBMIT_YM,1,4) + '-' + Copy(SUBMIT_YM,5,2) +
                 ')변환할 내역이 없습니다', mtInformation, [mbOk], 0);
      exit;
   end;

   try
//// 파일및 디렉토리가 있는지 확인함
      aFileName := PREFIX + '\' + SUBMIT_YM + Copy(GetSysDate,7,2) + POSTFIX;
      Result := aFileName;

      System.Assign(ATextFile, aFileName);
      Rewrite(ATextFile);                         // 택스트파일 생성

      CdSet1.First;
      for i:=0 to CdSet1.RecordCount-1 do begin
         PAY_YM      := Trim(CdSet1.FieldByName('PAY_YM').AsString);
         REVERT_YM   := Trim(CdSet1.FieldByName('REVERT_YM').AsString);
         YEAR_END_YN := Trim(CdSet1.FieldByName('YEAR_END_YN').AsString);


         // 원천징수이행상황신고서-Header  - 350
         TextLine := MakeFileHeader(sBizNo, REG_CLS, SUBMIT_YM,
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


procedure TGB5120S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGB5120S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5120S := nil;
   Action := caFree;
end;

procedure TGB5120S.FormShow(Sender: TObject);
begin
   InitControl;
   DispBizInfo(CdSet1);
end;

procedure TGB5120S.GradRoundBtn2Click(Sender: TObject);
var
  aFileName: String;
begin
  Screen.Cursor := crHourGlass; //모래시계시작
  Try
     aFileName := MakeFileGTAX(sedt_S_Y.Text + FormatFloat('00', sedt_S_M.Value),'1','1');
  finally
     Screen.Cursor := crDefault;  //모래시계끝
     MessageDlg(aFileName + '저장되었습니다. ', mtInformation, [mbOk], 0);
  end;
end;

end.
