unit gbyradjt_cls;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   BaseGrid, AdvGrid, ADODB, Variants;

type
   HPGBYRADJMT = class { 기본사항 }
      sID: Variant; //* 개인번호  */
      sADJMT_DT: Variant; //* 정산일자 */
      sJOBTYPE_CD: Variant; //* 직종코드 */
      sNM: Variant; //* 성명 */
      sSSN: Variant; //* 주민등록번호 */
      sJOBTYPE1_CD: Variant; //* 직종 분류 */
      sPOSRK_CD: Variant; //* 직급 코드 */
      sPYSTEP: Variant; //* 호봉 */
      sCOST_UNT_CD: Variant; //* 근무부서 */
      sADDR_ZIP: Variant; //* 우편번호 */
      sADDR: Variant; //* 주소 */
      sIN_HOSPI_DT: Variant; //* 입사일자 */
      sHOUSE_CHK: Integer; //세대주
      sWOMAN_CHK: Integer; //부녀자공제
      sMATE_CHK: Integer; //배우자공제
      sOTHER_CHK: Integer; //다른소득자
      sTOGETHER: Integer; //맞벌이
      sMATE_VAL: Integer; //배우자공제인원수
      sSPSE_VAL: Integer; //부양가족수
      sOLD60_VAL: Integer; //경로(60)
      sOLD70_VAL: Integer; //경로(70)
      sSPRT_VAL: Integer; //장애
      sCHILD_VAL: Integer; //자녀양육 인원수

      sGUI_FDT: Variant; //* 귀속년도 시작일자 */
      sGUI_TDT: Variant; //* 쉬속년도 종료일자 */
      sGDI_FDT: Variant; //* 감면기간 시작일자 */
      sGDI_TDT: Variant; //* 감면기간 종료일자 */

      sNOW_P_SUM: Variant; //* 현근무지 급여 총액 */
      sNOW_B_SUM: Variant; //* 현근무지 상여 총액 */
      sNOW_PB_SUM: Variant; //* 현근무지 인정상여 총액 */

      sPRE_COMPNM1: Variant; //* 종전근무지명 */
      sPRE_COMPNO1: Variant; //* 종전근무지등록번호*/
      sPRE_P_SUM1: Variant; //* 종전근무지 급여 총액 */
      sPRE_B_SUM1: Variant; //* 종전근무지 상여 총액 */
      sPRE_PB_SUM1: Variant; //* 종전근무지 인정상여 총액 */
      sPRE_COMPNM2: Variant; //* 종전근무지명 */
      sPRE_COMPNO2: Variant; //* 종전근무지등록번호*/
      sPRE_P_SUM2: Variant; //* 종전근무지 급여 총액 */
      sPRE_B_SUM2: Variant; //* 종전근무지 상여 총액 */
      sPRE_PB_SUM2: Variant; //* 종전근무지 인정상여 총액 */

      sNAP_P_SUM2: Variant; //* 납세조합 급여 총액 */
      sNAP_B_SUM2: Variant; //* 납세조합 상여 총액 */
      sNAP_PB_SUM2: Variant; //* 납세조합 인정상여 총액 */
      sOUT_P_SUM: Variant; //* 국외근로 */
      sNGT_P_SUM: Variant; //* 야간근로수당 */
      sOTHER_TAX: Variant; //* 기타비과세 */
      sWK_P_SUM: Variant; //* 총급여 */
      sWKINCM_D: Variant; //* 근로소득공제 */
      sWKINCM: Variant; //* 근로소득금액 */
      sG_PERSON: Variant; //* 본인공제 */
      sG_MATE: Variant; //* 배우자공제 */
      sG_SPSE_AMT: Variant; //* 부양가족공제액 */
      sA_OLD_SAMT: Variant; //* 경로우대금액 */
      sA_SPRT_AMT: Variant; //* 장애금액 */
      sA_HUSEH: Variant; //* 부녀자 */
      sA_CHILD_AMT: Variant; //* 자녀양육 */
      sPRIME_AMT: Variant; //*  소수공제자추가 */
      sPENSI_AMT: Variant; //*  연금보험료공제 */
      sINSURE_AMT: Variant; //*  보험료공제 */
      sMEDI_AMT: Variant; //*  의료공제 */
      sEDUCA_AMT: Variant; //*  교육공제 */
      sHFUND_AMT: Variant; //*  주택자금공제 */
      sGIFT_AMT: Variant; //*  기부금공제 */
      sMARR_AMT: Variant; //*  결혼,이사,공제 */
      sA_NFT_AMT1: Variant; //*  공제 */
      sA_NFT_AMT2: Variant; //*  공제 */
      sA_NFT_AMT3: Variant; //*  공제 */
      sSTAND_TAX: Variant; //*  표준공제 */
      sDED_WKINCM: Variant; //*  차감소득공제 */
      sJP_INCOM_D: Variant; //*  개인연금저축소득공제 */
      sJS_INCOM_D: Variant; //*  연금저축소득공제 */
      sJT_INCOM_D: Variant; //*  투자조합출자등소득공제 */
      sJP_CARD_D: Variant; //*  신용카드소득공제 */
      sJP_COMP_D: Variant; //*  우리사주조합소득공제 */
      sJP_FORE_D: Variant; //*  외국인근로자소득공제 */
      sTS_INCOM_D: Variant; //*  종합소득과세표준 */
      sCALC_INCOM: Variant; //* 산출세액 */
      sINCOM_TAX: Variant; //* 소득세법 */
      sJ_INCOM_TAX: Variant; //* 조세특례 제한법 */
      sINCOM_TAX1: Variant; //*  */
      sINCOM_TAX2: Variant; //*  */
      sREMIT_TAX: Variant; //* 감면세액  */
      sWK_INCOM: Variant; //* 근로소득 */
      sJNAP_TAX: Variant; //* 납세조합공제 */
      sH_INCOM: Variant; //* 주택차입금 */
      sSTOCK_AMT: Variant; //* 장기증권 */
      sNAP_FORE: Variant; //* 외국납부 */
      sGOVE_GIFT: Variant; //* 기부정치 */
      sTAX_SUM: Variant; //* 세액공제계 */
      sCTAX_SUM: Variant; //* 결정세약 */
      sTAX_D1: Variant;
      sTAX_D2: Variant;
      sTAX_D3: Variant;
      sTAX_D4: Variant;
      sCALC_JITAX: Variant; ///* 결정소득세 48 = ( 소득결정세액  46 ) * 0.1  */
      sCALC_JSTAX: Variant; ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
      sCALC_JRTAX: Variant; //* 결정농어촌특별세    47   */

      sNOW_JITAX: Variant; ///* 결정소득세 48 = ( 소득결정세액  46 ) * 0.1  */
      sNOW_JSTAX: Variant; ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
      sNOW_JRTAX: Variant; //* 결정농어촌특별세    47   */

      sPRE_JITAX: Variant;
      sPRE_JSTAX: Variant;
      sPRE_JRTAX: Variant;

      sGAP_JITAX: Variant;
      sGAP_JSTAX: Variant;
      sGAP_JRTAX: Variant;
   end;

function GetFamilly_SchoolCode_return(sid, syear, assn: string): string;
function GetCard_Code_return(scodgubn, sccd: string): string;
function Comm_GetCard_Code_return(scodgubn, sccd: string): string;
function Grid_MaxRow_Return(ssGrid: TAdvStringGrid): Integer;
procedure clear_GBYRADJT_variables;

//노동조합비 합계금액 리턴....
function Calc_Gettradeunion_return(sid, FromDte,ToDte : string): Double;

function InsertIntoTable_GBYRADJT: Integer;
function UpdateTable_GBYRADJT(SID, SADJMT_DT: string): Integer;

function DeleteTable_GBYRADJT_INSUR(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_MEDI(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_EDUC(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_GIFT(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_HMOV(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_CARD(sID, sADJMT_YR: string): Integer;

function DeleteTable_GBYRADJT_INSUR_FAM(sID, sADJMT_YR, sSSN: string): Integer;
function DeleteTable_GBYRADJT_MEDI_FAM(sID, sADJMT_YR, sSSN: string): Integer;
function DeleteTable_GBYRADJT_EDUC_FAM(sID, sADJMT_YR, sSSN: string): Integer;
function DeleteTable_GBYRADJT_HMOV_FAM(sID, sADJMT_YR, sSSN: string): Integer;
function DeleteTable_GBYRADJT_CARD_FAM(sID, sADJMT_YR, sSSN: string): Integer;

function DeleteTable_GBYRADJT_HFUND(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_PEMP(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_FUND(sID, sADJMT_YR: string): Integer;
function DeleteTable_GBYRADJT_COMP(sID, sADJMT_YR: string): Integer;

function Insert_gbyradjmt_01(sid, sYear, sValue, smate, sspse, sold60, sold70,
   ssprt, schild, schild_add, childbirth, saddr_zip, saddr1, saddr2, phone1, phone2, phone3, phone4: string): Integer;

function Open_gbbfwkpt_Select01(
   r_id: string;
   a_Year: string;
   var aPRWRK_SEQ: Variant;
   var aPRWRK_CD: Variant;
   var aBUISNO: Variant;
   var aCO_NM: Variant;
   var aJOBTYPE_CD: Variant;
   var aNM: Variant;
   var aSSN: Variant;
   var aJOBTYPE1_CD: Variant;
   var aPOSRK_CD: Variant;
   var aNEW_PYSTEP: Variant;
   var aOLD_PYSTEP: Variant;
   var aCU_DUTY_CD: Variant;
   var aCOST_UNT_CD: Variant;
   var aIN_HOSPI_DT: Variant;
   var aPY_SUM: Variant;
   var aBNS_SUM: Variant;
   var aINSMONY: Variant;
   var aCARE_MONY: Variant;
   var aEDU_MONY: Variant;
   var aNEEDMNY1: Variant;
   var aNEEDMNY2: Variant;
   var aWKINCM: Variant;
   var aFND_OUTGO: Variant;
   var aHOUSE_FND: Variant;
   var aSSVING: Variant;
   var aPENS_SVG: Variant;
   var aTAX_D_1: Variant;
   var aTAX_D_2: Variant;
   var aINCOM_TAX: Variant;
   var aRESID_TAX: Variant;
   var aSPARE_1: Variant;
   var aSPARE_2: Variant;
   var aSPARE_3: Variant;
   var aSPARE_4: Variant;
   var aDE_NPEN_MONY: Variant;
   var aDE_CAREINS_MN: Variant;
   var aDE_EMP_INS: Variant;
   var aBNS_SUM2: Variant;
   var aEMPINS_MN: Variant): Integer;

function Open_gbyradjt_pemp_Select01(
   r_id: string;
   a_Year: string;
   var aEMP_SAV1: Variant;
   var aEMP_SAV2: Variant;
   var aEMP_SAV3: Variant;
   var aEMP_ESA1: Variant;
   var aEMP_ESA2: Variant;
   var aEMP_ESA3: Variant;
   var aEMP_INV1: Variant;
   var aEMP_INV2: Variant;
   var aEMP_INV3: Variant;
   var aEMP_HPAN: Variant;
   var aEMP_LEMP: Variant;
   var aEMP_LMPE: Variant;
   var aGUBN_CLS: Variant;
   var aEMP_RET1: Variant;
   var aEMP_RET2: Variant;
   var aEMP_RET3: Variant;
   var aREPORT_YN: Variant): Integer;

function Open_gbyradjt_fund_Select01(
   r_id: string;
   a_Year: string;
   var aFUND_SAV1: Variant;
   var aFUND_SAV2: Variant;
   var aFUND_SAV3: Variant;
   var aREPORT_YN: Variant): Integer;

function Set_Table_gbyradjt_pemp(
   sid: string;
   syear: string;
   var aEMP_SAV1: Variant;
   var aEMP_SAV2: Variant;
   var aEMP_SAV3: Variant;
   var aEMP_ESA1: Variant;
   var aEMP_ESA2: Variant;
   var aEMP_ESA3: Variant;
   var aEMP_INV1: Variant;
   var aEMP_INV2: Variant;
   var aEMP_INV3: Variant;
   var aEMP_HPAN: Variant;
   var aEMP_LEMP: Variant;
   var aEMP_LMPE: Variant;
   var aGBN_CLS: Variant;
   var aEMP_RET1: Variant;
   var aEMP_RET2: Variant;
   var aEMP_RET3: Variant;
   var aREPORT_YN: Variant): Integer;

function Set_Table_gbyradjt_fund(
   sid: string;
   syear: string;
   var aFUND_SAV1: Variant;
   var aFUND_SAV2: Variant;
   var aFUND_SAV3: Variant;
   var aREPORT_YN: Variant): Integer;

function Open_gbyradjt_card_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aadjmt_amt: Variant;
   var aadjmt_damt: Variant;
   var aadjmt_oamt: Variant;
   var acard_cls: Variant;
   var areport_yn: Variant): Integer;

function Open_gbyradjt_hfund_Select01(
   r_id: string;
   a_Year: string;
   var aSTOC_INST1: Variant;
   var aSTOC_INST2: Variant;
   var aSTOC_INST3: Variant;
   var aSTOC_SAVE1: Variant;
   var aSTOC_SAVE2: Variant;
   var aSTOC_SAVE3: Variant;
   var aSTOC_HSAV1: Variant;
   var aSTOC_HSAV2: Variant;
   var aSTOC_HSAV3: Variant;
   var aSTOC_HLSA1: Variant;
   var aSTOC_HLSA2: Variant;
   var aSTOC_HLSA3: Variant;
   var aSTOC_HLNT1: Variant;
   var aSTOC_HLNT2: Variant;
   var aSTOC_HLNT3: Variant;
   var aSTOC_LLNT1: Variant;
   var aSTOC_LLNT2: Variant;
   var aSTOC_LLNT3: Variant;
   var aSTOC_LNT11: Variant;
   var aSTOC_LNT12: Variant;
   var aSTOC_LNT13: Variant;
   var aSTOC_LNT21: Variant;
   var aSTOC_LNT22: Variant;
   var aSTOC_LNT23: Variant;
   var aGBN_CLS: Variant;
   var aREPORT_YN: Variant): Integer;

function Set_Table_gbyradjt_hfund(
   sid: string;
   syear: string;
   var aSTOC_INST1: Variant;
   var aSTOC_INST2: Variant;
   var aSTOC_INST3: Variant;
   var aSTOC_SAVE1: Variant;
   var aSTOC_SAVE2: Variant;
   var aSTOC_SAVE3: Variant;
   var aSTOC_HSAV1: Variant;
   var aSTOC_HSAV2: Variant;
   var aSTOC_HSAV3: Variant;
   var aSTOC_HLSA1: Variant;
   var aSTOC_HLSA2: Variant;
   var aSTOC_HLSA3: Variant;
   var aSTOC_HLNT1: Variant;
   var aSTOC_HLNT2: Variant;
   var aSTOC_HLNT3: Variant;
   var aSTOC_LLNT1: Variant;
   var aSTOC_LLNT2: Variant;
   var aSTOC_LLNT3: Variant;
   var aSTOC_LNT11: Variant;
   var aSTOC_LNT12: Variant;
   var aSTOC_LNT13: Variant;
   var aSTOC_LNT21: Variant;
   var aSTOC_LNT22: Variant;
   var aSTOC_LNT23: Variant;
   var aGBN_CLS: Variant;
   var aREPORT_YN: Variant): Integer;

function Open_gbyradjt_hmov_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aadjmt_mqty: Variant;
   var aadjmt_hqty: Variant;
   var aadjmt_dqty: Variant): Integer;

function Set_Table_gbyradjt_card(
   rowcnt: integer;
   nseq: Integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var sadjmt_amt: Variant;
   var sadjmt_damt: Variant;
   var sadjmt_oamt: Variant;   
   var scard_cls: Variant;
   var sreport: Variant): Integer;

function Set_Table_gbyradjt_hmov(
   rowcnt: integer;
   nseq: Integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var sadjmt_mqty: Variant;
   var sadjmt_hqty: Variant;
   var sadjmt_dqty: Variant): Integer;

function Open_gbyradjt_gift_Select01(
   r_id: string;
   a_Year: string;
   var aADJ_AMT: Variant;
   var aGIFT_ID: Variant;
   var aGIFT_NM: Variant;
   var aGIFT_DATE: Variant;
   var aGIFT_CLS: Variant;
   var aREPORT_YN: Variant;
   var aRECEIPT_NO: Variant;
   var aFAMLY_CD     : Variant;
   var aFAMLY_NM     : Variant;
   var aSSN          : Variant;
   var aDONATIN_CONT : Variant   ): Integer;

function Set_Table_gbyradjt_gift(
   rowcnt: integer;
   sid: string;
   syear: string;
   var sadj_amt: Variant;
   var sgift_id: Variant;
   var sgift_nm: Variant;
   var sgift_date: Variant;
   var sgift_cls: Variant;
   var sgift_rpt: Variant;
   var sgift_rcp: Variant;
   var sgift_FAMLY_CD      : Variant;
   var sgift_FAMLY_NM      : Variant;
   var sgift_SSN           : Variant;
   var sgift_DONATIN_CONT  : Variant   ): Integer;

function Open_gbyradjt_educ_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aADJ_AMT: Variant;
   var aEDU_CLS: Variant;
   var aREPORT_YN: Variant): Integer;

function Set_Table_gbyradjt_educ(
   rowcnt: integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var samt: Variant;
   var scls: Variant;
   var sreport: Variant): Integer;

function Open_gbyradjt_insur_Select01(
   r_id: string;
   a_Year: string;
   var a_SSN: Variant;
   var a_NM: Variant;
   var a_ADJ_AMT: Variant;
   var a_DIS_CLS: Variant;
   var a_REPORT_YN: Variant): Integer;

function Open_gbyradjt_medi_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aCOMP_ID: Variant;
   var aCOMP_NM: Variant;
   var aADJ_AMT: Variant;   
   var aMEDI_NM: Variant;
   var aGBN_CLS: Variant;
   var aADJMT_SEQ: Variant;
   var aREPORT_YN: Variant;
  var aPROOF_CD :Variant): Integer;

function Open_gbyradjt_comp_Select01(
   r_id: string;
   a_Year: string;
   var acomp_nm: Variant;
   var acomp_no: Variant;
   var apy_t_sum: Variant;
   var abns_sum: Variant;
   var as_bns_sum: Variant;
   var aotax_sum: Variant;
   var apens_sum: Variant;
   var ahelt_sum: Variant;
   var aempy_sum: Variant;
   var agive_sum: Variant;
   var aitax_sum: Variant;
   var aitax_d_sum: Variant;
   ///2010.01.22 종전근무시작일,종전근무종료일   -start
   var a_STDT     : Variant;
   var a_EDT      : Variant): Integer;
   ///2010.01.22 종전근무시작일,종전근무종료일   -end

function Set_Table_gbyradjt_comp(
   rowcnt: integer;
   nseq: Integer;
   sid: string;
   syear: string;
   var acomp_nm: Variant;
   var acomp_no: Variant;
   var apy_t_sum: Variant;
   var abns_sum: Variant;
   var as_bns_sum: Variant;
   var aotax_sum: Variant;
   var apens_sum: Variant;
   var ahelt_sum: Variant;
   var aempy_sum: Variant;
   var agive_sum: Variant;
   var aitax_sum: Variant;
   var aitax_d_sum: Variant;
   ///2010.01.22 종전근무시작일,종전근무종료일   -start
   var a_STDT     : Variant;
   var a_EDT      : Variant): Integer;
   ///2010.01.22 종전근무시작일,종전근무종료일   -end

function Set_Table_gbyradjt_insur(
   rowcnt: integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var samt: Variant;
   var scls: Variant;
   var sreport: Variant): Integer;

function Set_Table_gbyradjt_medi(
   rowcnt: integer;
   r_Seq: Integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var scomp_id: Variant;
   var scomp_nm: Variant;
   var sadj_amt: Variant;
   var smedi_nm: Variant;
   var sgbn_cls: Variant;
   var sadj_seq: Variant;
   var sreport: Variant;
///2009.12 의료기관증빙코드 추가-start
   var sPROOF_CD :Variant): Integer;
///2009.12 의료기관증빙코드 추가-end
function Set_dta_gbyradjt_Famlly_Insert01(
   rowcnt: integer;
   sid: string;
   syear: string;
   var iSSN: Variant;
   var iNM: Variant;
   var iFAMLY_CD: Variant;
   var iSPRT_YN: Variant;
   var iOLD_SPRT1_YN: Variant;
   var iOLD_SPRT2_YN: Variant;
   var iCRIPPLE_YN: Variant;
   var iCHILD_YN: Variant;
   var iCHILDBIRTH_YN: Variant;
   var iVLIFE_YN: Variant;
   var iVMEDI_YN: Variant;
   var iVSTUD_YN: Variant;
   var iVSCHD_CD: Variant;
   var iVCARD_YN: Variant;
   var iVMERD_YN: Variant;
   var iVHOME_YN: Variant;
   var iVDEAD_YN: Variant): Integer;

function Delete_gbyradjt_id(sid: string; syear: string): Integer;

function MaxRecord_seq_Return(aTable, sid, syear: string): Integer;

function Select_DeptCode_Return(
   var Dept_cd: Variant;
   var Dept_nm: Variant): Integer;

function Select_gbyradjt_Person_List(
   ayear: string;
   adept_cd: string;
   ajobtype: string;
   sid: string;
   var aid: Variant;
   var anm: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant;
   var apy_step: Variant;
   var apy_t_sum: Variant;
   var abns: Variant;
   var anetincom: Variant;
   var agatax_c: Variant;
   var ares_tax: Variant): Integer;

{기초 겸직교수 자료}
function Select_Professor_List(
   adept_cd: string;
   var aid: Variant;
   var anm: Variant;
   var assn: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant): Integer;

function Insert_gbyradjmt_Professor(adjmt_dt, aid, wid: string): Integer;

var
   PGBYRADJMT: HPGBYRADJMT; // 연말정산자료

implementation

uses GBYRADJT, GBDMT, mUtils;

function Select_DeptCode_Return(
   var Dept_cd: Variant;
   var Dept_nm: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT DEPT_CD,DEPT_NM  FROM  CCDEPART ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND GA_YN <> '''' ');
         Sql.Add(' ORDER BY DEPT_NM ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, Dept_cd);
            Value_Insert(AQuery, 1, Dept_nm);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

///*----------------------------------------------------------------------------*
// *    연말정산에 사용되는 변수를 모두지운다                                   *
// *----------------------------------------------------------------------------*/

procedure clear_GBYRADJT_variables;
begin
   tad_ID := ''; //* 개인번호                     */
   tad_ADJMT_DT := ''; //* 정산일자                     */
   tad_JOBTYPE_CD := ''; //* 직종코드                     */
   tad_NM := ''; //* 성명                         */
   tad_SSN := ''; //* 주민등록번호                 */
   tad_JOBTYPE1_CD := ''; //* 직종구분                     */
   tad_POSRK_CD := ''; //* 직급코드                     */
   tad_NEW_PYSTEP := ''; //* 최신호봉                     */
   tad_OLD_PYSTEP := ''; //* 구호봉                       */
   tad_CU_DUTY_CD := ''; //* 현재직책코드                 */
   tad_COST_UNT_CD := ''; //* 책임회계단위코드             */
   tad_ADDR_ZIP := ''; //* 주소우편번호                 */
   tad_ADDR2 := ''; //* 주소시구동                   */
   tad_ADDR := ''; //* 주소번지                     */
   tad_IN_HOSPI_DT := ''; //* 입사일자                     */
   tad_SPSE := ''; //* 배우자                       */
   tad_DTAX_SPRT := 0; //* 세공제부양가족               */
   tad_SPRT := 0; //* 부양가족                     */
   tad_ROLD_SPRT := 0; //* 경로부양 70세이하            */
   tad_ROLD_SPRT2 := 0; //* 경로부양 70세이상            */
   tad_CRIPPLE := 0; //* 장애자                       */
   tad_F_HUSEH := ''; //* 여자세대주                   */
   tad_BRNGUP := ''; //* 자녀양육                     */
   tad_WOMAN_D_CLS := ''; //* 부녀자공제                   */
   tad_SPARE_1 := 0; //* 예비1                        */
   tad_SPARE_2 := 0; //* 예비2                        */
   tad_NOW_PY_SUM := 0; //* 현근무지급여총액          1  */
   tad_NOW_B_SUM := 0; //* 현근무지상여총액          2  */
   tad_PRE_PY_SUM := 0; //* 전근무지급여총액          3  */
   tad_PRE_B_SUM := 0; //* 전근무지상여총액          4  */
   tad_PRE_PY_SUM1 := 0; //* 전근무지급여총액          5  */
   tad_PRE_B_SUM2 := 0; //* 전근무지상여총액          6  */
   tad_YMVAC_ALW := 0; //* 년월차및휴일수당          7  */
   tad_ATT_ALW := 0; //* 정근수당                  8  */
   tad_OTH_NTAX := 0; //* 기타비과세                9  */
   tad_WKINCM := 0; //* 근로소득                 10  */
   tad_INSMONY_D := 0; //* 보험료공제액             11  */
   tad_MEDMONY_D := 0; //* 의료비공제액             12  */
   tad_EDUMONY_D := 0; //* 교육비공제액             13  */
   tad_HOUSE_FUND := 0; //* 주택자금                 14  */
   tad_WKINCM_D := 0; //* 근로소득공제             15  */
   tad_OUTGO_D := 0; //* 기부금                   16  */
   tad_OUTGO2_D := 0; //* 정치기부금세액공제       16  */
   tad_SPARE2_D := 0; //* 경비예비2                17  */
   tad_WKINCM_MN := 0; //* 근로소득금액             18  */
   tad_SUM_ST_D := 0; //* 계표준공제               19  */
   tad_STD_D := 0; //* 계표준공제               19  */
   tad_SPACE := 0; //* 공란　                   20  */
   tad_BASE_D := 0; //* 기초공제                 21  */
   tad_SPSE_D := 0; //* 배우자공제               22  */
   tad_FAMILY_D := 0; //* 부양가족공제             23  */
   tad_HDC_D := 0; //* 장애자공제               24  */
   tad_SPACE2 := 0; //* 공란2                    25  */
   tad_SPACE3 := 0; //* 공란3                    26  */
   tad_ROLD_D := 0; //* 경로우대공제             27  */
   tad_WOMAN_D := 0; //* 부녀자공제               28  */
   tad_BRNGUP_D := 0; //* 자녀양육공제             29  */
   tad_RARE_D := 0; //* 소수공제                 30  */
   tad_PEN_SVG_D := 0; //* 연금저축소득공제         31  */
   tad_GAP_IC_MN := 0; //* 차감소득금액             32  */
   tad_TAXST_MN := 0; //* 과세표준금액             33  */
   tad_COMPUT_TAX := 0; //* 산출세액                 34  */
   tad_FR_PY_TAX := 0; //* 외국납부세액             35  */
   tad_WK_TAX_D := 0; //* 근로소득세액공제         36  */
   tad_SVG_TAX_DM := 0; //* 저축세액공제기금         37  */
   tad_HOUSE_LOAN := 0; //* 주택차입금미분양         38  */
   tad_FR_WK_D := 0; //* 국외근로소득공제         39  */
   tad_STOSVG_D := 0; //* 주식저축공제             40  */
   tad_TAX_DCNT := 0; //* 세액감면                 41  */
   tad_TAX_S1 := 0; //* 세액공제예비１           42  */
   tad_TAX_S2 := 0; //* 세액공제예비２           43  */
   tad_OTH_TAX_D := 0; //* 기타세액공제             44  */
   tad_TAX_D_SUM := 0; //* 세액공제및감면계         45  */
   tad_INCM_DCSN := 0; //* 소득결정세액             46  */
   tad_DC_SPC_TAX := 0; //* 결정농어촌특별세         47  */
   tad_DC_R_TAX := 0; //* 결정주민세               48  */
   tad_NOW_JITAX := 0; //* 현근무지징수소득세       49  */
   tad_NOW_JSTAX := 0; //* 현근무지징수농어촌특별세 50  */
   tad_NOW_JRTAX := 0; //* 현근무지징수주민세       51  */
   tad_PRE_JITAX := 0; //* 전근무지징수소득세       52  */
   tad_PRE_JSTAX := 0; //* 전근무지징수농어촌특별세 53  */
   tad_PRE_JRTAX := 0; //* 전근무지징수주민세       54  */
   tad_GAP_JITAX := 0; //* 차감징수소득세           55  */
   tad_GAP_JSTAX := 0; //* 차감징수농어촌특별세     56  */
   tad_GAP_JRTAX := 0; //* 차감징수주민세           57  */
   tad_LST_SAL := 0; //* 최종월정급여　           58  */
   tad_SPARE1 := 0; //* 예비1                    59  */
   tad_SPARE2 := 0; //* 예비2                    60  */
   tad_GUI_FDT := ''; //* 귀속년도 시작일자            */
   tad_GUI_TDT := ''; //* 귀속년도 종료일자            */
   tad_RET_DT := ''; //* 귀속년도 종료일자            */
   tad_CREDIT_D := 0; //* 신용카드공제액(1999.11.26추가)  */
   tad_SMALL_CNT := 0; //* 최종월정급여　           58  */
   tad_MIDDLE_CNT := 0; //* 예비1                    59  */
   tad_UNI_CNT := 0; //* 예비2                    60  */
   tad_HMV_SUM := 0; //* 예비2                    60  */
   tad_NOW_BB_SUM := 0; //*
   tad_PRE_BB_SUM := 0; //*
end;

function Select_gbyradjt_Person_List(
   ayear: string;
   adept_cd: string;
   ajobtype: string;
   sid: string;
   var aid: Variant;
   var anm: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant;
   var apy_step: Variant;
   var apy_t_sum: Variant;
   var abns: Variant;
   var anetincom: Variant;
   var agatax_c: Variant;
   var ares_tax: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         Sql.BeginUpdate;
         SQL.Clear;
         Sql.add(' SELECT A.ID,B.NM,B.DEPT_NAME,B.JOBTYPE_NAME,POSRK_NAME,NEW_PYSTEP, ');
         Sql.add(' ISNULL(PY_T_SUM,0) PY_T_SUM,ISNULL(BNS,0) BNS,ISNULL(NETINCOM,0) NETINCOM, ');
         Sql.add(' ISNULL(GATAX_C,0) GATAX_C,ISNULL(RES_TAX,0) RES_TAX FROM GBYRADJMT A , GAINSAMT_VIEW B,GBSALBCT C,');
         Sql.add(' (SELECT ID,SUBSTRING(PY_DT,1,4) PY_YR,SUM(PY_T_SUM) PY_T_SUM,SUM(BNS) BNS ,SUM(NETINCOM) NETINCOM, ');
         Sql.add(' SUM(PY_GATAX_C + BNS_GATAX_C) GATAX_C, ');
         Sql.add('         SUM(PY_RES_TAX + BNS_RES_TAX) RES_TAX FROM GBMOSALT ');
         Sql.add(' WHERE PY_DT LIKE  :ADJMT_YR1 '); //* 정산일자                     */
         Sql.add(' GROUP BY ID,SUBSTRING(PY_DT,1,4) ) D ');
         Sql.add(' WHERE  ADJMT_DT LIKE :ADJMT_YR2 '); //* 정산일자                     */
         if Trim(sid) <> '' then
            Sql.add('   AND A.ID = ' + QuotedStr(sid) + ' ');
         if (Trim(ajobtype) <> '') and (Trim(ajobtype) <> '6' ) then
            Sql.add('   AND C.JOBTYPE1_CD = ' + QuotedStr(ajobtype) + ' ');
///임상교수 및 촉탁제외
         if ajobtype = '3' then
         begin
            Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
            Sql.add('   AND RTRIM(C.RET_DT) IS NULL ');
         end;
///임상교수 및 촉탁제외
///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -start
         if ajobtype = '6' then
         begin
            Sql.add('   AND C.JOBTYPE1_CD = ''3''                ');
            Sql.add('   AND A.JOBTYPE_CD  IN (''23'', ''24'') ');
            Sql.add('   AND RTRIM(C.RET_DT) IS NULL ');
         end;
///2010.02.21 임상교수 및 촉탁만 돌리게 추가 -end


         Sql.add('   AND A.ID = B.ID  ');
         Sql.add('   AND A.ID = C.ID  ');
         Sql.add('   AND A.ID *= D.ID  ');
         Sql.add('   AND SUBSTRING(ADJMT_DT,1,4) *= D.PY_YR ');
         if Trim(adept_cd) <> '' then
            Sql.add('   AND A.COST_UNT_CD LIKE ' + QuotedStr(adept_cd) + ' ');
         Sql.add(' ORDER BY A.ID ');
         Sql.EndUpdate;
         Parameters.ParamByName('ADJMT_YR1').Value := ayear + '%';
         Parameters.ParamByName('ADJMT_YR2').Value := ayear + '%';
         open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aid);
            Value_Insert(AQuery, 1, anm);
            Value_Insert(AQuery, 2, adept_nm);
            Value_Insert(AQuery, 3, ajobtype_nm);
            Value_Insert(AQuery, 4, aposrk_nm);
            Value_Insert(AQuery, 5, apy_step);
            Value_Insert(AQuery, 6, apy_t_sum);
            Value_Insert(AQuery, 7, abns);
            Value_Insert(AQuery, 8, anetincom);
            Value_Insert(AQuery, 9, agatax_c);
            Value_Insert(AQuery, 10, ares_tax);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_COMP(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_COMP  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_comp_Select01(
   r_id: string;
   a_Year: string;
   var acomp_nm: Variant;
   var acomp_no: Variant;
   var apy_t_sum: Variant;
   var abns_sum: Variant;
   var as_bns_sum: Variant;
   var aotax_sum: Variant;
   var apens_sum: Variant;
   var ahelt_sum: Variant;
   var aempy_sum: Variant;
   var agive_sum: Variant;
   var aitax_sum: Variant;
   var aitax_d_sum: Variant;
   ///2010.01.22 종전근무시작일,종전근무종료일   -start
   var a_STDT     : Variant;
   var a_EDT      : Variant): Integer;
   ///2010.01.22 종전근무시작일,종전근무종료일   -end

var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT COMP_NM,COMP_NO,PY_T_SUM,BNS_SUM,S_BNS_SUM,OTAX_SUM, ');
         Sql.Add(' PENS_SUM,HALT_SUM,EMPY_SUM,GIVE_SUM,ITAX_SUM,ITAX_D_SUM,COMP_CLS ,COMP_SDTE,COMP_EDTE FROM  GBYRADJT_COMP ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, acomp_nm);
            Value_Insert(AQuery, 1, acomp_no);
            Value_Insert(AQuery, 2, apy_t_sum);
            Value_Insert(AQuery, 3, abns_sum);
            Value_Insert(AQuery, 4, as_bns_sum);
            Value_Insert(AQuery, 5, aotax_sum);
            Value_Insert(AQuery, 6, apens_sum);
            Value_Insert(AQuery, 7, ahelt_sum);
            Value_Insert(AQuery, 8, aempy_sum);
            Value_Insert(AQuery, 9, agive_sum);
            Value_Insert(AQuery, 10, aitax_sum);
            Value_Insert(AQuery, 11, aitax_d_sum);
   ///2010.01.22 종전근무시작일,종전근무종료일   -start
            Value_Insert(AQuery, 13, a_STDT);
            Value_Insert(AQuery, 14, a_EDT);
   ///2010.01.22 종전근무시작일,종전근무종료일   -end


         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_comp(
   rowcnt: integer;
   nseq: Integer;
   sid: string;
   syear: string;
   var acomp_nm: Variant;
   var acomp_no: Variant;
   var apy_t_sum: Variant;
   var abns_sum: Variant;
   var as_bns_sum: Variant;
   var aotax_sum: Variant;
   var apens_sum: Variant;
   var ahelt_sum: Variant;
   var aempy_sum: Variant;
   var agive_sum: Variant;
   var aitax_sum: Variant;
   var aitax_d_sum: Variant;
///2010.01.22종전근무지시작일,종료일 추가
   var a_STDT     : Variant;
   var a_EDT      : Variant ): Integer;
///2010.01.22종전근무지시작일,종료일 추가
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_COMP  ( ');
         Sql.Add(' ID,ADJMT_YR,SEQ,COMP_NM,COMP_NO,PY_T_SUM,BNS_SUM,S_BNS_SUM,OTAX_SUM, ');
         Sql.Add(' PENS_SUM,HALT_SUM,EMPY_SUM,GIVE_SUM,ITAX_SUM,ITAX_D_SUM,COMP_CLS,COMP_SDTE,COMP_EDTE,EDIT_DT,EDIT_ID ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SEQ,:COMP_NM,:COMP_NO,:PY_T_SUM,:BNS_SUM,:S_BNS_SUM,:OTAX_SUM, ');
         Sql.Add(' :PENS_SUM,:HALT_SUM,:EMPY_SUM,:GIVE_SUM,:ITAX_SUM,:ITAX_D_SUM,:COMP_CLS,:COMP_SDTE,:COMP_EDTE,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            Parameters.ParamByName('SEQ').Value := nseq;
            Parameters.ParamByName('COMP_NM').Value := acomp_nm[i];
            Parameters.ParamByName('COMP_NO').Value := acomp_no[i];
            Parameters.ParamByName('PY_T_SUM').Value := StrToIntDef(apy_t_sum[i], 0);
            Parameters.ParamByName('BNS_SUM').Value := StrToIntDef(abns_sum[i], 0);
            Parameters.ParamByName('S_BNS_SUM').Value := StrToIntDef(as_bns_sum[i], 0);
            Parameters.ParamByName('OTAX_SUM').Value := StrToIntDef(aotax_sum[i], 0);
            Parameters.ParamByName('PENS_SUM').Value := StrToIntDef(apens_sum[i], 0);
            Parameters.ParamByName('HALT_SUM').Value := StrToIntDef(ahelt_sum[i], 0);
            Parameters.ParamByName('EMPY_SUM').Value := StrToIntDef(aempy_sum[i], 0);
            Parameters.ParamByName('GIVE_SUM').Value := StrToIntDef(agive_sum[i], 0);
            Parameters.ParamByName('ITAX_SUM').Value := StrToIntDef(aitax_sum[i], 0);
            Parameters.ParamByName('ITAX_D_SUM').Value := StrToIntDef(aitax_d_sum[i], 0);
            Parameters.ParamByName('COMP_CLS').Value := '';

///2010.01.22종전근무지시작일,종료일 추가
            Parameters.ParamByName('COMP_SDTE').Value := a_STDT[i];
            Parameters.ParamByName('COMP_EDTE').Value := a_EDT[i];
///2010.01.22종전근무지시작일,종료일 추가

            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            ExecSQL;
            nseq := nseq + 1;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_PEMP(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_PEMP  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_FUND(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_FUND  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_HFUND(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_HFUND  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_INSUR(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_INSUR  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_INSUR_FAM(sID, sADJMT_YR, sSSN: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_INSUR  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add(' AND  SSN = :SSN '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         Parameters.ParamByName('SSN').Value := sSSN;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_MEDI(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_MEDI  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_MEDI_FAM(sID, sADJMT_YR, sSSN: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_MEDI  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add(' AND  SSN = :SSN '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         Parameters.ParamByName('SSN').Value := sSSN;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;


function DeleteTable_GBYRADJT_EDUC(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_EDUC  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_EDUC_FAM(sID, sADJMT_YR, sSSN: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_EDUC  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add(' AND  SSN = :SSN '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         Parameters.ParamByName('SSN').Value := sSSN;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;


function DeleteTable_GBYRADJT_GIFT(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_MGIFT  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_CARD(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_CARD  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_CARD_FAM(sID, sADJMT_YR, sSSN: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_CARD  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add(' AND  SSN = :SSN '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         Parameters.ParamByName('SSN').Value := sSSN;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function DeleteTable_GBYRADJT_HMOV(sID, sADJMT_YR: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_HMOV  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;


function DeleteTable_GBYRADJT_HMOV_FAM(sID, sADJMT_YR, sSSN: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' DELETE FROM GBYRADJT_HMOV  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add(' AND  SSN = :SSN '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := sADJMT_YR;
         Parameters.ParamByName('SSN').Value := sSSN;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function MaxRecord_seq_Return(aTable, sid, syear: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
   Sql_String: string;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' SELECT ISNULL(MAX(SEQ),1) FROM ' + aTable + '  ');
         Sql.add(' WHERE ID = :ID '); //* 개인번호                     */
         Sql.add(' AND  ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Parameters.ParamByName('ID').Value := sID;
         Parameters.ParamByName('ADJMT_YR').Value := syear;
         //Showmessage(sQl.Text);
         Open;
         iResult := Fields[0].AsInteger;
      end;
   except
      on E: Exception do
      begin
         iResult := 1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function InsertIntoTable_GBYRADJT: Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
   Sql_String: string;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Text := '';
         Sql_String := '';
         Sql_String := ' INSERT INTO GBYRADJT ( '
            + #13 + ' ID , ' //* 개인번호                     */
         + #13 + ' ADJMT_DT , ' //* 정산일자                     */
         + #13 + ' JOBTYPE_CD , ' //* 직종코드                     */
         + #13 + ' NM , ' //* 성명                         */
         + #13 + ' SSN , ' //* 주민등록번호                 */
         + #13 + ' JOBTYPE1_CD , ' //* 직종구분                     */
         + #13 + ' POSRK_CD , ' //* 직급코드                     */
         + #13 + ' NEW_PYSTEP , ' //* 최신호봉                     */
         + #13 + ' OLD_PYSTEP , ' //* 구호봉                       */
         + #13 + ' CU_DUTY_CD , ' //* 현재직책코드                 */
         + #13 + ' COST_UNT_CD , ' //* 책임회계단위코드             */
         + #13 + ' ADDR_ZIP , ' //* 주소우편번호                 */
         + #13 + ' ADDR2 , ' //* 주소시구동                   */
         + #13 + ' ADDR , ' //* 주소번지                     */
         + #13 + ' IN_HOSPI_DT , ' //* 입사일자                     */
         + #13 + ' SPSE , ' //* 배우자                       */
         + #13 + ' DTAX_SPRT , ' //* 세공제부양가족               */
         + #13 + ' SPRT , ' //* 부양가족                     */
         + #13 + ' ROLD_SPRT , ' //* 경로부양 70세이하            */
         + #13 + ' ROLD_SPRT2 , ' //* 경로부양 70세이상            */
         + #13 + ' CRIPPLE , ' //* 장애자                       */
         + #13 + ' F_HUSEH , ' //* 여자세대주                   */
         + #13 + ' BRNGUP , ' //* 자녀양육                     */
         + #13 + ' WOMAN_D_CLS ) VALUES ( ' //* 부녀자공제                   */
         + #13 + ' :ID , ' //* 개인번호                     */
         + #13 + ' :ADJMT_DT , ' //* 정산일자                     */
         + #13 + ' :JOBTYPE_CD , ' //* 직종코드                     */
         + #13 + ' :NM , ' //* 성명                         */
         + #13 + ' :SSN , ' //* 주민등록번호                 */
         + #13 + ' :JOBTYPE1_CD , ' //* 직종구분                     */
         + #13 + ' :POSRK_CD , ' //* 직급코드                     */
         + #13 + ' :NEW_PYSTEP , ' //* 최신호봉                     */
         + #13 + ' :OLD_PYSTEP , ' //* 구호봉                       */
         + #13 + ' :CU_DUTY_CD , ' //* 현재직책코드                 */
         + #13 + ' :COST_UNT_CD , ' //* 책임회계단위코드             */
         + #13 + ' :ADDR_ZIP , ' //* 주소우편번호                 */
         + #13 + ' :ADDR2 , ' //* 주소시구동                   */
         + #13 + ' :ADDR , ' //* 주소번지                     */
         + #13 + ' :IN_HOSPI_DT , ' //* 입사일자                     */
         + #13 + ' :SPSE , ' //* 배우자                       */
         + #13 + ' :DTAX_SPRT , ' //* 세공제부양가족               */
         + #13 + ' :SPRT , ' //* 부양가족                     */
         + #13 + ' :ROLD_SPRT , ' //* 경로부양 70세이하            */
         + #13 + ' :ROLD_SPRT2 , ' //* 경로부양 70세이상            */
         + #13 + ' :CRIPPLE , ' //* 장애자                       */
         + #13 + ' :F_HUSEH , ' //* 여자세대주                   */
         + #13 + ' :BRNGUP , ' //* 자녀양육                     */
         + #13 + ' :WOMAN_D_CLS ) ';
         SQL.Text := sql_String;
         Parameters.ParamByName('ID').Value := tad_ID;
         Parameters.ParamByName('ADJMT_DT').Value := tad_ADJMT_DT;
         Parameters.ParamByName('JOBTYPE_CD').Value := tad_JOBTYPE_CD;
         Parameters.ParamByName('NM').Value := tad_NM;
         Parameters.ParamByName('SSN').Value := tad_SSN;
         Parameters.ParamByName('JOBTYPE1_CD').Value := tad_JOBTYPE1_CD;
         Parameters.ParamByName('POSRK_CD').Value := tad_POSRK_CD;
         Parameters.ParamByName('NEW_PYSTEP').Value := tad_NEW_PYSTEP;
         Parameters.ParamByName('OLD_PYSTEP').Value := tad_OLD_PYSTEP;
         Parameters.ParamByName('CU_DUTY_CD').Value := tad_CU_DUTY_CD;
         Parameters.ParamByName('COST_UNT_CD').Value := tad_COST_UNT_CD;
         Parameters.ParamByName('ADDR_ZIP').Value := tad_ADDR_ZIP;
         Parameters.ParamByName('ADDR2').Value := tad_ADDR2;
         Parameters.ParamByName('ADDR').Value := tad_ADDR;
         Parameters.ParamByName('IN_HOSPI_DT').Value := tad_IN_HOSPI_DT;
         Parameters.ParamByName('SPSE').Value := tad_SPSE;
         Parameters.ParamByName('DTAX_SPRT').Value := tad_DTAX_SPRT;
         Parameters.ParamByName('SPRT').Value := tad_SPRT;
         Parameters.ParamByName('ROLD_SPRT').Value := tad_ROLD_SPRT;
         Parameters.ParamByName('ROLD_SPRT2').Value := tad_ROLD_SPRT2;
         Parameters.ParamByName('CRIPPLE').Value := tad_CRIPPLE;
         Parameters.ParamByName('F_HUSEH').Value := tad_F_HUSEH;
         Parameters.ParamByName('BRNGUP').Value := tad_BRNGUP;
         Parameters.ParamByName('WOMAN_D_CLS').Value := tad_WOMAN_D_CLS;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function UpdateTable_GBYRADJT(SID, SADJMT_DT: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
   Sql_String: string;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Text := '';
         Sql_String := '';
         Sql_String := ' UPDATE  GBYRADJT SET  '
            + #13 + ' JOBTYPE_CD   = :JOBTYPE_CD, ' //* 직종코드                     */
         + #13 + ' NM           = :NM   , ' //* 성명                         */
         + #13 + ' SSN          = :SSN  , ' //* 주민등록번호                 */
         + #13 + ' JOBTYPE1_CD  = :JOBTYPE1_CD , ' //* 직종구분                     */
         + #13 + ' POSRK_CD     = :POSRK_CD    , ' //* 직급코드                     */
         + #13 + ' NEW_PYSTEP   = :NEW_PYSTEP  , ' //* 최신호봉                     */
         + #13 + ' OLD_PYSTEP   = :OLD_PYSTEP  , ' //* 구호봉                       */
         + #13 + ' CU_DUTY_CD   = :CU_DUTY_CD  , ' //* 현재직책코드                 */
         + #13 + ' COST_UNT_CD  = :COST_UNT_CD , ' //* 책임회계단위코드             */
         + #13 + ' ADDR_ZIP     = :ADDR_ZIP    , ' //* 주소우편번호                 */
         + #13 + ' ADDR2        = :ADDR2       , ' //* 주소시구동                   */
         + #13 + ' ADDR         = :ADDR        , ' //* 주소번지                     */
         + #13 + ' IN_HOSPI_DT  = :IN_HOSPI_DT , ' //* 입사일자                     */
         + #13 + ' SPSE         = :SPSE        , ' //* 배우자                       */
         + #13 + ' DTAX_SPRT    = :DTAX_SPRT   , ' //* 세공제부양가족               */
         + #13 + ' SPRT         = :SPRT        , ' //* 부양가족                     */
         + #13 + ' ROLD_SPRT    = :ROLD_SPRT   , ' //* 경로부양 70세이하            */
         + #13 + ' ROLD_SPRT2   = :ROLD_SPRT2  , ' //* 경로부양 70세이상            */
         + #13 + ' CRIPPLE      = :CRIPPLE     , ' //* 장애자                       */
         + #13 + ' F_HUSEH      = :F_HUSEH     , ' //* 여자세대주                   */
         + #13 + ' BRNGUP       = :BRNGUP      , ' //* 자녀양육                     */
         + #13 + ' WOMAN_D_CLS  = :WOMAN_D_CLS , '
            + #13 + ' WHERE 1 = 1 '
            + #13 + ' AND ID = :ID '
            + #13 + ' AND ADJMT_DT = :ADJMT_DT ';
         SQL.Text := sql_String;
         Parameters.ParamByName('ID').Value := tad_ID;
         Parameters.ParamByName('ADJMT_DT').Value := tad_ADJMT_DT;
         Parameters.ParamByName('JOBTYPE_CD').Value := tad_JOBTYPE_CD;
         Parameters.ParamByName('NM').Value := tad_NM;
         Parameters.ParamByName('SSN').Value := tad_SSN;
         Parameters.ParamByName('JOBTYPE1_CD').Value := tad_JOBTYPE1_CD;
         Parameters.ParamByName('POSRK_CD').Value := tad_POSRK_CD;
         Parameters.ParamByName('NEW_PYSTEP').Value := tad_NEW_PYSTEP;
         Parameters.ParamByName('OLD_PYSTEP').Value := tad_OLD_PYSTEP;
         Parameters.ParamByName('CU_DUTY_CD').Value := tad_CU_DUTY_CD;
         Parameters.ParamByName('COST_UNT_CD').Value := tad_COST_UNT_CD;
         Parameters.ParamByName('ADDR_ZIP').Value := tad_ADDR_ZIP;
         Parameters.ParamByName('ADDR2').Value := tad_ADDR2;
         Parameters.ParamByName('ADDR').Value := tad_ADDR;
         Parameters.ParamByName('IN_HOSPI_DT').Value := tad_IN_HOSPI_DT;
         Parameters.ParamByName('SPSE').Value := tad_SPSE;
         Parameters.ParamByName('DTAX_SPRT').Value := tad_DTAX_SPRT;
         Parameters.ParamByName('SPRT').Value := tad_SPRT;
         Parameters.ParamByName('ROLD_SPRT').Value := tad_ROLD_SPRT;
         Parameters.ParamByName('ROLD_SPRT2').Value := tad_ROLD_SPRT2;
         Parameters.ParamByName('CRIPPLE').Value := tad_CRIPPLE;
         Parameters.ParamByName('F_HUSEH').Value := tad_F_HUSEH;
         Parameters.ParamByName('BRNGUP').Value := tad_BRNGUP;
         Parameters.ParamByName('WOMAN_D_CLS').Value := tad_WOMAN_D_CLS;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbbfwkpt_Select01(
   r_id: string;
   a_Year: string;
   var aPRWRK_SEQ: Variant;
   var aPRWRK_CD: Variant;
   var aBUISNO: Variant;
   var aCO_NM: Variant;
   var aJOBTYPE_CD: Variant;
   var aNM: Variant;
   var aSSN: Variant;
   var aJOBTYPE1_CD: Variant;
   var aPOSRK_CD: Variant;
   var aNEW_PYSTEP: Variant;
   var aOLD_PYSTEP: Variant;
   var aCU_DUTY_CD: Variant;
   var aCOST_UNT_CD: Variant;
   var aIN_HOSPI_DT: Variant;
   var aPY_SUM: Variant;
   var aBNS_SUM: Variant;
   var aINSMONY: Variant;
   var aCARE_MONY: Variant;
   var aEDU_MONY: Variant;
   var aNEEDMNY1: Variant;
   var aNEEDMNY2: Variant;
   var aWKINCM: Variant;
   var aFND_OUTGO: Variant;
   var aHOUSE_FND: Variant;
   var aSSVING: Variant;
   var aPENS_SVG: Variant;
   var aTAX_D_1: Variant;
   var aTAX_D_2: Variant;
   var aINCOM_TAX: Variant;
   var aRESID_TAX: Variant;
   var aSPARE_1: Variant;
   var aSPARE_2: Variant;
   var aSPARE_3: Variant;
   var aSPARE_4: Variant;
   var aDE_NPEN_MONY: Variant;
   var aDE_CAREINS_MN: Variant;
   var aDE_EMP_INS: Variant;
   var aBNS_SUM2: Variant;
   var aEMPINS_MN: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
   Sql_String: string;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT  PRWRK_SEQ, PRWRK_CD, BUISNO, CO_NM, JOBTYPE_CD, NM, SSN, JOBTYPE1_CD, POSRK_CD, NEW_PYSTEP, ');
         Sql.Add(' OLD_PYSTEP, CU_DUTY_CD, COST_UNT_CD, IN_HOSPI_DT, PY_SUM, BNS_SUM, INSMONY, CARE_MONY, EDU_MONY,  ');
         Sql.Add(' NEEDMNY1, NEEDMNY2, WKINCM, FND_OUTGO, HOUSE_FND, SSVING, PENS_SVG, TAX_D_1, TAX_D_2, INCOM_TAX,  ');
         Sql.Add(' RESID_TAX, SPARE_1, SPARE_2, SPARE_3, SPARE_4, DE_NPEN_MONY, DE_CAREINS_MN, DE_EMP_INS, BNS_SUM2, ');
         Sql.Add(' EMPINS_MN  FROM  GBBFWKPT A');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND ADJMT_DT LIKE ' + QuotedStr(a_Year + '%') + '');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aPRWRK_SEQ);
            Value_Insert(AQuery, 1, aPRWRK_CD);
            Value_Insert(AQuery, 2, aBUISNO);
            Value_Insert(AQuery, 3, aCO_NM);
            Value_Insert(AQuery, 4, aJOBTYPE_CD);
            Value_Insert(AQuery, 5, aNM);
            Value_Insert(AQuery, 6, aSSN);
            Value_Insert(AQuery, 7, aJOBTYPE1_CD);
            Value_Insert(AQuery, 8, aPOSRK_CD);
            Value_Insert(AQuery, 9, aNEW_PYSTEP);
            Value_Insert(AQuery, 10, aOLD_PYSTEP);
            Value_Insert(AQuery, 11, aCU_DUTY_CD);
            Value_Insert(AQuery, 12, aCOST_UNT_CD);
            Value_Insert(AQuery, 13, aIN_HOSPI_DT);
            Value_Insert(AQuery, 14, aPY_SUM);
            Value_Insert(AQuery, 15, aBNS_SUM);
            Value_Insert(AQuery, 16, aINSMONY);
            Value_Insert(AQuery, 17, aCARE_MONY);
            Value_Insert(AQuery, 18, aEDU_MONY);
            Value_Insert(AQuery, 19, aNEEDMNY1);
            Value_Insert(AQuery, 20, aNEEDMNY2);
            Value_Insert(AQuery, 21, aWKINCM);
            Value_Insert(AQuery, 22, aFND_OUTGO);
            Value_Insert(AQuery, 23, aHOUSE_FND);
            Value_Insert(AQuery, 24, aSSVING);
            Value_Insert(AQuery, 25, aPENS_SVG);
            Value_Insert(AQuery, 26, aTAX_D_1);
            Value_Insert(AQuery, 27, aTAX_D_2);
            Value_Insert(AQuery, 28, aINCOM_TAX);
            Value_Insert(AQuery, 29, aRESID_TAX);
            Value_Insert(AQuery, 30, aSPARE_1);
            Value_Insert(AQuery, 31, aSPARE_2);
            Value_Insert(AQuery, 32, aSPARE_3);
            Value_Insert(AQuery, 33, aSPARE_4);
            Value_Insert(AQuery, 34, aDE_NPEN_MONY);
            Value_Insert(AQuery, 35, aDE_CAREINS_MN);
            Value_Insert(AQuery, 36, aDE_EMP_INS);
            Value_Insert(AQuery, 37, aBNS_SUM2);
            Value_Insert(AQuery, 38, aEMPINS_MN);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_card_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aadjmt_amt: Variant;
   var aadjmt_damt: Variant;
   var aadjmt_oamt: Variant;
   var acard_cls: Variant;
   var areport_yn: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT A.SSN ,B.NM, A.ADJMT_AMT ,A.ADJMT_DAMT , A.ADJMT_OAMT, A.CARD_CLS, A.REPORT_YN FROM  GBYRADJT_CARD A, GBYFAMLLY B  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Sql.Add(' AND A.ID = B.ID ');
         Sql.Add(' AND A.ADJMT_YR = B.YEAR ');
         Sql.Add(' AND A.SSN = B.SSN ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aSSN);
            Value_Insert(AQuery, 1, aNM);
            Value_Insert(AQuery, 2, aadjmt_amt);
            Value_Insert(AQuery, 3, aadjmt_damt);
            Value_Insert(AQuery, 4, aadjmt_oamt);
            Value_Insert(AQuery, 5, acard_cls);
            Value_Insert(AQuery, 6, areport_yn);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_hmov_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aadjmt_mqty: Variant;
   var aadjmt_hqty: Variant;
   var aadjmt_dqty: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT A.SSN ,B.NM, A.ADJMT_MQTY ,A.ADJMT_HQTY,A.ADJMT_DQTY FROM  GBYRADJT_HMOV A, GBYFAMLLY B  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Sql.Add(' AND A.ID = B.ID ');
         Sql.Add(' AND A.ADJMT_YR = B.YEAR ');
         Sql.Add(' AND A.SSN = B.SSN ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aSSN);
            Value_Insert(AQuery, 1, aNM);
            Value_Insert(AQuery, 2, aadjmt_mqty);
            Value_Insert(AQuery, 3, aadjmt_hqty);
            Value_Insert(AQuery, 4, aadjmt_dqty);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_pemp_Select01(
   r_id: string;
   a_Year: string;
   var aEMP_SAV1: Variant;
   var aEMP_SAV2: Variant;
   var aEMP_SAV3: Variant;
   var aEMP_ESA1: Variant;
   var aEMP_ESA2: Variant;
   var aEMP_ESA3: Variant;
   var aEMP_INV1: Variant;
   var aEMP_INV2: Variant;
   var aEMP_INV3: Variant;
   var aEMP_HPAN: Variant;
   var aEMP_LEMP: Variant;
   var aEMP_LMPE: Variant;
   var aGUBN_CLS: Variant;
   var aEMP_RET1: Variant;
   var aEMP_RET2: Variant;
   var aEMP_RET3: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT EMP_SAV1,EMP_SAV2,EMP_SAV3,EMP_ESA1,EMP_ESA2,EMP_ESA3,EMP_INV1, ');
         Sql.Add(' EMP_INV2,EMP_INV3,EMP_HPAN,EMP_LEMP,EMP_LMPE,GUBN_CLS,EMP_RET1,EMP_RET2,EMP_RET3,REPORT_YN FROM  GBYRADJT_PEMP ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Open;
         Value_Insert(AQuery, 0, aEMP_SAV1);
         Value_Insert(AQuery, 1, aEMP_SAV2);
         Value_Insert(AQuery, 2, aEMP_SAV3);
         Value_Insert(AQuery, 3, aEMP_ESA1);
         Value_Insert(AQuery, 4, aEMP_ESA2);
         Value_Insert(AQuery, 5, aEMP_ESA3);
         Value_Insert(AQuery, 6, aEMP_INV1);
         Value_Insert(AQuery, 7, aEMP_INV2);
         Value_Insert(AQuery, 8, aEMP_INV3);
         Value_Insert(AQuery, 9, aEMP_HPAN);
         Value_Insert(AQuery, 10, aEMP_LEMP);
         Value_Insert(AQuery, 11, aEMP_LMPE);
         Value_Insert(AQuery, 12, aGUBN_CLS);
         Value_Insert(AQuery, 13, aEMP_RET1);
         Value_Insert(AQuery, 14, aEMP_RET2);
         Value_Insert(AQuery, 15, aEMP_RET3);
         Value_Insert(AQuery, 16, aREPORT_YN);         
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_fund_Select01(
   r_id: string;
   a_Year: string;
   var aFUND_SAV1: Variant;
   var aFUND_SAV2: Variant;
   var aFUND_SAV3: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT FUND_INST1,FUND_INST2,FUND_INST3, ');
         Sql.Add(' REPORT_YN FROM  GBYRADJT_FUND ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Open;
         Value_Insert(AQuery, 0, aFUND_SAV1);
         Value_Insert(AQuery, 1, aFUND_SAV2);
         Value_Insert(AQuery, 2, aFUND_SAV3);
         Value_Insert(AQuery, 3, aREPORT_YN);
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;


function Set_Table_gbyradjt_pemp(
   sid: string;
   syear: string;
   var aEMP_SAV1: Variant;
   var aEMP_SAV2: Variant;
   var aEMP_SAV3: Variant;
   var aEMP_ESA1: Variant;
   var aEMP_ESA2: Variant;
   var aEMP_ESA3: Variant;
   var aEMP_INV1: Variant;
   var aEMP_INV2: Variant;
   var aEMP_INV3: Variant;
   var aEMP_HPAN: Variant;
   var aEMP_LEMP: Variant;
   var aEMP_LMPE: Variant;
   var aGBN_CLS: Variant;
   var aEMP_RET1: Variant;
   var aEMP_RET2: Variant;
   var aEMP_RET3: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_PEMP  ( ');
         Sql.Add(' ID,ADJMT_YR,EMP_SAV1,EMP_SAV2,EMP_SAV3,EMP_ESA1,EMP_ESA2,EMP_ESA3,EMP_INV1, ');
         Sql.Add(' EMP_INV2,EMP_INV3,EMP_HPAN,EMP_LEMP,EMP_LMPE,GUBN_CLS,REPORT_YN,EDIT_DT,EDIT_ID,EMP_RET1,EMP_RET2,EMP_RET3 ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:EMP_SAV1,:EMP_SAV2,:EMP_SAV3,:EMP_ESA1,:EMP_ESA2,:EMP_ESA3,:EMP_INV1, ');
         Sql.Add(' :EMP_INV2,:EMP_INV3,:EMP_HPAN,:EMP_LEMP,:EMP_LMPE,:GUBN_CLS,:REPORT_YN,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID,:EMP_RET1,:EMP_RET2,:EMP_RET3 ) ');
         Parameters.ParamByName('ID').Value := sid;
         Parameters.ParamByName('ADJMT_YR').Value := syear;
         Parameters.ParamByName('EMP_SAV1').Value := aEMP_SAV1[0];
         Parameters.ParamByName('EMP_SAV2').Value := aEMP_SAV2[0];
         Parameters.ParamByName('EMP_SAV3').Value := aEMP_SAV3[0];
         Parameters.ParamByName('EMP_ESA1').Value := aEMP_ESA1[0];
         Parameters.ParamByName('EMP_ESA2').Value := aEMP_ESA2[0];
         Parameters.ParamByName('EMP_ESA3').Value := aEMP_ESA3[0];
         Parameters.ParamByName('EMP_INV1').Value := aEMP_INV1[0];
         Parameters.ParamByName('EMP_INV2').Value := aEMP_INV2[0];
         Parameters.ParamByName('EMP_INV3').Value := aEMP_INV3[0];
         Parameters.ParamByName('EMP_HPAN').Value := aEMP_HPAN[0];
         Parameters.ParamByName('EMP_LEMP').Value := aEMP_LEMP[0];
         Parameters.ParamByName('EMP_LMPE').Value := aEMP_LMPE[0];
         Parameters.ParamByName('GUBN_CLS').Value := aGBN_CLS[0];
         Parameters.ParamByName('EDIT_ID').Value := s_UserID;
         Parameters.ParamByName('EMP_RET1').Value := aEMP_RET1[0];
         Parameters.ParamByName('EMP_RET2').Value := aEMP_RET2[0];
         Parameters.ParamByName('EMP_RET3').Value := aEMP_RET3[0];
         Parameters.ParamByName('REPORT_YN').Value := aREPORT_YN[0];
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_fund(
   sid: string;
   syear: string;
   var aFUND_SAV1: Variant;
   var aFUND_SAV2: Variant;
   var aFUND_SAV3: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_FUND  ( ');
         Sql.Add(' ID,ADJMT_YR,FUND_INST1,FUND_INST2,FUND_INST3, ');
         Sql.Add(' REPORT_YN,EDIT_DT,EDIT_ID ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:FUND_INST1,:FUND_INST2,:FUND_INST3, ');
         Sql.Add(' :REPORT_YN,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ) ');
         Parameters.ParamByName('ID').Value := sid;
         Parameters.ParamByName('ADJMT_YR').Value := syear;
         Parameters.ParamByName('FUND_INST1').Value := aFUND_SAV1[0];
         Parameters.ParamByName('FUND_INST2').Value := aFUND_SAV2[0];
         Parameters.ParamByName('FUND_INST3').Value := aFUND_SAV3[0];
         Parameters.ParamByName('REPORT_YN').Value := aREPORT_YN[0];
         Parameters.ParamByName('EDIT_ID').Value := s_UserID;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_hfund_Select01(
   r_id: string;
   a_Year: string;
   var aSTOC_INST1: Variant;
   var aSTOC_INST2: Variant;
   var aSTOC_INST3: Variant;
   var aSTOC_SAVE1: Variant;
   var aSTOC_SAVE2: Variant;
   var aSTOC_SAVE3: Variant;
   var aSTOC_HSAV1: Variant;
   var aSTOC_HSAV2: Variant;
   var aSTOC_HSAV3: Variant;
   var aSTOC_HLSA1: Variant;
   var aSTOC_HLSA2: Variant;
   var aSTOC_HLSA3: Variant;
   var aSTOC_HLNT1: Variant;
   var aSTOC_HLNT2: Variant;
   var aSTOC_HLNT3: Variant;
   var aSTOC_LLNT1: Variant;
   var aSTOC_LLNT2: Variant;
   var aSTOC_LLNT3: Variant;
   var aSTOC_LNT11: Variant;
   var aSTOC_LNT12: Variant;
   var aSTOC_LNT13: Variant;
   var aSTOC_LNT21: Variant;
   var aSTOC_LNT22: Variant;
   var aSTOC_LNT23: Variant;
   var aGBN_CLS: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT STOC_INST1,STOC_INST2,STOC_INST3,STOC_SAVE1,STOC_SAVE2,STOC_SAVE3, ');
         Sql.Add(' STOC_HSAV1,STOC_HSAV2,STOC_HSAV3,STOC_HLSA1,STOC_HLSA2,STOC_HLSA3,STOC_HLNT1, ');
         Sql.Add(' STOC_HLNT2,STOC_HLNT3,STOC_LLNT1,STOC_LLNT2,STOC_LLNT3,STOC_LNT11,STOC_LNT12,');
         Sql.Add(' STOC_LNT13,STOC_LNT21,STOC_LNT22,STOC_LNT23,GBN_CLS,REPORT_YN  FROM  GBYRADJT_HFUND ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aSTOC_INST1);
            Value_Insert(AQuery, 1, aSTOC_INST2);
            Value_Insert(AQuery, 2, aSTOC_INST3);
            Value_Insert(AQuery, 3, aSTOC_SAVE1);
            Value_Insert(AQuery, 4, aSTOC_SAVE2);
            Value_Insert(AQuery, 5, aSTOC_SAVE3);
            Value_Insert(AQuery, 6, aSTOC_HSAV1);
            Value_Insert(AQuery, 7, aSTOC_HSAV2);
            Value_Insert(AQuery, 8, aSTOC_HSAV3);
            Value_Insert(AQuery, 9, aSTOC_HLSA1);
            Value_Insert(AQuery, 10, aSTOC_HLSA2);
            Value_Insert(AQuery, 11, aSTOC_HLSA3);
            Value_Insert(AQuery, 12, aSTOC_HLNT1);
            Value_Insert(AQuery, 13, aSTOC_HLNT2);
            Value_Insert(AQuery, 14, aSTOC_HLNT3);
            Value_Insert(AQuery, 15, aSTOC_LLNT1);
            Value_Insert(AQuery, 16, aSTOC_LLNT2);
            Value_Insert(AQuery, 17, aSTOC_LLNT3);
            Value_Insert(AQuery, 18, aSTOC_LNT11);
            Value_Insert(AQuery, 19, aSTOC_LNT12);
            Value_Insert(AQuery, 20, aSTOC_LNT13);
            Value_Insert(AQuery, 21, aSTOC_LNT21);
            Value_Insert(AQuery, 22, aSTOC_LNT22);
            Value_Insert(AQuery, 23, aSTOC_LNT23);
            Value_Insert(AQuery, 24, aGBN_CLS);
            Value_Insert(AQuery, 25, aREPORT_YN);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_gift_Select01(
   r_id: string;
   a_Year: string;
   var aADJ_AMT: Variant;
   var aGIFT_ID: Variant;
   var aGIFT_NM: Variant;
   var aGIFT_DATE : Variant;
   var aGIFT_CLS  : Variant;
   var aREPORT_YN : Variant;
   var aRECEIPT_NO: Variant;
   var aFAMLY_CD     : Variant;
   var aFAMLY_NM     : Variant;
   var aSSN          : Variant;
   var aDONATIN_CONT : Variant   ): Integer;

var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT ADJMT_AMT,GIFT_ID,GIFT_NM,GIFT_DATE,GIFT_CLS,REPORT_YN,RECEIPT_NO ');
///2009.12.28
///기부금에 가족추가-start
         Sql.Add('        ,(FAMLY_CD+''/''+C.CODNAME )FAMLY_CD ,FAMLY_NM,SSN, DONATIN_CONT  ');
///2009.12.28
///기부금에 가족추가-end
         Sql.Add('FROM  GBYRADJT_MGIFT , CCCODEST C                                         ');
         Sql.Add(' WHERE 1 = 1                                                              ');
         Sql.Add(' AND ID = ' + QuotedStr(r_id) + '                                         ');
         Sql.Add(' AND ADJMT_YR = ' + QuotedStr(a_Year) + '                                 ');
         Sql.Add(' AND FAMLY_CD *=C.CCD                                                     ');
         Sql.Add(' AND C.CODEGUBN = ''012''                                                 ');

         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aADJ_AMT);
            Value_Insert(AQuery, 1, aGIFT_ID);
            Value_Insert(AQuery, 2, aGIFT_NM);
            Value_Insert(AQuery, 3, aGIFT_DATE);
            Value_Insert(AQuery, 4, aGIFT_CLS);
            Value_Insert(AQuery, 5, aREPORT_YN);
            Value_Insert(AQuery, 6, aRECEIPT_NO  );
            Value_Insert(AQuery, 7, aFAMLY_CD    );
            Value_Insert(AQuery, 8, aFAMLY_NM    );
            Value_Insert(AQuery, 9, aSSN         );
            Value_Insert(AQuery,10, aDONATIN_CONT);

         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_educ_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aADJ_AMT: Variant;
   var aEDU_CLS: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT A.SSN ,B.NM, A.ADJ_AMT ,A.EDU_CLS, A.REPORT_YN FROM  GBYRADJT_EDUC A, GBYFAMLLY B  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Sql.Add(' AND A.ID = B.ID ');
         Sql.Add(' AND A.ADJMT_YR = B.YEAR ');
         Sql.Add(' AND A.SSN = B.SSN ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aSSN);
            Value_Insert(AQuery, 1, aNM);
            Value_Insert(AQuery, 2, aADJ_AMT);
            Value_Insert(AQuery, 3, aEDU_CLS);
            Value_Insert(AQuery, 4, aREPORT_YN);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_medi_Select01(
   r_id: string;
   a_Year: string;
   var aSSN: Variant;
   var aNM: Variant;
   var aCOMP_ID: Variant;
   var aCOMP_NM: Variant;
   var aADJ_AMT: Variant;
   var aMEDI_NM: Variant;
   var aGBN_CLS: Variant;
   var aADJMT_SEQ: Variant;
   var aREPORT_YN: Variant;
   var aPROOF_CD :Variant ): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT A.SSN ,B.NM, A.COMP_ID ,A.COMP_NM, A.ADJ_AMT ,A.MEDI_NM ,A.GBN_CLS ,A.ADJMT_SEQ ,A.REPORT_YN ,A.PROOF_CD FROM  GBYRADJT_MEDI A, GBYFAMLLY B  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Sql.Add(' AND A.ID *= B.ID ');
         Sql.Add(' AND A.ADJMT_YR *= B.YEAR ');
         Sql.Add(' AND A.SSN *= B.SSN ');
         Sql.Add(' ORDER BY SEQ ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, aSSN);
            Value_Insert(AQuery, 1, aNM);
            Value_Insert(AQuery, 2, aCOMP_ID);
            Value_Insert(AQuery, 3, aCOMP_NM);
            Value_Insert(AQuery, 4, aADJ_AMT);
            Value_Insert(AQuery, 5, aMEDI_NM);
            Value_Insert(AQuery, 6, aGBN_CLS);
            Value_Insert(AQuery, 7, aADJMT_SEQ);
            Value_Insert(AQuery, 8, aREPORT_YN);
///2009. 의료기관증빙코드 추가  -start
            Value_Insert(AQuery, 9, aPROOF_CD);
///2009. 의료기관증빙코드 추가  -end
//            Value_Insert(AQuery, 9, aADJMT_SEQ);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Open_gbyradjt_insur_Select01(
   r_id: string;
   a_Year: string;
   var a_SSN: Variant;
   var a_NM: Variant;
   var a_ADJ_AMT: Variant;
   var a_DIS_CLS: Variant;
   var a_REPORT_YN: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT A.SSN,B.NM,A.ADJ_AMT,A.DIS_CLS,A.REPORT_YN FROM  GBYRADJT_INSUR A, GBYFAMLLY B  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add(' AND A.ID = ' + QuotedStr(r_id) + ' ');
         Sql.Add(' AND A.ADJMT_YR = ' + QuotedStr(a_Year) + '');
         Sql.Add(' AND A.ID = B.ID ');
         Sql.Add(' AND A.ADJMT_YR = B.YEAR ');
         Sql.Add(' AND A.SSN = B.SSN ');
         Open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;
            Value_Insert(AQuery, 0, a_SSN);
            Value_Insert(AQuery, 1, a_NM);
            Value_Insert(AQuery, 2, a_ADJ_AMT);
            Value_Insert(AQuery, 3, a_DIS_CLS);
            Value_Insert(AQuery, 4, a_REPORT_YN);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_hfund(
   sid: string;
   syear: string;
   var aSTOC_INST1: Variant;
   var aSTOC_INST2: Variant;
   var aSTOC_INST3: Variant;
   var aSTOC_SAVE1: Variant;
   var aSTOC_SAVE2: Variant;
   var aSTOC_SAVE3: Variant;
   var aSTOC_HSAV1: Variant;
   var aSTOC_HSAV2: Variant;
   var aSTOC_HSAV3: Variant;
   var aSTOC_HLSA1: Variant;
   var aSTOC_HLSA2: Variant;
   var aSTOC_HLSA3: Variant;
   var aSTOC_HLNT1: Variant;
   var aSTOC_HLNT2: Variant;
   var aSTOC_HLNT3: Variant;
   var aSTOC_LLNT1: Variant;
   var aSTOC_LLNT2: Variant;
   var aSTOC_LLNT3: Variant;
   var aSTOC_LNT11: Variant;
   var aSTOC_LNT12: Variant;
   var aSTOC_LNT13: Variant;
   var aSTOC_LNT21: Variant;
   var aSTOC_LNT22: Variant;
   var aSTOC_LNT23: Variant;
   var aGBN_CLS: Variant;
   var aREPORT_YN: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_HFUND  ( ');
         Sql.Add(' ID,ADJMT_YR,STOC_INST1,STOC_INST2,STOC_INST3,STOC_SAVE1,STOC_SAVE2,STOC_SAVE3, ');
         Sql.Add(' STOC_HSAV1,STOC_HSAV2,STOC_HSAV3,STOC_HLSA1,STOC_HLSA2,STOC_HLSA3,STOC_HLNT1, ');
         Sql.Add(' STOC_HLNT2,STOC_HLNT3,STOC_LLNT1,STOC_LLNT2,STOC_LLNT3,STOC_LNT11,STOC_LNT12,');
         Sql.Add(' STOC_LNT13,STOC_LNT21,STOC_LNT22,STOC_LNT23,GBN_CLS,REPORT_YN,EDIT_DT,EDIT_ID ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:STOC_INST1,:STOC_INST2,:STOC_INST3,:STOC_SAVE1,:STOC_SAVE2,:STOC_SAVE3, ');
         Sql.Add(' :STOC_HSAV1,:STOC_HSAV2,:STOC_HSAV3,:STOC_HLSA1,:STOC_HLSA2,:STOC_HLSA3,:STOC_HLNT1, ');
         Sql.Add(' :STOC_HLNT2,:STOC_HLNT3,:STOC_LLNT1,:STOC_LLNT2,:STOC_LLNT3,:STOC_LNT11,:STOC_LNT12,');
         Sql.Add(' :STOC_LNT13,:STOC_LNT21,:STOC_LNT22,:STOC_LNT23,:GBN_CLS,:REPORT_YN,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ) ');
         Parameters.ParamByName('ID').Value := sid;
         Parameters.ParamByName('ADJMT_YR').Value := syear;
         Parameters.ParamByName('STOC_INST1').Value := (aSTOC_INST1[0]);
         Parameters.ParamByName('STOC_INST2').Value := (aSTOC_INST2[0]);
         Parameters.ParamByName('STOC_INST3').Value := (aSTOC_INST3[0]);
         Parameters.ParamByName('STOC_SAVE1').Value := (aSTOC_SAVE1[0]);
         Parameters.ParamByName('STOC_SAVE2').Value := (aSTOC_SAVE2[0]);
         Parameters.ParamByName('STOC_SAVE3').Value := (aSTOC_SAVE3[0]);
         Parameters.ParamByName('STOC_HSAV1').Value := (aSTOC_HSAV1[0]);
         Parameters.ParamByName('STOC_HSAV2').Value := (aSTOC_HSAV2[0]);
         Parameters.ParamByName('STOC_HSAV3').Value := (aSTOC_HSAV3[0]);
         Parameters.ParamByName('STOC_HLSA1').Value := (aSTOC_HLSA1[0]);
         Parameters.ParamByName('STOC_HLSA2').Value := (aSTOC_HLSA2[0]);
         Parameters.ParamByName('STOC_HLSA3').Value := (aSTOC_HLSA3[0]);
         Parameters.ParamByName('STOC_HLNT1').Value := (aSTOC_HLNT1[0]);
         Parameters.ParamByName('STOC_HLNT2').Value := (aSTOC_HLNT2[0]);
         Parameters.ParamByName('STOC_HLNT3').Value := (aSTOC_HLNT3[0]);
         Parameters.ParamByName('STOC_LLNT1').Value := (aSTOC_LLNT1[0]);
         Parameters.ParamByName('STOC_LLNT2').Value := (aSTOC_LLNT2[0]);
         Parameters.ParamByName('STOC_LLNT3').Value := (aSTOC_LLNT3[0]);
         Parameters.ParamByName('STOC_LNT11').Value := (aSTOC_LNT11[0]);
         Parameters.ParamByName('STOC_LNT12').Value := (aSTOC_LNT12[0]);
         Parameters.ParamByName('STOC_LNT13').Value := (aSTOC_LNT13[0]);
         Parameters.ParamByName('STOC_LNT21').Value := (aSTOC_LNT21[0]);
         Parameters.ParamByName('STOC_LNT22').Value := (aSTOC_LNT22[0]);
         Parameters.ParamByName('STOC_LNT23').Value := (aSTOC_LNT23[0]);
         Parameters.ParamByName('GBN_CLS').Value := aGBN_CLS[0];
         Parameters.ParamByName('REPORT_YN').Value := aREPORT_YN[0];
         Parameters.ParamByName('EDIT_ID').Value := s_UserID;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_card(
   rowcnt: integer;
   nseq: Integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var sadjmt_amt: Variant;
   var sadjmt_damt: Variant;
   var sadjmt_oamt: Variant;
   var scard_cls: Variant;
   var sreport: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_CARD  ( ');
         Sql.Add(' ID,ADJMT_YR,SEQ,SSN,ADJMT_AMT,ADJMT_DAMT,ADJMT_OAMT,CARD_CLS,EDIT_DT,EDIT_ID, REPORT_YN) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SEQ,:SSN,:ADJMT_AMT,:ADJMT_DAMT,:ADJMT_OAMT,:CARD_CLS,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ,:REPORT_YN ) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            Parameters.ParamByName('SEQ').Value := nseq;
            if Pos('-', sssn[i]) > 0 then
               Parameters.ParamByName('SSN').Value := Copy(sssn[i], 1, 6) + Copy(sssn[i], 7, 8)
            else
               Parameters.ParamByName('SSN').Value := sssn[i];
            Parameters.ParamByName('ADJMT_AMT').Value := StrToIntDef(sadjmt_amt[i], 0);
            Parameters.ParamByName('ADJMT_DAMT').Value := StrToIntDef(sadjmt_damt[i], 0);
            Parameters.ParamByName('ADJMT_OAMT').Value := StrToIntDef(sadjmt_oamt[i], 0);
            Parameters.ParamByName('CARD_CLS').Value := scard_cls[i];
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            Parameters.ParamByName('REPORT_YN').Value := sreport[i];
            ExecSQL;
            nseq := nseq + 1;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_hmov(
   rowcnt: integer;
   nseq: Integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var sadjmt_mqty: Variant;
   var sadjmt_hqty: Variant;
   var sadjmt_dqty: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_HMOV  ( ');
         Sql.Add(' ID,ADJMT_YR,SEQ,SSN,ADJMT_MQTY,ADJMT_HQTY,ADJMT_DQTY,EDIT_DT,EDIT_ID) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SEQ,:SSN,:ADJMT_MQTY,:ADJMT_HQTY,:ADJMT_DQTY,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            Parameters.ParamByName('SEQ').Value := nseq;
            if Pos('-', sssn[i]) > 0 then
               Parameters.ParamByName('SSN').Value := Copy(sssn[i], 1, 6) + Copy(sssn[i], 7, 8)
            else
               Parameters.ParamByName('SSN').Value := sssn[i];
            Parameters.ParamByName('ADJMT_MQTY').Value := (sadjmt_mqty[i]);
            Parameters.ParamByName('ADJMT_HQTY').Value := (sadjmt_hqty[i]);
            Parameters.ParamByName('ADJMT_DQTY').Value := (sadjmt_dqty[i]);
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            ExecSQL;
            nseq := nseq + 1;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_gift(
   rowcnt: integer;
   sid: string;
   syear: string;
   var sadj_amt: Variant;
   var sgift_id: Variant;
   var sgift_nm: Variant;
   var sgift_date: Variant;
   var sgift_cls : Variant;
   var sgift_rpt : Variant;
   var sgift_rcp : Variant;
///2009.12.가족기부금추가
   var sgift_FAMLY_CD      : Variant;
   var sgift_FAMLY_NM      : Variant;
   var sgift_SSN           : Variant;
   var sgift_DONATIN_CONT  : Variant   ): Integer;
///2009.12.가족기부금추가
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_MGIFT  ( ');
         Sql.Add(' ID,ADJMT_YR,SEQ,ADJMT_AMT,GIFT_ID,GIFT_NM,GIFT_DATE,GIFT_CLS,EDIT_DT,EDIT_ID,REPORT_YN,RECEIPT_NO ');
         Sql.Add(' , FAMLY_CD, FAMLY_NM ,SSN ,DONATIN_CONT         ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SEQ,:ADJMT_AMT,:GIFT_ID,:GIFT_NM,:GIFT_DATE,:GIFT_CLS,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID,:REPORT_YN,:RECEIPT_NO  ');
///2009.12.가족기부금추가
         Sql.Add(' ,:FAMLY_CD, :FAMLY_NM ,:SSN ,:DONATIN_CONT         ) ');
///2009.12.가족기부금추가

         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            Parameters.ParamByName('SEQ').Value := i + 1;
            Parameters.ParamByName('ADJMT_AMT').Value := (sadj_amt[i]);
            Parameters.ParamByName('GIFT_ID').Value := sgift_id[i];
            Parameters.ParamByName('GIFT_NM').Value := sgift_nm[i];
            Parameters.ParamByName('GIFT_DATE').Value := sgift_date[i];
            Parameters.ParamByName('GIFT_CLS').Value := sgift_cls[i];
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            Parameters.ParamByName('REPORT_YN').Value := sgift_rpt[i];
            Parameters.ParamByName('RECEIPT_NO').Value := sgift_rcp[i];
///2009.12.가족기부금추가
            Parameters.ParamByName('FAMLY_CD').Value     := sgift_FAMLY_CD[i];
            Parameters.ParamByName('FAMLY_NM').Value     := sgift_FAMLY_NM[i];
            Parameters.ParamByName('SSN').Value          := sgift_SSN[i];
            Parameters.ParamByName('DONATIN_CONT').Value := sgift_DONATIN_CONT[i];
///2009.12.가족기부금추가
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_educ(
   rowcnt: integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var samt: Variant;
   var scls: Variant;
   var sreport: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_EDUC  ( ');
         Sql.Add(' ID,ADJMT_YR,SSN,ADJ_AMT,EDU_CLS,EDIT_DT,EDIT_ID,REPORT_YN ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SSN,:ADJ_AMT,:EDU_CLS,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID, :REPORT_YN ) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            if Pos('-', sssn[i]) > 0 then
               Parameters.ParamByName('SSN').Value := Copy(sssn[i], 1, 6) + Copy(sssn[i], 7, 8)
            else
               Parameters.ParamByName('SSN').Value := sssn[i];
            Parameters.ParamByName('ADJ_AMT').Value := samt[i];
            Parameters.ParamByName('EDU_CLS').Value := scls[i];
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            Parameters.ParamByName('REPORT_YN').Value := sreport[i];
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_insur(
   rowcnt: integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var samt: Variant;
   var scls: Variant;
   var sreport: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYRADJT_INSUR  ( ');
         Sql.Add(' ID,ADJMT_YR,SSN,ADJ_AMT,DIS_CLS,EDIT_DT,EDIT_ID,REPORT_YN ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SSN,:ADJ_AMT,:DIS_CLS,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID,:REPORT_YN ) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            if Pos('-', sssn[i]) > 0 then
               Parameters.ParamByName('SSN').Value := Copy(sssn[i], 1, 6) + Copy(sssn[i], 7, 8)
            else
               Parameters.ParamByName('SSN').Value := sssn[i];
            Parameters.ParamByName('ADJ_AMT').Value := samt[i];
            Parameters.ParamByName('DIS_CLS').Value := scls[i];
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            Parameters.ParamByName('REPORT_YN').Value := sreport[i];
            ExecSQL;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_Table_gbyradjt_medi(
   rowcnt: integer;
   r_Seq: Integer;
   sid: string;
   syear: string;
   var sssn: Variant;
   var scomp_id: Variant;
   var scomp_nm: Variant;
   var sadj_amt: Variant;
   var smedi_nm: Variant;
   var sgbn_cls: Variant;
   var sadj_seq: Variant;
   var sreport: Variant ;
   var sPROOF_CD :Variant): Integer;

var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;     ///////2009.12 의료기관증빙코드 추가-start PROOF_CD
         Sql.Add(' INSERT INTO  GBYRADJT_MEDI  ( ');
         Sql.Add(' ID, ADJMT_YR, SSN, SEQ, COMP_ID, COMP_NM, ADJ_AMT, MEDI_NM, GBN_CLS, EDIT_DT, ADJMT_SEQ, REPORT_YN,PROOF_CD  ) VALUES ( ');
         Sql.Add(' :ID,:ADJMT_YR,:SSN,:SEQ,:COMP_ID,:COMP_NM,:ADJ_AMT,:MEDI_NM,:GBN_CLS,CONVERT(CHAR(8),GETDATE(),112),:ADJMT_SEQ,:REPORT_YN,:PROOF_CD) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('ID').Value := sid;
            Parameters.ParamByName('ADJMT_YR').Value := syear;
            if Pos('-', sssn[i]) > 0 then
               Parameters.ParamByName('SSN').Value := Copy(sssn[i], 1, 6) + Copy(sssn[i], 7, 8)
            else
               Parameters.ParamByName('SSN').Value := sssn[i];
            Parameters.ParamByName('SEQ').Value := r_Seq;
            Parameters.ParamByName('COMP_ID').Value := scomp_id[i];
            Parameters.ParamByName('COMP_NM').Value := scomp_nm[i];
            Parameters.ParamByName('ADJ_AMT').Value := sadj_amt[i];
            Parameters.ParamByName('MEDI_NM').Value := smedi_nm[i];
            Parameters.ParamByName('GBN_CLS').Value := '';
            Parameters.ParamByName('ADJMT_SEQ').Value := sadj_seq[i];
            Parameters.ParamByName('REPORT_YN').Value := sreport[i];
            Parameters.ParamByName('PROOF_CD').Value := sPROOF_CD[i];

//            SQLWriter(AQuery);
            ExecSQL;
            r_Seq := r_Seq + 1;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Set_dta_gbyradjt_Famlly_Insert01(
   rowcnt: integer;
   sid: string;
   syear: string;
   var iSSN: Variant;
   var iNM: Variant;
   var iFAMLY_CD: Variant;
   var iSPRT_YN: Variant;
   var iOLD_SPRT1_YN: Variant;
   var iOLD_SPRT2_YN: Variant;
   var iCRIPPLE_YN: Variant;
   var iCHILD_YN: Variant;
   var iCHILDBIRTH_YN: Variant;
   var iVLIFE_YN: Variant;
   var iVMEDI_YN: Variant;
   var iVSTUD_YN: Variant;
   var iVSCHD_CD: Variant;
   var iVCARD_YN: Variant;
   var iVMERD_YN: Variant;
   var iVHOME_YN: Variant;
   var iVDEAD_YN: Variant): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' INSERT INTO  GBYFAMLLY  ( ');
         Sql.Add(' YEAR, ID , SSN , NM , FAMLY_CD , SPRT_YN , OLD_SPRT1_YN , OLD_SPRT2_YN , ');
         Sql.Add(' CRIPPLE_YN , CHILD_YN , CHILDBIRTH_YN, VLIFE_YN , VMEDI_YN , VSTUD_YN , VSCHD_CD , VCARD_YN ,    ');
         Sql.Add(' VMERD_YN , VHOME_YN , VDEAD_YN , EDIT_DTE,EDIT_ID         ) VALUES ( ');
         Sql.Add(' :YEAR, :ID , :SSN , :NM , :FAMLY_CD , :SPRT_YN , :OLD_SPRT1_YN , :OLD_SPRT2_YN , ');
         Sql.Add(' :CRIPPLE_YN , :CHILD_YN , :CHILDBIRTH_YN, :VLIFE_YN , :VMEDI_YN , :VSTUD_YN , :VSCHD_CD , :VCARD_YN ,    ');
         Sql.Add(' :VMERD_YN , :VHOME_YN , :VDEAD_YN , CONVERT(CHAR(8),GETDATE(),112), :EDIT_ID         ) ');
         for i := 0 to rowcnt - 1 do
         begin
            Parameters.ParamByName('YEAR').Value := syear;
            Parameters.ParamByName('ID').Value := sid;
            if Pos('-', iSSN[i]) > 0 then
               Parameters.ParamByName('SSN').Value := Copy(iSSN[i], 1, 6) + Copy(iSSN[i], 7, 8)
            else
               Parameters.ParamByName('SSN').Value := iSSN[i];

            Parameters.ParamByName('NM').Value := iNM[i];
            Parameters.ParamByName('FAMLY_CD').Value := iFAMLY_CD[i];
            Parameters.ParamByName('SPRT_YN').Value := iSPRT_YN[i];
            Parameters.ParamByName('OLD_SPRT1_YN').Value := iOLD_SPRT1_YN[i];
            Parameters.ParamByName('OLD_SPRT2_YN').Value := iOLD_SPRT2_YN[i];
            Parameters.ParamByName('CRIPPLE_YN').Value := iCRIPPLE_YN[i];
            Parameters.ParamByName('CHILD_YN').Value := iCHILD_YN[i];
            Parameters.ParamByName('CHILDBIRTH_YN').Value := iCHILDBIRTH_YN[i];
            Parameters.ParamByName('VLIFE_YN').Value := iVLIFE_YN[i];
            Parameters.ParamByName('VMEDI_YN').Value := iVMEDI_YN[i];
            Parameters.ParamByName('VSTUD_YN').Value := iVSTUD_YN[i];
            Parameters.ParamByName('VSCHD_CD').Value := iVSCHD_CD[i];
            Parameters.ParamByName('VCARD_YN').Value := iVCARD_YN[i];
            Parameters.ParamByName('VMERD_YN').Value := iVMERD_YN[i];
            Parameters.ParamByName('VHOME_YN').Value := iVHOME_YN[i];
            Parameters.ParamByName('VDEAD_YN').Value := iVDEAD_YN[i];
            Parameters.ParamByName('EDIT_ID').Value := s_UserID;
            ExecSql;
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Delete_gbyradjt_id(sid: string; syear: string): Integer;
var
   iResult, i: Integer;
   AQuery: TADOQuery;
begin
   iResult := 1;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' DELETE FROM  GBYFAMLLY   ');
         Sql.Add(' WHERE ID = :ID ');
         Sql.Add(' AND YEAR = :YEAR ');
         Parameters.ParamByName('YEAR').Value := syear;
         Parameters.ParamByName('ID').Value := sid;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function GetFamilly_SchoolCode_return(sid, syear, assn: string): string;
var
   iResult: string;
   AQuery: TADOQuery;
begin
   iResult := '';
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT VSCHD_CD FROM  GBYFAMLLY   ');
         Sql.Add(' WHERE ID = :ID ');
         Sql.Add(' AND YEAR = :YEAR ');
         Sql.Add(' AND SSN = :SSN ');
         Parameters.ParamByName('YEAR').Value := syear;
         Parameters.ParamByName('ID').Value := sid;
         Parameters.ParamByName('SSN').Value := assn;
         Open;
         iResult := Fields[0].AsString;
      end;
   except
      on E: Exception do
      begin
         iResult := '';
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function GetCard_Code_return(scodgubn, sccd: string): string;
var
   iResult: string;
   AQuery: TADOQuery;
begin
   iResult := '';
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT CCD, CODNAME FROM CCCODEST ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND CODEGUBN = ' + QuotedStr(scodgubn) + ' ');
         Sql.Add('   AND CCD = ' + QuotedStr(sccd) + ' ');
         Open;
         iResult := Fields[0].AsString + '/' + Fields[1].AsString;
      end;
   except
      on E: Exception do
      begin
         iResult := '';
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;


function Calc_Gettradeunion_return(sid, FromDte,ToDte : string): Double;
var
   iResult: Double;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT SUM(ISNULL(UNFEE_DED,0)), SUM(ISNULL(CON_TRT_ALW,0)) FROM GBMOSALT  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND ID = ' + QuotedStr(sid) + ' ');
         //Sql.Add('   AND PY_CD = ''1'' ');
         Sql.Add('   AND (PY_DT >  ' + QuotedStr(FromDte) + ' ');
         Sql.Add('   AND  PY_DT <  ' + QuotedStr(ToDte) + ' ) ');
         Open;
         iResult := Fields[0].AsFloat + Fields[1].AsFloat;   // 노조회비 + 노조기금(30,000원 : 2006-09-28 소급시 지급)
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;



function Comm_GetCard_Code_return(scodgubn, sccd: string): string;
var
   iResult: string;
   AQuery: TADOQuery;
begin
   iResult := '';
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.Add(' SELECT SMAGRP_CD,KOR_NM  FROM GBCCODET  ');
         Sql.Add(' WHERE 1 = 1 ');
         Sql.Add('   AND LARGRP_CD = ' + QuotedStr(scodgubn) + ' ');
         Sql.Add('   AND SMAGRP_CD = ' + QuotedStr(sccd) + ' ');
         Open;
         iResult := Fields[0].AsString + '/' + Fields[1].AsString;
      end;
   except
      on E: Exception do
      begin
         iResult := '';
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Insert_gbyradjmt_01(sid, sYear, sValue, smate, sspse, sold60,
   sold70, ssprt, schild, schild_add, childbirth, saddr_zip, saddr1, saddr2, phone1, phone2, phone3, phone4: string): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      { HOUSE_CHK                       int                                  null  ,
       WOMAN_CHK                       int                                  null  ,
       MATE_CHK                        int                                  null  ,
       OTHER_CHK                       int                                  null  ,
       TOGETHER                        int                                  null  ,
       MATE_VAL                        int                                  null  ,
       SPSE_VAL                        int                                  null  ,
       OLD60_VAL                       int                                  null  ,
       OLD70_VAL                       int                                  null  ,
       SPRT_VAL                        int                                  null  ,
       CHILD_VAL                       int                                  null  ,

      }
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         Sql.Clear;
         Sql.Add(' DELETE FROM GBYRADJMT ');
         Sql.Add(' WHERE ID = ' + QuotedStr(sid) + ' ');
         Sql.Add('   AND ADJMT_DT = ' + QuotedStr(sYear) + ' ');
         ExecSql;
         Sql.Clear;
         Sql.Add(' INSERT INTO GBYRADJMT (ID,ADJMT_DT,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,POSRK_CD,');
         Sql.Add(' PYSTEP,COST_UNT_CD,ADDR_ZIP,ADDR1,ADDR2,IN_HOSPI_DT, HOUSE_CHK,WOMAN_CHK,MATE_CHK,PHONE1,PHONE2,PHONE3,PHONE4, ');
         Sql.Add(' OTHER_CHK,TOGETHER,MATE_VAL,SPSE_VAL,OLD60_VAL,OLD70_VAL,SPRT_VAL,CHILD_VAL,CHILD_VAL_ADD, CHILDBIRTH_VAL, EDIT_DT,EDIT_ID  ) ');
         Sql.Add(' SELECT ID,' + QuotedStr(sYear) + ',JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,POSRK_CD,');
         Sql.Add(' NEW_PYSTEP,COST_UNT_CD,:ADDR_ZIP,:ADDR1,:ADDR2,IN_HOSPI_DT,:HOUSE_CHK HOUSE_CHK,:WOMAN_CHK WOMAN_CHK,:MATE_CHK MATE_CHK,:PHONE1,:PHONE2,:PHONE3,:PHONE4, ');
         Sql.Add(' :OTHER_CHK OTHER_CHK,:TOGETHER TOGETHER,:MATE_VAL MATE_VAL,:SPSE_VAL SPSE_VAL,:OLD60_VAL OLD60_VAL,:OLD70_VAL OLD70_VAL, ');
         Sql.Add(' :SPRT_VAL SPRT_VAL,:CHILD_VAL  CHILD_VAL,:CHILD_VAL_ADD CHILD_VAL_ADD, :CHILDBIRTH_VAL CHILDBIRTH_VAL, CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID FROM GBSALBCT ');
         Sql.Add(' WHERE ID = ' + QuotedStr(sid) + ' ');
         Parameters.ParamByName('HOUSE_CHK').Value := StrtoInt(Copy(sValue, 1, 1));
         Parameters.ParamByName('WOMAN_CHK').Value := StrtoInt(Copy(sValue, 2, 1));
         Parameters.ParamByName('MATE_CHK').Value := StrtoInt(Copy(sValue, 3, 1));
         Parameters.ParamByName('OTHER_CHK').Value := StrtoInt(Copy(sValue, 4, 1));
         Parameters.ParamByName('TOGETHER').Value := StrtoInt(Copy(sValue, 5, 1));
         Parameters.ParamByName('MATE_VAL').Value := StrtoInt(smate);
         Parameters.ParamByName('SPSE_VAL').Value := StrtoInt(sspse);
         Parameters.ParamByName('OLD60_VAL').Value := StrtoInt(sold60);
         Parameters.ParamByName('OLD70_VAL').Value := StrtoInt(sold70);
         Parameters.ParamByName('SPRT_VAL').Value := StrtoInt(ssprt);
         Parameters.ParamByName('CHILD_VAL').Value := StrtoInt(schild);
         Parameters.ParamByName('CHILD_VAL_ADD').Value := StrtoInt(schild_add);
         // 다자녀추가공제용 필드(2007-05-04)
         Parameters.ParamByName('CHILDBIRTH_VAL').Value := StrtoInt(childbirth);
         // 출산,입양 추가공제 (2009.01.12 김준열)
         Parameters.ParamByName('ADDR_ZIP').Value := saddr_zip;
         Parameters.ParamByName('PHONE1').Value := phone1;
         Parameters.ParamByName('PHONE2').Value := phone2;
         Parameters.ParamByName('PHONE3').Value := phone3;
         Parameters.ParamByName('PHONE4').Value := phone4;
         Parameters.ParamByName('ADDR1').Value := saddr1;
         Parameters.ParamByName('ADDR2').Value := saddr2;
         Parameters.ParamByName('EDIT_ID').Value := s_UserID;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Grid_MaxRow_Return(ssGrid: TAdvStringGrid): Integer;
var
   nRow, iResult: Integer;
begin
   iResult := 0;
   for nRow := 0 to ssGrid.RowCount - 1 do
   begin
      if Trim(ssGrid.Cells[1, nRow]) <> '' then
         INC(iResult);
   end;
   Result := iResult;
end;

function Select_Professor_List(
   adept_cd: string;
   var aid: Variant;
   var anm: Variant;
   var assn: Variant;
   var adept_nm: Variant;
   var ajobtype_nm: Variant;
   var aposrk_nm: Variant): Integer;
var
   iResult: Integer;
   AQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      AQuery.LockType := ltBatchOptimistic;
      with AQuery do
      begin
         SQL.Clear;
         Sql.add(' SELECT A.ID,A.NM,A.SSN,B.DEPT_NAME,B.JOBTYPE_NAME,B.POSRK_NAME FROM GBSALBCT A, GAINSAMT_VIEW B ');
         Sql.add(' WHERE 1 = 1 ');
         Sql.add('   AND A.ID = B.ID ');
         Sql.add('   AND A.JOBTYPE1_CD = ''3'' ');
         Sql.add('   AND A.JOBTYPE_CD NOT IN (''23'', ''24'') ');
         Sql.add('   AND RTRIM(A.RET_DT) IS NULL ');
         if Trim(adept_cd) <> '' then
            Sql.add('   AND B.DEPT_CD LIKE ' + Quotedstr(adept_cd) + ' ');
         open;
         if RecordCount > 0 then
         begin
            iResult := RecordCount;

            Value_Insert(AQuery, 0, aid);
            Value_Insert(AQuery, 1, anm);
            Value_Insert(AQuery, 2, assn);
            Value_Insert(AQuery, 3, adept_nm);
            Value_Insert(AQuery, 4, ajobtype_nm);
            Value_Insert(AQuery, 5, aposrk_nm);
         end;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   AQuery.Destroy;
   Result := iResult;
end;

function Insert_gbyradjmt_Professor(adjmt_dt, aid, wid: string): Integer;
var
   iResult: Integer;
   AQuery, BQuery,CQuery: TADOQuery;
begin
   iResult := 0;
   try
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;
      BQuery := TADOQuery.Create(Application);
      BQuery.Connection := GBDMS.ADOConnection1;

      with AQuery do
      begin
{
         SQL.Clear;
         Sql.add(' SELECT A.ID,' + QuotedStr(adjmt_dt) +
            ' ADJMT_DT,A.JOBTYPE_CD,A.NM,A.SSN,A.JOBTYPE1_CD,A.POSRK_CD, ');
         Sql.add(' A.NEW_PYSTEP PYSETP,A.COST_UNT_CD,B.ADDR_ZIP,B.ADDR2,B.ADDR,IN_HOSPI_DT FROM GBSALBCT A, ');
         Sql.add(' (select ID,ADDR_ZIP,ADDR2,ADDR from GBYRADJT ');
         Sql.add(' WHERE JOBTYPE1_CD = ''3'') B ');
         Sql.add(' WHERE A.ID *= B.ID          ');
         Sql.add(' AND A.JOBTYPE1_CD = ''3''    ');
         if Trim(aid) <> '' then
            Sql.add('   AND A.ID = ' + Quotedstr(aid) + ' ');
         open;
}
     // 교수님의 경우는 인사정보에서 일괄 인서트 하는 것으로 재정의 : 2009-01-07 김준열..(신정선 요청)
         SQL.Clear;
         Sql.add(' SELECT A.ID,' + QuotedStr(adjmt_dt) +
            ' ADJMT_DT,A.JOBTYPE_CD,A.NM,A.SSN,A.JOBTYPE1_CD,A.POSRK_CD, ');
         Sql.add(' A.NEW_PYSTEP PYSETP,A.COST_UNT_CD,B.ADDR_ZIP,B.ADDR2,B.ADDR,IN_HOSPI_DT FROM GBSALBCT A, ');
         Sql.add(' (select A.ID,A.ADDR_ZIP, B.ZIPNM AS ADDR2, A.ADDR from GAINSAMT A, GAZIPNOT B ');
         Sql.add(' WHERE A.ADDR_ZIP *= B.ZIPCODE) B ');
         Sql.add(' WHERE A.ID *= B.ID          ');
         Sql.add(' AND A.JOBTYPE1_CD = ''3''    ');
         if Trim(aid) <> '' then
            Sql.add('   AND A.ID = ' + Quotedstr(aid) + ' ');
         open;
      end;
   except
      on E: Exception do
      begin
         //iResult := -1;
      end;
   end;
   try
      with BQuery do
      begin
         SQL.Clear;
         Sql.add(' INSERT INTO GBYRADJMT (ID,ADJMT_DT,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,POSRK_CD,PYSTEP, ');
         Sql.add(' COST_UNT_CD,ADDR_ZIP,ADDR1,ADDR2,IN_HOSPI_DT ) VALUES (:ID,:ADJMT_DT,:JOBTYPE_CD,:NM, ');
         Sql.add(' :SSN,:JOBTYPE1_CD,:POSRK_CD,:PYSTEP, ');
         Sql.add(' :COST_UNT_CD,:ADDR_ZIP,:ADDR1,:ADDR2,:IN_HOSPI_DT ) ');
         Parameters.ParamByName('ID').Value := AQuery.Fields[0].AsString;
         Parameters.ParamByName('ADJMT_DT').Value := AQuery.Fields[1].AsString;
         Parameters.ParamByName('JOBTYPE_CD').Value := AQuery.Fields[2].AsString;
         Parameters.ParamByName('NM').Value := AQuery.Fields[3].AsString;
         Parameters.ParamByName('SSN').Value := AQuery.Fields[4].AsString;
         Parameters.ParamByName('JOBTYPE1_CD').Value := AQuery.Fields[5].AsString;
         Parameters.ParamByName('POSRK_CD').Value := AQuery.Fields[6].AsString;
         Parameters.ParamByName('PYSTEP').Value := AQuery.Fields[7].AsString;
         Parameters.ParamByName('COST_UNT_CD').Value := AQuery.Fields[8].AsString;
         Parameters.ParamByName('ADDR_ZIP').Value := AQuery.Fields[9].AsString;
         Parameters.ParamByName('ADDR1').Value := AQuery.Fields[10].AsString;
         Parameters.ParamByName('ADDR2').Value := AQuery.Fields[11].AsString;
         Parameters.ParamByName('IN_HOSPI_DT').Value := AQuery.Fields[12].AsString;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;

   try
      with BQuery do
      begin
         SQL.Clear;
         Sql.add(' INSERT INTO GBYFAMLLY (YEAR,ID,SSN,NM,FAMLY_CD ) VALUES ');
         Sql.add('  (:YEAR,:ID,:SSN,:NM,:FAMLY_CD )                        ');
         Parameters.ParamByName('YEAR').Value := Copy(AQuery.Fields[1].AsString, 1, 4);
         Parameters.ParamByName('ID').Value := AQuery.Fields[0].AsString;
         Parameters.ParamByName('SSN').Value := AQuery.Fields[4].AsString;
         Parameters.ParamByName('NM').Value := AQuery.Fields[3].AsString;
         Parameters.ParamByName('FAMLY_CD').Value := '01';
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         //iResult := -1;
      end;
   end;
   AQuery.Destroy;
   BQuery.Destroy;
   Result := iResult;
end;

end.

