

##########################################
###   수신자 이름으로 조회
##########################################
wms_dta_recid:

      select a.userid,
             b.deptname
      from   cousermt a , codeptmt b
      where  a.hname    = $v_hname[char] and
             b.deptcode =* a.workdept;

##########################################
###   수신자 이름으로 조회02(일부로)
##########################################
wms_dta_recid02:

      select a.hname ,
             a.userid,
             a.deptcode,
             b.deptname
      from   cousermt a , codeptmt b
      where  a.hname  like $v_hname[char] + '%' 
      and    a.hosptype = $v_hosptype[char]
      and    b.deptcode =* a.workdept
      order by a.hname;

##########################################
###   게시판입력
##########################################
wms_dta_pann:
      insert into mdxpannt(
              workdate,
              userid,
              fromdate,
              enddate,
              rsltname,
              text,
              gubun)
      values( convert(datetime, $v_workdate[char]),
              $v_userid[char], 
              convert(datetime, $v_fromdate[char]),
              convert(datetime, $v_enddate[char]),
              $v_rsltname[char], 
              $v_text[char],
              $v_gubun[char]);

##########################################
###   게시판입력-첨부파일포함
##########################################
pos_dta_posfpann_i01:
      insert into mdxpannt(
             workdate,
             userid,
             gubun,
             fromdate,
             enddate,
             rsltname,
             text,
             filename,
             extension,
             attachfile)
      values( convert(datetime, $v_workdate[char]),
              $v_userid[char],
              $v_gubun[char], 
              convert(datetime, $v_fromdate[char]),
              convert(datetime, $v_enddate[char]),
              $v_rsltname[char], 
              $v_text[char],
              $v_filename[char],
              $v_extension[char],
              $v_attachfile[binary]);

##########################################
###   게시판입력
##########################################
pos_dta_posfpann_i02:
      insert into mdxpannt(
              workdate,
              userid,
              gubun,
              fromdate,
              enddate,
              rsltname, 
              text)
      values( convert(datetime, $v_workdate[char]),
              $v_userid[char],
              $v_gubun[char], 
              convert(datetime, $v_fromdate[char]),
              convert(datetime, $v_enddate[char]),
              $v_rsltname[char], 
              $v_text[char]);
               
##########################################
###   게시판 삭제
##########################################
wms_dta_pann_del:

      delete from mdxpannt
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char];

##########################################
###   게시판 내용보기
##########################################
wms_dta_pann_text:

      select text
      from   mdxpannt
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char];

##########################################
###   게시판 조회 건수 증가
##########################################
wms_dta_pann_up:

      update mdxpannt
      set    count9 = count9 + 1
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char];
           
##########################################
###   유효기간이 지난 게시판 내용을 삭제
##########################################
pannt_delete:

    delete
    from   mdxpannt
    where enddate < getdate();

##########################################
###   게시판 초기화면
##########################################
wms_dta_pannt:

      select convert(char(10), a.workdate, 111)+' '+
             convert(char(8), a.workdate, 108) workdate,
             a.rsltname,
             b.hname,
             c.deptname,
             convert(char(10), a.enddate, 111) enddate,
             a.userid,
             a.count9,
             a.filename,
             a.extension
      from   mdxpannt a , cousermt b, codeptmt c
      where  a.gubun = $v_gubun[char]  and
             a.enddate >= dateadd(dd, -1, getdate()) and
             b.userid  = a.userid  and
             c.deptcode =* b.workdept
      order  by a.workdate desc;

##########################################
###   우편함입력
##########################################
wms_dta_mail:

      insert into mdxmailt(
              workdate,
              userid,
              recid,
              rsltname,
              text)
      values( convert(datetime, $v_workdate[char]),
              $v_userid[char],
              $v_recid[char], 
              $v_rsltname[char], 
              $v_text[char]);

##########################################
###   우편함 초기화면(미수신)
##########################################
wms_dta_mailt01:
      select convert(char(10), a.workdate, 111) + ' ' + 
             convert(char(8), a.workdate, 108) workdate,
             a.rsltname,
             b.hname,
             c.deptname,
             a.userid,
             a.filename,
             a.extension
      from   mdxmailt a , cousermt b, codeptmt c
      where  recid     = $v_recid[char] 
      and    recdate   is null       
      and    b.userid   = a.userid   
      and    c.deptcode =* b.workdept
      order  by a.workdate desc;
       
##########################################
###   우편함 초기화면(수신)
##########################################
wms_dta_mailt02:
      select convert(char(10), a.workdate, 111) + ' ' + 
             convert(char(8), a.workdate, 108) workdate,
             a.rsltname,
             b.hname,
             c.deptname,
             convert(char(10), a.recdate, 111) recdate,
             a.userid,
             a.filename,
             a.extension
      from   mdxmailt a , cousermt b, codeptmt c
      where  recid      = $v_recid[char] 
      and    recdate    is not null  
      and    a.userid   = b.userid   
      and    c.deptcode =* b.workdept
      order  by a.workdate desc;
             
##########################################
###   우편함 수신상태 바꾸기
##########################################
wms_dta_mailt03:

      update mdxmailt
      set    recdate  = convert(datetime, $v_recdate[char])
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    recid    = $v_recid[char];
             
##########################################
###   우편함 삭제
##########################################
wms_dta_mail_del:

      delete from mdxmailt
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char];
             
##########################################
###   우편함 내용보기
##########################################
wms_dta_mail_text:

      select text
      from   mdxmailt
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char];

##########################################
###   첨부 화일 보기
##########################################
wms_dta_file_s:
      select filename, 
             extension ,
             [binary] attachfile
      from   $v_table  
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char];

##########################################
###   우편함입력 - 첨부 파일 포함1 
##########################################
wms_dta_mail_i1:
      insert into mdxmailt(
              workdate,
              userid,
              recid,
              rsltname,
              text,
              filename,
              extension,
              attachfile)
      values( convert(datetime,$v_workdate[char]),
              $v_userid[char],
              $v_recid[char], 
              $v_rsltname[char], 
              $v_text[char],
              $v_filename[char],
              $v_extension[char],
              $v_attachfile[binary]);


##########################################
###   우편함입력 - 첨부 파일 포함 안함 
##########################################
wms_dta_mail_i2:
      insert into mdxmailt(
              workdate,
              userid,
              recid,
              rsltname,
              text)
      values ( convert(datetime, $v_workdate[char]),
              $v_userid[char],
              $v_recid[char], 
              $v_rsltname[char], 
              $v_text[char]);

##########################################
###   미수신(아직안읽은) 우편함 갯수
##########################################
smr_dta_mail_cnt:

      select count(*)
      from   mdxmailt
      where  recid   = $v_recid[char] 
      and    recdate is null;

##########################################
### 발신함 초기화면
##########################################
wms_dta_send:

      select convert(char(10), a.workdate, 111) + ' ' + 
             convert(char(8), a.workdate, 108) workdate,
             a.rsltname,
             a.recid,
             b.hname,
             c.deptname,
             convert(char(10), a.recdate, 111) recdate,
             a.filename,
             a.extension
      from   mdxmailt a , cousermt b, codeptmt c
      where  a.userid  = $v_userid[char] 
      and    b.userid = a.recid 
      and    c.deptcode =* b.workdept
      order  by a.workdate desc;

             
##########################################
###   발신함 삭제
##########################################
wms_dta_send_del:

      delete from mdxmailt
      where  workdate = convert(datetime, $v_workdate[char]) 
      and    userid   = $v_userid[char]
      and    recid    = $v_recid[char];

#########################################################
###   MailACCT 수정
#########################################################

wms_dta_upmailacct:
    update cousermt    
    set    mailacct = $v_mailacct[char]
    where  userid   = $v_userid[char];


##########################################
###   사용자 MAilACCT 조회
##########################################
wms_dta_selmailacct:

      select mailacct
      from   cousermt
      where  userid   = $v_userid[char];


##########################################
###   사용자ID로 이름/부서를 가져온다.
##########################################
pos_dta_hname:

      select a.hname,
             b.deptname
      from   cousermt a, codeptmt b
      where  a.userid   =  $v_userid[char] 
      and    b.deptcode =* a.workdept;

             
###########################################################
## 부서코드및 부서명                                               
###########################################################
             
cocodemt_sel:

      select   commcode,
               codename
      from     cocodemt
      where    codegubn = '901'
      order by commcode;


###########################################################
## 전화번호부                                               
###########################################################
gazipnot_sel:

   select  zipnm
   from    gazipnot
   where   zipcode = $zipcode[char];


###########################################################
## 직원정보조회
###########################################################
gamast1t_sel:

  select a.empno     empno,
         a.hname     name,
         a.telno     htel,
         a.depttelno ctel,
         a.zipno     hpost,
         a.address   hjuso,
         a.bptelno   phone,
         b.codename  hospinm,
         c.codename  job,
         d.deptname  buseo,
         a.handtelno phoneno2
 from   gamast1t a, cocodemt b, gacomcdt c, codeptmt d
 where  a.hosptype  like $hosptype[char]+'%'
        and a.hname like $hname[char]+'%'
        and b.codegubn = '901'
        and b.commcode =* a.hosptype
        and c.codegubn = '06'
        and c.commcode =* a.jobcode
        and d.deptcode =* a.deptcode 
      order by a.hname;

###########################################################
## 직원정보조회2
###########################################################
gamast1t_sel2:

  select  telno     htel,
          depttelno ctel,
          zipno     hpost,
          address   hjuso,
          bptelno   phone
 from    gamast1t
 where   empno = $empno[char];

#########################################################
###   개인신상변경
#########################################################

gamast1t_up:
    update gamast1t    
    set    depttelno = $v_depttelno[char] ,
           bptelno   = $v_bptelno[char] ,
           telno     = $v_telno[char] ,
           zipno     = $v_zipno[char] ,
           address   = $v_address[char],
           handtelno = $v_handtelno[char] 
    where  empno     = $v_empno[char];
       
##########################################
