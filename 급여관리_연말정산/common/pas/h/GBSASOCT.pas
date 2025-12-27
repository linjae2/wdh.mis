//*            GBSASOCT                  급여소급               */
unit GBSASOCT;

interface

var
      tss_PY_DT            : String ;      //*지급일자             */
      tss_PY_CD            : String ;      //*지급코드             */
      tss_HOSPI_CLS        : String ;      //*병원구분             */
      tss_ID               : String ;      //*개인번호             */
      tss_END_CLS          : String ;      //*마감여부             */
      tss_JOBTYPE_CD       : String ;      //*직종코드             */
      tss_NM               : String ;      //*성명                 */
      tss_SSN              : String ;      //*주민등록번호         */
      tss_JOBTYPE1_CD      : String ;      //*직종구분             */
      tss_POSRK_CD         : String ;      //*직급코드             */
      tss_NEW_PYSTEP       : String ;      //*최신호봉             */
      tss_OLD_PYSTEP       : String ;      //*구호봉               */
      tss_CU_DUTY_CD       : String ;      //*현재직책코드         */
      tss_COST_UNT_CD      : String ;      //*책임회계단위코드     */
      tss_PYSTEP_DT        : String ;      //*현호봉승급기준일자   */
      tss_IN_HOSPI_DT      : String ;      //*입사일자             */
      tss_ENTR_CLS_CD      : String ;      //*발령구분코드         */
      tss_OLD_ID           : String ;      //*이전개인번호         */
      tss_RINSU_CP         : String ;      //*단체퇴직보험가입회사 */
      tss_RINSU_NO         : String ;      //*단체퇴직보험가입번호 */
      tss_RET_PEN_CP       : String ;      //*퇴직연금가입회사     */
      tss_RET_PEN_NO       : String ;      //*퇴직연금가입번호     */
      tss_PYBON_CLS        : String ;      //*급상여처리구분       */
      tss_OTH_CLS          : String ;      //*기타처리구분         */
      tss_SPSE             : String ;      //*배우자               */
      tss_DTAX_SPRT        : LongInt;      //*세공제부양가족       */
      tss_SPRT             : LongInt;      //*부양가족             */
      tss_ROLD_SPRT        : LongInt;      //*경로부양             */
      tss_CRIPPLE          : LongInt;      //*장애자               */
      tss_F_HUSEH          : String ;      //*여자세대주           */
      tss_NO_HOUSE         : String ;      //*무주택               */
      tss_DINCM_D          : String ;      //*맞벌이공제구분       */
      tss_SPARE_1          : LongInt ;     //*예비1                */
      tss_SPARE_2          : LongInt ;     //*예비2                */
      tss_DUTY_ALWCD       : String ;      //*직책수당코드         */
      tss_TECH_ALWCD       : String ;      //*기술수당코드         */
      tss_MNTR_ALWCD       : String ;      //*출납수당코드         */        
      tss_SPEC_ALWCD       : String ;      //*별정수당코드         */        
      tss_SP_C_ALWCD       : String ;      //*별정직책수당코드     */    
      tss_SP_P_ALWCD       : String ;      //*별정업무보조수당코드 */
      tss_SP_E_ALWCD       : String ;      //*별정전문직수당코드   */  
      tss_AUDT_ALWCD       : String ;      //*감사수당코드         */        
      tss_SEC_ALWCD        : String ;      //*비서수당코드         */        
      tss_LDR_ALWCD        : String ;      //*반장수당코드         */        
      tss_FXMN_ALWCD       : String ;      //*정액수당코드         */        
      tss_DNGR_ALWCD       : String ;      //*위험수당코드         */        
      tss_DWOO_ALWCD       : String ;      //*대우수당코드         */        
      tss_PRMT_ALWCD       : String ;      //*업무보조비코드       */      
      tss_OTH1_ALWCD       : String ;      //*기타수당코드1        */       
      tss_OTH2_ALWCD       : String ;      //*기타수당코드2        */       
      tss_OTH3_ALWCD       : String ;      //*기타수당코드3        */       
      tss_OTH4_ALWCD       : String ;      //*기타수당코드4        */       
      tss_OTH5_ALWCD       : String ;      //*기타수당코드5        */       
      tss_UNFEE_DEDCD      : String ;      //*노조회비코드         */        
      tss_DON_DEDCD        : String ;      //*기숙사비코드         */        
      tss_LFUND_DEDCD      : String ;      //*장기발전기금코드     */    
      tss_ASCN_DEDCD       : String ;      //*협회비코드           */          
      tss_HAMSU_DEDCD      : String ;      //*함수회비코드         */        
      tss_PARKI_DEDCD      : String ;      //*주차요금코드         */
      tss_BNKLN_DEDCD      : String ;      //*은행대출금코드       */      
      tss_TENI_DEDCD       : String ;      //*테니스회비코드       */      
      tss_DOCT_DEDCD       : String ;      //*의국회비코드         */        
      tss_IMMI_DEDCD       : String ;      //*내과,임상코드        */       
      tss_OTH1_DEDCD       : String ;      //*기타공제코드1        */       
      tss_OTH2_DEDCD       : String ;      //*기타공제코드2        */       
      tss_OTH3_DEDCD       : String ;      //*기타공제코드3        */       
      tss_OTH4_DEDCD       : String ;      //*기타공제코드4        */       
      tss_OTH5_DEDCD       : String ;      //*기타공제코드5        */       
      tss_MIDDLE_CLS       : String ;      //*중학학자금구분       */
      tss_HIGH_CLS         : String ;      //*고교학자금구분       */
      tss_UNIV_FEE         : LongInt ;     //*대학학자금           */
      tss_WK_ABS_CLS       : String ;      //*근태예비             */
      tss_WK_CUT_CLS       : String ;      //*근태감봉구분         */
      tss_WK_CUT_FDT       : String ;      //*근태감봉시작일자     */
      tss_WK_CUT_TDT       : String ;      //*근태감봉종료일자     */
      tss_WK_SIC_CLS       : String ;      //*근태병가구분         */
      tss_WK_SIC_FDT       : String ;      //*근태병가시작일자     */
      tss_WK_SIC_TDT       : String ;      //*근태병가종료일자     */
      tss_WK_SUS_CLS       : String ;      //*근태휴직구분         */
      tss_WK_SUS_FDT       : String ;      //*근태휴직시작일자     */
      tss_WK_SUS_TDT       : String ;      //*근태휴직종료일자     */
      tss_WK_EDU_CLS       : String ;      //*근태연수구분         */
      tss_WK_EDU_FDT       : String ;      //*근태연수시작일자     */
      tss_WK_EDU_TDT       : String ;      //*근태연수종료일자     */
      tss_WK_PA_CLS        : String ;      //*근태파견구분         */
      tss_WK_PA_FDT        : String ;      //*근태파견시작일자     */
      tss_WK_PA_TDT        : String ;      //*근태파견종료일자     */
      tss_PA_PL_CLS        : String ;      //*파견지구분           */
      tss_WK_SSP_CLS       : String ;      //*근태정직구분         */
      tss_WK_SSP_FDT       : String ;      //*근태정직시작일자     */
      tss_WK_SSP_TDT       : String ;      //*근태정직종료일자     */
      tss_WK_OTH1          : String ;      //*근태기타근태코드1    */
      tss_WK_OTH1_FDT      : String ;      //*근태기타1시작일자    */
      tss_WK_OTH1_TDT      : String ;      //*근태기타1종료일자    */
      tss_WK_OTH2          : String ;      //*근태기타근태코드2    */
      tss_WK_OTH3          : String ;      //*근태기타근태코드3    */
      tss_OT_HOL_WK        : LongInt ;      //*특근휴근일수         */
      tss_OT_HOL_TM        : LongInt ;      //*특근휴근일수         */
      tss_OT_OVR_TM        : LongInt ;      //*특근시간외근무시간   */
      tss_OT_NGT_TM        : LongInt ;      //*특근야간근무시간     */
      tss_OT_NORMAL        : LongInt ;      //*특근통상야근         */
      tss_OT_PTM_WTM       : LongInt ;      //*특근시간제근무시간   */
      tss_OT_PTM_OTM       : LongInt ;      //*특근시간제시간외시간 */
      tss_OT_TM1           : LongInt ;      //*특근기타시간1        */
      tss_OT_TM2           : LongInt ;      //*특근기타시간2        */
      tss_OT_TM3           : LongInt ;      //*특근기타시간3        */
      tss_OT_TM4           : LongInt ;      //*특근기타시간4        */
      tss_ABS_DAYS         : LongInt ;      //*결근일수             */

      tss_UNPAY_DAYS       : LongInt ;      //*             */
      tss_RETRO_DAYS       : LongInt ;      //*             */
      tss_D_LAZY_DAYS      : LongInt ;      //*             */
      tss_ABS_ALW          : LongInt ;      //*             */
      tss_UNPAY_ALW        : LongInt ;
      tss_RETRO_ALW        : LongInt ;
      tss_D_LAZY_ALW       : LongInt ;      
      tss_RCV_AMT          : LongInt ;

      tss_PYMT_HUND        : LongInt ;      //*본봉100%             01 */
      tss_PYMT_BON         : LongInt ;      //*본봉                 02 */                
      tss_DUTY_ALW         : LongInt ;      //*직책수당             03 */            
      tss_JOB_ALW          : LongInt ;      //*직무수당             04 */            
      tss_TRT_ALW          : LongInt ;      //*진료수당             05 */            
      tss_PRTRT_ALW        : LongInt ;      //*지정진료수당         06 */        
      tss_TECH_ALW         : LongInt ;      //*기술수당             07 */            
      tss_MNTR_ALW         : LongInt ;      //*출납수당             08 */            
      tss_SPEC_ALW         : LongInt ;      //*별정수당             09 */            
      tss_AUDT_ALW         : LongInt ;      //*감사수당             10 */            
      tss_SEC_ALW          : LongInt ;      //*비서수당             11 */            
      tss_LDR_ALW          : LongInt ;      //*반장수당             12 */            
      tss_FXMN_ALW         : LongInt ;      //*정액수당             13 */            
      tss_LTERM_ALW        : LongInt ;      //*장기근속수당         14 */        
      tss_LVSPRT_ALW       : LongInt ;      //*가계보조수당         15 */        
      tss_MEAL_SPRT_M      : LongInt ;      //*급식보조비           16 */
      tss_TRAF_SPRT_M      : LongInt ;      //*교통보조비           17 */          
      tss_FAMLY_ALW        : LongInt ;      //*가족수당             18 */            
      tss_DNGR_ALW         : LongInt ;      //*위험수당             19 */            
      tss_DWOO_ALW         : LongInt ;      //*대우수당                */
      tss_OTH1_ALW         : LongInt ;      //*기타수당1            20 */           
      tss_OTH2_ALW         : LongInt ;      //*기타수당2            21 */
      tss_OTH3_ALW         : LongInt ;      //*기타수당3            22 */
      tss_OTH4_ALW         : LongInt ;      //*기타수당3            22 */
      tss_OTH5_ALW         : LongInt ;      //*기타수당3            22 */
      tss_BNS_ALW          : LongInt ;      //*기타수당3            22 */
      tss_SDAY_ALW         : LongInt ;      //*기타수당3            22 */
      tss_WFARE_ALW        : LongInt ;      //*기타수당3            22 */
      tss_OTHER_PY1        : LongInt ;      //*기타지급1            23 */
      tss_OTHER_PY2        : LongInt ;      //*기타지급2            24 */
      tss_OTHER_PY3        : LongInt ;      //*기타지급2            24 */
      tss_TEEN_FEE         : LongInt ;      //*중고학자금           25 */          
      tss_UNIV_SPRT        : LongInt ;      //*대학학비보조         26 */        
      tss_PRMT_ALW         : LongInt ;      //*업무보조비           */          
      tss_HOLI_ALW         : LongInt ;      //*휴일근무수당         28 */        
      tss_OT_ALW           : LongInt ;      //*시간외수당           29 */
      tss_NGT_ALW          : LongInt ;      //*야간근무수당         30 */
      tss_NNGT_ALW         : LongInt ;      //*통상야근수당         31 */        
      tss_PTM_PTMPY        : LongInt ;      //*시간제시간급         32 */
      tss_PTM_PMMPY        : LongInt ;      //*시간제시간급         32 */

      tss_PTM_OTPY         : LongInt ;      //*시간제ＯＴ수당       */
      tss_BNS              : LongInt ;      //*상여금               34 */              
      tss_SPC_BNS          : LongInt ;      //*특별상여금           35 */          
      tss_PTRAIN_MN        : LongInt ;      //*체력단련비           36 */
      tss_ATT_ALW          : LongInt ;      //*정근수당             37 */            
      tss_INCNTIV          : LongInt ;      //*성과급               38 */              
      tss_NOREST_ALW       : LongInt ;      //*연월차수당           39 */          
      tss_PY_GATAX         : LongInt ;      //*급여갑근세           */          
      tss_PY_TAX_D         : LongInt ;      //*급여세액공제         */        
      tss_PY_FUND_MN       : LongInt ;      //*급여기금출연금       */      
      tss_PY_GATAX_C       : LongInt ;      //*갑근세징수액         */        
      tss_PY_RES_TAX       : LongInt ;      //*급여주민세           */          
      tss_BNS_GATAX        : LongInt ;      //*상여갑근세           */          
      tss_BNS_TAX_D        : LongInt ;      //*상여세액공제         */        
      tss_BNS_FUND_MN      : LongInt ;      //*상여기금출연         */        
      tss_BNS_GATAX_C      : LongInt ;      //*상여갑근세징수       */      
      tss_BNS_RES_TAX      : LongInt ;      //*상여주민세           */          
      tss_JAEH_SVG         : LongInt ;      //*재형저축             */            
      tss_WKER_SVG         : LongInt ;      //*근로자장기저축       */      
      tss_RURAL_TAX        : LongInt ;      //*농어촌특별세         */        
      tss_EXEMPT           : LongInt ;      //*비과세               */
      tss_TEACH_MN         : LongInt ;      //*교원공제금           */          
      tss_TEACH_LND        : LongInt ;      //*교원공제대출         */        
      tss_NPEN_MONY        : LongInt ;      //*국민연금             */            
      tss_CAREINS_MN       : LongInt ;      //*의료보험료           */          
      tss_VILBNK_RPY       : LongInt ;      //*마을금고상환         */        
      tss_UNFEE_DED        : LongInt ;      //*노조회비             */            
      tss_DON_DED          : LongInt ;      //*기숙사비             */            
      tss_LFUND_DED        : LongInt ;      //*장기발전기금         */        
      tss_ASCN_DED         : LongInt ;      //*간호협회비           */          
      tss_HAMSU_DED        : LongInt ;      //*함수회비             */
      tss_PARKI_DED        : LongInt ;      //*주차요금             */
      tss_BNKLN_DED        : LongInt ;      //*은행대출상환         */        
      tss_DONAT_MONY       : LongInt ;      //*기부금               */              
      tss_OTH_TENNIS       : LongInt ;      //*기타테니스           */          
      tss_OTH_DR           : LongInt ;      //*기타의국             */            
      tss_OTH_INLAB        : LongInt ;      //*기타내과임상         */        
      tss_OTH_D_MN1        : LongInt ;      //*기타공제금액1        */       
      tss_OTH_PY1          : LongInt ;      //*기타공제금액2        */
      tss_OTH_PY2          : LongInt ;      //*기타공제금액1        */
      tss_OTH_D_MN2        : LongInt ;      //*기타공제금액2        */       
      tss_DEPOSIT          : LongInt ;      //*정산예치금           */
      tss_BOOK_MAGA        : LongInt ;      //*도서잡지대           */
      tss_EMP_INS          : LongInt ;      //*고용보험             */
      tss_INDI_INS         : LongInt ;      //*산재보험             */
      tss_D_MONY_SUM       : LongInt ;      //*공제액계             */
      tss_PY_T_SUM         : LongInt ;      //*급여총액             */
      tss_NETINCOM         : LongInt ;      //*실수령액             */
      tss_CREDIT_FS        : LongInt ;      //*채권가압류           */
      tss_ONWTCH_MN        : LongInt ;      //*당직비               */
      tss_TVAC_BON         : LongInt ;      //*명절휴가비           */
      tss_STVAC_BON        : LongInt ;      //*여름휴가비           */
      tss_RSRCH_ALW        : LongInt ;      //*연구보조비           */
      tss_NT_TEACH_S       : LongInt ;      //*국고교원보조         */
      tss_FX_EDU_S         : LongInt ;      //*정액교육지원비       */
      tss_TEXT_RSRCH       : LongInt ;      //*교재연구비           */
      tss_PROF_RSRCH       : LongInt ;      //*교수직연구비         */
      tss_PROF_DENBN       : LongInt ;      //*교수직치과성과급     */
      tss_TVAC_WKALW       : LongInt ;      //*명절근무수당         */
      tss_SP_C_ALW         : LongInt ;      //*별정직책수당         */
      tss_SP_P_ALW         : LongInt ;      //*별정업무보조수당     */
      tss_SP_E_ALW         : LongInt ;      //*별정전문직수당       */
      tss_NORMAL_SAL       : LongInt ;      //*통상임금             */
      tss_CAREINS_NO       : String ;       //*의료보험증번호       */
      tss_NPEN_GRCD        : String ;       //*국민연금등급코드     */
      tss_NPEN_DCSN        : LongInt ;      //*국민연금결정액       */
      tss_TEACH_NUM        : LongInt ;      //*교원공제구좌수       */
      tss_PY_BNK_CD1       : String ;       //*지급은행코드1        */
      tss_PY_BOOK_1        : String ;       //*급여이체통장번호1    */
      tss_PY_BNK_CD2       : String ;       //*지급은행코드2        */
      tss_PY_BOOK_2        : String ;       //*급여이체통장번호2    */
      tss_B_RATE           : Double ;       //*상여지급율           */
      tss_EDIT_DT          : String ;       //*수정일               */
      tss_EDIT_ID          : String ;       //*수정자               */
      tss_NORMAL_SAL1      : LongInt  ;       //*  통상임금 계산용 변수             */
      tss_TRA_SPRT_ALW     : LongInt  ;
      tss_COO_TRT_ALW      : LongInt  ;
      tss_TEACH_NO         : String ;
      tss_RET_M_NY         : String ;
      tss_RET_DT           : String ;
      tss_WOBO_MN          : LongInt ;
      tss_IM_DANG_ALW      : LongInt ;
      tss_EM_DANG_ALW      : LongInt ;
      tss_RETCOM_ALW       : LongInt ;
      tss_RETCOM_D_MN      : LongInt ;
      tss_HEALTH_ALW       : LongInt ;
      tss_JD_ALW           : LongInt ;
      tss_JD_ALWCD         : String ;


implementation

end.
