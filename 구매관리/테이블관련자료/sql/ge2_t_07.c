/* +----------------------------------------------------------------------------+ */
/* |    Module          :       ge2_t_07.c                                      | */
/* |    Server Name     :       ge2_t_07                                        | */
/* |    Functions       :                                                       | */
/* |                            MODIFICATION LOG                                | */
/* |    DATE            AUTHOR          DESCRIPTION                             | */
/* |  ---------       ----------       --------------------------------------   | */
/* |  1999.07.16        김홍찬                                                  | */
/* +----------------------------------------------------------------------------+ */

#include <stdlib.h>
#include <stdio.h>

/* Located in $ODEDIR/include */
#include <transac.h>
#include <dceinc.h>

#include "ge2_t_07_funcs.h"     /* TP 서버로 생성된 "server_name_funcs.h" 화일을 정의 */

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
   if (CheckReturnValue(rv, "GetNextSEQ...1") <= NO_DATA_FOUND) return(rv);
   
   (*NextSEQ == 1) ? (rv = ges_ins_GESSSMNT(SLP_CLS, DEPT_CD, YR, *NextSEQ)) :
                     (rv = ges_upd_GESSSMNT(*NextSEQ, SLP_CLS, DEPT_CD, YR));
   if (CheckReturnValue(rv, "GetNextSEQ...2") <= NO_DATA_FOUND) return(rv);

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
/* |    Functions       : SetGEEMMLDT                                    | */
/* |    Return Value    :                                                | */
/* |    Description     : 비상약품품목별월통계                           | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long SetGEEMMLDT(char  *DEPT_CD,
                 char  *WARD_CD,
                 char  *ASSET_CLS,
                 char  *MTR_CD,
                 char  *MTR_SUBCD,
                 char  *DTE,
                 float QTY)
{
   long rv;
   int rows;
   double fStck = 0, *fsStck;

   rv = gee_upd_GEEMMLDT(QTY, QTY, DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   if (rv == NO_DATA_FOUND) {
      rv =  gee_sel_GEEMMLDT(DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, 
                            &rows, &fsStck);
      if (CheckReturnValue(rv, "SetGEEMMLDT...gee_sel_GEEMMLDT") <= ERROR) return(ERROR);
      
      if (rows) fStck = fsStck[0];
      fStck += QTY;
      rv = gee_ins_GEEMMLDT(DEPT_CD, WARD_CD,
                            ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, 0, fStck);
   }
   if (CheckReturnValue(rv, "SetGEEMMLDT...1") <= NO_DATA_FOUND) return(rv);
   
   /* DTE이후의 재고량 수정 */
   rv = gee_upd_GEEMMLDT_01(QTY, DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   if (rv <= ERROR) {
      CheckReturnValue(rv, "SetGEEMMLDT...AllEdit");
      return(rv);
   }

   return(SUCCESS);
}

/* +----------------------------------------------------------------------*/
/* |    Functions       : ge2_t_07_001                                  | */
/* |    Return Value    :                                               | */
/* |    Description     : 비상약품관리                                  | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
long ge2_t_07_001(char   *TOUT_CLS,		/* 불풀번호 */
                  char   *DEPT_CD,		/* 관리부서 */
                  char   *YR,
                  char   *SEQ,
                  char   *RECE_DEPT_CD,		/* 병동 */
                  char   *TOUT_DTE,		/* 불출일자 */
                  char   *BACK_RSN,		/* 불출사유 (4:비품반납) */
                  float  MTR_CNT,		/* 물품건수 */
                  char   *USER_ID,		/* 수정자 */
                  char   *USER_DATE,		/* 수정일 */
                  char   *Mst_Update,		/* 공통 수정 구분 */
                  float  COUNT,			/* 명세 수정 갯수 */
                  char   **LINE_NO,		/* 순번 */
                  char   **ASSET_CLS,		/* 물품코드 */
                  char   **MTR_CD,
                  char   **MTR_SUBCD,
                  char   **oldQTY,		/* 수정전 수량 */
                  char   **QTY,			/* 수량 */
                  char   **StateFlg)		/* 명세 수정 구분 */
{
   long rv, i;
   int NextSEQ;
   float fQty;
   
   if (StartTransaction("ge2_t_07_001") <= ERROR_TRANSACTION) return(ERROR);

   /* 순번 구하기 */
   if (strcmp(SEQ, "0") == 0) {/* insert */
      NextSEQ = GetNextSEQ(TOUT_CLS, DEPT_CD, YR);
      if (CheckReturnValue(NextSEQ, "ge2_t_07_001...순번") <= NO_DATA_FOUND) return(NextSEQ);
   } else /* edit */
      NextSEQ = atoi(SEQ);

   /* 비상약품불출공통 */
   switch (UpdateMode(Mst_Update)) {
      case usInsert :
         rv = gee_ins_GEEMMOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                               RECE_DEPT_CD, TOUT_DTE, BACK_RSN, MTR_CNT, USER_ID, USER_DATE);
         break;
      case usDelete :
         rv = gee_del_GEEMMOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ);
         break;
      default  : rv = SUCCESS;
   }
   if (CheckReturnValue(rv, "ge2_t_07_001...비품공통") <= NO_DATA_FOUND) return(rv);

   for (i = 0; i < COUNT; i++) {
      switch (UpdateMode(StateFlg[i])) {
         case usInsert :
            rv = gee_ins_GEEMMODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, atoi(*(LINE_NO + i)), 
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i), atof(*(QTY + i)));
            fQty = atof(*(QTY + i));
            break;
         case usEdit   :
            rv = gee_upd_GEEMMODT(atof(*(QTY + i)), TOUT_CLS, DEPT_CD, YR, NextSEQ, 
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
            fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
            break;
         case usDelete :
            rv = gee_del_GEEMMODT_01(TOUT_CLS, DEPT_CD, YR, NextSEQ, 
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
            fQty = atof(*(QTY + i)) * -1;
            break;
         default : rv = ERROR;
      }
      if (CheckReturnValue(rv, "GEEMMODT...비품명세") <= NO_DATA_FOUND) return(rv);

      /* 비상약품품목별월통계 */
      rv = SetGEEMMLDT(DEPT_CD, RECE_DEPT_CD,
                       *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i), TOUT_DTE, fQty);
      if (CheckReturnValue(rv, "SetGEEMMICT...비품통계") <= NO_DATA_FOUND) return(rv);
                       
      /* 비상약품재고물품 */
      rv = gee_upd_GEEMMSTT(fQty, DEPT_CD, RECE_DEPT_CD,
                            *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
      if (rv == NO_DATA_FOUND) 
         rv = gee_ins_GEEMMSTT(DEPT_CD, RECE_DEPT_CD,
                               *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                               fQty, TOUT_DTE);
      if (CheckReturnValue(rv, "SetGEEMMICT...비품원장") <= NO_DATA_FOUND) return(rv);
   } /* for end */

   if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
   return(NextSEQ);
}