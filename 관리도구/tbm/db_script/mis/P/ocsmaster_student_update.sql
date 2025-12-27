/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : ocsmaster_student_update                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Mar 13 2006  9:33AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : ocsmaster_student_update                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'ocsmaster_student_update')
begin
    DROP procedure ocsmaster_student_update
end
go
-----------------------------------------------------------------------------------------------
CREATE PROCEDURE ocsmaster_student_update
                             @iuserid             VarChar(06)                  /* 사용자번호        */
                    --@OutMsg              Varchar(300) output           /* MSG처리         */
AS
----------------------------------------------------------------------------------------------
 Declare @s_id                varchar(06),
         @a_id               varchar(01),
         @s_nm                varchar(20),
         @s_ename             varchar(20),
         @s_jobtypecd         varchar(02),
         @s_posrkcd           varchar(02),
         @s_jobcd             varchar(02),
   @s_dutycd            varchar(04),
         @s_deptcd            varchar(05),
         @s_costuntcd         varchar(05),
         @s_retdte            varchar(10),
         @s_telno             varchar(20),
         @s_email             varchar(30),

         @i_deptcd            varchar(05),
         @i_costuntcd         varchar(05),
         @i_meddept           varchar(05),
         @i_workdept          varchar(05),
         @i_nurselvl          varchar(03),
         @i_nursevarchar(06),
         @i_groupw            varchar(02),
         @i_groupb            varchar(02),
         @i_wardno            varchar(03)



Begin
    Set nocount on

  select @s_id          =      '',
         @a_id          =      '',
      @s_nm          =      '',
         @s_ename       =      '',
         @s_jobtypecd   =      '',
         @s_posrkcd     =      '',
         @s_jobcd       =      '',
         @s_dutycd      =      '',
         @s_deptcd      =      '',
   @s_costuntcd   =      '',
         @i_meddept     =      '',
         @i_workdept    =      '',
         @s_retdte      =      '',
         @s_telno       =      '',
         @s_email       =      '',
         @i_deptcd      =      '',
@i_costuntcd   =      '',
         @i_nurselvl    =      '',
         @i_nurse       =      '',
         @i_groupw      =      '',
         @i_groupb      =      '',
         @i_wardno      =      ''

    ------------------------------------------------------------------------------
    -- 해당일자 이전 일통계의 현재고량 조회
    ------------------------------------------------------------------------------
    Select  @s_id         = ID     ,
            @s_nm         = NM     ,
            @s_ename      = ENG_NM     ,
            @s_jobtypecd  = JOBTYPE_CD     ,
            @s_posrkcd    = POSRK_CD       ,
            @s_deptcd     = DEPT_CD        ,
            @s_costuntcd  = COST_UNT_CD    ,
            @i_deptcd     = B.OCS_DEPT ,
            @i_costuntcd  = C.OCS_DEPT     ,
            @s_retdte     = CONVERT(DATETIME,isnull(RTRIM(RET_DTE),'2999-12-31')),
            @s_telno      = HPHONE_NO      ,
            @s_email      = EMAIL_ADDR
     From GAINSABT A,DEPT_CONNECT B,DEPT_CONNECT C
     Where ID = @iuserid
     and  A.DEPT_CD     *= B.MIS_DEPT
     and  A.COST_UNT_CD *= C.MIS_DEPT

    If @@ERROR <> 0
    Begin
        --Print 'SELECT GAINSAMT Error 발생.'
        --select @OutMsg = '(ocsmaster_update프로시져) 인사기본자료 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End
    -------------------------------------------------------------------------------
    -- 해당개인번호의 존재여부 확인
    -------------------------------------------------------------------------------
    If exists (select 1
                 from ocs..cousermt
                where userid     = @iuserid )
    Begin
       -----------------------------------------------------------------------
     -- 자체누적수량필드 변경
       -----------------------------------------------------------------------
       Print 'Update cousermt  발생.'
       Update ocs..cousermt set
              workdept   =  '11' ,
              groupw     =  'DO' ,
              groupb     =  '08' ,
              yyyymmdd   =  @s_retdte,
              ename      =  @s_ename,
              meddept    =  '11'
        Where userid   = @iuserid
       If @@ERROR <> 0
       Begin
          --Print 'Update cousermt Error 발생.'
          --select @OutMsg = 'ocsmaster_update프로시져) Update cousermt Error 발생.'
          return @@ERROR
       End
    end
    else
    Begin
       Print 'insert cousermt  발생.'
       Insert into ocs..cousermt(
                 userid
                           ,hname
                           ,hosptype
                           ,workdept
                           ,yyyymmdd
                           ,password
                           ,groupw
                    ,groupb
                           ,meddept
                           ,ename)
                   values(  @iuserid
                           ,@s_nm
                           ,'S0'
                           ,@i_workdept
                      ,@s_retdte
                           ,@iuserid
                           ,@i_groupw
                           ,@i_groupb
                           ,@i_meddept
                           ,@s_ename)
       If @@ERROR <> 0
     Begin
         -- Print 'Insert cousermt Error 발생.'
          --select @OutMsg = 'ocsmaster_update프로시져) insert cousermt Error 발생.'
          return @@ERROR
       End
    End
    ------------------------------------------------
    ----  처방 그룹일경우 MDO 자동 INSERT
    ------------------------------------------------
    if @i_groupw = 'DO'
    begin
          If not exists (select 1
                       from ocs..coexusrt
                      where userid     = @iuserid )
          begin
               Insert into ocs..coexusrt(
                                    userid
                                   ,rtbl
                                   ,grade
                                   ,secret)
        values(  @iuserid
                                   ,'MDO'
                                   ,'01'
                                   ,'01')
               If @@ERROR <> 0
               Begin
                 -- Print 'Insert cousermt Error 발생.'
                  --select @OutMsg = 'ocsmaster_update프로시져) insert cousermt Error 발생.'
                  return @@ERROR
               End

          end

    end

End

