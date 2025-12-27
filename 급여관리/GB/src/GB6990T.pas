unit GB6990T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient, ADODB;

type
  TGB6990S = class(TForm)
    Panel1: TPanel;
    Label2: TLabel;
    bbt_Query: TBitBtn;
    ed_ID: TEdit;
    bbt_Close: TBitBtn;
    grbx_Basic: TGroupBox;
    Label9: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label81: TLabel;
    Label84: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_Posrk: TDBEdit;
    dbed_Jobtype: TDBEdit;
    dbed_CostUnt: TDBEdit;
    dbed_Pystep: TDBEdit;
    dbed_ADDR: TDBEdit;
    dbed_Indate: TDBEdit;
    dbed_Phone: TDBEdit;
    dbed_Ret_Rsn: TDBEdit;
    dbed_Mid_Ret: TDBEdit;
    GroupBox1: TGroupBox;
    Label39: TLabel;
    Label40: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    dbed_B3: TDBEdit;
    dbed_B4: TDBEdit;
    dbed_B5: TDBEdit;
    dbed_B6: TDBEdit;
    dbed_B7: TDBEdit;
    dbed_B1: TDBEdit;
    dbed_B2: TDBEdit;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    dbed_A1: TDBEdit;
    dbed_A2: TDBEdit;
    dbed_A3: TDBEdit;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    Label28: TLabel;
    Label29: TLabel;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    Label30: TLabel;
    DBEdit15: TDBEdit;
    Label32: TLabel;
    DBEdit17: TDBEdit;
    dbed_Ret_Dt: TDBEdit;
    Label33: TLabel;
    Label34: TLabel;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    DBEdit21: TDBEdit;
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    DS1: TDataSource;
    Label35: TLabel;
    DBEdit18: TDBEdit;
    Label31: TLabel;
    DBEdit16: TDBEdit;
    Label36: TLabel;
    Label37: TLabel;
    DBEdit25: TDBEdit;
    DBEdit26: TDBEdit;
    Label38: TLabel;
    DBEdit27: TDBEdit;
    Label49: TLabel;
    DBEdit28: TDBEdit;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    DBEdit29: TDBEdit;
    DBEdit30: TDBEdit;
    DBEdit31: TDBEdit;
    DBEdit32: TDBEdit;
    Label54: TLabel;
    dbed_Adjmt_dt: TDBEdit;
    rg_GB: TRadioGroup;
    Label55: TLabel;
    ed_NM: TEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    Memo1: TMemo;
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
    CDSet1RINSU_NO: TStringField;
    CDSet1RET_PNO: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1T_WK_DAYS: TIntegerField;
    CDSet1RET_ALW: TBCDField;
    CDSet1RET_INCM_D: TBCDField;
    CDSet1RET_INCM_T: TBCDField;
    CDSet1AVR_TAXST: TBCDField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1COMPUT_TAX: TBCDField;
    CDSet1TAXD: TBCDField;
    CDSet1GATAX: TBCDField;
    CDSet1RES_TAX: TBCDField;
    CDSet1DB_MON_CNT: TBCDField;
    CDSet1PA_MON_CNT: TIntegerField;
    CDSet1ACCU_MON: TIntegerField;
    CDSet1ACCU_YR: TIntegerField;
    CDSet1RETMN_APP: TBCDField;
    CDSet1YEAR_YN: TStringField;
    CDSet1HRET_YN: TStringField;
    CDSet1HRET_ALW: TBCDField;
    CDSet1RINSU_MONY: TBCDField;
    CDSet1YMVAC: TBCDField;
    CDSet1AVR_SALARY: TBCDField;
    CDSet1RET_MONY: TBCDField;
    CDSet1B_OTH_PY: TBCDField;
    CDSet1HOLI_PY: TBCDField;
    CDSet1OT_PY: TBCDField;
    CDSet1NGT_PY: TBCDField;
    CDSet1NPEN_BON: TBCDField;
    CDSet1NPEN_PA: TBCDField;
    CDSet1MEAL_SPRT_RET: TBCDField;
    CDSet1TRAF_SPRT_RET: TBCDField;
    CDSet1NOREST_RET: TBCDField;
    CDSet1CAREINS_MN: TBCDField;
    CDSet1PY_RET: TBCDField;
    CDSet1TAX_RET: TBCDField;
    CDSet1CREDIT_ATTMONY: TBCDField;
    CDSet1EMP_INS: TBCDField;
    CDSet1NORMAL_SAL: TBCDField;
    CDSet1REAL_RET_MN: TBCDField;
    CDSet1RPT_MINUS_MONY: TBCDField;
    CDSet1RPT_BORA_RET_MONY: TBCDField;
    CDSet1RPT_BORA_HRET_ALW: TBCDField;
    CDSet1RPT_BORA_RET_ALW: TBCDField;
    CDSet1RET_MN_DEV: TBCDField;
    CDSet1BORA_RET_MN: TBCDField;
    CDSet1RET_MN_TOT: TBCDField;
    CDSet1RET_MN_TOT2: TBCDField;
    CDSet1MINUS_MN_TOT: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Dept_Name: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_CloseClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IDChange(Sender: TObject);
    procedure ed_NMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    procedure CDSet_GBRETIRT_Open_Porcedure(ID,ADJMT_DT : String);
    procedure CDSet_GBRETMIT_Open_Porcedure(ID,ADJMT_DT : String);
  public
    { Public declarations }
    ADJMT_DT : String;
  end;

var
  GB6990S: TGB6990S;

implementation

uses GBDMT, mUtils, GB6991T, GASPLHT;

{$R *.DFM}

procedure TGB6990S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6990S := nil;
  Action := caFree;
end;

procedure TGB6990S.bbt_CloseClick(Sender: TObject);
begin
  GB6990S.Close;
end;

procedure TGB6990S.bbt_QueryClick(Sender: TObject);
begin
  if Length(ed_ID.Text) <> 5 then
  begin
    ShowMessage('개인번호를 제대로 입력하여 주십시요!');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    exit;
  end;

  {퇴직내역 가져오기}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 퇴직내역테이블을 조회한다.                          |
//#|                        퇴직금 지급 명세서 레포트에서 필요                  |
//#|      Relational Table: GBRETIRT, GBRETMIT, GBYRADJT, GBSALBCT, GBRETNPT    |
//#+----------------------------------------------------------------------------+
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

            with CDSet1 do
            begin
               Sql.Clear;
               Sql.Add('  SELECT    A.ID		        /*개인번호*/			  ID,               ');
               Sql.Add('  		      B.RET_DT		    /*퇴직일자*/			  RET_DT,           ');
               Sql.Add('  		      A.ADJMT_DT	    /*작업일자*/			  ADJMT_DT,         ');
               Sql.Add('  		      A.MID_RET_DT	  /*중간퇴직일자*/		MID_RET_DT,       ');
               Sql.Add('  		      A.JOBTYPE_CD	  /*직종코드*/			  JOBTYPE_CD,       ');
               Sql.Add('  		      A.NM			      /*성명*/				    NM,               ');
               Sql.Add('  		      A.SSN		        /*주민등록번호*/		SSN,              ');
               Sql.Add('  		      A.JOBTYPE1_CD	  /*직종구분*/			  JOBTYPE1_CD,      ');
               Sql.Add('  		      A.POSRK_CD	    /*직급코드*/			  POSRK_CD,         ');
               Sql.Add('  		      A.COST_UNT_CD	  /*책임회계단위코드*/	COST_UNT_CD,      ');
               Sql.Add('  		      A.CU_DUTY_CD	  /*현재직책코드*/		CU_DUTY_CD,       ');
               Sql.Add('  		      A.PYSTEP		    /*호봉*/				    PYSTEP,           ');
               Sql.Add('  		      A.IN_HOSPI_DT	  /*입사일자*/			  IN_HOSPI_DT,       ');
               Sql.Add('  		      A.TELEPHONE	    /*연락처전화번호*/	TELEPHONE,         ');
               Sql.Add('  		      B.ADDR		      /*주소*/				    ADDR,              ');
               Sql.Add('  		      A.RET_RSN		    /*퇴직사유*/			  RET_RSN,           ');
               Sql.Add('  		      B.RINSU_NO	    /*단체퇴직보험번호*/	RINSU_NO,          ');
               Sql.Add('  		      C.RET_PNO		    /*퇴직연금번호*/		RET_PNO,           ');
               Sql.Add('  		      B.PY_BOOK_1	    /*계좌번호*/			  PY_BOOK_1,         ');
               Sql.Add('  		      A.T_WK_DAYS	    /*총근무일수*/			T_WK_DAYS,         ');
               Sql.Add('  		      A.RET_ALW		    /*퇴직수당*/			  RET_ALW,           ');
               Sql.Add('  		      A.RET_INCM_D	  /*퇴직소득공제*/		RET_INCM_D,        ');
               Sql.Add('  		      A.RET_INCM_T	  /*퇴직소득과세표준*/	RET_INCM_T,        ');
               Sql.Add('  		      A.AVR_TAXST	    /*평균과세표준*/		AVR_TAXST,         ');
               Sql.Add('  		      A.EXP_WORKAT	  /*연평균산출세액*/	EXP_WORKAT,        ');
               Sql.Add('  		      A.COMPUT_TAX	  /*산출세액*/			  COMPUT_TAX,        ');
               Sql.Add('  		      A.TAXD		      /*세액공제*/			  TAXD,              ');
               Sql.Add('  		      A.GATAX		      /*갑근세*/			    GATAX,             ');
               Sql.Add('  		      A.RES_TAX		    /*주민세*/			    RES_TAX,           ');
               Sql.Add('  		      A.DB_MON_CNT	  /*감액월수*/			  DB_MON_CNT,        ');
               Sql.Add('  		      A.PA_MON_CNT	  /*파견월수*/			  PA_MON_CNT,        ');
               Sql.Add('  		      A.ACCU_MON	    /*누적월수*/			  ACCU_MON,          ');
               Sql.Add('  		      A.ACCU_YR		    /*누적년수*/			  ACCU_YR,           ');
               Sql.Add('  		      A.RETMN_APP	    /*퇴직금적용율*/		RETMN_APP,         ');
               Sql.Add('  		      A.YEAR_YN		    /*잔여개월을 1년으로*/	YEAR_YN,           ');
               Sql.Add('  		      A.HRET_YN		    /*명예퇴직여부*/		HRET_YN,           ');
               Sql.Add('  		      A.HRET_ALW	    /*명예퇴직수당*/		HRET_ALW,          ');
               Sql.Add('  		      A.RINSU_MONY	  /*퇴직연금보험금*/	RINSU_MONY,        ');
               Sql.Add('  		      A.YMVAC		      /*년월차*/			    YMVAC,             ');
               Sql.Add('  		      A.AVR_SALARY	  /*평균임금*/			  AVR_SALARY,        ');
               Sql.Add('  		      A.RET_MONY	    /*퇴직금*/			    RET_MONY,          ');
               Sql.Add('  		      A.B_OTH_PY	    /*상여금별도지급*/	B_OTH_PY,          ');
               //Sql.Add('            /*휴일별도지급*/                                          ');
               Sql.Add('  		      CASE ( CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''            ');
               Sql.Add('  		                                WHEN ''4'' THEN ''Y''            ');
               Sql.Add('  		                                ELSE (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END) END ');
               Sql.Add('  		            ) WHEN ''Y'' THEN 0  ELSE A.HOLI_PY END 	HOLI_PY , ');
               //Sql.Add('            /*시간외별도지급*/                                        ');
               Sql.Add('  		      CASE (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''             ');
               Sql.Add('  		                               WHEN ''4'' THEN ''Y''         ');
               Sql.Add('  		                               ELSE  (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END) END ');
               Sql.Add('  		            ) WHEN ''Y'' THEN 0 ELSE A.OT_PY END        OT_PY,   ');
               //Sql.Add('            /*야간별도지급*/                                          ');
               Sql.Add('  		      CASE (CASE A.JOBTYPE1_CD WHEN ''3'' THEN ''Y''             ');
               Sql.Add('  		                               WHEN ''4'' THEN ''Y''             ');
               Sql.Add('  		                               ELSE  (CASE  A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END) END ');
               Sql.Add('  		            ) WHEN ''Y'' THEN 0 ELSE A.NGT_PY END       NGT_PY,   ');
               Sql.Add('  		      A.NPEN_BON	    /*국민연금퇴직전환금본원부담*/     NPEN_BON,');
               Sql.Add('  		      A.NPEN_PA		    /*국민연금퇴직전환금파견부담*/	NPEN_PA,  ');
               Sql.Add('  		      A.MEAL_SPRT_RET /*급식비 환입*/		  MEAL_SPRT_RET,      ');
               Sql.Add('  		      A.TRAF_SPRT_RET /*교통비 환입*/		  TRAF_SPRT_RET,      ');
               Sql.Add('  		      A.NOREST_RET	  /*월차수당 환입*/		NOREST_RET,         ');
               Sql.Add('  		      A.CAREINS_MN	  /*의료보험료*/			CAREINS_MN,         ');
               Sql.Add('  		      A.PY_RET		    /*급여 환입*/			  PY_RET,             ');
               Sql.Add('  		      A.TAX_RET		    /*세액공제(환입)*/	TAX_RET,            ');
               Sql.Add('  		      A.CREDIT_ATTMONY	/*채권압류금*/		CREDIT_ATTMONY,     ');
               Sql.Add('  		      A.EMP_INS		    /*고용보험료*/			EMP_INS,            ');
               Sql.Add('  		      A.NORMAL_SAL	  /*통상임금*/			  NORMAL_SAL,         ');
               Sql.Add('  		      A.REAL_RET_MN - A.CREDIT_ATTMONY /*퇴직금실입금액*/ REAL_RET_MN, ');
               Sql.Add('  		      A.RPT_MINUS_MONY	/*감액금액*/			RPT_MINUS_MONY,');
               Sql.Add('  		      A.RPT_BORA_RET_MONY	/*보라매부담 퇴직금*/		RPT_BORA_RET_MONY, ');
               Sql.Add('  		      A.RPT_BORA_HRET_ALW	/*보라매부담 명예퇴직수당*/	RPT_BORA_HRET_ALW, ');
               Sql.Add('  		      A.RPT_BORA_RET_ALW	/*보라매부담 퇴직수당*/		RPT_BORA_RET_ALW,  ');
               //Sql.Add('  					/*퇴직충당금*/                              ');
               Sql.Add('  		      ((A.RET_MONY + A.HRET_ALW + A.RET_ALW) -                   ');
               Sql.Add('  		       (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_ALW))	RET_MN_DEV, ');
               //Sql.Add('  					/*보라매부담금*/                            ');
               Sql.Add('  		      (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_ALW)	BORA_RET_MN, ');
               //Sql.Add('  					/*총퇴직급여액*/                               ');
               Sql.Add('  		      (A.RET_MONY + A.HRET_ALW + A.RET_ALW)			RET_MN_TOT, ');
               //Sql.Add('  					/*개인총지급액*/                               ');
               Sql.Add('  		      (A.RET_MONY + A.HRET_ALW + A.RET_ALW +                        ');
	             Sql.Add('  		        CASE (                                                      ');
	             Sql.Add('  		              CASE A.JOBTYPE1_CD WHEN	''3'' THEN  ''Y''  ');
			         Sql.Add('  			                               WHEN	''4'' THEN  ''Y''    ');
               Sql.Add('  			            ELSE (CASE A.GB WHEN ''2'' THEN ''Y'' ELSE ''N'' END) END ) ');
		           Sql.Add('  		        WHEN  ''Y'' THEN 0 ELSE A.HOLI_PY + A.OT_PY + A.NGT_PY END  ');
	             Sql.Add('  		        + A.YMVAC + A.B_OTH_PY )	   RET_MN_TOT2,  ');
               //Sql.Add('            /*공제총액*/                                                       ');
               Sql.Add('  		      (A.GATAX + A.RES_TAX + A.NPEN_BON + A.NPEN_PA + A.CAREINS_MN +      ');
               Sql.Add('  		       A.EMP_INS + A.TAX_RET + A.PY_RET + A.NOREST_RET + A.MEAL_SPRT_RET + ');
               Sql.Add('  		       A.TRAF_SPRT_RET + A.CREDIT_ATTMONY + A.RINSU_MONY)			MINUS_MN_TOT, ');
               Sql.Add('  		       A.EDIT_DT		  /*수정일*/				EDIT_DT,           ');
               Sql.Add('  		       A.EDIT_ID								EDIT_ID            ');
               Sql.Add('   FROM GBSALBCT B, GBRETNPT C, (                                          ');
               //Sql.Add('  	/*퇴직내역*/                                                        ');
               Sql.Add('  	SELECT A.*,B.ADDR  ADDR                                              ');
               Sql.Add('  	  FROM (                                                             ');
               //Sql.Add('  		/*중간정산 내역*/                                              ');
               Sql.Add('  		  SELECT  ''2''	GB, ID, MID_RET_DT	RET_DT, ADJMT_DT, MID_RET_DT, JOBTYPE_CD, ');
               Sql.Add('  				NM, SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD, CU_DUTY_CD, PYSTEP,        ');
               Sql.Add('  				IN_HOSPI_DT, TELEPHONE, ADDR	, RET_RSN, T_WK_DAYS, RET_ALW,     ');
               Sql.Add('  				RET_INCM_D, RET_INCM_T, AVR_TAXST, EXP_WORKAT, COMPUT_TAX, TAXD, GATAX, ');
               Sql.Add('  				RES_TAX, DB_MON_CNT, PA_MON_CNT, ACCU_MON, ACCU_YR, RETMN_APP, ''''	YEAR_YN, ');
               Sql.Add('  			     ''''	 HRET_YN, 0 HRET_ALW, RINSU_MONY, YMVAC, AVR_SALARY, RET_MONY, B_OTH_PY,  ');
               Sql.Add('  				HOLI_PY, OT_PY, NGT_PY, NPEN_BON, NPEN_PA, MEAL_SPRT_RET, TRAF_SPRT_RET, NOREST_RET, ');
               Sql.Add('  				CAREINS_MN, PY_RET, TAX_RET, CREDIT_ATTMONY, EMP_INS, NORMAL_SAL, REAL_RET_MN, RPT_ACCU_MON,    ');
               Sql.Add('  				RPT_ACCU_YR, RPT_MON_MONY, RPT_MINUS_MONY, 0	RPT_96_TERM, 0	 RPT_HRET_RMD_MON, RPT_RET_ALW_APP, ');
               Sql.Add('  				RPT_BORA_RET_MONY, RPT_BORA_RET_ALW, 0	 RPT_BORA_HRET_ALW, EDIT_DT, EDIT_ID,                    ');
               Sql.Add('  				'''' SPC_YN,0 RET_MONY1,0 RET_ALW1,0 SPC_MONY,'''' MID_RET_DT2,0 ACCU_RET_M1_YR,0 ACCU_RET_M1_MON,  ');
               Sql.Add('  				0 ACCU_RET_M2_YR,0 ACCU_RET_M2_MON,0 ACCU_RET_M3_YR,0 ACCU_RET_M3_MON,0 RETNOT_ALW ');
               Sql.Add('  		   FROM  GBRETMIT                                            ');
               Sql.Add('  		  WHERE  ''2'' = ISNULL(' + '''' + IntToStr(rg_GB.ItemIndex + 1) + ''',''2'') ');
               Sql.Add('  		    AND  ID    = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)  ');
               if Trim(ADJMT_DT) <> '' then
                Sql.Add('  		    AND  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''      ')
               else
                Sql.Add('  		    AND MID_RET_DT = (SELECT MAX(MID_RET_DT) FROM GBRETMIT WHERE ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID))  ');
               Sql.Add('  		  UNION                                                      ');
               //Sql.Add('  		  /*퇴직내역*/                                               ');
               Sql.Add('  		  SELECT ''1''	 GB, GBRETIRT.* FROM  GBRETIRT                ');
               Sql.Add('  		  WHERE  ''1''  = ISNULL(' + '''' + Trim(IntToStr(rg_GB.ItemIndex + 1)) + ''',''1'') ');
               if Trim(ADJMT_DT) <> '' then
               begin
                  Sql.Add('  		    AND  ID     = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)   ');
                  Sql.Add('  		    AND  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' )  A,             ');
               end
               else
               begin
                Sql.Add('  		    AND  ID     = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID) ) A,  ');
               end;
               //Sql.Add('  		( /*연말정산 주소*/                                          ');
               Sql.Add('  		 (  SELECT DISTINCT ID, RTRIM(ADDR2)||'' ''||      ');
               Sql.Add('  			     RTRIM(ADDR)		ADDR       ');
               Sql.Add('  		    FROM GBYRADJT                                              ');
               Sql.Add('  		    WHERE ID  = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID) ) B ');
               Sql.Add('  	 WHERE A.ID = B.ID ) A  ');
               Sql.Add('  WHERE A.ID *= B.ID        ');
               Sql.Add('    AND A.ID *= C.ID        ');
               memo1.text := '';
               memo1.text := Sql.Text;
               Open;
            end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

  if CDSet1.RecordCount < 1 Then
  begin
    ShowMessage('퇴직 내역이 없습니다!');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    exit;
  end;

end;

procedure TGB6990S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
  begin
    if Length(ed_ID.Text) = 0 then
      SelectNext(ActiveControl as TWinControl, True, True)
    else
      bbt_QueryClick(Sender);
  end
end;

procedure TGB6990S.ed_IDChange(Sender: TObject);
begin
  CDSet1.Active := False;
end;

procedure TGB6990S.ed_NMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
  begin
    if Length(ed_NM.Text) = 0 Then
      Exit;
    {성명조회 Form 실행}
    GB6991S := TGB6991S.Create(Application);
    with GB6991S do
    begin
         with CDSet1 do
         begin
               Sql.Clear;
               Sql.Add(' SELECT    /*구분*/			GB,  ');
               Sql.Add(' 	     /*개인번호*/		ID,            ');
               Sql.Add(' 	     /*퇴직일자*/		RET_DT,        ');
               Sql.Add(' 	     /*작업일자*/		ADJMT_DT,      ');
               Sql.Add(' 	     /*직종코드*/		JOBTYPE_CD,    ');
               Sql.Add(' 	     /*성명*/			NM,            ');
               Sql.Add(' 	     /*직종구분*/		JOBTYPE1_CD,   ');
               Sql.Add(' 	     /*책임회계단위코드*/COST_UNT_CD    ');
               Sql.Add('   FROM                                       ');
               Sql.Add(' 	(/*퇴직내역 Table*/                     ');
               Sql.Add(' 	 SELECT  ''정규''	GB, ID,RET_DT,ADJMT_DT,JOBTYPE_CD,NM,JOBTYPE1_CD,COST_UNT_CD FROM GBRETIRT ');
               Sql.Add('   	WHERE NM LIKE ''%' + Trim(ed_NM.Text) + '%'' ');
               Sql.Add(' 	 UNION                             ');
               Sql.Add(' 	/*중간정산 Table*/                 ');
               Sql.Add(' 	 SELECT ''중간''	GB, ID, MID_RET_DT, ADJMT_DT, JOBTYPE_CD, NM,JOBTYPE1_CD,COST_UNT_CD FROM GBRETMIT  ');
               Sql.Add(' 	 WHERE NM LIKE ''%' + Trim(ed_NM.Text) + '%'') A  ');
               Sql.Add('  ORDER BY NM, ADJMT_DT                       ');
               GB6990S.Memo1.Text := Sql.Text;
               Open;
         end;
      if CDSet1.RecordCount < 1 Then
      begin
        Screen.Cursor := crArrow;
        ShowMessage('자료가 없습니다');
        ed_NM.SelectAll;
        ed_NM.SetFocus;
        exit;
      end;
    end;
    GB6991S.ShowModal;
    if Length(ed_ID.Text) = 5 Then
      bbt_QueryClick(Sender);

    ed_NM.SelectAll;
    ed_NM.SetFocus;
  end;
end;

procedure TGB6990S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;


procedure TGB6990S.CDSet_GBRETIRT_Open_Porcedure(ID,ADJMT_DT : String);
begin
 Try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      with CDSet1 do
      begin
        Close;
        Sql.Clear;
        Sql.Add(' SELECT * FROM GBRETIRT A,GBSALBCT B, GBRETNPT C ');
        Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
        Sql.Add('   AND A.ID *= B.ID                   ');
        Sql.Add('   AND A.ID *= C.ID                   ');
        Open;
      end;
 Finally
      GASPLHS.Hide;
      GASPLHS.Free;
 end;
end;

procedure TGB6990S.CDSet_GBRETMIT_Open_Porcedure(ID,ADJMT_DT : String);
begin
 Try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      with CDSet1 do
      begin
        Close;
        Sql.Clear;
        Sql.Add(' SELECT * FROM GBRETIRT A,GBSALBCT B, GBRETNPT C ');
        Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
        Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
        Sql.Add('   AND A.ID *= B.ID                   ');
        Sql.Add('   AND A.ID *= C.ID                   ');
        Open;
      end;
 Finally
      GASPLHS.Hide;
      GASPLHS.Free;
 end;
end;


procedure TGB6990S.FormShow(Sender: TObject);
begin
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB6990S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

end.
