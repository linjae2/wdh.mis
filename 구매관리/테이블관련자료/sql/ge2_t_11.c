/* +----------------------------------------------------------------------------+ */
/* |    Module          :       ge2_t_11.c                                      | */
/* |    Server Name     :       ge2_t_11                                        | */
/* |    Functions       :                                                       | */
/* |                            MODIFICATION LOG                                | */
/* |    DATE            AUTHOR          DESCRIPTION                             | */
/* |  ---------       ----------       --------------------------------------   | */
/* |  1999.08.13        김홍찬         반납불출관리                             | */
/* +----------------------------------------------------------------------------+ */

#include <stdlib.h>
#include <stdio.h>

/* Located in $ODEDIR/include */
#include <transac.h>
#include <dceinc.h>

#include "ge2_t_11_funcs.h"     /* TP 서버로 생성된 "server_name_funcs.h" 화일을 정의 */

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


/* +----------------------------------------------------------------------*/
/* |    Functions       : UpdateMode                                    | */
/* |    Return Value    :                                               | */
/* |    Description     :                                               | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
int UpdateMode(char *Mode){
  if (strcmp(Mode, "I") == 0)      return(usInsert);	/* 입력 */
  else if (strcmp(Mode, "E") == 0) return(usEdit);	/* 수정 */
  else if (strcmp(Mode, "D") == 0) return(usDelete);	/* 삭제 */
  else                             return(usBrowse);	/* 하지 않는다 */
}


/* +----------------------------------------------------------------------*/
/* |    Functions       : SetGEUSDLDT                                   | */
/* |    Return Value    :                                               | */
/* |    Description     : 사용부서품목별월통계                          | */
/* |    Special Logic   :                                               | */
/* +--------------------------------------------------------------------+ */
long SetGEUSDLDT(char  *DEPT_CD,
                 char  *MANA_DEPT_CD,
                 char  *ASSET_CLS,
                 char  *MTR_CD,
                 char  *MTR_SUBCD,
                 char  *DTE,
                 float fBackInQty,		/* 반납입고누계 */
                 float fBackOutQty,		/* 반납불출누계 */
                 float IsEM)
{
   long rv;
   int rows;
   float fStck = 0;
   double *fsStck;
   
   fStck = fBackInQty - fBackOutQty;
   rv = gen_upd_GEUSDLDT(fStck, 0, 0, fBackInQty, fBackOutQty, 0, 0, 0,
                         DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   if (IsEM) { /* 재고 관리를 한다면 */
      if (rv == NO_DATA_FOUND) {
         rv = gen_sel_GEUSDLDT(DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, 
                               &rows, &fsStck);
         if (rv <= ERROR) {
            CheckReturnValue(rv, "SetGEUSDLDT...gen_sel_GEUSDLDT");
            return(ERROR);
         }
      
         if (rows) fStck += fsStck[0];
         rv = gen_ins_GEUSDLDT(DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE,
                               fStck, 0, 0, fBackInQty, fBackOutQty, 0, 0, 0);
      }
      if (rv <= ERROR) {
         CheckReturnValue(rv, "SetGEUSDLDT...gen_ins_GEUSDLDT");
         return(ERROR);
      }
   }

   /* 소급의 경우 DTE이후의 재고량 수정 */
   rv = gen_upd_GEUSDLDT_01(fStck, DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   if (rv <= ERROR) return(rv);

   return(SUCCESS);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : SetOutMana                                     | */
/* |    Return Value    :                                                | */
/* |    Description     : 불출테이블관리                                 | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long SetOutMana(char  *TOUT_CLS,
                char  *DEPT_CD,
                char  *YR,
                int   NextSEQ,
                char  *RECE_DEPT_CD,
                char  *TOUT_DTE,
                char  *BACK_RSN,
                char  *SUB_DOC_NO,
                char  *BACK_YN,
                float MTR_CNT,
                char  *MstSave,
                char  *ID,
                char  *USER_DATE,
                float COUNT,
                char  **LINE_NO,
                char  **ASSET_CLS,
                char  **MTR_CD,
                char  **MTR_SUBCD,
                char  **MGT_DEPT,
                char  **QTY,
                char  **oldQTY,
                char  **StateFlg,
                float IsEM){
  long rv, i;
  float fQty = 0;
   
  for (i = 0;i < COUNT;i++){
    /* 사용부서불출명세 */
    DataState = UpdateMode(*(StateFlg + i));
    switch(DataState){
      case usInsert:
        rv = geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                              atoi(*(LINE_NO + i)), *(ASSET_CLS + i), 
                              *(MTR_CD + i), *(MTR_SUBCD + i), atof(*(QTY + i)));
        fQty = atof(*(QTY + i));
        break;
      case usEdit:
        rv = geu_upd_GEUSDODT(atof(*(QTY + i)), TOUT_CLS, DEPT_CD, YR, NextSEQ,
                              *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
        fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
        break;
      case usDelete:
        rv = geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, *(ASSET_CLS + i),
                              *(MTR_CD + i), *(MTR_SUBCD + i));
        fQty = atof(*(QTY + i)) * -1;
        break;
      default: rv = NO_DATA_FOUND;
    }
    if (CheckReturnValue(rv, "SetOutMana...불출명세") <= NO_DATA_FOUND)
      return(ERROR);

    /* 사용부서 재고원장 */
    rv = geu_upd_GEUSDSTT(fQty, DEPT_CD, *(ASSET_CLS + i), *(MTR_CD + i),
                          *(MTR_SUBCD + i));
    if (rv <= ERROR){
      CheckReturnValue(rv, "SetOutMana...재고원장");
      return(ERROR);
    }

    /* 사용부서 품목별 일통계 */
    if ((strcmp(BACK_RSN, "1") == 0)||(strcmp(BACK_RSN, "2") == 0)||
        (strcmp(BACK_RSN, "3") == 0)||(strcmp(BACK_RSN, "4") == 0)) fQty = 0;
    else fQty = fQty;

    /* 사용부서 품목별 일통계 */
    rv = SetGEUSDLDT(DEPT_CD, *(MGT_DEPT + i), *(ASSET_CLS + i), *(MTR_CD + i),
                     *(MTR_SUBCD + i), TOUT_DTE, 0, fQty, IsEM);
    if (rv <= ERROR){
      CheckReturnValue(rv, "SetOutMana...일통계");
      return(ERROR);
    }
  } /* for end */
   
  /* 사용부서 불출공통 */
  DataState = UpdateMode(MstSave);
  switch(DataState){
    case usInsert:
      rv = geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ, RECE_DEPT_CD,
                            SUB_DOC_NO, TOUT_DTE, BACK_RSN, BACK_YN, 
                            (int)MTR_CNT, ID, USER_DATE);
      break;
    case usEdit:
      rv = geu_upd_GEUSDOCT((int)MTR_CNT, TOUT_CLS, DEPT_CD, YR, NextSEQ);
      break;
    case usDelete:
      rv = geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ);
      break;
    default : rv = NO_DATA_FOUND;
  }
  if (CheckReturnValue(rv, "SetOutMana...불출공통") <= NO_DATA_FOUND)
    return(ERROR);
   
  return(SUCCESS);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : SetInMana                                      | */
/* |    Return Value    :                                                | */
/* |    Description     : 입고테이블관리                                 | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long SetInMana(char  *PUTIN_CLS,
               char  *DEPT_CD,
               char  *YR,
               int   NextSEQ,
               char  *SEND_DEPT_CD,
               char  *PUTIN_DTE,
               float MTR_CNT,
               char  *BACK_RSN,
               char  *MstSave,
               char  *ID,
               char  *USER_DATE,
               float COUNT,
               char  **LINE_NO,
               char  **ASSET_CLS,
               char  **MTR_CD,
               char  **MTR_SUBCD,
               char  **MGT_DEPT,
               char  **QTY,
               char  **oldQTY,
               char  **StateFlg,
               float IsStck,
               float IsEM){
  long  rv, i;
  float fQty;
   
  for (i = 0;i < COUNT;i++){
    /* 사용부서입고명세 */
    DataState = UpdateMode(*(StateFlg + i));
    switch(DataState){
      case usInsert:
        rv = geu_ins_GEUSDIDT(PUTIN_CLS, DEPT_CD, YR, NextSEQ,
                              atoi(*(LINE_NO + i)), *(ASSET_CLS + i), 
                              *(MTR_CD + i), *(MTR_SUBCD + i), atof(*(QTY + i)));
        fQty = atof(*(QTY + i));
        break;
      case usEdit:
        rv = geu_upd_GEUSDIDT(atof(*(QTY + i)), PUTIN_CLS, DEPT_CD, YR, NextSEQ,
                              *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
        fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
        break;
      case usDelete:
        rv = geu_del_GEUSDIDT(PUTIN_CLS, DEPT_CD, YR, NextSEQ, *(ASSET_CLS + i),
                              *(MTR_CD + i), *(MTR_SUBCD + i));
        fQty = atof(*(QTY + i)) * -1;
        break;
      default: rv = NO_DATA_FOUND;
    }
    if (CheckReturnValue(rv, "SetInMana...입고명세") <= NO_DATA_FOUND) return(ERROR);
      
/*    if (IsStck) {*/

    /* 사용부서재고원장 */
    rv = geu_upd_GEUSDSTT(fQty, DEPT_CD, *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
    if (CheckReturnValue(rv, "SetInMana...재고원장") <= NO_DATA_FOUND) return(ERROR);

         /* 사용부서품목별일통계 */
         if ((strcmp(BACK_RSN,"1")==0)||(strcmp(BACK_RSN,"2")==0)||
             (strcmp(BACK_RSN,"3")==0)||(strcmp(BACK_RSN,"4")==0)) fQty = fQty;
         else fQty = 0;
         
         rv = SetGEUSDLDT(DEPT_CD, *(MGT_DEPT + i),
                          *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                          PUTIN_DTE, fQty, 0, IsEM);
         if (CheckReturnValue(rv, "SetInMana...일통계") <= NO_DATA_FOUND) return(ERROR);
/*      }*/
   } /* for end */
   
   /* 사용부서입고공통 */
   DataState = UpdateMode(MstSave);
   switch(DataState) {
      case usInsert :
         rv = geu_ins_GEUSDICT(PUTIN_CLS, DEPT_CD, YR, NextSEQ, SEND_DEPT_CD, PUTIN_DTE,
                               MTR_CNT, BACK_RSN, ID, USER_DATE);
         break;
      case usEdit :
         rv = geu_upd_GEUSDICT(MTR_CNT, PUTIN_CLS, DEPT_CD, YR, NextSEQ);
         break;
      case usDelete :
         rv = geu_del_GEUSDICT(PUTIN_CLS, DEPT_CD, YR, NextSEQ);
         break;
      default : rv = NO_DATA_FOUND;
   }
   if (CheckReturnValue(rv, "SetInMana...입고공통") <= NO_DATA_FOUND) return(ERROR);
}

/* +---------------------------------------------------------------------+ */
/* |    Functions       : SetOrder                                       | */
/* |    Return Value    :                                                | */
/* |    Description     : 잉여반납의 청구                                | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long SetOrder(char  *DMD_CLS,
              char  *DEPT_CD,
              char  *YR,
              char  *SUB_DOC_NO,
              char  *RECE_DEPT_CD,
              char  *DMD_DTE,
              float MTR_CNT,
              float COUNT,
              char  *MstSave,
              char  *ID,
              char  *USER_DATE,
              char  **ASSET_CLS,
              char  **MTR_CD,
              char  **MTR_SUBCD,
              char  **LINE_NO,
              char  **DMD_QTY,
              char  **oldQty,
              char  **StateFlg)
{
  long rv, i;
  int NextSEQ;
  float fTotQty = 0;
   
  /* 청구번호 구하기 */
  if (strlen(SUB_DOC_NO) == 0) { /* insert */
     NextSEQ = GetNextSEQ("E", DEPT_CD, YR);
     if (NextSEQ <= NO_DATA_FOUND) return(ERROR);
  }else /* edit */
  NextSEQ = atoi(SUB_DOC_NO);
   
  for (i = 0; i < COUNT; i++) {
    /* 청구 명세 */
    switch(UpdateMode(StateFlg[i])) {
      case usInsert:
        rv = ger_ins_GEREQDET("E", DEPT_CD, YR, NextSEQ, atoi(*(LINE_NO + i)),
                              *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                              atof(*(DMD_QTY + i)));
        fTotQty += atof(*(DMD_QTY + i));
        break;
      case usEdit:
        rv = ger_upd_GEREQDET_01(atof(*(DMD_QTY + i)), "E", DEPT_CD, YR, NextSEQ,
                                 *(ASSET_CLS + i), *(MTR_CD + i), 
                                 *(MTR_SUBCD + i));
        fTotQty += atof(*(DMD_QTY + i)) - atof(*(oldQty + i));
        break;
      case usDelete:
        rv = ger_del_GEREQDET("E", DEPT_CD, YR, NextSEQ, *(ASSET_CLS + i),
                              *(MTR_CD + i), *(MTR_SUBCD + i));
        fTotQty += atof(*(DMD_QTY + i)) * -1;
        break;
      default : rv = NO_DATA_FOUND;
    }
    if (CheckReturnValue(rv, "SetOrder...청구 명세") <= NO_DATA_FOUND) return(ERROR);
  }
   
  /* 청구공통 */
  switch(UpdateMode(MstSave)){
    case usInsert :
      rv = ger_ins_GEREQCMT("E", DEPT_CD, YR, NextSEQ, RECE_DEPT_CD, DMD_DTE, 
                            "N", MTR_CNT, fTotQty, "N", ID, USER_DATE);
      break;
    case usEdit :
      rv = ger_upd_GEREQCMT_01(MTR_CNT, fTotQty, "E", DEPT_CD, YR, NextSEQ);
      break;
    case usDelete :
      rv = ger_del_GEREQCMT("E", DEPT_CD, YR, NextSEQ);
      break;
    default : rv = NO_DATA_FOUND;
  }
  if (CheckReturnValue(rv, "SetOrder...청구 공통") <= NO_DATA_FOUND) return(ERROR);
   
  return(NextSEQ);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_11_001                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 반납불출 관리                                  | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long ge2_t_11_001(char  *TOUT_CLS,	/* 반납불출번호 */
                  char  *DEPT_CD,
                  char  *YR,
                  char  *SEQ,
                  char  *RECE_DEPT_CD,	/* 수신부서 */
                  char  *SUB_DOC_NO,	/* 참조정표:청구번호 */
                  char  *TOUT_DTE,	/* 날짜 */
                  char  *BACK_RSN,	/* 반납사유 */
                  char  *BACK_YN,	/* 상태 */
                  float MTR_CNT,	/* 명세갯수 */
                  char  *MstSave,	/* 공통수정여부 */
                  char  *ID,
                  char  *USER_DATE,
                  char  *FromDate,	/* 병동반납기간 */
                  char  *ToDate,
                  float IsEM,		/* 0 : 병동 */
                  float COUNT,		/* 수정수량 */
                  char  **LINE_NO,
                  char  **ASSET_CLS,	/* 물품코드 */
                  char  **MTR_CD,
                  char  **MTR_SUBCD,
                  char  **MGT_DEPT,	/* 관리부서 */
                  char  **QTY,		/* 수량 */
                  char  **oldQTY,	/* 수정전 수량 */
                  char  **StateFlg){
  long rv;
  int  NextSEQ, OrderSEQ, i, iTmp, IsInput = 0;
  char SUB_DOC_OUT[16], SUB_DOC_DMD[16];
   
  if (StartTransaction("ge2_t_11_001") <= ERROR_TRANSACTION) return(ERROR);

  /* 반납불출번호 구하기 */
  if (strcmp(SEQ, "0") == 0){ /* insert */
    NextSEQ = GetNextSEQ(TOUT_CLS, DEPT_CD, YR);
    if (NextSEQ <= NO_DATA_FOUND) return(ERROR);
  } 
  else NextSEQ = atoi(SEQ); /* edit */
  
  SUB_DOC_DMD[0] = '\0';
  switch(atoi(BACK_RSN)){
    case 1: /* 병동잉여 */
      IsInput = 1;
    case 2: /* 조제잉여 */
      IsInput = 1; /* 조제잉여도 병동잉여와 같이 반납입고가 발생해야 함(배병헌, 2000년 8월 29일) */
      if (IsEM){
        /* 청구 */
        OrderSEQ = SetOrder("E", DEPT_CD, YR, SUB_DOC_NO, RECE_DEPT_CD, TOUT_DTE,
                            MTR_CNT, COUNT, MstSave, ID, USER_DATE, ASSET_CLS,
                            MTR_CD, MTR_SUBCD, LINE_NO, QTY, oldQTY, StateFlg);
        if (OrderSEQ <= NO_DATA_FOUND) return(ERROR);

        iTmp = (5 - strlen(DEPT_CD));
        strcpy(SUB_DOC_DMD, "E");
        strcat(SUB_DOC_DMD, DEPT_CD);
        for (i = 0;i < iTmp;i++) strcat(SUB_DOC_DMD, "-");
        strcat(SUB_DOC_DMD, YR);
        sprintf(SUB_DOC_DMD, "%s%d", SUB_DOC_DMD, OrderSEQ);
            
        /* 병동 상태 = 'Y'(병동데이타) */
        SUB_DOC_OUT[0] = '\0';
        strcpy(SUB_DOC_OUT, TOUT_CLS);
        strcat(SUB_DOC_OUT, DEPT_CD);
        for (i = 0; i < iTmp; i++) strcat(SUB_DOC_OUT, "-");
        strcat(SUB_DOC_OUT, YR);
        sprintf(SUB_DOC_OUT, "%s%d", SUB_DOC_OUT, NextSEQ);
        switch(UpdateMode(MstSave)){
          case usInsert:
            rv = geu_upd_GEUSDOCT_02("Y", SUB_DOC_OUT, FromDate, ToDate, "N",
                                     DEPT_CD);
            if (rv <= ERROR){
              CheckReturnValue(rv, "ge2_t_11_001...병동 Insert");
              return(ERROR);
            }
            break;
          case usDelete:
            rv = geu_upd_GEUSDOCT_01("N", "", SUB_DOC_OUT, "1800-01-01",
                                     "2500-12-31", "Y");
            if (rv <= ERROR){
              CheckReturnValue(rv, "ge2_t_11_001...병동 Delete");
              return(ERROR);
            }
        } /* switch end */

        if (IsInput){ /* 반납입고 */
          rv = SetInMana(TOUT_CLS, DEPT_CD, YR, NextSEQ, RECE_DEPT_CD, TOUT_DTE,
                         MTR_CNT, BACK_RSN, MstSave, ID, USER_DATE, COUNT, 
                         LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, 
                         oldQTY, StateFlg, 0, IsEM);
          if (rv <= NO_DATA_FOUND) return(ERROR);
        }
      }

      rv = SetOutMana(TOUT_CLS, DEPT_CD, YR, NextSEQ, RECE_DEPT_CD, TOUT_DTE,
                      BACK_RSN, SUB_DOC_DMD, BACK_YN, MTR_CNT, MstSave, ID, 
                      USER_DATE, COUNT, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, 
                      MGT_DEPT, QTY, oldQTY, StateFlg, IsEM);
      if (rv <= NO_DATA_FOUND) return(ERROR);
      break;
    case 3: /* 처방전 */
      rv = SetInMana(TOUT_CLS, DEPT_CD, YR, NextSEQ, RECE_DEPT_CD, TOUT_DTE,
                     MTR_CNT, BACK_RSN, MstSave, ID, USER_DATE, COUNT, LINE_NO,
                     ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY, 
                     StateFlg, 1, IsEM);
      break;
    default: /* 누장, 사용중지, 기타 */
      rv = SetOutMana(TOUT_CLS, DEPT_CD, YR, NextSEQ, RECE_DEPT_CD, TOUT_DTE,
                      BACK_RSN, SUB_DOC_DMD, BACK_YN, MTR_CNT, MstSave, ID, 
                      USER_DATE, COUNT, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, 
                      MGT_DEPT, QTY, oldQTY, StateFlg, IsEM);
  }
  
  if (rv <= NO_DATA_FOUND) return(ERROR);
  if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
  
  return(NextSEQ);
}
