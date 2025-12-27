/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : PRC_GAAPOINT                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Aug 18 2006 10:35AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : PRC_GAAPOINT                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'PRC_GAAPOINT')
begin
    DROP procedure PRC_GAAPOINT
end
go
CREATE PROCEDURE PRC_GAAPOINT @IN_ID VARCHAR(5)
AS
  Declare
   @iIN_DTE     VARCHAR(8),
   @iDTE        VARCHAR(8),
   @iCLS_CD     VARCHAR(4),
   @iJOBTYPE_CD VARCHAR(4),
   @iPOSRK_CD   VARCHAR(4),
   @iDUTY_CD    VARCHAR(4),
   @iPYSTEP VARCHAR(2),
   @iBLN_CD     VARCHAR(5),
   @iWKAT_CD    VARCHAR(5),
   @iEDTE       VARCHAR(8),
   @iJOB_CD     VARCHAR(4),
   @imaxDTE     VARCHAR(8),
   @iPOSRK_DTE  VARCHAR(8),
   @iBLN_DTE    VARCHAR(8),
   @iSEQ        INT,

   @ichk_first  VARCHAR(3),

   @cur_DTE         VARCHAR(8),
   @cur_CLS_CD      VARCHAR(4),
   @cur_JOBTYPE_CD  VARCHAR(4),
   @cur_POSRK_CD    VARCHAR(4),
   @cur_DUTY_CD     VARCHAR(4),
   @cur_PYSTEP      VARCHAR(2),
   @cur_BLN_CD      VARCHAR(5),
   @cur_WKAT_CD     VARCHAR(5),
   @cur_EDTE        VARCHAR(8),
   @cur_JOB_CD      VARCHAR(4),
   @cur_EDIT_ID     VARCHAR(5),

   @cur_DTE1        VARCHAR(8),
   @cur_BLN_CD1     VARCHAR(5),
   @cur_SEQ         INT
BEGIN
   Set nocount on

   --가장최근 발령일 조회*/
   SELECT @imaxDTE = MAX(DTE) FROM GAAPOINT
   WHERE 1 = 1 /* CLS_CD <>'51'  /* '51' 근무지이동 */
   AND ID = @IN_ID

   --발령사항이 없을경우 */
   if ( @imaxDTE IS NULL )
      return

/*   --직원 마스터를 초기화한다
   UPDATE GAINSAMT
   SET
      JOBTYPE_CD  = NULL,
      POSRK_CD    = NULL,
      PYSTEP      = NULL,
      JOB_CD      = NULL,
      ENTR_CLS_CD = NULL,
      DEPT_CD     = NULL,
      COST_UNT_CD = NULL,
      PA_FROM     = NULL,
      PA_TO = NULL,
      PPTIME_FROM = NULL,
      PPTIME_TO   = NULL,
      SUSPN_FROM  = NULL,
      SUSPN_TO    = NULL,
      POSRK_DTE   = NULL,
      BLN_DTE     = NULL,
      EDIT_DTE    = CONVERT(VARCHAR(8), GETDATE(), 112)
   WHERE ID = @IN_ID

--SELECT * FROM GAINSAMT

   --가장최근 발령사항 조회
   SELECT @iDTE        = A.DTE,
          @iCLS_CD     = A.CLS_CD,
          @iJOBTYPE_CD = ISNULL(RTRIM(A.JOBTYPE_CD),B.JOBTYPE_CD) ,
          @iPOSRK_CD   = ISNULL(RTRIM(A.POSRK_CD),B.POSRK_CD),
          @iDUTY_CD    = A.DUTY_CD,
          @iPYSTEP     = ISNULL(RTRIM(A.PYSTEP),B.PYSTEP) ,
          @iBLN_CD     = A.BLN_CD,
          @iWKAT_CD    = A.WKAT_CD,
          @iEDTE       = A.EDTE,
          @iJOB_CD     = A.JOB_CD,
          @iSEQ        = A.SEQ
   FROM GAAPOINT A, GAINSAMT B
   WHERE 1 = 1  --CLS_CD <>'51'
   AND A.ID = @IN_ID
   AND A.ID = B.ID
   AND A.SEQ = (SELECT MAX(SEQ) FROM GAAPOINT
                WHERE  1 = 1  --CLS_CD <>'51'
                  AND ID = @IN_ID
                  AND DTE = (SELECT MAX(DTE) FROM GAAPOINT
                              WHERE 1 = 1 -- CLS_CD <>'51'   '51' 근무지이동
                                AND ID = @IN_ID
                             )
                )

   --직원 마스터의 입사일 조회
*/
   SELECT @iIN_DTE = IN_DTE FROM GAINSAMT WHERE ID = @IN_ID

   --부서발령일 셋팅시 조건부없이 임용일경우 (일반직) 처음레코드 체크*/
   SELECT @ichk_first = 'ok'

   Declare cur_GAAPOINT cursor     -- cursor 선언
   for
 --발령사항을 조회한다. 발령일자 순으로 */
/*
      SELECT @cur_DTE        = A.DTE,
             @cur_CLS_CD     = A.CLS_CD,
             @cur_JOBTYPE_CD = ISNULL(RTRIM(A.JOBTYPE_CD),B.JOBTYPE_CD)  ,
             @cur_POSRK_CD   = ISNULL(RTRIM(A.POSRK_CD),B.POSRK_CD)  ,
             @cur_DUTY_CD    = A.DUTY_CD,
             @cur_PYSTEP     = ISNULL(RTRIM(A.PYSTEP),B.PYSTEP)  ,
             @cur_BLN_CD     = A.BLN_CD,
             @cur_WKAT_CD    = A.WKAT_CD,
             @cur_EDTE       = A.EDTE,
             @cur_JOB_CD     = A.JOB_CD,
             @cur_EDIT_ID    = A.EDIT_ID,
             @cur_SEQ        = A.SEQ
      FROM GAAPOINT A,GAINSAMT B
      WHERE 1   =   1   --CLS_CD <> '100'
      AND A.ID = @IN_ID
      AND A.ID = B.ID
  ORDER BY DTE DESC,SEQ DESC


     SELECT  A.DTE,
              A.CLS_CD,
              RTRIM(A.JOBTYPE_CD)  JOBTYPE_CD,
              RTRIM(A.POSRK_CD)  POSRK_CD,
              A.DUTY_CD,
              RTRIM(A.PYSTEP) PYSTEP,
              A.BLN_CD,
              A.WKAT_CD,
              A.EDTE,
              A.JOB_CD,
              A.EDIT_ID,
              A.SEQ
      FROM GAAPOINT A
      WHERE 1   =   1
        AND A.ID = 'D7546'
      ORDER BY DTE DESC,SEQ DESC


    PRC_GAAPOINT 'D7546'
*/

      SELECT  A.DTE,
              A.CLS_CD,
              RTRIM(A.JOBTYPE_CD)  JOBTYPE_CD,
              RTRIM(A.POSRK_CD)  POSRK_CD,
              A.DUTY_CD,
              RTRIM(A.PYSTEP) PYSTEP,
              A.BLN_CD,
     A.WKAT_CD,
              A.EDTE,
              A.JOB_CD,
              A.EDIT_ID,
              A.SEQ
      FROM GAAPOINT A
      WHERE 1   =   1   --CLS_CD <> '100'
        AND A.ID = @IN_ID
      ORDER BY DTE DESC,SEQ DESC

   Open cur_GAAPOINT

   Fetch cur_GAAPOINT INTO @cur_DTE,
                           @cur_CLS_CD,
                           @cur_JOBTYPE_CD,
                           @cur_POSRK_CD,
                           @cur_DUTY_CD,
                           @cur_PYSTEP,
                           @cur_BLN_CD,
                           @cur_WKAT_CD,
                           @cur_EDTE,
                           @cur_JOB_CD,
                           @cur_EDIT_ID,
                           @cur_SEQ
   While @@Sqlstatus != 2
   Begin
      --직원 마스터에 갱신한다 */

      UPDATE GAINSAMT
        SET
         JOBTYPE_CD  = LTRIM(RTRIM(@cur_JOBTYPE_CD)),
         POSRK_CD    = LTRIM(RTRIM(@cur_POSRK_CD)),
         PYSTEP      = LTRIM(RTRIM(@cur_PYSTEP)),
         JOB_CD      = LTRIM(RTRIM(@cur_JOB_CD)),
         ENTR_CLS_CD = LTRIM(RTRIM(@cur_CLS_CD)),
         DEPT_CD     = LTRIM(RTRIM(@cur_BLN_CD)),
         COST_UNT_CD = LTRIM(RTRIM(@cur_WKAT_CD)),
         RET_DTE     = NULL,
         EDIT_DTE    = CONVERT(VARCHAR(8), GETDATE(), 112),
         EDIT_ID     = LTRIM(RTRIM(@cur_EDIT_ID))
        WHERE ID = @IN_ID

      --발령일을 현직급발령일로  */
      if LTRIM(RTRIM(@cur_CLS_CD)) IN ('11','14','15','91') /* 조건부임용, 승진, 특별승진,승진전보 */
      begin
         UPDATE GAINSAMT
         SET
            POSRK_DTE = @cur_DTE
         WHERE ID = @IN_ID
      end
      /* 전직 이면서 직종이 사무직, 간호직, 약무직, 보건직, 기술직, 의료기공직, 전산직이 아닌 사람 */
      if LTRIM(RTRIM(@cur_CLS_CD)) = '20' AND LTRIM(RTRIM(@cur_JOBTYPE_CD)) NOT IN ('31','32','33','34','35','36','37')
      begin
         UPDATE GAINSAMT
         SET
            POSRK_DTE = @cur_DTE
         WHERE ID = @IN_ID
      end

      if (LTRIM(RTRIM(@cur_CLS_CD)) = '12') /* 임용 */
      begin
        if LTRIM(RTRIM(@iIN_DTE)) = ''
        begin
            if ( @iIN_DTE  >= '19791231') AND ( @iIN_DTE <= '19780716' )
            begin
               UPDATE GAINSAMT
               SET
             POSRK_DTE = @cur_DTE
               WHERE ID = @IN_ID
            end
            else
            begin
               UPDATE GAINSAMT
               SET
                  IN_DTE = @cur_DTE
               WHERE ID = @IN_ID
   end
        end

        if ( LTRIM(RTRIM(@cur_JOBTYPE_CD)) IN ('01','02','03','04','13','16','17',
                                               '20','21''22','23','61','93','96','97'))
        begin
           UPDATE GAINSAMT
           SET
              POSRK_DTE = @cur_DTE
           WHERE ID = @IN_ID
        end

        if ( LTRIM(RTRIM(@cur_POSRK_CD)) IN ('31', '32', '33') ) /* 1, 2, 3급 */
        begin
           UPDATE GAINSAMT
           SET
              POSRK_DTE = @cur_DTE
           WHERE ID = @IN_ID
        end
      end

      --현소속발령일을 세팅한다 ////////////////////////////////////////////////////////*/
      --부서발령일 셋팅시 조건부없이 임용일경우  */
      if @ichk_first = 'ok'
      begin
        if (LTRIM(RTRIM(@cur_CLS_CD)) = '12')
        begin
          UPDATE GAINSAMT
          SET
              BLN_DTE = @cur_DTE
          WHERE ID = @IN_ID
        end
        SELECT @ichk_first = 'no'
      end

      --전보, 복직, 입사, 승진발령시 */
      if LTRIM(RTRIM(@cur_CLS_CD)) IN ('11','21','91','92')
      begin
         UPDATE GAINSAMT
         SET
             BLN_DTE = @cur_DTE
         WHERE ID = @IN_ID
      end

      if (LTRIM(RTRIM(@cur_CLS_CD)) = '12')
      begin
     if ( @iIN_DTE  >= '19791231') AND ( @iIN_DTE <= '19780716' )
         begin
            UPDATE GAINSAMT
            SET
                BLN_DTE = @cur_DTE
            WHERE ID = @IN_ID
         end

         if ( LTRIM(RTRIM(@cur_JOBTYPE_CD)) IN ('01','02','03','04','13','16','17',
                                                '20','21''22','23','61','93','96','97'))
         begin
            UPDATE GAINSAMT
            SET
                BLN_DTE = @cur_DTE
            WHERE ID = @IN_ID
         end

         if ( LTRIM(RTRIM(@cur_POSRK_CD)) IN ('31','32','33') )
         begin
            UPDATE GAINSAMT
            SET
                BLN_DTE = @cur_DTE
            WHERE ID = @IN_ID
         end
      end
      Fetch cur_GAAPOINT INTO @cur_DTE,
                           @cur_CLS_CD,
                           @cur_JOBTYPE_CD,
                           @cur_POSRK_CD,
                           @cur_DUTY_CD,
                           @cur_PYSTEP,
           @cur_BLN_CD,
                           @cur_WKAT_CD,
                           @cur_EDTE,
                           @cur_JOB_CD,
                           @cur_EDIT_ID,
                           @cur_SEQ
      Break
   end  -- while end
   Close cur_GAAPOINT
   deallocate cursor cur_GAAPOINT

   --직원 마스터의 현소속발령일 조회 */
   SELECT @iBLN_DTE = BLN_DTE FROM GAINSAMT WHERE ID = @IN_ID

   --현소속발령일이 없을 경우 현소속이 바뀐 처음 일자로 세팅한다 */
   if ( @iBLN_DTE IS NULL )
   begin
     Declare cur_GAAPOINT1 cursor     -- cursor 선언
     for
          --발령사항을 조회한다. 최신발령일자 순으로 */
           SELECT @cur_DTE1    = DTE,
              @cur_BLN_CD1 = BLN_CD,
              @cur_SEQ     = SEQ
           FROM GAAPOINT
           WHERE 1 = 1  /*CLS_CD <>'51' */
       AND ID = @IN_ID
           ORDER BY DTE DESC, SEQ DESC

     Open cur_GAAPOINT1

     Fetch cur_GAAPOINT1 INTO @cur_DTE1, @cur_BLN_CD1,  @cur_SEQ

     While @@Sqlstatus != 2
     Begin
       --소속부서가 같으면 발령일자를 현소속발령일로 세팅한다 */
       if ( ltrim(rtrim(@iBLN_CD)) = ltrim(rtrim( @cur_BLN_CD1)) )
       begin
           UPDATE GAINSAMT
           SET
              BLN_DTE   = @cur_DTE1
    WHERE ID = @IN_ID
       end

       --소속부서가 바뀌면 루프에서 빠져나온다 */
       if ( ltrim(rtrim(@iBLN_CD)) <> ltrim(rtrim(@cur_BLN_CD1)) )
         break

       Fetch cur_GAAPOINT1 INTO @cur_DTE1, @cur_BLN_CD1,  @cur_SEQ
     end -- while end
     Close cur_GAAPOINT1
     deallocate cursor cur_GAAPOINT1
   end

   --직원 마스터의 현직급발령일 조회 */
   SELECT @iPOSRK_DTE = POSRK_DTE FROM GAINSAMT WHERE ID = @IN_ID

   --현소속발령일이 없을 경우 현소속이 바뀐 처음 일자로 세팅한다 */
   if ( @iPOSRK_DTE IS NULL )
   begin
     Declare cur_GAAPOINT1 cursor     -- cursor 선언
     for
          --발령사항을 조회한다. 최신발령일자 순으로 */
           SELECT @cur_DTE1    = DTE,
              @cur_POSRK_CD = POSRK_CD,
         @cur_SEQ     = SEQ
           FROM GAAPOINT
           WHERE 1 = 1  /*CLS_CD <>'51' */
       AND ID = @IN_ID
           ORDER BY DTE DESC, SEQ DESC

     Open cur_GAAPOINT1

     Fetch cur_GAAPOINT1 INTO @cur_DTE1, @cur_POSRK_CD,  @cur_SEQ

     While @@Sqlstatus != 2
     Begin
       --소속부서가 같으면 발령일자를 현소속발령일로 세팅한다 */
       if ( ltrim(rtrim(@iPOSRK_CD)) = ltrim(rtrim( @cur_POSRK_CD)) )
       begin
           UPDATE GAINSAMT
           SET
 POSRK_DTE   = @cur_DTE1
           WHERE ID = @IN_ID
       end

       --소속부서가 바뀌면 루프에서 빠져나온다 */
       if ( ltrim(rtrim(@iPOSRK_CD)) <> ltrim(rtrim(@cur_POSRK_CD)) )
         break

       Fetch cur_GAAPOINT1 INTO @cur_DTE1, @cur_POSRK_CD,  @cur_SEQ
     end -- while end
     Close cur_GAAPOINT1
     deallocate cursor cur_GAAPOINT1
   end


   --퇴직일을 세팅한다
   if ( ltrim(rtrim(@iCLS_CD)) in ('40','41','42','48','38','39','44','45') )
   begin
      UPDATE GAINSAMT
      SET
         RET_DTE = @iDTE
      WHERE ID = @IN_ID
   end

   --휴직일을(휴직시) 세팅한다
   if ( ltrim(rtrim(@iCLS_CD)) in ('28','29','30','31','32','33','61','62') )
   begin
      UPDATE GAINSAMT
      SET
          SUSPN_FROM = @iDTE,
          SUSPN_TO = @iEDTE
      WHERE ID = @IN_ID
   end

   --파견지를 세팅한다
   if ( ltrim(rtrim(@iCLS_CD)) in ('22','93') )
   begin
      UPDATE GAINSAMT
      SET
         COST_UNT_CD = @iWKAT_CD
      WHERE ID = @IN_ID
   end
end


--PRC_GAAPOINT 'D7546'
/*
SELECT * FROM GAAPOINT
WHERE ID = 'D7546'
*/

