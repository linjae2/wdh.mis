/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : MIS_VENDOR_MASTER_GET                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Sep  8 2005  8:48PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : MIS_VENDOR_MASTER_GET                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'P'
               and name = 'MIS_VENDOR_MASTER_GET')
begin
    DROP procedure MIS_VENDOR_MASTER_GET
end
go

Create procedure MIS_VENDOR_MASTER_GET
           @TR_NO         varchar (20 )
         , @TR_KIND       varchar (1  )
         , @TR_CLASS      varchar (1  )
         , @VENDOR_CD     varchar (5  )
         , @VENDOR_NM     varchar (60 )
         , @NAT_YN        varchar (1  )
         , @REG_DEPT_CD   varchar (5  )
         , @VALID         varchar (1  )
         , @BIZSNO        varchar (13 )
         , @PRESI         varchar (20 )
         , @ADDR          varchar (100)
         , @ZIPCODE       varchar (10 )
         , @PHONE1        varchar (20 )
         , @PHONE2        varchar (20 )
         , @FAX1          varchar (20 )
         , @FAX2          varchar (20 )
         , @BIZ_CLS       varchar (40 )
         , @BIZ_TYPE      varchar (40 )
     , @EMAIL         varchar (50 )
         , @ID            varchar (5  )
         , @USER_DATE     varchar (10 )
As

   declare @EXISTS_CNT        int
         , @iERROR            int
         , @RETURN_CODE       numeric(6)
         , @RETURN_MSG    varchar(100)

   /*EZ전송 TEMP테이블에 기록-최초에는 return_code를 음수로 설정*/
   insert into MIS_VENDOR_MASTER
              ( TR_NO
              , TR_KIND
              , TR_CLASS
              , VENDOR_CD
              , VENDOR_NM
, NAT_YN
              , REG_DEPT_CD
              , VALID
              , BIZSNO
              , PRESI
              , ADDR
              , ZIPCODE
              , PHONE1
              , PHONE2
              , FAX1
              , FAX2
              , BIZ_CLS
              , BIZ_TYPE
              , EMAIL
              , ID
              , USER_DATE
              , RETURN_CODE
              , RETURN_DATE )
       values (  @TR_NO
               , @TR_KIND
               , @TR_CLASS
               , @VENDOR_CD
               , @VENDOR_NM
               , @NAT_YN
               , @REG_DEPT_CD
               , @VALID
               , @BIZSNO
               , @PRESI
               , @ADDR
               , @ZIPCODE
               , @PHONE1
               , @PHONE2
               , @FAX1
               , @FAX2
               , @BIZ_CLS
               , @BIZ_TYPE
               , @EMAIL
               , @ID
               , convert(datetime,@USER_DATE)
               , -999
               , getDate()  )
   if @@ERROR <> 0
   begin
      print 'eeee'
   end

   /*모두 처리완료되었을 경우 return_code를 1로 변경시켜준다.*/
   update MIS_VENDOR_MASTER
      set RETURN_CODE = 1
         ,RETURN_DATE = getDate()
    where TR_NO = @TR_NO


   select GEVNDIFT.VENDOR_CD, GEVNDIFT.VENDOR_NM, GEVNDIFT.REG_DEPT_CD, GEVNDIFT.REG_USR, GEVNDIFT.REGDTE, GEVNDIFT.VALID, GEVNDIFT.BIZSNO, GEVNDIFT.PRESI, GEVNDIFT.ADDR, GEVNDIFT.ZIPCODE, GEVNDIFT.PHONE1, GEVNDIFT.PHONE2, GEVNDIFT.FAX1, GEVNDIFT.FAX2, GEVNDIFT.BIZ_CLS, GEVNDIFT.BIZ
_TYPE, GEVNDIFT.EMAIL, GEVNDIFT.VENDOR_CLS_CD, GEVNDIFT.CHK1_YN, GEVNDIFT.CHK2_YN, GEVNDIFT.ACCNO, GEVNDIFT.BNK_CD, GEVNDIFT.SVG_OWNR, GEVNDIFT.OLD_VENDOR_CD, GEVNDIFT.BIZ_ID_NO from GEVNDIFT
   where VENDOR_CD = @VENDOR_CD
   return 0

