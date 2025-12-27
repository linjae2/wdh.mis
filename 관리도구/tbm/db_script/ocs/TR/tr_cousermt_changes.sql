/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : tr_cousermt_changes                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May 23 2006  7:29PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : tr_cousermt_changes                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'TR'
               and name = 'tr_cousermt_changes')
begin
    DROP procedure tr_cousermt_changes
end
go
create trigger tr_cousermt_changes on cousermt for insert, update, delete
as
begin

        declare @g_new_cnt int,
                @g_old_cnt int,
                @g_userid  varchar(8),
                @g_state varchar(10)


        /* 입력,수정,삭제여부를 판단하기 위함... */

     select @g_new_cnt=count(*)
          from inserted
         where groupw = 'DO'

        select @g_old_cnt=count(*)
          from deleted
         where groupw = 'DO'

        /* 입력,수정,삭제 상태값 체크 */
        if (@g_old_cnt = 0) and(@g_new_cnt > 0)
            select @g_state = 'insert'
        else if (@g_old_cnt > 0) and (@g_new_cnt > 0)
            select @g_state = 'update'
        else if (@g_old_cnt > 0) and (@g_new_cnt = 0)
   select @g_state = 'delete'
        else
            return


        if @g_state = 'insert'
        begin
            -- 새로 입력된 자료를 등록한다.
            insert into couserht (userid,hname,grade,workdept,fromdate,yyyymmdd,groupw,groupb,licencno,meddept,ename)
            select userid,hname,grade,workdept,getdate(), yyyymmdd,groupw,groupb,licencno,meddept,ename
              from inserted
             where groupw = 'DO'

            select @g_userid = userid
              from inserted
             where groupw = 'DO'

             exec sp_Fox_UserMaster_Update @g_userid

        end else
        if @g_state = 'update'
        begin

            if update(userid) or
               update(grade) or
               update(workdept) or
               update(yyyymmdd) or
               update(groupw) or
               update(groupb) or
               update(licencno) or
               update(meddept)
            begin
                -- 새로입력되는 내용이 기존 내용과 같으면 변경사항을 반영하지 않는다.
                if not exists (select 1
                                 from couserht h, inserted ins
                                where        h.userid       =        ins.userid
   and isnull(h.hname    ,'*') = isnull(ins.hname    ,'*')
                                  and isnull(h.grade    ,'*') = isnull(ins.grade    ,'*')
                                  and isnull(h.workdept ,'*') = isnull(ins.workdept ,'*')
                     and        h.yyyymmdd       =        ins.yyyymmdd
                                  and isnull(h.groupw   ,'*') = isnull(ins.groupw   ,'*')
                                  and isnull(h.groupb   ,'*') = isnull(ins.groupb   ,'*')
                                 and isnull(h.licencno ,'*') = isnull(ins.licencno ,'*')
                                  and isnull(h.meddept  ,'*') = isnull(ins.meddept  ,'*')
                   and isnull(h.ename    ,'*') = isnull(ins.ename    ,'*'))
                begin
                    -- 기존 데이터의 사용 종료일을 현재 시간으로 설정한다.
                    update couserht
                       set couserht.yyyymmdd = getdate()
                      from deleted del
   where couserht.userid = del.userid
                       and isnull(couserht.hname    ,'*') = isnull(del.hname    ,'*')
                       and isnull(couserht.grade    ,'*') = isnull(del.grade    ,'*')
                       and isnull(couserht.workdept ,'*') = isnull(del.workdept ,'*')
                       and couserht.yyyymmdd              = del.yyyymmdd
                       and isnull(couserht.groupw   ,'*') = isnull(del.groupw   ,'*')
                       and isnull(couserht.groupb   ,'*') = isnull(del.groupb   ,'*')
                       and isnull(couserht.licencno ,'*') = isnull(del.licencno ,'*')
                       and isnull(couserht.meddept  ,'*') = isnull(del.meddept  ,'*')
                       and isnull(couserht.ename    ,'*') = isnull(del.ename    ,'*')

                    -- 새로 입력된 자료를 등록해 준다.
                    insert into couserht (userid,hname,grade,workdept,fromdate,yyyymmdd,groupw,groupb,licencno,meddept,ename)
                    select userid,hname,grade,workdept,getdate(), yyyymmdd,groupw,groupb,licencno,meddept,ename
                      from inserted
                     where groupw = 'DO'

                    select @g_userid = userid
                      from inserted
                  where groupw = 'DO'

                     exec sp_Fox_UserMaster_Update @g_userid

              end -- if not exists

            end

        end else
        if @g_state = 'delete'
        begin
            -- 삭제된 자료의 종료일을 설정한다.
            update couserht
               set couserht.yyyymmdd = getdate()
              from deleted del
             where couserht.userid = del.userid
               and isnull(couserht.hname    ,'*') = isnull(del.hname    ,'*')
               and isnull(couserht.grade    ,'*') = isnull(del.grade    ,'*')
               and isnull(couserht.workdept ,'*') = isnull(del.workdept ,'*')
               and couserht.yyyymmdd              = del.yyyymmdd
               and isnull(couserht.groupw   ,'*') = isnull(del.groupw   ,'*')
               and isnull(couserht.groupb   ,'*') = isnull(del.groupb   ,'*')
               and isnull(couserht.licencno ,'*') = isnull(del.licencno ,'*')
               and isnull(couserht.meddept,'*') = isnull(del.meddept  ,'*')
               and isnull(couserht.ename    ,'*') = isnull(del.ename    ,'*')

      end

    return

end

