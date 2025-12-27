unit uCalculateSub;

interface

uses SysUtils, Classes, DBTables, Variants, Dialogs;

function apo_dta_acoepayt_qry_K025(i_patno,
                                   i_meddate: string;
                                   var va_rcpseq: Variant): Integer;

function apo_dta_acuncamt_neg_K024(i_mgrseqno,
                                   i_newmgrseqno,
                                   i_userid: string): Integer;

function apo_dta_acuncmst_neg_K023(i_mgrseqno,
                                   i_newmgrseqno,
                                   i_userid: string): Integer;

function apo_dta_acuncmst_upd_K022(i_mgrseqno,
                                   i_userid: string): Integer;

function apo_dta_acuncmst_qry_K021(i_patno,
                                   i_meddate: string;
                                   var va_mgrseqno,
                                       va_misuamt,
                                       va_rcpamt: Variant): Integer;

function apo_dta_apoejubt_qry_K020(i_patno,
                                   i_meddate: string;
                                   var i_pattype,
                                       i_typecd,
                                       i_meddept,
                                       i_meddr: Variant): Integer;

function apo_dta_cadispct_qry_K019(i_dccode,
                                   i_meddate: string;
                                   var va_InsDcRate,
                                       va_UniDcRate: Variant): Integer;

function apo_dta_acungmst_ins_K018(i_patno,
                                   i_meddate,
                                   i_mgrseqno,
                                   i_hosptype,
                                   i_misuamt,
                                   i_owflag,
                                   i_typecd,
                                   i_uncdate,
                                   i_misucd,
                                   i_workid,
                                   i_pattype,
                                   i_custcd,
                                   i_rcpseq,
                                   i_meddept: string): Integer;

function apo_dta_mdorejtt_upd_K017(i_patno,
                                   i_procdate,
                                   i_srno2,
                                   i_sugacode,
                                   i_tablename: string): Integer;

function apo_dta_acoecalt_qry_K016(i_patno,
                                   i_meddate,
                                   i_rcpseq: string;
                                   var va_ordtable,
                                       va_seqno,
                                       va_sugacode: Variant): Integer;

function apo_dta_ordertbl_upd_K015(i_patno,
                                   i_meddate,
                                   i_rcpseq: string): Integer;

function apo_dta_acoepayt_upd_K014(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_rcpid,
                                   i_retcode: string): Integer;

function apo_dta_acoecalt_upd_K012(i_patno,
                                   i_meddate,
                                   i_rcpseq: string): Integer;

function apo_dta_acoepayt_neg_K011(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_newrcpseq,
                                   i_userid,
                                   i_retcode: string): Integer;

function apo_dta_acoeitmt_neg_K010(i_patno,
                                   i_meddate,
                                   i_meddept,
                                   i_rcpseq,
                                   i_newrcpseq: string): Integer;

function apo_dta_acoecalt_neg_K009(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_newrcpseq,
                                   i_userid: string): Integer;

function apo_dta_acuncmst_ins_K008(i_patno,
                                   i_meddate,
                                   i_mgrseqno,
                                   i_hosptype,
                                   i_misuamt,
                                   i_owflag,
                                   i_typecd,
                                   i_uncdate,
                                   i_misucd,
                                   i_workid,
                                   i_pattype,
                                   i_rcpseq,
                                   i_meddept: string): Integer;

function apo_dta_mdodgijt_qry_K007(i_patno,
                                   i_meddate: string;
                                   var va_incnt,
                                       va_outcnt: Integer): Integer;

function apo_dta_capattdt_qry_K006(i_pattype,
                                   i_typecd,
                                   i_fromdate,
                                   i_inout: string;
                                   var va_accucd,
                                       va_charge: Variant): Integer;

function apo_trs_apoejubt_upd_K005(i_patno,
                                   i_meddate,
                                   i_meddept,
                                   i_rcpyn: string): Integer;

function apo_trs_mdoorder_upd_K004(i_tablename,
                                   i_patno,
                                   i_meddate,
                                   i_meddept,
                                   i_orddate,
                                   i_ordseqno,
                                   i_rcptype,
                                   i_rcpseq: string): Integer;

function apo_trs_acoeitmt_svr_K003(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_meddept: string): Integer;

function apo_trs_acoepayt_ins_K002(i_patno,             //환자번호
                                   i_meddate,           //진료일시
                                   i_rcpseq,            //수납일련번호
                                   i_pattype,           //환자유형
                                   i_typecd,            //유형보조
                                   i_misuamt,           //미수금액
                                   i_misucd,            //미수사유
                                   i_hosptype,          //병원구분
                                   i_rcpdate,           //수납일시
                                   i_meddept,           //진료과
                                   i_meddr,             //진료의
                                   i_unioncd,           //조합기호
                                   i_totamt,            //진료비총액
                                   i_insamt,            //급여총액
                                   i_reqamt,            //보험자부담금
                                   i_inownamt,          //급여중본인부담금
                                   i_uniamt,            //비급여금액
                                   i_ownamt,            //본인부담총액
                                   i_custamt,           //거래처금액
                                   i_custcd,            //거래처코드
                                   i_custamt2,          //
                                   i_custcd2,           //
                                   i_jangamt,           //장애인기금???
                                   i_cardid,            //카드번호??? 사용여부
                                   i_dcamt,             //할인금액
                                   i_dccode,            //할인코드
                                   i_retcode,           //환불코드
                                   i_preamt,            //이미납부한금액
                                   i_rcpamt,            //영수금액
                                   i_dosno,             //투약번호
                                   i_changecd,          //유형변경사유
                                   i_rcptype,           //수납구분
                                   i_nightype,          //야간가산
                                   i_rcphmm,            //수납시간
                                   i_rcpid,             //수납자
                                   i_billno,            //영수증번호
                                   i_rejtdate,          //취소일시
                                   i_rejtid,            //취소자
                                   i_patsec,            //환자구분
                                   i_cardcd1,           //카드사
                                   i_cardid1,           //카드번호
                                   i_cardamt1,          //카드수납
                                   i_cardcd2,           //카드사
                                   i_cardid2,           //카드번호
                                   i_cardamt2,          //카드수납
                                   i_cashamt,           //현금영수증
                                   i_dccust,            //거래처할인
                                   i_overamt,           //본인부담초과금
                                   i_appr_no,           //승인번호
                                   i_halbu_term,        //할부기간
                                   i_misudccode,        //미수감액코드
                                   i_cashappr_no,       //현금영수증승인번호
                                   i_cashid,            //현금영수증승인자료
                                   i_cfhcdmdamt,        //건강생활유지비
                                   i_bankamt,           //통장수납
                                   i_bankcode: string): Integer;   //은행코드
                                   
function apo_trs_acoecalt_ins_K001(i_patno,                  //환자번호
                                   i_meddate,                //진료일시
                                   i_rcpseq,                 //수납일련번호
                                   i_ordseqno,               //처방일련번호
                                   i_addamt,                 //가산금액
                                   i_rcpdate,                //수납일시
                                   i_meddept,                //진료과
                                   i_meddr,                  //진료의
                                   i_accucd,                 //누적분류
                                   i_sugacode,               //수가코드
                                   i_qty,                    //수량
                                   i_useday,                 //처방일수
                                   i_baddqty,                //기본사용수량
                                   i_unitpri,                //단가
                                   i_instype,                //보험구분
                                   i_childtyp,               //소아가산
                                   i_mednityp,               //야간가산
                                   i_gijecode,               //종별가산
                                   i_recdtype,               //그룹,싱글,자동 구분
                                   i_rcpid,                  //수납자
                                   i_orddate,                //처방일자
                                   i_serial,                 //접수일련번호
                                   i_dostype,                //약구분,수술/마취구분
                                   i_seqno,                  //
                                   i_hosptype,               //병원구분
                                   i_ordcode,                //처방코드(child)
                                   i_count1,                 //횟수
                                   i_baddamt,                //기본사용금액
                                   i_addqty,                 //가산수량
                                   i_dcamt,                  //감액
                                   i_maintype,               //주부수술구분
                                   i_limitcd,                //제한규정
                                   i_prestype,               //조제료구분
                                   i_bdcode,                 //촬영부위
                                   i_execdate,               //실시일자
                                   i_ordersrc,               //처방장소 O:외래
                                   i_rejtyn,                 //취소여부
                                   i_ordtable,               //처방테이블
                                   i_orderid,                //처방자
                                   //i_rjrcpseq,             //???
                                   //i_rjordseq,             //???
                                   i_dqty,                   //일처방수량
                                   i_hosprat,                //병원가산율
                                   i_anethmm,                //마취시간(분)
                                   i_distill,                //용매구분
                                   i_teedno,                 //치식
                                   i_teedno2,                //치식2
                                   i_gyobuno,                //교부번호
                                   i_exceptcd,               //원외처방예외사유
                                   i_gubun,                  //
                                   i_pattype,                //환자유형
                                   i_typecd,                 //유형보조
                                   i_statcd,                 //통계분류
                                   i_largcd,                 //대분류
                                   i_middcd,                 //중분류
                                   i_methodcd,               //용법
                                   i_keeptype,               //연속검사
                                   i_incomdr,                //수익의
                                   i_matchcd,                //edicode
                                   i_drug_serial,            //제약회사
                                   i_teeuplt,                //치식
                                   i_teeuprt,                //
                                   i_teedwlt,                //
                                   i_teedwrt,                //
                                   i_teeupltb,               //치식(유치)
                                   i_teeuprtb,               //
                                   i_teedwltb,               //
                                   i_teedwrtb,               //
                                   i_sutkflag,               //수탁여부
                                   i_readoutside,            //외부판독
                                   i_ordserial,              //order tab serial
                                   i_freeyn: string): Integer;

function APO_DTA_ACOEPAYT_QRY011(i_patno,
                                 i_meddate: string;
                                 var va_rcpamt: Variant): Integer;

function APO_DTA_ACOECALT_QRY10A(i_patno,
                                 i_fromdate,
                                 i_todate,
                                 i_sugacode: String;
                                 var count1: Variant): LongInt;

function APO_DTA_ACSUGAST_QRY008A (sugacode : String;
	appgubn : String;
	fromdate : String;
	var serial : Variant;
	var nextcode : Variant;
	var qty : Variant;
	var chiqty : Variant;
	var inspcrat : Variant;
	var aispcrat : Variant;
	var duspcrat : Variant;
	var trspcrat : Variant;
	var gnspcrat : Variant;
	var outvars_009 : Variant;
	var addgubn : Variant
		): LongInt;

function APO_DTA_ACSUGAMT_QRY007 (
         i_sugacode : String;
         i_fromdate : String;
       	 i_todate : String;
	       var sugacode : Variant;
	       var fromdate : Variant;
	     	 var statcd : Variant;
	       var accucd : Variant;
	       var largcd : Variant;
	     	 var middcd : Variant;
	       var slargcd : Variant;
	       var smiddcd : Variant;
	     	 var insugije : Variant;
	       var inaigije : Variant;
	       var indugije : Variant;
	     	 var intrgije : Variant;
	       var insuinty : Variant;
	       var inaiinty : Variant;
	     	 var induinty : Variant;
	       var intrinty : Variant;
	       var recdtype : Variant;
	     	 var prestype : Variant;
	       var distill : Variant;
	       var baserat : Variant;
	     	 var nigrat : Variant;
	       var holrat : Variant;
	       var babyrat : Variant;
	     	 var chirat : Variant;
	       var oldrat : Variant;
	       var childage : Variant;
	     	 var spcappgn : Variant;
	       var inspcrat : Variant;
	       var aispcrat : Variant;
	     	 var duspcrat : Variant;
	       var trspcrat : Variant;
	       var gnspcrat : Variant;
	     	 var inspcamt : Variant;
	       var aispcamt : Variant;
	       var duspcamt : Variant;
	     	 var trspcamt : Variant;
	       var gnspcamt : Variant;
	       var inprice : Variant;
	     	 var aiprice : Variant;
	       var duprice : Variant;
	       var trprice : Variant;
	     	 var gnprice : Variant;
	       var frprice : Variant;
	       var crprice : Variant;
	     	 var inincfee : Variant;
	       var aiincfee : Variant;
	       var duincfee : Variant;
	     	 var trincfee : Variant;
	       var gnincfee : Variant;
	       var icrmin : Variant;
	     	 var baseqty : Variant;
	       var inputtyp : Variant;
	       var roundtyp : Variant;
	     	 var useday : Variant;
	       var indispty : Variant;
	       var useunit : Variant;
	     	 var appdcrat : Variant;
	       var outvars_57 : Variant;
	       var limitcdo : Variant;
	     	 var limitcdi : Variant;
	       var hlimito : Variant;
	       var hlimiti : Variant;
	     	 var slimito : Variant;
	       var slimiti : Variant;
	       var jlimito : Variant;
	     	 var jlimiti : Variant;
	       var krname : Variant;
	       var outvars_67 : Variant;
	     	 var krsuga : Variant;
	       var matchcd : Variant;
	       var dentrtcd : Variant;
	     	 var dentrscd : Variant;
	       var bdcode : Variant;
	       var relasuga : Variant;
	     	 var canflag : Variant;
	       var sutkflag : Variant;
	       var sutkcust : Variant;
	     	 var outvars_077 : Variant;
         var c_up_per_point : Variant;
	       var jumsuyn : Variant;
       	 var subrecd : Variant;
         var gasanrat1: Variant;
         var gasanrat2: Variant;
       	 var gasanrat3: Variant;
         var gasanrat4: Variant;
         var gasanrat5: Variant;
       	 var trreqyn  : Variant;
         var dcexceptcd: Variant;
         var gasanname1: Variant;
       	 var gasanname2: Variant;
         var gasanname3: Variant;
         var gasanname4: Variant;
       	 var gasanname5: Variant;
         var convqty   : Variant;
         var calcrat   : Variant;
         var tranctyp  : Variant
	     	        	     ): LongInt;

function cal_dta_sddmetht_qry005(i_meddate: string;
                                 var va_methodcd,
                                     va_method_suga,
                                     va_method_limitcd: Variant): Integer;

function CAL_DTA_CAPATTYT_QRY004(i_pattype,
	                               i_typecd,
	                               i_fromdate,
	                               i_todate: string;
	                               var fromdate,
                                     medrat,
	                                   dhosprat,
	                                   dopownrat,
                                     orategubn: Variant): LongInt;

function CAL_DTA_APPATBAT_QRY003(i_patno: string;
                                 var v_birthday: string): Integer;

function CAL_DTA_CAPATTYT_QRY01 (v_pattype,
                                 v_typecd,
                                 v_fromdate: String;
                                 var pattype,
                                     typecd,
                                     fromdate,
                                     medrat,
                                     hosprat,
                                     opownrat,
                                     ipownrat,
                                     dhosprat,
                                     dopownrat,
                                     dipownrat,
                                     jctrat,
                                     sugaflag,
                                     todate,
                                     editdate,
                                     editid: Variant): LongInt;

function CAL_DTA_ACSUGAMT_QRY02(v_sugacode,
	                              v_fromdate: string;
                                var childage,
                                    inspcamt,
                                    aispcamt,
                                    duspcamt,
                                    trspcamt,
                                    gnspcamt,
                                    inprice,
                                    aiprice,
                                    duprice,
                                    trprice,
                                    gnprice,
                                    statcd,
                                    accucd,
                                    largcd,
                                    middcd,
                                    krname,
                                    c_up_per_point,
                                    jumsuyn: Variant): LongInt;

//------------------------------------------------------------------------------                                    

implementation

uses uDm, comfunc, uOcsLib;

function CAL_DTA_CAPATTYT_QRY01 (v_pattype,
                                 v_typecd,
                                 v_fromdate: String;
                                 var pattype,
                                     typecd,
                                     fromdate,
                                     medrat,
                                     hosprat,
                                     opownrat,
                                     ipownrat,
                                     dhosprat,
                                     dopownrat,
                                     dipownrat,
                                     jctrat,
                                     sugaflag,
                                     todate,
                                     editdate,
                                     editid: Variant): LongInt;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select pattype, ' +
                  '       typecd, ' +
                  '       convert(char(10), fromdate, 111) fromdate, ' +
                  '       medrat, ' +
                  '       hosprat, ' +
                  '       opownrat, ' +
                  '       ipownrat, ' +
                  '       dhosprat, ' +
                  '       dopownrat, ' +
                  '       dipownrat, ' +
                  '       jctrat, ' +
                  '       sugaflag, ' +
                  '       convert(char(10), todate, 111) todate, ' +
                  '       convert(char(10), editdate, 111) +'' ''+ convert(char(8), editdate, 108) editdate, ' +
                  '       editid ' +
                  'from capattyt ' +
                  'where pattype = :v_pattype ' +
                  '  and typecd = :v_typecd ' +
                  '  and fromdate <= :v_fromdate ' +
                  '  and todate >= :v_fromdate ' +
                  'order by pattype,typecd,fromdate ');

          ParamByName('v_pattype').Value := v_pattype;
          ParamByName('v_typecd').Value := v_typecd;
          ParamByName('v_fromdate').Value := v_fromdate;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin

                 pattype   := VarArrayCreate([0, result-1], varVariant);
                 typecd    := VarArrayCreate([0, result-1], varVariant);
                 fromdate  := VarArrayCreate([0, result-1], varVariant);
                 medrat    := VarArrayCreate([0, result-1], varVariant);
                 hosprat   := VarArrayCreate([0, result-1], varVariant);
                 opownrat  := VarArrayCreate([0, result-1], varVariant);
                 ipownrat  := VarArrayCreate([0, result-1], varVariant);
                 dhosprat  := VarArrayCreate([0, result-1], varVariant);
                 dopownrat := VarArrayCreate([0, result-1], varVariant);
                 dipownrat := VarArrayCreate([0, result-1], varVariant);
                 jctrat    := VarArrayCreate([0, result-1], varVariant);
                 sugaflag  := VarArrayCreate([0, result-1], varVariant);
                 todate    := VarArrayCreate([0, result-1], varVariant);
                 editdate  := VarArrayCreate([0, result-1], varVariant);
                 editid    := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     pattype[i]	  := Fields[0].AsString;
                     typecd[i]	  := Fields[1].AsString;
                     fromdate[i]	:= Fields[2].AsString;
                     medrat[i]	  := Fields[3].AsString;
                     hosprat[i]	  := Fields[4].AsString;
                     opownrat[i]	:= Fields[5].AsString;
                     ipownrat[i]	:= Fields[6].AsString;
                     dhosprat[i]	:= Fields[7].AsString;
                     dopownrat[i]	:= Fields[8].AsString;
                     dipownrat[i]	:= Fields[9].AsString;
                     jctrat[i]	  := Fields[10].AsString;
                     sugaflag[i]	:= Fields[11].AsString;
                     todate[i]	  := Fields[12].AsString;
                     editdate[i]	:= Fields[13].AsString;
                     editid[i]	  := Fields[14].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1; 
                     end; 
              end;
          finally
                 Close();
          end;
     end;
end;

function CAL_DTA_ACSUGAMT_QRY02(v_sugacode,
	                              v_fromdate: string;
                                var childage,
                                    inspcamt,
                                    aispcamt,
                                    duspcamt,
                                    trspcamt,
                                    gnspcamt,
                                    inprice,
                                    aiprice,
                                    duprice,
                                    trprice,
                                    gnprice,
                                    statcd,
                                    accucd,
                                    largcd,
                                    middcd,
                                    krname,
                                    c_up_per_point,
                                    jumsuyn: Variant): LongInt;

var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select a.childage, ' +
                  '       a.inspcamt, ' +
                  '       a.aispcamt, ' +
                  '       a.duspcamt, ' +
                  '       a.trspcamt, ' +
                  '       a.gnspcamt, ' +
                  '       a.inprice, ' +
                  '       a.aiprice, ' +
                  '       a.duprice, ' +
                  '       a.trprice, ' +
                  '       a.gnprice, ' +
                  '       a.statcd, ' +
                  '       a.accucd, ' +
                  '       a.largcd, ' +
                  '       a.middcd, ' +
                  '       a.krname, ' +
                  '       (case  isnull(a.jumsuyn, ''N'') ' +
                  '              when ''N'' then  1 ' +
                  '              else c.up_per_point ' +
                  '        end) c_up_per_point, ' +
                  '       isnull( a.jumsuyn, ''N'') ' +
                  'from acsugamt a, cahpoint c ' +
                  'where a.sugacode  = :ic_v_sugacode ' +
                  '   and a.fromdate <= :ic_v_fromdate ' +
                  '   and a.todate   >= :ic_v_fromdate ' +
                  '   and c.fromdate <= :ic_v_fromdate ' +
                  '   and c.todate   >= :ic_v_fromdate ');

          Params[0].AsString := v_sugacode;
          Params[1].AsString := Copy(v_fromdate, 1, 10) + ' 00:00:00';
          Params[2].AsString := Copy(v_fromdate, 1, 10) + ' 00:00:00';
          Params[3].AsString := Copy(v_fromdate, 1, 10) + ' 00:00:00';
          Params[4].AsString := Copy(v_fromdate, 1, 10) + ' 00:00:00';

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin

                 childage     := VarArrayCreate([0, result-1], varVariant);
                 inspcamt     := VarArrayCreate([0, result-1], varVariant);
                 aispcamt     := VarArrayCreate([0, result-1], varVariant);
                 duspcamt     := VarArrayCreate([0, result-1], varVariant);
                 trspcamt     := VarArrayCreate([0, result-1], varVariant);
                 gnspcamt     := VarArrayCreate([0, result-1], varVariant);
                 inprice      := VarArrayCreate([0, result-1], varVariant);
                 aiprice      := VarArrayCreate([0, result-1], varVariant);
                 duprice      := VarArrayCreate([0, result-1], varVariant);
                 trprice      := VarArrayCreate([0, result-1], varVariant);
                 gnprice      := VarArrayCreate([0, result-1], varVariant);
                 statcd       := VarArrayCreate([0, result-1], varVariant);
                 accucd       := VarArrayCreate([0, result-1], varVariant);
                 largcd       := VarArrayCreate([0, result-1], varVariant);
                 middcd       := VarArrayCreate([0, result-1], varVariant);
                 krname       := VarArrayCreate([0, result-1], varVariant);
                 c_up_per_point := VarArrayCreate([0, result-1], varVariant);
                 jumsuyn      := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     childage[i]     := Fields[0].AsString;
                     inspcamt[i]     := Fields[1].AsString;
                     aispcamt[i]     := Fields[2].AsString;
                     duspcamt[i]     := Fields[3].AsString;
                     trspcamt[i]     := Fields[4].AsString;
                     gnspcamt[i]     := Fields[5].AsString;
                     inprice[i]	     := Fields[6].AsString;
                     aiprice[i]	     := Fields[7].AsString;
                     duprice[i]	     := Fields[8].AsString;
                     trprice[i]	     := Fields[9].AsString;
                     gnprice[i]	     := Fields[10].AsString;
                     statcd[i]	     := Fields[11].AsString;
                     accucd[i]	     := Fields[12].AsString;
                     largcd[i]	     := Fields[13].AsString;
                     middcd[i]	     := Fields[14].AsString;
                     krname[i]	     := Fields[15].AsString;
                     c_up_per_point[i] := Fields[16].AsString;
                     jumsuyn[i]	     := Fields[17].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function CAL_DTA_APPATBAT_QRY003(i_patno: string;
                                 var v_birthday: string): Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select birthday '
                + 'from appatbat '
                + 'where patno = :i_patno ');

          ParamByName('i_patno').AsString := i_patno;

          try try
              Open();
              result := RecordCount;

              v_birthday := '';

              if result >= 1 then begin
                 v_birthday := Fields[0].AsString;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function CAL_DTA_CAPATTYT_QRY004(i_pattype,
	                               i_typecd,
	                               i_fromdate,
	                               i_todate: string;
	                               var fromdate,
                                     medrat,
	                                   dhosprat,
	                                   dopownrat,
                                     orategubn: Variant): LongInt;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add(' select fromdate, '
                + '        medrat, '
                + '        dhosprat, '
                + '        dopownrat, '
                + '        oratekb '
                + ' from capattyt '
                + ' where pattype  =  :pattype '
                + '   and typecd   =  :typecd '
                + '   and fromdate <= convert(datetime, :fromdate) '
                + '   and todate >= convert(datetime, :todate ) ');

          ParamByName('pattype').Value  := i_pattype;
          ParamByName('typecd').Value   := i_typecd;
          ParamByName('fromdate').Value := i_fromdate;
          ParamByName('todate').Value   := i_todate;

          try try
              Open();

              result := RecordCount;

              if result >= 1 then begin
                 fromdate  := VarArrayCreate([0, result-1], varVariant);
                 medrat    := VarArrayCreate([0, result-1], varVariant);
                 dhosprat  := VarArrayCreate([0, result-1], varVariant);
                 dopownrat := VarArrayCreate([0, result-1], varVariant);
                 orategubn := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     fromdate[i]  := Fields[0].AsString;
                     medrat[i]	  := Fields[1].AsString;
                     dhosprat[i]	:= Fields[2].AsString;
                     dopownrat[i]	:= Fields[3].AsString;
                     orategubn[i] := Fields[4].AsString;

                     Next;
                 end;
              end;

              except on E: EDBEngineError do begin
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function cal_dta_sddmetht_qry005(i_meddate: string;
                                 var va_methodcd,
                                     va_method_suga,
                                     va_method_limitcd: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select a.methodcd, '
                + '       a.sugacode, '
                + '       b.limitcdo '
                + 'from sddmetht a, acsugamt b (index acsugamt_2358608762) '
                + 'where a.sugacode <> '''' '
                + '  and a.sugacode = b.sugacode '
                + '  and b.fromdate <= convert(datetime, :i_fromdate) '
                + '  and b.todate >= convert(datetime, :i_todate) '
                + 'order by a.dgijtype, a.methodcd ');

          ParamByName('i_fromdate').AsString := copy(i_meddate, 1, 10) + ' 23:59:59';   //DO NOT SWAP
          ParamByName('i_todate').AsString := copy(i_meddate, 1, 10) + ' 00:00:00';     //DO NOT SWAP

          try try
              Open();

              result := RecordCount;

              if result >= 1 then begin

                 va_methodcd       := VarArrayCreate([0, result-1], varVariant);
                 va_method_suga    := VarArrayCreate([0, result-1], varVariant);
                 va_method_limitcd := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     va_methodcd[i]	      := Fields[0].AsString;
                     va_method_suga[i]    := Fields[1].AsString;
                     va_method_limitcd[i] := Fields[2].AsString;

                     Next;
                 end;
              end;

              except on E: EDBEngineError do begin
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function APO_DTA_ACSUGAMT_QRY007 (
         i_sugacode : String;
         i_fromdate : String;
       	 i_todate : String;
	var sugacode : Variant;
	var fromdate : Variant;
	var statcd : Variant;
	var accucd : Variant;
	var largcd : Variant;
	var middcd : Variant;
	var slargcd : Variant;
	var smiddcd : Variant;
	var insugije : Variant;
	var inaigije : Variant;
	var indugije : Variant;
	var intrgije : Variant;
	var insuinty : Variant;
	var inaiinty : Variant;
	var induinty : Variant;
	var intrinty : Variant;
	var recdtype : Variant;
	var prestype : Variant;
	var distill : Variant;
	var baserat : Variant;
	var nigrat : Variant;
	var holrat : Variant;
	var babyrat : Variant;
	var chirat : Variant;
	var oldrat : Variant;
	var childage : Variant;
	var spcappgn : Variant;
	var inspcrat : Variant;
	var aispcrat : Variant;
	var duspcrat : Variant;
	var trspcrat : Variant;
	var gnspcrat : Variant;
	var inspcamt : Variant;
	var aispcamt : Variant;
	var duspcamt : Variant;
	var trspcamt : Variant;
	var gnspcamt : Variant;
	var inprice : Variant;
	var aiprice : Variant;
	var duprice : Variant;
	var trprice : Variant;
	var gnprice : Variant;
	var frprice : Variant;
	var crprice : Variant;
	var inincfee : Variant;
	var aiincfee : Variant;
	var duincfee : Variant;
	var trincfee : Variant;
	var gnincfee : Variant;
	var icrmin : Variant;
	var baseqty : Variant;
	var inputtyp : Variant;
	var roundtyp : Variant;
	var useday : Variant;
	var indispty : Variant;
	var useunit : Variant;
	var appdcrat : Variant;
	var outvars_57 : Variant;
	var limitcdo : Variant;
	var limitcdi : Variant;
	var hlimito : Variant;
	var hlimiti : Variant;
	var slimito : Variant;
	var slimiti : Variant;
	var jlimito : Variant;
	var jlimiti : Variant;
	var krname : Variant;
	var outvars_67 : Variant;
	var krsuga : Variant;
	var matchcd : Variant;
	var dentrtcd : Variant;
	var dentrscd : Variant;
	var bdcode : Variant;
	var relasuga : Variant;
	var canflag : Variant;
	var sutkflag : Variant;
	var sutkcust : Variant;
	var outvars_077 : Variant;
  var c_up_per_point : Variant;
	var jumsuyn : Variant;
  var subrecd : Variant;
  var gasanrat1: Variant;
  var gasanrat2: Variant;
  var gasanrat3: Variant;
  var gasanrat4: Variant;
  var gasanrat5: Variant;
  var trreqyn  : Variant;
  var dcexceptcd: Variant;
  var gasanname1: Variant;
  var gasanname2: Variant;
  var gasanname3: Variant;
  var gasanname4: Variant;
  var gasanname5: Variant;
  var convqty   : Variant;
  var calcrat   : Variant;
  var tranctyp  : Variant
	       	     ): LongInt;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add(
          '  select a.sugacode,' +
          '         convert(char(10), a.fromdate, 111) +'' ''+ convert(char(8), a.fromdate, 108) fromdate,' +
          '         a.statcd,' +
          '         a.accucd,' +
          '         a.largcd,' +
          '         a.middcd,' +
          '         a.slargcd,' +
          '         a.smiddcd,' +
          '         a.insugije,' +
          '         a.inaigije,' +
          '         a.indugije,' +
          '         a.intrgije,' +
          '         a.insuinty,' +
          '         a.inaiinty,' +
          '         a.induinty,' +
          '         a.intrinty,' +
          '         a.recdtype,' +
          '         a.prestype,' +
          '         a.distill,' +
          '         a.baserat,' +
          '         a.nigrat,' +
          '         a.holrat,' +
          '         a.babyrat,' +
          '         a.chirat,' +
          '         a.oldrat,' +
          '         a.childage,' +
          '         a.spcappgn,' +
          '         a.inspcrat,' +
          '         a.aispcrat,' +
          '         a.duspcrat,' +
          '         a.trspcrat,' +
          '         a.gnspcrat,' +
          '         a.inspcamt,' +
          '         a.aispcamt,' +
          '         a.duspcamt,' +
          '         a.trspcamt,' +
          '         a.gnspcamt,' +
          '         a.inprice,' +
          '         a.aiprice,' +
          '         a.duprice,' +
          '         a.trprice,' +
          '         a.gnprice,' +
          '         a.frprice,' +
          '         a.crprice,' +
          '         a.inincfee,' +
          '         a.aiincfee,' +
          '         a.duincfee,' +
          '         a.trincfee,' +
          '         a.gnincfee,' +
          '         a.icrmin,' +
          '         a.baseqty,' +
          '         a.inputtyp,' +
          '         a.roundtyp,' +
          '         a.useday,' +
          '         a.indispty,' +
          '         a.useunit,' +
          '         a.appdcrat,' +
          '         ''A'',' +
          '         a.limitcdo,' +
          '         a.limitcdi,' +
          '         a.hlimito,' +
          '         a.hlimiti,' +
          '         a.slimito,' +
          '         a.slimiti,' +
          '         a.jlimito,' +
          '         a.jlimiti,' +
          '         a.krname,' +
          '         ''B'',' +
          '         a.krsuga,' +
          '         a.matchcd,' +
          '         a.dentrtcd,' +
          '         a.dentrscd,' +
          '         a.bdcode,' +
          '         a.relasuga,' +
          '         a.canflag,' +
          '         a.sutkflag,' +
          '         a.sutkcust,' +
          '         convert(char(10), a.todate, 111) +'' ''+ convert(char(8), a.todate, 108) todate,' +
          '       (case  isnull(a.jumsuyn, ''N'') ' +
          '              when ''N'' then  1 ' +
          '              else c.up_per_point' +
          '         end) c_up_per_point,' +
          '       isnull( a.jumsuyn, ''N''),' +
          '         a.subrecd,' +
          '         a.gasanrat1, ' +
          '         a.gasanrat2, ' +
          '         a.gasanrat3, ' +
          '         a.gasanrat4, ' +
          '         a.gasanrat5, ' +
          '         isnull(rtrim(a.trreqyn), ''N''), ' +
          '         a.dcexceptcd, ' +
          '         a.gasanname1,     ' +
          '         a.gasanname2,     ' +
          '         a.gasanname3,     ' +
          '         a.gasanname4,     ' +
          '         a.gasanname5,     ' +
          '         a.convqty,        ' +
          '         a.calcrat,        ' +
          '         a.tranctyp ' +
          ' from acsugamt a, cahpoint c ' +
          ' where a.sugacode  =:ic_i_sugacode' +
          '  and a.fromdate <=:ic_i_fromdate' +
          '  and a.todate   >=:ic_i_todate' +
          '  and c.fromdate <=:ic_i_fromdate' +
          '  and c.todate   >=:ic_i_todate'
          );

          Params[0].AsString := i_sugacode;
          Params[1].AsString := i_fromdate;
          Params[2].AsString := i_todate;
          Params[3].AsString := i_fromdate;
          Params[4].AsString := i_todate;


          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin

                 sugacode := VarArrayCreate([0, result-1], varVariant);
                 fromdate := VarArrayCreate([0, result-1], varVariant);
                 statcd := VarArrayCreate([0, result-1], varVariant);
                 accucd := VarArrayCreate([0, result-1], varVariant);
                 largcd := VarArrayCreate([0, result-1], varVariant);
                 middcd := VarArrayCreate([0, result-1], varVariant);
                 slargcd := VarArrayCreate([0, result-1], varVariant);
                 smiddcd := VarArrayCreate([0, result-1], varVariant);
                 insugije := VarArrayCreate([0, result-1], varVariant);
                 inaigije := VarArrayCreate([0, result-1], varVariant);
                 indugije := VarArrayCreate([0, result-1], varVariant);
                 intrgije := VarArrayCreate([0, result-1], varVariant);
                 insuinty := VarArrayCreate([0, result-1], varVariant);
                 inaiinty := VarArrayCreate([0, result-1], varVariant);
                 induinty := VarArrayCreate([0, result-1], varVariant);
                 intrinty := VarArrayCreate([0, result-1], varVariant);
                 recdtype := VarArrayCreate([0, result-1], varVariant);
                 prestype := VarArrayCreate([0, result-1], varVariant);
                 distill := VarArrayCreate([0, result-1], varVariant);
                 baserat := VarArrayCreate([0, result-1], varVariant);
                 nigrat := VarArrayCreate([0, result-1], varVariant);
                 holrat := VarArrayCreate([0, result-1], varVariant);
                 babyrat := VarArrayCreate([0, result-1], varVariant);
                 chirat := VarArrayCreate([0, result-1], varVariant);
                 oldrat := VarArrayCreate([0, result-1], varVariant);
                 childage := VarArrayCreate([0, result-1], varVariant);
                 spcappgn := VarArrayCreate([0, result-1], varVariant);
                 inspcrat := VarArrayCreate([0, result-1], varVariant);
                 aispcrat := VarArrayCreate([0, result-1], varVariant);
                 duspcrat := VarArrayCreate([0, result-1], varVariant);
                 trspcrat := VarArrayCreate([0, result-1], varVariant);
                 gnspcrat := VarArrayCreate([0, result-1], varVariant);
                 inspcamt := VarArrayCreate([0, result-1], varVariant);
                 aispcamt := VarArrayCreate([0, result-1], varVariant);
                 duspcamt := VarArrayCreate([0, result-1], varVariant);
                 trspcamt := VarArrayCreate([0, result-1], varVariant);
                 gnspcamt := VarArrayCreate([0, result-1], varVariant);
                 inprice := VarArrayCreate([0, result-1], varVariant);
                 aiprice := VarArrayCreate([0, result-1], varVariant);
                 duprice := VarArrayCreate([0, result-1], varVariant);
                 trprice := VarArrayCreate([0, result-1], varVariant);
                 gnprice := VarArrayCreate([0, result-1], varVariant);
                 frprice := VarArrayCreate([0, result-1], varVariant);
                 crprice := VarArrayCreate([0, result-1], varVariant);
                 inincfee := VarArrayCreate([0, result-1], varVariant);
                 aiincfee := VarArrayCreate([0, result-1], varVariant);
                 duincfee := VarArrayCreate([0, result-1], varVariant);
                 trincfee := VarArrayCreate([0, result-1], varVariant);
                 gnincfee := VarArrayCreate([0, result-1], varVariant);
                 icrmin := VarArrayCreate([0, result-1], varVariant);
                 baseqty := VarArrayCreate([0, result-1], varVariant);
                 inputtyp := VarArrayCreate([0, result-1], varVariant);
                 roundtyp := VarArrayCreate([0, result-1], varVariant);
                 useday := VarArrayCreate([0, result-1], varVariant);
                 indispty := VarArrayCreate([0, result-1], varVariant);
                 useunit := VarArrayCreate([0, result-1], varVariant);
                 appdcrat := VarArrayCreate([0, result-1], varVariant);
                 outvars_57 := VarArrayCreate([0, result-1], varVariant);
                 limitcdo := VarArrayCreate([0, result-1], varVariant);
                 limitcdi := VarArrayCreate([0, result-1], varVariant);
                 hlimito := VarArrayCreate([0, result-1], varVariant);
                 hlimiti := VarArrayCreate([0, result-1], varVariant);
                 slimito := VarArrayCreate([0, result-1], varVariant);
                 slimiti := VarArrayCreate([0, result-1], varVariant);
                 jlimito := VarArrayCreate([0, result-1], varVariant);
                 jlimiti := VarArrayCreate([0, result-1], varVariant);
                 krname := VarArrayCreate([0, result-1], varVariant);
                 outvars_67 := VarArrayCreate([0, result-1], varVariant);
                 krsuga := VarArrayCreate([0, result-1], varVariant);
                 matchcd := VarArrayCreate([0, result-1], varVariant);
                 dentrtcd := VarArrayCreate([0, result-1], varVariant);
                 dentrscd := VarArrayCreate([0, result-1], varVariant);
                 bdcode := VarArrayCreate([0, result-1], varVariant);
                 relasuga := VarArrayCreate([0, result-1], varVariant);
                 canflag := VarArrayCreate([0, result-1], varVariant);
                 sutkflag := VarArrayCreate([0, result-1], varVariant);
                 sutkcust := VarArrayCreate([0, result-1], varVariant);
                 outvars_077 := VarArrayCreate([0, result-1], varVariant);
                 c_up_per_point := VarArrayCreate([0, result-1], varVariant);
                 jumsuyn := VarArrayCreate([0, result-1], varVariant);
                 subrecd := VarArrayCreate([0, result-1], varVariant);
                 gasanrat1  := VarArrayCreate([0, result-1], varVariant);
                 gasanrat2  := VarArrayCreate([0, result-1], varVariant);
                 gasanrat3  := VarArrayCreate([0, result-1], varVariant);
                 gasanrat4  := VarArrayCreate([0, result-1], varVariant);
                 gasanrat5  := VarArrayCreate([0, result-1], varVariant);
                 trreqyn    := VarArrayCreate([0, result-1], varVariant);
                 dcexceptcd := VarArrayCreate([0, result-1], varVariant);
                 gasanname1 := VarArrayCreate([0, result-1], varVariant);
                 gasanname2 := VarArrayCreate([0, result-1], varVariant);
                 gasanname3 := VarArrayCreate([0, result-1], varVariant);
                 gasanname4 := VarArrayCreate([0, result-1], varVariant);
                 gasanname5 := VarArrayCreate([0, result-1], varVariant);
                 convqty    := VarArrayCreate([0, result-1], varVariant);
                 calcrat    := VarArrayCreate([0, result-1], varVariant);
                 tranctyp   := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     sugacode[i]	:= Fields[0].AsString;
                     fromdate[i]	:= Fields[1].AsString;
                     statcd[i]	  := Fields[2].AsString;
                     accucd[i]	  := Fields[3].AsString;
                     largcd[i]	  := Fields[4].AsString;
                     middcd[i]	  := Fields[5].AsString;
                     slargcd[i]	  := Fields[6].AsString;
                     smiddcd[i]	  := Fields[7].AsString;
                     insugije[i]	:= Fields[8].AsString;
                     inaigije[i]	:= Fields[9].AsString;
                     indugije[i]	:= Fields[10].AsString;
                     intrgije[i]	:= Fields[11].AsString;
                     insuinty[i]	:= Fields[12].AsString;
                     inaiinty[i]	:= Fields[13].AsString;
                     induinty[i]	:= Fields[14].AsString;
                     intrinty[i]	:= Fields[15].AsString;
                     recdtype[i]	:= Fields[16].AsString;
                     prestype[i]	:= Fields[17].AsString;
                     distill[i]	:= Fields[18].AsString;
                     baserat[i]	:= Fields[19].AsString;
                     nigrat[i]	:= Fields[20].AsString;
                     holrat[i]	:= Fields[21].AsString;
                     babyrat[i]	:= Fields[22].AsString;
                     chirat[i]	:= Fields[23].AsString;
                     oldrat[i]	:= Fields[24].AsString;
                     childage[i]	:= Fields[25].AsString;
                     spcappgn[i]	:= Fields[26].AsString;
                     inspcrat[i]	:= Fields[27].AsString;
                     aispcrat[i]	:= Fields[28].AsString;
                     duspcrat[i]	:= Fields[29].AsString;
                     trspcrat[i]	:= Fields[30].AsString;
                     gnspcrat[i]	:= Fields[31].AsString;
                     inspcamt[i]	:= Fields[32].AsString;
                     aispcamt[i]	:= Fields[33].AsString;
                     duspcamt[i]	:= Fields[34].AsString;
                     trspcamt[i]	:= Fields[35].AsString;
                     gnspcamt[i]	:= Fields[36].AsString;
                     inprice[i]	:= Fields[37].AsString;
                     aiprice[i]	:= Fields[38].AsString;
                     duprice[i]	:= Fields[39].AsString;
                     trprice[i]	:= Fields[40].AsString;
                     gnprice[i]	:= Fields[41].AsString;
                     frprice[i]	:= Fields[42].AsString;
                     crprice[i]	:= Fields[43].AsString;
                     inincfee[i]	:= Fields[44].AsString;
                     aiincfee[i]	:= Fields[45].AsString;
                     duincfee[i]	:= Fields[46].AsString;
                     trincfee[i]	:= Fields[47].AsString;
                     gnincfee[i]	:= Fields[48].AsString;
                     icrmin[i]	:= Fields[49].AsString;
                     baseqty[i]	:= Fields[50].AsString;
                     inputtyp[i]	:= Fields[51].AsString;
                     roundtyp[i]	:= Fields[52].AsString;
                     useday[i]	:= Fields[53].AsString;
                     indispty[i]	:= Fields[54].AsString;
                     useunit[i]	:= Fields[55].AsString;
                     appdcrat[i]	:= Fields[56].AsString;
                     outvars_57[i]	:= Fields[57].AsString;
                     limitcdo[i]	:= Fields[58].AsString;
                     limitcdi[i]	:= Fields[59].AsString;
                     hlimito[i]	:= Fields[60].AsString;
                     hlimiti[i]	:= Fields[61].AsString;
                     slimito[i]	:= Fields[62].AsString;
                     slimiti[i]	:= Fields[63].AsString;
                     jlimito[i]	:= Fields[64].AsString;
                     jlimiti[i]	:= Fields[65].AsString;
                     krname[i]	:= Fields[66].AsString;
                     outvars_67[i]	:= Fields[67].AsString;
                     krsuga[i]	:= Fields[68].AsString;
                     matchcd[i]	:= Fields[69].AsString;
                     dentrtcd[i]	:= Fields[70].AsString;
                     dentrscd[i]	:= Fields[71].AsString;
                     bdcode[i]	:= Fields[72].AsString;
                     relasuga[i]	:= Fields[73].AsString;
                     canflag[i]	:= Fields[74].AsString;
                     sutkflag[i]	:= Fields[75].AsString;
                     sutkcust[i]	:= Fields[76].AsString;
                     outvars_077[i]	:= Fields[77].AsString;
                     c_up_per_point[i]	:= Fields[78].AsString;
                     jumsuyn[i]	:= Fields[79].AsString;
                     subrecd[i]	:= Fields[80].AsString;
                     gasanrat1[i]	:= Fields[81].AsString;
                     gasanrat2[i]	:= Fields[82].AsString;
                     gasanrat3[i]	:= Fields[83].AsString;
                     gasanrat4[i]	:= Fields[84].AsString;
                     gasanrat5[i]	:= Fields[85].AsString;
                     trreqyn[i]  	:= Fields[86].AsString;
                     dcexceptcd[i]:= Fields[87].AsString;
                     gasanname1[i]:= Fields[88].AsString;
                     gasanname2[i]:= Fields[89].AsString;
                     gasanname3[i]:= Fields[90].AsString;
                     gasanname4[i]:= Fields[91].AsString;
                     gasanname5[i]:= Fields[92].AsString;
                     convqty[i]   := Fields[93].AsString;
                     calcrat[i]   := Fields[94].AsString;
                     tranctyp[i]  := Fields[95].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function APO_DTA_ACSUGAST_QRY008A (sugacode : String;
	appgubn : String;
	fromdate : String;
	var serial : Variant;
	var nextcode : Variant;
	var qty : Variant;
	var chiqty : Variant;
	var inspcrat : Variant;
	var aispcrat : Variant;
	var duspcrat : Variant;
	var trspcrat : Variant;
	var gnspcrat : Variant;
	var outvars_009 : Variant;
	var addgubn : Variant
		): LongInt;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add( 
          '         select serial,' +
          '                nextcode,' +
          '                qty,' +
          '                chiqty,' +
          '                inspcrat,' +
          '                aispcrat,' +
          '                duspcrat,' +
          '                trspcrat,' +
          '                gnspcrat,' +
          '                appgubn,' +
          '                addgubn' +
          '         from   acsugast' +
          '         where  sugacode = :sugacode' +
          '         and    appgubn <> :appgubn' +
          '         and    fromdate = :fromdate'
          );

          ParamByName('sugacode').Value := sugacode;
          ParamByName('appgubn').Value := appgubn;
          ParamByName('fromdate').Value := fromdate;

          try try
              Open();
              FetchAll;
              result := RecordCount;

              if result >= 1 then begin

                 serial := VarArrayCreate([0, result-1], varVariant);
                 nextcode := VarArrayCreate([0, result-1], varVariant);
                 qty := VarArrayCreate([0, result-1], varVariant);
                 chiqty := VarArrayCreate([0, result-1], varVariant);
                 inspcrat := VarArrayCreate([0, result-1], varVariant);
                 aispcrat := VarArrayCreate([0, result-1], varVariant);
                 duspcrat := VarArrayCreate([0, result-1], varVariant);
                 trspcrat := VarArrayCreate([0, result-1], varVariant);
                 gnspcrat := VarArrayCreate([0, result-1], varVariant);
                 outvars_009 := VarArrayCreate([0, result-1], varVariant);
                 addgubn := VarArrayCreate([0, result-1], varVariant);
                 
                 for i := 0 to result - 1 do begin
                     serial[i]	:= Fields[0].AsString;
                     nextcode[i]	:= Fields[1].AsString;
                     qty[i]	:= Fields[2].AsString;
                     chiqty[i]	:= Fields[3].AsString;
                     inspcrat[i]	:= Fields[4].AsString;
                     aispcrat[i]	:= Fields[5].AsString;
                     duspcrat[i]	:= Fields[6].AsString;
                     trspcrat[i]	:= Fields[7].AsString;
                     gnspcrat[i]	:= Fields[8].AsString;
                     outvars_009[i]	:= Fields[9].AsString;
                     addgubn[i]	:= Fields[10].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1; 
                     end; 
              end;
          finally
                 Close();
          end;
     end;
end;

function APO_DTA_ACOECALT_QRY10A(i_patno,
                                 i_fromdate,
                                 i_todate,
                                 i_sugacode: String;
                                 var count1: Variant): LongInt;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select isnull(sum(count1),0) count1 ' +
                  'from   acoecalt ' +
                  'where  patno = :i_patno ' +
                  'and    execdate >= :i_fromdate ' +
                  'and    execdate < :i_todate ' +
                  'and    sugacode = :i_sugacode ' +
                  'and    rejtyn is null ');

          ParamByName('i_patno').Value := i_patno;
          ParamByName('i_fromdate').Value := i_fromdate;
          ParamByName('i_todate').Value := i_todate;
          ParamByName('i_sugacode').Value := i_sugacode;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin

                 count1 := VarArrayCreate([0, result-1], varVariant);
                 for i := 0 to result - 1 do begin
                     count1[i]	:= Fields[0].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function APO_DTA_ACOEPAYT_QRY011(i_patno,
                                 i_meddate: string;
                                 var va_rcpamt: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select sum(isnull(rcpamt, 0)) '
                + 'from acoepayt '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) '
                + '  and rtrim(rejtid) is null ');

          ParamByName('i_patno').Value   := i_patno;
          ParamByName('i_meddate').Value := i_meddate;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 va_rcpamt := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     va_rcpamt[i]	:= Fields[0].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_trs_acoecalt_ins_K001(i_patno,                  //환자번호
                                   i_meddate,                //진료일시
                                   i_rcpseq,                 //수납일련번호
                                   i_ordseqno,               //처방일련번호
                                   i_addamt,                 //가산금액
                                   i_rcpdate,                //수납일시
                                   i_meddept,                //진료과
                                   i_meddr,                  //진료의
                                   i_accucd,                 //누적분류
                                   i_sugacode,               //수가코드
                                   i_qty,                    //수량
                                   i_useday,                 //처방일수
                                   i_baddqty,                //기본사용수량
                                   i_unitpri,                //단가
                                   i_instype,                //보험구분
                                   i_childtyp,               //소아가산
                                   i_mednityp,               //야간가산
                                   i_gijecode,               //종별가산
                                   i_recdtype,               //그룹,싱글,자동 구분
                                   i_rcpid,                  //수납자
                                   i_orddate,                //처방일자
                                   i_serial,                 //접수일련번호
                                   i_dostype,                //약구분,수술/마취구분
                                   i_seqno,                  //
                                   i_hosptype,               //병원구분
                                   i_ordcode,                //처방코드(child)
                                   i_count1,                 //횟수
                                   i_baddamt,                //기본사용금액
                                   i_addqty,                 //가산수량
                                   i_dcamt,                  //감액
                                   i_maintype,               //주부수술구분
                                   i_limitcd,                //제한규정
                                   i_prestype,               //조제료구분
                                   i_bdcode,                 //촬영부위
                                   i_execdate,               //실시일자
                                   i_ordersrc,               //처방장소 O:외래
                                   i_rejtyn,                 //취소여부
                                   i_ordtable,               //처방테이블
                                   i_orderid,                //처방자
                                   //i_rjrcpseq,             //???
                                   //i_rjordseq,             //???
                                   i_dqty,                   //일처방수량
                                   i_hosprat,                //병원가산율
                                   i_anethmm,                //마취시간(분)
                                   i_distill,                //용매구분
                                   i_teedno,                 //치식
                                   i_teedno2,                //치식2
                                   i_gyobuno,                //교부번호
                                   i_exceptcd,               //원외처방예외사유
                                   i_gubun,                  //
                                   i_pattype,                //환자유형
                                   i_typecd,                 //유형보조
                                   i_statcd,                 //통계분류
                                   i_largcd,                 //대분류
                                   i_middcd,                 //중분류
                                   i_methodcd,               //용법
                                   i_keeptype,               //연속검사
                                   i_incomdr,                //수익의
                                   i_matchcd,                //edicode
                                   i_drug_serial,            //제약회사
                                   i_teeuplt,                //치식
                                   i_teeuprt,                //
                                   i_teedwlt,                //
                                   i_teedwrt,                //
                                   i_teeupltb,               //치식(유치)
                                   i_teeuprtb,               //
                                   i_teedwltb,               //
                                   i_teedwrtb,               //                                   
                                   i_sutkflag,               //수탁여부
                                   i_readoutside,            //외부판독
                                   i_ordserial,              //order tab serial
                                   i_freeyn: string): Integer;      //freeyn
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoecalt ( '
                    + '       patno, '                                          //환자번호
                    + '       meddate, '                                        //진료일시
                    + '       rcpseq, '                                         //수납일련번호
                    + '       ordseqno, '                                       //처방일련번호
                    + '       addamt, '                                         //가산금액
                    + '       rcpdate, '                                        //수납일시
                    + '       meddept, '                                        //진료과
                    + '       meddr, '                                          //진료의
                    + '       accucd, '                                         //누적분류
                    + '       sugacode, '                                       //수가코드
                    + '       qty, '                                            //수량
                    + '       useday, '                                         //처방일수
                    + '       baddqty, '                                        //기본사용수량
                    + '       unitpri, '                                        //단가
                    + '       instype, '                                        //보험구분
                    + '       childtyp, '                                       //소아가산
                    + '       mednityp, '                                       //야간가산
                    + '       gijecode, '                                       //종별가산
                    + '       recdtype, '                                       //그룹,싱글,자동 구분
                    + '       rcpid, '                                          //수납자
                    + '       orddate, '                                        //처방일자
                    + '       serial, '                                         //접수일련번호
                    + '       dostype, '                                        //약구분,수술/마취구분
                    + '       seqno, '                                          //
                    + '       hosptype, '                                       //병원구분
                    + '       ordcode, '                                        //처방코드(child)
                    + '       count1, '                                         //횟수
                    + '       baddamt, '                                        //기본사용금액
                    + '       addqty, '                                         //가산수량
                    + '       dcamt, '                                          //감액
                    + '       maintype, '                                       //주부수술구분
                    + '       limitcd, '                                        //제한규정
                    + '       prestype, '                                       //조제료구분
                    + '       bdcode, '                                         //촬영부위
                    + '       execdate, '                                       //실시일자
                    + '       ordersrc, '                                       //처방장소 O:외래
                    + '       rejtyn, '                                         //취소여부
                    + '       ordtable, '                                       //처방테이블
                    + '       orderid, '                                        //처방자
                    + '       dqty, '                                           //일처방수량
                    + '       hosprat, '                                        //병원가산율
                    + '       anethmm, '                                        //마취시간(분)
                    + '       distill, '                                        //용매구분
                    + '       teedno, '                                         //치식
                    + '       teedno2, '                                        //치식2
                    + '       gyobuno, '                                        //교부번호
                    + '       exceptcd, '                                       //원외처방예외사유
                    + '       gubun, '                                          //
                    + '       pattype, '                                        //환자유형
                    + '       typecd, '                                         //유형보조
                    + '       statcd, '                                         //통계분류
                    + '       largcd, '                                         //대분류
                    + '       middcd, '                                         //중분류
                    + '       methodcd, '                                       //용법
                    + '       keeptype, '                                       //연속검사
                    + '       incomdr, '                                        //수익의
                    + '       matchcd, '                                        //edicode
                    + '       drug_serial, '                                    //제약회사
                    + '       teeuplt, '                                        //치식
                    + '       teeuprt, '                                        //
                    + '       teedwlt, '                                        //
                    + '       teedwrt, '                                        //
                    + '       teeupltb, '                                       //치식(유치)
                    + '       teeuprtb, '                                       //
                    + '       teedwltb, '                                       //
                    + '       teedwrtb, '                                       //
                    + '       sutkflag, '                                       //수탁여부
                    + '       readoutside, '                                    //외부판독
                    + '       ordserial, '                                      //order tab serial
                    + '       freeyn ) '                                        //무료처방
                    + 'values ( '
                    + '       :i_patno, '                                       //환자번호
                    + '       convert(datetime, :i_meddate), '                  //진료일시
                    + '       convert(numeric, :i_rcpseq), '                    //수납일련번호
                    + '       convert(numeric, :i_ordseqno), '                  //처방일련번호
                    + '       convert(numeric, :i_addamt), '                    //가산금액
                    + '       convert(datetime, :i_rcpdate), '                  //수납일시
                    + '       :i_meddept, '                                     //진료과
                    + '       :i_meddr, '                                       //진료의
                    + '       :i_accucd, '                                      //누적분류
                    + '       :i_sugacode, '                                    //수가코드
                    + '       convert(numeric, :i_qty), '                       //수량
                    + '       convert(numeric, :i_useday), '                    //처방일수
                    + '       convert(numeric, :i_baddqty), '                   //기본사용수량
                    + '       convert(numeric, :i_unitpri), '                   //단가
                    + '       :i_instype, '                                     //보험구분
                    + '       :i_childtyp, '                                    //소아가산
                    + '       :i_mednityp, '                                    //야간가산
                    + '       :i_gijecode, '                                    //종별가산
                    + '       :i_recdtype, '                                    //그룹,싱글,자동 구분
                    + '       :i_rcpid, '                                       //수납자
                    + '       convert(datetime, :i_orddate), '                  //처방일자
                    + '       convert(numeric, :i_serial), '                    //접수일련번호
                    + '       :i_dostype, '                                     //약구분,수술/마취구분
                    + '       convert(numeric, :i_seqno), '                     //
                    + '       :i_hosptype, '                                    //병원구분
                    + '       :i_ordcode, '                                     //처방코드(child)
                    + '       convert(numeric, :i_count1), '                    //횟수
                    + '       convert(numeric, :i_baddamt), '                   //기본사용금액
                    + '       convert(numeric, :i_addqty), '                    //가산수량
                    + '       convert(numeric, :i_dcamt), '                     //감액
                    + '       :i_maintype, '                                    //주부수술구분
                    + '       :i_limitcd, '                                     //제한규정
                    + '       :i_prestype, '                                    //조제료구분
                    + '       :i_bdcode, '                                      //촬영부위
                    + '       convert(datetime, :i_execdate), '                 //실시일자
                    + '       :i_ordersrc, '                                    //처방장소 O:외래
                    + '       :i_rejtyn, '                                      //취소여부
                    + '       :i_ordtable, '                                    //처방테이블
                    + '       :i_orderid, '                                     //처방자
                    + '       convert(numeric, :i_dqty), '                      //일처방수량
                    + '       convert(numeric, :i_hosprat), '                   //병원가산율
                    + '       convert(numeric, :i_anethmm), '                   //마취시간(분)
                    + '       :i_distill, '                                     //용매구분
                    + '       :i_teedno, '                                      //치식
                    + '       :i_teedno2, '                                     //치식2
                    + '       :i_gyobuno, '                                     //교부번호
                    + '       :i_exceptcd, '                                    //원외처방예외사유
                    + '       :i_gubun, '                                       //
                    + '       :i_pattype, '                                     //환자유형
                    + '       :i_typecd, '                                      //유형보조
                    + '       :i_statcd, '                                      //통계분류
                    + '       :i_largcd, '                                      //대분류
                    + '       :i_middcd, '                                      //중분류
                    + '       :i_methodcd, '                                    //용법
                    + '       :i_keeptype, '                                    //연속검사
                    + '       :i_incomdr, '                                     //수익의
                    + '       :i_matchcd, '                                     //edicode
                    + '       convert(numeric, :i_drug_serial), '               //제약회사
                    + '       :i_teeuplt, '                                     //치식
                    + '       :i_teeuprt, '                                     //
                    + '       :i_teedwlt, '                                     //
                    + '       :i_teedwrt, '                                     //
                    + '       :i_teeupltb, '                                    //치식(유치)
                    + '       :i_teeuprtb, '                                    //
                    + '       :i_teedwltb, '                                    //
                    + '       :i_teedwrtb, '                                    //
                    + '       :i_sutkflag, '                                    //수탁여부
                    + '       :i_readoutside, '                                 //외부판독
                    + '       convert(numeric, :i_ordserial), '                 //order tab serial
                    + '       :i_freeyn ) ');

              ParamByName('i_patno').AsString :=       i_patno;             
              ParamByName('i_meddate').AsString :=     i_meddate;    
              ParamByName('i_rcpseq').AsString :=      i_rcpseq;     
              ParamByName('i_ordseqno').AsString :=    i_ordseqno;   
              ParamByName('i_addamt').AsString :=      i_addamt;     
              ParamByName('i_rcpdate').AsString :=     i_rcpdate;    
              ParamByName('i_meddept').AsString :=     i_meddept;
              ParamByName('i_meddr').AsString :=       i_meddr;      
              ParamByName('i_accucd').AsString :=      i_accucd;     
              ParamByName('i_sugacode').AsString :=    i_sugacode;          
              ParamByName('i_qty').AsString :=         i_qty;        
              ParamByName('i_useday').AsString :=      i_useday;            
              ParamByName('i_baddqty').AsString :=     i_baddqty;    
              ParamByName('i_unitpri').AsString :=     i_unitpri;           
              ParamByName('i_instype').AsString :=     i_instype;           
              ParamByName('i_childtyp').AsString :=    i_childtyp;          
              ParamByName('i_mednityp').AsString :=    i_mednityp;          
              ParamByName('i_gijecode').AsString :=    i_gijecode;
              ParamByName('i_recdtype').AsString :=    i_recdtype;
              ParamByName('i_rcpid').AsString :=       i_rcpid;             
              ParamByName('i_orddate').AsString :=     i_orddate;           
              ParamByName('i_serial').AsString :=      i_serial;
              ParamByName('i_dostype').AsString :=     i_dostype;    
              ParamByName('i_seqno').AsString :=       i_seqno;             
              ParamByName('i_hosptype').AsString :=    i_hosptype;          
              ParamByName('i_ordcode').AsString :=     i_ordcode;           
              ParamByName('i_count1').AsString :=      i_count1;            
              ParamByName('i_baddamt').AsString :=     i_baddamt;           
              ParamByName('i_addqty').AsString :=      i_addqty;            
              ParamByName('i_dcamt').AsString :=       i_dcamt;             
              ParamByName('i_maintype').AsString :=    i_maintype;          
              ParamByName('i_limitcd').AsString :=     i_limitcd;
              ParamByName('i_prestype').AsString :=    i_prestype;          
              ParamByName('i_bdcode').AsString :=      i_bdcode;     
              ParamByName('i_execdate').AsString :=    i_execdate;          
              ParamByName('i_ordersrc').AsString :=    i_ordersrc;          
              ParamByName('i_rejtyn').AsString :=      i_rejtyn;            
              ParamByName('i_ordtable').AsString :=    i_ordtable;          
              ParamByName('i_orderid').AsString :=     i_orderid;           
              ParamByName('i_dqty').AsString :=        i_dqty;              
              ParamByName('i_hosprat').AsString :=     i_hosprat;           
              ParamByName('i_anethmm').AsString :=     i_anethmm;           
              ParamByName('i_distill').AsString :=     i_distill;
              ParamByName('i_teedno').AsString :=      i_teedno;            
              ParamByName('i_teedno2').AsString :=     i_teedno2;    
              ParamByName('i_gyobuno').AsString :=     i_gyobuno;    
              ParamByName('i_exceptcd').AsString :=    i_exceptcd;   
              ParamByName('i_gubun').AsString :=       i_gubun;      
              ParamByName('i_pattype').AsString :=     i_pattype;    
              ParamByName('i_typecd').AsString :=      i_typecd;     
              ParamByName('i_statcd').AsString :=      i_statcd;
              ParamByName('i_largcd').AsString :=      i_largcd;
              ParamByName('i_middcd').AsString :=      i_middcd;
              ParamByName('i_methodcd').AsString :=    i_methodcd;
              ParamByName('i_keeptype').AsString :=    i_keeptype;
              ParamByName('i_incomdr').AsString :=     i_incomdr;
              ParamByName('i_matchcd').AsString :=     i_matchcd;
              ParamByName('i_drug_serial').AsString := i_drug_serial;
              ParamByName('i_teeuplt').AsString :=     i_teeuplt;
              ParamByName('i_teeuprt').AsString :=     i_teeuprt;
              ParamByName('i_teedwlt').AsString :=     i_teedwlt;
              ParamByName('i_teedwrt').AsString :=     i_teedwrt;
              ParamByName('i_teeupltb').AsString :=    i_teeupltb;
              ParamByName('i_teeuprtb').AsString :=    i_teeuprtb;
              ParamByName('i_teedwltb').AsString :=    i_teedwltb;
              ParamByName('i_teedwrtb').AsString :=    i_teedwrtb;
              ParamByName('i_sutkflag').AsString :=    i_sutkflag;
              ParamByName('i_readoutside').AsString := i_readoutside;
              ParamByName('i_ordserial').AsString := i_ordserial;
              ParamByName('i_freeyn').AsString := i_freeyn;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_trs_acoepayt_ins_K002(i_patno,             //환자번호
                                   i_meddate,           //진료일시
                                   i_rcpseq,            //수납일련번호
                                   i_pattype,           //환자유형
                                   i_typecd,            //유형보조
                                   i_misuamt,           //미수금액
                                   i_misucd,            //미수사유
                                   i_hosptype,          //병원구분
                                   i_rcpdate,           //수납일시
                                   i_meddept,           //진료과
                                   i_meddr,             //진료의
                                   i_unioncd,           //조합기호
                                   i_totamt,            //진료비총액
                                   i_insamt,            //급여총액
                                   i_reqamt,            //보험자부담금
                                   i_inownamt,          //급여중본인부담금
                                   i_uniamt,            //비급여금액
                                   i_ownamt,            //본인부담총액
                                   i_custamt,           //거래처금액
                                   i_custcd,            //거래처코드
                                   i_custamt2,          //
                                   i_custcd2,           //
                                   i_jangamt,           //장애인기금???
                                   i_cardid,            //카드번호??? 사용여부
                                   i_dcamt,             //할인금액
                                   i_dccode,            //할인코드
                                   i_retcode,           //환불코드
                                   i_preamt,            //이미납부한금액
                                   i_rcpamt,            //영수금액
                                   i_dosno,             //투약번호
                                   i_changecd,          //유형변경사유
                                   i_rcptype,           //수납구분
                                   i_nightype,          //야간가산
                                   i_rcphmm,            //수납시간
                                   i_rcpid,             //수납자
                                   i_billno,            //영수증번호
                                   i_rejtdate,          //취소일시
                                   i_rejtid,            //취소자
                                   i_patsec,            //환자구분
                                   i_cardcd1,           //카드사
                                   i_cardid1,           //카드번호
                                   i_cardamt1,          //카드수납
                                   i_cardcd2,           //카드사
                                   i_cardid2,           //카드번호
                                   i_cardamt2,          //카드수납
                                   i_cashamt,           //현금영수증
                                   i_dccust,            //거래처할인
                                   i_overamt,           //본인부담초과금
                                   i_appr_no,           //승인번호
                                   i_halbu_term,        //할부기간
                                   i_misudccode,        //미수감액코드
                                   i_cashappr_no,       //현금영수증승인번호
                                   i_cashid,            //현금영수증승인자료
                                   i_cfhcdmdamt,        //건강생활유지비
                                   i_bankamt,           //통장수납
                                   i_bankcode: string): Integer;   //은행코드
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoepayt ( '
                    + '       patno, '                 //환자번호
                    + '       meddate, '               //진료일시
                    + '       rcpseq, '                //수납일련번호
                    + '       pattype, '               //환자유형
                    + '       typecd, '                //유형보조
                    + '       misuamt, '               //미수금액
                    + '       misucd, '                //미수사유
                    + '       hosptype, '              //병원구분
                    + '       rcpdate, '               //수납일시
                    + '       meddept, '               //진료과
                    + '       meddr, '                 //진료의
                    + '       unioncd, '               //조합기호
                    + '       totamt, '                //진료비총액
                    + '       insamt, '                //급여총액
                    + '       reqamt, '                //보험자부담금
                    + '       inownamt, '              //급여중본인부담금
                    + '       uniamt, '                //비급여금액
                    + '       ownamt, '                //본인부담총액
                    + '       custamt, '               //거래처금액
                    + '       custcd, '                //거래처코드
                    + '       custamt2, '              //
                    + '       custcd2, '               //
                    + '       jangamt, '               //장애인기금???
                    + '       cardid, '                //카드번호??? 사용여부
                    + '       dcamt, '                 //할인금액
                    + '       dccode, '                //할인코드
                    + '       retcode, '               //환불코드
                    + '       preamt, '                //이미납부한금액
                    + '       rcpamt, '                //영수금액
                    + '       dosno, '                 //투약번호
                    + '       changecd, '              //유형변경사유
                    + '       rcptype, '               //수납구분
                    + '       nightype, '              //야간가산
                    + '       rcphmm, '                //수납시간
                    + '       rcpid, '                 //수납자
                    + '       billno, '                //영수증번호
                    + '       rejtdate, '              //취소일시
                    + '       rejtid, '                //취소자
                    + '       patsec, '                //환자구분
                    + '       cardcd1, '               //카드사
                    + '       cardid1, '               //카드번호
                    + '       cardamt1, '              //카드수납
                    + '       cardcd2, '               //카드사
                    + '       cardid2, '               //카드번호
                    + '       cardamt2, '              //카드수납
                    + '       cashamt, '               //현금영수증
                    + '       dccust, '                //거래처할인
                    + '       overamt, '               //본인부담초과금
                    + '       appr_no, '               //승인번호
                    + '       halbu_term, '            //할부기간
                    + '       misudccode, '            //미수감액코드
                    + '       cashappr_no, '           //현금영수증승인번호
                    + '       cashid, '                //현금영수증승인자료
                    + '       cfhcdmdamt, '            //건강생활유지비
                    + '       bankamt, '               //통장수납
                    + '       bankid ) '               //은행코드
                    + 'values ( '
                    + '       :i_patno, '
                    + '       convert(datetime, :i_meddate), '
                    + '       convert(numeric, :i_rcpseq), '
                    + '       :i_pattype, '
                    + '       :i_typecd, '
                    + '       convert(numeric, :i_misuamt), '
                    + '       rtrim(:i_misucd), '
                    + '       :i_hosptype, '
                    + '       convert(datetime, :i_rcpdate), '
                    + '       :i_meddept, '
                    + '       :i_meddr, '
                    + '       rtrim(:i_unioncd), '
                    + '       convert(numeric, :i_totamt), '
                    + '       convert(numeric, :i_insamt), '
                    + '       convert(numeric, :i_reqamt), '
                    + '       convert(numeric, :i_inownamt), '
                    + '       convert(numeric, :i_uniamt), '
                    + '       convert(numeric, :i_ownamt), '
                    + '       convert(numeric, :i_custamt), '
                    + '       rtrim(:i_custcd), '
                    + '       convert(numeric, :i_custamt2), '
                    + '       rtrim(:i_custcd2), '
                    + '       convert(numeric, :i_jangamt), '
                    + '       rtrim(:i_cardid), '
                    + '       convert(numeric, :i_dcamt), '
                    + '       rtrim(:i_dccode), '
                    + '       rtrim(:i_retcode), '
                    + '       convert(numeric, :i_preamt), '
                    + '       convert(numeric, :i_rcpamt), '
                    + '       convert(numeric, :i_dosno), '
                    + '       rtrim(:i_changecd), '
                    + '       rtrim(:i_rcptype), '
                    + '       rtrim(:i_nightype), '
                    + '       :i_rcphmm, '
                    + '       :i_rcpid, '
                    + '       :i_billno, '
                    + '       convert(datetime, rtrim(:i_rejtdate)), '
                    + '       rtrim(:i_rejtid), '
                    + '       rtrim(:i_patsec), '
                    + '       :i_cardcd1, '
                    + '       :i_cardid1, '
                    + '       convert(numeric, :i_cardamt1), '
                    + '       :i_cardcd2, '
                    + '       :i_cardid2, '
                    + '       convert(numeric, :i_cardamt2), '
                    + '       convert(numeric, :i_cashamt), '
                    + '       rtrim(:i_dccust), '
                    + '       convert(numeric, :i_overamt), '
                    + '       :i_appr_no, '
                    + '       convert(numeric, :i_halbu_term), '
                    + '       rtrim(:i_misudccode), '
                    + '       :i_cashappr_no, '
                    + '       :i_cashid, '
                    + '       convert(numeric, :i_cfhcdmdamt), '
                    + '       convert(numeric, :i_bankamt), '
                    + '       rtrim(:i_bankcode) ) ' );

              ParamByName('i_patno').AsString :=       i_patno;
              ParamByName('i_meddate').AsString :=     i_meddate;
              ParamByName('i_rcpseq').AsString :=      i_rcpseq;
              ParamByName('i_pattype').AsString :=     i_pattype;
              ParamByName('i_typecd').AsString :=      i_typecd;
              ParamByName('i_misuamt').AsString :=     i_misuamt;
              ParamByName('i_misucd').AsString :=      i_misucd;
              ParamByName('i_hosptype').AsString :=    i_hosptype;
              ParamByName('i_rcpdate').AsString :=     i_rcpdate;
              ParamByName('i_meddept').AsString :=     i_meddept;
              ParamByName('i_meddr').AsString :=       i_meddr;
              ParamByName('i_unioncd').AsString :=     i_unioncd;
              ParamByName('i_totamt').AsString :=      i_totamt;
              ParamByName('i_insamt').AsString :=      i_insamt;
              ParamByName('i_reqamt').AsString :=      i_reqamt;
              ParamByName('i_inownamt').AsString :=    i_inownamt;
              ParamByName('i_uniamt').AsString :=      i_uniamt;
              ParamByName('i_ownamt').AsString :=      i_ownamt;
              ParamByName('i_custamt').AsString :=     i_custamt;
              ParamByName('i_custcd').AsString :=      i_custcd;
              ParamByName('i_custamt2').AsString :=    i_custamt2;
              ParamByName('i_custcd2').AsString :=     i_custcd2;
              ParamByName('i_jangamt').AsString :=     i_jangamt;
              ParamByName('i_cardid').AsString :=      i_cardid;
              ParamByName('i_dcamt').AsString :=       i_dcamt;
              ParamByName('i_dccode').AsString :=      i_dccode;
              ParamByName('i_retcode').AsString :=     i_retcode;
              ParamByName('i_preamt').AsString :=      i_preamt;
              ParamByName('i_rcpamt').AsString :=      i_rcpamt;
              ParamByName('i_dosno').AsString :=       i_dosno;
              ParamByName('i_changecd').AsString :=    i_changecd;
              ParamByName('i_rcptype').AsString :=     i_rcptype;
              ParamByName('i_nightype').AsString :=    i_nightype;
              ParamByName('i_rcphmm').AsString :=      i_rcphmm;
              ParamByName('i_rcpid').AsString :=       i_rcpid;
              ParamByName('i_billno').AsString :=      i_billno;
              ParamByName('i_rejtdate').AsString :=    i_rejtdate;
              ParamByName('i_rejtid').AsString :=      i_rejtid;
              ParamByName('i_patsec').AsString :=      i_patsec;
              ParamByName('i_cardcd1').AsString :=     i_cardcd1;
              ParamByName('i_cardid1').AsString :=     i_cardid1;
              ParamByName('i_cardamt1').AsString :=    i_cardamt1;
              ParamByName('i_cardcd2').AsString :=     i_cardcd2;
              ParamByName('i_cardid2').AsString :=     i_cardid2;
              ParamByName('i_cardamt2').AsString :=    i_cardamt2;
              ParamByName('i_cashamt').AsString :=     i_cashamt;
              ParamByName('i_dccust').AsString :=      i_dccust;
              ParamByName('i_overamt').AsString :=     i_overamt;
              ParamByName('i_appr_no').AsString :=     i_appr_no;
              ParamByName('i_halbu_term').AsString :=  i_halbu_term;
              ParamByName('i_misudccode').AsString :=  i_misudccode;
              ParamByName('i_cashappr_no').AsString := i_cashappr_no;
              ParamByName('i_cashid').AsString :=      i_cashid;
              ParamByName('i_cfhcdmdamt').AsString :=  i_cfhcdmdamt;
              ParamByName('i_bankamt').AsString :=     i_bankamt;
              ParamByName('i_bankcode').AsString :=    i_bankcode;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_trs_acoeitmt_svr_K003(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_meddept: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoeitmt ( '
                    + '      patno, '
                    + '      meddate, '
                    + '      rcpseq, '
                    + '      accucd, '
                    + '      insamt, '
                    + '      uniamt, '
                    + '      spcamt, '
                    + '      hosptype, '
                    + '      meddept, '
                    + '      requniamt ) '
                    + 'select patno, '
                    + '       meddate, '
                    + '       rcpseq, '
                    + '       accucd, '
                    + '       sum(case instype when ''1'' then addamt '   //급여
                    + '                        when ''3'' then addamt '   //원외급여
                    + '                        else 0 '                   //나머지는 비급여(보험100도 비급여)
                    + '           end) insamt, '
                    + '       sum(case instype when ''1'' then 0 '
                    + '                        when ''3'' then 0 '
                    + '                        else addamt '
                    + '           end) uniamt, '
                    + '       0 spcamt, '
                    + '       hosptype, '
                    + '       meddept, '
                    + '       0 requniamt '
                    + 'from acoecalt '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and rcpseq = convert(numeric, :i_rcpseq) '
                    + '  and meddept = :i_meddept '
                    + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' '
                    + 'group by patno, meddate, rcpseq, accucd, hosptype, meddept '
                    + 'order by patno, meddate, rcpseq ');

              ParamByName('i_patno').AsString :=   i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              ParamByName('i_rcpseq').AsString :=  i_rcpseq;
              ParamByName('i_meddept').AsString := i_meddept;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_trs_mdoorder_upd_K004(i_tablename,
                                   i_patno,
                                   i_meddate,
                                   i_meddept,
                                   i_orddate,
                                   i_ordseqno,
                                   i_rcptype,
                                   i_rcpseq: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('update ' + i_tablename + ' '
                    + 'set rcptype = rtrim(:i_rcptype), '
                    + '    rcpseq = convert(numeric, rtrim(:i_rcpseq)) '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and meddept = :i_meddept '
                    + '  and orddate = convert(datetime, :i_orddate) '
                    + '  and ordseqno = convert(numeric, :i_ordseqno) ');

              ParamByName('i_patno').AsString    := i_patno;
              ParamByName('i_meddate').AsString  := i_meddate;
              ParamByName('i_meddept').AsString  := i_meddept;
              ParamByName('i_orddate').AsString  := i_orddate;
              ParamByName('i_ordseqno').AsString := i_ordseqno;
              ParamByName('i_rcptype').AsString  := i_rcptype;
              ParamByName('i_rcpseq').AsString   := i_rcpseq;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_trs_apoejubt_upd_K005(i_patno,
                                   i_meddate,
                                   i_meddept,
                                   i_rcpyn: string): Integer;
begin                                   
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('update apoejubt '
                    + 'set rcpyn = rtrim(:i_rcpyn) '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and meddept = :i_meddept '
                    + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');           //취소된 자료가 아닌 자료만

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              ParamByName('i_meddept').AsString := i_meddept;              
              ParamByName('i_rcpyn').AsString   := i_rcpyn;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_capattdt_qry_K006(i_pattype,
                                   i_typecd,
                                   i_fromdate,
                                   i_inout: string;
                                   var va_accucd,
                                       va_charge: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select accucd, '
                + '       charge '
                + 'from capattdt '
                + 'where pattype = :i_pattype '
                + '  and typecd = :i_typecd '
                + '  and fromdate = convert(datetime, :i_fromdate) '
                + '  and in_out = :i_inout '
                + 'order by accucd ');

          ParamByName('i_pattype').Value  := i_pattype;
          ParamByName('i_typecd').Value   := i_typecd;
          ParamByName('i_fromdate').Value := i_fromdate;
          ParamByName('i_inout').Value    := i_inout;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 va_accucd := VarArrayCreate([0, result-1], varVariant);
                 va_charge := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     va_accucd[i]	:= Fields[0].AsString;
                     va_charge[i]	:= Fields[1].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_dta_mdodgijt_qry_K007(i_patno,
                                   i_meddate: string;
                                   var va_incnt,
                                       va_outcnt: Integer): Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select sum( case instat when ''1'' then 1 '
                + '                        when ''2'' then 1 '
                + '                        when ''3'' then 1 '
                + '                        else 0 '
                + '            end ), '
                + '       sum( case instat when ''4'' then 1 '
                + '                        when ''5'' then 1 '
                + '                        when ''6'' then 1 '
                + '                        else 0 '
                + '            end ) '
                + 'from mdodgijt '
                + 'where patno = :i_patno '
                + '  and meddate >= convert(datetime, :i_fromdate) '
                + '  and meddate <= convert(datetime, :i_todate) '
                + '  and isnull(rtrim(rtnyn), ''N'') = ''N'' '                  //반납된 자료가 아니고
                + '  and sugagrp = ''DG1'' ');                                  //주사가 아닌 약만

          ParamByName('i_patno').Value    := i_patno;
          ParamByName('i_fromdate').Value := Copy(i_meddate, 1, 10) + ' 00:00:00';
          ParamByName('i_todate').Value   := Copy(i_meddate, 1, 10) + ' 23:59:59';

          try try
              Open();
              result := RecordCount;

              va_incnt  := 0;
              va_outcnt := 0;

              if result >= 1 then begin
                 va_incnt	 := Fields[0].AsInteger;
                 va_outcnt := Fields[1].AsInteger;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_dta_acuncmst_ins_K008(i_patno,
                                   i_meddate,
                                   i_mgrseqno,
                                   i_hosptype,
                                   i_misuamt,
                                   i_owflag,
                                   i_typecd,
                                   i_uncdate,
                                   i_misucd,
                                   i_workid,
                                   i_pattype,
                                   i_rcpseq,
                                   i_meddept: string): Integer;
begin                                   
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acuncmst ( '
                    + '       patno, '
                    + '       meddate, '
                    + '       mgrseqno, '
                    + '       hosptype, '
                    + '       misuamt, '
                    + '       owflag, '
                    + '       typecd, '
                    + '       rcpamt, '                
                    + '       jubtgubn, '              
                    + '       rejtyn, '                
                    + '       cardamt1, '              
                    + '       cardamt2, '
                    + '       uncdate, '
                    + '       misucd, '
                    + '       workdate, '
                    + '       workid, '
                    + '       pattype, '
                    + '       rcpseq, '
                    + '       meddept ) '
                    + 'values ( '
                    + '       :i_patno, '
                    + '       convert(datetime, :i_meddate), '
                    + '       :i_mgrseqno, '
                    + '       :i_hosptype, '
                    + '       convert(numeric, :i_misuamt), '
                    + '       :i_owflag, '
                    + '       :i_typecd, '
                    + '       0, '                                 //rcpamt
                    + '       ''N'', '                             //jubtgubn
                    + '       '''', '                              //rejtyn
                    + '       0, '                                 //cardamt1
                    + '       0, '                                 //cardamt2
                    + '       convert(datetime, :i_uncdate), '
                    + '       :i_misucd, '
                    + '       getdate(), '
                    + '       :i_workid, '
                    + '       :i_pattype, '
                    + '       convert(numeric, :i_rcpseq), '
                    + '       :i_meddept ) ');

              ParamByName('i_patno').AsString    := i_patno;
              ParamByName('i_meddate').AsString  := i_meddate;
              ParamByName('i_mgrseqno').AsString := i_mgrseqno;

              ParamByName('i_hosptype').AsString := i_hosptype;
              ParamByName('i_misuamt').AsString  := i_misuamt;
              ParamByName('i_owflag').AsString   := i_owflag;
              ParamByName('i_typecd').AsString   := i_typecd;
              ParamByName('i_uncdate').AsString  := i_uncdate;
              ParamByName('i_misucd').AsString   := i_misucd;
              ParamByName('i_workid').AsString   := i_workid;
              ParamByName('i_pattype').AsString  := i_pattype;
              ParamByName('i_rcpseq').AsString   := i_rcpseq;
              ParamByName('i_meddept').AsString  := i_meddept;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acoecalt_neg_K009(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_newrcpseq,
                                   i_userid: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoecalt ( '
                    + '       patno, '                                          //환자번호
                    + '       meddate, '                                        //진료일시
                    + '       rcpseq, '                                         //수납일련번호
                    + '       ordseqno, '                                       //처방일련번호
                    + '       addamt, '                                         //가산금액
                    + '       rcpdate, '                                        //수납일시
                    + '       meddept, '                                        //진료과
                    + '       meddr, '                                          //진료의
                    + '       accucd, '                                         //누적분류
                    + '       sugacode, '                                       //수가코드
                    + '       qty, '                                            //수량
                    + '       useday, '                                         //처방일수
                    + '       baddqty, '                                        //기본사용수량
                    + '       unitpri, '                                        //단가
                    + '       instype, '                                        //보험구분
                    + '       childtyp, '                                       //소아가산
                    + '       mednityp, '                                       //야간가산
                    + '       gijecode, '                                       //종별가산
                    + '       recdtype, '                                       //그룹,싱글,자동 구분
                    + '       rcpid, '                                          //수납자
                    + '       orddate, '                                        //처방일자
                    + '       serial, '                                         //접수일련번호
                    + '       dostype, '                                        //약구분,수술/마취구분
                    + '       seqno, '                                          //
                    + '       hosptype, '                                       //병원구분
                    + '       ordcode, '                                        //처방코드(child)
                    + '       count1, '                                         //횟수
                    + '       baddamt, '                                        //기본사용금액
                    + '       addqty, '                                         //가산수량
                    + '       dcamt, '                                          //감액
                    + '       maintype, '                                       //주부수술구분
                    + '       limitcd, '                                        //제한규정
                    + '       prestype, '                                       //조제료구분
                    + '       bdcode, '                                         //촬영부위
                    + '       execdate, '                                       //실시일자
                    + '       ordersrc, '                                       //처방장소 O:외래
                    + '       rejtyn, '                                         //취소여부
                    + '       ordtable, '                                       //처방테이블
                    + '       orderid, '                                        //처방자
                    + '       rjrcpseq, '                                       //처방취소 rcpseq
                    + '       dqty, '                                           //일처방수량
                    + '       hosprat, '                                        //병원가산율
                    + '       anethmm, '                                        //마취시간(분)
                    + '       distill, '                                        //용매구분
                    + '       teedno, '                                         //치식
                    + '       teedno2, '                                        //치식2
                    + '       gyobuno, '                                        //교부번호
                    + '       exceptcd, '                                       //원외처방예외사유
                    + '       gubun, '                                          //
                    + '       pattype, '                                        //환자유형
                    + '       typecd, '                                         //유형보조
                    + '       statcd, '                                         //통계분류
                    + '       largcd, '                                         //대분류
                    + '       middcd, '                                         //중분류
                    + '       methodcd, '                                       //용법
                    + '       keeptype, '                                       //연속검사
                    + '       incomdr, '                                        //수익의
                    + '       matchcd, '                                        //edicode
                    + '       drug_serial, '                                    //제약회사
                    + '       teeuplt, '                                        //치식
                    + '       teeuprt, '                                        //
                    + '       teedwlt, '                                        //
                    + '       teedwrt, '                                        //
                    + '       teeupltb, '                                       //치식(유치)
                    + '       teeuprtb, '                                       //
                    + '       teedwltb, '                                       //
                    + '       teedwrtb, '                                       //
                    + '       sutkflag, '                                       //수탁여부
                    + '       readoutside, '                                    //외부판독
                    + '       ordserial ) '                                     //order tab serial
                    + 'select '
                    + '       patno, '                                          //환자번호
                    + '       meddate, '                                        //진료일시
                    + '       convert(numeric, :i_newrcpseq), '                 //수납일련번호
                    + '       ordseqno, '                                       //처방일련번호
                    + '       addamt*-1, '                                      //가산금액
                    + '       rcpdate, '                                        //수납일시
                    + '       meddept, '                                        //진료과
                    + '       meddr, '                                          //진료의
                    + '       accucd, '                                         //누적분류
                    + '       sugacode, '                                       //수가코드
                    + '       qty*-1, '                                         //수량
                    + '       useday*-1, '                                      //처방일수
                    + '       baddqty*-1, '                                     //기본사용수량
                    + '       unitpri*-1, '                                     //단가
                    + '       instype, '                                        //보험구분
                    + '       childtyp, '                                       //소아가산
                    + '       mednityp, '                                       //야간가산
                    + '       gijecode, '                                       //종별가산
                    + '       recdtype, '                                       //그룹,싱글,자동 구분
                    + '       :i_userid, '                                      //수납자
                    + '       orddate, '                                        //처방일자
                    + '       serial, '                                         //접수일련번호
                    + '       dostype, '                                        //약구분,수술/마취구분
                    + '       seqno, '                                          //
                    + '       hosptype, '                                       //병원구분
                    + '       ordcode, '                                        //처방코드(child)
                    + '       count1*-1, '                                      //횟수
                    + '       baddamt*-1, '                                     //기본사용금액
                    + '       addqty*-1, '                                      //가산수량
                    + '       dcamt*-1, '                                       //감액
                    + '       maintype, '                                       //주부수술구분
                    + '       limitcd, '                                        //제한규정
                    + '       prestype, '                                       //조제료구분
                    + '       bdcode, '                                         //촬영부위
                    + '       execdate, '                                       //실시일자
                    + '       ordersrc, '                                       //처방장소 O:외래
                    + '       ''Y'', '                                          //취소여부
                    + '       ordtable, '                                       //처방테이블
                    + '       orderid, '                                        //처방자
                    + '       rcpseq, '                                         //original rcpseq
                    + '       dqty*-1, '                                        //일처방수량
                    + '       hosprat, '                                        //병원가산율
                    + '       anethmm, '                                        //마취시간(분)
                    + '       distill, '                                        //용매구분
                    + '       teedno, '                                         //치식
                    + '       teedno2, '                                        //치식2
                    + '       gyobuno, '                                        //교부번호
                    + '       exceptcd, '                                       //원외처방예외사유
                    + '       gubun, '                                          //
                    + '       pattype, '                                        //환자유형
                    + '       typecd, '                                         //유형보조
                    + '       statcd, '                                         //통계분류
                    + '       largcd, '                                         //대분류
                    + '       middcd, '                                         //중분류
                    + '       methodcd, '                                       //용법
                    + '       keeptype, '                                       //연속검사
                    + '       incomdr, '                                        //수익의
                    + '       matchcd, '                                        //edicode
                    + '       drug_serial, '                                    //제약회사
                    + '       teeuplt, '                                        //치식
                    + '       teeuprt, '                                        //
                    + '       teedwlt, '                                        //
                    + '       teedwrt, '                                        //
                    + '       teeupltb, '                                       //치식(유치)
                    + '       teeuprtb, '                                       //
                    + '       teedwltb, '                                       //
                    + '       teedwrtb, '                                       //
                    + '       sutkflag, '                                       //수탁여부
                    + '       readoutside, '                                    //외부판독
                    + '       ordserial '                                       //order tab serial
                    + 'from acoecalt '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' '
                    + '  and rcpseq = convert(numeric, :i_rcpseq) ');


              ParamByName('i_patno').AsString     := i_patno;
              ParamByName('i_meddate').AsString   := i_meddate;
              ParamByName('i_rcpseq').AsString    := i_rcpseq;
              ParamByName('i_newrcpseq').AsString := i_newrcpseq;
              ParamByName('i_userid').AsString    := i_userid;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acoeitmt_neg_K010(i_patno,
                                   i_meddate,
                                   i_meddept,
                                   i_rcpseq,
                                   i_newrcpseq: string): Integer;
begin
     {
     with DM.Query1 do begin
          Active := False;
          SQL.Clear;
          SQL.Add('delete from acoeitmt '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) ');

          ParamByName('i_patno').AsString     := i_patno;
          ParamByName('i_meddate').AsString   := i_meddate;

          try
             ExecSQL;
          except;
                 Result := -1;
          end;

          
          //-------------------------------------
          //cale를 기준으로 itmt 생성
          //-------------------------------------
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoeitmt ( '
                    + '      patno, '
                    + '      meddate, '
                    + '      rcpseq, '
                    + '      accucd, '
                    + '      insamt, '
                    + '      uniamt, '
                    + '      spcamt, '
                    + '      hosptype, '
                    + '      meddept, '
                    + '      requniamt ) '
                    + 'select patno, '
                    + '       meddate, '
                    + '       rcpseq, '
                    + '       accucd, '
                    + '       sum(case instype when ''1'' then addamt '   //급여
                    + '                        when ''3'' then addamt '   //원외급여
                    + '                        else 0 '                   //나머지는 비급여(보험100도 비급여)
                    + '           end) insamt, '
                    + '       sum(case instype when ''1'' then 0 '
                    + '                        when ''3'' then 0 '
                    + '                        else addamt '
                    + '           end) uniamt, '
                    + '       0 spcamt, '
                    + '       hosptype, '
                    + '       meddept, '
                    + '       0 requniamt '
                    + 'from acoecalt '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and rcpseq = convert(numeric, :i_rcpseq) '
                    + '  and meddept = :i_meddept '
                    + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' '
                    + 'group by patno, meddate, rcpseq, accucd, hosptype, meddept '
                    + 'order by patno, meddate, rcpseq ');

              ParamByName('i_patno').AsString :=   i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              ParamByName('i_rcpseq').AsString :=  i_rcpseq;
              ParamByName('i_meddept').AsString := i_meddept;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
     }


     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoeitmt ( '
                    + '      patno, '
                    + '      meddate, '
                    + '      rcpseq, '
                    + '      accucd, '
                    + '      insamt, '
                    + '      uniamt, '
                    + '      spcamt, '
                    + '      hosptype, '
                    + '      meddept, '
                    + '      requniamt ) '
                    + 'select '
                    + '      patno, '
                    + '      meddate, '
                    + '      convert(numeric, :i_newrcpseq), '
                    + '      accucd, '
                    + '      insamt*-1, '
                    + '      uniamt*-1, '
                    + '      spcamt*-1, '
                    + '      hosptype, '
                    + '      meddept, '
                    + '      requniamt*-1 '
                    + 'from acoeitmt '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and rcpseq = convert(numeric, :i_rcpseq) ');


              ParamByName('i_patno').AsString     := i_patno;
              ParamByName('i_meddate').AsString   := i_meddate;
              ParamByName('i_rcpseq').AsString    := i_rcpseq;
              ParamByName('i_newrcpseq').AsString := i_newrcpseq;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;   
end;

function apo_dta_acoepayt_neg_K011(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_newrcpseq,
                                   i_userid,
                                   i_retcode: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acoepayt ( '
                    + '       patno, '                                          //환자번호
                    + '       meddate, '                                        //진료일시
                    + '       rcpseq, '                                         //수납일련번호
                    + '       pattype, '                                        //환자유형
                    + '       typecd, '                                         //유형보조
                    + '       misuamt, '                                        //미수금액
                    + '       misucd, '                                         //미수사유
                    + '       hosptype, '                                       //병원구분
                    + '       rcpdate, '                                        //수납일시
                    + '       meddept, '                                        //진료과
                    + '       meddr, '                                          //진료의
                    + '       unioncd, '                                        //조합기호
                    + '       totamt, '                                         //진료비총액
                    + '       insamt, '                                         //급여총액
                    + '       reqamt, '                                         //보험자부담금
                    + '       inownamt, '                                       //급여중본인부담금
                    + '       uniamt, '                                         //비급여금액
                    + '       ownamt, '                                         //본인부담총액
                    + '       custamt, '                                        //거래처금액
                    + '       custcd, '                                         //거래처코드
                    + '       custamt2, '                                       //
                    + '       custcd2, '                                        //
                    + '       jangamt, '                                        //장애인기금???
                    + '       cardid, '                                         //카드번호??? 사용여부
                    + '       dcamt, '                                          //할인금액
                    + '       dccode, '                                         //할인코드
                    + '       retcode, '                                        //환불코드
                    + '       preamt, '                                         //이미납부한금액
                    + '       rcpamt, '                                         //영수금액
                    + '       dosno, '                                          //투약번호
                    + '       changecd, '                                       //유형변경사유
                    + '       rcptype, '                                        //수납구분
                    + '       nightype, '                                       //야간가산
                    + '       rcphmm, '                                         //수납시간
                    + '       rcpid, '                                          //수납자
                    + '       billno, '                                         //영수증번호
                    + '       rejtdate, '                                       //취소일시
                    + '       rejtid, '                                         //취소자
                    + '       patsec, '                                         //환자구분
                    + '       cardcd1, '                                        //카드사
                    + '       cardid1, '                                        //카드번호
                    + '       cardamt1, '                                       //카드수납
                    + '       cardcd2, '                                        //카드사
                    + '       cardid2, '                                        //카드번호
                    + '       cardamt2, '                                       //카드수납
                    + '       cashamt, '                                        //현금영수증
                    + '       dccust, '                                         //거래처할인
                    + '       overamt, '                                        //본인부담초과금
                    + '       appr_no, '                                        //승인번호
                    + '       halbu_term, '                                     //할부기간
                    + '       misudccode, '                                     //미수감액코드
                    + '       cashappr_no, '                                    //현금영수증승인번호
                    + '       cashid, '                                         //현금영수증승인자료
                    + '       cfhcdmdamt, '                                     //건강생활유지비
                    + '       bankamt,  '                                       //은행수납
                    + '       bankid ) '                                        //은행사
                    + 'select '
                    + '       patno, '                                          //환자번호
                    + '       meddate, '                                        //진료일시
                    + '       convert(numeric, :i_newrcpseq), '                 //수납일련번호
                    + '       pattype, '                                        //환자유형
                    + '       typecd, '                                         //유형보조
                    + '       misuamt*-1, '                                     //미수금액
                    + '       misucd, '                                         //미수사유
                    + '       hosptype, '                                       //병원구분
                    + '       rcpdate, '                                        //수납일시
                    + '       meddept, '                                        //진료과
                    + '       meddr, '                                          //진료의
                    + '       unioncd, '                                        //조합기호
                    + '       totamt*-1, '                                      //진료비총액
                    + '       insamt*-1, '                                      //급여총액
                    + '       reqamt*-1, '                                      //보험자부담금
                    + '       inownamt*-1, '                                    //급여중본인부담금
                    + '       uniamt*-1, '                                      //비급여금액
                    + '       ownamt*-1, '                                      //본인부담총액
                    + '       custamt*-1, '                                     //거래처금액
                    + '       custcd, '                                         //거래처코드
                    + '       custamt2*-1, '                                    //
                    + '       custcd2, '                                        //
                    + '       jangamt*-1, '                                     //장애인기금???
                    + '       cardid, '                                         //카드번호??? 사용여부
                    + '       dcamt*-1, '                                       //할인금액
                    + '       dccode, '                                         //할인코드
                    + '       :i_retcode, '                                     //환불코드            *****
                    + '       preamt*-1, '                                      //이미납부한금액
                    + '       rcpamt*-1, '                                      //영수금액
                    + '       dosno, '                                          //투약번호
                    + '       changecd, '                                       //유형변경사유
                    + '       rcptype, '                                        //수납구분
                    + '       nightype, '                                       //야간가산
                    + '       rcphmm, '                                         //수납시간
                    + '       rcpid, '                                          //수납자
                    + '       billno, '                                         //영수증번호
                    + '       getdate(), '                                      //취소일시
                    + '       :i_userid, '                                      //취소자
                    + '       patsec, '                                         //환자구분
                    + '       cardcd1, '                                        //카드사
                    + '       cardid1, '                                        //카드번호
                    + '       cardamt1*-1, '                                    //카드수납
                    + '       cardcd2, '                                        //카드사
                    + '       cardid2, '                                        //카드번호
                    + '       cardamt2*-1, '                                    //카드수납
                    + '       cashamt*-1, '                                     //현금영수증
                    + '       dccust, '                                         //거래처할인
                    + '       overamt*-1, '                                     //본인부담초과금
                    + '       appr_no, '                                        //승인번호
                    + '       halbu_term, '                                     //할부기간
                    + '       misudccode, '                                     //미수감액코드
                    + '       cashappr_no, '                                    //현금영수증승인번호
                    + '       cashid, '                                         //현금영수증승인자료
                    + '       cfhcdmdamt*-1, '                                  //건강생활유지비
                    + '       bankamt*-1, '                                     //은행수납
                    + '       bankid '                                          //은행코드
                    + 'from acoepayt '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and rtrim(rejtid) is null ' 
                    + '  and rcpseq = convert(numeric, :i_rcpseq) ');


              ParamByName('i_patno').AsString     := i_patno;
              ParamByName('i_meddate').AsString   := i_meddate;
              ParamByName('i_rcpseq').AsString    := i_rcpseq;
              ParamByName('i_newrcpseq').AsString := i_newrcpseq;
              ParamByName('i_retcode').AsString   := i_retcode;
              ParamByName('i_userid').AsString    := i_userid;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acoepayt_upd_K014(i_patno,
                                   i_meddate,
                                   i_rcpseq,
                                   i_rcpid,
                                   i_retcode: string): Integer;
begin                                   
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('update acoepayt '
                    + 'set retcode = :i_retcode, '
                    + '    rejtdate = getdate(), '
                    + '    rejtid = :i_rcpid, '
                    + '    rcpid = :i_rcpid '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) '
                    + '  and rcpseq = convert(numeric, :i_rcpseq) ');

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              ParamByName('i_rcpseq').AsString  := i_rcpseq;
              ParamByName('i_retcode').AsString := i_retcode;
              ParamByName('i_rcpid').AsString   := i_rcpid;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acoecalt_upd_K012(i_patno,
                                   i_meddate,
                                   i_rcpseq: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('update acoecalt '
                    + 'set rejtyn = ''Y'' '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) ' 
                    + '  and rcpseq = convert(numeric, :i_rcpseq) ');

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              ParamByName('i_rcpseq').AsString  := i_rcpseq;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_ordertbl_upd_K015(i_patno,
                                   i_meddate,
                                   i_rcpseq: string): Integer;
begin
     with DM.Query1 do begin
          try try
              //-----------------------------
              //mdodgijt
              //-----------------------------
              Active := False;
              SQL.Clear;
              SQL.Add('update mdodgijt '
                    + 'set rcpseq = null, rcptype = null '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) ');
                    //+ '  and rcpseq = convert(numeric, :i_rcpseq) ');

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              //ParamByName('i_rcpseq').AsString  := i_rcpseq;

              ExecSQL;
              Active := False;


              //-----------------------------
              //mdoexamt
              //-----------------------------
              Active := False;
              SQL.Clear;
              SQL.Add('update mdoexamt '
                    + 'set rcpseq = null, rcptype = null '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) ');
                    //+ '  and rcpseq = convert(numeric, :i_rcpseq) ');

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              //ParamByName('i_rcpseq').AsString  := i_rcpseq;

              ExecSQL;
              Active := False;


              //-----------------------------
              //mdotrett
              //-----------------------------
              Active := False;
              SQL.Clear;
              SQL.Add('update mdotrett '
                    + 'set rcpseq = null, rcptype = null '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) ');
                    //+ '  and rcpseq = convert(numeric, :i_rcpseq) ');

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              //ParamByName('i_rcpseq').AsString  := i_rcpseq;

              ExecSQL;
              Active := False;


              //-----------------------------
              //mdoopant
              //-----------------------------
              Active := False;
              SQL.Clear;
              SQL.Add('update mdoopant '
                    + 'set rcpseq = null, rcptype = null '
                    + 'where patno = :i_patno '
                    + '  and meddate = convert(datetime, :i_meddate) ');
                    //+ '  and rcpseq = convert(numeric, :i_rcpseq) ');

              ParamByName('i_patno').AsString   := i_patno;
              ParamByName('i_meddate').AsString := i_meddate;
              //ParamByName('i_rcpseq').AsString  := i_rcpseq;

              ExecSQL;
              Active := False;
              

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acoecalt_qry_K016(i_patno,
                                   i_meddate,
                                   i_rcpseq: string;
                                   var va_ordtable,
                                       va_seqno,
                                       va_sugacode: Variant): Integer;
var
   i: Integer;                                       
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select ordtable, seqno, sugacode '
                + 'from acoecalt '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) '
                + '  and rcpseq = convert(numeric, :i_rcpseq) '
                + '  and recdtype in (''S'', ''G'') ');

          ParamByName('i_patno').Value   := i_patno;
          ParamByName('i_meddate').Value := i_meddate;
          ParamByName('i_rcpseq').Value  := i_rcpseq;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 va_ordtable := VarArrayCreate([0, result-1], varVariant);
                 va_seqno    := VarArrayCreate([0, result-1], varVariant);
                 va_sugacode := VarArrayCreate([0, result-1], varVariant);
                 
                 for i := 0 to result - 1 do begin
                     va_ordtable[i]	:= Fields[0].AsString;
                     va_seqno[i]	:= Fields[1].AsString;
                     va_sugacode[i]	:= Fields[2].AsString;
                     
                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_dta_mdorejtt_upd_K017(i_patno,
                                   i_procdate,
                                   i_srno2,
                                   i_sugacode,
                                   i_tablename: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('update ' + i_tablename + ' '
                    + 'set returnyn = ''Y'' '
                    + 'where patno = :i_patno '
                    + '  and procdate = convert(datetime, :i_procdate) '
                    + '  and srno2 = convert(numeric, :i_srno2) ' );

              if i_tablename = 'sdorejtt' then
                 SQL.Add('  and drugcode = :i_sugacode ')
              else
                  SQL.Add('  and sugacode = :i_sugacode ');

              ParamByName('i_patno').AsString    := i_patno;
              ParamByName('i_procdate').AsString := i_procdate;
              ParamByName('i_srno2').AsString    := i_srno2;
              ParamByName('i_sugacode').AsString := i_sugacode;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acungmst_ins_K018(i_patno,
                                   i_meddate,
                                   i_mgrseqno,
                                   i_hosptype,
                                   i_misuamt,
                                   i_owflag,
                                   i_typecd,
                                   i_uncdate,
                                   i_misucd,
                                   i_workid,
                                   i_pattype,
                                   i_custcd,
                                   i_rcpseq,
                                   i_meddept: string): Integer;
begin                                   
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acungmst ( '
                    + '       patno, '
                    + '       meddate, '
                    + '       mgrseqno, '
                    + '       hosptype, '
                    + '       misuamt, '
                    + '       owflag, '
                    + '       typecd, '
                    + '       rcpamt, '
                    + '       repaycd, '
                    + '       jubtgubn, '
                    + '       rejtyn, '
                    + '       uncdate, '
                    + '       misucd, '
                    + '       assurtid, '
                    + '       workdate, '
                    + '       workid, '
                    + '       pattype, '
                    + '       rmgrseqno, '
                    + '       cardamt1, '
                    + '       cardamt2, '
                    + '       custcd, '
                    + '       spcmisuamt, '
                    + '       spcmmisuamt, '
                    + '       rcpseq, '
                    + '       meddept ) '
                    + 'values ( '
                    + '       :i_patno, '
                    + '       convert(datetime, :i_meddate), '
                    + '       :i_mgrseqno, '
                    + '       :i_hosptype, '
                    + '       convert(numeric, :i_misuamt), '
                    + '       :i_owflag, '
                    + '       :i_typecd, '
                    + '       0, '                                 //rcpamt
                    + '       '''', '                              //repaycd
                    + '       ''N'', '                             //jubtgubn
                    + '       rtrim(''''), '                       //rejtyn - null
                    + '       convert(datetime, :i_uncdate), '
                    + '       :i_misucd, '
                    + '       ''**'', '
                    + '       getdate(), '                         //workdate
                    + '       :i_workid, '
                    + '       :i_pattype, '
                    + '       '''', '                              //rmgreseqno
                    + '       0, '                                 //cardamt1
                    + '       0, '                                 //cardamt2
                    + '       :i_custcd, '
                    + '       0, '
                    + '       0, '
                    + '       convert(numeric, :i_rcpseq), '
                    + '       :i_meddept ) ');

              ParamByName('i_patno').AsString    := i_patno;
              ParamByName('i_meddate').AsString  := i_meddate;
              ParamByName('i_mgrseqno').AsString := i_mgrseqno;
              ParamByName('i_hosptype').AsString := i_hosptype;
              ParamByName('i_misuamt').AsString  := i_misuamt;
              ParamByName('i_owflag').AsString   := i_owflag;
              ParamByName('i_typecd').AsString   := i_typecd;
              ParamByName('i_uncdate').AsString  := i_uncdate;
              ParamByName('i_misucd').AsString   := i_misucd;
              ParamByName('i_workid').AsString   := i_workid;
              ParamByName('i_pattype').AsString  := i_pattype;
              ParamByName('i_custcd').AsString   := i_custcd;
              ParamByName('i_rcpseq').AsString   := i_rcpseq;
              ParamByName('i_meddept').AsString  := i_meddept;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_cadispct_qry_K019(i_dccode,
                                   i_meddate: string;
                                   var va_InsDcRate,
                                       va_UniDcRate: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select dcjrat, dcjrat3 '
                + 'from cadispct '
                + 'where dccode = :i_dccode '
                + '  and fromdate <= convert(datetime, :i_meddate) '
                + '  and todate >= convert(datetime, :i_meddate) ');

          ParamByName('i_dccode').Value  := i_dccode;
          ParamByName('i_meddate').Value := i_meddate;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 va_InsDcRate := VarArrayCreate([0, result-1], varVariant);
                 va_UniDcRate := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     va_InsDcRate[i] := Fields[0].AsString;
                     va_UniDcRate[i] := Fields[1].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_dta_apoejubt_qry_K020(i_patno,
                                   i_meddate: string;
                                   var i_pattype,
                                       i_typecd,
                                       i_meddept,
                                       i_meddr: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select pattype, typecd, meddept, meddr '
                + 'from apoejubt '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) '
                + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');

          ParamByName('i_patno').Value  := i_patno;
          ParamByName('i_meddate').Value := i_meddate;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 i_pattype := VarArrayCreate([0, result-1], varVariant);
                 i_typecd  := VarArrayCreate([0, result-1], varVariant);
                 i_meddept := VarArrayCreate([0, result-1], varVariant);
                 i_meddr   := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     i_pattype[i] := Fields[0].AsString;
                     i_typecd [i] := Fields[1].AsString;
                     i_meddept[i] := Fields[2].AsString;
                     i_meddr  [i] := Fields[3].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_dta_acuncmst_upd_K022(i_mgrseqno,
                                   i_userid: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('update acuncmst '
                    + 'set rejtyn = ''Y'', '
                    + '    rejtdate = getdate(), '
                    + '    workid = :i_userid '
                    + 'where mgrseqno = :i_mgrseqno '
                    + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');

              ParamByName('i_mgrseqno').AsString := i_mgrseqno;
              ParamByName('i_userid').AsString   := i_userid;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acuncmst_qry_K021(i_patno,
                                   i_meddate: string;
                                   var va_mgrseqno,
                                       va_misuamt,
                                       va_rcpamt: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select mgrseqno, misuamt, rcpamt '
                + 'from acuncmst '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) '
                + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');

          ParamByName('i_patno').Value  := i_patno;
          ParamByName('i_meddate').Value := i_meddate;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 va_mgrseqno := VarArrayCreate([0, result-1], varVariant);
                 va_misuamt  := VarArrayCreate([0, result-1], varVariant);
                 va_rcpamt   := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     va_mgrseqno[i] := Fields[0].AsString;
                     va_misuamt [i] := Fields[1].AsString;
                     va_rcpamt  [i] := Fields[2].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

function apo_dta_acuncmst_neg_K023(i_mgrseqno,
                                   i_newmgrseqno,
                                   i_userid: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acuncmst ( '
                    + '       patno, '
                    + '       meddate, '
                    + '       mgrseqno, '
                    + '       hosptype, '
                    + '       misuamt, '
                    + '       owflag, '
                    + '       typecd, '
                    + '       rcpamt, '
                    + '       repaycd, '
                    + '       jubtgubn, '
                    + '       remark, '
                    + '       rejtyn, '
                    + '       uncdate, '
                    + '       misucd, '
                    + '       assurtid, '
                    + '       workdate, '
                    + '       workid, '
                    + '       dschdate, '
                    + '       serial, '
                    + '       pattype, '
                    + '       rsvdate, '
                    + '       rmgrseqno, '
                    + '       cardamt1, '
                    + '       cardamt2, '
                    + '       spcmisuamt, '
                    + '       spcmmisuamt, '
                    + '       rcpseq, '
                    + '       rejtdate, '
                    + '       meddept ) '
                    + 'select '
                    + '       patno, '
                    + '       meddate, '
                    + '       :i_newmgrseqno, '
                    + '       hosptype, '
                    + '       misuamt*-1, '
                    + '       owflag, '
                    + '       typecd, '
                    + '       rcpamt*-1, '
                    + '       repaycd, '
                    + '       jubtgubn, '
                    + '       remark, '
                    + '       ''Y'', '                           //rejtyn
                    + '       uncdate, '
                    + '       misucd, '
                    + '       assurtid, '
                    + '       getdate(), '                       //workdate
                    + '       :i_userid, '                       //workid
                    + '       dschdate, '
                    + '       serial, '
                    + '       pattype, '
                    + '       rsvdate, '
                    + '       rmgrseqno, '
                    + '       cardamt1*-1, '
                    + '       cardamt2*-1, '
                    + '       spcmisuamt*-1, '
                    + '       spcmmisuamt*-1, '
                    + '       rcpseq, '
                    + '       getdate(), '                       //rejtdate
                    + '       meddept '
                    + 'from acuncmst '
                    + 'where mgrseqno = :i_mgrseqno ');

              ParamByName('i_mgrseqno').AsString    := i_mgrseqno;
              ParamByName('i_newmgrseqno').AsString := i_newmgrseqno;
              ParamByName('i_userid').AsString      := i_userid;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acuncamt_neg_K024(i_mgrseqno,
                                   i_newmgrseqno,
                                   i_userid: string): Integer;
begin
     with DM.Query1 do begin
          try try
              Active := False;
              SQL.Clear;
              SQL.Add('insert into acuncamt ( '
                    + '       mgrseqno, '
                    + '       rcpdate, '
                    + '       seqno, '
                    + '       rcpamt, '
                    + '       rcpid, '
                    + '       inputtyp, '
                    + '       rcptype, '
                    + '       cardamt1, '
                    + '       cardamt2, '
                    + '       misuamt, '
                    + '       spcmisuamt, '
                    + '       spcmmisuamt, '
                    + '       patno, '
                    + '       meddate ) '
                    + 'select '
                    + '       :i_newmgrseqno, '
                    + '       getdate(), '
                    + '       seqno, '
                    + '       rcpamt*-1, '
                    + '       :i_userid, '
                    + '       inputtyp, '
                    + '       rcptype, '
                    + '       cardamt1*-1, '
                    + '       cardamt2*-1, '
                    + '       misuamt*-1, '
                    + '       spcmisuamt*-1, '
                    + '       spcmmisuamt*-1, '
                    + '       patno, '
                    + '       meddate '
                    + 'from acuncamt '
                    + 'where mgrseqno = :i_mgrseqno ');

              ParamByName('i_mgrseqno').AsString    := i_mgrseqno;
              ParamByName('i_newmgrseqno').AsString := i_newmgrseqno;
              ParamByName('i_userid').AsString      := i_userid;

              ExecSQL;

              Result := 1;
          except
                Result := -1;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function apo_dta_acoepayt_qry_K025(i_patno,
                                   i_meddate: string;
                                   var va_rcpseq: Variant): Integer;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add('select rcpseq '
                + 'from acoepayt '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) '
                + '  and rtrim(rejtid) is null ');

          ParamByName('i_patno').Value  := i_patno;
          ParamByName('i_meddate').Value := i_meddate;

          try try
              Open();
              result := RecordCount;

              if result >= 1 then begin
                 va_rcpseq := VarArrayCreate([0, result-1], varVariant);

                 for i := 0 to result - 1 do begin
                     va_rcpseq[i] := Fields[0].AsString;

                     Next();
                 end;
              end;

              except on E: EDBEngineError do begin
                        msg_error := E.Message;
                        result := -1;
                     end;
              end;
          finally
                 Close();
          end;
     end;
end;

end.
