/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_mdiorder                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : Apr  4 2006  3:17PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_mdiorder                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_mdiorder')
begin
    DROP procedure vw_mdiorder
end
gocreate VIEW vw_mdiorder(gubun,patno,admdate,orddate,ordseqno,sugacode,sugagrp,ordtype,qty,count1,dosday,exrtbuf,pattype,pattypnm,medtype,rcptype,caltype,jinstat,instat,meddept,wardno,roomno,chadrpt,rtndate,rtnid,rtnqry,ordsite,admission,subtype,teedno,teedno2,nightype,workdate,userid,incomdr,teeuplt,teeuprt,teedwlt,teedwrt,teeupltb,teeuprtb,teedwltb,teedwrtb,remarkyn,preactyn,sutak,methodcd,mixstat,mainflag,acptdate,execdate,rsltdate,accuyn,checkyn,checkdate,checkuserid,dcgb,dcdate) ASSELECT 'DG' gu
bun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp,     ordtype,     qty,          count1,    dosday, '' exrtbuf,   pattype,   pattypnm,     medtype,   rcptype,   caltype,   drugstat jinstat,   instat,   meddept, wardno,   roomno,   chadr
pt,    rtndate,    rtnid,   rtnqry, ordsite, admission,                                     subtype, '' teedno, '' teedno2, '1' nightype, workdate,  userid,   incomdr, '' teeuplt, '' teeuprt, '' teedwlt, '' teedwrt, '' teeupltb, '' teeuprtb, '' teedwltb,'' teedwrtb, remarkyn, othermix preactyn,    'N' sutak,    methodcd,    mixstat, '' mainflag,  '' acptdate,      '' execdate,    '' rsltdate,                                        'N' accuyn, isnull(rtrim(checkyn), 'N'),      checkdate,      checkuserid,
 isnull(rtrim(dcgb), 'N'), dcdate FROM mdidgijt
union
SELECT 'EX' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp,     ordtype,     qty,        1 count1,  1 dosday,    exrtbuf,   pattype,   pattypnm,     medtype,   rcptype,   caltype,            jinstat,   instat,   meddept, wardno,   roomno,   chadrpt, '' rtndate, '' rtnid, 0 rtnqry, ordsite, admission,                                     subtype, '' teedno, '' teedno2, '1' nightype, workdate,  userid,   incomdr,    teeuplt,
teeuprt,    teedwlt,    teedwrt, '' teeupltb, '' teeuprtb, '' teedwltb, '' teedwrtb, remarkyn,          preactyn, portyn sutak, '' methodcd, '' mixstat, '' mainflag,       acptdate,           execdate,         rsltdate,       accuyn,  isnull(rtrim(checkyn), 'N'),      checkdate,      checkuserid, isnull(rtrim(dcgb), 'N'), dcdate FROM mdiexamt
union
SELECT 'TR' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp,     ordtype,     qty, execount count1,  1 dosday, '' exrtbuf,   pattype,   pattypnm,     medtype,   rcptype,   caltype,            jinstat,   instat,   meddept, wardno,   roomno,   chadrpt,    rtndate,    rtnid,   rtnqry, ordsite, admission,                                     subtype,    t
eedno,    teedno2,     nightype, workdate,  userid,   incomdr,    teeuplt,    teeuprt,    teedwlt,    teedwrt,    teeupltb,    teeuprtb,    teedwltb,    teedwrtb, remarkyn,      'N' preactyn,    'N' sutak, '' methodcd, '' mixstat, '' mainflag,  '' acptdat
e,      '' execdate,    '' rsltdate,                                        'N' accuyn, isnull(rtrim(checkyn), 'N'),      checkdate,      checkuserid, isnull(rtrim(dcgb), 'N'), dcdate FROM mditrett
union
SELECT 'AN' gubun, patno,   admdate,   orddate,   ordseqno,   sugacode,   sugagrp, 'N' ordtype,   1 qty,        1 count1,  1 dosday, '' exrtbuf,   pattype,   pattypnm, 'N' medtype,   rcptype,   caltype,         '' jinstat,   instat,   meddept, wardno,   roomno,   chadrpt, '' rtndate, '' rtnid, 0 rtnqr
y, ordsite, case ordsite when '70W' then '' else 'Y' end , subtype,    teedno,    teedno2,     nightype, workdate,  userid,   incomdr,    teeuplt,    teeuprt,    teedwlt,    teedwrt,    teeupltb,    teeuprtb,    teedwltb,    teedwrtb, remarkyn,      'N' p
reactyn,    'N' sutak, '' methodcd, '' mixstat,    mainflag, opdate acptdate, anethfrm execdate, anethto rsltdate, case opaddrat when 0 then 'N' else 'Y' end accuyn,  isnull(rtrim(checkyn), 'N'),      checkdate,      checkuserid, isnull(rtrim(dcgb), 'N'),
 dcdate FROM mdiopant


