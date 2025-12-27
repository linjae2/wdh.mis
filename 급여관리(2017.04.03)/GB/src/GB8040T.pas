unit GB8040T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin, Db,
  DBClient, DBCtrls;

type
  TGB8040S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_8040R: TBitBtn;
    Panel1: TPanel;
    bbt_Preview: TBitBtn;
    sped_Year: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cbo_Mon: TComboBox;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB8040S: TGB8040S;

implementation

uses GB8040B, GBDMT, mUtils, mPayList;

{$R *.DFM}

procedure TGB8040S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  cbo_Mon.ItemIndex := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value) - 1;
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB8040S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB8040S := nil;
  Action := caFree;
end;

procedure TGB8040S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB8040S.Close;
end;

procedure TGB8040S.bbt_PreviewClick(Sender: TObject);
var
  sYM:string;
begin
  {조회 일자 받아오기}
  sYM := sped_Year.Text + cbo_Mon.Text;

  Screen.Cursor := crSQLWait;

  GB8040R := TGB8040R.Create(Application);
  GB8040R.QuickRep1.PreviewInitialState :=  wsMaximized;
  with GB8040R do
  begin
    CDSet1.Active := False;
    CDSet1.Sql.Clear;
    CDSet1.Sql.Add('select                                     ');
    CDSet1.Sql.Add('			    A.JOBTYPE_CD		  JOBTYPE_CD,    ');
    CDSet1.Sql.Add('			    A.POSRK_CD		    POSRK_CD,      ');
    CDSet1.Sql.Add('	        A.IDCOUNT		      IDCOUNT,       ');
    CDSet1.Sql.Add('			    B.AVG_PYSTEP		  AVG_PYSTEP,    ');
    CDSet1.Sql.Add('			    C.AVG_TERM		    AVG_TERM,      ');
    CDSet1.Sql.Add('	        A.PYMT_BON		    PYMT_BON,      ');
    CDSet1.Sql.Add('			    A.BNS			        BNS,           ');
    CDSet1.Sql.Add('	        A.DUTY_ALW		    DUTY_ALW,      ');
    CDSet1.Sql.Add('	  	    A.JOB_ALW		      JOB_ALW,       ');
    CDSet1.Sql.Add('		      A.TRT_ALW		      TRT_ALW,       ');
    CDSet1.Sql.Add('			    A.PRTRT_ALW		    PRTRT_ALW,     ');
    CDSet1.Sql.Add('		      A.TECH_ALW		    TECH_ALW,      ');
    CDSet1.Sql.Add('		      A.CS_TECH_ALW		  CS_TECH_ALW,   ');
    CDSet1.Sql.Add('		      A.MNTR_ALW		    MNTR_ALW,      ');
    CDSet1.Sql.Add('		      A.SPEC_ALW		    SPEC_ALW,      ');
    CDSet1.Sql.Add('		      A.FXMN_ALW		    FXMN_ALW,      ');
    CDSet1.Sql.Add('		      A.LTERM_ALW		    LTERM_ALW,     ');
    CDSet1.Sql.Add('		      A.LVSPRT_ALW		  LVSPRT_ALW,    ');
    CDSet1.Sql.Add('	        A.MEAL_SPRT_M		  MEAL_SPRT_M,   ');
    CDSet1.Sql.Add('	        A.TRAF_SPRT_M		  TRAF_SPRT_M,   ');
    CDSet1.Sql.Add('	        A.FAMLY_ALW		    FAMLY_ALW,     ');
    CDSet1.Sql.Add('	        A.DNGR_ALW		    DNGR_ALW,      ');
    CDSet1.Sql.Add('	        A.DWOO_ALW		    DWOO_ALW,      ');
    CDSet1.Sql.Add('	        A.OTH_ALW		      OTH_ALW,       ');
    CDSet1.Sql.Add('	        A.OTHER_PY		    OTHER_PY,      ');
    CDSet1.Sql.Add('			    A.TEEN_FEE		    TEEN_FEE,      ');
    CDSet1.Sql.Add('	  	    A.UNIV_SPRT		    UNIV_SPRT,     ');
    CDSet1.Sql.Add('	        A.PRMT_ALW		      PRMT_ALW,      ');
    CDSet1.Sql.Add('		      A.HOLI_ALW		      HOLI_ALW,      ');
    CDSet1.Sql.Add('	        A.OT_ALW		        OT_ALW,        ');
    CDSet1.Sql.Add('		      A.NGT_ALW		      NGT_ALW,       ');
    CDSet1.Sql.Add('		      A.NNGT_ALW		      NNGT_ALW,      ');
    CDSet1.Sql.Add('	        A.PTRAIN_MN		      PTRAIN_MN,     ');
    CDSet1.Sql.Add('	        A.INCNTIV		        INCNTIV,       ');
    CDSet1.Sql.Add('	        A.NOREST_ALW		    NOREST_ALW,    ');
    CDSet1.Sql.Add('	        A.ONWTCH_MN		      ONWTCH_MN,     ');
    CDSet1.Sql.Add('	        A.TVAC_BON		      TVAC_BON,      ');
    CDSet1.Sql.Add('	        A.RSRCH_ALW		      RSRCH_ALW,     ');
    CDSet1.Sql.Add('		      A.NT_TEACH_S		    NT_TEACH_S,    ');
    CDSet1.Sql.Add('	        A.FX_EDU_S		      FX_EDU_S,      ');
    CDSet1.Sql.Add('	        A.TEXT_RSRCH		    TEXT_RSRCH,    ');
    CDSet1.Sql.Add('		     A.PROF_RSRCH		    PROF_RSRCH,    ');
    CDSet1.Sql.Add('	      A.PROF_DENBN		    PROF_DENBN,    ');
    CDSet1.Sql.Add('	      A.TVAC_WKALW		    TVAC_WKALW,    ');
    CDSet1.Sql.Add('	      A.PYMT_BON_CNT		  PYMT_BON_CNT,  ');
    CDSet1.Sql.Add('			    A.BNS_CNT		      BNS_CNT,       ');
    CDSet1.Sql.Add('	      A.DUTY_ALW_CNT		  DUTY_ALW_CNT,  ');
    CDSet1.Sql.Add('	      A.JOB_ALW_CNT		    JOB_ALW_CNT,   ');
    CDSet1.Sql.Add('	      A.TRT_ALW_CNT		    TRT_ALW_CNT,   ');
    CDSet1.Sql.Add('	      A.PRTRT_ALW_CNT		  PRTRT_ALW_CNT, ');
    CDSet1.Sql.Add('	      A.TECH_ALW_CNT		  TECH_ALW_CNT,  ');
    CDSet1.Sql.Add('	      A.CS_TECH_ALW_CNT	  CS_TECH_ALW_CNT,   ');
    CDSet1.Sql.Add('	      A.MNTR_ALW_CNT		  MNTR_ALW_CNT,      ');
    CDSet1.Sql.Add('	      A.SPEC_ALW_CNT		  SPEC_ALW_CNT,      ');
    CDSet1.Sql.Add('	      A.FXMN_ALW_CNT		  FXMN_ALW_CNT,      ');
    CDSet1.Sql.Add('	      A.LTERM_ALW_CNT		  LTERM_ALW_CNT,     ');
    CDSet1.Sql.Add('	      A.LVSPRT_ALW_CNT	  LVSPRT_ALW_CNT,    ');
    CDSet1.Sql.Add('	      A.MEAL_SPRT_M_CNT	  MEAL_SPRT_M_CNT,   ');
    CDSet1.Sql.Add('	      A.TRAF_SPRT_M_CNT	  TRAF_SPRT_M_CNT,   ');
    CDSet1.Sql.Add('	      A.FAMLY_ALW_CNT		  FAMLY_ALW_CNT,     ');
    CDSet1.Sql.Add('	      A.DNGR_ALW_CNT		  DNGR_ALW_CNT,      ');
    CDSet1.Sql.Add('	      A.DWOO_ALW_CNT		  DWOO_ALW_CNT,      ');
    CDSet1.Sql.Add('	      A.OTH_ALW_CNT		    OTH_ALW_CNT,       ');
    CDSet1.Sql.Add('	      A.OTHER_PY_CNT		  OTHER_PY_CNT,      ');
    CDSet1.Sql.Add('	      A.TEEN_FEE_CNT		  TEEN_FEE_CNT,      ');
    CDSet1.Sql.Add('			    A.UNIV_SPRT_CNT		UNIV_SPRT_CNT,     ');
    CDSet1.Sql.Add('	      A.PRMT_ALW_CNT		  PRMT_ALW_CNT,      ');
    CDSet1.Sql.Add('			    A.HOLI_ALW_CNT		HOLI_ALW_CNT,      ');
    CDSet1.Sql.Add('	      A.OT_ALW_CNT		    OT_ALW_CNT,        ');
    CDSet1.Sql.Add('			    A.NGT_ALW_CNT		  NGT_ALW_CNT,       ');
    CDSet1.Sql.Add('			    A.NNGT_ALW_CNT		NNGT_ALW_CNT,      ');
    CDSet1.Sql.Add('			    A.PTRAIN_MN_CNT		PTRAIN_MN_CNT,     ');
    CDSet1.Sql.Add('	      A.INCNTIV_CNT		    INCNTIV_CNT,       ');
    CDSet1.Sql.Add('	      A.NOREST_ALW_CNT	  NOREST_ALW_CNT,    ');
    CDSet1.Sql.Add('	      A.ONWTCH_MN_CNT		  ONWTCH_MN_CNT,     ');
    CDSet1.Sql.Add('	      A.TVAC_BON_CNT		  TVAC_BON_CNT,      ');
    CDSet1.Sql.Add('	      A.RSRCH_ALW_CNT		  RSRCH_ALW_CNT,     ');
    CDSet1.Sql.Add('			    A.NT_TEACH_S_CNT	NT_TEACH_S_CNT,    ');
    CDSet1.Sql.Add('			    A.FX_EDU_S_CNT		FX_EDU_S_CNT,      ');
    CDSet1.Sql.Add('	      A.TEXT_RSRCH_CNT	  TEXT_RSRCH_CNT,    ');
    CDSet1.Sql.Add('			    A.PROF_RSRCH_CNT	PROF_RSRCH_CNT,    ');
    CDSet1.Sql.Add('			    A.PROF_DENBN_CNT	PROF_DENBN_CNT,    ');
    CDSet1.Sql.Add('			    A.TVAC_WKALW_CNT	TVAC_WKALW_CNT,    ');
    CDSet1.Sql.Add('	      (A.MEAL_SPRT_M + A.TRAF_SPRT_M + (A.TEEN_FEE + A.UNIV_SPRT) +    ');
    CDSet1.Sql.Add('	       A.PTRAIN_MN + A.INCNTIV)				BOKRI,                           ');
    CDSet1.Sql.Add('	      A.JESU			JESU,                                                ');
    CDSet1.Sql.Add('	      round(A.AVG_NORAML/case A.IDCOUNT when 0 then 1 else A.IDCOUNT end,0)	AVG_NORAML,     ');
    CDSet1.Sql.Add('	      round((A.AVG_NORAML + A.BNS + A.PTRAIN_MN +                                           ');
    CDSet1.Sql.Add('	             (convert(integer,(TVAC_BON * 0.5)*power(10,2)/power(10,2)) * 150000)) / A.IDCOUNT,0)	AVG_PY,         ');
    CDSet1.Sql.Add('	      A.AVG_NORAML + A.BNS + A.PTRAIN_MN + (convert(integer,(TVAC_BON * 0.5)*power(10,2)/power(10,2)) * 150000) + ');
    CDSet1.Sql.Add('	      A.FAMLY_ALW + (A.TEEN_FEE + A.UNIV_SPRT) +                       ');
    CDSet1.Sql.Add('	      (A.HOLI_ALW + A.OT_ALW + A.NGT_ALW + A.NNGT_ALW) +               ');
    CDSet1.Sql.Add('	      A.NOREST_ALW						PY_TOT,                                  ');
    CDSet1.Sql.Add('	      C.RET_MONY		RET_MONY                                           ');
    CDSet1.Sql.Add('  from                                                                   ');
    CDSet1.Sql.Add('	(select                                                                ');
    CDSet1.Sql.Add('		       JOBTYPE_CD,                                                   ');
    CDSet1.Sql.Add('		       POSRK_CD,                                                     ');
    CDSet1.Sql.Add('		       count(ID)				IDCOUNT,                                     ');
    CDSet1.Sql.Add('		       sum(case JOBTYPE1_CD when ''4'' then                          ');
    CDSet1.Sql.Add('		       			                       (PTM_PTMPY + PTM_OTPY)            ');
    CDSet1.Sql.Add('		       			                       else PYMT_BON end)	PYMT_BON,      ');
    CDSet1.Sql.Add('		       sum(convert(integer,(case JOBTYPE_CD when ''13'' then PYMT_BON when ''23'' then PYMT_BON else PYMT_HUND end  ');
    CDSet1.Sql.Add('		       			           + DUTY_ALW + JOB_ALW) * 5 / 12)*power(10,2)/power(10,2)   ');
    CDSet1.Sql.Add('		       			    / 10 * 10)				BNS,                                           ');
    CDSet1.Sql.Add('		       sum(DUTY_ALW)				DUTY_ALW,                                            ');
    CDSet1.Sql.Add('		       sum(JOB_ALW)				JOB_ALW,                                               ');
    CDSet1.Sql.Add('		       sum(TRT_ALW)				TRT_ALW,                                               ');
    CDSet1.Sql.Add('		       sum(PRTRT_ALW)				PRTRT_ALW,                                           ');
    CDSet1.Sql.Add('		       sum(case JOBTYPE_CD when ''37'' then 0                                    ');
    CDSet1.Sql.Add('		       					      when ''77'' then 0 else TECH_ALW end)	TECH_ALW,            ');
    CDSet1.Sql.Add('		       sum(case JOBTYPE_CD when ''37'' then TECH_ALW                             ');
    CDSet1.Sql.Add('		       					      when ''77'' then TECH_ALW else 0 end)	CS_TECH_ALW,         ');
    CDSet1.Sql.Add('		       sum(MNTR_ALW)				MNTR_ALW,                                            ');
    CDSet1.Sql.Add('		       					sum(SPEC_ALW + SP_C_ALW	+                                        ');
    CDSet1.Sql.Add('		       			    SP_P_ALW + SP_E_ALW +                                            ');
    CDSet1.Sql.Add('		       			    AUDT_ALW + SEC_ALW  + LDR_ALW)	SPEC_ALW,                        ');
    CDSet1.Sql.Add('		       	sum(FXMN_ALW)				FXMN_ALW,                                            ');
    CDSet1.Sql.Add('		       sum(LTERM_ALW)				LTERM_ALW,                                           ');
    CDSet1.Sql.Add('		       sum(LVSPRT_ALW)				LVSPRT_ALW,                                        ');
    CDSet1.Sql.Add('		       		sum(MEAL_SPRT_M)			MEAL_SPRT_M,                                     ');
    CDSet1.Sql.Add('		       		sum(TRAF_SPRT_M)			TRAF_SPRT_M,                                     ');
    CDSet1.Sql.Add('		       sum(FAMLY_ALW)				FAMLY_ALW,                                           ');
    CDSet1.Sql.Add('		       sum(DNGR_ALW)				DNGR_ALW,                                            ');
    CDSet1.Sql.Add('		       sum(DWOO_ALW)				DWOO_ALW,                                            ');
    CDSet1.Sql.Add('		       			sum(OTH1_ALW + OTH2_ALW	+ OTH3_ALW)	OTH_ALW,                         ');
    CDSet1.Sql.Add('		       			sum(OTHER_PY1 +	OTHER_PY2)		OTHER_PY,                              ');
    CDSet1.Sql.Add('		       sum(TEEN_FEE)				TEEN_FEE,                                            ');
    CDSet1.Sql.Add('		       	sum(UNIV_SPRT)				UNIV_SPRT,                                         ');
    CDSet1.Sql.Add('		       sum(PRMT_ALW)				PRMT_ALW,                                            ');
    CDSet1.Sql.Add('		       	sum(HOLI_ALW)				HOLI_ALW,                                            ');
    CDSet1.Sql.Add('		       sum(OT_ALW)				OT_ALW,                                                ');
    CDSet1.Sql.Add('		       	sum(NGT_ALW)				NGT_ALW,                                             ');
    CDSet1.Sql.Add('		       	sum(NNGT_ALW)				NNGT_ALW,                                            ');
    CDSet1.Sql.Add('		       sum(convert(integer,(case JOBTYPE_CD when ''13'' then PYMT_BON when ''23'' then PYMT_BON else PYMT_HUND end   ');
    CDSet1.Sql.Add('		       			           + JOB_ALW) * 2 / 12)*power(10,2)/power(10,2)              ');
    CDSet1.Sql.Add('		       			    / 10 * 10)				PTRAIN_MN,                                     ');
    CDSet1.Sql.Add('		       		sum(INCNTIV)				INCNTIV,                                           ');
    CDSet1.Sql.Add('           sum(case JOBTYPE_CD when ''15'' then 0 when ''16'' then 0 else            ');
    CDSet1.Sql.Add('                         (convert(integer,                                           ');
    CDSet1.Sql.Add('                            round(                                                   ');
    CDSet1.Sql.Add('                              round(                                                 ');
    CDSet1.Sql.Add('                                round((convert(integer,substring('''+sYM+''',1,4)) -                   ');
    CDSet1.Sql.Add('                                       convert(integer,substring(IN_HOSPI_DT,1,4)) - 1 + 10 + 12) *    ');
    CDSet1.Sql.Add('                                      (((PYMT_BON + PTM_PTMPY + PTM_OTPY) +                            ');
    CDSet1.Sql.Add('                                        DUTY_ALW + JOB_ALW + TRT_ALW +                                 ');
    CDSet1.Sql.Add('                                        PRTRT_ALW + (TECH_ALW + PROF_RSRCH) +                          ');
    CDSet1.Sql.Add('                                        (SPEC_ALW + SP_C_ALW + SP_P_ALW + SP_E_ALW +                   ');
    CDSet1.Sql.Add('                                         AUDT_ALW + SEC_ALW + LDR_ALW) +                               ');
    CDSet1.Sql.Add('                                        MNTR_ALW + LTERM_ALW + LVSPRT_ALW +                            ');
    CDSet1.Sql.Add('                                        DNGR_ALW + MEAL_SPRT_M + TRAF_SPRT_M +                         ');
    CDSet1.Sql.Add('                                        TVAC_BON + RSRCH_ALW + NT_TEACH_S +                            ');
    CDSet1.Sql.Add('                                        FX_EDU_S + TEXT_RSRCH) / 23),0                                 ');
    CDSet1.Sql.Add('                                     ) * 2,0                                                           ');
    CDSet1.Sql.Add('                                   ) / 12,0                                                            ');
    CDSet1.Sql.Add('                                 ) / 10                                                                ');
    CDSet1.Sql.Add('                               )*power(10,2)/power(10,2) * 10) end)        NOREST_ALW,                 ');
    CDSet1.Sql.Add('		       sum(ONWTCH_MN)				ONWTCH_MN,                                                             ');
    CDSet1.Sql.Add('		       sum(TVAC_BON)				TVAC_BON,                                                              ');
    CDSet1.Sql.Add('		       sum(RSRCH_ALW)				RSRCH_ALW,                                                             ');
    CDSet1.Sql.Add('		       sum(NT_TEACH_S)				NT_TEACH_S,                                                          ');
    CDSet1.Sql.Add('		       sum(FX_EDU_S)				FX_EDU_S,                                                              ');
    CDSet1.Sql.Add('		       sum(TEXT_RSRCH)				TEXT_RSRCH,                                                          ');
    CDSet1.Sql.Add('		       sum(PROF_RSRCH)				PROF_RSRCH,                                                          ');
    CDSet1.Sql.Add('		       sum(PROF_DENBN)				PROF_DENBN,                                                          ');
    CDSet1.Sql.Add('		       sum(TVAC_WKALW)				TVAC_WKALW,                                                          ');
    CDSet1.Sql.Add('		       sum(case case JOBTYPE1_CD when ''4''                                                        ');
    CDSet1.Sql.Add('		                   then (PTM_PTMPY + PTM_OTPY) else                                                ');
    CDSet1.Sql.Add('		                   PYMT_BON end when 0                                                             ');
    CDSet1.Sql.Add('		                             then 0 else 1 end)	PYMT_BON_CNT,                                      ');
    CDSet1.Sql.Add('		       		sum(case convert(integer,(case JOBTYPE_CD when ''13'' then PYMT_BON when ''23'' then PYMT_BON else PYMT_HUND end     ');
    CDSet1.Sql.Add('		       			                  + DUTY_ALW + JOB_ALW) * 5 / 12)                                      ');
    CDSet1.Sql.Add('		       			           / 10 * 10 when 0 then 0 else 1 end)*power(10,2)/power(10,2)		BNS_CNT,     ');
    CDSet1.Sql.Add('		       	sum(case DUTY_ALW when 0 then 0 else 1 end)		DUTY_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       	sum(case JOB_ALW when 0 then 0 else 1 end)		JOB_ALW_CNT,                                 ');
    CDSet1.Sql.Add('		       	sum(case TRT_ALW when 0 then 0 else 1 end)		TRT_ALW_CNT,                                 ');
    CDSet1.Sql.Add('		       	sum(case PRTRT_ALW when 0 then 0 else 1 end)		PRTRT_ALW_CNT,                             ');
    CDSet1.Sql.Add('		       	sum(case TECH_ALW when 0 then 0 else                                                       ');
    CDSet1.Sql.Add('		       				  case JOBTYPE_CD when ''37'' then 0                                                 ');
    CDSet1.Sql.Add('		       						    when ''77'' then 0 else 1 end end)	TECH_ALW_CNT,                            ');
    CDSet1.Sql.Add('		       sum(case TECH_ALW when 0 then 0                                                             ');
    CDSet1.Sql.Add('		       				  else case JOBTYPE_CD when ''37'' then 1                                            ');
    CDSet1.Sql.Add('		       						    when ''77'' then 1 else 0 end end)	CS_TECH_ALW_CNT,                         ');
    CDSet1.Sql.Add('		       sum(case MNTR_ALW when 0 then 0 else 1 end)		MNTR_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case SPEC_ALW + SP_C_ALW +                                                              ');
    CDSet1.Sql.Add('		       			           SP_P_ALW + SP_E_ALW +                                                       ');
    CDSet1.Sql.Add('		       			           AUDT_ALW + SEC_ALW +                                                        ');
    CDSet1.Sql.Add('		       			           LDR_ALW when 0 then 0 else 1 end)		SPEC_ALW_CNT,                          ');
    CDSet1.Sql.Add('		       sum(case FXMN_ALW when 0 then 0 else 1 end)		FXMN_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case LTERM_ALW when 0 then 0 else 1 end)		LTERM_ALW_CNT,                               ');
    CDSet1.Sql.Add('		       sum(case LVSPRT_ALW when 0 then 0 else 1 end)		LVSPRT_ALW_CNT,                            ');
    CDSet1.Sql.Add('		       sum(case MEAL_SPRT_M when 0 then 0 else 1 end)		MEAL_SPRT_M_CNT,                           ');
    CDSet1.Sql.Add('		       sum(case TRAF_SPRT_M when 0 then 0 else 1 end)		TRAF_SPRT_M_CNT,                           ');
    CDSet1.Sql.Add('		       sum(case FAMLY_ALW when 0 then 0 else 1 end)		FAMLY_ALW_CNT,                               ');
    CDSet1.Sql.Add('		       sum(case DNGR_ALW when 0 then 0 else 1 end)		DNGR_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case DWOO_ALW when 0 then 0 else 1 end)		DWOO_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case OTH1_ALW + OTH2_ALW +                                                              ');
    CDSet1.Sql.Add('		       			           OTH3_ALW when 0 then 0 else 1 end)		OTH_ALW_CNT,                           ');
    CDSet1.Sql.Add('		       sum(case OTHER_PY1+OTHER_PY2 when 0 then 0 else 1 end)	OTHER_PY_CNT,                        ');
    CDSet1.Sql.Add('		       sum(case TEEN_FEE when 0 then 0 else 1 end)		TEEN_FEE_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case UNIV_SPRT when 0 then 0 else 1 end)		UNIV_SPRT_CNT,                               ');
    CDSet1.Sql.Add('		       sum(case PRMT_ALW when 0 then 0 else 1 end)		PRMT_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case HOLI_ALW when 0 then 0 else  1 end)		HOLI_ALW_CNT,                                ');
    CDSet1.Sql.Add('		       sum(case OT_ALW when 0 then 0 else 1 end)		OT_ALW_CNT,                                    ');
    CDSet1.Sql.Add('		       sum(case NGT_ALW when 0 then 0 else 1 end)		NGT_ALW_CNT,                                   ');
    CDSet1.Sql.Add('		       sum(case NNGT_ALW when 0 then 0 else 1 end)		NNGT_ALW_CNT,                                ');
    CDSet1.Sql.Add('         sum(case convert(integer,(case JOBTYPE_CD when ''13'' then PYMT_BON when ''23'' then PYMT_BON else PYMT_HUND end     ');
    CDSet1.Sql.Add('		       			                  + JOB_ALW) * 2 / 12)                                                       ');
    CDSet1.Sql.Add('		       			           / 10 * 10 when 0 then 0 else 1 end)*power(10,2)/power(10,2)		PTRAIN_MN_CNT,     ');
    CDSet1.Sql.Add('		       sum(case INCNTIV when 0 then 0 else 1 end)		INCNTIV_CNT,                                         ');
    CDSet1.Sql.Add('		       sum(case NOREST_ALW when 0 then 0 else 1 end)		NOREST_ALW_CNT,                                  ');
    CDSet1.Sql.Add('		       sum(case ONWTCH_MN when 0 then 0 else 1 end)		ONWTCH_MN_CNT,                                     ');
    CDSet1.Sql.Add('		       sum(case TVAC_BON when 0 then 0 else 1 end)		TVAC_BON_CNT,                                      ');
    CDSet1.Sql.Add('		       sum(case RSRCH_ALW when 0 then 0 else 1 end )		RSRCH_ALW_CNT,                                   ');
    CDSet1.Sql.Add('		       sum(case NT_TEACH_S when 0 then 0 else 1 end)		NT_TEACH_S_CNT,                                  ');
    CDSet1.Sql.Add('		       sum(case FX_EDU_S when 0 then 0 else 1 end)		FX_EDU_S_CNT,                                      ');
    CDSet1.Sql.Add('		       sum(case TEXT_RSRCH when 0 then 0 else 1 end)		TEXT_RSRCH_CNT,                                  ');
    CDSet1.Sql.Add('		       sum(case PROF_RSRCH when 0 then 0 else 1 end)		PROF_RSRCH_CNT,                                  ');
    CDSet1.Sql.Add('		       sum(case PROF_DENBN when 0 then 0 else 1 end)		PROF_DENBN_CNT,                                  ');
    CDSet1.Sql.Add('		       sum(case TVAC_WKALW when 0 then 0 else 1 end)		TVAC_WKALW_CNT,                                  ');
    CDSet1.Sql.Add('		       			sum((PYMT_BON + PTM_PTMPY + PTM_OTPY) +                                                      ');
    CDSet1.Sql.Add('		       			    DUTY_ALW + JOB_ALW + TRT_ALW +                                                           ');
    CDSet1.Sql.Add('		       			    PRTRT_ALW + (TECH_ALW + PROF_RSRCH) +                                                    ');
    CDSet1.Sql.Add('		       			    (SPEC_ALW +	SP_C_ALW + SP_P_ALW +                                                        ');
    CDSet1.Sql.Add('		       			    SP_E_ALW + AUDT_ALW + SEC_ALW + LDR_ALW) +                                               ');
    CDSet1.Sql.Add('		       			    MNTR_ALW + LTERM_ALW + LVSPRT_ALW +                                                      ');
    CDSet1.Sql.Add('		       			    DNGR_ALW + MEAL_SPRT_M + TRAF_SPRT_M +                                                   ');
    CDSet1.Sql.Add('		       			    TVAC_BON + RSRCH_ALW + NT_TEACH_S +                                                      ');
    CDSet1.Sql.Add('		       			    FX_EDU_S + TEXT_RSRCH)		AVG_NORAML,                                                    ');
    CDSet1.Sql.Add('		       			sum(DUTY_ALW + JOB_ALW +                                                                     ');
    CDSet1.Sql.Add('		       			    TRT_ALW + PRTRT_ALW	+                                                                    ');
    CDSet1.Sql.Add('		       			    (TECH_ALW + PROF_RSRCH) +                                                                ');
    CDSet1.Sql.Add('		       			    (SPEC_ALW +	SP_C_ALW + SP_P_ALW +                                                        ');
    CDSet1.Sql.Add('		       			    SP_E_ALW + AUDT_ALW + SEC_ALW + LDR_ALW) +                                               ');
    CDSet1.Sql.Add('		       			    MNTR_ALW + LTERM_ALW + LVSPRT_ALW +                                                      ');
    CDSet1.Sql.Add('		       			    DNGR_ALW + MEAL_SPRT_M + TRAF_SPRT_M +                                                   ');
    CDSet1.Sql.Add('		       			    TVAC_BON + RSRCH_ALW + NT_TEACH_S +                                                      ');
    CDSet1.Sql.Add('		       			    FX_EDU_S + TEXT_RSRCH)		JESU                                                           ');
    CDSet1.Sql.Add('	 from GBMOSALT                                                                                             ');
    CDSet1.Sql.Add('	where PY_DT like '''+sYM+'''||''%''                                                                        ');
    CDSet1.Sql.Add('	  and PY_T_SUM > 0                                                                                         ');
    CDSet1.Sql.Add('	  and JOBTYPE_CD not in (''01'',''10'',''11'',''12'',''17'',''20'',''21'',''22'')                          ');
    CDSet1.Sql.Add('	  and JOBTYPE1_CD <> ''4''                                                                                 ');
    CDSet1.Sql.Add('	group by JOBTYPE_CD, POSRK_CD) A,                                                                          ');
    CDSet1.Sql.Add('	(                                                                                                          ');
    CDSet1.Sql.Add('	select                                                                                                     ');
    CDSet1.Sql.Add('								A.JOBTYPE_CD,                                                                                ');
    CDSet1.Sql.Add('								A.POSRK_CD,                                                                                  ');
    CDSet1.Sql.Add('		round(sum(convert(integer,A.NEW_PYSTEP))/count(A.ID),0)	AVG_PYSTEP                                       ');
    CDSet1.Sql.Add('	from                                                                                                       ');
    CDSet1.Sql.Add('		(select	distinct                                                                                         ');
    CDSet1.Sql.Add('			JOBTYPE_CD,                                                                                            ');
    CDSet1.Sql.Add('			POSRK_CD,                                                                                              ');
    CDSet1.Sql.Add('			NEW_PYSTEP,                                                                                            ');
    CDSet1.Sql.Add('			ID                                                                                                     ');
    CDSet1.Sql.Add('		   from	GBMOSALT                                                                                         ');
    CDSet1.Sql.Add('		  where	PY_DT like '''+sYM+'''||''%''                                                                    ');
    CDSet1.Sql.Add('		    and	PY_T_SUM > 0                                                                                     ');
    CDSet1.Sql.Add('		    and	(NEW_PYSTEP between ''01'' and ''09''                                                            ');
    CDSet1.Sql.Add('		     or	 NEW_PYSTEP between ''10'' and ''19''                                                            ');
    CDSet1.Sql.Add('		     or	 NEW_PYSTEP between ''20'' and ''29''                                                            ');
    CDSet1.Sql.Add('		     or	 NEW_PYSTEP between ''30'' and ''39''                                                            ');
    CDSet1.Sql.Add('		     or	 NEW_PYSTEP = ''40'')                                                                            ');
    CDSet1.Sql.Add('		    and JOBTYPE_CD not in (''01'',''02'',''03'',''04'',''10'',''11'',''12'',''14'',''15'',''16'',''17'',''20'',''21'',''22'') ');
    CDSet1.Sql.Add('		    and JOBTYPE1_CD <> ''4'') A                                                                          ');
    CDSet1.Sql.Add('	group by A.JOBTYPE_CD, A.POSRK_CD) B,                                                                      ');
    CDSet1.Sql.Add('	(                                                                                                          ');
    CDSet1.Sql.Add('	select                                                                                                     ');
    CDSet1.Sql.Add('		/*직종코드*/							A.JOBTYPE_CD,                                                                  ');
    CDSet1.Sql.Add('		/*직급코드*/							A.POSRK_CD,                                                                    ');
    CDSet1.Sql.Add('		/*평균근속*/		round(sum(A.SERV_YR) / count(A.ID),1)	AVG_TERM,                                          ');
    CDSet1.Sql.Add('		/*퇴직금*/                                                                                               ');
    CDSet1.Sql.Add('		sum(case sign(convert(integer,substring(IN_HOSPI_DT,1,4)) - convert(integer,substring('''+sYM+''',1,4)||''0101'')) when 1 then 0 else                       ');
    CDSet1.Sql.Add('		           case ''Y'' when case JOBTYPE_CD when ''01'' then ''Y'' when ''02'' then ''Y'' when ''03'' then ''Y'' when ''04'' then ''Y'' else ''N'' end then  ');
    CDSet1.Sql.Add('                                    convert(integer,(((RET_MONY1 * SERV_YR) * 3) +                                                                              ');
    CDSet1.Sql.Add('		                                           case MM when 0 then 0 else round(RET_MONY1 * MM / 12 * 3,0) end) / 10*power(10,2)/power(10,2)) * 10 else         ');
    CDSet1.Sql.Add('		                                  convert(integer,(((RET_MONY1 * RET_LAW) / 10) +                                                                           ');
    CDSet1.Sql.Add('		                                           case MM when 0 then 0 else round((RET_MONY1 * MM / 12 * DIFF_LAW) / 10,0) end)                                   ');
    CDSet1.Sql.Add('		                                           / 10*power(10,2)/power(10,2)) * 10 end end)	RET_MONY                                                            ');
    CDSet1.Sql.Add('                                                                                                                                                                ');
    CDSet1.Sql.Add('	  from	(/*퇴직금 1차 계산분*/                                                                                                                                ');
    CDSet1.Sql.Add('		select                                                                                                                                                      ');
    CDSet1.Sql.Add('			A.ID										ID,                                                                                                                               ');
    CDSet1.Sql.Add('			A.JOBTYPE_CD									JOBTYPE_CD,                                                                                                                 ');
    CDSet1.Sql.Add('			A.POSRK_CD									POSRK_CD,                                                                                                                     ');
    CDSet1.Sql.Add('			A.IN_HOSPI_DT									IN_HOSPI_DT,                                                                                                                ');
    CDSet1.Sql.Add('			case (12 - convert(integer,substring(A.IN_HOSPI_DT,5,2)) + 1) - 6 when -1 then                                                                            ');
    CDSet1.Sql.Add('			                           (12 - convert(integer,substring(A.IN_HOSPI_DT,5,2)) + 1) else 0 end	MM,                                                       ');
    CDSet1.Sql.Add('			B.SERV_YR									SERV_YR,                                                                                                                        ');
    CDSet1.Sql.Add('			B.RET_LAW									RET_LAW,                                                                                                                        ');
    CDSet1.Sql.Add('			C.DIFF_LAW									DIFF_LAW,                                                                                                                     ');
    CDSet1.Sql.Add('			case sign(convert(integer,substring(A.IN_HOSPI_DT,1,4)) - convert(integer,substring('''+sYM+''',1,4)||''0101'')) when 1 then 0 else  ');
    CDSet1.Sql.Add('				           (case A.JOBTYPE_CD when ''13'' then A.PYMT_HUND when ''13'' then A.PYMT_HUND else 0 end +                               ');
    CDSet1.Sql.Add('				                            A.PYMT_BON  + A.DUTY_ALW   + A.JOB_ALW     + A.TRT_ALW     + A.PRTRT_ALW  +                            ');
    CDSet1.Sql.Add('				                            A.TECH_ALW  + A.PROF_RSRCH + A.MNTR_ALW    + A.SPEC_ALW    + A.SP_C_ALW   +                            ');
    CDSet1.Sql.Add('				                            A.SP_P_ALW  + A.SP_E_ALW   + A.AUDT_ALW    + A.SEC_ALW     + A.LDR_ALW    +                            ');
    CDSet1.Sql.Add('				                            A.LTERM_ALW + A.LVSPRT_ALW + A.MEAL_SPRT_M + A.TRAF_SPRT_M + A.DNGR_ALW   +                            ');
    CDSet1.Sql.Add('				                            A.HOLI_ALW  + A.OT_ALW     + A.NGT_ALW     + A.NNGT_ALW    + A.INCNTIV    +                            ');
    CDSet1.Sql.Add('				                            A.TVAC_BON  + A.RSRCH_ALW  + A.NT_TEACH_S  + A.FX_EDU_S    + A.TEXT_RSRCH +                            ');
    CDSet1.Sql.Add('				                            (convert(integer,(case A.JOBTYPE_CD when ''13'' then A.PYMT_BON when ''23'' then A.PYMT_BON else A.PYMT_HUND end  ');
    CDSet1.Sql.Add('							                             + A.JOB_ALW) * 2 / 12) / 10 * 10*power(10,2)/power(10,2)) +                                                ');
    CDSet1.Sql.Add('				                            (convert(integer,(case A.JOBTYPE_CD when ''13'' then A.PYMT_BON when ''23'' then A.PYMT_BON else A.PYMT_HUND end  ');
    CDSet1.Sql.Add('							                             + A.DUTY_ALW + A.JOB_ALW) * 5 / 12) / 10 * 10*power(10,2)/power(10,2)) +                 ');
    CDSet1.Sql.Add('				                            case A.JOBTYPE_CD when ''15'' then 0 when ''16'' then 0 else                                    ');
    CDSet1.Sql.Add('							                      (convert(integer,                                                                               ');
    CDSet1.Sql.Add('							                         round(                                                                                       ');
    CDSet1.Sql.Add('							                           round(                                                                                     ');
    CDSet1.Sql.Add('							                             round((convert(integer,substring('''+sYM+''',1,4)) -                                     ');
    CDSet1.Sql.Add('							                                    convert(integer,substring(A.IN_HOSPI_DT,1,4)) - 1 + 10 + 12) *                    ');
    CDSet1.Sql.Add('							                                   (((A.PYMT_BON + A.PTM_PTMPY + A.PTM_OTPY) +                                        ');
    CDSet1.Sql.Add('							                                     A.DUTY_ALW + A.JOB_ALW + A.TRT_ALW +                                             ');
    CDSet1.Sql.Add('							                                     A.PRTRT_ALW + (A.TECH_ALW + A.PROF_RSRCH) +                                      ');
    CDSet1.Sql.Add('							                                     (A.SPEC_ALW + A.SP_C_ALW + A.SP_P_ALW +                                          ');
    CDSet1.Sql.Add('							                                      A.SP_E_ALW + A.AUDT_ALW + A.SEC_ALW + A.LDR_ALW) +                              ');
    CDSet1.Sql.Add('							                                     A.MNTR_ALW + A.LTERM_ALW + A.LVSPRT_ALW +                                        ');
    CDSet1.Sql.Add('							                                     A.DNGR_ALW + A.MEAL_SPRT_M + A.TRAF_SPRT_M +                                     ');
    CDSet1.Sql.Add('							                                     A.TVAC_BON + A.RSRCH_ALW + A.NT_TEACH_S +                                        ');
    CDSet1.Sql.Add('							                                     A.FX_EDU_S + A.TEXT_RSRCH) / 23),0                                               ');
    CDSet1.Sql.Add('							                                  ) * 2,0                                                                             ');
    CDSet1.Sql.Add('							                                ) / 12,0                                                                              ');
    CDSet1.Sql.Add('							                              ) / 10*power(10,2)/power(10,2)                                                          ');
    CDSet1.Sql.Add('							                            ) * 10) end )end		RET_MONY1                                                             ');
    CDSet1.Sql.Add('		 from GBMOSALT A, GBRETLWT B, GBRETLWT C                                                                                        ');
    CDSet1.Sql.Add('		where A.PY_DT like '''+sYM+'''||''%''                                                                                           ');
    CDSet1.Sql.Add('		  and A.PY_T_SUM > 0                                                                                                            ');
    CDSet1.Sql.Add('		  and B.SERV_YR = convert(integer,substring('''+sYM+''',1,4)) - convert(integer,substring(A.IN_HOSPI_DT,1,4)) +                 ');
    CDSet1.Sql.Add('		                  case (12 - convert(integer,substring(A.IN_HOSPI_DT,5,2)) + 1) - 6 when -1 then 0 else 1 end                   ');
    CDSet1.Sql.Add('		  and C.SERV_YR = convert(integer,substring('''+sYM+''',1,4)) - convert(integer,substring(A.IN_HOSPI_DT,1,4)) +                 ');
    CDSet1.Sql.Add('		                  case (12 - convert(integer,substring(A.IN_HOSPI_DT,5,2)) + 1) - 6 when -1 then 0 else 1 end + 1               ');
    CDSet1.Sql.Add('		  and A.JOBTYPE_CD not in (''01'',''10'',''11'',''12'',''17'',''20'',''21'',''22'')                                             ');
    CDSet1.Sql.Add('		  and A.JOBTYPE1_CD <> ''4'') A                                                                                                 ');
    CDSet1.Sql.Add('	group by JOBTYPE_CD, POSRK_CD) C                                                                                                  ');
    CDSet1.Sql.Add(' where	A.JOBTYPE_CD *= B.JOBTYPE_CD                                                                                                ');
    CDSet1.Sql.Add('   and	A.POSRK_CD   *= B.POSRK_CD                                                                                                  ');
    CDSet1.Sql.Add('   and	A.JOBTYPE_CD *= C.JOBTYPE_CD                                                                                                ');
    CDSet1.Sql.Add('   and	A.POSRK_CD   *= C.POSRK_CD                                                                                                  ');
    CDSet1.Active := True;
    Screen.Cursor := crArrow;

    if CDSet1.RecordCount < 1 then
    begin
      ShowMessage('자료가 없습니다.');
      Exit;
    end;
  end;

  {system-date를 가져와서 레포트에 찍는 루틴}
  GBDMS.CDSet_SysDate.Active := True;
  GB8040R.qrlb_SysDate.Caption :=  InsertBar(GBDMS.CDSet_SysDate.FieldByName('SYS_DATE').Value);
  GB8040R.qrlb_Y_M.Caption :=  fnYYm(sYM);
  GBDMS.CDSet_SysDate.Active := False;

  if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
    GB8040R.QuickRep1.Preview
  else
    GB8040R.QuickRep1.Print;

  GB8040R.Close;
end;

end.
