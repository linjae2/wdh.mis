#################################################################################
###  Server Name : ge2_t_03
###  Description : 
###  RPC List    : 
###  Remark      : 
###  DATE        : 1999.06.27
###  AUTHOR      : 김 홍찬 
#################################################################################
#################################################################################
#|	RPC name : geu_upd_GEUSSTDT
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT:
Update GEUSSTDT
  set
      IN_QTY         =    $IN_QTY[double],          
      OUT_QTY        =    $OUT_QTY[double],         
      BACK_QTY       =    $BACK_QTY[double],        
      EMG_BACK_QTY   =    $EMG_BACK_QTY[double],        
      N1             =    $N1[double],              
      NOR            =    $NOR[double],             
      DAY            =    $DAY[double],             
      EVE            =    $EVE[double],             
      N2             =    $N2[double],              
      DMG_QTY        =    $DMG_QTY[double],         
      DMG_SUM_QTY    =    $DMG_SUM_QTY[double],     
      REAL_STCK      =    $REAL_QTY[double],        
      USE_QTY        =    $USE_QTY[double],         
      BEFORE_QTY     =    $BEFORE_QTY[double],      
      CURR_QTY       =    $CURR_QTY[double],        
      STCK           =    $STCK[double],            
      T              =    $T[double],               
      Y              =    $Y[double],               
      D              =    $D[double],               
      ID             =    $ID[char],                
      USER_DATE      =    $USER_DATE[char],          
      TOUT_CLS_CD    =    $TOUT_CLS_CD[char]          
Where
     DTE               =  $DTE[char]         
and  USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
;       

#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_K
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_K:
Update GEUSSTDT
  set
      IN_QTY         =    $IN_QTY[double],          
      OUT_QTY        =    $OUT_QTY[double],         
      BACK_QTY       =    $BACK_QTY[double],        
      BACK_O_QTY     =    $BACK_O_QTY[double],        
      EMG_BACK_QTY   =    $EMG_BACK_QTY[double],        
      N1             =    $N1[double],              
      NOR            =    $NOR[double],             
      DAY            =    $DAY[double],             
      EVE            =    $EVE[double],             
      N2             =    $N2[double],              
      DMG_QTY        =    $DMG_QTY[double],         
      DMG_SUM_QTY    =    $DMG_SUM_QTY[double],     
      REAL_STCK      =    $REAL_QTY[double],        
      USE_QTY        =    $USE_QTY[double],         
      BEFORE_QTY     =    $BEFORE_QTY[double],      
      CURR_QTY       =    $CURR_QTY[double],        
      STCK           =    $STCK[double],            
      T              =    $T[double],               
      Y              =    $Y[double],               
      D              =    $D[double],               
      ID             =    $ID[char],                
      USER_DATE      =    $USER_DATE[char],          
      TOUT_CLS_CD    =    $TOUT_CLS_CD[char]          
Where
     DTE               =  $DTE[char]         
and  USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
;                    

#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_01
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_01:

Update GEUSSTDT
  set
      DMG_SUM_QTY    =   NVL(DMG_SUM_QTY,0)+ $DMG_SUM_QTY_MINUS[double],      
      BEFORE_QTY     =   NVL(BEFORE_QTY,0)+ $BEFORE_QTY[double],      
      CURR_QTY       =   NVL(CURR_QTY,0)  + $CURR_QTY[double]      
Where
     USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
and  DTE               >  $DTE[char]         
;                     

#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_06
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_06:

Update GEUSSTDT
  set
      DMG_SUM_QTY    =   NVL(DMG_SUM_QTY,0)+ $DMG_SUM_QTY_MINUS[double]      
Where
     USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
and  DTE               >  $DTE[char]         
;                     

#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_02
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_02:

Update GEUSSTDT
  set
      T     		=   $iT[double],      
      Y     		=   $iY[double],      
      D     		=   $iD[double],      
      ID    		=   $iID[char],
      USER_DATE     	=   $iUSER_DATE[char]
Where
     USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
and  DTE               =  $DTE[char]         
;                     
  
#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_03
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_03:

Update GEUSSTDT
  set
      BEFORE_QTY     =  $BEFORE_QTY[double]      
Where
     USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
and  DTE               =  $DTE[char]         
;                     

#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_04
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_04:

Update GEUSSTDT
  set
      CURR_QTY     =  nvl(BEFORE_QTY,0) - nvl(USE_QTY,0) + nvl(BACK_QTY,0) + nvl(IN_QTY,0)
Where
     USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
and  DTE               =  $DTE[char]         
;                     

#################################################################################
#|	RPC name : geu_upd_GEUSSTDT_05
#|	Description :사용부서통계정보에 Update.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_upd_GEUSSTDT_05:

Update GEUSSTDT
  set
      D     =  nvl(STCK,0) - nvl($I_T[double],0) - nvl(CURR_QTY,0),
      Y     =  nvl($I_T[double],0),
      T     =  D + Y
Where
     USE_DEPT_CD       =  $USE_DEPT_CD[char] 
and  MANA_DEPT_CD      =  $MANA_DEPT_CD[char]
and  ASSET_CLS         =  $ASSET_CLS[char]   
and  MTR_CD            =  $MTR_CD[char]      
and  MTR_SUBCD         =  $MTR_SUBCD[char]   
and  DTE               =  $DTE[char]         
;                     
  
#################################################################################
#|	RPC name : geu_ins_GEUSSTDT
#|	Description :사용부서통계정보에 추가한다.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_ins_GEUSSTDT:
insert into GEUSSTDT(DTE,                    
		     USE_DEPT_CD,            
                     MANA_DEPT_CD,           
                     ASSET_CLS,              
                     MTR_CD,                 
                     MTR_SUBCD,              
                     IN_QTY,                 
                     OUT_QTY,                
                     BACK_QTY,               
                     EMG_BACK_QTY,               
                     N1,                     
                     NOR,                    
                     DAY,                    
                     EVE,                    
                     N2,                     
                     DMG_QTY,                
                     DMG_SUM_QTY,            
                     REAL_STCK,              
                     USE_QTY,                
                     BEFORE_QTY,             
                     CURR_QTY,               
                     STCK,                   
                     T,                      
                     Y,                      
                     D,                      
                     ID,                     
                     USER_DATE,
                     TOUT_CLS_CD)              
             Values ($DTE[char],
		     $USE_DEPT_CD[char],
                     $MANA_DEPT_CD[char],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $IN_QTY[double],
                     $OUT_QTY[double],
                     $BACK_QTY[double],
                     $EMG_BACK_QTY[double],
                     $N1[double],
                     $NOR[double],
                     $DAY[double],
                     $EVE[double],
                     $N2[double],
                     $DMG_QTY[double],
                     $DMG_SUM_QTY[double],
                     $REAL_STCK[double],
                     $USE_QTY[double],
                     $BEFORE_QTY[double],
                     $CURR_QTY[double],
                     $STCK[double],
                     $T[double],
                     $Y[double],
                     $D[double],
                     $ID[char],
                     $USER_DATE[char],
                     $TOUT_CLS_CD[char])
;                     

#################################################################################
#|	RPC name : geu_ins_GEUSSTDT_K
#|	Description :사용부서통계정보에 추가한다.
#|	Relational Table :GEUSSTDT
#################################################################################
geu_ins_GEUSSTDT_K:
insert into GEUSSTDT(DTE,                    
		     USE_DEPT_CD,            
                     MANA_DEPT_CD,           
                     ASSET_CLS,              
                     MTR_CD,                 
                     MTR_SUBCD,              
                     IN_QTY,                 
                     OUT_QTY,                
                     BACK_QTY,  
                     BACK_O_QTY,             
                     EMG_BACK_QTY,               
                     N1,                     
                     NOR,                    
                     DAY,                    
                     EVE,                    
                     N2,                     
                     DMG_QTY,                
                     DMG_SUM_QTY,            
                     REAL_STCK,              
                     USE_QTY,                
                     BEFORE_QTY,             
                     CURR_QTY,               
                     STCK,                   
                     T,                      
                     Y,                      
                     D,                      
                     ID,                     
                     USER_DATE,
                     TOUT_CLS_CD)              
             Values ($DTE[char],
		     $USE_DEPT_CD[char],
                     $MANA_DEPT_CD[char],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $IN_QTY[double],
                     $OUT_QTY[double],
                     $BACK_QTY[double],
                     $BACK_O_QTY[double],
                     $EMG_BACK_QTY[double],
                     $N1[double],
                     $NOR[double],
                     $DAY[double],
                     $EVE[double],
                     $N2[double],
                     $DMG_QTY[double],
                     $DMG_SUM_QTY[double],
                     $REAL_STCK[double],
                     $USE_QTY[double],
                     $BEFORE_QTY[double],
                     $CURR_QTY[double],
                     $STCK[double],
                     $T[double],
                     $Y[double],
                     $D[double],
                     $ID[char],
                     $USER_DATE[char],
                     $TOUT_CLS_CD[char])
;                     

#################################################################################
#| 	RPC Name	: ges_sel_GESSSMNT
#|	Description	: 전표번호의 순번을 구한다.
#|	Relational Table: GESSSMNT
#################################################################################
ges_sel_GESSSMNT:
select 
       [int] (nvl(MAX(SEQ), 0) + 1) nextSEQ
from   
       GESSSNMT
where  
       SLP_CLS = $SLP_CLS[char]
   and DEPT_CD = $DEPT_CD[char]
   and YR      = $YR[char]
;

#+------------------------------------------------------------------------------+
#|	RPC Name	: ges_ins_GESSSMNT
#|	Description	: 전표번호의 순번을 추가한다.
#|	Relational Table: GESSSMNT
#+------------------------------------------------------------------------------+
ges_ins_GESSSMNT:
insert into GESSSNMT(SLP_CLS,
                     DEPT_CD,
                     YR,
                     SEQ)
              values($SLP_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int])
; 

#+------------------------------------------------------------------------------+
#|	RPC Name	: ges_upd_GESSSMNT
#|	Description	: 전표번호의 순번을 수정한다.
#|	Relational Table: GESSSMNT
#+------------------------------------------------------------------------------+
ges_upd_GESSSMNT:
update GESSSNMT
   set SEQ     = $SEQ[int]
where  
       SLP_CLS = $SLP_CLS[char]
   and DEPT_CD = $DEPT_CD[char]
   and YR      = $YR[char]
;

#################################################################################
#|	RPC name : geu_ins_GEUSDOCT
#|	Description :사용부서불출공통 추가한다.
#|	Relational Table :GEUSDOCT  GE6104T0.pas GE5204T0.pas
#################################################################################
geu_ins_GEUSDOCT:
insert into GEUSDOCT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     TOUT_DTE,
                     BACK_YN,
                     MTR_CNT,
                     TOUT_CLS_CD,
                     ID,
                     USER_DATE)
              values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $TOUT_DTE[char],
                     $BACK_YN[char],
                     $MTR_CNT[double],
                     $TOUT_CLS_CD[char],
                     $ID[char],
                     $USER_DATE[char])
;

#################################################################################
#|	RPC name : geu_ins_GEUSDICT
#|	Description :사용부서불출공통 추가한다.
#|	Relational Table :GEUSDOCT  GE6104T0.pas GE5204T0.pas
#################################################################################
geu_ins_GEUSDICT:
insert into GEUSDICT(PUTIN_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     SEND_DEPT_CD,
                     PUTIN_DTE,
                     MTR_CNT,
                     TOUT_CLS_CD,
                     ID,
                     USER_DATE)
              values($PUTIN_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $SEND_DEPT_CD[char],
                     $PUTIN_DTE[char],
                     $MTR_CNT[double],
                     $TOUT_CLS_CD[char],
                     $ID[char],
                     $USER_DATE[char])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDOCT
#|	Description :사용부서불출공통 edit한다.
#|	Relational Table :GEUSDOCT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDOCT:
update	GEUSDOCT
set	TOUT_DTE    = $TOUT_DTE[char],
	MTR_CNT     = $MTR_CNT[int],
	TOUT_CLS_CD = $TOUT_CLS_CD[char]
where
	TOUT_CLS    = $TOUT_CLS[char]
    and	DEPT_CD     = $DEPT_CD[char]
    and	YR          = $YR[char]
    and	SEQ         = $SEQ[int]
;
#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDOCT01
#|	Description :사용부서불출공통 edit한다.
#|	Relational Table :GEUSDOCT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDOCT01:
update	GEUSDOCT
set
	MTR_CNT     = $MTR_CNT[int]
where
	TOUT_CLS    = $TOUT_CLS[char]
    and	DEPT_CD     = $DEPT_CD[char]
    and	YR          = $YR[char]
    and	SEQ         = $SEQ[int]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDICT
#|	Description :사용부서불출공통 edit한다.
#|	Relational Table :GEUSDOCT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDICT:
update	GEUSDICT
set	PUTIN_DTE    = $PUTIN_DTE[char],
	MTR_CNT     = $MTR_CNT[int],
	TOUT_CLS_CD = $TOUT_CLS_CD[char],
	ID	    = $ID[char],
	USER_DATE   = $USER_DATE[char]
where
	PUTIN_CLS    = $PUTIN_CLS[char]
    and	DEPT_CD     = $DEPT_CD[char]
    and	YR          = $YR[char]
    and	SEQ         = $SEQ[int]
    and SEND_DEPT_CD = $SEND_DEPT_CD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDOCT
#|	Description :사용부서불출공통 delete한다.
#|	Relational Table :GEUSDOCT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_del_GEUSDOCT:
delete	GEUSDOCT
where
	TOUT_CLS = $TOUT_CLS[char]
    and DEPT_CD  = $DEPT_CD[char]
    and YR       = $YR[char]
    and SEQ      = $SEQ[int]
;


#################################################################################
#|	RPC name : geu_ins_GEUSDODT
#|	Description :사용부서불출명세 추가한다.
#|	Relational Table :GEUSDODT  GE6104T0.pas GE5204T0.pas
##################################################################################
geu_ins_GEUSDODT:
insert into GEUSDODT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     LINE_NO,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     QTY,
                     REAL_STCK,
                     DMD_QTY)                           
             values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double],
                     $REAL_STCK[double],
                     $DMD_QTY[double])
;


#################################################################################
#|	RPC name : geu_ins_GEUSDODT_01
#|	Description :사용부서불출명세 추가한다.
#|	Relational Table :GEUSDODT  GE6104T0.pas GE5204T0.pas
#################################################################################
geu_ins_GEUSDODT_01:
insert into GEUSDODT(TOUT_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     LINE_NO,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     QTY,
                     REAL_STCK)
              values($TOUT_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double],
                     $REAL_STCK[double])
;


#################################################################################
#|	RPC name : geu_ins_GEUSDIDT_01
#|	Description :사용부서불출명세 추가한다.
#|	Relational Table :GEUSDODT  GE6104T0.pas GE5204T0.pas
#################################################################################
geu_ins_GEUSDIDT_01:
insert into GEUSDIDT(PUTIN_CLS,
                     DEPT_CD,
                     YR,
                     SEQ,
                     LINE_NO,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     QTY)
              values($PUTIN_CLS[char],
                     $DEPT_CD[char],
                     $YR[char],
                     $SEQ[int],
                     $LINE_NO[int],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDODT
#|	Description :사용부서불출명세 edit한다.
#|	Relational Table :GEUSDODT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDODT:
update	GEUSDODT
set	QTY       = $QTY[double],
	REAL_STCK = $REAL_STCK[double],
	DMD_QTY   = $DMD_QTY[double]
where
	TOUT_CLS  = $TOUT_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDODT_02
#|	Description :사용부서불출명세 edit한다.
#|	Relational Table :GEUSDODT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDODT_02:
update	GEUSDODT
set	
   QTY       = $QTY[double],
   REAL_STCK    = $REAL_STCK[double]
where
	TOUT_CLS  = $TOUT_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDIDT_02
#|	Description :사용부서불출명세 edit한다.
#|	Relational Table :GEUSDIDT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDIDT_02:
update	GEUSDIDT
set	
   QTY       = $QTY[double]
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_del_GEUSDODT
#|	Description :사용부서불출명세 delete한다.
#|	Relational Table :GEUSDODT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_del_GEUSDODT:
delete	GEUSDODT
where
	TOUT_CLS  = $TOUT_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[int]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDODT
#|	Description :사용부서불출명세 select한다.
#|	Relational Table :GEUSDODT
#+------------------------------------------------------------------------------+
geu_sel_GEUSDODT:
select
	[float]  A.SEQ
from
	GEUSDODT A, GEUSDOCT B
where
	A.TOUT_CLS  = B.TOUT_CLS
    and A.DEPT_CD   = B.DEPT_CD
    and A.YR        = B.YR
    and A.SEQ       = B.SEQ
    and A.ASSET_CLS = $ASSET_CLS[char]
    and A.MTR_CD    = $MTR_CD[char]
    and A.MTR_SUBCD = $MTR_SUBCD[char]
    and B.TOUT_CLS  = $TOUT_CLS[char]
    and B.DEPT_CD   = $DEPT_CD[char]
    and B.YR        = $YR[char]
    and B.TOUT_DTE  > $TOUT_DTE[char]
;


#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDODT_01
#|	Description :사용부서불출명세 select한다. 새로운 line번호 생성
#|	Relational Table :GEUSDODT
#+------------------------------------------------------------------------------+
geu_sel_GEUSDODT_01:
select
  [char] nvl(MAX(LINE_NO),0) + 1 LINE_NO
from
  GEUSDODT
where TOUT_CLS = $TOUT_CLS[char]
  and DEPT_CD  = $DEPT_CD[char]   
  and YR       = $YR[char]        
  and SEQ      = $SEQ[float]
;


#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDIDT_01
#|	Description :사용부서불출명세 select한다.
#|	Relational Table :GEUSDIDT
#+------------------------------------------------------------------------------+
geu_sel_GEUSDIDT_01:
select
	[char]  MAX(LINE_NO)+1 LINE_NO
from
	GEUSDIDT
where
	PUTIN_CLS = $PUTIN_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]   
    and YR        = $YR[char]        
    and SEQ       = $SEQ[float]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDODT_01
#|	Description :사용부서불출명세 edit한다.
#|	Relational Table :GEUSDODT
#+------------------------------------------------------------------------------+
geu_upd_GEUSDODT_01:
update	GEUSDODT
set	QTY       = nvl(QTY, 0) - $QTY[double]
where
	TOUT_CLS  = $TOUT_CLS[char]
    and DEPT_CD   = $DEPT_CD[char]
    and YR        = $YR[char]
    and SEQ       = $SEQ[double]
    and ASSET_CLS = $ASSET_CLS[char]
    and MTR_CD    = $MTR_CD[char]
    and MTR_SUBCD = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDSTT_04
#|	Description :사용부서재고물품 수정한다.
#|	Relational Table :GEUSDSTT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDSTT_04:
update GEUSDSTT
   set CURR_STCK_QTY = CURR_STCK_QTY - $CURR_STCK_QTY[double],
       FST_TOUT_DTE  = $FST_TOUT_DTE[char]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
;
#+------------------------------------------------------------------------------+
#|	RPC name : geu_upd_GEUSDSTT_05
#|	Description :사용부서재고물품 수정한다.
#|	Relational Table :GEUSDSTT  GE5204T0.pas
#+------------------------------------------------------------------------------+
geu_upd_GEUSDSTT_05:
update GEUSDSTT
   set CURR_STCK_QTY = $CURR_STCK_QTY[double],
       FST_TOUT_DTE  = $FST_TOUT_DTE[char]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : geu_ins_GEUSDSTT
#|	Description :사용부서재고물품 INSERT한다.
#|	Relational Table :GEUSDSTT  GE5202T0.pas
#+------------------------------------------------------------------------------+
geu_ins_GEUSDSTT:
insert into GEUSDSTT(USE_DEPT_CD,
		     MANA_DEPT_CD,
		     ASSET_CLS,
		     MTR_CD,
		     MTR_SUBCD,
		     CURR_STCK_QTY,
		     FST_TOUT_DTE,
		     SOME_STCK)
	      values($USE_DEPT_CD[char],
		     $MANA_DEPT_CD[char],
		     $ASSET_CLS[char],
		     $MTR_CD[char],
		     $MTR_SUBCD[char],
		     $CURR_STCK_QTY[double],
		     $FST_TOUT_DTE[char],
		     $SOME_STCK[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : ger_upd_GEREQDET
#|	Description :청구물품명세 테이블을 edit한다.      
#|	Relational Table :GEREQDET  GE5102T0.pas
#+------------------------------------------------------------------------------+
ger_upd_GEREQDET:
update	GEREQDET
set	TOUT_ACCU_QTY = nvl(TOUT_ACCU_QTY, 0) + $TOUT_ACCU_QTY[double],
	TOUT_END_CD   = $TOUT_END_CD[char]
where
	DMD_CLS       = $DMD_CLS[char]
    and DEPT_CD       = $DEPT_CD[char]
    and YR            = $YR[char]
    and SEQ           = $SEQ[int]
    and ASSET_CLS     = $ASSET_CLS[char]
    and MTR_CD        = $MTR_CD[char]
    and MTR_SUBCD     = $MTR_SUBCD[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : gen_upd_GEUSDLDT
#|	Description :사용부서품목별월통계에 수정한다.
#|	Relational Table :GEUSDLDT  GE6104T0.pas GE5203T0.pas
#+------------------------------------------------------------------------------+
gen_upd_GEUSDLDT:
update GEUSDLDT
   set B_M_STCK_QTY       = nvl(B_M_STCK_QTY,0)       + $QTY[double],
       PUTIN_SUM_QTY      = nvl(PUTIN_SUM_QTY,0)      + $PUTIN_SUM_QTY[double],
       TOUT_SUM_QTY       = nvl(TOUT_SUM_QTY,0)       + $TOUT_SUM_QTY[double],
       BACK_PUTIN_SUM_QTY = nvl(BACK_PUTIN_SUM_QTY,0) + $BACK_PUTIN_SUM_QTY[double],
       BACK_POUT_SUM_QTY  = nvl(BACK_POUT_SUM_QTY,0)  + $BACK_POUT_SUM_QTY[double],
       ADJ_SUM_QTY        = nvl(ADJ_SUM_QTY,0)        + $ADJ_SUM_QTY[double],
       BAD_SUM_QTY        = nvl(BAD_SUM_QTY,0)        + $BAD_SUM_QTY[double],
       OCS_SUM_QTY        = nvl(OCS_SUM_QTY,0)       + $OCS_SUM_QTY[double]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and DTE           = $DTE[char]
;


#+------------------------------------------------------------------------------+
#|	RPC name : gen_sel_GEUSDLDT
#|	Description :사용부서품목별월통계에 select한다.
#|	Relational Table :GEUSDLDT
#+------------------------------------------------------------------------------+
gen_sel_GEUSDLDT:
select
	[double] nvl(A.B_M_STCK_QTY, 0) B_M_STCK_QTY
from
	GEUSDLDT A
where
	A.USE_DEPT_CD  = $USE_DEPT_CD[char]
    and A.MANA_DEPT_CD = $MANA_DEPT_CD[char]
    and A.ASSET_CLS    = $ASSET_CLS[char]
    and A.MTR_CD       = $MTR_CD[char]
    and A.MTR_SUBCD    = $MTR_SUBCD[char]
    and A.DTE          = 
		(select	max(B.DTE)
		 from	GEUSDLDT B
		 where
		 	B.USE_DEPT_CD  = A.USE_DEPT_CD
    		    and B.MANA_DEPT_CD = A.MANA_DEPT_CD
    		    and B.ASSET_CLS    = A.ASSET_CLS
    		    and B.MTR_CD       = A.MTR_CD
    		    and B.MTR_SUBCD    = A.MTR_SUBCD
    		    and B.DTE          <= $DTE[char]
    		)
;

#################################################################################
#|	RPC name : gen_ins_GEUSDLDT
#|	Description :사용부서품목별월통계에 추가한다.
#|	Relational Table :GEUSDLDT  GE6104T0.pas
#################################################################################
gen_ins_GEUSDLDT:
insert into GEUSDLDT(USE_DEPT_CD,
                     MANA_DEPT_CD,
                     ASSET_CLS,
                     MTR_CD,
                     MTR_SUBCD,
                     DTE,
                     B_M_STCK_QTY,
                     PUTIN_SUM_QTY,
                     TOUT_SUM_QTY,
                     BACK_PUTIN_SUM_QTY,
                     BACK_POUT_SUM_QTY,
                     ADJ_SUM_QTY,
                     BAD_SUM_QTY,
                     OCS_SUM_QTY)
              values($USE_DEPT_CD[char],
                     $MANA_DEPT_CD[char],
                     $ASSET_CLS[char],
                     $MTR_CD[char],
                     $MTR_SUBCD[char],
                     $DTE[char],
                     $B_M_STCK_QTY[double],
                     $PUTIN_SUM_QTY[double],
                     $TOUT_SUM_QTY[double],
                     $BACK_PUTIN_SUM_QTY[double],
                     $BACK_POUT_SUM_QTY[double],
                     $ADJ_SUM_QTY[double],
                     $BAD_SUM_QTY[double],
                     $OCS_SUM_QTY[double])
;

#+------------------------------------------------------------------------------+
#|	RPC name : gen_upd_GEUSDLDT_01
#|	Description :사용부서품목별월통계에 수정한다.
#|	Relational Table :GEUSDLDT  
#+------------------------------------------------------------------------------+
gen_upd_GEUSDLDT_01:
update GEUSDLDT
   set B_M_STCK_QTY  = nvl(B_M_STCK_QTY,0) + $QTY[double],
       TOUT_SUM_QTY  = nvl(TOUT_SUM_QTY,0) + $fQTY[double]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and DTE           > $DTE[char]
;

#+------------------------------------------------------------------------------+
#|	RPC name : gen_upd_GEUSDLDT_02
#|	Description :사용부서품목별월통계에 수정한다.
#|	Relational Table :GEUSDLDT  
#+------------------------------------------------------------------------------+
gen_upd_GEUSDLDT_02:
update GEUSDLDT
   set B_M_STCK_QTY  = $B_M_STCK_QTY[double]
 where 
       USE_DEPT_CD   = $USE_DEPT_CD[char]
   and MANA_DEPT_CD  = $MANA_DEPT_CD[char]
   and ASSET_CLS     = $ASSET_CLS[char]
   and MTR_CD        = $MTR_CD[char]
   and MTR_SUBCD     = $MTR_SUBCD[char]
   and DTE           = $DTE[char]
;


#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDOCT
#|	Description :사용부서불출공통을 조회한다.
#|	Relational Table :GEUSDOCT  
#+------------------------------------------------------------------------------+
geu_sel_GEUSDOCT:
select
  [char] YR,
  [char] SEQ
from  GEUSDOCT
Where TOUT_DTE    = $DTE[char]
  AND DEPT_CD     = $DEPT_CD[char]
  AND TOUT_CLS    = $TOUT_CLS[char]
  AND TOUT_CLS_CD = $TOUT_CLS_CD[char]
  AND BACK_YN     = $BACK_YN[char]
;


#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDOCT_01
#|	Description :사용부서불출공통을 조회한다.
#|	Relational Table :GEUSDOCT  
#+------------------------------------------------------------------------------+
geu_sel_GEUSDOCT_01:

select 
       [char] SEQ
 from  GEUSDOCT
 WHERE TOUT_DTE = $DTE[char]
  AND  TOUT_CLS = $TOUT_CLS[char]
  AND  DEPT_CD  = $DEPT_CD[char]
  AND  TOUT_CLS_CD = $TOUT_CLS_CD[char]
  ;
  
#+------------------------------------------------------------------------------+
#|	RPC name : geu_sel_GEUSDICT_01
#|	Description :사용부서불출공통을 조회한다.
#|	Relational Table :GEUSDICT  
#+------------------------------------------------------------------------------+
geu_sel_GEUSDICT_01:

select 
       [char] SEQ
 from  GEUSDICT
 WHERE PUTIN_DTE = $DTE[char]
  AND  PUTIN_CLS = $TOUT_CLS[char]
  AND  DEPT_CD   = $DEPT_CD[char]
  AND  TOUT_CLS_CD = $TOUT_CLS_CD[char]
  AND  SEND_DEPT_CD = 'OCS'
  ;
  
###############################################################################################
### RPC name : geu_sel_GEUSDLDT_01
### Description :  전일재고수량
### Relational Table : GEUSDLDT
###############################################################################################
geu_sel_GEUSDLDT_01:

select 
        [char] F.B_M_STCK_QTY				BeforeQty,
	[char] D.B_M_STCK_QTY		 		CurrQty
from GEUSDLDT D, GEUSDLDT F
Where  	D.MANA_DEPT_CD = $I_MANA_DEPT_CD[char]
    and	D.USE_DEPT_CD  = $I_USE_DEPT_CD[char]
    and	D.ASSET_CLS    = $I_ASSET_CLS[char]
    and	D.MTR_CD       = $I_MTR_CD[char]
    and	D.MTR_SUBCD    = $I_MTR_SUBCD[char]
    and	D.DTE          = 
		(select	max(E.DTE)
		 from	GEUSDLDT E
		 where
		 	E.USE_DEPT_CD  = D.USE_DEPT_CD
		    and E.MANA_DEPT_CD = D.MANA_DEPT_CD
		    and E.ASSET_CLS    = D.ASSET_CLS
		    and E.MTR_CD       = D.MTR_CD
		    and E.MTR_SUBCD    = D.MTR_SUBCD
		    and E.DTE          <= $I_DTE[char]
		)
    and	F.MANA_DEPT_CD = D.MANA_DEPT_CD
    and	F.USE_DEPT_CD  = D.USE_DEPT_CD
    and	F.ASSET_CLS    = D.ASSET_CLS
    and	F.MTR_CD       = D.MTR_CD
    and	F.MTR_SUBCD    = D.MTR_SUBCD
    and	F.DTE          = 
		(select	max(EE.DTE)
		 from	GEUSDLDT EE
		 where
		 	EE.USE_DEPT_CD  = F.USE_DEPT_CD
		    and EE.MANA_DEPT_CD = F.MANA_DEPT_CD
		    and EE.ASSET_CLS    = F.ASSET_CLS
		    and EE.MTR_CD       = F.MTR_CD
		    and EE.MTR_SUBCD    = F.MTR_SUBCD
		    and EE.DTE          < $I_DTE[char]
		)
;

###############################################################################################
### RPC name : geu_sel_GEUSSTDT
### Description :  전일재고수량
### Relational Table : GEUSSTDT
###############################################################################################
geu_sel_GEUSSTDT:
select 
	[char] 	DTE,
   	[char]  nvl(CURR_QTY,0) CurrQty,
   	[char]  nvl(STCK,0) stck
from GEUSSTDT
Where  	USE_DEPT_CD  = $I_USE_DEPT_CD[char]
    and	MANA_DEPT_CD = $I_MANA_DEPT_CD[char]
    and	ASSET_CLS    = $I_ASSET_CLS[char]
    and	MTR_CD       = $I_MTR_CD[char]
    and	MTR_SUBCD    = $I_MTR_SUBCD[char]
    and	DTE          >= $I_DTE[char] 
order by DTE
;

  
###############################################################################################
### RPC name : geu_sel_GEUSSTDT_01
### Description :  전날 T 구하기
### Relational Table : GEUSSTDT
###############################################################################################
geu_sel_GEUSSTDT_01:

SELECT 
   [char]   nvl(T,0) beforeT
  FROM GEUSSTDT 
 WHERE ASSET_CLS    = $I_ASSET_CLS[char]
   AND MTR_CD       = $I_MTR_CD[char]
   AND MTR_SUBCD    = $I_MTR_SUBCD[char]
   AND USE_DEPT_CD  = $I_DEPT_CD[char]
   AND MANA_DEPT_CD = $I_MANA_DEPT_CD[char]
   AND DTE          = $I_DTE[char]
;

###############################################################################################
### RPC name : geu_sel_GEUSSTDT_02
### Description :  
### Relational Table : GEUSSTDT
###############################################################################################
geu_sel_GEUSSTDT_02:

SELECT 
   [char]   nvl(CURR_QTY,0) CurrQty
  FROM GEUSSTDT 
 WHERE ASSET_CLS    = $I_ASSET_CLS[char]
   AND MTR_CD       = $I_MTR_CD[char]
   AND MTR_SUBCD    = $I_MTR_SUBCD[char]
   AND USE_DEPT_CD  = $I_DEPT_CD[char]
   AND MANA_DEPT_CD = $I_MANA_DEPT_CD[char]
   AND DTE          = $I_DTE[char]
;

###############################################################################################
### RPC name : geu_sel_GEUSSTDT_03
### Description :  
### Relational Table : GEUSSTDT
###############################################################################################
geu_sel_GEUSSTDT_03:

SELECT 
   [char]   DTE
  FROM GEUSSTDT 
 WHERE USE_DEPT_CD  = $I_DEPT_CD[char]
   AND MANA_DEPT_CD = 'SVPHA'
   AND DTE          <> $I_DTE[char]
;

#################################################################################
### 1 RPC name : ges_sel_GESSSNMT
###  Description : 전표번호부여 테이블을 조회한다.
###  Relational Table :GESSSNMT
#################################################################################

ges_sel_GESSSNMT:

  Select	[char] Nvl(Max(SEQ),0)+1 nextSEQ
   from		GESSSNMT
  Where
  		SLP_CLS = $I_SLP_CLS[char]
    And		DEPT_CD = $I_DEPT_CD[char]
    And 	YR      = $I_YR[char]
;

#################################################################################
### 2 RPC name : ges_ins_GESSSNMT
###  Description : 전표번호부여 테이블을 insert한다.
###  Relational Table :GESSSNMT
#################################################################################

ges_ins_GESSSNMT:
 
    insert into GESSSNMT(
			SLP_CLS,
			DEPT_CD,
			YR,
			SEQ)
    		 values (
			$SLP_CLS[char],
		   	$DEPT_CD[char],
			$YR[char],
			$nextSEQ[float]);


#################################################################################
### 3 RPC name : ges_upd_GESSSNMT
###  Description : 전표번호부여 테이블을 update한다.
###  Relational Table :GESSSNMT
#################################################################################

ges_upd_GESSSNMT:

   update  GESSSNMT
	
	set
	SEQ		= $nextSEQ[float]
 where 
	SLP_CLS		= $I_SLP_CLS[char]
  And   DEPT_CD		= $I_DEPT_CD[char]
  And   YR		= $I_YR[char]
;

#################################################################################
### 3 RPC name : get_trunc_qty
###  Description : 
###  Relational Table :GESSSNMT
#################################################################################

get_trunc_qty:

select [char] trunc($QTY[double],2) QTY
from dual;
