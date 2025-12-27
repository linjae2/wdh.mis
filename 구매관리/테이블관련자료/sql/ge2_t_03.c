/* +----------------------------------------------------------------------------+ */
/* |    Module          :       ge2_t_03.c                                      | */
/* |    Server Name     :       ge2_t_03                                        | */
/* |    Functions       :                                                       | */
/* |                            MODIFICATION LOG                                | */
/* |    DATE            AUTHOR          DESCRIPTION                             | */
/* |  ---------       ----------       --------------------------------------   | */
/* |  1999.06.27        김홍찬         일반/통계약품등록                        | */
/* +----------------------------------------------------------------------------+ */

#include <stdlib.h>
#include <stdio.h>

/* Located in $ODEDIR/include */
#include <transac.h>
#include <dceinc.h>

#include "ge2_t_03_funcs.h"     /* TP 서버로 생성된 "server_name_funcs.h" 화일을 정의 */

#define BAD_MALLOC        -5
#define ERROR             -1
#define ERROR_TRANSACTION  0
#define NO_DATA_FOUND      0
#define SUCCESS            1

enum    IsTransactionState {Run, End}				IsTransaction = End;
enum	UpdateState {usInsert, usEdit, usDelete, usBrowse}	DataState;

/* +----------------------------------------------------------------------*/
/* |    Functions       : StartTransaction                              | */
/* |    Return Value    :                                               | */
/* |    Description     : Start the transaction                         | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
int StartTransaction(char *cModule) 
{
   char *cMsg;

   if (IsTransaction == Run) return(SUCCESS); /* Transaction 시작되어있다. */

   cMsg = (char *)dce_malloc(100);
   strcpy(cMsg, cModule);
   if  (begin_work(cMsg) <= ERROR_TRANSACTION) {
      dce_dbgwrite(DCE_LOG_ERROR, "Failed to begin transacation\n");
      abort_work();
      return(ERROR);
   }
   
   return(SUCCESS);
}

/* +----------------------------------------------------------------------*/
/* |    Functions       : CommitTransaction                             | */
/* |    Return Value    :                                               | */
/* |    Description     : Now commit the transaction                    | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
int CommitTransaction(void) 
{
   if (IsTransaction == Run) return(SUCCESS); /* Commint할 단계가 아니다. */

   if (!commit_work()) {
      dce_dbgwrite(DCE_LOG_ERROR, "Failed to commit transacation\n");
      return(ERROR);
   }
   
   dce_dbgwrite(DCE_LOG_DEBUG, "Transacation  Successful!\n");
   return(SUCCESS);
}

/* +----------------------------------------------------------------------*/
/* |    Functions       : CheckReturnValue                              | */
/* |    Return Value    :                                               | */
/* |    Description     : error check                                   | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
int CheckReturnValue(long irv, char *cMsg) 
{
   char *ErrMsg;

   ErrMsg = (char *)dce_malloc(100);

   if (irv <= ERROR) {
      abort_work();
      IsTransaction = End;
      sprintf(ErrMsg, "%s%d:%s%s", "ERROR!!! ====> ", irv, cMsg, "\n");
      dce_dbgwrite(DCE_LOG_ERROR, ErrMsg);
      return(ERROR);
   }

   if (irv == NO_DATA_FOUND) {
      abort_work();
      IsTransaction = End;
      sprintf(ErrMsg, "%s%d:%s%s", "No Data Found!!! ====> ", irv, cMsg, "\n");
      dce_dbgwrite(DCE_LOG_WARNING, ErrMsg);
      return(NO_DATA_FOUND);
   }

   return (SUCCESS);
}

/* +----------------------------------------------------------------------*/
/* |    Functions       : GetNextSEQ                                    | */
/* |    Return Value    :                                               | */
/* |    Description     : Get NextSEQ                                   | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
int GetNextSEQ(char  *SLP_CLS,
               char  *DEPT_CD,
               char  *YR) 
{
   int rv, rows;
   int *NextSEQ;
   
   rv = ges_sel_GESSSMNT(SLP_CLS, DEPT_CD, YR, &rows, &NextSEQ);
   if (CheckReturnValue(rv, "GetNextSEQ...1") <= NO_DATA_FOUND) return(ERROR);
   
   (*NextSEQ == 1) ? (rv = ges_ins_GESSSMNT(SLP_CLS, DEPT_CD, YR, *NextSEQ)) :
                     (rv = ges_upd_GESSSMNT(*NextSEQ, SLP_CLS, DEPT_CD, YR));
   if (CheckReturnValue(rv, "GetNextSEQ...2") <= NO_DATA_FOUND) return(ERROR);

   return(*NextSEQ);
}


int UpdateMode(char *Mode)
{
   if (strcmp(Mode, "I") == 0)      return(usInsert);	/* 입력 */
   else if (strcmp(Mode, "E") == 0) return(usEdit);	/* 수정 */
   else if (strcmp(Mode, "D") == 0) return(usDelete);	/* 삭제 */
   else                             return(usBrowse);	/* 하지 않는다 */
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : SetCalcGEUSDODT                                | */
/* |    Return Value    :                                                | */
/* |    Description     : 불출명세 사용량 다시 계산                      | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long SetCalcGEUSDODT(char  *TOUT_CLS,
                     char  *DEPT_CD,
                     char  *YR,
                     char  *ASSET_CLS,
                     char  *MTR_CD,
                     char  *MTR_SUBCD,
                     char  *DTE,
                     float fQty)
{
   long rv, i;
   float *fSeq;
   int rows;
   
   /* 해당일자 이후의 불출명세 조회-조정분내역 */
   rv = geu_sel_GEUSDODT(ASSET_CLS, MTR_CD, MTR_SUBCD, TOUT_CLS, DEPT_CD, YR, DTE,
                         &rows, &fSeq);
   if (rv <= ERROR) {
      CheckReturnValue(rv, "SetCalcGEUSDODT...geu_sel_GEUSDODT");
      return(rv);
   } else if (rv == NO_DATA_FOUND) return(SUCCESS);

   for (i = 0; i < rows; i++) { 
     /*해당일자 이후의 조정불출명세에 불출수량을 반영(+-) ( 불출수량 -(fQty금액)).*/
      rv = geu_upd_GEUSDODT_01(fQty, TOUT_CLS, DEPT_CD, YR, *(fSeq + i),
                               ASSET_CLS, MTR_CD, MTR_SUBCD);
      if (rv <= ERROR) {
         CheckReturnValue(rv, "SetCalcGEUSDODT...geu_upd_GEUSDODT_01");
         return(rv);
      }
   }
   
   return(SUCCESS);
}
/* +----------------------------------------------------------------------*/
/* |    Functions       : SetGEUSDLDT                                   | */
/* |    Return Value    :                                               | */
/* |    Description     : 사용부서품목별월통계                          | */
/* |    Special Logic   : DTE이후의 재고량 수정, 불출수량에도 반영      | */
/* +--------------------------------------------------------------------+ */
long SetGEUSDLDT(char  *DEPT_CD,
                 char  *MANA_DEPT_CD,
                 char  *ASSET_CLS,
                 char  *MTR_CD,
                 char  *MTR_SUBCD,
                 char  *DTE,
                 float fInQty,		/* 입고누계 */
                 float fOutQty, 	/* 출고누계 */
                 float fBackInQty,      /* 반입누계 */
                 float fAdjQty,		/* 조정누계 */
                 float fOcsQty)		/* OCS불출누계 */

{
   long rv;
   int rows;
   float fQty, fStck = 0;
   double *fsStck;
   
   fQty = fInQty - fOutQty + fBackInQty - fAdjQty - fOcsQty;
   printf("fQty = %f in SetGEUSDLDT +- \n",fQty);
   
   /* 해당일자 일통계 수정 */
   rv = gen_upd_GEUSDLDT(fQty, fInQty, fOutQty, fBackInQty, 0, fAdjQty, 0, fOcsQty,
                         DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   
   if (rv == NO_DATA_FOUND) {
      /* 해당일 직전일 이월 재고수량 구하기 */	
      rv = gen_sel_GEUSDLDT(DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, 
                            &rows, &fsStck);
      if (rv < NO_DATA_FOUND) {
    	 dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN gen_sel_GEUSDLDT\n");
       	 return(rv);
      }
      else if (rv > 0) fStck = fsStck[0];
      else if (rv == 0) fStck = 0;
      
      fStck += fQty; 
   
      /* 해당일자 일통계 신규등록 */
      rv = gen_ins_GEUSDLDT(DEPT_CD, MANA_DEPT_CD, 
                            ASSET_CLS, MTR_CD, MTR_SUBCD, DTE,
                            fStck, fInQty, fOutQty, fBackInQty, 0, fAdjQty, 0, fOcsQty);
      if (rv <= NO_DATA_FOUND) {
         dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN gen_ins_GEUSDLDT\n");
         return(rv);
     }
   }

   /* 해당일자 이후 일통계에 대해 재고량 수정, 불출수량에도 반영 */
   rv = gen_upd_GEUSDLDT_01(fQty, fQty, DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   if (rv < ERROR) return(rv);

   return(SUCCESS);
}

/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_03_019                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 사용부서 일반/통계약품사용량                   | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long ge2_t_03_019(char  *TOUT_CLS,              /* 사용부서 불출번호 */
                  char  *DEPT_CD,           
                  char  *YR,                
                  char  *SEQ,               
                  char  *TOUT_DTE,              /* 불출 일자 */
                  char  *TOUT_CLS_CD,           /* 불출구분코드 */
                  char  *BACK_YN,               /* 조정:A 통계:B */
                  char  *REAL_CALC_YN,		/* 불출명세의 사용량 Y:다시 계산, N:하지 않는다, O:불출이다. */
                  float MTR_CNT,                /* 명세 총 수량 */
                  float COUNT,                  /* 명세 수정수량 */
                  char  *ID,                    /* 수정자 */
                  char  *USER_DATE,             /* 수정일 */
                  char  *MST_SAVE,              /* 공통 수정 여부 */
                  char  **ASSET_CLS,            /* 물품코드 */
                  char  **MTR_CD,           
                  char  **MTR_SUBCD,        
                  char  **LINE_NO,          
                  char  **MGT_DEPT,             /* 관리부서 */
                  char  **QTY,                  /* 수량 */
                  char  **oldQTY,               /* 수정전 수량 */
                  char  **REAL_QTY,             /* 명세 실재고량:GE5105T0만 사용*/
                  char  **DMD_QTY,              /* 청구수량 */
                  char  **STATE_FLG  		/* 명세 상태 */
                  )           
{
   long rv, i;
   int NextSEQ;
   char TOUT_NO[15], ENDFLG[1], sToutClsCd[1], **NewQty, **MaxLineNo;
   
   float fQty, fQtySum = 0;
   
   if (StartTransaction("ge2_t_03_019") <= ERROR_TRANSACTION) return(ERROR);
   IsTransaction = Run;
   
   /* 전표번호 구하기 공통 */
   if (strcmp(SEQ, "0") == 0) {/* insert */
      NextSEQ = GetNextSEQ(TOUT_CLS, DEPT_CD, YR);
      if (CheckReturnValue(NextSEQ, "ge2_t_03_019...순번") <= NO_DATA_FOUND) return(NextSEQ);
   } else /* edit */
      NextSEQ = atoi(SEQ);

   /* 사용부서불출공통(GEUSDOCT)처리 */
   sToutClsCd[0] = '\0';
   if (strcmp(TOUT_CLS_CD, "X") != 0) strcpy(sToutClsCd, TOUT_CLS_CD);

   switch(UpdateMode(MST_SAVE)) {
      case usInsert :
         rv = geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                               TOUT_DTE, BACK_YN,
                               (int)MTR_CNT, sToutClsCd, ID, USER_DATE);
         break;
      case usEdit :
         rv = geu_upd_GEUSDOCT(TOUT_DTE, (int)MTR_CNT, sToutClsCd,
                               TOUT_CLS, DEPT_CD, YR, NextSEQ);
         break;
      case usDelete :
         rv = geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ);
         break;
      default : rv = NO_DATA_FOUND;
   }
   if (CheckReturnValue(rv, "ge2_t_03_019...사용부서불출공통") <= NO_DATA_FOUND) return(rv);
   
   printf("사용부서불출공통완료 !!!\n");   
   
   for (i = 0; i < COUNT; i++) {
   	
      printf("MTR_CD = %s,\t QTY = > %s\n", MTR_CD[i], QTY[i]);
      rv = get_trunc_qty(atof(QTY[i]), &NewQty);
      QTY[i] = NewQty[0];
            printf("MTR_CD = %s,\t NewQty = > %s\n", MTR_CD[i], QTY[i]);
      /* 사용부서불출명세(GEUSDODT)처리 */
      switch(UpdateMode(STATE_FLG[i])) {
         case usInsert :
            printf("MTR_CD = %s,\t line_no = > %s\n", MTR_CD[i], LINE_NO[i]);
            
            rv = geu_sel_GEUSDODT_01(TOUT_CLS, DEPT_CD, YR, NextSEQ, &MaxLineNo);
            if (rv <= NO_DATA_FOUND){
               dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDODT_01.\n");
               abort_work();
               return(rv);
            }     
            
                              
            rv = geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                                  atoi(MaxLineNo[0]), *(ASSET_CLS + i),
                                  *(MTR_CD + i), *(MTR_SUBCD + i), atof(*(QTY + i)), 
                                  atof(*(REAL_QTY + i)), atof(*(DMD_QTY + i)));
            
            /*rv = geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                                  atoi(*(LINE_NO + i)), *(ASSET_CLS + i),
                                  *(MTR_CD + i), *(MTR_SUBCD + i), atof(*(QTY + i)), 
                                  atof(*(REAL_QTY + i)), atof(*(DMD_QTY + i)));
            */            
            printf("rv = %d\n", rv);
            fQty = atof(*(QTY + i));
            break;
         case usEdit :
            rv = geu_upd_GEUSDODT(atof(*(QTY + i)), atof(*(REAL_QTY + i)), atof(*(DMD_QTY + i)), 
                                  TOUT_CLS, DEPT_CD, YR, NextSEQ,
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
            fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
            break;
         case usDelete :
            rv = geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
            fQty = atof(*(QTY + i)) * -1;
            break;
         default : rv = NO_DATA_FOUND;
      }
      if (CheckReturnValue(rv, "ge2_t_03_019...사용부서불출명세") <= NO_DATA_FOUND) return(rv);
      
      printf("사용부서불출명세 완료!!!\n");   
      
      
      /* 해당일자 이후의 조정분 불출 명세 사용량 다시 계산(실재고 조정일때) 
          왜? 그 당시 설정한 실재고량을 맞추기 위해 (서울대병원 배병헌)
         수량 (QTY = QTY -(fQty))                                 */
      if (strcmp(REAL_CALC_YN, "Y") == 0) {
         rv = SetCalcGEUSDODT(TOUT_CLS, DEPT_CD, YR,
                              *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i), TOUT_DTE, fQty);
         if (CheckReturnValue(rv, "ge2_t_03_019...명세DTE이후") <= ERROR) return(rv);
      }

      fQtySum += fQty;

      /* 사용부서재고원장(GEUSDSTT)수정 현재고량, 최종불출일자  */
      rv = geu_upd_GEUSDSTT_04(fQty, TOUT_DTE, DEPT_CD, *(MGT_DEPT + i),
                               *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i)); 
      if (rv == NO_DATA_FOUND) 
         /* 사용부서 재고원장 신규등록 */
         rv = geu_ins_GEUSDSTT(DEPT_CD,  *(MGT_DEPT + i),
                               *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                               fQty, TOUT_DTE, 0);  
      if (CheckReturnValue(rv, "ge2_t_03_019...사용부서재고물품") <= NO_DATA_FOUND) return(rv);
      printf("사용부서재고원장 완료!!!\n");     
      
      /* 사용부서품목별일통계 */
      if (strcmp(REAL_CALC_YN, "O") != 0)  /* 불출이 아닐경우(조정누계) */
         rv = SetGEUSDLDT(DEPT_CD, *(MGT_DEPT + i),*(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),TOUT_DTE,      
                          0, 0, 0, fQty, 0);       /*조정수량*/
                          /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/
      else 
         /* 불출누계 */
         rv = SetGEUSDLDT(DEPT_CD, *(MGT_DEPT + i), *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i), TOUT_DTE, 
                          0, fQty, 0, 0, 0); /*불출수량*/
                          /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/


      if (CheckReturnValue(rv, "ge2_t_03_019...사용부서품목별일통계") <= NO_DATA_FOUND) return(rv);
      printf("사용부서일통계!!!\n");      
   } /* for end */

   IsTransaction = End;
   if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
   return(NextSEQ);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_03_020                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 사용부서 OCS 사용량 등록생성                   | */
/* |    Special Logic   :  OCS사용량을 불출량으로 반영                   | */
/* +---------------------------------------------------------------------+ */
long ge2_t_03_020(char  *TOUT_CLS,              /* 사용부서 불출번호 */
                  char  *DEPT_CD,           
                  char  *YR,                
                  char  **TOUT_DTE,              /* 사용 일자 */
                  char  *TOUT_CLS_CD,           /* 불출구분코드 */
                  char  *BACK_YN,               /*  */
                  float MTR_CNT,                /* 명세 총 수량 */
                  char  *ID,                    /* 수정자 */
                  char  *USER_DATE,             /* 수정일 */
                  char  **ASSET_CLS,            /* 물품코드 */
                  char  **MTR_CD,           
                  char  **MTR_SUBCD,        
                  char  **MGT_DEPT,             /* 관리부서 */
                  char  **QTY,                  /* 수량 */
                  char  **STATE_FLG){  		/* 명세 상태 */
  long rv, i, j;
  int  NextSEQ ;
  char ToutDte[10];
   
  if (StartTransaction("ge2_t_03_020") <= ERROR_TRANSACTION) return(ERROR);
   
  IsTransaction = Run;
  memset(ToutDte,0x00,10);
  ToutDte[0] = '\0';
   
  j = 1;
   
  for (i = 0;i < MTR_CNT;i++){
    if (strcmp(ToutDte, TOUT_DTE[i]) == 0){ 
      j++; /* mtr_cnt */
      rv = geu_upd_GEUSDOCT01(j, TOUT_CLS, DEPT_CD, YR, NextSEQ);
    } 
    else{
      j = 1;
      /* 순번구하기 공통 */
      NextSEQ = GetNextSEQ(TOUT_CLS, DEPT_CD, YR);
      if (CheckReturnValue(NextSEQ, "ge2_t_03_019...순번") <= NO_DATA_FOUND)
        return(ERROR);
      rv = geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ, TOUT_DTE[i], BACK_YN,
                            j, "9", ID, USER_DATE); /* 9 : OCS 사용량 <- tout_cls_cd */
    }        

    /*--- 사용부서불출명세 ---*/                         
    rv = geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, j , ASSET_CLS[i],
                          MTR_CD[i], MTR_SUBCD[i], atof(QTY[i]), 0, 0); 
                          
    if (CheckReturnValue(rv, "ge2_t_03_020...사용부서불출명세") <= NO_DATA_FOUND)
      return(rv);
                            
    /*--- 사용부서재고물품 ---*/                         
    rv = geu_upd_GEUSDSTT_04(atof(QTY[i]), TOUT_DTE[i], DEPT_CD, MGT_DEPT[i],
                             ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
    if (rv == NO_DATA_FOUND) 
      rv = geu_ins_GEUSDSTT(DEPT_CD, MGT_DEPT[i], ASSET_CLS[i], MTR_CD[i],
                            MTR_SUBCD[i], atof(QTY[i]), TOUT_DTE[i], 0);
    if (CheckReturnValue(rv, "ge2_t_03_020...사용부서재고물품") <= NO_DATA_FOUND)
      return(rv);

    /*--- 사용부서품목별일통계 ---*/                         
    rv = SetGEUSDLDT(DEPT_CD, MGT_DEPT[i],ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                     TOUT_DTE[i], 0, atof(QTY[i]), 0, 0, 0); 
                     /*OCS사용량을 불출량으로 반영*/
                     /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/
    if (CheckReturnValue(rv, "ge2_t_03_020...사용부서품목별일통계") <= NO_DATA_FOUND)
      return(rv);

    strcpy(ToutDte,TOUT_DTE[i]);
  }	

  IsTransaction = End;
  if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
  return(SUCCESS);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_03_021                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 사용부서 OCS 사용량 수정/삭제 	         | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long ge2_t_03_021(char  *TOUT_CLS,              /* 사용부서 불출번호 */
                  char  *DEPT_CD,           
                  char  *YR,                
                  char  *TOUT_DTE,              /* 불출 일자 */
                  char  *TOUT_CLS_CD,           /* 불출구분코드= 9 */
                  char  *BACK_YN,               /* BACK_YN => 0: 약품,1: 방사선재료,2: 진료/처지재료, 3: 수술장재료 */
                  float MTR_CNT,                /* 명세 총 수량 */
                  float COUNT,                  /* 명세 수정수량 */
                  char  *ID,                    /* 수정자 */
                  char  *USER_DATE,             /* 수정일 */
                  char  *MST_SAVE,              /* 공통 수정 여부 */
                  char  **ASSET_CLS,            /* 물품코드 */
                  char  **MTR_CD,           
                  char  **MTR_SUBCD,        
                  char  **LINE_NO,          
                  char  **MGT_DEPT,             /* 관리부서 */
                  char  **QTY,                  /* 수량 */
                  char  **oldQTY,               /* 수정전 수량 */
                  char  **STATE_FLG){  		/* 명세 상태 */
  long  rv, i;
  int   NextSEQ;
  float fQty, fQtySum = 0;
  char  **sYR, **sSEQ, **MaxLineNo;
   
  if (StartTransaction("ge2_t_03_021") <= ERROR_TRANSACTION) return (ERROR);
   
  IsTransaction = Run;
   
  /* --  순번구하기--
    불출일자와 불출구분코드(='9')와 
    상태(0: 약품, 1: 방사선, 2: 진료처치, 3: 수술장)를 가지고 불출번호를 조회 */
  rv = geu_sel_GEUSDOCT(TOUT_DTE, DEPT_CD, TOUT_CLS, "9", BACK_YN, &sYR, &sSEQ);
   
  if (CheckReturnValue(rv, "ge2_t_03_021...순번") <= NO_DATA_FOUND) return(rv);

  /* 사용부서불출공통 */
  switch(UpdateMode(MST_SAVE)) {
    case usEdit:
      rv = geu_upd_GEUSDOCT(TOUT_DTE, (int)MTR_CNT, TOUT_CLS_CD,
                            TOUT_CLS, DEPT_CD, sYR[0], atoi(sSEQ[0]));
      break;
    case usDelete:
      rv = geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, sYR[0], atoi(sSEQ[0]));
      break;
    default: rv = NO_DATA_FOUND;
  }
  if (CheckReturnValue(rv, "ge2_t_03_021...사용부서불출공통") <= NO_DATA_FOUND)
    return(rv);

  for (i = 0;i < COUNT;i++){
    /* 사용부서불출명세 */
    switch(UpdateMode(STATE_FLG[i])){
      case usEdit:
        rv = geu_upd_GEUSDODT(atof(QTY[i]), 0, 0, TOUT_CLS, DEPT_CD, sYR[0],
                              atoi(sSEQ[0]), ASSET_CLS[i], MTR_CD[i], 
                              MTR_SUBCD[i]);
        fQty = atof(QTY[i]) - atof(oldQTY[i]);
        break;
      case usDelete:
        rv = geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, sYR[0], atoi(sSEQ[0]),
                              ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
        fQty = atof(QTY[i]) * -1;
        break;
      case usInsert:
       	rv = geu_sel_GEUSDODT_01(TOUT_CLS, DEPT_CD, sYR[0], atoi(sSEQ[0]), &MaxLineNo);
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDODT_01.\n");
          abort_work();
          return(rv);
        }      
        rv = geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, sYR[0], atoi(sSEQ[0]),
                              atoi(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],  
                              MTR_SUBCD[i], atof(QTY[i]), 0, 0);           
        fQty = atof(QTY[i]);
        break;
      default: rv = NO_DATA_FOUND;
    }
    if (CheckReturnValue(rv, "ge2_t_03_021...사용부서불출명세") <= NO_DATA_FOUND)
      return(rv);

    fQtySum += fQty;

    /* 사용부서재고물품 */
    rv = geu_upd_GEUSDSTT_04(fQty, TOUT_DTE, DEPT_CD, MGT_DEPT[i], ASSET_CLS[i],
                             MTR_CD[i], MTR_SUBCD[i]);
    if (rv == NO_DATA_FOUND) 
      rv = geu_ins_GEUSDSTT(DEPT_CD, MGT_DEPT[i], ASSET_CLS[i], MTR_CD[i],
                            MTR_SUBCD[i], fQty, TOUT_DTE, 0);
    if (CheckReturnValue(rv, "ge2_t_03_021...사용부서재고물품") <= NO_DATA_FOUND)
      return(rv);

    /* 사용부서품목별일통계 */
    rv = SetGEUSDLDT(DEPT_CD, MGT_DEPT[i], ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                     TOUT_DTE, 0, fQty, 0, 0, 0);/*OCS사용량을 불출량으로 반영*/
                     /*①입고누계,②출고누계,③반입누계,④조정누계,⑤OCS불출누계*/
    if (CheckReturnValue(rv, "ge2_t_03_021...사용부서품목별일통계") <= NO_DATA_FOUND)
      return(rv);
  } /* for end */

  IsTransaction = End;
  if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
  return(SUCCESS);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_03_022                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 통계약품 집계관리 생성/수정 		         | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long ge2_t_03_022(char *ROW_CNT, 
		  char *USE_DEPT_CD, 
		  char *MANA_DEPT_CD, 
		  char *DTE, 
		  char *INS_UPD, 
		  char *ID, 
		  char *USER_DTE,
		  char **ASSET_CLS, 
		  char **MTR_CD, 
		  char **MTR_SUBCD, 
		  char **IN_QTY, 
		  char **OUT_QTY, 
		  char **BACK_QTY,
		  char **BACK_QTY_MINUS,
		  char **EMG_BACK_QTY,
		  char **N1, 
		  char **NOR, 
		  char **DAY, 
		  char **EVE, 
		  char **N2, 
		  char **DMG_QTY, 
		  char **DMG_SUM_QTY, 
		  char **DMG_SUM_QTY_MINUS,
		  char **REAL_STCK,
		  char **USE_QTY, 
		  char **USE_QTY_MINUS, 
		  char **BEFORE_QTY, 
		  char **CURR_QTY, 
		  char **STCK, 
		  char **STCK_MINUS,
		  char **T, 
		  char **Y, 
		  char **D,
		  char **STATEFLG,
		  char *TOUT_CLS_CD,
		  char *YR){
  long  rv =0, rc=0, rm = 0, rt = 0, re = 0, i, j, count;
  int   NextSEQ, NextSEQC, IsExist=0, IsExistC=0, mtrcnt = 1;
  float DiffQty =0, d, y, t, UseDiff  ;
  char  **oldDte, **BeforeQty, **Stck, **CurrQty, **AssetCls, **MtrCd,
        **MtrSubCd, **BeforeT, **Seq, **SeqC, **NewSeq, ** NewSeqC, **oldCurrQty, 
        **oldStck, **oldT, **NextDte, **MaxLineNo; 

  if (begin_work("ge2_t_03_022") <= 0){
    dce_dbgwrite(DCE_LOG_ERROR, "Failed to begin transacation - \n");
    abort_work();
    return(ERROR);
  }
  /* 순번구하기 공통 */ /*TOUT_CLS_CD : 1: 주사, 2: 산제*/
  rc = geu_sel_GEUSDOCT_01(DTE, "S", USE_DEPT_CD, TOUT_CLS_CD, &Seq);
  if (rc < NO_DATA_FOUND){
    dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_sel_GEUSDOCT_01.\n");
    abort_work();
    return(rc);
  } 
  else if (rc == 0){
    rv  =  ges_sel_GESSSNMT("S", USE_DEPT_CD,YR,&NewSeq);
    if (strcmp(NewSeq[0],"1") == 0){
      rv  =  ges_ins_GESSSNMT("S",USE_DEPT_CD,YR,atof(NewSeq[0]));
      if (rv <= 0){
      	dce_dbgwrite(DCE_LOG_ERROR,"Error in Selecting from GESSSNMT- 003.\n");
       	abort_work();
       	return(rv);
      }
    }
    else{
      rv  =  ges_upd_GESSSNMT(atof(NewSeq[0]),"S",USE_DEPT_CD,YR);
      if (rv <= 0){
        dce_dbgwrite(DCE_LOG_ERROR,
                     "Error in Updating GESSSNMT with New SEQ - 003.\n");
       	abort_work();
       	return(rv);
      }
    } 
    IsExist = 1; /*사용부서 불출공통테이블에 이전자료가 없다 = 1, 있다 = 0*/ 
    NextSEQ = atof(NewSeq[0]);
    rv = geu_ins_GEUSDOCT("S", USE_DEPT_CD, YR, NextSEQ, DTE, "", atoi(ROW_CNT), 
                          TOUT_CLS_CD, ID, USER_DTE);
                          /*TOUT_CLS_CD:1-주사,2-산제*/
    if (rv <= 0){
      dce_dbgwrite(DCE_LOG_ERROR,"Error in geu_ins_GEUSDOCT - .\n");
      abort_work();
      return(rv); 
    }
  }
  else if (rc > 0 )  NextSEQ = atoi(Seq[0]);

  /* 순번구하기 공통- 반납 */ /*TOUT_CLS_CD : 1: 주사, 2: 산제*/
  rc = geu_sel_GEUSDICT_01(DTE, "C", USE_DEPT_CD, TOUT_CLS_CD, &SeqC);
  if (rc < NO_DATA_FOUND){
    dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_sel_GEUSDICT_01.\n");
    abort_work();
    return(rc);
  }
  else if (rc == 0){
    rv  =  ges_sel_GESSSNMT("C", USE_DEPT_CD,YR,&NewSeqC);
    if (strcmp(NewSeqC[0],"1") == 0){
      rv  =  ges_ins_GESSSNMT("C", USE_DEPT_CD, YR, atof(NewSeqC[0]));
      if (rv <= 0){
      	dce_dbgwrite(DCE_LOG_ERROR,"Error in Selecting from GESSSNMT- 003.\n");
       	abort_work();
       	return(rv);
      }
    }
    else{
      rv = ges_upd_GESSSNMT(atof(NewSeqC[0]),"C", USE_DEPT_CD, YR);
      if (rv <= 0){
       	dce_dbgwrite(DCE_LOG_ERROR,
       	             "Error in Updating GESSSNMT with New SEQ - 003.\n");
       	abort_work();
       	return(rv);
      }
    } 
    IsExistC = 1; /*사용부서 불출공통테이블에 이전자료가 없다 = 1, 있다 = 0*/ 
    NextSEQC = atof(NewSeqC[0]);
       
  }
  else if (rc > 0 )  NextSEQC = atoi(SeqC[0]);

  count = atoi(ROW_CNT);
  for (i = 0; i < count; i++){
  	
        
        printf(" ASSET_CLS[%d] = %s] \n", i, ASSET_CLS[i]);
        printf(" MTR_CD   [%d] = %s] \n", i, MTR_CD   [i]);
        printf(" MTR_SUBCD[%d] = %s] \n", i, MTR_SUBCD[i]);
        printf(" USE_QTY  [%d] = %s] \n", i, USE_QTY  [i]);
        printf(" CURR_QTY [%d] = %s] \n", i, CURR_QTY [i]);  	
  	
    if (strcmp(INS_UPD,"I")==0){
      /* 사용수량--*/ 
      if (IsExist == 0 ){ /* 이전 자료가 있으므로 불출명세  UPDATE */        
                
        rv = geu_upd_GEUSDODT_02(atof(USE_QTY[i]), atof(CURR_QTY[i]), "S",
                                 USE_DEPT_CD, YR, NextSEQ, ASSET_CLS[i],
                                 MTR_CD[i], MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDODT_02.\n");
	  abort_work();
       	  return(rv);   
        }
        else if (rv == 0){
       	  re = geu_sel_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,&MaxLineNo);
          if (re <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDODT_01.\n");
            abort_work();
            return(re);
	  }
      	  rc = geu_ins_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,
      	                           atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i], 
      	                           MTR_SUBCD[i], atof(USE_QTY[i]), 
      	                           atof(CURR_QTY[i]));
 	  if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT_01.\n");
            abort_work();
       	    return(rc);
	  }
       	    	
/*
          rc = geu_ins_GEUSDODT_01("S",USE_DEPT_CD, YR, NextSEQ, i, ASSET_CLS[i],
      	                           MTR_CD[i], MTR_SUBCD[i], atof(USE_QTY[i]), 
      	                           atof(CURR_QTY[i]));
 	  if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT_01.\n");
            abort_work();
       	    return(rc);
	  }
*/
        }
      } 
      if (IsExist == 1){/* 이전 자료가 없으므로 불출명세  insert */
        rv = geu_ins_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ, i, ASSET_CLS[i],
                                 MTR_CD[i], MTR_SUBCD[i], atof(USE_QTY[i]), 
                                 atof(CURR_QTY[i]));
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT.\n");
          abort_work();
          return(rv);
        }
      }
      /* 반납수량--*/ 
      if (IsExistC == 0 ){ /* 이전 자료가 있으므로 입고명세  UPDATE */
        rv = geu_upd_GEUSDIDT_02(atof(BACK_QTY[i]), "C", USE_DEPT_CD, YR,
                                 NextSEQC, ASSET_CLS[i], MTR_CD[i], 
                                 MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDIDT_02.\n");
          abort_work();
          return(rv);   
        }
        else if (rv == 0){
          re = geu_sel_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC, &MaxLineNo);
          if (re <= NO_DATA_FOUND){
  	    dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_sel_GEUSDIDT_01.\n");
            abort_work();
            return(re);
          }
          rc = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC,
                                   atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],
                                   MTR_SUBCD[i], atof(BACK_QTY[i]));
/*
          if (strcmp(BACK_QTY[i],"0")!=0){
            rc = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC, mtrcnt,
                                     ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], 
      	                             atof(BACK_QTY[i]));
*/
          if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSDODT_01.\n");
	    abort_work();
            return(rc);
          }
/*
          }
          mtrcnt += 1;
*/
        }
      } 
      if (IsExistC == 1){
      	/*이전자료가 없고 반납수량이 0보다 큰경우-입고명세insert*/
/*
        if (strcmp(BACK_QTY[i],"0")!=0){
*/
        rv = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC, mtrcnt,
                                 ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], 
                                 atof(BACK_QTY[i]));
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSDIDT_01.\n");
          abort_work();
          return(rv);
        }
        mtrcnt += 1;
/*
        }
*/
      }
         
      /* 1.통계약품정보테이블 Insert - 하루에 두번이상 작업*/
      rv = geu_upd_GEUSSTDT(atof(IN_QTY[i]), atof(OUT_QTY[i]), atof(BACK_QTY[i]),
                            atof(EMG_BACK_QTY[i]),atof(N1[i]), atof(NOR[i]), 
                            atof(DAY[i]), atof(EVE[i]), atof(N2[i]),
                            atof(DMG_QTY[i]), atof(DMG_SUM_QTY[i]), 
                            atof(REAL_STCK[i]), atof(USE_QTY[i]), 
                            atof(BEFORE_QTY[i]), atof(CURR_QTY[i]), 
                            atof(STCK[i]), atof(T[i]), atof(Y[i]), atof(D[i]), 
                            ID, USER_DTE, TOUT_CLS_CD, DTE, USE_DEPT_CD, 
                            MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
      if (rv < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_upd_GEUSSTDT.\n");
        abort_work();
        return(rv);
      }
      if (rv == 0){ 
        rv = geu_ins_GEUSSTDT(DTE, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                              MTR_CD[i], MTR_SUBCD[i], atof(IN_QTY[i]), 
                              atof(OUT_QTY[i]), atof(BACK_QTY[i]), 
                              atof(EMG_BACK_QTY[i]), atof(N1[i]), atof(NOR[i]),
                              atof(DAY[i]), atof(EVE[i]),atof(N2[i]),
                              atof(DMG_QTY[i]), atof(DMG_SUM_QTY[i]), 
                              atof(REAL_STCK[i]),atof(USE_QTY[i]), 
                              atof(BEFORE_QTY[i]), atof(CURR_QTY[i]),
                              atof(STCK[i]), atof(T[i]), atof(Y[i]), atof(D[i]),
                              ID, USER_DTE, TOUT_CLS_CD);
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSSTDT.\n");
          abort_work();
          return(rv);
        }
      }
      /* 2. 사용부서품목별일통계 Insert */
      rv = SetGEUSDLDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], 
                       MTR_SUBCD[i], DTE, 0, atof(USE_QTY[i]), atof(BACK_QTY[i]),
                       0, /*DiffQty*/ 0); 
      /*OCS사용량을 불출량으로, 재고와 현재고량과의 차이분을 조정수량으로 반영*/
      /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/
      if (rv <= NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN SetGEUSDLDT.\n");
        abort_work();
        return(rv);
      }
      /* 임시로 현재고 강제 셋팅*/
      rv = gen_upd_GEUSDLDT_02(atof(CURR_QTY[i]), USE_DEPT_CD, MANA_DEPT_CD,
                               ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], DTE);
      if (rv <= NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN gen_upd_GEUSDLDT_02.\n");
        abort_work();
        return(rv);
      }
	 
      /* 3. 사용부서재고물품 Insert*/
      rv = geu_upd_GEUSDSTT_05(atof(CURR_QTY[i]), DTE, USE_DEPT_CD, MANA_DEPT_CD,
                               ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
      if (rv < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDSTT_05.\n");
        abort_work();
        return(rv);
      }
      if (rv == NO_DATA_FOUND){
        rv = geu_ins_GEUSDSTT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                              MTR_SUBCD[i], atof(CURR_QTY[i]), DTE, 0);
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDSTT.\n");
          abort_work();
          return(rv);
        }
      }
      /*--- 통계약품 정보 테이블 소급 적용 ---*/
      /*1.INSERT=>재고 증감분 반영=>그날이후 실재고, 전일재고, 현재고, 재고반영*/
      printf("mtr_cd = > %s\trv = > %d\n", MTR_CD[i], rv);                               
      printf("DMG_SUM_QTY_MINUS[i]= %f\n", DMG_SUM_QTY_MINUS[i]);
      rc = geu_upd_GEUSSTDT_06(atof(DMG_SUM_QTY_MINUS[i]), USE_DEPT_CD,
                               MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], 
                               MTR_SUBCD[i], DTE);
      printf("mtr_cd = > %s\trc = > %d\n", MTR_CD[i], rc);
      if (rc < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR,
                     "ERROR IN ge2_t_03_022...geu_upd_GEUSSTDT_06\n");
        abort_work();
        return(rc);
      }
         
      /* 이후 날짜 존재 유무 조회(오늘포함)*/
      rt = geu_sel_GEUSSTDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                            MTR_SUBCD[i], DTE, &oldDte, &oldCurrQty, &oldStck);
/*
      printf("mtr_cd = > %s\trt = > %d\n",MTR_CD[i],rt);
*/
      if (rt < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT.\n");
        abort_work();
        return(rt);
      }
      else if (rt > 1){
        for (j = 0;j < rt; j++){
          /* 1. 오늘 현품을 내일의 원부로 셋팅*/
          rc = geu_sel_GEUSSTDT_02(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                                   USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], 
                                   &CurrQty);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_02.\n");
	    abort_work();
            return(rc);
          }
          rc = geu_upd_GEUSSTDT_03(atof(CurrQty[0]), /*=> 원부로 셋팅*/
                                   USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                   MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_03.\n");
            abort_work();
            return(rc);
          }

          /* 2. 현품을 재계산(현품=원부-사용량+반납+입고) --+*/
          rc = geu_upd_GEUSSTDT_04(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                   MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_04.\n");
            abort_work();
            return(rc);
          }
          /*전일T 구하기*/
          rc = geu_sel_GEUSSTDT_01(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                                   USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], &oldT);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_01.\n");
            abort_work();
            return(rc);
          }     
          /* 3. T/Y/D 재계산 반영  -+*/
          if (rc == 0){
            rc = geu_upd_GEUSSTDT_05(0, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                     MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
          }
          else{
            rc = geu_upd_GEUSSTDT_05(atof(oldT[0]), USE_DEPT_CD, MANA_DEPT_CD,
                                     ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], 
                                     oldDte[j+1]);
          }
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_05.\n");
            abort_work();
            return(rc);
          }
        } /*for ..j end*/
      }
    }
    else if (strcmp(INS_UPD, "U") == 0){
      if (strcmp(STATEFLG[i], "E") == 0){
        /* 사용량--불출명세  UPDATE */
        rv = geu_upd_GEUSDODT_02(atof(USE_QTY[i]), atof(CURR_QTY[i]), "S",
                                 USE_DEPT_CD, YR, NextSEQ, ASSET_CLS[i], 
                                 MTR_CD[i], MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDODT_02.\n");
          abort_work();
          return(rv);   
        }
        else if (rv == 0){
          re = geu_sel_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,&MaxLineNo);
          if (re <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDODT_01.\n");
            abort_work();
            return(re);
          }
          rc = geu_ins_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,
      	                           atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],
       	                           MTR_SUBCD[i], atof(USE_QTY[i]), 
                                   atof(CURR_QTY[i]));
          if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT_01.\n");
            abort_work();
            return(rc);
	  }
        }
       	    
        /* 반납량 - 입고명세 UPDATE*/
        rv = geu_upd_GEUSDIDT_02(atof(BACK_QTY[i]), "C", USE_DEPT_CD, YR, 
                                 NextSEQC, ASSET_CLS[i], MTR_CD[i], 
                                 MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDIDT_02.\n");
	  abort_work();
          return(rv);   
        }
        else if (rv == 0){
          re = geu_sel_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC,&MaxLineNo);
 	  if (re <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDIDT_01.\n");
            abort_work();
       	    return(re);
	  }
      	  rc = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC,
      	                           atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],
      	                           MTR_SUBCD[i], atof(BACK_QTY[i]));
 	  if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSDODT_01.\n");
	    abort_work();
       	    return(rc);
	  }
          /*mtrcnt = mtrcnt+1;*/
        }
            
        /*통계약품정보테이블 Update*/	
        rv = geu_upd_GEUSSTDT(atof(IN_QTY[i]), atof(OUT_QTY[i]), 
                              atof(BACK_QTY[i]), atof(EMG_BACK_QTY[i]),
                              atof(N1[i]), atof(NOR[i]), atof(DAY[i]), 
                              atof(EVE[i]), atof(N2[i]), atof(DMG_QTY[i]), 
                              atof(DMG_SUM_QTY[i]), atof(REAL_STCK[i]), 
                              atof(USE_QTY[i]), atof(BEFORE_QTY[i]),
                              atof(CURR_QTY[i]), atof(STCK[i]), atof(T[i]), 
                              atof(Y[i]), atof(D[i]), ID, USER_DTE, TOUT_CLS_CD, 
                              DTE, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                              MTR_CD[i], MTR_SUBCD[i]);
        if (rv <= NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT\n");
	  abort_work();
       	  return(rv);
        }
            
        /* 사용부서품목별일통계 Update*/
        rv = SetGEUSDLDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                         MTR_SUBCD[i], DTE, 0, atof(USE_QTY_MINUS[i]), 
                         atof(BACK_QTY_MINUS[i]), 0, 0);
        /*OCS사용량을 불출량으로, 재고와 현재고량과의 차이를 조정수량으로 반영*/
        /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/
        if (rv <= NO_DATA_FOUND){
    	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN SetGEUSDLDT\n");
	  abort_work();
       	  return(rv);
        }
        /* 임시로 현재고 강제 셋팅*/
        rv = gen_upd_GEUSDLDT_02(atof(CURR_QTY[i]), USE_DEPT_CD, MANA_DEPT_CD,
                                 ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], DTE);
        if (rv <= NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN gen_upd_GEUSDLDT_02.\n");
	  abort_work();
       	  return(rv);
        }
            
        /* 사용부서재고물품 Update */
        rv = geu_upd_GEUSDSTT_05(atof(CURR_QTY[i]), DTE, USE_DEPT_CD,
                                 MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], 
                                 MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDSTT_05.\n");
	  abort_work();
       	  return(rv);
        }
        if (rv == NO_DATA_FOUND){
          rv = geu_ins_GEUSDSTT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                MTR_CD[i], MTR_SUBCD[i], atof(CURR_QTY[i]), DTE, 
                                0);
   	  if (rv <= NO_DATA_FOUND){
  	    dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDSTT.\n");
	    abort_work();
       	    return(rv);
	  }
        }   
        /*--- 통계약품 정보 테이블 소급 적용 ---*/
        /*1.UPDATE=>재고 증감분 반영=>그날이후 실재고,전일재고,현재고,재고반영*/
        UseDiff = atof(BACK_QTY_MINUS[i])- atof(USE_QTY_MINUS[i]);
        rc = geu_upd_GEUSSTDT_01(atof(DMG_SUM_QTY_MINUS[i]), UseDiff, UseDiff,
                                 USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                                 MTR_CD[i], MTR_SUBCD[i], DTE);
        if (rc < NO_DATA_FOUND){
    	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN ge2_t_03_022...geu_upd_GEUSSTDT_01\n");
	  abort_work();
       	  return(rc);
        }
        /* 이후 날짜 존재 유무 조회(오늘포함)*/
        rt = geu_sel_GEUSSTDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                              MTR_SUBCD[i], DTE, &oldDte, &oldCurrQty, &oldStck);
        printf("mtr_cd = > %s\trt = > %d\n",MTR_CD[i],rt);                               
        if (rt < NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT.\n");
	  abort_work();
       	  return(rt);
        }
        else if (rt > 1){
   	  for (j = 0; j < rt; j++){
            /* 1. 오늘 현품을 내일의 원부로 셋팅*/
	    rc = geu_sel_GEUSSTDT_02(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
	                             USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], 
	                             &CurrQty);
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_02.\n");
	      abort_work();
       	      return(rc);
	    } 
            rc = geu_upd_GEUSSTDT_03(atof(CurrQty[0]), /*=> 원부로 셋팅*/
                                     USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                                     MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
 	    if (rc < NO_DATA_FOUND){
  	      dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_03.\n");
	      abort_work();
       	      return(rc);
	    }
            /* 2. 현품을 재계산(현품=원부-사용량+반납+입고) --+*/
            rc = geu_upd_GEUSSTDT_04(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                     MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_04.\n");
              abort_work();
              return(rc);
	    }     
	    /*전일T 구하기*/
	    rc = geu_sel_GEUSSTDT_01(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
	                             USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], &oldT);
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_01.\n");
              abort_work();
       	      return(rc);
	    }     
            /* 3. T/Y/D 재계산 반영  -+*/
	    if (rc == 0){
              rc = geu_upd_GEUSSTDT_05(0, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                       MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
            }
            else{
              rc = geu_upd_GEUSSTDT_05(atof(oldT[0]), USE_DEPT_CD, MANA_DEPT_CD,
                                       ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                                       oldDte[j+1]);
            }
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_05.\n");
              abort_work();
       	      return(rc);
	    }
   	  } /*for ..j end*/
        } 
      } /* if stateflg = "E" end */
    }	/* if INS_UPD = "U" end */
  } /* for end */
  if (strcmp(INS_UPD,"I")==0) {
/*
    if (mtrcnt > 1) {
*/
    /* 반납수량이 >0 인것의 갯수를 mtrcnt로 셋팅*/
    rv = geu_upd_GEUSDICT(DTE, mtrcnt, TOUT_CLS_CD, ID, USER_DTE, "C",
                          USE_DEPT_CD, YR, NextSEQC, "OCS");
    if (rv == 0){
      rc = geu_ins_GEUSDICT("C", USE_DEPT_CD, YR, NextSEQC, "OCS", DTE, mtrcnt, 
                            TOUT_CLS_CD, ID, USER_DTE); 
      if (rc <=0){
        dce_dbgwrite(DCE_LOG_ERROR, "Error in geu_ins_GEUSDICT - .\n");
        abort_work();
       	return(rc); 
      }
    }
  }

  if (!commit_work()){
    dce_dbgwrite(DCE_LOG_ERROR, "Failed to commit transacation\n");
    return(ERROR);
  }
  else{
    dce_dbgwrite(DCE_LOG_DEBUG, "Transacation  Successful!\n");
    return (SUCCESS);
  }
}
  
/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_03_023                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 통계약품 집계관리 생성/수정 		         | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long ge2_t_03_023(char *ROW_CNT, 
		  char *USE_DEPT_CD, 
		  char *MANA_DEPT_CD, 
		  char *DTE, 
		  char *INS_UPD, 
		  char *ID, 
		  char *USER_DTE,
		  char **ASSET_CLS, 
		  char **MTR_CD, 
		  char **MTR_SUBCD, 
		  char **IN_QTY, 
		  char **OUT_QTY, 
		  char **BACK_QTY,
		  char **BACK_QTY_MINUS,
		  char **BACK_O_QTY,
		  char **BACK_O_QTY_MINUS,		  
		  char **EMG_BACK_QTY,
		  char **N1, 
		  char **NOR, 
		  char **DAY, 
		  char **EVE, 
		  char **N2, 
		  char **DMG_QTY, 
		  char **DMG_SUM_QTY, 
		  char **DMG_SUM_QTY_MINUS,
		  char **REAL_STCK,
		  char **USE_QTY, 
		  char **USE_QTY_MINUS, 
		  char **BEFORE_QTY, 
		  char **CURR_QTY, 
		  char **STCK, 
		  char **STCK_MINUS,
		  char **T, 
		  char **Y, 
		  char **D,
		  char **STATEFLG,
		  char *TOUT_CLS_CD,
		  char *YR){
  long  rv =0, rc=0, rm = 0, rt = 0, re = 0, i, j, count;
  int   NextSEQ, NextSEQC, IsExist=0, IsExistC=0, mtrcnt = 1;
  float DiffQty =0, d, y, t, UseDiff  ;
  char  **oldDte, **BeforeQty, **Stck, **CurrQty, **AssetCls, **MtrCd,
        **MtrSubCd, **BeforeT, **Seq, **SeqC, **NewSeq, ** NewSeqC, **oldCurrQty, 
        **oldStck, **oldT, **NextDte, **MaxLineNo; 

  if (begin_work("ge2_t_03_023") <= 0){
    dce_dbgwrite(DCE_LOG_ERROR, "Failed to begin transacation - \n");
    abort_work();
    return(ERROR);
  }
  /* 순번구하기 공통 */ /*TOUT_CLS_CD : 1: 주사, 2: 산제*/
  rc = geu_sel_GEUSDOCT_01(DTE, "S", USE_DEPT_CD, TOUT_CLS_CD, &Seq);
  if (rc < NO_DATA_FOUND){
    dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_sel_GEUSDOCT_01.\n");
    abort_work();
    return(rc);
  } 
  else if (rc == 0){
    rv  =  ges_sel_GESSSNMT("S", USE_DEPT_CD,YR,&NewSeq);
    if (strcmp(NewSeq[0],"1") == 0){
      rv  =  ges_ins_GESSSNMT("S",USE_DEPT_CD,YR,atof(NewSeq[0]));
      if (rv <= 0){
      	dce_dbgwrite(DCE_LOG_ERROR,"Error in Selecting from GESSSNMT- 003.\n");
       	abort_work();
       	return(rv);
      }
    }
    else{
      rv  =  ges_upd_GESSSNMT(atof(NewSeq[0]),"S",USE_DEPT_CD,YR);
      if (rv <= 0){
        dce_dbgwrite(DCE_LOG_ERROR,
                     "Error in Updating GESSSNMT with New SEQ - 003.\n");
       	abort_work();
       	return(rv);
      }
    } 
    IsExist = 1; /*사용부서 불출공통테이블에 이전자료가 없다 = 1, 있다 = 0*/ 
    NextSEQ = atof(NewSeq[0]);
    rv = geu_ins_GEUSDOCT("S", USE_DEPT_CD, YR, NextSEQ, DTE, "", atoi(ROW_CNT), 
                          TOUT_CLS_CD, ID, USER_DTE);
                          /*TOUT_CLS_CD:1-주사,2-산제*/
    if (rv <= 0){
      dce_dbgwrite(DCE_LOG_ERROR,"Error in geu_ins_GEUSDOCT - .\n");
      abort_work();
      return(rv); 
    }
  }
  else if (rc > 0 )  NextSEQ = atoi(Seq[0]);

  /* 순번구하기 공통- 반납 */ /*TOUT_CLS_CD : 1: 주사, 2: 산제*/
  rc = geu_sel_GEUSDICT_01(DTE, "C", USE_DEPT_CD, TOUT_CLS_CD, &SeqC);
  if (rc < NO_DATA_FOUND){
    dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_sel_GEUSDICT_01.\n");
    abort_work();
    return(rc);
  }
  else if (rc == 0){
    rv  =  ges_sel_GESSSNMT("C", USE_DEPT_CD,YR,&NewSeqC);
    if (strcmp(NewSeqC[0],"1") == 0){
      rv  =  ges_ins_GESSSNMT("C", USE_DEPT_CD, YR, atof(NewSeqC[0]));
      if (rv <= 0){
      	dce_dbgwrite(DCE_LOG_ERROR,"Error in Selecting from GESSSNMT- 003.\n");
       	abort_work();
       	return(rv);
      }
    }
    else{
      rv = ges_upd_GESSSNMT(atof(NewSeqC[0]),"C", USE_DEPT_CD, YR);
      if (rv <= 0){
       	dce_dbgwrite(DCE_LOG_ERROR,
       	             "Error in Updating GESSSNMT with New SEQ - 003.\n");
       	abort_work();
       	return(rv);
      }
    } 
    IsExistC = 1; /*사용부서 불출공통테이블에 이전자료가 없다 = 1, 있다 = 0*/ 
    NextSEQC = atof(NewSeqC[0]);
       
  }
  else if (rc > 0 )  NextSEQC = atoi(SeqC[0]);

  count = atoi(ROW_CNT);
  for (i = 0; i < count; i++){  	
        
        printf(" ASSET_CLS[%d] = %s] \n", i, ASSET_CLS[i]);
        printf(" MTR_CD   [%d] = %s] \n", i, MTR_CD   [i]);
        printf(" MTR_SUBCD[%d] = %s] \n", i, MTR_SUBCD[i]);
        printf(" USE_QTY  [%d] = %s] \n", i, USE_QTY  [i]);
        printf(" CURR_QTY [%d] = %s] \n", i, CURR_QTY [i]);  	
  	
    if (strcmp(INS_UPD,"I")==0){
      /* 사용수량--*/ 
      if (IsExist == 0 ){ /* 이전 자료가 있으므로 불출명세  UPDATE */        
                
        rv = geu_upd_GEUSDODT_02(atof(USE_QTY[i]), atof(CURR_QTY[i]), "S",
                                 USE_DEPT_CD, YR, NextSEQ, ASSET_CLS[i],
                                 MTR_CD[i], MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDODT_02.\n");
	  abort_work();
       	  return(rv);   
        }
        else if (rv == 0){
       	  re = geu_sel_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,&MaxLineNo);
          if (re <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDODT_01.\n");
            abort_work();
            return(re);
	  }
      	  rc = geu_ins_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,
      	                           atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i], 
      	                           MTR_SUBCD[i], atof(USE_QTY[i]), 
      	                           atof(CURR_QTY[i]));
 	  if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT_01.\n");
            abort_work();
       	    return(rc);
	  }
      	    	

        }
      } 
      if (IsExist == 1){/* 이전 자료가 없으므로 불출명세  insert */
        rv = geu_ins_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ, i, ASSET_CLS[i],
                                 MTR_CD[i], MTR_SUBCD[i], atof(USE_QTY[i]), 
                                 atof(CURR_QTY[i]));
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT.\n");
          abort_work();
          return(rv);
        }
      }
      /* 반납수량--*/ 
      if (IsExistC == 0 ){ /* 이전 자료가 있으므로 입고명세  UPDATE */
        rv = geu_upd_GEUSDIDT_02(atof(BACK_QTY[i])+atof(BACK_O_QTY[i]), "C", USE_DEPT_CD, YR,
                                 NextSEQC, ASSET_CLS[i], MTR_CD[i], 
                                 MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDIDT_02.\n");
          abort_work();
          return(rv);   
        }
        else if (rv == 0){
          re = geu_sel_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC, &MaxLineNo);
          if (re <= NO_DATA_FOUND){
  	    dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_sel_GEUSDIDT_01.\n");
            abort_work();
            return(re);
          }
          rc = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC,
                                   atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],
                                   MTR_SUBCD[i], atof(BACK_QTY[i])+atof(BACK_O_QTY[i]));

          if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSDODT_01.\n");
	    abort_work();
            return(rc);
          }
        }
      } 
      if (IsExistC == 1){
      	/*이전자료가 없고 반납수량이 0보다 큰경우-입고명세insert*/
        rv = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC, mtrcnt,
                                 ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], 
                                 atof(BACK_QTY[i])+atof(BACK_O_QTY[i]));
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSDIDT_01.\n");
          abort_work();
          return(rv);
        }
        mtrcnt += 1;
      }
         
      /* 1.통계약품정보테이블 Insert - 하루에 두번이상 작업*/
      rv = geu_upd_GEUSSTDT_K(atof(IN_QTY[i]), atof(OUT_QTY[i]), atof(BACK_QTY[i]), atof(BACK_O_QTY[i]),
                            atof(EMG_BACK_QTY[i]),atof(N1[i]), atof(NOR[i]), 
                            atof(DAY[i]), atof(EVE[i]), atof(N2[i]),
                            atof(DMG_QTY[i]), atof(DMG_SUM_QTY[i]), 
                            atof(REAL_STCK[i]), atof(USE_QTY[i]), 
                            atof(BEFORE_QTY[i]), atof(CURR_QTY[i]), 
                            atof(STCK[i]), atof(T[i]), atof(Y[i]), atof(D[i]), 
                            ID, USER_DTE, TOUT_CLS_CD, DTE, USE_DEPT_CD, 
                            MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
      if (rv < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_upd_GEUSSTDT.\n");
        abort_work();
        return(rv);
      }
      if (rv == 0){ 
        rv = geu_ins_GEUSSTDT_K(DTE, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                              MTR_CD[i], MTR_SUBCD[i], atof(IN_QTY[i]), 
                              atof(OUT_QTY[i]), atof(BACK_QTY[i]),atof(BACK_O_QTY[i]), 
                              atof(EMG_BACK_QTY[i]), atof(N1[i]), atof(NOR[i]),
                              atof(DAY[i]), atof(EVE[i]),atof(N2[i]),
                              atof(DMG_QTY[i]), atof(DMG_SUM_QTY[i]), 
                              atof(REAL_STCK[i]),atof(USE_QTY[i]), 
                              atof(BEFORE_QTY[i]), atof(CURR_QTY[i]),
                              atof(STCK[i]), atof(T[i]), atof(Y[i]), atof(D[i]),
                              ID, USER_DTE, TOUT_CLS_CD);
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSSTDT.\n");
          abort_work();
          return(rv);
        }
      }
      /* 2. 사용부서품목별일통계 Insert */
      rv = SetGEUSDLDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], 
                       MTR_SUBCD[i], DTE, 0, atof(USE_QTY[i]), atof(BACK_QTY[i])+atof(BACK_O_QTY[i]),
                       0, /*DiffQty*/ 0); 
      /*OCS사용량을 불출량으로, 재고와 현재고량과의 차이분을 조정수량으로 반영*/
      /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/
      if (rv <= NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN SetGEUSDLDT.\n");
        abort_work();
        return(rv);
      }
      /* 임시로 현재고 강제 셋팅*/
      rv = gen_upd_GEUSDLDT_02(atof(CURR_QTY[i]), USE_DEPT_CD, MANA_DEPT_CD,
                               ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], DTE);
      if (rv <= NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN gen_upd_GEUSDLDT_02.\n");
        abort_work();
        return(rv);
      }
	 
      /* 3. 사용부서재고물품 Insert*/
      rv = geu_upd_GEUSDSTT_05(atof(CURR_QTY[i]), DTE, USE_DEPT_CD, MANA_DEPT_CD,
                               ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
      if (rv < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDSTT_05.\n");
        abort_work();
        return(rv);
      }
      if (rv == NO_DATA_FOUND){
        rv = geu_ins_GEUSDSTT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                              MTR_SUBCD[i], atof(CURR_QTY[i]), DTE, 0);
        if (rv <= NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDSTT.\n");
          abort_work();
          return(rv);
        }
      }
      /*--- 통계약품 정보 테이블 소급 적용 ---*/
      /*1.INSERT=>재고 증감분 반영=>그날이후 실재고, 전일재고, 현재고, 재고반영*/
      printf("mtr_cd = > %s\trv = > %d\n", MTR_CD[i], rv);                               
      printf("DMG_SUM_QTY_MINUS[i]= %f\n", DMG_SUM_QTY_MINUS[i]);
      rc = geu_upd_GEUSSTDT_06(atof(DMG_SUM_QTY_MINUS[i]), USE_DEPT_CD,
                               MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], 
                               MTR_SUBCD[i], DTE);
      printf("mtr_cd = > %s\trc = > %d\n", MTR_CD[i], rc);
      if (rc < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR,
                     "ERROR IN ge2_t_03_022...geu_upd_GEUSSTDT_06\n");
        abort_work();
        return(rc);
      }
         
      /* 이후 날짜 존재 유무 조회(오늘포함)*/
      rt = geu_sel_GEUSSTDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                            MTR_SUBCD[i], DTE, &oldDte, &oldCurrQty, &oldStck);
                            
      if (rt < NO_DATA_FOUND){
        dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT.\n");
        abort_work();
        return(rt);
      }
      else if (rt > 1){
        for (j = 0;j < rt; j++){
          /* 1. 오늘 현품을 내일의 원부로 셋팅*/
          rc = geu_sel_GEUSSTDT_02(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                                   USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], 
                                   &CurrQty);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_02.\n");
	    abort_work();
            return(rc);
          }
          rc = geu_upd_GEUSSTDT_03(atof(CurrQty[0]), /*=> 원부로 셋팅*/
                                   USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                   MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_03.\n");
            abort_work();
            return(rc);
          }

          /* 2. 현품을 재계산(현품=원부-사용량+반납+입고) --+*/
          rc = geu_upd_GEUSSTDT_04(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                   MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_04.\n");
            abort_work();
            return(rc);
          }
          /*전일T 구하기*/
          rc = geu_sel_GEUSSTDT_01(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                                   USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], &oldT);
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_01.\n");
            abort_work();
            return(rc);
          }     
          /* 3. T/Y/D 재계산 반영  -+*/
          if (rc == 0){
            rc = geu_upd_GEUSSTDT_05(0, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                     MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
          }
          else{
            rc = geu_upd_GEUSSTDT_05(atof(oldT[0]), USE_DEPT_CD, MANA_DEPT_CD,
                                     ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], 
                                     oldDte[j+1]);
          }
          if (rc < NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_05.\n");
            abort_work();
            return(rc);
          }
        } /*for ..j end*/
      }
    }
    else if (strcmp(INS_UPD, "U") == 0){
      if (strcmp(STATEFLG[i], "E") == 0){
        /* 사용량--불출명세  UPDATE */
        rv = geu_upd_GEUSDODT_02(atof(USE_QTY[i]), atof(CURR_QTY[i]), "S",
                                 USE_DEPT_CD, YR, NextSEQ, ASSET_CLS[i], 
                                 MTR_CD[i], MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDODT_02.\n");
          abort_work();
          return(rv);   
        }
        else if (rv == 0){
          re = geu_sel_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,&MaxLineNo);
          if (re <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDODT_01.\n");
            abort_work();
            return(re);
          }
          rc = geu_ins_GEUSDODT_01("S", USE_DEPT_CD, YR, NextSEQ,
      	                           atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],
       	                           MTR_SUBCD[i], atof(USE_QTY[i]), 
                                   atof(CURR_QTY[i]));
          if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDODT_01.\n");
            abort_work();
            return(rc);
	  }
        }
       	    
        /* 반납량 - 입고명세 UPDATE*/
        rv = geu_upd_GEUSDIDT_02(atof(BACK_QTY[i])+atof(BACK_O_QTY[i]), "C", USE_DEPT_CD, YR, 
                                 NextSEQC, ASSET_CLS[i], MTR_CD[i], 
                                 MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
          dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDIDT_02.\n");
	  abort_work();
          return(rv);   
        }
        else if (rv == 0){
          re = geu_sel_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC,&MaxLineNo);
 	  if (re <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSDIDT_01.\n");
            abort_work();
       	    return(re);
	  }
      	  rc = geu_ins_GEUSDIDT_01("C", USE_DEPT_CD, YR, NextSEQC,
      	                           atof(MaxLineNo[0]), ASSET_CLS[i], MTR_CD[i],
      	                           MTR_SUBCD[i], atof(BACK_QTY[i])+atof(BACK_O_QTY[i]));
 	  if (rc <= NO_DATA_FOUND){
            dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN geu_ins_GEUSDODT_01.\n");
	    abort_work();
       	    return(rc);
	  }
          /*mtrcnt = mtrcnt+1;*/
        }
            
        /*통계약품정보테이블 Update*/	
        rv = geu_upd_GEUSSTDT_K(atof(IN_QTY[i]), atof(OUT_QTY[i]), 
                              atof(BACK_QTY[i]), atof(BACK_O_QTY[i]),atof(EMG_BACK_QTY[i]),
                              atof(N1[i]), atof(NOR[i]), atof(DAY[i]), 
                              atof(EVE[i]), atof(N2[i]), atof(DMG_QTY[i]), 
                              atof(DMG_SUM_QTY[i]), atof(REAL_STCK[i]), 
                              atof(USE_QTY[i]), atof(BEFORE_QTY[i]),
                              atof(CURR_QTY[i]), atof(STCK[i]), atof(T[i]), 
                              atof(Y[i]), atof(D[i]), ID, USER_DTE, TOUT_CLS_CD, 
                              DTE, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                              MTR_CD[i], MTR_SUBCD[i]);
        if (rv <= NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT\n");
	  abort_work();
       	  return(rv);
        }
            
        /* 사용부서품목별일통계 Update*/
        rv = SetGEUSDLDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                         MTR_SUBCD[i], DTE, 0, atof(USE_QTY_MINUS[i]), 
                         atof(BACK_QTY_MINUS[i])+atof(BACK_O_QTY_MINUS[i]), 0, 0);
        /*OCS사용량을 불출량으로, 재고와 현재고량과의 차이를 조정수량으로 반영*/
        /*①입고누계, ②출고누계, ③반입누계, ④조정누계, ⑤OCS불출누계*/
        if (rv <= NO_DATA_FOUND){
    	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN SetGEUSDLDT\n");
	  abort_work();
       	  return(rv);
        }
        /* 임시로 현재고 강제 셋팅*/
        rv = gen_upd_GEUSDLDT_02(atof(CURR_QTY[i]), USE_DEPT_CD, MANA_DEPT_CD,
                                 ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], DTE);
        if (rv <= NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN gen_upd_GEUSDLDT_02.\n");
	  abort_work();
       	  return(rv);
        }
            
        /* 사용부서재고물품 Update */
        rv = geu_upd_GEUSDSTT_05(atof(CURR_QTY[i]), DTE, USE_DEPT_CD,
                                 MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], 
                                 MTR_SUBCD[i]);
        if (rv < NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSDSTT_05.\n");
	  abort_work();
       	  return(rv);
        }
        if (rv == NO_DATA_FOUND){
          rv = geu_ins_GEUSDSTT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                MTR_CD[i], MTR_SUBCD[i], atof(CURR_QTY[i]), DTE, 
                                0);
   	  if (rv <= NO_DATA_FOUND){
  	    dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_ins_GEUSDSTT.\n");
	    abort_work();
       	    return(rv);
	  }
        }   
        /*--- 통계약품 정보 테이블 소급 적용 ---*/
        /*1.UPDATE=>재고 증감분 반영=>그날이후 실재고,전일재고,현재고,재고반영*/
        UseDiff = atof(BACK_QTY_MINUS[i])+atof(BACK_O_QTY_MINUS[i]) - atof(USE_QTY_MINUS[i]);
        rc = geu_upd_GEUSSTDT_01(atof(DMG_SUM_QTY_MINUS[i]), UseDiff, UseDiff,
                                 USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                                 MTR_CD[i], MTR_SUBCD[i], DTE);
        if (rc < NO_DATA_FOUND){
    	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN ge2_t_03_023...geu_upd_GEUSSTDT_01\n");
	  abort_work();
       	  return(rc);
        }
        /* 이후 날짜 존재 유무 조회(오늘포함)*/
        rt = geu_sel_GEUSSTDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i],
                              MTR_SUBCD[i], DTE, &oldDte, &oldCurrQty, &oldStck);
        printf("mtr_cd = > %s\trt = > %d\n",MTR_CD[i],rt);                               
        if (rt < NO_DATA_FOUND){
  	  dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT.\n");
	  abort_work();
       	  return(rt);
        }
        else if (rt > 1){
   	  for (j = 0; j < rt; j++){
            /* 1. 오늘 현품을 내일의 원부로 셋팅*/
	    rc = geu_sel_GEUSSTDT_02(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
	                             USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], 
	                             &CurrQty);
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_02.\n");
	      abort_work();
       	      return(rc);
	    } 
            rc = geu_upd_GEUSSTDT_03(atof(CurrQty[0]), /*=> 원부로 셋팅*/
                                     USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], 
                                     MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
 	    if (rc < NO_DATA_FOUND){
  	      dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_03.\n");
	      abort_work();
       	      return(rc);
	    }
            /* 2. 현품을 재계산(현품=원부-사용량+반납+입고) --+*/
            rc = geu_upd_GEUSSTDT_04(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                     MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_04.\n");
              abort_work();
              return(rc);
	    }     
	    /*전일T 구하기*/
	    rc = geu_sel_GEUSSTDT_01(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
	                             USE_DEPT_CD, MANA_DEPT_CD, oldDte[j], &oldT);
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_sel_GEUSSTDT_01.\n");
              abort_work();
       	      return(rc);
	    }     
            /* 3. T/Y/D 재계산 반영  -+*/
	    if (rc == 0){
              rc = geu_upd_GEUSSTDT_05(0, USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i],
                                       MTR_CD[i], MTR_SUBCD[i], oldDte[j+1]);
            }
            else{
              rc = geu_upd_GEUSSTDT_05(atof(oldT[0]), USE_DEPT_CD, MANA_DEPT_CD,
                                       ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                                       oldDte[j+1]);
            }
 	    if (rc < NO_DATA_FOUND){
              dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN geu_upd_GEUSSTDT_05.\n");
              abort_work();
       	      return(rc);
	    }
   	  } /*for ..j end*/
        } 
      } /* if stateflg = "E" end */
    }	/* if INS_UPD = "U" end */
  } /* for end */
  if (strcmp(INS_UPD,"I")==0) {
/*
    if (mtrcnt > 1) {
*/
    /* 반납수량이 >0 인것의 갯수를 mtrcnt로 셋팅*/
    rv = geu_upd_GEUSDICT(DTE, mtrcnt, TOUT_CLS_CD, ID, USER_DTE, "C",
                          USE_DEPT_CD, YR, NextSEQC, "OCS");
    if (rv == 0){
      rc = geu_ins_GEUSDICT("C", USE_DEPT_CD, YR, NextSEQC, "OCS", DTE, mtrcnt, 
                            TOUT_CLS_CD, ID, USER_DTE); 
      if (rc <=0){
        dce_dbgwrite(DCE_LOG_ERROR, "Error in geu_ins_GEUSDICT - .\n");
        abort_work();
       	return(rc); 
      }
    }
  }

  if (!commit_work()){
    dce_dbgwrite(DCE_LOG_ERROR, "Failed to commit transacation\n");
    return(ERROR);
  }
  else{
    dce_dbgwrite(DCE_LOG_DEBUG, "Transacation  Successful!\n");
    return (SUCCESS);
  }
    
}