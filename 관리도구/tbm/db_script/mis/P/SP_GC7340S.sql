/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : SP_GC7340S                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : SP_GC7340S                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'SP_GC7340S')
begin
    DROP procedure SP_GC7340S
end
go
--
--   Exec GC7340S '200405','BE'
--
---------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE SP_GC7340S  @IFIS_MONTH VarChar(06),@ICOST_UNT VarChar(05)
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
print @IFIS_MONTH
print @ICOST_UNT

    Select @IFIS_MONTH_DY = ''
 Select @IFIS_MONTH_DY = @IFIS_MONTH+'01'
    --------------------------------------------------------------------------------------------------------------------------
    -- 고정자산명세
    --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = Count(Distinct MGTNO),
           PRE_MONY = IsNull(Sum(ACQ_PRC),0),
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
           ACQ_MONY = IsNull(Sum(ACQ_PRC),0),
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
                      Where COST_UNT Like @ICOST_UNT||'%')
    Group by ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = 0,
           PRE_MONY = 0,
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = count(*),
           DEAL_MONY= IsNull(Sum(ACQ_PRC),0),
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
           PRE_DPRC = Isnull(Sum(PRE_DPRC_SUM),0) +
                      Isnull(Sum(Case Substring(@IFIS_MONTH,5,2)
                                         When '01' Then 0
                                         When '02' Then DPRC01
                                         When '03' Then DPRC01+DPRC02
                                         When '04' Then DPRC01+DPRC02+DPRC03
    When '05' Then DPRC01+DPRC02+DPRC03+DPRC04
                                         When '06' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05
                                         When '07' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06
                      When '08' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07
                                         When '09' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08
                                         When '10' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09
                                         When '11' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09+DPRC10
                                         When '12' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09+DPRC10+DPRC11 Else 0 End),0),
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
    Group by ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    Insert Into #Imsi
    Select ACCT_CD  = ACCT_CD,
           PRE_CNT  = 0,
           PRE_MONY = 0,
           ACQ_CNT  = 0,
           ACQ_MONY = 0,
           DEAL_CNT = count(*),
           DEAL_MONY= IsNull(Sum(ACQ_PRC),0),
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = Isnull(Sum(Case Substring(@IFIS_MONTH,5,2)
                            When '01' Then DPRC01
                                       When '02' Then DPRC02
                                       When '03' Then DPRC03
                                       When '04' Then DPRC04
                 When '05' Then DPRC05
                                       When '06' Then DPRC06
                                       When '07' Then DPRC07
                                       When '08' Then DPRC08
      When '09' Then DPRC09
                                       When '10' Then DPRC10
                                       When '11' Then DPRC11
                                       When '12' Then DPRC12 Else 0 End),0),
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
           ACQ_CNT= 0,
           ACQ_MONY = 0,
           DEAL_CNT = 0,
           DEAL_MONY= 0,
           MONY     = 0,
           PRE_DPRC = 0,
           M_DPRC   = 0,
           RED_DPRC = IsNull(Sum(PRE_DPRC_SUM),0) +
                      IsNull(Sum(Case Substring(Convert(VarChar(10),DateAdd(MM,-1,@IFIS_MONTH),112),5,2)
                                      When '01' Then DPRC01
                                      When '02' Then DPRC01+DPRC02
                                      When '03' Then DPRC01+DPRC02+DPRC03
                                      When '04' Then DPRC01+DPRC02+DPRC03+DPRC04
                                      When '05' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05
                                      When '06' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06
                                      When '07' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07
                                      When '08' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08
      When '09' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09
                                      When '10' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09+DPRC10
                                      When '11'Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09+DPRC10+DPRC11
                                      When '12' Then DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+DPRC08+DPRC09+DPRC10+DPRC11+DPRC12 Else 0 End),0),
           DPRC= 0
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
           ACQ_CNT  = Sum(ACQ_CNT),
           ACQ_MONY = Sum(ACQ_MONY),
           DEAL_CNT = Sum(DEAL_CNT),
           DEAL_MONY= Sum(DEAL_MONY),
           MONY     = IsNull(Sum(PRE_MONY + ACQ_MONY - DEAL_MONY),0),
           PRE_DPRC = Sum(PRE_DPRC),
           M_DPRC   = Sum(M_DPRC),
           RED_DPRC = Sum(RED_DPRC),
           DPRC     = IsNull(Sum(PRE_DPRC + M_DPRC - RED_DPRC),0),
           CAREMAINDER = IsNull(Sum(PRE_MONY + ACQ_MONY - DEAL_MONY) - Sum(PRE_DPRC + M_DPRC - RED_DPRC),0)
    From #Imsi
    Where ACCT_CD not in ('13311', '1352', '2312', '2210', '2313')
    Group BY ACCT_CD
    ORDER BY ACCT_CD
    --------------------------------------------------------------------------------------------------------------------------
    Drop Table #Imsi
    --------------------------------------------------------------------------------------------------------------------------
End

