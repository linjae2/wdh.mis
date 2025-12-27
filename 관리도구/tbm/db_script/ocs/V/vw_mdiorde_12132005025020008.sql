/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_mdiorde_12132005025020008                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Jan 13 2006 10:06AM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_mdiorde_12132005025020008                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_mdiorde_12132005025020008')
begin
    DROP procedure vw_mdiorde_12132005025020008
end
gocreate VIEW vw_mdiorde_12132005025020008 (gubun,patno,admdate,orddate,ordseqno,sugacode,sugagrp,ordtype,qty,count1,dosday,exrtbuf,pattype,pattypnm,medtype,rcptype,caltype,jinstat,instat,meddept,wardno,roomno,chadrpt,rtndate,rtnid,rtnqry,ordsite,admission,
subtype,teedno,teedno2,nightype,workdate,userid,incomdr,teeuplt,teeuprt,teedwlt,teedwrt,teeupltb,teeuprtb,teedwltb,teedwrtb,remarkyn,preactyn,sutak,methodcd,mixstat,mainflag,acptdate,execdate,rsltdate,accuyn,checkyn,checkdate,checkuserid,dcgb,dcdate) ASSELECT 'DG' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp,     ordtype,     qty,          count1,    dosday, '' exrtbuf,   pattype,   pattypnm,     medtype,   rcptype,   caltype,   drugstat jinstat,   instat,   meddept, wardno,
roomno,   chadrpt,    rtndate,    rtnid,   rtnqry, ordsite, admission,                                     subtype, '' teedno, '' teedno2, '1' nightype, workdate,  userid,   incomdr, '' teeuplt, '' teeuprt, '' teedwlt, '' teedwrt, '' teeupltb, '' teeuprtb
, '' teedwltb, '' teedwrtb, remarkyn, othermix preactyn,    'N' sutak,    methodcd,    mixstat, '' mainflag,  null acptdate,      null execdate,    null rsltdate,                                        'N' accuyn,      checkyn,      checkdate,      checku
serid, dcgb, dcdate FROM mdidgijt
union
SELECT 'EX' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp,     ordtype,     qty,        1 count1,  1 dosday,    exrtbuf,   pattype,   pattypnm,     medtype,   rcptype,   caltype, jinstat,   instat,   meddept, wardno,   roomno,   chadrpt, '' rtndate, '' rtnid, 0 rtnqry, ordsite, admission,                                     subtype, '' teedno, '' teedno2, '1' nightype, workdate,  userid,   incomdr,    teeuplt,    teeuprt,    teed
wlt,    teedwrt, '' teeupltb, '' teeuprtb, '' teedwltb, '' teedwrtb, remarkyn,          preactyn, portyn sutak, '' methodcd, '' mixstat, '' mainflag,       acptdate,           execdate,         rsltdate,                                           accuyn,     checkyn,      checkdate,      checkuserid, dcgb, dcdate FROM mdiexamt
union
SELECT 'TR' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp,     ordtype,     qty, execount count1,  1 dosday, '' exrtbuf,   pattype,   pattypnm,medtype,   rcptype,   caltype,            jinstat,   instat,   meddept, wardno,   roomno,   chadrpt,    rtndate,    rtnid,   rtnqry, ordsite, admission,                                     subtype,    teedno,    teedno2,     nightype, workdate,  userid,
 incomdr,    teeuplt,    teeuprt,    teedwlt,    teedwrt,    teeupltb,    teeuprtb,    teedwltb,    teedwrtb, remarkyn,      'N' preactyn,    'N' sutak, '' methodcd, '' mixstat, '' mainflag,  null acptdate,      null execdate,    null rsltdate,                             'N' accuyn,      checkyn,      checkdate,      checkuserid, dcgb, dcdate FROM mditrett
union
SELECT 'AN' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp, 'N' ordtype,   1 qty,        1 count1,  1 dosday, '' exrtbuf,   pattype,   pattypnm, 'N' medtype,   rcptype,   caltype,         '' jinstat,   instat,   meddept, wardno,   roomno,   chadrpt, '' rtndate, '' rtnid, 0 rtnqry, ordsite, case ordsite when '70W' then '' else 'Y' end , subtype,    teedno,    te
edno2,     nightype, workdate,  userid,   incomdr,    teeuplt,    teeuprt,    teedwlt,    teedwrt,    teeupltb,    teeuprtb,    teedwltb,    teedwrtb, remarkyn,      'N' preactyn,    'N' sutak, '' methodcd, '' mixstat,    mainflag, opdate acptdate, anethf
rm execdate, anethto rsltdate, case opaddrat when 0 then 'N' else 'Y' end accuyn,      checkyn,      checkdate,      checkuserid, dcgb, dcdate FROM mdiopant
