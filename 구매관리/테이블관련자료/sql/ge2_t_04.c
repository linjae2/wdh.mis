/* +----------------------------------------------------------------------------+ */
/* |    Module          :       ge2_t_04.c                                      | */
/* |    Server Name     :       ge2_t_04                                        | */
/* |    Functions       :                                                       | */
/* |                            MODIFICATION LOG                                | */
/* |    DATE            AUTHOR          DESCRIPTION                             | */
/* |  ---------       ----------       --------------------------------------   | */
/* |  1999.06.27        김홍찬         사용부서불출관리                         | */
/* +----------------------------------------------------------------------------+ */

#include <stdlib.h>
#include <stdio.h>

/* Located in $ODEDIR/include */
#include <transac.h>
#include <dceinc.h>

#include "ge2_t_04_funcs.h"     /* TP 서버로 생성된 "server_name_funcs.h" 화일을 정의 */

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
   if (CheckReturnValue(rv, "GetNextSEQ...1") <= NO_DATA_FOUND) return(NO_DATA_FOUND);

   (*NextSEQ == 1) ? (rv = ges_ins_GESSSMNT(SLP_CLS, DEPT_CD, YR, *NextSEQ)) :
                     (rv = ges_upd_GESSSMNT(*NextSEQ, SLP_CLS, DEPT_CD, YR));
   if (CheckReturnValue(rv, "GetNextSEQ...2") <= NO_DATA_FOUND) return(NO_DATA_FOUND);

   return(*NextSEQ);
}

int UpdateMode(char *Mode)
{
   if (strcmp(Mode, "I") == 0)      return(usInsert);	/* 입력 */
   else if (strcmp(Mode, "E") == 0) return(usEdit);	/* 수정 */
   else if (strcmp(Mode, "D") == 0) return(usDelete);	/* 삭제 */
   else                             return(usBrowse);	/* 하지 않는다 */
}

/* +----------------------------------------------------------------------*/
/* |    Functions       : SetGEUSDLDT                                   | */
/* |    Return Value    :                                               | */
/* |    Description     : 사용부서품목별월통계                          | */
/* |    Special Logic   : ge2_t_01_010 ge2_t_01_018 ge2_t_01_019        | */
/* +--------------------------------------------------------------------+ */
long SetGEUSDLDT(char  *InOut,
		 char  *DEPT_CD,
                 char  *MANA_DEPT_CD,
                 char  *ASSET_CLS,
                 char  *MTR_CD,
                 char  *MTR_SUBCD,
                 char  *DTE,
                 float fInQty,		/* 입고누계 */
                 float fOutQty, 	/* 출고누계 */
                 float fAdjQty){	/* 조정누계 */
  long rv;
  int rows;
  float fQty, fStck = 0;
  double *fsStck;
   
  dce_dbgwrite(DCE_LOG_ERROR,"SetGEUSDLDT..[%s - %s]  %s  %s  %s   %s   %s \n", DEPT_CD, InOut, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE); 
   
  fQty = fInQty - fOutQty - fAdjQty;
  rv = gen_upd_GEUSDLDT(fQty, fInQty, fOutQty, 0, 0, fAdjQty, 0, 0, DEPT_CD,
                        MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
  
  /* 2001-06-28이창남
     청구부서입고에 대하여도 해야되기때문에 불출체크부분 삭제                      
     if ((strcmp(InOut, "B") == 0) && (rv == NO_DATA_FOUND)){  */     
  if (rv == NO_DATA_FOUND) {  	
  
    rv = gen_sel_GEUSDLDT(DEPT_CD
                         ,MANA_DEPT_CD
                         ,ASSET_CLS
                         ,MTR_CD
                         ,MTR_SUBCD
                         ,DTE
                         ,&rows
                         ,&fsStck
                         ); /* 전일재고량 조회 */
    if (CheckReturnValue(rv, "전일재고량조회 : SetGEUSDLDT...gen_sel_GEUSDLDT") <= NO_DATA_FOUND)
      return(ERROR);
    
    dce_dbgwrite(DCE_LOG_ERROR,"%s 일통계 등록 ", DTE); 
      
    if (rows) fStck = fsStck[0];
    fStck += fQty;
      
    rv = gen_ins_GEUSDLDT(DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD,
                          DTE, fStck, fInQty, fOutQty, 0, 0, fAdjQty, 0, 0);
  }
  
  if (strcmp(InOut, "B") == 0){
    if (CheckReturnValue(rv, "불출부서 불출변경에 따른 재설정 SetGEUSDLDT") <= NO_DATA_FOUND)
      return(ERROR);
  } 
  else if (strcmp(InOut, "A") == 0){
    if (CheckReturnValue(rv, "청구부서 입고변경에 따른 재설정 SetGEUSDLDT") <= NO_DATA_FOUND)
      return(ERROR);
  } 
  else if (rv == ERROR){
    CheckReturnValue(rv, "SetGEUSDLDT...일통계");
    return(ERROR);
  }

  /* 소급의 경우 DTE이후의 재고량 수정 */
  rv = gen_upd_GEUSDLDT_01(fQty, DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD,
                           MTR_SUBCD, DTE);
  if (rv == ERROR){
    CheckReturnValue(rv, "SetGEUSDLDT...gen_upd_GEUSDLDT_01");
    return(ERROR);
  }

  return(SUCCESS);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : SetGEEMMLDT                                    | */
/* |    Return Value    :                                                | */
/* |    Description     : 비상약품품목별월통계                           | */
/* |    Special Logic   : ge2_t_01_019                                   | */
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
      if (rv <= NO_DATA_FOUND) {
  	   dce_dbgwrite(DCE_LOG_ERROR,"SetGEEMMLDT...gee_sel_GEEMMLDT.\n");
	   abort_work();
       	   return(rv);
      }
      
      if (rows) fStck = fsStck[0];
      fStck += QTY;
      rv = gee_ins_GEEMMLDT(DEPT_CD, WARD_CD,
                            ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, 0, fStck);
   }
   if (CheckReturnValue(rv, "SetGEEMMLDT...1") <= ERROR) return(ERROR);
   
   /* DTE이후의 재고량 수정 */
   rv = gee_upd_GEEMMLDT_01(QTY, DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE);
   if (rv < NO_DATA_FOUND) {
       dce_dbgwrite(DCE_LOG_ERROR,"SetGEEMMLDT...AllEdit.\n");
       abort_work();
       return(rv);
   }

   return(SUCCESS);
}

/* +---------------------------------------------------------------------+ */
/* |    Functions       : SetGEEMMICT                                    | */
/* |    Return Value    :                                                | */
/* |    Description     : 비상약품 입고관리                              | */
/* |    Special Logic   : ge2_t_01_019                                   | */
/* +---------------------------------------------------------------------+ */
long SetGEEMMICT(char  *PUTIN_CLS,
                 char  *DEPT_CD,
                 char  *YR,
                 char  *SEQ,
                 char  *REQ_DEPT_CD,
                 char  *SUB_DOC_NO,
                 char  *PUTIN_DTE,
                 char  *MstSave,
                 float MTR_CNT,
                 char  *ID,
                 char  *USER_DATE,
                 char  **ASSET_CLS,
                 char  **MTR_CD,
                 char  **MTR_SUBCD,
                 char  **LINE_NO,
                 char  **oldQTY,
                 char  **QTY,
                 char  **DMD_QTY,
                 char  **StateFlg){
  long rv, i;
  int NextSEQ;
  float fQty;
  char  **yr, **seq;
   
   /* 비상약품 입고 순번구하기 
   if (strcmp(SEQ, "0") == 0) {
      NextSEQ = GetNextSEQ(PUTIN_CLS, DEPT_CD, YR);
      if (CheckReturnValue(NextSEQ, "SetGEEMMICT...1") <= NO_DATA_FOUND) return(ERROR);
   } else 
      NextSEQ = atoi(SEQ);
   */
   
  /* 비상약품입고공통 - 불출부서= 비품입고부서 동일 */
  switch(UpdateMode(MstSave)){
    case usInsert:
      NextSEQ = GetNextSEQ(PUTIN_CLS, DEPT_CD, YR);
      if (CheckReturnValue(NextSEQ, "SetGEEMMICT...1") <= NO_DATA_FOUND)
        return(ERROR);
      rv = gee_ins_GEEMMICT(PUTIN_CLS, DEPT_CD, YR, NextSEQ, REQ_DEPT_CD,
                            SUB_DOC_NO, PUTIN_DTE, MTR_CNT, ID, USER_DATE);
      break;
    case usEdit:
      rv = ges_sel_GEEMMICT(SUB_DOC_NO, &yr, &seq);
      if (rv <= NO_DATA_FOUND){
	dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN ges_sel_GEEMMICT\n");
	abort_work();
     	return(rv);
      }
      rv = gee_upd_GEEMMICT(MTR_CNT, PUTIN_CLS, DEPT_CD, yr[0], atof(seq[0]));
      break;
    case usDelete:
      rv = ges_sel_GEEMMICT(SUB_DOC_NO, &yr, &seq);
      if (rv <= NO_DATA_FOUND){
	dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN ges_sel_GEEMMICT\n");
	abort_work();
     	return(rv);
      }
      rv = gee_del_GEEMMICT(PUTIN_CLS, DEPT_CD, yr[0], atof(seq[0]));
      break;
    default:
      rv = NO_DATA_FOUND;
  } 
  if (rv <= NO_DATA_FOUND){
    dce_dbgwrite(DCE_LOG_ERROR, "ERROR IN SetGEEMMICT...2.\n");
    abort_work();
    return(rv);
  }

  for (i = 0; i < MTR_CNT; i++) {
      /* 비상약품입고명세 */
      switch(UpdateMode(StateFlg[i])) {
         case usInsert :
            rv = gee_ins_GEEMMIDT(PUTIN_CLS, DEPT_CD, YR, NextSEQ, atoi(*(LINE_NO + i)),
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                                  atof(*(QTY + i)), atof(*(DMD_QTY + i)));
            fQty = atof(*(QTY + i));
            break;
         case usEdit :
            rv = gee_upd_GEEMMIDT(atof(*(QTY + i)), PUTIN_CLS, DEPT_CD, yr[0], atof(seq[0]),
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
            fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
            break;
         case usDelete :
            rv = gee_del_GEEMMIDT(PUTIN_CLS, DEPT_CD, yr[0], atof(seq[0]),
                                  *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
            fQty = atof(*(QTY + i)) * -1;
            break;
         default : rv = NO_DATA_FOUND;
      }
   if (rv < NO_DATA_FOUND) {
	dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN SetGEEMMICT...3.\n");
	abort_work();
     	return(rv);
   }
      
      /* 비상약품 품목별 월통계 */
      rv = SetGEEMMLDT(DEPT_CD, REQ_DEPT_CD,
                       *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                       PUTIN_DTE, fQty);
      if (rv <= ERROR) return(ERROR);
      
      /* 비상약품재고물품 */
      rv = gee_upd_GEEMMSTT(fQty, DEPT_CD, REQ_DEPT_CD,
                            *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
      if (rv == NO_DATA_FOUND) 
         rv = gee_ins_GEEMMSTT(DEPT_CD, REQ_DEPT_CD,
                               *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                               fQty, PUTIN_DTE);
      if (CheckReturnValue(rv, "SetGEEMMICT...5") <= ERROR) return(ERROR);
   } /* for end */

   return(SUCCESS);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_04_018                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 사용부서 입고 관리                             | */
/* |    Special Logic   :                                                | */
/* +---------------------------------------------------------------------+ */
long ge2_t_04_018(char  *PUTIN_CLS,     /* 사용부서 입고번호 */
                  char  *DEPT_CD,
                  char  *YR,
                  char  *SEQ,		/* 불출순번 */
                  char  *PUTIN_DTE,     /* 입고일 */
                  char  *SUBJECT_NO,    /* 과제번호 */
                  char  *MstSave,       /* 공통 수정여부 */
                  char  *ID,            /* 수정자 */
                  char  *USER_DATE,     /* 수정일 */
                  char  *SEND_DEPT_CD,  /* 발신부서 */
                  char  *SUB_DOC_NO,    /* 참조장표번호 */
                  float MSTCNT,         /* 공통 총 수량 */
                  float COUNT,          /* 명세수량 */
                  char  **ASSET_CLS,    /* 물품코드 */
                  char  **MTR_CD,
                  char  **MTR_SUBCD,
                  char  **LINE_NO,
                  char  **MGT_DEPT,     /* 관리부서 */
                  char  **oldQTY,       /* 수정전 수량 */
                  char  **QTY,          /* 수정후 수량 */
                  char  **DMD_QTY,
                  char  **StateFlg){    /* 명세 상태 */
  long  rv, i;
  int   NextSEQ, *nSeq, rows;
  float fQty;
  char  **cPutIn, **cDept, **cYr, *PutInCls, *DeptCd, *Yr, **oldCONV_QTY;

  cPutIn   = (char **)dce_malloc(10);
  cDept    = (char **)dce_malloc(10);
  cYr      = (char **)dce_malloc(10);
  PutInCls = (char *)dce_malloc(10);
  DeptCd   = (char *)dce_malloc(10);
  Yr       = (char *)dce_malloc(10);

  PutInCls = PUTIN_CLS;
  DeptCd   = DEPT_CD;
  Yr       = YR;

  if (StartTransaction("ge2_t_01_018") <= ERROR_TRANSACTION) return(ERROR);

  /* 2001-11-06 수정시작 */
  for (i = 0;i < COUNT; i++){
     /*- 사용부서 재고관리 여부 확인 - 사용부서 재고원장테이블조회---*/
     rv = geu_sel_GEUSDSTT03(DEPT_CD,
                             MGT_DEPT[i],
                             ASSET_CLS[i],
                             MTR_CD[i],
                             MTR_SUBCD[i],
                             &oldCONV_QTY  );
     if (rv < 0) {
        dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN Selecting from GEUSDSTT - 028.\n");
        abort_work();
        return(rv);  }
     else if (rv > 0) {
        break;   /* 재고관리대상이 하나라도 있으면 break*/
    }
  } 
  
  if (i == COUNT) {
     return(1);  /* 재고관리대상이 하나도 없으면 return */	
  }   /* 2001-11-06수정여기까지*/	
   

  /* 입고 순번구하기 공통 */
  if (strcmp(SEQ, "0") == 0) {     /* insert */
    /* 새로운 입고번호 생성 */
    NextSEQ = GetNextSEQ(PUTIN_CLS, DEPT_CD, YR);
    if (CheckReturnValue(NextSEQ, "ge2_t_01_018...1") <= NO_DATA_FOUND)
      return(ERROR);
  }
  else{      /* edit */
    /* 참조장표번호(불출번호)로 입고번호찾기.(청구에 의한 입고 였을때) */
    rv = geu_sel_GEUSDICT(SUB_DOC_NO, &rows, &cPutIn, &cDept, &cYr, &nSeq);
    if (CheckReturnValue(rv, "ge2_t_01_018...2") <= NO_DATA_FOUND) return(ERROR);

    sprintf(PutInCls, "%s", cPutIn[0]);
    sprintf(DeptCd, "%s", cDept[0]);
    sprintf(Yr, "%s", cYr[0]);
    NextSEQ = nSeq[0];
  }
   
  /* 사용부서입고공통 */
  switch(UpdateMode(MstSave)){
    case usInsert:
      rv = geu_ins_GEUSDICT(PutInCls, DeptCd, Yr, NextSEQ, SEND_DEPT_CD,
                            SUB_DOC_NO, PUTIN_DTE, (int)MSTCNT, SUBJECT_NO, ID,
                            USER_DATE);
      break;
    case usEdit:
      rv = geu_upd_GEUSDICT((int)MSTCNT, PUTIN_DTE, SUBJECT_NO, PutInCls, DeptCd,
                            Yr, NextSEQ);
      break;
    case usDelete:
      rv = geu_del_GEUSDICT(PutInCls, DeptCd, Yr, NextSEQ);
      break;
    default: rv = ERROR;
  }
  if (CheckReturnValue(rv, "ge2_t_01_018...사용부서입고공통") <= NO_DATA_FOUND)
    return(ERROR);

  for (i = 0;i < COUNT; i++){
  	
    /*- 사용부서 재고관리 여부 확인 - 사용부서 재고원장테이블조회--2001-11-06-*/
     rv = geu_sel_GEUSDSTT03(DEPT_CD,
                              MGT_DEPT[i],
                              ASSET_CLS[i],
                              MTR_CD[i],
                              MTR_SUBCD[i],
                              &oldCONV_QTY  );
     if (rv < 0) {
        dce_dbgwrite(DCE_LOG_ERROR,"ERROR IN Selecting from GEUSDSTT - 028.\n");
        abort_work();
        return(rv);  
     }
     else if (rv > 0) {   /* 사용부서 재고관리대상일때만 사용부서 입고에 반영함 2001-11-06*/
       /* 사용부서입고명세 */
       switch(UpdateMode(StateFlg[i])){
         case usInsert:
           if (strcmp(SEND_DEPT_CD, "SVPHC") == 0){
             /* 제제계에서 불출시는 관리부서처럼 수량=환산수량*수량 임*/
             rv = geu_sel_GEUSDSTT03(DEPT_CD, "PHM", ASSET_CLS[i], MTR_CD[i],
                                     MTR_SUBCD[i], &oldCONV_QTY);
             if (rv > 0) fQty = atof(oldCONV_QTY[0])*atof(*(QTY + i));
             else fQty = atof(*(QTY + i));
             /*if (CheckReturnValue(rv, "geu_sel_GEUSDSTT03..환산수량조회") <= NO_DATA_FOUND) return(ERROR);*/

             rv = geu_ins_GEUSDIDT(PutInCls, DeptCd, Yr, NextSEQ,
                                   atoi(*(LINE_NO + i)), *(ASSET_CLS + i),
                                   *(MTR_CD + i), *(MTR_SUBCD + i), fQty,
                                   atof(*(DMD_QTY + i)));
             /*rv = geu_ins_GEUSDIDT(PutInCls, DeptCd, Yr, NextSEQ, atoi(*(LINE_NO + i)),
                                   *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                                    atof(oldCONV_QTY[0])*atof(*(QTY + i)), atof(*(DMD_QTY + i))); */
           }
           else{
             rv = geu_ins_GEUSDIDT(PutInCls, DeptCd, Yr, NextSEQ,
                                   atoi(*(LINE_NO + i)), *(ASSET_CLS + i), 
                                   *(MTR_CD + i), *(MTR_SUBCD + i),
                                   atof(*(QTY + i)), atof(*(DMD_QTY + i)));
             fQty = atof(*(QTY + i));
           }
           break;
         case usEdit:
           if (strcmp(SEND_DEPT_CD,"SVPHC") == 0){
             rv = geu_sel_GEUSDSTT03(DEPT_CD, "PHM", ASSET_CLS[i], MTR_CD[i],
                                     MTR_SUBCD[i], &oldCONV_QTY);
             if (rv > 0)
               fQty = (atof(*(QTY + i)) - atof(*(oldQTY + i))) 
                    * atof(oldCONV_QTY[0]);
             else fQty =  atof(*(QTY + i)) - atof(*(oldQTY + i));
             /*if (CheckReturnValue(rv, "geu_sel_GEUSDSTT03..환산수량조회") <= NO_DATA_FOUND) return(ERROR);*/
             rv = geu_upd_GEUSDIDT(fQty, PutInCls, DeptCd, Yr, NextSEQ,
                                   *(ASSET_CLS + i), *(MTR_CD + i), 
                                   *(MTR_SUBCD + i));
             /*rv = geu_upd_GEUSDIDT(atof(*(QTY + i)), PutInCls, DeptCd, Yr, NextSEQ,
                           *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
              fQty = (atof(*(QTY + i)) - atof(*(oldQTY + i)))*atof(oldCONV_QTY[0]);*/
           }
           else{
             rv = geu_upd_GEUSDIDT(atof(*(QTY + i)), PutInCls, DeptCd, Yr, NextSEQ,
                                   *(ASSET_CLS + i), *(MTR_CD + i), 
                                   *(MTR_SUBCD + i));
             fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
           }
           break;
         case usDelete:
           if (strcmp(SEND_DEPT_CD,"SVPHC") == 0){   /*제제실 */
             rv = geu_sel_GEUSDSTT03(DEPT_CD, "PHM", ASSET_CLS[i], MTR_CD[i],
                                     MTR_SUBCD[i], &oldCONV_QTY);
             if (rv > 0) fQty = (atof(*(QTY + i)) * -1) * atof(oldCONV_QTY[0]);
             else fQty = atof(*(QTY + i)) * -1;
             /*if (CheckReturnValue(rv, "geu_sel_GEUSDSTT03..환산수량조회") <= NO_DATA_FOUND) return(ERROR);*/
             rv = geu_del_GEUSDIDT(PutInCls, DeptCd, Yr, NextSEQ, *(ASSET_CLS + i),
                                   *(MTR_CD + i), *(MTR_SUBCD + i));
             /*fQty = (atof(*(QTY + i)) * -1)*atof(oldCONV_QTY[0]);*/
           }
           else{
             rv = geu_del_GEUSDIDT(PutInCls, DeptCd, Yr, NextSEQ, *(ASSET_CLS + i),
                                   *(MTR_CD + i), *(MTR_SUBCD + i));
             fQty = atof(*(QTY + i)) * -1;
           }
           break;
         default: rv = ERROR;
       }
       if (CheckReturnValue(rv, "ge2_t_01_018...4") <= NO_DATA_FOUND) return(ERROR);

       /* 사용부서재고물품 */
       rv = geu_upd_GEUSDSTT_02(fQty, PUTIN_DTE, DeptCd, *(MGT_DEPT + i),
                                *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                                "9999-12-31");
       if (rv == NO_DATA_FOUND)
         rv = geu_upd_GEUSDSTT_03(fQty, DeptCd, *(MGT_DEPT + i), *(ASSET_CLS + i),
                                  *(MTR_CD + i), *(MTR_SUBCD + i));
       if (rv == ERROR){
         CheckReturnValue(rv, "ge2_t_01_018...재고");
         return(ERROR);
       }

       /* 불출에 따른 청구부서의 입고량변화에 따른 사용부서품목별일통계 */
       rv = SetGEUSDLDT(PUTIN_CLS
                       ,DeptCd
                       ,*(MGT_DEPT + i)
                       ,*(ASSET_CLS + i)
                       ,*(MTR_CD + i)
                       ,*(MTR_SUBCD + i)
                       ,PUTIN_DTE
                       ,fQty
                       ,0
                       ,0
                       );
       if (CheckReturnValue(rv, "ge2_t_01_018...통계") <= ERROR) return(ERROR);
       
    } /* end-if 사용부서 재고관리대상일때만 사용부서 입고에 반영함 */
    
  } /* for end */

  if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
  return(NextSEQ);
}


/* +---------------------------------------------------------------------+ */
/* |    Functions       : ge2_t_04_019                                   | */
/* |    Return Value    :                                                | */
/* |    Description     : 사용부서 불출 관리                             | */
/* |    Special Logic   : GE5204S0.pas                                   | */
/* +---------------------------------------------------------------------+ */
long ge2_t_04_019(char  *DMD_CLS,               /* E : 청구공통, 명세 까지 수정한다. */
                  char  *DMD_DEPT,          
                  char  *DMD_YR,            
                  char  *DMD_SEQ,           
                  char  *TOUT_CLS,              /* 사용부서 불출번호 */
                  char  *DEPT_CD,           
                  char  *YR,                
                  char  *SEQ,               
                  char  *EM,                    /* 비품 구분 : Y:비품입고, N:사용부서입고 */
                  char  *TOUT_DTE,              /* 불출 일자 */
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
                  char  **DMD_QTY,              /* 청구수량 */
                  char  **STATE_FLG){           /* 명세 상태 */
  long rv, i;
  int NextSEQ, iTmp, iMtrCnt;
  char SUB_DOC_NO[16], TOUT_NO[16], ENDFLG[2];
  float fQty, fQtySum = 0, fTotDmd = 0;
   
/*   if (StartTransaction("ge2_t_04_019") <= ERROR_TRANSACTION) return(ERROR);*/
  if (begin_work("ge2_t_04_019") <= 0){
    dce_dbgwrite(DCE_LOG_ERROR, "Failed to begin transacation\n");
    abort_work();
    return(ERROR);
  } 
  
  IsTransaction = Run;

  /*if (DMD_CLS == NULL) return(FAILURE);*/
    
  /* 불출 순번구하기 공통 */
  if (strcmp(SEQ, "0") == 0){/* insert */
    NextSEQ = GetNextSEQ(TOUT_CLS, DEPT_CD, YR);
    if (CheckReturnValue(NextSEQ, "ge2_t_04_019...순번") <= NO_DATA_FOUND)
      return(NextSEQ);
  } 
  else NextSEQ = atoi(SEQ); /* edit */

  SUB_DOC_NO[0] = '\0';
  strcpy(SUB_DOC_NO, DMD_CLS);
  strcat(SUB_DOC_NO, DMD_DEPT);
  iTmp = (5 - strlen(DMD_DEPT));
  for(i = 0; i < iTmp; i++) strcat(SUB_DOC_NO, "-");
  strcat(SUB_DOC_NO, DMD_YR);
  strcat(SUB_DOC_NO, DMD_SEQ);
   
  iMtrCnt = (int)MTR_CNT;
  for (i = 0;i < COUNT;i++){
    /* 사용부서불출명세 */
    switch(UpdateMode(STATE_FLG[i])){
      case usInsert:
        rv = geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                              atoi(*(LINE_NO + i)), *(ASSET_CLS + i),
                              *(MTR_CD + i), *(MTR_SUBCD + i), atof(*(QTY + i)),
                              atof(*(DMD_QTY + i)));
        fQty = atof(*(QTY + i));
        if (CheckReturnValue(rv, "ge2_t_04_019...불출명세추가") <= NO_DATA_FOUND) 
          return(ERROR);
        break;
      case usEdit:
        rv = geu_upd_GEUSDODT(atof(*(QTY + i)), atof(*(DMD_QTY + i)), TOUT_CLS,
                              DEPT_CD, YR, NextSEQ, *(ASSET_CLS + i),
                              *(MTR_CD + i), *(MTR_SUBCD + i));
        fQty = atof(*(QTY + i)) - atof(*(oldQTY + i));
        if (CheckReturnValue(rv, "ge2_t_04_019...불출명세수정") <= NO_DATA_FOUND)
          return(ERROR);
        break;
      case usDelete:
        rv = geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, *(ASSET_CLS + i),
                              *(MTR_CD + i), *(MTR_SUBCD + i));
        fQty = atof(*(QTY + i)) * -1;
        iMtrCnt--;
        if (CheckReturnValue(rv, "ge2_t_04_019...불출명세삭제") <= NO_DATA_FOUND)
          return(ERROR);
        break;
      default:
        rv = NO_DATA_FOUND;
    } /* switch end */

    fQtySum += fQty;

    /* 사용부서재고물품 */
    rv = geu_upd_GEUSDSTT_04(fQty, TOUT_DTE, DEPT_CD, *(MGT_DEPT + i),
                             *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
    if (rv == NO_DATA_FOUND) 
      rv = geu_ins_GEUSDSTT(DEPT_CD, *(MGT_DEPT + i), *(ASSET_CLS + i),
                            *(MTR_CD + i), *(MTR_SUBCD + i), fQty, TOUT_DTE, 0);
    if (CheckReturnValue(rv, "ge2_t_04_019...사용부서재고물품") <= NO_DATA_FOUND)
      return(ERROR);

    /* 청구명세 */
    /* 2001-11-06이창남수정 불출 누적수량 재설정
                 하단으로 이동  청구공통 수정전으로
    (strcmp(*(STATE_FLG + i), "D") == 0) ? strcpy(ENDFLG, "") : strcpy(ENDFLG, "Y");

    rv = ger_upd_GEREQDET(fQty, ENDFLG, DMD_CLS, DMD_DEPT, DMD_YR, atoi(DMD_SEQ),
                          atoi(*(LINE_NO + i)));                   /                          
                           /* *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i));
                          ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]); /
    if (CheckReturnValue(rv, "ge2_t_04_019...청구명세") <= NO_DATA_FOUND)
      return(ERROR);      */

    
    /* 불출부서의 일통계 반영 */
    rv = SetGEUSDLDT(TOUT_CLS
                    ,DEPT_CD
                    ,*(MGT_DEPT + i)
                    ,*(ASSET_CLS + i)
                    ,*(MTR_CD + i)
                    ,*(MTR_SUBCD + i)
                    ,TOUT_DTE
                    ,0
                    ,fQty
                    ,0
                    ); /* 입고, 불출, 조정수량 */  

    if (rv <= NO_DATA_FOUND) return(ERROR);
    
    
/*      if (CheckReturnValue(rv, "ge2_t_04_019...사용부서품목별일통계") <= NO_DATA_FOUND) return(ERROR);*/

  } /* for end */

  /* 사용부서불출공통 */
  switch(UpdateMode(MST_SAVE)){
    case usInsert:
      rv = geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ, DMD_DEPT, SUB_DOC_NO,
                            TOUT_DTE, "Y", iMtrCnt, ID, USER_DATE);
      break;
    case usEdit:
      rv = geu_upd_GEUSDOCT(TOUT_DTE, iMtrCnt, TOUT_CLS, DEPT_CD, YR, NextSEQ);
      break;
    case usDelete:
      rv = geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ);
      break;
    default:
      rv = NO_DATA_FOUND;
  }
  if (CheckReturnValue(rv, "ge2_t_04_019...사용부서불출공통") <= NO_DATA_FOUND)
    return(ERROR);

  /* 2001-11-06이창남수정 불출 누적수량 재설정 */
  /* 청구명세 */
  rv = ger_upd_GEREQDET(DMD_CLS, DMD_DEPT, DMD_YR, atoi(DMD_SEQ) );      
  if (CheckReturnValue(rv, "ge2_t_04_019...청구명세") <= NO_DATA_FOUND)
     return(ERROR);

   /* 청구공통 */
  (strcmp(MST_SAVE, "D") == 0) ? strcpy(ENDFLG, "") : strcpy(ENDFLG, "Y");   
  
  /*2001-11-06이창남 2001-07-26일자 변경내용 부활 불출완료여부설정으로 ENDFLG넘겨주지 않음 
     (구) ,TOUT_END_CD  = $TOUT_END_CD[char] => 함수호출(ft_get_toutendcd)해서 처리  */
  rv = ger_upd_GEREQCMT( /* ENDFLG,  2001-11-06 */
                        fQtySum, 
                        DMD_CLS, 
                        DMD_DEPT, 
                        DMD_YR,
                        atoi(DMD_SEQ));
  if (CheckReturnValue(rv, "ge2_t_04_019...청구공통") <= NO_DATA_FOUND)
    return(ERROR);
   
  TOUT_NO[0] = '\0';             /* 불출 번호 */ 
  strcpy(TOUT_NO, TOUT_CLS);
  strcat(TOUT_NO, DEPT_CD);
/*   iTmp = (5 - strlen(DEPT_CD));
   for(i = 0; i < iTmp; i++) strcat(TOUT_NO, "-"); */
  strcat(TOUT_NO, YR);
  sprintf(TOUT_NO, "%s%d", TOUT_NO, NextSEQ);
   
  if (strcmp(EM, "Y") == 0) /* 비상약품으로 */
    rv = SetGEEMMICT("A", DEPT_CD, YR, SEQ, DMD_DEPT, TOUT_NO, TOUT_DTE,
                     MST_SAVE, COUNT, ID, USER_DATE, ASSET_CLS, MTR_CD,
                     MTR_SUBCD, LINE_NO, oldQTY, QTY, DMD_QTY, STATE_FLG);
  else                      /* 청구부서의 사용부서입고등록 으로 */
    rv = ge2_t_04_018("A", DMD_DEPT, YR, SEQ, TOUT_DTE, "", MST_SAVE, ID,
                      USER_DATE, DEPT_CD, TOUT_NO, MTR_CNT, COUNT, ASSET_CLS, 
                      MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, oldQTY, QTY, DMD_QTY,
                      STATE_FLG);
  if (rv <= NO_DATA_FOUND) return(ERROR);
/*   if (CheckReturnValue(rv, "ge2_t_04_019...입고") <= NO_DATA_FOUND) return(ERROR);*/

  IsTransaction = End;
  if (CommitTransaction() <= NO_DATA_FOUND) return(ERROR);
  
  return(NextSEQ);
}

