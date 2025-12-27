/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : ocsmaster_update                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jul 31 2006  3:14PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : ocsmaster_update                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'ocsmaster_update')
begin
    DROP procedure ocsmaster_update
end
go
CREATE PROCEDURE ocsmaster_update
                             @iuserid             VarChar(06)                  /* 사용자번호        */
                             --@OutMsg              Varchar(300) output           /* MSG처리         */
AS
----------------------------------------------------------------------------------------------
 Declare @s_id                varchar(06),
         @a_id                varchar(01),
         @s_nm                varchar(20),
         @s_ename             varchar(20),
         @s_jobtypecd         varchar(02),
         @s_posrkcd           varchar(02),
         @s_jobcd             varchar(02),
         @s_dutycd            varchar(04),
         @s_deptcd            varchar(05),
         @s_costuntcd       varchar(05),
         @s_retdte            varchar(12),
         @s_licno1            varchar(10),
         @s_licno2            varchar(10),
         @s_telno             varchar(20),
         @s_email             varchar(30),

         @i_deptcd            varchar(05),
         @i_costuntcd         varchar(05),
         @i_meddept           varchar(05),
         @i_workdept          varchar(05),
         @i_nurselvl          varchar(03),
         @i_nurse             varchar(06),
      @i_groupw            varchar(02),
         @i_groupb            varchar(02),
         @i_licencno          varchar(10),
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
         @s_licno1      =      '',
         @s_licno2      =      '',
         @s_deptcd      =      '',
         @s_costuntcd   =      '',
         @i_meddept     =      '',
         @i_workdept    =      '',
         @s_retdte      =      '',
         @s_telno      =      '',
         @s_email       =      '',
         @i_deptcd      =      '',
         @i_costuntcd   =      '',
         @i_nurselvl    =      '',
         @i_nurse       =      '',
         @i_groupw      =      '',
         @i_groupb   =      '',
         @i_licencno    =      '',
         @i_wardno      =      ''

    Select  @s_id         = ID     ,
            @s_nm         = NM     ,
            @s_ename      = ENG_NM     ,
            @s_jobtypecd  = JOBTYPE_CD     ,
         @s_posrkcd    = POSRK_CD       ,
            @s_jobcd      = JOB_CD         ,
            @s_dutycd     = DUTY_CD1       ,
            @s_deptcd     = DEPT_CD        ,
            @s_licno1     = LICNO          ,
            @s_licno2     =REGIT_NO       ,
            @s_costuntcd  = COST_UNT_CD    ,
            @i_deptcd     = B.OCS_DEPT     ,
            @i_costuntcd  = C.OCS_DEPT     ,
            @s_retdte     = isnull(RTRIM(RET_DTE),'2999-12-31'),
            @s_telno      = HPHONE_NO      ,
            @s_email      = EMAIL_ADDR
     From GAINSAMT A,DEPT_CONNECT B,DEPT_CONNECT C
     Where ID = @iuserid
     and  A.DEPT_CD     *= B.MIS_DEPT
     and  A.COST_UNT_CD *= C.MIS_DEPT

    If @@ERROR <> 0
    Begin
        ----Print 'SELECT GAINSAMT Error 발생.'
        --select @OutMsg = '(ocsmaster_update프로시져) 인사기본자료 조회 오류  발생.[' ||convert(varchar, @@ERROR)||']'
        return @@ERROR
    End

    -------------------------------------------------------------------------------
    -- 직종코드에 의해 진료과,병동,작업그룹,간호부서 세팅..
    -------------------------------------------------------------------------------
    set @a_id = substring(@s_id,1,1)
    if (@a_id = 'P') or (@a_id = 'R') or (@a_id= 'F')
    begin
         --Print '교수직'
         set @i_groupw  = 'DO'
         -- 교수
         if (@s_jobtypecd = '20') or (@s_jobtypecd = '21')
            set  @i_groupb  = '01'
         -- 외래고수
         if (@s_jobtypecd = '22')
      set  @i_groupb  = '02'
         -- 임상교수
         if (@s_jobtypecd = '23')
            set  @i_groupb  = '02'
         -- 전임의
         if (@s_jobtypecd = '93') or (@s_jobtypecd = '97')
            set  @i_groupb  = '03'

         -- 전임강사
         if (@s_posrkcd = '16')
           set  @i_groupb  = '04'

         set @i_meddept     =   @i_deptcd        --진료과
         set @i_workdept    =   @i_costuntcd     --배치장소

         -- 전공의
         if (@s_jobtypecd = '16')
         begin
           --인턴
           if (@s_posrkcd = '25')
             set  @i_groupb  = '06'
           -- 레지던트
           if (@s_posrkcd = '21') or (@s_posrkcd = '22') or (@s_posrkcd = '23') or (@s_posrkcd = '24')
              set @i_groupb  = '05'
            set @i_meddept     =   @i_costuntcd     --진료과
            set @i_workdept    =   @i_costuntcd     --배치장소
         end
         --Print '1.  %1!,- %2!, - %3!,- %4!,- %5! ',@s_jobtypecd,@s_jobcd,@i_meddept,@i_workdept,@i_wardno
         --Print '2.  %1!,- %2! ',@i_groupw,@i_groupb
    end
    else
    begin
        -------------------------------------------------------------------------
        ---- 기타 일반직 사원에 대한 자료 세팅
        -------------------------------------------------------------------------
        --- 보건직에 보건 직무를 가진 사람은 처방그룹으로 한다.
        if (@s_jobtypecd = '34') and (@s_jobcd = '17')
        begin
             --Print '보건직  발생.'
             set @i_groupw = 'DO'
             set @i_groupb = '09'
             set @i_meddept  =  @i_deptcd        --진료과
             set @i_workdept =  @i_costuntcd     --배치장소
         --Print '1.  %1!,- %2!, - %3!,- %4!,- %5!',@s_jobtypecd,@s_jobcd,@i_meddept,@i_workdept,@i_wardno
        end
        else if (@s_jobtypecd = '32') and (@s_jobcd = '16')
        begin
              -- 직종이 간호, 직무가 간호...
             set @i_groupw = 'NU'                 -- 작업등급
             if  @s_dutycd <> ''
          set @i_groupb = '01'                 -- 분과그룹
             else
                set @i_groupb = '02'                 -- 분과그룹
             set @i_nurselvl = 'RN'               -- 간호등급
             set @i_nurse    = @i_costuntcd   -- 간호부서
             set @i_wardno   = @i_costuntcd       -- 병동
             set @i_meddept  =  ''        --진료과
             set @i_workdept =  @i_costuntcd     --배치장소
             --Print '2.  %1!,- %2!, - %3!,- %4!,- %5!',@s_jobtypecd,@s_jobcd,@i_meddept,@i_workdept,@i_wardno
        end
        else if (@s_jobtypecd = '34')
        begin
             set @i_meddept  =  @i_deptcd        --진료과
             set @i_workdept =  @i_costuntcd     --배치장소
        end
        else
        begin
               set @i_groupw = 'NU'
               --Print '3.  %1!,- %2!, - %3!,- %4!,- %5!',@s_jobtypecd,@s_jobcd,@i_meddept,@i_workdept,@i_wardno
        end
        ---작업그룹세팅
        --Print '%1!, --- %2!',@s_costuntcd,@s_deptcd
        if @s_costuntcd = '21CA'   -- 중앙공급실
        begin
          set @i_groupw = 'CS'
        end
        else if @s_costuntcd = '21AA'   -- 중앙기공
        begin
          set @i_groupw = 'CT'
        end
        else if @s_costuntcd = '22CB'   -- 의료정보팀
        begin
          set @i_groupw = 'K1'
        end
        else if @s_costuntcd = '14AA'   -- 약국
        begin
          set @i_groupw = 'PF'
        end
        else if @s_costuntcd = '13AA'   -- 방사선
    begin
          set @i_groupw = 'PR'
        end
        else if @s_costuntcd = '22BB'   -- 원무과
        begin
          set @i_groupw = 'WO'
        end
        set @i_workdept =  @i_costuntcd     --배치장소
    end
    if (@s_jobtypecd ='16')
       set @i_licencno = @s_licno2
    else if (@s_jobtypecd = '93') or (@s_jobtypecd = '97')
       set @i_licencno = @s_licno1
    -------------------------------------------------------------------------------
    -- 해당개인번호의 존재여부확인
    -------------------------------------------------------------------------------
    If exists (select 1
                 from ocs..cousermt
                where userid     = @iuserid )
    Begin
       -----------------------------------------------------------------------
       -- 자체누적수량필드 변경
       -----------------------------------------------------------------------
       --Print '1110---- Update cousermt  발생.'
--       ocsmaster_update 'D3206'
       Update ocs..cousermt
          Set nurselvl   =  @i_nurselvl ,
              workdept   =  @i_workdept ,
              wardno     =  @i_wardno   ,
              nurse      =  @i_nurse    ,
              yyyymmdd   =  CONVERT(DATETIME,@s_retdte)   ,
groupw     =  @i_groupw   ,
              licencno   =  @i_licencno ,
              groupb     =  @i_groupb   ,
              meddept    =  @i_meddept
        Where userid   = @iuserid

       If @@ERROR <> 0
       Begin
           --select * from ocs..cousermt
           --where userid = 'D3206'
          ----Print 'Update cousermt Error 발생.'
          --select @OutMsg = 'ocsmaster_update프로시져) Update cousermt Error 발생.'
          return @@ERROR
       End
    end
    else
    Begin
       --Print 'insert cousermt  발생.'
       Insert into ocs..cousermt(
                            userid
                           ,hname
                           ,hosptype
                           ,nurselvl
                           ,nurse
                           ,workdept
                           ,yyyymmdd
                           ,password
                           ,groupw
                           ,groupb
                           ,meddept
  ,licencno
                           ,ename)
                   values(  @iuserid
                           ,@s_nm
                           ,'S0'
                           ,@i_nurselvl
                           ,@i_nurse
       ,@i_workdept
                           ,CONVERT(DATETIME,@s_retdte)
                           ,@iuserid
                           ,@i_groupw
                           ,@i_groupb
                           ,@i_meddept
      ,@i_licencno
                           ,@s_ename)
       If @@ERROR <> 0
       Begin
          --Print 'Insert cousermt Error 발생.'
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
                  --Print 'Insert coexusrt Error 발생.'
                  --select @OutMsg = 'ocsmaster_update프로시져) insert cousermt Error 발생.'
                  return @@ERROR
               End
          end
    end
End


