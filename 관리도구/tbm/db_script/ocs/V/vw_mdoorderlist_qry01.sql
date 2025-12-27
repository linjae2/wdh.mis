/*****************************************************************************/
/*  PROCEDURE 명 :                                                           */
/*  DB 명        :                                                           */
/*  Procedure ID : vw_mdoorderlist_qry01                                            */
/*  내    용     :                                                           */
/*  개발일자     :                                                           */
/*  생성일자     : May  2 2006  1:50PM                                           */
/*  개 발 자     :                                                           */
/*  예    제     : vw_mdoorderlist_qry01                                            */
/*****************************************************************************/
if exists ( select 1
              from sysobjects
             where type = 'V'
               and name = 'vw_mdoorderlist_qry01')
begin
    DROP procedure vw_mdoorderlist_qry01
end
gocreate VIEW vw_mdoorderlist_qry01 (patno,meddate,ordseqno,sugacode,instat,execyn) AS
select patno, meddate, ordseqno, sugacode, instat, 'Y' execyn from mdodgijt
  union all
  select a.patno, a.meddate, a.ordseqno, a.sugacode, a.instat,
       case a.portyn when 'Y' then 'Y'
                   else
                      case a.sugagrp when 'BR1' then --진단방사선
                                       case b.recdtype
                                         when 'G' then
                 case a.jinstat when 'B' then 'Y' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                         else 'Y'
                                       end
                                     /* 2006-05-02 김은경 -검사는 채혈단계는 실시가 아니며 실시 된 오더만 실시로 본다 */
                                     when 'BL1' then --임상병리
                                       case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                when 'BL2' then --혈액
                                       case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                     when 'BN1' then --핵 체외
                          case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                     when 'BN2' then --핵 체내
                                       case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                     when 'BP1' then --구강병리(조직)
                                       case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
               when 'BP2' then --구강병리(세포)
                                       case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                     when 'BP3' then --구강병리(동결검사)
                              case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
                                     when 'BS1' then --기능검사
                                       case a.jinstat when 'B' then 'N' when'C' then 'Y' when 'E' then 'Y' else 'N' end
                                     when 'BS2' then --진료검사
                                       case a.jinstat when 'B' then 'N' when 'C' then 'Y' when 'E' then 'Y' else 'N' end
              else 'Y'
                                     end
                   end execyn
    from mdoexamt a, mdxsugat b
    where a.sugacode = b.sugacode
  union all
  select patno, meddate, ordseqno, sugacode, instat, 'Y' execyn from mdoopant
  union all
  select patno, meddate, ordseqno, sugacode, instat, 'Y' execyn from mdotrett

