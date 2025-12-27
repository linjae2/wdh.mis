/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : GC7340S                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : GC7340S                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'GC7340S')
begin
    DROP procedure GC7340S
end
go
--
--   Exec GC7340S '200405','BE'
--
---------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE GC7340S  @IFIS_MONTH VarChar(06),@ICOST_UNT VarChar(05)
AS
--------------------------------------------------------------------------------------------------------------------------
 Declare @IFIS_MONTH_DY VarChar(08)
--------------------------------------------------------------------------------------------------------------------------
 Create table #Imsi
   (ACCT_CD   Varchar(09),
    PRE_CNT   Float,
    PRE_MONY  Float,
    ACQ_CNT   Float,
    ACQ_MONY  Float,
    DEAL_CNT  Float,
    DEAL_MONY Float,
    MONY      Float,
    PRE_DPRC  Float,
    M_DPRC    Float,
    RED_DPRC  Float,
    DPRC      Float)
--------------------------------------------------------------------------------------------------------------------------
Begin
    Set nocount on

    Select @IFIS_MONTH_DY = ''
    Select @IFIS_MONTH_DY = @IFIS_MONTH+'01'
    --------------------------------------------------------------------------------------------------------------------------
    -- 고정자산명세
    --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = Count(Distinct MGTNO),
           PRE_MONY = Sum(IsNull(ACQ_PRC,0)),
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = 0,
           DEAL_MONY= 0,
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = 0,
           RED_DPRC = 0,
           DPRC     = 0
    From GCFXASDT
    Where ACQ_DTE < @IFIS_MONTH_DY
     And (DEAL_DTE In(Null,'') OR DEAL_DTE >= @IFIS_MONTH_DY)
 And ACCT_CD In (Select ACCT_CD From GCFXMGDT
                     Where COST_UNT Like @ICOST_UNT||'%')
    Group by ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = 0,
           PRE_MONY = 0,
           ACQ_CNT  = Count(Distinct MGTNO),
           ACQ_MONY = Sum(IsNull(ACQ_PRC,0)),
           DEAL_CNT = 0,
           DEAL_MONY= 0,
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = 0,
           RED_DPRC = 0,
           DPRC     = 0
    From GCFXASDT
    Where ACQ_DTE Like @IFIS_MONTH||'%'
      And ACCT_CD in (Select ACCT_CD From GCFXMGDT
                      Where COST_UNTLike @ICOST_UNT||'%')
    Group by ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = 0,
    PRE_MONY = 0,
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = count(*),
           DEAL_MONY= Sum(IsNull(ACQ_PRC,0)),
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = 0,
           RED_DPRC = 0,
  DPRC     = 0
    From GCFXASDT
    Where DEAL_DTE Like @IFIS_MONTH|| '%'
      And ACCT_CD In (Select ACCT_CD From GCFXMGDT
                      Where COST_UNT Like @ICOST_UNT||'%')
    Group by ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
   Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = 0,
           PRE_MONY = 0,
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = 0,
           DEAL_MONY= 0,
           MONY     = 0,
           PRE_DPRC = Sum(IsNull(PRE_DPRC_SUM,0)) +
                      Sum(Case Substring(@IFIS_MONTH,5,2)
                               When '01' Then 0
                               When '02' Then Isnull(DPRC01,0)
                               When '03' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)
                               When '04' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)
                               When '05' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)
                               When '06' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)
                               When '07' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)
                               When '08' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)
                 When '09' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)                               When '10' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)                               When '11' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC0
6,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)+Isnull(DPRC10,0)                               When '12' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)+Isnull(DPRC10,0)+Isnull(DPRC11,0) Else 0 End),
           M_DPRC   = 0,
           RED_DPRC = 0,
           DPRC     = 0
    From GCFADYDT F,(Select A.ACCT_CD ACCT_CD,B.MGTNO MGTNO,B.SEQNO SEQNO
                     From GCFXASTT A, GCFXASDT B
                     Where A.ACCT_CD In (Select ACCT_CD From GCFXMGDT
                                         Where COST_UNT Like @ICOST_UNT||'%')
                                           And A.MGTNO = B.MGTNO
       And B.ACQ_DTE < @IFIS_MONTH_DY
                                           And (B.DEAL_DTE In(Null,'') OR B.DEAL_DTE >= @IFIS_MONTH_DY)) W
    Where F.FIS_YR = LEFT(@IFIS_MONTH,4)
      And F.MGTNO = W.MGTNO
      And F.SEQNO = W.SEQNO
    Group byACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = 0,
           PRE_MONY = 0,
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = count(*),
           DEAL_MONY= Sum(IsNull(ACQ_PRC,0)),
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = Sum(Case Substring(@IFIS_MONTH,5,2)
                               When'01' Then Isnull(DPRC01,0)
                               When '02' Then Isnull(DPRC02,0)
                               When '03' Then Isnull(DPRC03,0)
                               When '04' Then Isnull(DPRC04,0)
                               When '05' Then Isnull(DPRC05,0)
                               When '06' Then Isnull(DPRC06,0)
                               When '07' Then Isnull(DPRC07,0)
                               When '08' Then Isnull(DPRC08,0)
                               When '09' Then Isnull(DPRC09,0)
                               When '10' Then Isnull(DPRC10,0)
                               When '11' Then Isnull(DPRC11,0)
                               When '12' Then Isnull(DPRC12,0) Else 0 End),
           RED_DPRC = 0,
    DPRC     = 0
    From GCFADYDT A, GCFXASTT B
    Where A.FIS_YR = Left(@IFIS_MONTH,4)
      And A.MGTNO  = B.MGTNO
      And B.ACCT_CD In (Select ACCT_CD From GCFXMGDT
                        Where COST_UNT like @ICOST_UNT||'%')
    Group by ACCT_CD
   --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = B.ACCT_CD,
           PRE_CNT  = 0,
           PRE_MONY = 0,
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = 0,
           DEAL_MONY= 0,
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = 0,
           RED_DPRC = Sum(IsNull(PRE_DPRC_SUM,0)) +
                      Sum(Case Substring(Convert(VarChar(10),DateAdd(MM,-1,@IFIS_MONTH),112),5,2)
                               When '01' Then Isnull(DPRC01,0)
                               When '02' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)
                               When '03' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)
                               When '04' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)
                               When '05' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)
                               When '06' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)
                               When '07' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)                               When '08' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC
08,0)
                               When '09' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)
                               When '10' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)+Isnull(DPRC10,0)                               When '11' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DP
RC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)+Isnull(DPRC10,0)+Isnull(DPRC11,0)                               When '12' Then Isnull(DPRC01,0)+Isnull(DPRC02,0)+Isnull(DPRC03,0)+Isnull(DPRC04,0)+Isnull(DPRC05,0)+Isnull(DPRC06,0)+Isnull(DPRC07,0)+Isnull(DPRC08,0)+Isnull(DPRC09,0)+Isnull(DPRC10,0)+Isnull(DPRC11,0)+Isnull(DPRC12,0) Else 0 End),
           DPRC     = 0
    From GCFADYDT A,(Select C.MGTNO MGTNO,C.SEQNO SEQNO,D.ACCT_CD ACCT_CD
                From GCFXASDT C, GCFXASTT D
                     Where C.DEAL_DTE like @IFIS_MONTH||'%'
                       And C.MGTNO = D.MGTNO
                       And D.ACCT_CD In (Select ACCT_CD From GCFXMGDT where COST_UNT like @ICOST_UNT||'%')) B
    Where A.FIS_YR = LEFT(@IFIS_MONTH,4)
      And A.MGTNO = B.MGTNO
      And A.SEQNO = B.SEQNO
    Group by ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    -- 마지막 계산
    --------------------------------------------------------------------------------------------------------------------------
    Select ACCT_CD,
           PRE_CNT  = Sum(PRE_CNT),
           PRE_MONY = Sum(PRE_MONY),
           ACQ_CNT  =Sum(ACQ_CNT),
           ACQ_MONY = Sum(ACQ_MONY),
           DEAL_CNT = Sum(DEAL_CNT),
           DEAL_MONY= Sum(DEAL_MONY),
           MONY     = Sum(PRE_MONY + ACQ_MONY - DEAL_MONY),
           PRE_DPRC = Sum(PRE_DPRC),
           M_DPRC   = Sum(M_DPRC),
           RED_DPRC = Sum(RED_DPRC),
           DPRC     = Sum(PRE_DPRC + M_DPRC - RED_DPRC),
           CAREMAINDER = Sum(PRE_MONY + ACQ_MONY - DEAL_MONY) - Sum(PRE_DPRC + M_DPRC - RED_DPRC)
    From #Imsi
    Where ACCT_CD not in ('13311', '1352', '2312', '2210', '2313')
    Group BY ACCT_CD
    ORDER BY ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    Drop Table #Imsi
    --------------------------------------------------------------------------------------------------------------------------
End

