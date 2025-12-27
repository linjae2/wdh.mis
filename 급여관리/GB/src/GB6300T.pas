unit GB6300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, Mask, ComCtrls, ExtCtrls, Buttons, DBSumLst, Db, ADODB,
  RzPanel;

type
  TGB6300S = class(TForm)
    Panel5: TPanel;
    sped_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    CDSet_Rep: TADOQuery;
    Memo1: TMemo;
    RzPanel4: TRzPanel;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_Exit1Click(Sender: TObject);
    procedure bbt_Print1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure CDDataSet_CDSet_Rep_Open_procedure(DATE : String);
  public
    arr_Data : array[1..2,0..1,0..43,0..13] of real; {[1:재직/2:퇴직],[0:금액/1:인원],[값],[직종]}
    arr_Name : array[1..43] of String; {[항목]}
    { Public declarations }
  end;

var
  GB6300S: TGB6300S;

implementation

uses GBDMT, GB6300B, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB6300S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;

  arr_Name[1]  := '임  원  급  여';
  arr_Name[2]  := '보 건 직 급 여';
  arr_Name[3]  := '사 무 직 급 여';
  arr_Name[4]  := '약 무 직 급 여';
  arr_Name[5]  := '운영기능직급여';
  arr_Name[6]  := '교 수 직 급 여';
  arr_Name[7]  := '간 호 직 급 여';
  arr_Name[8]  := '간운기능직급여';
  arr_Name[9]  := '전 공 의 급 여';
  arr_Name[10] := '시 간 제 급 여';
  arr_Name[11] := '촉 탁 직 급 여';
  arr_Name[12] := '일  반  상  여';
  arr_Name[13] := '특  별  상  여';
  arr_Name[14] := '연 월 차 수 당';
  arr_Name[15] := '시 간 외 수 당';
  arr_Name[16] := '휴일 근무 수당';
  arr_Name[17] := '야간 근무 수당';
  arr_Name[18] := '통상 야근 수당';
  arr_Name[19] := '직  책  수  당';
  arr_Name[20] := '직  무  수  당';
  arr_Name[21] := '진  료  수  당';
  arr_Name[22] := '지정 진료 수당';
  arr_Name[23] := '기  술  수  당';
  arr_Name[24] := '별  정  수  당';
  arr_Name[25] := '장기 근속 수당';
  arr_Name[26] := '가계 보조 수당';
  arr_Name[27] := '가  족  수  당';
  arr_Name[28] := '위  험  수  당';
  arr_Name[29] := '체 력 단 련 비';
  arr_Name[30] := '급 식 보 조 비';
  arr_Name[31] := '교 통 보 조 비';
  arr_Name[32] := '중 고 학 자 금';
  arr_Name[33] := '대학 학비 보조';
  arr_Name[34] := '비 과 세 금 액';
  arr_Name[35] := '기  타  수  당';
  arr_Name[36] := '업 무 보 조 비';
  arr_Name[37] := '정  근  수  당';
  arr_Name[38] := '명 절 휴 가 비';
  arr_Name[39] := '연 구 보 조 비';
  arr_Name[40] := '국고 교원 보조';
  arr_Name[41] := '정액교육지원비';
  arr_Name[42] := '교 재 연 구 비';
  arr_Name[43] := '명절 근무 수당';
end;

procedure TGB6300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6300S := nil;
  Action := caFree;
end;

procedure TGB6300S.bbt_Exit1Click(Sender: TObject);
begin
  // 폼을 닫는다.
  GB6300S.Close;
end;

procedure TGB6300S.bbt_Print1Click(Sender: TObject);
var
  i,j,n_Cnt1,n_Cnt2 : Byte;
begin
     CDDataSet_CDSet_Rep_Open_procedure(sped_Year.Text + '1231');

     if CDSet_Rep.RecordCount < 1 then
     begin
          ShowMessage('자료가 없습니다.');
          Exit;
     end;

     While Not CDSet_Rep.Eof do
     begin
          if CDSet_Rep.FieldByName('GB2').Value > 0 then
          begin
               n_Cnt1 := CDSet_Rep.FieldByName('GB1').AsInteger; // 재직/퇴직
               n_Cnt2 := CDSet_Rep.FieldByName('GB2').AsInteger; // 직종

               for j := 0 to 1 do
               begin
                    for i := 0 to 42 do
                    begin
                         arr_Data[n_Cnt1,j,i,n_Cnt2-1] := CDSet_Rep.Fields[(j*43)+(i+2)].AsFloat;
                    end;
               end;
          end;
          CDSet_Rep.Next;
     end;

     GB6300R := TGB6300R.Create(Application);
     GB6300R.QuickRep1.PreviewInitialState := wsMaximized;
     {system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB6300R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     GB6300R.qrlb_Y.Caption := sped_Year.Text + '년';
     GBDMS.CDSet_Sysdate.Active := False;

     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB6300R.QuickRep1.Preview
     else
          GB6300R.QuickRep1.Print;

     GB6300R.Close;
end;

(*#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT6300                                |
#|      Description     : 월별급여테이블을 조회한다.-GB6300B에서 필요함.      |
#|                        직종별 급여항목별 총급여통계                        |
#|      AUTHOR          : 김대현                                              |
#|      Relational Table: GBMOSALT, GBSALBCT, GBYRADJT                        |
#+----------------------------------------------------------------------------+*)
procedure TGB6300S.CDDataSet_CDSet_Rep_Open_procedure(DATE : String);
begin
     with CDSet_Rep do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('   SELECT    CASE B.RET_DT WHEN NULL THEN 1 ELSE  ');
               Sql.Add('   	            (CASE  SIGN(CONVERT(INTEGER,' + '''' + Trim(DATE) + ''') -      ');
               Sql.Add('   	                        CONVERT(INTEGER,B.RET_DT )) WHEN 1 THEN 2 ELSE 1 END) END	GB1, ');
               Sql.Add('   		CASE SIGN(DATEDIFF(DY,CONVERT(DATE, CASE SIGN(CONVERT(INTEGER,' + '''' +  Trim(DATE) + ''') -  ');
               Sql.Add('   	                                                CONVERT(INTEGER,B.RET_DT)) WHEN 1 THEN B.RET_DT     ');
               Sql.Add('   	                                      ELSE ' + '''' + Trim(DATE) + ''' END),  ');
               Sql.Add('   		                      CONVERT(DATE,A.IN_HOSPI_DT)) - 12) WHEN -1 THEN 1  ');
               Sql.Add('   		                                                         WHEN  0 THEN 2  ');
               Sql.Add('   		                                                         WHEN  1 THEN 2 END	GB2, ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''01'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''02'' THEN A.PYMT_BON                                ');
               Sql.Add('   	                     	  WHEN ''03'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''04'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_01,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''34'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''74'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_02,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''31'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''35'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''36'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''37'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''38'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''47'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''71'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''75'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''76'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''77'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_03,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''33'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''73'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_04,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''40'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''48'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''81'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_05,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE1_CD WHEN ''3'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_06,    ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''32'' THEN A.PYMT_BON                                ');
               Sql.Add('   		                      WHEN ''72'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_07,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''43'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_08,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE1_CD WHEN ''2'' THEN A.PYMT_BON ELSE 0 END)	A_PYMT_BON_09,     ');
               Sql.Add('   		SUM(CASE A.JOBTYPE1_CD WHEN ''4'' THEN (A.PTM_PTMPY + PTM_OTPY) ELSE 0 END)	A_PYMT_BON_10, ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD WHEN ''71'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''72'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''73'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''74'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''75'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''76'' THEN A.PYMT_BON                                 ');
               Sql.Add('   			                    WHEN ''77'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''78'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''79'' THEN A.PYMT_BON                                 ');
               Sql.Add('   		                      WHEN ''81'' THEN A.PYMT_BON ELSE 0 END)		A_PYMT_BON_11,    ');
               Sql.Add('   		SUM(A.BNS)							    	B_BNS,                                             ');
               Sql.Add('   		SUM(A.SPC_BNS)								B_SPC_BNS,                                         ');
               Sql.Add('   		SUM(A.NOREST_ALW)							B_NOREST_ALW,                                      ');
               Sql.Add('   		SUM(A.OT_ALW + A.FXMN_ALW + A.PROF_DENBN + A.TVAC_WKALW)		B_OT_ALW,            ');
               Sql.Add('   		SUM(A.HOLI_ALW)							  B_HOLI_ALW,                                        ');
               Sql.Add('   		SUM(A.NGT_ALW)								B_NGT_ALW,                                         ');
               Sql.Add('   		SUM(A.NNGT_ALW)							  B_NNGT_ALW,                                        ');
               Sql.Add('   		SUM(A.DUTY_ALW)							  B_DUTY_ALW,                                        ');
               Sql.Add('   		SUM(A.JOB_ALW)								B_JOB_ALW,                                         ');
               Sql.Add('   		SUM(A.TRT_ALW)								B_TRT_ALW,                                         ');
               Sql.Add('   		SUM(A.PRTRT_ALW)							B_PRTRT_ALW,                                       ');
               Sql.Add('   		SUM(A.TECH_ALW + A.PROF_RSRCH)				B_TECH_ALW,                                ');
               Sql.Add('   		SUM(A.SPEC_ALW + A.SP_C_ALW + A.SP_P_ALW +                                       ');
               Sql.Add('   		    A.SP_E_ALW + A.MNTR_ALW + A.AUDT_ALW +                                       ');
               Sql.Add('   		    A.SEC_ALW  + A.LDR_ALW  + A.DWOO_ALW)		B_SPEC_ALW,                          ');
               Sql.Add('   		SUM(A.LTERM_ALW)							B_LTERM_ALW,                                       ');
               Sql.Add('   		SUM(A.LVSPRT_ALW)							B_LVSPRT_ALW,                                      ');
               Sql.Add('   		SUM(A.FAMLY_ALW)							B_FAMLY_ALW,                                       ');
               Sql.Add('   		SUM(A.DNGR_ALW)							  B_DNGR_ALW,                                        ');
               Sql.Add('   		SUM(A.PTRAIN_MN)							C_PTRAIN_MN,                                       ');
               Sql.Add('   		SUM(A.MEAL_SPRT_M)						C_MEAL_SPRT_M,                                     ');
               Sql.Add('   		SUM(A.TRAF_SPRT_M)						C_TRAF_SPRT_M,                                     ');
               Sql.Add('   		SUM(A.TEEN_FEE)							  C_TEEN_FEE,                                        ');
               Sql.Add('   		SUM(A.UNIV_SPRT)							C_UNIV_SPRT,                                       ');
               Sql.Add('   		SUM(C.NTAX)								    D_NTAX,                                            ');
               Sql.Add('   		SUM(A.OTH1_ALW  + A.OTH2_ALW + A.OTH3_ALW +                                      ');
               Sql.Add('   		    A.OTHER_PY1 + A.OTHER_PY2 )				D_OTH_ALW,                                 ');
               Sql.Add('   		SUM(A.PRMT_ALW)							  D_PRMT_ALW,                                        ');
               Sql.Add('   		SUM(A.ATT_ALW)								D_ATT_ALW,                                         ');
               Sql.Add('   		SUM(A.TVAC_BON)							  D_TVAC_BON,                                        ');
               Sql.Add('   		SUM(A.RSRCH_ALW)							D_RSRCH_ALW,                                       ');
               Sql.Add('   		SUM(A.NT_TEACH_S)							D_NT_TEACH_S,                                      ');
               Sql.Add('   		SUM(A.FX_EDU_S)							  D_FX_EDU_S,                                        ');
               Sql.Add('   		SUM(A.TEXT_RSRCH)							D_TEXT_RSRCH,                                      ');
               Sql.Add('   		SUM(A.TVAC_WKALW)							D_TVAC_WKALW,                                      ');
               Sql.Add('   		SUM(CASE A.PYMT_BON WHEN 0 THEN 0 ELSE                                           ');
               Sql.Add('              (CASE A.JOBTYPE_CD WHEN ''01'' THEN 1                                    ');
               Sql.Add('                                 WHEN ''02'' THEN 1                                    ');
               Sql.Add('                                 WHEN ''03'' THEN 1                                    ');
               Sql.Add('                                 WHEN ''04'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_01_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''34'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''74'' THEN 1 ELSE 0 END) END) A_PYMT_BON_02_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''31'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''35'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''36'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''37'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''38'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''47'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''71'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''75'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''76'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''77'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_03_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''33'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''73'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_04_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''40'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''48'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''81'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_05_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE1_CD WHEN ''3'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_06_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''32'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''72'' THEN 1 ELSE 0 END) END) A_PYMT_BON_07_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''43'' THEN 1 ELSE 0 END) END) A_PYMT_BON_08_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE1_CD WHEN ''2'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_09_CNT,     ');
               Sql.Add('   		SUM(CASE (A.PTM_PTMPY + A.PTM_OTPY) WHEN 0 THEN 0 ELSE                           ');
               Sql.Add('   		   (CASE A.JOBTYPE1_CD WHEN ''4'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_10_CNT,     ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''71'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''72'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''73'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''74'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''75'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''76'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''77'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''78'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''79'' THEN 1                                         ');
               Sql.Add('   		                      WHEN ''81'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_11_CNT,     ');
               Sql.Add('   		SUM(CASE A.BNS        WHEN 0 THEN 0 ELSE 1 END)		B_BNS_CNT,                 ');
               Sql.Add('   		SUM(CASE A.SPC_BNS    WHEN 0 THEN 0 ELSE 1 END)		B_SPC_BNS_CNT,                 ');
               Sql.Add('   		SUM(CASE A.NOREST_ALW WHEN 0 THEN 0 ELSE 1 END)	  B_NOREST_ALW_CNT,              ');
               Sql.Add('   		SUM(CASE (A.OT_ALW     + A.FXMN_ALW +                                            ');
               Sql.Add('   		          A.PROF_DENBN + A.TVAC_WKALW) WHEN 0 THEN 0 ELSE 1 END)		B_OT_ALW_CNT,');
               Sql.Add('   		SUM(CASE A.HOLI_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_HOLI_ALW_CNT,                ');
               Sql.Add('   		SUM(CASE A.NGT_ALW    WHEN 0 THEN 0 ELSE 1 END)	  B_NGT_ALW_CNT,                 ');
               Sql.Add('   		SUM(CASE A.NNGT_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_NNGT_ALW_CNT,                ');
               Sql.Add('   		SUM(CASE A.DUTY_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_DUTY_ALW_CNT,                ');
               Sql.Add('   		SUM(CASE A.JOB_ALW    WHEN 0 THEN 0 ELSE 1 END)		B_JOB_ALW_CNT,                 ');
               Sql.Add('   		SUM(CASE A.TRT_ALW    WHEN 0 THEN 0 ELSE 1 END)		B_TRT_ALW_CNT,                 ');
               Sql.Add('   		SUM(CASE A.PRTRT_ALW  WHEN 0 THEN 0 ELSE 1 END)	  B_PRTRT_ALW_CNT,               ');
               Sql.Add('   		SUM(CASE A.TECH_ALW + A.PROF_RSRCH WHEN 0 THEN 0 ELSE 1 END)		B_TECH_ALW_CNT,  ');
               Sql.Add('   		SUM(CASE (A.SPEC_ALW + A.SP_C_ALW + A.SP_P_ALW +                                 ');
               Sql.Add('   		          A.SP_E_ALW + A.MNTR_ALW + A.AUDT_ALW +                                 ');
               Sql.Add('   		          A.SEC_ALW  + A.LDR_ALW  + A.DWOO_ALW) WHEN 0 THEN 0 ELSE 1 END)		B_SPEC_ALW_CNT,      ');
               Sql.Add('   		SUM(CASE A.LTERM_ALW  WHEN 0 THEN 0 ELSE 1 END)	  B_LTERM_ALW_CNT,               ');
               Sql.Add('   		SUM(CASE A.LVSPRT_ALW WHEN 0 THEN 0 ELSE 1 END)	  B_LVSPRT_ALW_CNT,              ');
               Sql.Add('   		SUM(CASE A.FAMLY_ALW  WHEN 0 THEN 0 ELSE 1 END)	  B_FAMLY_ALW_CNT,               ');
               Sql.Add('   		SUM(CASE A.DNGR_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_DNGR_ALW_CNT,                ');
               Sql.Add('   		SUM(CASE A.PTRAIN_MN  WHEN 0 THEN 0 ELSE 1 END)	  C_PTRAIN_MN_CNT,               ');
               Sql.Add('   		SUM(CASE A.MEAL_SPRT_M WHEN 0 THEN 0 ELSE 1 END)	C_MEAL_SPRT_M_CNT,             ');
               Sql.Add('   		SUM(CASE A.TRAF_SPRT_M WHEN 0 THEN 0 ELSE 1 END)	C_TRAF_SPRT_M_CNT,             ');
               Sql.Add('   		SUM(CASE A.TEEN_FEE   WHEN 0 THEN 0 ELSE 1 END)	  C_TEEN_FEE_CNT,                ');
               Sql.Add('   		SUM(CASE A.UNIV_SPRT  WHEN 0 THEN 0 ELSE 1 END)	  C_UNIV_SPRT_CNT,               ');
               Sql.Add('   		SUM(CASE C.NTAX       WHEN 0 THEN 0 ELSE 1 END)		D_NTAX_CNT,                    ');
               Sql.Add('   		SUM(CASE (A.OTH1_ALW  + A.OTH2_ALW + A.OTH3_ALW +                                ');
               Sql.Add('   		          A.OTHER_PY1 + A.OTHER_PY2) WHEN 0 THEN 0 ELSE 1 END)		D_OTH_ALW_CNT, ');
               Sql.Add('   		SUM(CASE A.PRMT_ALW   WHEN 0 THEN 0 ELSE 1 END)	  D_PRMT_ALW_CNT,                ');
               Sql.Add('   		SUM(CASE A.ATT_ALW    WHEN 0 THEN 0 ELSE 1 END)		D_ATT_ALW_CNT,                 ');
               Sql.Add('   		SUM(CASE A.TVAC_BON   WHEN 0 THEN 0 ELSE 1 END)	  D_TVAC_BON_CNT,                ');
               Sql.Add('   		SUM(CASE A.RSRCH_ALW  WHEN 0 THEN 0 ELSE 1 END)	  D_RSRCH_ALW_CNT,               ');
               Sql.Add('   		SUM(CASE A.NT_TEACH_S WHEN 0 THEN 0 ELSE 1 END)	  D_NT_TEACH_S_CNT,              ');
               Sql.Add('   		SUM(CASE A.FX_EDU_S   WHEN 0 THEN 0 ELSE 1 END)	  D_FX_EDU_S_CNT,                ');
               Sql.Add('   		SUM(CASE A.TEXT_RSRCH WHEN 0 THEN 0 ELSE 1 END)	  D_TEXT_RSRCH_CNT,              ');
               Sql.Add('   		SUM(CASE A.TVAC_WKALW WHEN 0 THEN 0 ELSE 1 END)	  D_TVAC_WKALW_CNT               ');
               Sql.Add('     FROM GBMOSALT A, GBSALBCT B,                                                      ');
               Sql.Add('   	(/*연말정산 내역*/                                                                 ');
               Sql.Add('   	   SELECT ID, SUM(ISNULL(YMVAC_ALW+OTH_NTAX,0))		NTAX                             ');
               Sql.Add('   	    FROM GBYRADJT                                                                  ');
               Sql.Add('   	   WHERE ADJMT_DT LIKE SUBSTRING(' + '''' + Trim(DATE) + ''',1,4) || ''%''         ');
               Sql.Add('   	   GROUP BY ID) C                                                                  ');
               Sql.Add('    WHERE A.PY_DT LIKE SUBSTRING(' + '''' + Trim(DATE) + ''',1,4) || ''%''             ');
               Sql.Add('      AND A.ID = B.ID                                                                  ');
               Sql.Add('      AND A.ID *= C.ID                                                                 ');
               Sql.Add('    GROUP BY  CASE B.RET_DT WHEN NULL THEN 1 ELSE                                      ');
               Sql.Add('   	            (CASE  SIGN(CONVERT(INTEGER,' + '''' + Trim(DATE) + ''') -             ');
               Sql.Add('   	                        CONVERT(INTEGER,B.RET_DT )) WHEN 1 THEN 2 ELSE 1 END) END	,');
               Sql.Add('   		CASE SIGN(DATEDIFF(DY,CONVERT(DATE,CASE SIGN(CONVERT(INTEGER,' + '''' +  Trim(DATE) + ''') -  ');
               Sql.Add('   	                                               CONVERT(INTEGER,B.RET_DT)) WHEN 1 THEN B.RET_DT  ');
               Sql.Add('   	                                     ELSE ' + '''' + Trim(DATE) + ''' END),  ');
               Sql.Add('   		                      CONVERT(DATE,A.IN_HOSPI_DT)) - 12) WHEN -1 THEN 1      ');
               Sql.Add('   		                                                         WHEN  0 THEN 2      ');
               Sql.Add('   		                                                         WHEN  1 THEN 2 END	');
               Sql.Add('   UNION                                                                      ');
               Sql.Add('   SELECT CASE B.RET_DT WHEN NULL THEN 1 ELSE                                 ');
               Sql.Add('                           (CASE SIGN(CONVERT(INTEGER,' + '''' + Trim(DATE) + ''') -    ');
               Sql.Add('                                      CONVERT(INTEGER,B.RET_DT )) WHEN 1 THEN 2 ELSE 1 END) END	 GB1,   ');
               Sql.Add('          CASE A.JOBTYPE1_CD WHEN ''1'' THEN (CASE A.JOBTYPE_CD WHEN ''01'' THEN 3 WHEN ''02'' THEN  3 WHEN ''03'' THEN  3 WHEN ''04'' THEN  3 WHEN ''31'' THEN 4  ');
               Sql.Add('                                                                WHEN ''35'' THEN 4 WHEN ''36'' THEN  4 WHEN ''37'' THEN  4 WHEN ''38'' THEN  4 WHEN ''47'' THEN 4  ');
               Sql.Add('   	                                                            WHEN ''71'' THEN 4 WHEN ''75'' THEN  4 WHEN ''76'' THEN  4 WHEN ''77'' THEN  4 WHEN ''40'' THEN 5  ');
               Sql.Add('                                                                WHEN ''48'' THEN 5 WHEN ''81'' THEN  5 WHEN ''32'' THEN  6 WHEN ''72'' THEN  6 WHEN ''71'' THEN 8  ');
               Sql.Add('                                                                WHEN ''72'' THEN 8 WHEN ''73'' THEN  8 WHEN ''74'' THEN  8 WHEN ''75'' THEN  8 WHEN ''76'' THEN 8  ');
               Sql.Add('   	                                                            WHEN ''77'' THEN 8 WHEN ''78'' THEN  8 WHEN ''79'' THEN  8 WHEN ''81'' THEN  8 WHEN ''34'' THEN 9  ');
               Sql.Add('                                                                WHEN ''74'' THEN 9 WHEN ''33'' THEN 10 WHEN ''73'' THEN 10 WHEN ''43'' THEN 12 END)                ');
               Sql.Add('   	                         WHEN ''2'' THEN  7                                           ');
               Sql.Add('   	                         WHEN ''3'' THEN 11                                           ');
               Sql.Add('   	                         WHEN ''4'' THEN 13 END      GB2,                             ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''01'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''02'' THEN A.PYMT_BON                                  ');
               Sql.Add('   	                     	   WHEN ''03'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''04'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_01,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''34'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''74'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_02,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''31'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''35'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''36'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''37'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''38'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''47'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''71'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''75'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''76'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''77'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_03,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''33'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''73'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_04,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''40'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''48'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''81'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_05,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE1_CD WHEN  ''3'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_06,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''32'' THEN A.PYMT_BON                                  ');
               Sql.Add('   		                       WHEN ''72'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_07,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''43'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_08,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE1_CD WHEN  ''2'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_09,       ');
               Sql.Add('   		SUM(CASE A.JOBTYPE1_CD WHEN  ''4'' THEN (A.PTM_PTMPY + A.PTM_OTPY) ELSE 0 END)		A_PYMT_BON_10, ');
               Sql.Add('   		SUM(CASE A.JOBTYPE_CD  WHEN ''71'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''72'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''73'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''74'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''75'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''76'' THEN A.PYMT_BON                                   ');
               Sql.Add('   			                     WHEN ''77'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''78'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''79'' THEN A.PYMT_BON                                   ');
               Sql.Add('   		                       WHEN ''81'' THEN A.PYMT_BON ELSE 0 END) A_PYMT_BON_11,        ');
               Sql.Add('   		SUM(A.BNS)								    B_BNS,                             ');
               Sql.Add('   		SUM(A.SPC_BNS)								B_SPC_BNS,                         ');
               Sql.Add('   		SUM(A.NOREST_ALW)							B_NOREST_ALW,                      ');
               Sql.Add('   		SUM(A.OT_ALW + A.FXMN_ALW + A.PROF_DENBN + A.TVAC_WKALW)		B_OT_ALW, ');
               Sql.Add('   		SUM(A.HOLI_ALW)							  B_HOLI_ALW,                        ');
               Sql.Add('   		SUM(A.NGT_ALW)								B_NGT_ALW,                         ');
               Sql.Add('   		SUM(A.NNGT_ALW)							  B_NNGT_ALW,                        ');
               Sql.Add('   		SUM(A.DUTY_ALW)							  B_DUTY_ALW,                        ');
               Sql.Add('   		SUM(A.JOB_ALW)								B_JOB_ALW,                         ');
               Sql.Add('   		SUM(A.TRT_ALW)								B_TRT_ALW,                         ');
               Sql.Add('   		SUM(A.PRTRT_ALW)							B_PRTRT_ALW,                       ');
               Sql.Add('   		SUM(A.TECH_ALW + A.PROF_RSRCH)				B_TECH_ALW,                ');
               Sql.Add('   		SUM(A.SPEC_ALW + A.SP_C_ALW + A.SP_P_ALW +                       ');
               Sql.Add('   		    A.SP_E_ALW + A.MNTR_ALW + A.AUDT_ALW +                       ');
               Sql.Add('   		    A.SEC_ALW  + A.LDR_ALW  + A.DWOO_ALW)		B_SPEC_ALW,          ');
               Sql.Add('   		SUM(A.LTERM_ALW)							B_LTERM_ALW,                       ');
               Sql.Add('   		SUM(A.LVSPRT_ALW)							B_LVSPRT_ALW,                      ');
               Sql.Add('   		SUM(A.FAMLY_ALW)							B_FAMLY_ALW,                       ');
               Sql.Add('   		SUM(A.DNGR_ALW)							  B_DNGR_ALW,                        ');
               Sql.Add('   		SUM(A.PTRAIN_MN)							C_PTRAIN_MN,                       ');
               Sql.Add('   		SUM(A.MEAL_SPRT_M)						C_MEAL_SPRT_M,                     ');
               Sql.Add('   		SUM(A.TRAF_SPRT_M)						C_TRAF_SPRT_M,                     ');
               Sql.Add('   		SUM(A.TEEN_FEE)							  C_TEEN_FEE,                        ');
               Sql.Add('   		SUM(A.UNIV_SPRT)							C_UNIV_SPRT,                       ');
               Sql.Add('   		SUM(C.NTAX)								    D_NTAX,                            ');
               Sql.Add('   		SUM(A.OTH1_ALW  + A.OTH2_ALW + A.OTH3_ALW +                      ');
               Sql.Add('   		    A.OTHER_PY1 + A.OTHER_PY2 )				D_OTH_ALW,                 ');
               Sql.Add('   		SUM(A.PRMT_ALW)							  D_PRMT_ALW,                        ');
               Sql.Add('   		SUM(A.ATT_ALW)								D_ATT_ALW,                         ');
               Sql.Add('   		SUM(A.TVAC_BON)							  D_TVAC_BON,                        ');
               Sql.Add('   		SUM(A.RSRCH_ALW)							D_RSRCH_ALW,                       ');
               Sql.Add('   		SUM(A.NT_TEACH_S)							D_NT_TEACH_S,                      ');
               Sql.Add('   		SUM(A.FX_EDU_S)							  D_FX_EDU_S,                        ');
               Sql.Add('   		SUM(A.TEXT_RSRCH)							D_TEXT_RSRCH,                      ');
               Sql.Add('   		SUM(A.TVAC_WKALW)							D_TVAC_WKALW,                      ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''01'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''02'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''03'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''04'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_01_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''34'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''74'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_02_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''31'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''35'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''36'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''37'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''38'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''47'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''71'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''75'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''76'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''77'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_03_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''33'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''73'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_04_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''40'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''48'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''81'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_05_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE1_CD WHEN ''3'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_06_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''32'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''72'' THEN 1 ELSE 0 END) END) A_PYMT_BON_07_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''43'' THEN 1 ELSE 0 END) END) A_PYMT_BON_08_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE1_CD WHEN ''2'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_09_CNT, ');
               Sql.Add('   		SUM(CASE (A.PTM_PTMPY + PTM_OTPY) WHEN 0 THEN 0 ELSE             ');
               Sql.Add('   		   (CASE A.JOBTYPE1_CD WHEN ''4'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_10_CNT, ');
               Sql.Add('   		SUM(CASE A.PYMT_BON   WHEN 0 THEN 0 ELSE                         ');
               Sql.Add('   		   (CASE A.JOBTYPE_CD WHEN ''71'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''72'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''73'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''74'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''75'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''76'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''77'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''78'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''79'' THEN 1                         ');
               Sql.Add('   		                      WHEN ''81'' THEN 1 ELSE 0 END) END)	A_PYMT_BON_11_CNT, ');
               Sql.Add('   		SUM(CASE A.BNS        WHEN 0 THEN 0 ELSE 1 END)		B_BNS_CNT,         ');
               Sql.Add('   		SUM(CASE A.SPC_BNS    WHEN 0 THEN 0 ELSE 1 END)	  B_SPC_BNS_CNT,     ');
               Sql.Add('   		SUM(CASE A.NOREST_ALW WHEN 0 THEN 0 ELSE 1 END)	  B_NOREST_ALW_CNT,  ');
               Sql.Add('   		SUM(CASE (A.OT_ALW     + A.FXMN_ALW +                                ');
               Sql.Add('   		          A.PROF_DENBN + A.TVAC_WKALW) WHEN 0 THEN 0 ELSE 1 END)	B_OT_ALW_CNT, ');
               Sql.Add('   		SUM(CASE A.HOLI_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_HOLI_ALW_CNT,    ');
               Sql.Add('   		SUM(CASE A.NGT_ALW    WHEN 0 THEN 0 ELSE 1 END)	  B_NGT_ALW_CNT,     ');
               Sql.Add('   		SUM(CASE A.NNGT_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_NNGT_ALW_CNT,    ');
               Sql.Add('   		SUM(CASE A.DUTY_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_DUTY_ALW_CNT,    ');
               Sql.Add('   		SUM(CASE A.JOB_ALW    WHEN 0 THEN 0 ELSE 1 END)	  B_JOB_ALW_CNT,     ');
               Sql.Add('   		SUM(CASE A.TRT_ALW    WHEN 0 THEN 0 ELSE 1 END)	  B_TRT_ALW_CNT,     ');
               Sql.Add('   		SUM(CASE A.PRTRT_ALW  WHEN 0 THEN 0 ELSE 1 END)	  B_PRTRT_ALW_CNT,   ');
               Sql.Add('   		SUM(CASE A.TECH_ALW + A.PROF_RSRCH WHEN 0 THEN 0 ELSE 1 END)		B_TECH_ALW_CNT,');
               Sql.Add('   		SUM(CASE (A.SPEC_ALW + A.SP_C_ALW + A.SP_P_ALW +                     ');
               Sql.Add('   		          A.SP_E_ALW + A.MNTR_ALW + A.AUDT_ALW +                     ');
               Sql.Add('   		          A.SEC_ALW  + A.LDR_ALW  + A.DWOO_ALW) WHEN 0 THEN 0 ELSE 1 END) B_SPEC_ALW_CNT, ');
               Sql.Add('   		SUM(CASE A.LTERM_ALW  WHEN 0 THEN 0 ELSE 1 END)	  B_LTERM_ALW_CNT,   ');
               Sql.Add('   		SUM(CASE A.LVSPRT_ALW WHEN 0 THEN 0 ELSE 1 END)	  B_LVSPRT_ALW_CNT,  ');
               Sql.Add('   		SUM(CASE A.FAMLY_ALW  WHEN 0 THEN 0 ELSE 1 END)	  B_FAMLY_ALW_CNT,   ');
               Sql.Add('   		SUM(CASE A.DNGR_ALW   WHEN 0 THEN 0 ELSE 1 END)	  B_DNGR_ALW_CNT,    ');
               Sql.Add('   		SUM(CASE A.PTRAIN_MN  WHEN 0 THEN 0 ELSE 1 END)	  C_PTRAIN_MN_CNT,   ');
               Sql.Add('   		SUM(CASE A.MEAL_SPRT_M WHEN 0 THEN 0 ELSE 1 END)  C_MEAL_SPRT_M_CNT, ');
               Sql.Add('   		SUM(CASE A.TRAF_SPRT_M WHEN 0 THEN 0 ELSE 1 END)  C_TRAF_SPRT_M_CNT, ');
               Sql.Add('   		SUM(CASE A.TEEN_FEE   WHEN 0 THEN 0 ELSE 1 END)	  C_TEEN_FEE_CNT,    ');
               Sql.Add('   		SUM(CASE A.UNIV_SPRT  WHEN 0 THEN 0 ELSE 1 END)	  C_UNIV_SPRT_CNT,   ');
               Sql.Add('   		SUM(CASE C.NTAX       WHEN 0 THEN 0 ELSE 1 END)		D_NTAX_CNT,        ');
               Sql.Add('   		SUM(CASE (A.OTH1_ALW  + A.OTH2_ALW + A.OTH3_ALW +                    ');
               Sql.Add('   		          A.OTHER_PY1 + A.OTHER_PY2) WHEN 0 THEN 0 ELSE 1 END)		D_OTH_ALW_CNT,  ');
               Sql.Add('   		SUM(CASE A.PRMT_ALW   WHEN 0 THEN 0 ELSE 1 END)	  D_PRMT_ALW_CNT,    ');
               Sql.Add('   		SUM(CASE A.ATT_ALW    WHEN 0 THEN 0 ELSE 1 END)	  D_ATT_ALW_CNT,     ');
               Sql.Add('   		SUM(CASE A.TVAC_BON   WHEN 0 THEN 0 ELSE 1 END)	  D_TVAC_BON_CNT,    ');
               Sql.Add('   		SUM(CASE A.RSRCH_ALW  WHEN 0 THEN 0 ELSE 1 END)	  D_RSRCH_ALW_CNT,   ');
               Sql.Add('   		SUM(CASE A.NT_TEACH_S WHEN 0 THEN 0 ELSE 1 END)	  D_NT_TEACH_S_CNT,  ');
               Sql.Add('   		SUM(CASE A.FX_EDU_S   WHEN 0 THEN 0 ELSE 1 END)	  D_FX_EDU_S_CNT,    ');
               Sql.Add('   		SUM(CASE A.TEXT_RSRCH WHEN 0 THEN 0 ELSE 1 END)	  D_TEXT_RSRCH_CNT,  ');
               Sql.Add('   		SUM(CASE A.TVAC_WKALW WHEN 0 THEN 0 ELSE 1 END)	  D_TVAC_WKALW_CNT   ');
               Sql.Add('     FROM GBMOSALT A, GBSALBCT B,                                          ');
               Sql.Add('   	(   /*연말정산 내역*/                                                  ');
               Sql.Add('   	  SELECT ID,  SUM(ISNULL(YMVAC_ALW + OTH_NTAX,0))		NTAX               ');
               Sql.Add('   	  FROM GBYRADJT                                                        ');
               Sql.Add('   	  WHERE ADJMT_DT LIKE SUBSTRING(' + '''' + Trim(DATE) + ''',1,4) || ''%'' ');
               Sql.Add('   	 GROUP BY ID) C                                                        ');
               Sql.Add('    WHERE A.PY_DT LIKE SUBSTRING(' + '''' + Trim(DATE) + ''',1,4) || ''%'' ');
               Sql.Add('      AND A.ID = B.ID                                                      ');
               Sql.Add('      AND A.ID *= C.ID                                                     ');
               Sql.Add('    GROUP BY                                                               ');
               Sql.Add('           CASE B.RET_DT WHEN NULL THEN 1 ELSE                             ');
               Sql.Add('                           (CASE SIGN(CONVERT(INTEGER,' + '''' + Trim(DATE) + ''') -     ');
               Sql.Add('                                      CONVERT(INTEGER,B.RET_DT )) WHEN 1 THEN 2 ELSE 1 END) END	 ,   ');
               Sql.Add('           CASE A.JOBTYPE1_CD WHEN ''1'' THEN (CASE A.JOBTYPE_CD WHEN ''01'' THEN 3 WHEN ''02'' THEN  3 WHEN ''03'' THEN  3 WHEN ''04'' THEN  3 WHEN ''31'' THEN 4  ');
               Sql.Add('                                                                 WHEN ''35'' THEN 4 WHEN ''36'' THEN  4 WHEN ''37'' THEN  4 WHEN ''38'' THEN  4 WHEN ''47'' THEN 4  ');
               Sql.Add('   	                                                             WHEN ''71'' THEN 4 WHEN ''75'' THEN  4 WHEN ''76'' THEN  4 WHEN ''77'' THEN  4 WHEN ''40'' THEN 5  ');
               Sql.Add('                                                                 WHEN ''48'' THEN 5 WHEN ''81'' THEN  5 WHEN ''32'' THEN  6 WHEN ''72'' THEN  6 WHEN ''71'' THEN 8  ');
               Sql.Add('                                                                 WHEN ''72'' THEN 8 WHEN ''73'' THEN  8 WHEN ''74'' THEN  8 WHEN ''75'' THEN  8 WHEN ''76'' THEN 8  ');
               Sql.Add('   	                                                             WHEN ''77'' THEN 8 WHEN ''78'' THEN  8 WHEN ''79'' THEN  8 WHEN ''81'' THEN  8 WHEN ''34'' THEN 9  ');
               Sql.Add('                                                                 WHEN ''74'' THEN 9 WHEN ''33'' THEN 10 WHEN ''73'' THEN 10 WHEN ''43'' THEN 12 END)                ');
               Sql.Add('   	                         WHEN ''2'' THEN  7                            ');
               Sql.Add('   	                         WHEN ''3'' THEN 11                            ');
               Sql.Add('   	                         WHEN ''4'' THEN 13 END                        ');
               Memo1.text := '';
               Memo1.Text := Sql.Text;
               Open;
          Finally
                    GASPLHS.Hide;
                    GASPLHS.Free;
          end;
     end;
end;

procedure TGB6300S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
