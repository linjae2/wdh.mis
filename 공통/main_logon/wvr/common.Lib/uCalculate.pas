unit uCalculate;

interface

uses SysUtils, Classes, DBTables, Variants, Dialogs;

type
    AOrderData = record
      TABLENAME  : string;                //처방테이블
      ORDDATE    : string[19];            //처방일자
      ORDSEQNO   : string;                //처방순번
      MEDDEPT    : string[2];             //진료과
      SUGACODE   : string[10];            //수가코드
      QTY        : Double;                //수량
      COUNT1     : Double;                //횟수
      DOSDAY     : Integer;               //일수
      METHODCD   : string;                //용법
      INSTAT     : string[1];             //급여구분
      USERID     : string[10];            //입력자
      AN_START   : string;                //마취시작시간
      AN_FINISH  : string;                //마취종료시간
      ANETHMMT   : Integer;               //마취시간
      EXECDATE   : string[19];            //실시일자
      INCOMDR    : string[10];            //수익발생의
      RTNQRY     : Double;                //반납수량
      POHAMGU    : string;                //포함구분
      FORMGUBN   : string;                //포장단위
      NIGHTYPE   : string[1];             //주야구분
      ACCUYN     : string[1];             //특진여부
      TEEUPLT    : string[8];             //치식 upper left
      TEEUPRT    : string[8];             //치식 upper right
      TEEDWLT    : string[8];             //치식 lower left
      TEEDWRT    : string[8];             //치식 lower right
      TEEUPLTB   : string[5];             //유치 치식 upper left
      TEEUPRTB   : string[5];             //유치 치식 upper right
      TEEDWLTB   : string[5];             //유치 치식 lower left
      TEEDWRTB   : string[5];             //유치 치식 lower right
      EXCEPTCD   : string[2];             //원외처방전예외사유코드
      GYOBUNO    : string[13];            //원외처방전교부번호??
      MAINTYPE   : string[1];             //주/부수술구분
      SEQNO      : Integer;               //acoecalt의 seqno, mdo____t의 ordseqno, mdorejtt의 srno2
      ORDSERIAL  : Integer;               //order serial
      FREEYN     : string[1];             //무료처방여부

      ordcode    : string[10];            //처방코드(그룹코드의 childcode)
      fromdate   : string[19];            //처방적용일
      statcd     : string[2];             //통계구분
      accucd     : string[2];             //누적분류
      largcd     : string[2];             //대분류
      middcd     : string[2];             //중분류
      ingije     : string[1];             //종별가산
      ininty     : string[1];             //급여구분
      recdtype   : string[1];             //수가구분.싱글,그룹
      prestype   : string[1];             //조제료구분
      distill    : string[1];             //용매구분
      baserat    : Integer;               //외부판독가산
      childrat   : Integer;               //소아가산                       
      oldrat     : Integer;               //노인가산
      childage   : Integer;               //소아나이
      nigrat     : Integer;               //야간가산
      holirat    : Integer;               //공휴가산
      price      : Double;                //단가                           
      incfee     : Double;                //증가금액
      icrmin     : Integer;               //증가시간
      baseqty    : Double;                //기본수량
      indispty   : string;                //필수약제 - 6.퇴장방지의약품
      useunit    : string;                //사용단위                       
      sugagrp    : string[3];             //수가그룹
      limitcd    : string[3];             //제한규정
      krname     : string;                //한글명
      matchcd    : string;                //EDICODE
      bdcode     : string;                //촬영부위
      sutkflag   : string[1];             //수탁여부
      jumsuyn    : string[1];             //점수여부
      gasanrat   : Integer;               //가산율1~5
      convqty    : Double;                //환산수량
      roundtyp   : string[1];             //계산방법
      inputtyp   : string[1];             //입력구분                       
      calcrat    : Double;                //환산치
      point_price: Double;                //점수당단가

      childtype  : string[1];             //소아,노인구분
      addgubn    : string[1];             //그룹수가의 child수가 가산 여부
      limitrat   : Double;                //제한규정 비율
      dostype    : string[1];             //약구분
      tranctyp   : string[1];             //단수처리

      ComputeIt  : Boolean;               //계산여부
      //DCIt       : Boolean;               //100% 할인여부
      RefundIt   : Boolean;               //환불선택
      DcCode     : string[2];             //비급여감면코드

      C_BADDQTY  : Double;                //가산된 기본수량
      C_BADDAMT  : Integer;               //가산된 기본단가
      C_DAYQTY   : Double;                //일일 총 사용량
      C_HADDQTY  : Double;                //병원가산수량
      C_HADDAMT  : Integer;               //병원가산금액
      C_HOSPRAT  : Integer;               //병원가산율
      C_DCAMT    : Integer;               //비급여 감면금액
end;

AOrderDataArray = array of AOrderData;

type
    AOrderSummary = record
      //급여    //비급여   //비급여할인액
      SumJin1,   SumJin2,   SumJinDC,            //진찰료
      SumMed1,   SumMed2,   SumMedDC,            //투약료
      SumInj1,   SumInj2,   SumInjDC,            //주사료
      SumAne1,   SumAne2,   SumAneDC,            //마취료
      SumPht1,   SumPht2,   SumPhtDC,            //이학요법료
      SumOpr1,   SumOpr2,   SumOprDC,            //수술료
      SumTre1,   SumTre2,   SumTreDC,            //처치료
      SumExm1,   SumExm2,   SumExmDC,            //검사료
      SumXry1,   SumXry2,   SumXryDC,            //방사선료
      SumCtr1,   SumCtr2,   SumCtrDC,            //CT진단료
      SumMri1,   SumMri2,   SumMriDC,            //MRI진단료
      SumSon1,   SumSon2,   SumSonDC,            //초음파진단료
      SUmPet1,   SumPet2,   SumPetDC,            //PET진단료
      SumPro1,   SumPro2,   SumProDC,            //보철료
      SumCor1,   SumCor2,   SumCorDC,            //교정료
      SumMat1,   SumMat2,   SumMatDC,            //재료대
      SumPap1,   SumPap2,   SumPapDC,            //재증명료
      SumEtc1,   SumEtc2,   SumEtcDC,            //기타진료비
      SumTot1,   SumTot2,   SumTotDC: Integer;   //총합
end;

type
    AComputeResult = record
      InsAmt,                 //급여 총액
      UniAmt,                 //비급여 총액
      OwnInsAmt,              //급여 중 본인 부담 총액
      CutAmt,                 //절사금액
      CorInsAmt,              //급여 중 보험회사 부담 총액
      TotalAmt,               //총진료비
      OwnTotAmt,              //본인부담총액
      PreAmt,                 //이미 납부한 금액
      JangAmt,                //장애인기금
      HealthAmt,              //건강생활지원금
      DcAmt,                  //할인금액
      OnlyInsOwnAmt: Integer; //급여중 본인부담액에서 특수검사를 제외한 본인부담금

      {
      //DESCRIPTION
      InsAmt    = OwnInsAmt + CorInsAmt + CutAmt
      OwnTotAmt = OwnInsAmt + UniAmt - DcAmt
      TotalAmt  = InsAmt + UniAmt
      }
end;

type
    AReceiptResult = record
      TotalAmount,             //총금액

      CashAmt,                 //현금 수납액
      CashCAmt: Integer;       //현금 영수증 수납액
      CashCData,               //현금 영수증 승인 자료
      CashCNo,                 //현금 영수증 승인 번호
      CashCType: string;       //현금 영수증 구분

      CardAmt: Integer;        //카드 수납액
      CardCData,               //카드 승인 자료
      CardCNo,                 //카드 승인 번호
      CardCDiv: string;        //카드 할부 구분

      BankAmt: Integer;        //은행수납
      BankCode: string;        //은행코드

      MisuAmt: Integer;        //미수금액
      Misucd: string;

      JangAmt: Integer;        //장애인기금

      CustAmt: Integer;        //계약처 후불
      CustCd: string;          //계약처 코드

      DCAmt: Integer;          //할인액
      DCCode: string;          //할인사유

      HealthAmt,                //건강생활유지비
      PastMisu,                //기미수액
      
      RcpAmt: Integer;         //영수금액


      {
      RcpAmt = CashAmt + CashCAmt + CardAmt + BankAmt
      }
end;


//------------------------------------------------------------------------------

function RestrictRule_Check(a_orddata: AOrderDataArray;
                            current_point: Integer;
                            i_restrictcode,
                            i_patno,
                            i_meddate,
                            i_ordcode,
                            i_execdate,
                            i_checktype: string): Integer;

function GetBaseAddQty(i_add_rate, i_limitcd: Integer; i_limitrate: Double): Double;

function GetBaseAddAmt(i_baddqty, i_unitprice, i_up_per_point: Double; i_jumsuyn: string): Integer;

function GetBaseAddAmtXR(i_baddqty, i_unitprice, i_up_per_point: Double; i_jumsuyn: string; i_g01_qty: Double): Integer;

function GetDayQty(i_qty, i_count1: Double; i_roundtyp: string): Double;

function GetDcRate(i_dccode, i_orddate: string; var v_insdcrate, v_UniDcRate: Integer): Boolean;

procedure ClearSummary(var v_summary: AOrderSummary);

procedure ClearComputeResult(var v_computeresult: AComputeResult);

//---------------------------------------------------------
//
//---------------------------------------------------------
function CalculateOrderData(i_patno,
                            i_meddate,
                            i_meddept,
                            i_meddr,
                            i_pattype,
                            i_typecd,
                            i_dccode,
                            i_calctype: string;
                            var a_orddata: AOrderDataArray): Integer;


//---------------------------------------------------------
//계산된 자료를 처리해 각각의 누적분류에 맞는 부분에 add
//---------------------------------------------------------
procedure ComputeSummary(a_orddata: AOrderDataArray;
                         var v_summary: AOrderSummary);


//---------------------------------------------------------
//계산된 금액을 진료비로 나누어 표시(본인 부담 등등)
//---------------------------------------------------------
procedure ComputeReceipt(i_patno, i_pattype, i_typecd, i_meddate: string;
                         i_summary: AOrderSummary;
                         var v_ComputeResult: AComputeResult);


function GetPreRcpAmount(i_patno,
                         i_meddate: string): Integer;

//------------------------------------------------------------------------------

function GetAddRate(i_patno: string;
                    i_age: Integer;
                    var i_orddata: AOrderData;
                    var v_base_addrate,
                        v_plus_addrate: Integer): Integer;

//-------------------------------
//약/주사 자동 수가 부여
//-------------------------------
procedure Add_Medicine_Auto_Charge(i_patno,
                                   i_meddate,
                                   i_pattype: string;
                                   va_method,
                                   va_method_suga,
                                   va_method_limitcd: Variant;
                                   var ii_orddata: AOrderData;
                                   var na_orddata: AOrderDataArray);

//-------------------------------
//의약품관리료
//-------------------------------
procedure Add_Medicine_Storage_Charge(i_meddept,
                                      i_meddr,
                                      i_pattype: string;
                                      i_orddate: string;
                                      i_maxday: Integer;
                                      var na_orddata: AOrderDataArray);

procedure Add_Child_Order(i_sugacode,
                          i_pattype: string;
                          i_age: Integer;
                          s_orddata: AOrderData;
                          var na_orddata: AOrderDataArray);

//------------------------------
//마취정보 정리
//------------------------------
procedure SetAnesthesia(var an_orddata: AOrderData);

//-------------------------------
//수가정보를 임시 array로
//-------------------------------
function SetSugaInfo_ByManual(i_pattype: string;
                              s_orddata: AOrderData;
                              var t_orddata: AOrderData): Integer; overload;

function SetSugaInfo_ByManual(i_pattype: string;
                              var t_orddata: AOrderData): Integer; overload;



function round_10(in_number : double):Integer;

function IsInjection(i_statcd: string): Boolean;

function IsMedicine(i_statcd: string): Boolean;

function IsPrescription(i_instat: string): Boolean;

function IsAnesthesia(i_largcd, i_sugacode: string): Boolean;

function GetAnTime(i_start, i_finish: string): Integer;

procedure ClearOrderData(var i_orderdata: AOrderData);

procedure ClearOrderArrayData(var v_orddataarray: AOrderDataArray);

function GetFixedCareFeeAmt(i_patno, i_meddate: string; i_baseamt: Integer): Integer;

//------------------------------------------------------------------------------

implementation

uses uOcsLib, Comfunc, uCalculateSub;

function IsInjection(i_statcd: string): Boolean;
begin
     //
end;

function IsMedicine(i_statcd: string): Boolean;
begin
     //
end;

function IsPrescription(i_instat: string): Boolean;
begin
     if i_instat >= '4' then
        Result := True
     else
         Result := False;
end;

function round_10(in_number : double):Integer;
var
   i : Integer;
begin
     if in_number > 0 then
        i := 1
     else
         i := -1;

     in_number := Abs(in_number);

     if frac(in_number/10) >= 0.5 then
        Result := (trunc(in_number/10)+1)*10
     else
         Result := (trunc(in_number/10))*10;

     Result := Result*i;
end;

function GetAnTime(i_start, i_finish: string): Integer;
var
   temp: string;
begin
     if i_start > i_finish then begin
        temp := i_start;
        i_start := i_finish;
        i_finish := temp;
     end;

     Result := Trunc((StrToDateTime(i_finish) - StrToDateTime(i_start)) * 1440);

     if Result < 0 then
        Result := Result * -1;
end;

function GetBaseAddAmt(i_baddqty, i_unitprice, i_up_per_point: Double; i_jumsuyn: string): Integer;
begin
     result := GetBaseAddAmtXR(i_baddqty, i_unitprice, i_up_per_point, i_jumsuyn, 1);    //last value is g01_qty
end;

function GetBaseAddAmtXR(i_baddqty, i_unitprice, i_up_per_point: Double; i_jumsuyn: string; i_g01_qty: Double): Integer;
begin
     if i_jumsuyn = 'Y' then
        result := round_10(round_pos((i_baddqty * i_g01_qty * i_unitprice), 2) * i_up_per_point)
     else
         result := round(i_baddqty * i_g01_qty * i_unitprice * i_up_per_point);
end;

function GetBaseAddQty(i_add_rate, i_limitcd: Integer; i_limitrate: Double): Double;
begin
     case i_limitcd of
          //-------------
          //금액산정
          //-------------
          0: result := ((i_add_rate + 100) / 100) * i_limitrate;

          //-------------
          //금액산정 안함
          //-------------
          1: result := 0;

          //-------------
          //50%가산
          //-------------
          2: result := ((i_add_rate + 150) / 100) * i_limitrate;

          //-------------
          //보험100
          //-------------
          3: result := ((i_add_rate + 100) / 100) * i_limitrate;
     else
         //기본값
         result := ((i_add_rate + 100) / 100) * i_limitrate;
     end;
end;

function RestrictRule_Check(a_orddata: AOrderDataArray;       //order array
                            current_point: Integer;           //현재 자료의 point
                            i_restrictcode,                   //현재 자료의 제한규정코드
                            i_patno,                          //환자번호
                            i_meddate,                        //진료일시
                            i_ordcode,                        //현재 자료의 처방코드
                            i_execdate,                       //현재 자료의 실시일자
                            i_checktype: string): Integer;    //제한규정 형태
var
   rows, i, due_day, n_order_cnt, limit_cnt: Integer;

   va_count1: Variant;
begin
     //---------------------------------------
     //RESULT VALUE HAS MEAN LIKE THAT:
     //  0 : 제한규정을 적용하지 않는다.
     //  1 : 금액을 산정하지 않는다.
     //  2 : 금액을 50% 가산한다.
     //  3 : 금액을 보험100%로 산정한다.
     //  4 : 수가코드를 자동으로 발생시킨다.
     //---------------------------------------

     if i_restrictcode = 'H01' then begin
        Result := 3;
        Exit;
     end

     else if i_restrictcode = 'I04' then begin
          Result := 0;
          Exit;
     end;


     //----------------------------------------------------------
     //1. 현재 array를 찾아서 동일한 자료를 count한다.
     //   선진료 후수납 이므로 array를 먼저 찾는 것이 확률적으로
     //   발견된 확률이 높음(발견된 경우 query 필요 없으므로)
     //----------------------------------------------------------

     n_order_cnt := Length(a_orddata);
     limit_cnt   := 0;

     for i := 0 to n_order_cnt - 1 do begin
         //------------------------------
         //현재 자료임을 의미.
         //------------------------------
         if current_point = i then
            Continue;

         if i_restrictcode = a_orddata[i].limitcd then
            limit_cnt := limit_cnt + 1;
     end;

     //---------------------------------------------------------------
     //먼저 현재 array에 있는 자료만으로 조건에 충족하는지 확인
     //---------------------------------------------------------------

     //A01이면서 1개 발견: 현재 자료는 산정 안함
     if (i_restrictcode = 'A01') and (limit_cnt = 1) then begin
        Result := 1;
        Exit;
     end
     else if (i_restrictcode = 'A02') and (limit_cnt = 2) then begin
          Result := 1;
          Exit;
     end;

     due_day := 0;
     if (i_restrictcode = 'A01') or (i_restrictcode = 'A02') then
        due_day := 1
     else if i_restrictcode = 'A03' then
          due_day := 2
     else if (i_restrictcode = 'B01') or (i_restrictcode = 'B02') or (i_restrictcode = 'B03') or
             (i_restrictcode = 'B04') or (i_restrictcode = 'B05') or (i_restrictcode = 'B06') then
          due_day := 7;

     if due_day > 0 then begin
        i_execdate := iif(i_execdate = '', Copy(i_meddate, 1, 10), Copy(i_execdate, 1, 10));
        
        rows := APO_DTA_ACOECALT_QRY10A(i_patno,
                                        i_execdate,
                                        DateToStr(StrToDate(i_execdate) + due_day),
                                        i_ordcode,
                                        va_count1);
        if rows < 0 then begin
           SQLError('APO_DTA_ACOECALT_QRY10A');
           Result := 0;
           Exit;
        end;

        if rows = 0 then begin
           Result := 0;
           Exit;
        end;

        limit_cnt := limit_cnt + StrToIntDef(va_count1[0], 0);
     end;

     //-------------------------------------------------------------
     //
     //-------------------------------------------------------------
     //1일 1회
     if (i_restrictcode = 'A01') and (limit_cnt = 1) then
        Result := 1

     //1일 2회
     else if (i_restrictcode = 'A02') and (limit_cnt = 2) then
          Result := 1

     //2일 3회
     else if (i_restrictcode = 'A03') and (limit_cnt = 3) then
          Result := 1

     //1주 1회
     else if (i_restrictcode = 'B01') and (limit_cnt = 1) then
          Result := 1

     //1주 2회
     else if (i_restrictcode = 'B02') and (limit_cnt = 2) then
          Result := 1

     //1주 3회
     else if (i_restrictcode = 'B03') and (limit_cnt = 3) then
          Result := 1

     //1주 4회
     else if (i_restrictcode = 'B04') and (limit_cnt = 4) then
          Result := 1

     //1주 5회
     else if (i_restrictcode = 'B05') and (limit_cnt = 5) then
          Result := 1

     //1주 6회
     else if (i_restrictcode = 'B06') and (limit_cnt = 6) then
          Result := 1
     else
         Result := 0;
end;

function GetAddRate(i_patno: string;
                    i_age: Integer;
                    var i_orddata: AOrderData;
                    var v_base_addrate,
                        v_plus_addrate: Integer): Integer;
begin
     v_base_addrate := i_orddata.gasanrat;

     v_plus_addrate := 0;

     //-------------------------------------------------------------------------
     //종별가산여부가 행위료가 아닌 재료대, 가산없는 행위료 이거나
     //그룹수가에서 가산율 적용이 N인 경우는 추가 가산 없이 기본 가산만 사용
     //-------------------------------------------------------------------------     
     if (i_orddata.ingije <> '2') or (i_orddata.addgubn = 'N') then begin
        result := v_base_addrate;
        Exit;
     end;

     //-----------------------------------
     //소아나이보다 어린경우
     //-----------------------------------     
     if i_age < i_orddata.childage then begin
        v_plus_addrate := i_orddata.childrat;
        //------------------------------------------
        //6은 6세미만의 flag, 3은 8세미만의 flag
        //------------------------------------------
        i_orddata.childtype := iif(i_orddata.childage = 6, '6', '3');
     end

     //------------------------------------------
     //70세보다 나이가 많은 경우
     //------------------------------------------
     else if i_age >= 70 then begin
          v_plus_addrate := i_orddata.oldrat;
          i_orddata.childtype := '4';
     end;


     //------------------------------------------
     //야간가산
     //------------------------------------------
     if (i_orddata.nightype = '2') or (i_orddata.nightype = '3') then begin
        v_plus_addrate := v_plus_addrate + i_orddata.nigrat;
        i_orddata.nightype := '1';
     end


     //------------------------------------------
     //공휴일가산
     //------------------------------------------
     else if i_orddata.nightype = '4' then begin
          v_plus_addrate := v_plus_addrate + i_orddata.holirat;
          i_orddata.nightype := '5';
     end;


     //------------------------------------------------------------
     //종별가산이 행위료이고, child수가에서 가산적용이 Y이면
     //추가가산(plus_addrate)도 가산율에 포함
     //------------------------------------------------------------
     result := v_base_addrate + v_plus_addrate;
end;

procedure Add_Child_Order(i_sugacode,
                          i_pattype: string;
                          i_age: Integer;
                          s_orddata: AOrderData;
                          var na_orddata: AOrderDataArray);
var
   AB_SERIAL,
   AB_NEXTCODE,
   AB_QTY,
   AB_CHIQTY,
   AB_INSPCRAT,
   AB_AISPCRAT,
   AB_DUSPCRAT,
   AB_TRSPCRAT,
   AB_GNSPCRAT,
   AB_APPGUBN,
   AB_ADDGUBN: Variant;

   rows, i, pnt: Integer;

   my_pattype_flag,
   OneIschild: string;
begin
     if i_sugacode = '' then
        Exit;

        
     //-----------------------------------
     //수탁검사이면 exit
     //-----------------------------------     

     OneIschild      := iif(s_orddata.childage > i_age, '1', '2');     //1:소아
     my_pattype_flag := Copy(i_pattype, 1, 1);

     rows := APO_DTA_ACSUGAST_QRY008A(i_sugacode,
                                      OneIschild,
                                      s_orddata.fromdate,
                                      AB_SERIAL,
                                      AB_NEXTCODE,
                                      AB_QTY,
                                      AB_CHIQTY,
                                      AB_INSPCRAT,
                                      AB_AISPCRAT,
                                      AB_DUSPCRAT,
                                      AB_TRSPCRAT,
                                      AB_GNSPCRAT,
                                      AB_APPGUBN,
                                      AB_ADDGUBN);
     if rows < 0 then begin
        SQLError('APO_DTA_ACSUGAST_QRY008A');
        Exit;
     end;

     if rows = 0 then
        Exit;

     for i := 0 to rows - 1 do begin
         SetLength(na_orddata, Length(na_orddata) + 1);

         pnt := Length(na_orddata) - 1;

         na_orddata[pnt].TABLENAME := s_orddata.TABLENAME;
         na_orddata[pnt].sugacode  := AB_NEXTCODE[i];
         na_orddata[pnt].ORDDATE   := s_orddata.orddate;
         na_orddata[pnt].MEDDEPT   := s_orddata.MEDDEPT;
         na_orddata[pnt].ordcode   := i_sugacode;
         na_orddata[pnt].recdtype  := 'C';                                      //@#@#@
         na_orddata[pnt].INCOMDR   := s_orddata.INCOMDR;

         //------------------------------------------
         //수량에 rtnqty를 곱하는 부분이 있음
         //------------------------------------------
         na_orddata[pnt].QTY     := StrToFloatDefNull(iif(OneIschild = '1', AB_CHIQTY[i], AB_QTY[i]));
         na_orddata[pnt].COUNT1  := 1;
         na_orddata[pnt].DOSDAY  := 1;
         na_orddata[pnt].addgubn := AB_ADDGUBN[i];
         na_orddata[pnt].accucd  := s_orddata.accucd;
         na_orddata[pnt].largcd  := s_orddata.largcd;
         na_orddata[pnt].middcd  := s_orddata.middcd;
         na_orddata[pnt].statcd  := s_orddata.statcd;
         na_orddata[pnt].FREEYN  := s_orddata.FREEYN;
         na_orddata[pnt].DcCode  := s_orddata.DcCode;

         //자동 발생한 수가에 대해서 수가마스터의 정보를 get
         if SetSugaInfo_ByManual(i_pattype, s_orddata, na_orddata[pnt]) < 0 then begin
         end;
     end;
end;

procedure Add_Medicine_Auto_Charge(i_patno,
                                   i_meddate,
                                   i_pattype: string;
                                   va_method,
                                   va_method_suga,
                                   va_method_limitcd: Variant;
                                   var ii_orddata: AOrderData;
                                   var na_orddata: AOrderDataArray);
var
   s_sugacode, s_limitcd: string;

   s_qty: Double;

   i, pnt, n_restrictrule_check: Integer;
begin
     //처방 테이블이 약주사테이블이아니고 원무처방이 아닌 경우면 exit
     if (ii_orddata.tablename <> 'mdodgijt') and (ii_orddata.tablename <> 'mdoordrt') then
        Exit;

     //주사가 아니면 exit
     if ii_orddata.sugagrp <> 'IJ1' then
        Exit;

     //용법이 입력되지 않았으면 적용 안함,
     if ii_orddata.methodcd = '' then
        Exit;

     //-------------------------------------------------------------------------
     //begin 주사 수기료 
     //-------------------------------------------------------------------------
     //예방접종, 투석주사이면 수기료 산정 안함
     if (ii_orddata.statcd <> '97') and (ii_orddata.statcd <> '36') then begin
        //---------------------------------------
        //점적주사 100ml
        //---------------------------------------
        if ii_orddata.prestype = 'A' then
           s_sugacode := 'KK051'

        //---------------------------------------
        //점적주사 101ml ~ 500ml
        //---------------------------------------
        else if ii_orddata.prestype = 'B' then
             s_sugacode := 'KK052'

        //---------------------------------------
        //점적주사 501ml ~ 1000ml
        //---------------------------------------
        else if ii_orddata.prestype = 'C' then
             s_sugacode := 'KK053'

        //---------------------------------------
        //생물학적제제주사
        //---------------------------------------
        else if ii_orddata.prestype = 'D' then
             s_sugacode := 'KK041'

        //---------------------------------------
        //용법에 따른 수기료 수가코드 구한다
        //---------------------------------------
        else begin
             for i := 0 to VarArrayHighBound(va_method, 1) - 1 do begin
                 if va_method[i] = ii_orddata.methodcd then begin
                    s_sugacode := va_method_suga[i];
                    s_limitcd  := va_method_limitcd[i];
                    Break;
                 end;
             end;
        end;

        if s_sugacode <> '' then begin
           //---------------------------------------------------------
           //원외처방전 주사 수기료의 경우 선택해서 받을수 있게 처리??
           //---------------------------------------------------------

           //
           //제한규정 처리
           //
           n_restrictrule_check := RestrictRule_Check(na_orddata,               //전체 array가 아닌 주사 수기료 array만 해도 무방
                                                      -1,                       //현재 자료는 아직 생성되지 않았음.
                                                      s_limitcd,
                                                      i_patno,
                                                      i_meddate,
                                                      s_sugacode,
                                                      Copy(i_meddate, 1, 10),
                                                      '');
          
           //--------------------------------------------
           //push-추가 array의 size를 하나 늘려서
           //--------------------------------------------
           SetLength(na_orddata, Length(na_orddata) + 1);

           pnt := Length(na_orddata) - 1;
           //--------------------------------------------
           //
           //--------------------------------------------
           na_orddata[pnt].sugacode  := s_sugacode;
           na_orddata[pnt].ordcode   := s_sugacode;
           na_orddata[pnt].qty       := 1;
           na_orddata[pnt].count1    := iif((s_sugacode = 'KK010') or (s_sugacode = 'KK020'), '1', ii_orddata.count1);

           //자동 발생한 수가에 대해서 수가마스터의 정보를 get
           if SetSugaInfo_ByManual(i_pattype, ii_orddata, na_orddata[pnt]) < 0 then begin
              //--------------------------------
              //수가 생성시 오류 발생 처리
              //--------------------------------
           end;
        end;  //end of if sugacode <> ''
     end;  //end of if statcd <> '97' and statcd <> '36'
     //end of 주사수기료


     //-------------------------------------------------------------------------
     s_sugacode := '';
     s_limitcd  := '';
     s_qty      := 0;

     //-------------------------------------------------------------------------
     //begin 주사용매
     //-------------------------------------------------------------------------
     //원외처방주사의 경우 용매는 제외
     if ii_orddata.instat <= '3' then begin
        if ii_orddata.distill = 'A' then begin
           s_sugacode := 'WFI2P';
           s_qty      := 0.25;
        end

        else if ii_orddata.distill = 'B' then begin
             s_sugacode := 'WFI2P';
             s_qty      := 0.5;
        end

        else if ii_orddata.distill = 'C' then begin
             s_sugacode := 'WFI2P';
             s_qty      := 1;
        end

        else if ii_orddata.distill = '1' then begin
             s_sugacode := 'NSIP';
             s_qty      := 0.25;
        end

        else if ii_orddata.distill = '2' then begin
             s_sugacode := 'NSIP';
             s_qty      := 0.5;
        end

        else if ii_orddata.distill = '3' then begin
             s_sugacode := 'NSIP';
             s_qty      := 1;
        end;

        if s_sugacode <> '' then begin
          //--------------------------------------------
          //push-추가 array의 size를 하나 늘려서
          //--------------------------------------------
          SetLength(na_orddata, Length(na_orddata) + 1);

          pnt := Length(na_orddata) - 1;
          //--------------------------------------------
          //
          //--------------------------------------------
          na_orddata[pnt].sugacode  := s_sugacode;
          na_orddata[pnt].ordcode   := s_sugacode;           
          na_orddata[pnt].qty       := s_qty;

          //자동 발생한 수가에 대해서 수가마스터의 정보를 get
          if SetSugaInfo_ByManual(i_pattype, ii_orddata, na_orddata[pnt]) < 0 then begin
             //--------------------------------
             //수가 생성시 오류 발생 처리
             //--------------------------------
          end;
        end;
     end;  //end of instat <= '3'
     //end of 용매


     //-------------------------------------------------------------------------------------------
     //퇴장방지의약품 - 원외이면서 필수약재구분(insidpty)이 6(퇴장방지약)이면 표준단가의 10% 청구?
     //-------------------------------------------------------------------------------------------
     if (ii_orddata.indispty = '6') and IsPrescription(ii_orddata.instat) then begin
        //
        //
        //

     end;
end;

//의약품관리료 routine
procedure Add_Medicine_Storage_Charge(i_meddept,
                                      i_meddr,
                                      i_pattype: string;
                                      i_orddate: string;
                                      i_maxday: Integer;
                                      var na_orddata: AOrderDataArray);
var
   pnt: Integer;
   
   s_sugacode: string;
begin
     if i_maxday <= 0 then
        Exit;

     case i_maxday of
          1: s_sugacode := 'AL701';
          2: s_sugacode := 'AL702';
          3: s_sugacode := 'AL703';
          4: s_sugacode := 'AL704';
          5: s_sugacode := 'AL705';
          6: s_sugacode := 'AL706';
          7: s_sugacode := 'AL707';
          8: s_sugacode := 'AL708';
          9: s_sugacode := 'AL709';
          10: s_sugacode := 'AL710';
          11: s_sugacode := 'AL711';
          12: s_sugacode := 'AL712';
          13: s_sugacode := 'AL713';

          14..19: s_sugacode := 'AL714';
          20..27: s_sugacode := 'AL715';
          28..39: s_sugacode := 'AL716';
          40..59: s_sugacode := 'AL717';
          60..89: s_sugacode := 'AL718';
     else
         s_sugacode := 'AL719';
     end;


     //--------------------------------------------
     //push-추가 array의 size를 하나 늘려서
     //--------------------------------------------
     SetLength(na_orddata, Length(na_orddata) + 1);

     pnt := Length(na_orddata) - 1;
     //--------------------------------------------
     //
     //--------------------------------------------
     na_orddata[pnt].sugacode  := s_sugacode;
     na_orddata[pnt].ordcode   := s_sugacode;      
     na_orddata[pnt].qty       := 1;
     na_orddata[pnt].count1    := 1;
     na_orddata[pnt].dosday    := 1;
     na_orddata[pnt].ORDDATE   := i_orddate;
     na_orddata[pnt].execdate  := i_orddate;
     na_orddata[pnt].MEDDEPT   := i_meddept;
     na_orddata[pnt].INCOMDR   := i_meddr;
     na_orddata[pnt].USERID    := i_meddr;

     //자동 발생한 수가에 대해서 수가마스터의 정보를 get
     if SetSugaInfo_ByManual(i_pattype, na_orddata[pnt]) < 0 then begin
        //--------------------------------
        //수가 생성시 오류 발생 처리
        //--------------------------------
     end;
end;

function SetSugaInfo_ByManual(i_pattype: string; var t_orddata: AOrderData): Integer;
var
   rows: Integer;

   v_sugacode,
   v_fromdate,
   v_statcd,
   v_accucd,
   v_largcd,
   v_middcd,
   v_slargcd,
   v_smiddcd,
   v_insugije,
   v_inaigije,
   v_indugije,
   v_intrgije,
   v_insuinty,
   v_inaiinty,
   v_induinty,
   v_intrinty,
   v_recdtype,
   v_prestype,
   v_distill,
   v_baserat,
   v_nigrat,
   v_holrat,
   v_babyrat,
   v_chirat,
   v_oldrat,
   v_childage,
   v_spcappgn,
   v_inspcrat,
   v_aispcrat,
   v_duspcrat,
   v_trspcrat,
   v_gnspcrat,
   v_inspcamt,
   v_aispcamt,
   v_duspcamt,
   v_trspcamt,
   v_gnspcamt,
   v_inprice,
   v_aiprice,
   v_duprice,
   v_trprice,
   v_gnprice,
   v_frprice,
   v_crprice,
   v_inincfee,
   v_aiincfee,
   v_duincfee,
   v_trincfee,
   v_gnincfee,
   v_icrmin,
   v_baseqty,
   v_inputtyp,
   v_roundtyp,
   v_useday,
   v_indispty,
   v_useunit,
   v_appdcrat,
   v_sugagrp,
   v_limitcdo,
   v_limitcdi,
   v_hlimito,
   v_hlimiti,
   v_slimito,
   v_slimiti,
   v_jlimito,
   v_jlimiti,
   v_krname,
   v_engname,
   v_krsuga,
   v_matchcd,
   v_dentrtcd,
   v_dentrscd,
   v_bdcode,
   v_relasuga,
   v_canflag,
   v_sutkflag,
   v_sutkcust,
   v_todate,
   v_up_per_point,
   v_jumsuyn,
   v_subrecd,
   v_gasanrat1,
   v_gasanrat2,
   v_gasanrat3,
   v_gasanrat4,
   v_gasanrat5,
   v_trreqyn,
   v_dcexceptcd,
   v_gasanname1,
   v_gasanname2,
   v_gasanname3,
   v_gasanname4,
   v_gasanname5,
   v_convqty,
   v_calcrat,
   v_tranctyp: Variant;

   s_temp: string;
begin
     //
     //
     //
     rows := APO_DTA_ACSUGAMT_QRY007(t_orddata.sugacode,
                                     Copy(t_orddata.orddate, 1, 10),
                                     Copy(t_orddata.orddate, 1, 10),
                                     v_sugacode,
                                     v_fromdate,
                                     v_statcd,
                                     v_accucd,
                                     v_largcd,
                                     v_middcd,
                                     v_slargcd,
                                     v_smiddcd,
                                     v_insugije,
                                     v_inaigije,
                                     v_indugije,
                                     v_intrgije,
                                     v_insuinty,
                                     v_inaiinty,
                                     v_induinty,
                                     v_intrinty,
                                     v_recdtype,
                                     v_prestype,
                                     v_distill,
                                     v_baserat,
                                     v_nigrat,
                                     v_holrat,
                                     v_babyrat,
                                     v_chirat,
                                     v_oldrat,
                                     v_childage,
                                     v_spcappgn,
                                     v_inspcrat,
                                     v_aispcrat,
                                     v_duspcrat,
                                     v_trspcrat,
                                     v_gnspcrat,
                                     v_inspcamt,
                                     v_aispcamt,
                                     v_duspcamt,
                                     v_trspcamt,
                                     v_gnspcamt,
                                     v_inprice,
                                     v_aiprice,
                                     v_duprice,
                                     v_trprice,
                                     v_gnprice,
                                     v_frprice,
                                     v_crprice,
                                     v_inincfee,
                                     v_aiincfee,
                                     v_duincfee,
                                     v_trincfee,
                                     v_gnincfee,
                                     v_icrmin,
                                     v_baseqty,
                                     v_inputtyp,
                                     v_roundtyp,
                                     v_useday,
                                     v_indispty,
                                     v_useunit,
                                     v_appdcrat,
                                     v_sugagrp,
                                     v_limitcdo,
                                     v_limitcdi,
                                     v_hlimito,
                                     v_hlimiti,
                                     v_slimito,
                                     v_slimiti,
                                     v_jlimito,
                                     v_jlimiti,
                                     v_krname,
                                     v_engname,
                                     v_krsuga,
                                     v_matchcd,
                                     v_dentrtcd,
                                     v_dentrscd,
                                     v_bdcode,
                                     v_relasuga,
                                     v_canflag,
                                     v_sutkflag,
                                     v_sutkcust,
                                     v_todate,
                                     v_up_per_point,
                                     v_jumsuyn,
                                     v_subrecd,
                                     v_gasanrat1,
                                     v_gasanrat2,
                                     v_gasanrat3,
                                     v_gasanrat4,
                                     v_gasanrat5,
                                     v_trreqyn,
                                     v_dcexceptcd,
                                     v_gasanname1,
                                     v_gasanname2,
                                     v_gasanname3,
                                     v_gasanname4,
                                     v_gasanname5,
                                     v_convqty,
                                     v_calcrat,
                                     v_tranctyp);
     if rows < 0 then begin
        SQLError('APO_DTA_ACSUGAMT_QRY03');
        Result := rows;
        Exit;
     end;

     if rows = 0 then begin
        Result := -1;
        MessageBox(mtError, '수가코드 ' + t_orddata.sugacode + '를 찾을 수 없습니다.',
                            '계산에 실패하였습니다. 수가 담당자에게 문의하세요.', False);
        Exit;
     end;


     t_orddata.statcd      := NullToDefault(t_orddata.statcd,      v_statcd[0]);       //통계구분
     t_orddata.accucd      := NullToDefault(t_orddata.accucd,      v_accucd[0]);       //누적분류
     t_orddata.largcd      := NUllToDefault(t_orddata.largcd,      v_largcd[0]);       //대분류
     t_orddata.middcd      := NUllToDefault(t_orddata.middcd,      v_middcd[0]);       //중분류     

     if i_pattype = '1' then      s_temp := v_insugije[0]
     else if i_pattype = '2' then s_temp := v_inaigije[0]
     else if i_pattype = '3' then s_temp := v_indugije[0]
     else if i_pattype = '4' then s_temp := v_intrgije[0]
     else                         s_temp := v_insugije[0];  //default
     t_orddata.ingije      := NullToDefault(t_orddata.ingije, s_temp);                 //종별가산

     if i_pattype = '1' then      s_temp := v_insuinty[0]
     else if i_pattype = '2' then s_temp := v_inaiinty[0]
     else if i_pattype = '3' then s_temp := v_induinty[0]
     else if i_pattype = '4' then s_temp := v_intrinty[0]
     else                         s_temp := v_insuinty[0];  //default
     t_orddata.ininty      := NullToDefault(t_orddata.ininty, s_temp);
     t_orddata.INSTAT      := NullToDefault(t_orddata.INSTAT, t_orddata.ininty);  //보험정보가 입력되지 않았으면 기본값

     t_orddata.recdtype    := NullToDefault(t_orddata.recdtype,    v_recdtype[0]);     //수가구분.싱글 := NullToDefault(t_orddata.그룹
     t_orddata.prestype    := NullToDefault(t_orddata.prestype,    v_prestype[0]);     //조제료구분
     t_orddata.distill     := NullToDefault(t_orddata.distill,     v_distill[0]);      //용매구분
     t_orddata.baserat     := NullToDefault(t_orddata.baserat,     StrToFloatDefNull(v_baserat[0]));      //외부판독가산
     t_orddata.childrat    := NullToDefault(t_orddata.childrat,    StrToFloatDefNull(v_chirat[0]));       //소아가산
     t_orddata.oldrat      := NullToDefault(t_orddata.oldrat,      StrToFloatDefNull(v_oldrat[0]));       //노인가산
     t_orddata.childage    := NullToDefault(t_orddata.childage,    StrToFloatDefNull(v_childage[0]));     //소아나이
     t_orddata.nigrat      := NullToDefault(t_orddata.nigrat,      StrToFloatDefNull(v_nigrat[0]));       //야간가산
     t_orddata.holirat     := NullToDefault(t_orddata.holirat,     StrToFloatDefNull(v_holrat[0]));       //공휴가산

     if i_pattype = '1' then      s_temp := v_inprice[0]
     else if i_pattype = '2' then s_temp := v_aiprice[0]
     else if i_pattype = '3' then s_temp := v_duprice[0]
     else if i_pattype = '4' then s_temp := v_trprice[0]
     else                         s_temp := v_gnprice[0];
     t_orddata.price       := NullToDefault(t_orddata.price, StrToFloatDefNull(s_temp));                  //단가

     if i_pattype = '1' then      s_temp := v_inincfee[0]
     else if i_pattype = '2' then s_temp := v_aiincfee[0]
     else if i_pattype = '3' then s_temp := v_duincfee[0]
     else if i_pattype = '4' then s_temp := v_trincfee[0]
     else                         s_temp := v_gnincfee[0];
     t_orddata.incfee      := NullToDefault(t_orddata.incfee, StrToFloatDefNull(s_temp));                 //증가금액

     t_orddata.icrmin      := NullToDefault(t_orddata.icrmin,      v_icrmin[0]);       //증가시간
     t_orddata.baseqty     := NullToDefault(t_orddata.baseqty,     v_baseqty[0]);      //기본수량
     t_orddata.indispty    := NullToDefault(t_orddata.indispty,    v_indispty[0]);     //필수약제 - 6.퇴장방지의약품
     t_orddata.useunit     := NullToDefault(t_orddata.useunit,     v_useunit[0]);      //사용단위
     t_orddata.sugagrp     := NullToDefault(t_orddata.sugagrp,     v_sugagrp[0]);      //수가그룹

     if i_pattype = '1' then      s_temp := v_limitcdo[0]
     else if i_pattype = '2' then s_temp := v_hlimito[0]
     else if i_pattype = '3' then s_temp := v_slimito[0]
     else if i_pattype = '4' then s_temp := v_jlimito[0]
     else                         s_temp := '';                                        //일반의 제한규정은 없음
     t_orddata.limitcd     := NullToDefault(t_orddata.limitcd, s_temp);                //제한규정
     t_orddata.limitrat    := 1  ;                                                     //제한규정 비율

     t_orddata.krname      := NullToDefault(t_orddata.krname,      v_krname[0]);       //한글명
     t_orddata.matchcd     := NullToDefault(t_orddata.matchcd,     v_matchcd[0]);      //EDICODE
     t_orddata.bdcode      := NullToDefault(t_orddata.bdcode,      v_bdcode[0]);       //촬영부위
     t_orddata.sutkflag    := NullToDefault(t_orddata.sutkflag,    v_sutkflag[0]);     //수탁여부
     t_orddata.jumsuyn     := NullToDefault(t_orddata.jumsuyn,     v_jumsuyn [0]);     //점수여부
     t_orddata.gasanrat    := NullToDefault(t_orddata.gasanrat,    StrToFloatDefNull(v_gasanrat1[0])
                                                                 + StrToFloatDefNull(v_gasanrat2[0])
                                                                 + StrToFloatDefNull(v_gasanrat3[0])
                                                                 + StrToFloatDefNull(v_gasanrat4[0])
                                                                 + StrToFloatDefNull(v_gasanrat5[0]));

     t_orddata.roundtyp    := NullToDefault(t_orddata.roundtyp,    v_roundtyp[0]);
     t_orddata.inputtyp    := NullToDefault(t_orddata.inputtyp,    v_inputtyp[0]);     //입력구분
     t_orddata.point_price := NullToDefault(t_orddata.point_price, v_up_per_point[0]); //점수당단가

     t_orddata.fromdate    := v_fromdate[0];
end;

function SetSugaInfo_ByManual(i_pattype: string;
                              s_orddata: AOrderData;
                              var t_orddata: AOrderData): Integer;
begin
     //t_orddata의 sugacode를 조회해서 해당 내용을 assign
     //t_orddata의 주요 항목중 null로 된 자료는 s_orddata의 내용을 사용

     t_orddata.tablename := NullToDefault(t_orddata.tablename, s_orddata.tablename);  //처방테이블
     t_orddata.orddate   := NUllToDefault(t_orddata.orddate, s_orddata.orddate);      //처방일자

     t_orddata.meddept   := NullToDefault(t_orddata.meddept, s_orddata.meddept);      //진료과

     t_orddata.qty       := NullToDefault(t_orddata.qty, s_orddata.qty);              //수량
     t_orddata.count1    := iif((t_orddata.sugacode = 'KK010') or (t_orddata.sugacode = 'KK020'), '1', s_orddata.count1);            //횟수
     t_orddata.dosday    := NullToDefault(t_orddata.dosday, s_orddata.dosday);        //일수

     t_orddata.instat    := NullToDefault(t_orddata.instat, s_orddata.instat);        //급여구분
     t_orddata.userid    := NullToDefault(t_orddata.userid, s_orddata.userid);        //입력자

     t_orddata.execdate  := NullToDefault(t_orddata.execdate, s_orddata.execdate);    //실시일자
     t_orddata.incomdr   := NullToDefault(t_orddata.incomdr, s_orddata.incomdr);      //수익발생의

     t_orddata.childtype := NullToDefault(t_orddata.childtype, s_orddata.childtype);  //소아,노인구분
     t_orddata.nightype  := NullToDefault(t_orddata.nightype, s_orddata.nightype);    //야간,공휴구분

     t_orddata.c_hosprat := NullToDefault(t_orddata.c_hosprat, s_orddata.c_hosprat);  //병원가산율


     //-------------------------------------------
     //나머지 항목은 수가코드 조회해서 assign.
     //-------------------------------------------
     SetSugaInfo_ByManual(i_pattype, t_orddata);
end;

function GetDayQty(i_qty, i_count1: Double; i_roundtyp: string): Double;
begin
     Result := Round_pos(i_qty * i_count1, 2);

     //------------------------------------------------------
     //반올림여부가(총량계산) 2:일일량올림이면 수량 올림
     //------------------------------------------------------
     if i_roundtyp = '2' then
        Result := FunCeil(Result);
end;

function IsAnesthesia(i_largcd, i_sugacode: string): Boolean;
begin
     if (i_largcd = '05') or (i_largcd = '5') or
        (i_sugacode = 'E810600') or (i_sugacode = 'E811100') or
        (i_sugacode = 'E811000') or (i_sugacode = 'E810900') or
        (i_sugacode = 'E811600') or (i_sugacode = 'E8131') or (i_sugacode = 'E8140') or
        (i_sugacode = 'E110201') or (i_sugacode = 'E110101') or
        (i_sugacode = 'P130400') then
        Result := True
     else
         Result := False;
end;

procedure SetAnesthesia(var an_orddata: AOrderData);
begin
     if (an_orddata.AN_START <> '') and (an_orddata.AN_FINISH <> '') then begin
        an_orddata.ANETHMMT := GetAnTime(an_orddata.AN_START, an_orddata.AN_FINISH);

        //-----------------------------------------------------
        //아산화질소(45L/15분), 소다라임 450G(90분) 유래메디칼
        //-----------------------------------------------------
        {
        //마취시작,종료시간이 입력된 경우는 아래의 routine을 적용, 그렇지 않은 경우는 분으로 입력되는 것으로 처리
          마취시간(분단위) = (마취종료시간 - 마취시작시간) * 1440
          마취수량         = 마취시간(분단위) / 증가시간
          마취단가         = incfee / calcrat
        //마취시간이 입력 안된 경우는 (qty = 마취시간(분))
          ??
        }
        if (an_orddata.ordcode = 'M00225') or (an_orddata.ordcode = 'M00226') or             //장애인치과수가
           (an_orddata.ordcode = 'E810600') or (an_orddata.ordcode = 'E811100') then begin   //수울대병원수가
           an_orddata.QTY   := Ceiling(an_orddata.ANETHMMT / an_orddata.icrmin);
           an_orddata.price := Round_Pos(an_orddata.incfee / an_orddata.calcrat, 0);
        end


        //-------------------------------
        //산소, 엔후란
        //-------------------------------
        else if (an_orddata.ordcode = 'D00130') or (an_orddata.ordcode = 'E810900') then begin
             an_orddata.QTY   := Ceiling(an_orddata.ANETHMMT * an_orddata.convqty);
             an_orddata.price := Round_Pos(an_orddata.incfee / an_orddata.calcrat, 0);
        end


        //-------------------------------------------------
        //E811600 : 로디아이소플루란액(마취시간기본15분까지),
        //E8131, D00051   :세보플루레인(마취시간기본15분까지),
        //E8140   :슈프레인 액(마취시간 기본 15분까지)
        //-------------------------------------------------
        {
        //마취시간이 입력된 경우는
          마취시간(분단위) = (마취종료시간 - 마취시작시간) * 1440
          마취수량         = 마취시간 * 환산수량
          마취단가         = incfee / calcrat
        //마취시간이 입력 안된 경우는 (qty = 마취시간(분))
          ??
        }
        else if (an_orddata.ordcode = 'E811600') or (an_orddata.ordcode = 'E8131') or (an_orddata.ordcode = 'E8140') or   //서울대
                (an_orddata.ordcode = 'D00051') then begin
             an_orddata.QTY   := Round_Pos((an_orddata.convqty + (an_orddata.calcrat * (Ceiling(an_orddata.ANETHMMT / an_orddata.icrmin) - 1))) * 100, 2) / 100;
             an_orddata.price := Round_Pos(an_orddata.incfee / an_orddata.calcrat, 0);
        end


        //--------------------------------------------------------------
        //E110201 : 기관내삽관에 의한 폐쇄순환식 전신마취유지[1시간 초과 15분당],
        //E110101 : 마스크에의한폐쇄순환식전신마취유지
        //--------------------------------------------------------------
        {
        //마취시간이 입력된 경우는
          마취시간(분단위) = (마취종료시간 - 마취시작시간) * 1440
          마취시간이 60분 초과이면 마취수량 = 마취시간(분) - 60 / 15 (60분 초과분의 15분 단위)
          60분 이하인 경우는 수량 0

          마취시간(분단위)가 기본수량(baseqty)을 초과하면
            단가 = 단가 + 올림((마취시간 - 기본시간) / 증가분) * incfee
        }

        //---------------------------------------
        //증가시간에 대한 처리
        //---------------------------------------
        else if (an_orddata.ordcode = 'E110201') or (an_orddata.ordcode = 'E110101') or       //서울대
                (an_orddata.ordcode = 'A00207') or (an_orddata.ordcode = 'A00208') then begin      //장치
             if an_orddata.ANETHMMT > an_orddata.baseqty then begin
                an_orddata.QTY   := Ceiling((an_orddata.ANETHMMT - an_orddata.baseqty) / an_orddata.icrmin);
                {
                //단가는 변경하지 않는다
                an_orddata.price := an_orddata.price
                                  + ( FunCeil(( an_orddata.ANETHMMT - an_orddata.baseqty ) / an_orddata.icrmin)
                                    * an_orddata.incfee );
                }
             end
             else begin
                  an_orddata.QTY := 1;         //??????????????????????????????????
             end;
        end

        
        //-------------------------------------------------
        //산소1리터/분X1시간(자585주)
        //-------------------------------------------------
        else if an_orddata.ordcode = 'P130400' then begin
             an_orddata.QTY   := Ceiling(an_orddata.ANETHMMT / 10);
             an_orddata.price := round_pos(an_orddata.incfee / an_orddata.calcrat, 0);
        end
        
        
        //------------------------------------------------------------
        //일반 마취 계산
        //------------------------------------------------------------
        else begin
             //--------------------------------------------
             //single이 아닌 경우는 어떻게??
             //--------------------------------------------
             if an_orddata.recdtype = 'S' then begin
        
                //--------------------------------------------
                //입력구분이 2:횟수,사용량 인 경우
                //--------------------------------------------
                if an_orddata.inputtyp = '2' then begin
                   an_orddata.ANETHMMT := GetAnTime(an_orddata.AN_START, an_orddata.AN_FINISH);
                   an_orddata.QTY      := Round_Pos(an_orddata.ANETHMMT / 60, 2);
                end
        
                //--------------------------------------------
                //입력구분이 4:시간(분) 인 경우
                //--------------------------------------------
                else if an_orddata.inputtyp = '4' then begin
                     an_orddata.ANETHMMT := GetAnTime(an_orddata.AN_START, an_orddata.AN_FINISH);

                     //행위인 경우
                     if an_orddata.ingije = '2' then begin
                        //------------------------------------------------------
                        //마취시간이 기본사용량보다 큰 경우
                        //단가 = 기본단가 + 올림(초과분/초과증가분)*증가금액
                        //ex)
                        //기본사용시간 60분, 기본금액 1000원
                        //초과증가분 15분,   초과금액 200원인 수가의 85분 마취계산은
                        // 1000 + 올림((85-60)/15) * 200 = 1000 + 2 * 200 = 1400
                        //------------------------------------------------------
                        {
                        if an_orddata.ANETHMMT > an_orddata.baseqty then begin
                           an_orddata.price := an_orddata.price
                                             + ( FunCeil(( an_orddata.ANETHMMT - an_orddata.baseqty ) / an_orddata.icrmin)
                                               * an_orddata.incfee );
                        end;
                        }
                        an_orddata.QTY := 1;
                     end

                     //------------------------------------------------
                     //행위가 아닌 경우
                     //단가 = 올림(증가금액 * 올림(마취분/증가시간))
                     //------------------------------------------------
                     else begin
                          an_orddata.price := FunCeil(an_orddata.incfee * FunCeil(an_orddata.ANETHMMT / an_orddata.icrmin));
                     end;
                end;   //입력구분이 4시간(분) if 끝
             end;  //recdtype = 'S' if 끝
        end;  //일반 마취 계산 끝
     end

     //시간이 입력되지 않은 경우
     else begin
          an_orddata.ANETHMMT := Trunc(an_orddata.qty);
     end;

     
     //--------------------------------------
     //
     //--------------------------------------
     if an_orddata.QTY = 0 then
        an_orddata.QTY := 1;
end;    

function CalculateOrderData(i_patno,
                            i_meddate,
                            i_meddept,
                            i_meddr,                            
                            i_pattype,
                            i_typecd,
                            i_dccode,
                            i_calctype: string;         //기본계산, 환불계산, 재계산?
                            var a_orddata: AOrderDataArray): Integer;
var
   rows, i,
   i_ordercount: Integer;

   n_restrict_result: Integer;

   apply_hosp_rate: Double;
   i_patient_age,              //환자나이
   v_base_add_rate,            //기본가산율합(Sum of 가산율1~5)
   v_plus_add_rate,
   v_sum_add_rate: Integer;    //추가가산(소아, 유아, 노인, 야간, 공휴)

   va_fromdate,
	 va_medrat,
	 va_dhosprat,
	 va_dopownrat,
   va_orategubn: Variant;

   my_medrat,                  //진찰료부담율
   my_hosprat,                 //치과병원가산율
   my_dopownrat: Integer;      //치과본인부담율
   my_orategubn: string;       //정률(0),정액(1)구분

   my_pattype_flag: string;     //first char of pattype (1,2,3,4 or 5)

   t_orddata: AOrderDataArray;
   x_orddata: AOrderDataArray;   

   added_order_cnt: Integer;

   VA_METHODCD,
   VA_METHOD_SUGA,
   VA_METHOD_LIMITCD: Variant;

   nInject_MaxDay: Integer;

//   G07_Cnt: Integer;

   G01_QTY: Double;
//   G10_Qty: Double;

   my_age: Integer;

   v_birthday: string;

   my_antime: Integer;

   //nDcRate: Integer;
   nInsDcRate: Integer;
   nUniDcRate: Integer;

   bHasAL701: Boolean;
begin
     //-------------------------------------------------------------------------
     //환자 나이 계산
     //-------------------------------------------------------------------------
     rows := CAL_DTA_APPATBAT_QRY003(i_patno,
                                     v_birthday);
     if rows <= 0 then begin
        MessageBox(mtWarning, '환자정보를 불러올 수 없습니다.', '전산담당자에게 문의하세요', False);
        Result := -1;
        Exit;
     end;

     
     my_age := Get_Age(StrToDate(v_birthday), StrToDate(Copy(i_meddate,1,10)));



     (*
     //qty     = 입력한 qty     (검사는 1)
     //count1  = 입력한 count1  (검사, 처치/재료, 수술/마취는 1)
     //useday  = 입력한 useday  (약/주사 이외는 1)

     //unitpri = 점수 혹은 단가
     //dqty    = day qty = 일일사용량으로 일반적으로 qty * count1
     //addqty  = added qty = 가산된 총 사용량으로, 일반적으로 dqty * useday * 가산율
                 가산율은 행위이면서 가산가능한 경우에만 적용하며
                 그 값은 병원가산 + 일반가산(가산1~5) + 소아/노인,야간/공휴 등을 합한 100분율

     //baddamt = base added amt로 일반적으로 단가,
     //addamt  = addqty * baddqmt

     //위 내용을 중심으로 계산 부분 재정리!!!
     *)

     //G07_Cnt := 0;       //제한규정 G07의 횟수 (4종까지 100%, 5종부터 50%)

     SetLength(t_orddata, 0);


     //---------------------------------------------------------------------------
     //환자의 유형별 진찰료부담율, 병원가산율, 외래본인부담율, 외래 정율/정액구분
     //---------------------------------------------------------------------------
     rows := CAL_DTA_CAPATTYT_QRY004(i_pattype,
	                                   i_typecd,
	                                   Copy(i_meddate, 1, 10),                    //fromdate
	                                   Copy(i_meddate, 1, 10),                    //todate
                                     va_fromdate,
	                                   va_medrat,
	                                   va_dhosprat,
	                                   va_dopownrat,
                                     va_orategubn);
     if rows < 0 then begin
        SQLError('CAL_DTA_CAPATTYT_QRY004');
        Result := -1;
        Exit;
     end;

     if rows = 0 then begin
        MessageBox(mtWarning, '유형별 부담율을 가져올수 없습니다.', '해당 환자의 유형별 부담율을 수가 담당자에게 문의하세요', False);
        Result := -1;
        Exit;
     end;

     my_medrat    := StrToInt(va_medrat[0]);          //진찰료부담율
     my_hosprat   := StrToInt(va_dhosprat[0]);        //치과병원가산율
     my_dopownrat := StrToInt(va_dopownrat[0]);       //치과본인부담율
     my_orategubn := va_orategubn[0];                 //정률(0),정액(1)구분

     //-----------------------------------------
     //1:보험, 2:보호, 3:산재, 4:자보, 5:일반
     //-----------------------------------------
     my_pattype_flag := Copy(i_pattype, 1, 1);


     //-------------------------------------------
     //
     //-------------------------------------------
     rows := cal_dta_sddmetht_qry005(i_meddate,
                                     VA_METHODCD,
                                     VA_METHOD_SUGA,
                                     VA_METHOD_LIMITCD);
     if rows < 0 then begin
        SQLError('cal_dta_sddmetht_qry005');
        Result := -1;
        Exit;
     end;


     nInject_MaxDay := 0; //주사 처방 최대 일수


     //--------------------------------------
     //현재 array의 총 처방 수
     //--------------------------------------
     i_ordercount := Length(a_orddata);


     //--------------------------------------
     //
     //--------------------------------------
     for i := 0 to i_ordercount - 1 do begin
         //------------------------------------------------------------------
         //만약 현 record의 처방 수량이 0이면 pass한다.
         //횟수 * 처방일수 - 반납횟수 (반납은 횟수 단위로 하는 것으로 한다)
         //------------------------------------------------------------------
         if (a_orddata[i].COUNT1 * a_orddata[i].DOSDAY) - a_orddata[i].RTNQRY = 0 then begin
            Continue;
         end;

         //------------------------------------
         //무료처방이면 continue
         //------------------------------------         
         if a_orddata[i].FREEYN = 'Y' then
            Continue;


         //----------------------------------------------------
         //환불계산이면서 자동 수가이면 pass
         //----------------------------------------------------
         if (i_calctype = '환불계산') and (a_orddata[i].recdtype = 'A') then
            Continue;

            
         //----------------------------------------------------
         //주사 수기료 생성: 주사 수기료, 용매, 퇴장방지의약품
         //주사의 의약품 관리료 발생.
         //----------------------------------------------------
         if IsMedicine(a_orddata[i].statcd) or IsInjection(a_orddata[i].statcd) then begin
            Add_Medicine_Auto_Charge(i_patno,
                                     i_meddate,
                                     my_pattype_flag,
                                     VA_METHODCD,
                                     VA_METHOD_SUGA,
                                     VA_METHOD_LIMITCD,
                                     a_orddata[i],
                                     t_orddata);

            if IsInjection(a_orddata[i].statcd) then begin
               //-----------------------------------
               //주사 처방 최대 일수 구한다
               //-----------------------------------               
               if nInject_MaxDay < a_orddata[i].dosday then
                  nInject_MaxDay := a_orddata[i].dosday;
            end;
         end;



         //----------------------------------------------------------
         //서울시장애인치과병원은 원내조제가 일단 없으므로
         //내복약 조제료, 외용약 조제료는 발생시키지 않도록 제외한다.
         //----------------------------------------------------------
     end;

     
     //------------------------------------------
     //주사 처방이 존재하는 경우 의약품관리료
     //------------------------------------------
     if nInject_MaxDay > 0 then begin
        //------------------------------------------
        //의약품 관리료가 이미 존재하는 경우는 pass
        //------------------------------------------
        bHasAL701 := False;
        for i := 0 to i_ordercount - 1 do begin
            if (a_orddata[i].statcd = '07') or (a_orddata[i].statcd = '7') then begin
               bHasAL701 := True;
               Break;
            end;
        end;

        if bHasAL701 then begin
           Add_Medicine_Storage_Charge(i_meddept,
                                       i_meddr,
                                       my_pattype_flag,
                                       Copy(i_meddate, 1, 10),
                                       nInject_MaxDay,
                                       t_orddata);
        end;
     end;
     //-------------------------------------------
     //약/주사 자동 생성 수가 처리 끝
     //-------------------------------------------


     //-------------------------------------------
     //검사의 Group처방을 처리
     //-------------------------------------------
     for i := 0 to i_ordercount - 1 do begin
         if a_orddata[i].recdtype = 'G' then begin
            //--------------------------------------------------
            //만약 현 record의 처방 수량이 0이면 pass한다.
            //--------------------------------------------------
            if (a_orddata[i].COUNT1 * a_orddata[i].DOSDAY) - a_orddata[i].RTNQRY = 0 then begin
               Continue;
            end;

            //-----------------------------------------------
            //그룹수가의 sub 수가를 구한다.
            //-----------------------------------------------
            Add_Child_Order(a_orddata[i].SUGACODE,              
                            my_pattype_flag,
                            my_age,
                            a_orddata[i],
                            t_orddata);
         end;
     end;

     
     //-------------------------------------------------------------------------
     //t_orddata의 자료를 a_orddata로 append
     //-------------------------------------------------------------------------
     added_order_cnt := Length(t_orddata);

     if added_order_cnt > 0 then begin
        //------------------------------------------------------------------
        //처방 array의 size를 추가로 등록되는 자동 수가의 갯수 만큼 늘린다.
        //------------------------------------------------------------------        
        SetLength(a_orddata, i_ordercount + added_order_cnt);

        //------------------------------------------------------
        //추가로 생성된 array의 데이터를 원래의 array로 push
        //------------------------------------------------------        
        for i := 0 to added_order_cnt - 1 do begin
            a_orddata[i + i_ordercount] := t_orddata[i];
        end;

        //------------------------------------------------------
        //새로 추가된 array를 반영한 처방 array의 갯수
        //------------------------------------------------------        
        i_ordercount := Length(a_orddata);
     end;

     SetLength(t_orddata, 0);      //clear

     
     //-----------------------------------------
     //감면코드에 의한 감면율
     //-----------------------------------------
     {
     if (i_dccode = '01') or (i_dccode = '1') then
        nDcRate := 20
     else if (i_dccode = '02') or (i_dccode = '2') then
          nDcRate := 50
     else if (i_dccode = '03') or (i_dccode = '3') then
          nDcRate := 100
     else if i_dccode = '11' then
          nDcRate := 100
     else if i_dccode = '12' then
          nDcRate := 100
     else
         nDcRate := 0;
     }

         

     //-------------------------------------------------------------------------
     //각 처방 계산
     //-------------------------------------------------------------------------
     for i := 0 to i_ordercount - 1 do begin
         //----------------------------------------------------------------------------
         //계산방법(총량계산) : 1회량올림인 경우 수량 반올림 (0: 없음, 2: 1일량 올림)
         //----------------------------------------------------------------------------
         if a_orddata[i].roundtyp = '1' then
            a_orddata[i].qty := funceil(a_orddata[i].qty);


         //-------------------------------------------
         //사용량,횟수로 계산하는 경우 일수는 1
         //-------------------------------------------
         if a_orddata[i].inputtyp = '2' then begin
            a_orddata[i].dosday := 1;
         end

         //-------------------------------------------
         //사용량으로만 계산하는 경우 횟수,일수는 1
         //-------------------------------------------
         else if a_orddata[i].inputtyp = '3' then begin
              a_orddata[i].count1 := 1;
              a_orddata[i].dosday := 1;
         end;

         //원외인 경우 단가 0
         if a_orddata[i].INSTAT >= '4' then begin
            a_orddata[i].price := 0;
         end;

         {
         if a_orddata[i].limitcd = 'G07' then
            G07_Cnt := G07_Cnt + 1;


         //-----------------------------------------
         //방사선 검사의 경우 child의 limitcd를 조회
         //-----------------------------------------
         if a_orddata[i].limitcd = 'G10' then
            G10_Qty := 2
         else
             G10_Qty := 1;
         }

         
         //--------------------------------------------------
         //G01 제한규정(동일부위체감,2회부터 체감적용)이고
         //--------------------------------------------------
         G01_Qty := 1;
         if a_orddata[i].limitcd = 'G01' then begin
            //-----------------------------------------------------------------
            //수량이 1 초과하는 경우는 6회 미만 까지는 50%, 6이상은 3으로 설정
            //-----------------------------------------------------------------
            G01_Qty :=  a_orddata[i].qty;
            if G01_Qty > 1 then
               G01_Qty := iif(G01_Qty <= 5, ((G01_Qty - 1) * 0.5) + 1, 3);
         end
         else
             G01_Qty := 1;
        

         //-------------------------
         //제한규정코드 return
         //-------------------------
         n_restrict_result := RestrictRule_Check(a_orddata,
                                                 i,
                                                 a_orddata[i].limitcd,
                                                 i_patno,
                                                 i_meddate,
                                                 a_orddata[i].sugacode,
                                                 a_orddata[i].execdate,
                                                 '정상');


         //---------------------------------------------------------------------
         //처치/재료의 경우
         //---------------------------------------------------------------------
         //P130400 : 산소1리터/분X1시간(자585주)
         {
         if a_orddata[i].ordcode = 'P130400' then begin
            a_orddata[i].anethmmt := FloatToStr(Round_Pos(StrToFloatDefNull(a_orddata[i].qty), 0));
            a_orddata[i].qty      := FloatToStr(Ceiling(StrToFloatDefNull(a_orddata[i].qty) / 10));
            a_orddata[i].price    := FloatToStr(Round_Pos(StrToFloatDefNull(a_orddata[i].incfee) / StrToFloatDefNull(a_orddata[i].calcrat), 0));
            a_orddata[i].c_dayqty := FloatToStr(Round_Pos(StrToFloatDefNull(a_orddata[i].qty) * StrToFloatDefNull(a_orddata[i].count1), 2));
         end;
         }


         //---------------------------------------------------------------------
         //마취 수량 계산
         //--------------------------------------------------------------------- 
         if IsAnesthesia(a_orddata[i].largcd, a_orddata[i].SUGACODE) then begin
            SetAnesthesia(a_orddata[i]);
         end

         
         //----------------------------------------------------
         //부수술인경우 50% 할인
         //----------------------------------------------------
         else if a_orddata[i].largcd = '08' then begin
               if a_orddata[i].MAINTYPE = '2' then begin
                  //진료에서 부수술설정 부분이 없음: 장애인치과 부수술 존재 여부 확인
               end; 
         end;


         //-----------------------------------
         //가산하는 경우 가산율 합을 구한다.
         //-----------------------------------
         v_sum_add_rate := GetAddRate(i_patno,
                                      my_age,
                                      a_orddata[i],
                                      v_base_add_rate,
                                      v_plus_add_rate);
         if v_sum_add_rate < 0 then begin
            MessageBox(mtError, '진료비 계산 중 가산율 계산에 실패하였습니다.', '환자의 생년월일을 확인하세요.(GetAddRate)', False);
            Result := -1;
            Exit;
         end;


         //----------------------------
         //가산된 base add qty   @@!!
         //----------------------------
         a_orddata[i].c_baddqty := GetBaseAddQty(v_sum_add_rate, n_restrict_result, a_orddata[i].limitrat);

         //-------------------------------------------------------------------
         //제한규정에서 보험100%로 설정된 경우는 급여구분을 보험100%으로 변경
         //-------------------------------------------------------------------
         if n_restrict_result = 3 then
            a_orddata[i].instat := '2';


         //------------------------------------------------------------------------
         //만약 비급여이고 jumsuyn이 점수가 아니고 단수처리(tranctyp)이 '9'인 경우
         //단가에서 1000원 미만은 버린다
         //------------------------------------------------------------------------
         if (a_orddata[i].INSTAT = '3') and (a_orddata[i].jumsuyn = 'Y') and (a_orddata[i].tranctyp = '9') then begin
            a_orddata[i].price := Trunc(a_orddata[i].price / 1000) * 1000;
         end; 

         //-------------------------------
         //가산금액 계산
         //-------------------------------
         //G01_Qty가 1이 아닌 경우는 방사선 G01체감 적용된 경우임.
         if (G01_Qty <> 0) and (G01_Qty <> 1) then
            a_orddata[i].c_baddamt := GetBaseAddAmtXR(a_orddata[i].c_baddqty,
                                                      a_orddata[i].price,
                                                      a_orddata[i].point_price,
                                                      a_orddata[i].jumsuyn,
                                                      G01_Qty)
         else
             a_orddata[i].c_baddamt := GetBaseAddAmt(a_orddata[i].c_baddqty,
                                                     a_orddata[i].price,
                                                     a_orddata[i].point_price,
                                                     a_orddata[i].jumsuyn);


         //-------------------------------------------------------
         //일일총사용량 계산(총량계산이 1일량올림 계산 포함)
         //-------------------------------------------------------
         a_orddata[i].c_dayqty  := GetDayQty(a_orddata[i].qty,
                                             a_orddata[i].count1,
                                             a_orddata[i].roundtyp);


         //----------------------------------------
         //반납수량이 있는 경우 반납수량을 적용 !!!
         //----------------------------------------         
         a_orddata[i].C_DAYQTY  := a_orddata[i].C_DAYQTY - a_orddata[i].RTNQRY;

         

         //---------------------------------------------------------------------
         //병원가산수량, 병원가산금액, 병원가산율 계산 부분
         //---------------------------------------------------------------------
         //----------------------------------------------------
         //일반환자이거나 비급여인경우는 병원가산을 0으로 한다.
         //----------------------------------------------------
         a_orddata[i].C_HOSPRAT := iif((my_pattype_flag = '5') or (a_orddata[i].instat = '3'), 0, my_hosprat);

         //------------------------------------------------
         //행위료가 아닌 경우의 병원 가산율은 0
         //------------------------------------------------
         a_orddata[i].C_HOSPRAT := iif(a_orddata[i].ingije = '2', a_orddata[i].C_HOSPRAT, 0);

         //------------------------------------------------
         //apply_hosp_rate는 * 이므로 1로, hosprat는 0으로
         //------------------------------------------------
         apply_hosp_rate := (100 + a_orddata[i].C_HOSPRAT) / 100;


         //병원가산 적용된 총 수량 = 가산적용된단위수량 * 일일총사용수량 * 병원가산율
         a_orddata[i].c_haddqty := Round_Pos(a_orddata[i].c_baddqty *
                                             a_orddata[i].c_dayqty *
                                             a_orddata[i].dosday *
                                             apply_hosp_rate, 2);

         //병원가산 적용된 총 금액
         a_orddata[i].c_haddamt := Round(Round_Pos(a_orddata[i].c_baddamt *
                                                   a_orddata[i].c_dayqty *
                                                   a_orddata[i].dosday *
                                                   apply_hosp_rate, 0));


         //가산없는 행위료는 병원가산을 하지 않는다. ???
         //=========>>확인후 처리===============================================>>>>>>>>>>>>>>>>>>>

         //G02(해부병리)의 횟수가 1~4이면 C5571추가, 5이상이면 C5572추가하나
         //수가코드에 C5571, C5572코드 없음.



         //-----------------------------------------------------------------
         //비급여 금액에 대해서는 감면률에 따른 감면 처리. 단 제증명을 제외
         //-----------------------------------------------------------------
         if a_orddata[i].DcCode = '' then
            a_orddata[i].DcCode := i_dccode;

         if not GetDcRate(a_orddata[i].DcCode, a_orddata[i].ORDDATE, nInsDcRate, nUniDcRate) then begin
            Result := -33333;
            Exit;
         end;


         //----------------------------------------------------------------------------------
         //종별가산에 의해 2:행위료로 된 내역만 할인. (1:재료대, 3:가산없는 행위료는 제외)
         //2010.01.25 심진양 확인
         //----------------------------------------------------------------------------------         
         if a_orddata[i].ingije = '2' then begin
            //---------------------
            //비급여는 할인
            //---------------------            
            if a_orddata[i].INSTAT = '3' then begin
               a_orddata[i].C_DCAMT := Round(a_orddata[i].C_HADDAMT * nUniDcRate / 100);

               //------------------------------------------------------
               //할인된 금액은 원단위 반올림 : 2010.01.25 심진양 확인
               //------------------------------------------------------
               a_orddata[i].C_DCAMT := Round(a_orddata[i].C_DCAMT / 10) * 10;
               //a_orddata[i].C_DCAMT := Round_10(a_orddata[i].C_DCAMT);           
            end;

               
            //------------------------------------------               
            //급여는 할인이 없어서 일단 remark 처리한다
            //------------------------------------------
            {
            if a_orddata[i].INSTAT = '1' then begin
               a_orddata[i].C_DCAMT := Round(a_orddata[i].C_HADDAMT * nInsDcRate / 100);
            }
         end;

         
         //-----------------------------------------------------------------
         //무료처리한 경우 금액은 0 처리
         //-----------------------------------------------------------------
         if a_orddata[i].FREEYN = 'Y' then begin
            a_orddata[i].C_HADDAMT := 0;
            a_orddata[i].C_BADDAMT := 0;
            a_orddata[i].C_DCAMT := 0; 
         end;
     end;
end;

procedure ClearSummary(var v_summary: AOrderSummary);
begin
     with v_summary do begin
          //급여            //비급여          //비급여할인
          SumJIN1 := 0;     SumJIN2 := 0;     SumJinDC := 0;    //진찰료
          SumMed1 := 0;     SumMed2 := 0;     SumMedDC := 0;    //투약료
          SumInj1 := 0;     SumInj2 := 0;     SumInjDC := 0;    //주사료
          SumAne1 := 0;     SumAne2 := 0;     SumAneDC := 0;    //마취료
          SumPht1 := 0;     SumPht2 := 0;     SumPhtDC := 0;    //이학요법료
          SumOpr1 := 0;     SumOpr2 := 0;     SumOprDC := 0;    //수술료
          SumTre1 := 0;     SumTre2 := 0;     SumTreDC := 0;    //처치료
          SumExm1 := 0;     SumExm2 := 0;     SumExmDC := 0;    //검사료
          SumXry1 := 0;     SumXry2 := 0;     SumXryDC := 0;    //방사선료
          SumCTR1 := 0;     SumCTR2 := 0;     SumCtrDC := 0;    //CT진단료
          SumMRI1 := 0;     SumMRI2 := 0;     SumMriDC := 0;    //MRI진단료
          SumSon1 := 0;     SumSon2 := 0;     SumSonDC := 0;    //초음파진단료
          SumPet1 := 0;     SumPet2 := 0;     SumPetDC := 0;    //PET진단료
          SumPro1 := 0;     SumPro2 := 0;     SumProDC := 0;    //보철료
          SumCor1 := 0;     SumCor2 := 0;     SumCorDC := 0;    //교정료
          SumMat1 := 0;     SumMat2 := 0;     SumMatDC := 0;    //재료대
          SumPap1 := 0;     SumPap2 := 0;     SumPapDC := 0;    //재증명료
          SumEtc1 := 0;     SumEtc2 := 0;     SumEtcDC := 0;    //기타진료비
          SumTot1 := 0;     SumTot2 := 0;     SumTotDC := 0;    //총합
     end;
end;

procedure ComputeSummary(a_orddata: AOrderDataArray;
                         var v_summary: AOrderSummary);
var
   i, i_ordcnt, n_accucd: Integer;
begin
     i_ordcnt := Length(a_orddata);

     ClearSummary(v_summary);

     for i := 0 to i_ordcnt - 1 do begin
         n_accucd := StrToIntDef(a_orddata[i].accucd, 99);

         //--------------------------------------------------------------------------------------------
         //할인금액은 비급여만 적용하므로 비급여가 아닌 급여로 온 경우 계산된 할은금액은 0으로 처리??
         //--------------------------------------------------------------------------------------------

         case n_accucd of
              //진찰료, 예약진찰료, 입원료, 중환자실료, 신생아관리료, 기타입원료, 의학품관리료, 병실차액
              1..8:
                  begin
                       v_summary.SumJIN1  := v_summary.SumJIN1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumJIN2  := v_summary.SumJIN2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumJinDC := v_summary.SumJinDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //투약 및 처방료
              9:  begin
                       v_summary.SumMed1  := v_summary.SumMed1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumMed2  := v_summary.SumMed2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumMedDC := v_summary.SumMedDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //주사료, 예방접종
              10, 11:
                  begin
                       v_summary.SumInj1  := v_summary.SumInj1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumInj2  := v_summary.SumInj2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumInjDC := v_summary.SumInjDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //마취료
              12: begin
                       v_summary.SumAne1  := v_summary.SumAne1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumAne2  := v_summary.SumAne2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumAneDC := v_summary.SumAneDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;


              //이학요법료, 정신요법료
              13: begin
                       v_summary.SumPht1  := v_summary.SumPht1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumPht2  := v_summary.SumPht2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumPhtDC := v_summary.SumPhtDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //수술료, 분만료
              15, 16:
                  begin
                       v_summary.SumOpr1  := v_summary.SumOpr1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumOpr2  := v_summary.SumOpr2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumOprDC := v_summary.SumOprDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //처치료
              17: begin
                       v_summary.SumTre1  := v_summary.SumTre1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumTre2  := v_summary.SumTre2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumTreDC := v_summary.SumTreDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //재료대
              20: begin
                       v_summary.SumMat1  := v_summary.SumMat1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumMat2  := v_summary.SumMat2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumMatDC := v_summary.SumMatDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //검사료, 의과검사료, 핵의학검사료
              21..23:
                  begin
                       v_summary.SumExm1  := v_summary.SumExm1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumExm2  := v_summary.SumExm2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumExmDC := v_summary.SumExmDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //방사선진단
              24: begin
                       v_summary.SumXry1  := v_summary.SumXry1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumXry2  := v_summary.SumXry2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumXryDC := v_summary.SumXryDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //CT진단료
              26: begin
                       v_summary.SumCTR1  := v_summary.SumCTR1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumCTR2  := v_summary.SumCTR2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumCTRDC := v_summary.SumCTRDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //MRI진단료
              27: begin
                       v_summary.SumMRI1  := v_summary.SumMRI1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumMRI2  := v_summary.SumMRI2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumMRIDC := v_summary.SumMRIDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //초음파진단료
              28: begin
                       v_summary.SumSon1  := v_summary.SumSon1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumSon2  := v_summary.SumSon2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumSonDC := v_summary.SumSonDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //재증명료
              31: begin
                       v_summary.SumPap1  := v_summary.SumPap1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumPap2  := v_summary.SumPap2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       //진단서 감면 없음
                       //v_summary.SumPapDC := v_summary.SumPapDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //보철료
              35: begin
                       v_summary.SumPro1  := v_summary.SumPro1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumPro2  := v_summary.SumPro2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumProDC := v_summary.SumProDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //교정료
              36: begin
                       v_summary.SumCor1  := v_summary.SumCor1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumCor2  := v_summary.SumCor2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumCorDC := v_summary.SumCorDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

              //PET진단료
              37: begin
                       v_summary.SumPet1  := v_summary.SumPet1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
                       v_summary.SumPet2  := v_summary.SumPet2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
                       v_summary.SumPetDC := v_summary.SumPetDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
                  end;

         //14: 정신요법료, 18:수혈료, 19:캐스트료, 25:방사선치료, 29: 식대,
         //30:보조기, //32: 전화료, 33: 이송료, 34:영안실/안치료, 99:기타
         else
              v_summary.SumEtc1  := v_summary.SumEtc1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
              v_summary.SumEtc2  := v_summary.SumEtc2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
              v_summary.SumEtcDC := v_summary.SumEtcDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
         end;

         v_summary.SumTot1  := v_summary.SumTot1  + iif(a_orddata[i].INSTAT = '1', a_orddata[i].C_HADDAMT, 0);
         v_summary.SumTot2  := v_summary.SumTot2  + iif(a_orddata[i].INSTAT = '1', 0, a_orddata[i].C_HADDAMT);
         v_summary.SumTotDC := v_summary.SumTotDC + iif(a_orddata[i].INSTAT = '3', a_orddata[i].C_DCAMT, 0);
     end;
end;

procedure ComputeReceipt(i_patno, i_pattype, i_typecd, i_meddate: string;
                         i_summary: AOrderSummary;
                         var v_ComputeResult: AComputeResult);
var
   rows, i: Integer;

   va_fromdate,
   va_medrat,
	 va_dhosprat,
	 va_dopownrat,
   va_orategubn: Variant;

   va_accucd,                        //
   va_ac_ownrat: Variant;            //

   //sum of both is equal to 급여총액 
   n_ins_general_amt: Integer;       //급여 중 일반 처방 총액
   n_ins_special_amt: Integer;       //급여 중 CT,MRI,PET 검사 총액

   n_special_rate: Integer;          //특수검사 본인부담율

   nCoin10: Integer;
begin
     with v_ComputeResult do begin
          InsAmt    := 0;            //급여 금액
          UniAmt    := 0;            //비급여 금액
          OwnInsAmt := 0;            //보험 본인부담금
          CutAmt    := 0;            //절사 금액
          CorInsAmt := 0;            //보험자 부담금
          TotalAmt  := 0;            //총금액
          OwnTotAmt := 0;            //본인부담금총액
          PreAmt    := 0;            //이미 받은 금액
          DcAmt     := 0;            //할인 금액
          HealthAmt := 0;            //건강생활유지비
          JangAmt   := 0;            //장애인기금
     end;

     v_ComputeResult.InsAmt   := Round_10(i_summary.SumTot1);                     //급여 합계
     v_ComputeResult.UniAmt   := i_summary.SumTot2;                               //비급여 함계
     v_ComputeResult.TotalAmt := v_ComputeResult.InsAmt + v_ComputeResult.UniAmt; //총금액

     
     n_ins_general_amt := v_ComputeResult.InsAmt;
     n_ins_special_amt := (i_summary.SumCtr1) +            //급여 CT 검사
                          (i_summary.SumMri1) +            //급여 MRI 검사 (may be zero)
                          (i_summary.SUmPet1);             //급여 PET 검사 (may be zero)
     n_ins_general_amt := v_ComputeResult.InsAmt - n_ins_special_amt;
     

     //-------------------------------------------------
     //본인부담율
     //-------------------------------------------------
     rows := CAL_DTA_CAPATTYT_QRY004(i_pattype,
	                                   i_typecd,
	                                   Copy(i_meddate, 1, 10),                    //fromdate
	                                   Copy(i_meddate, 1, 10),                    //todate
                                     va_fromdate,
	                                   va_medrat,
	                                   va_dhosprat,
	                                   va_dopownrat,
                                     va_orategubn);
     if rows < 0 then begin
        SQLError('CAL_DTA_CAPATTYT_QRY004');
        Exit;
     end

     else if rows = 0 then begin
          MessageBox(mtWarning, '환자 유형에 따른 본인부담율 정보를 가져올 수 없습니다',
                                '(' + i_pattype + '/' + i_typecd + '/' + i_meddate + ')', False);
          Exit;
     end;


     //--------------------------------------------------
     //특수검사 본인부담율 조회
     //--------------------------------------------------
     rows := apo_dta_capattdt_qry_K006(i_pattype,
                                       i_typecd,
                                       va_fromdate[0],
                                       'O',
                                       va_accucd,
                                       va_ac_ownrat);
     if rows < 0 then begin
        MessageBox(mtError, '환자 유형에 따른 누적분류별 본인부담율 정보를 가져올 수 없습니다.',
                            '(' + i_pattype + '/' + i_typecd + '/' + va_fromdate[0] + ')', False);
        Exit;
     end;

     
     //-----------------------------------------------------------------------     
     //조회결과가 0인것은 특수검사의 본인부담율을 따로 책정하지 않은 경우.
     //이경우 특수검사의 본인부담율은 외래 본인부담율을 따라간다.
     //-----------------------------------------------------------------------
     if rows = 0 then begin
        n_special_rate := StrToIntDef(va_dopownrat[0], -1);
        if n_special_rate < 0 then begin
           MessageBox(mtError, '외래 본인부담율이 잘못되어 있습니다.',
                               '(' + i_pattype + '/' + i_typecd + ':' + va_dopownrat[0] + ')', False);
           Exit;
        end;
     end


     //-----------------------------------------------------------------------
     //자료가 있는 경우 장애인치과병원에서 보유하고 있는 CT검사의 본인부담율을
     //우선 구한다.
     //-----------------------------------------------------------------------
     else begin
          for i := 0 to rows - 1 do begin
              //---------------------
              //CT검사
              //---------------------
              if va_accucd[i] = '26' then begin
                 //---------------------------
                 //특수검사 본인부담율
                 //---------------------------                 
                 n_special_rate := StrToIntDef(va_ac_ownrat[i], -1);
                 if n_special_rate < 0 then begin
                    MessageBox(mtError, 'CT검사의 본인부담율이 잘못되어 있습니다.',
                                        '(' + i_pattype + '/' + i_typecd + ':' + va_ac_ownrat[i] + ')', False);
                    Exit;
                 end;
                 Break;       //더 이상 for loop돌 필요 없음
              end;
          end;
     end;



     //우선 데이터 있는지 확인---------------------------------------------------------!!!!!!
     //CT, MRI, PET, Sono(?)검사는 각 유형에 따른 부담율이 있는지 확인하고 있으면 적용
     //    MRI, PET, SONO는 일단 없으므로 제외하고 CT만 적용
     //나머지는 기본 본인 부담율 적용


     //-------------------------------------------------
     //정액계산
     //-------------------------------------------------     
     if va_orategubn[0] = '1' then begin

        //---------------------------------------------------------------
        //원외처방전의 유무에 따라 (1000, 1500) or (1500, 2000)원 결정
        //---------------------------------------------------------------
        v_ComputeResult.OwnInsAmt := GetFixedCareFeeAmt(i_patno, i_meddate, StrToFloatDefNull(va_dopownrat[0]));
        v_ComputeResult.OnlyInsOwnAmt := v_ComputeResult.OwnInsAmt;

        //v_ComputeResult.OwnInsAmt := StrToFloatDefNull(va_dopownrat[0]);


        //----------------------------------------------------------------------
        //특수검사가 있는 경우 본인부담금에 특수검사의 본인부담액을 더한 값
        //----------------------------------------------------------------------
        if n_ins_special_amt > 0 then
           v_ComputeResult.OwnInsAmt := v_ComputeResult.OwnInsAmt
                                      + Trunc(Trunc_10(n_ins_special_amt * n_special_rate / 100));
     end


     //-------------------------------------------------
     //정률계산
     //-------------------------------------------------
     else begin
          //급여중 본인부담금 = 원미만 절사(급여총액 * 본인부담율 / 100)
          //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! <-------------TRUNC_10 확인
          v_ComputeResult.OwnInsAmt := Trunc(Trunc_10(n_ins_general_amt * StrToFloatDefNull(va_dopownrat[0]) / 100));

          if n_ins_special_amt > 0 then
             v_ComputeResult.OwnInsAmt := v_ComputeResult.OwnInsAmt
                                        + Trunc(Trunc_10(n_ins_special_amt * n_special_rate / 100));          
     end;


     //-------------------------------------------------
     //100원미만 절사하여 조합부담금에 추가
     //-------------------------------------------------
     nCoin10 := v_ComputeResult.OwnInsAmt - Trunc(v_ComputeResult.OwnInsAmt / 100) * 100;      //100원미만 금액
     v_ComputeResult.OwnInsAmt := v_ComputeResult.OwnInsAmt - nCoin10;
     //v_ComputeResult.CorInsAmt := v_ComputeResult.CorInsAmt + nCoin10;
     

     //-------------------------------------------------
     //보험자 부담금 = 급여 총액 - 급여 중 본인부담금
     //-------------------------------------------------     
     v_ComputeResult.CorInsAmt := v_ComputeResult.InsAmt - v_ComputeResult.OwnInsAmt;
     


     //-------------------------------------------------
     //dc : 할인에 대한 단수처리를 해야 하는데...
     //
     //-------------------------------------------------
     v_ComputeResult.DcAmt := Round(i_summary.SumTotDC / 100) * 100;            //10원단위 반올림
     //할인 처리 시 처방별 통계시 단수처리에 따른 할인금액 차이가 발생할 수 있다.


     
     //-------------------------------------------------
     //보호2종은 급여본인부담금은 장애인기금으로
     //-------------------------------------------------
     if IsDisabledCharge(i_pattype, i_typecd) then begin
        v_ComputeResult.JangAmt := v_ComputeResult.OwnInsAmt;
     end;


     //-------------------------------------------------
     //본인부담총액 = 급여 중 본인부담금 + 비급여총액
     //-------------------------------------------------
     v_ComputeResult.OwnTotAmt := v_ComputeResult.OwnInsAmt + v_ComputeResult.UniAmt;
end;

function GetPreRcpAmount(i_patno,
                         i_meddate: string): Integer;
var
   rows, i: Integer;
   va_rcpamt: Variant;
begin
     rows := APO_DTA_ACOEPAYT_QRY011(i_patno,
                                     i_meddate,
                                     va_rcpamt);
     if rows < 0 then begin
        SQLError('APO_DTA_ACOEPAYT_QRY011');
        Result := -999999;
     end

     else if rows = 0 then
          Result := -1

     else
         Result := StrToIntDef(va_rcpamt[0], 0);
end;

procedure ClearOrderData(var i_orderdata: AOrderData);
begin
     with i_orderdata do begin
          TABLENAME  := '';            
          ORDDATE    := '';            
          ORDSEQNO   := '';            
          MEDDEPT    := '';            
          SUGACODE   := '';            
          QTY        := 0;             
          COUNT1     := 0;             
          DOSDAY     := 0;             
          METHODCD   := '';            
          INSTAT     := '';            
          USERID     := '';            
          AN_START   := '';            
          AN_FINISH  := '';            
          ANETHMMT   := 0;             
          EXECDATE   := '';            
          INCOMDR    := '';            
          RTNQRY     := 0;             
          POHAMGU    := '';            
          FORMGUBN   := '';            
          NIGHTYPE   := '';            
          ACCUYN     := '';            
          TEEUPLT    := '';            
          TEEUPRT    := '';            
          TEEDWLT    := '';            
          TEEDWRT    := '';            
          TEEUPLTB   := '';            
          TEEUPRTB   := '';            
          TEEDWLTB   := '';            
          TEEDWRTB   := '';            
          EXCEPTCD   := '';            
          GYOBUNO    := '';            
          MAINTYPE   := '';
          SEQNO      := 0;
          ORDSERIAL  := 0;
          FREEYN     := 'N';

          ordcode    := '';

          fromdate   := '';                 
          statcd     := '';                 
          accucd     := '';                 
          largcd     := '';                 
          middcd     := '';                 
          ingije     := '';                 
          ininty     := '';                 
          recdtype   := '';                 
          prestype   := '';                 
          distill    := '';                 
          baserat    := 0;                  
          childrat   := 0;                  
          oldrat     := 0;                  
          childage   := 0;                  
          nigrat     := 0;                  
          holirat    := 0;                  
          price      := 0;                  
          incfee     := 0;                  
          icrmin     := 0;                  
          baseqty    := 0;                  
          indispty   := '';                 
          useunit    := '';                 
          sugagrp    := '';                 
          limitcd    := '';                 
          krname     := '';                 
          matchcd    := '';                 
          bdcode     := '';                 
          sutkflag   := '';                 
          jumsuyn    := '';                 
          gasanrat   := 0;                  
          convqty    := 0;                  
          roundtyp   := '';                 
          inputtyp   := '';                 
          calcrat    := 0;                  
          point_price:= 0;                  

          childtype  := '';                 
          addgubn    := '';                 
          limitrat   := 0;                  
          dostype    := '';                 

          ComputeIt  := False;              
          //DCIt       := False;
          RefundIt   := False;

          C_BADDQTY  := 0;                  
          C_BADDAMT  := 0;                  
          C_DAYQTY   := 0;                  
          C_HADDQTY  := 0;                  
          C_HADDAMT  := 0;                  
          C_HOSPRAT  := 0;                  
          C_DCAMT    := 0;
     end;
end;

function GetFixedCareFeeAmt(i_patno, i_meddate: string; i_baseamt: Integer): Integer;
var
   rows: Integer;

   vi_incnt,
   vi_outcnt: Integer;
begin
     {
     원내 직접조제    : 1500
     그 밖의 외래진료 : 2000
     - 원내 직접조제와 처방전 발급이 함께 이루어진 경우
     - 원내 직접조제 없이 처방전 발급만 이루어진 경우
     - 원내 직접조제 또는 처방전 발급이 없는 경우
     }

     rows := apo_dta_mdodgijt_qry_K007(i_patno,
                                       i_meddate,
                                       vi_incnt,
                                       vi_outcnt);
     if rows < 0 then begin
        //SQLError('apo_dta_mdodgijt_qry_K007');
        Result := -1;
        Exit;
     end;

     if rows = 0 then begin
        Result := 0;
        Exit;
     end;

     if (vi_incnt > 0) and (vi_outcnt = 0) then
        Result := i_baseamt + 500
     else
         Result := i_baseamt;
end;

procedure ClearComputeResult(var v_computeresult: AComputeResult);
begin
     with v_computeresult do begin
          InsAmt    := 0;       //급여 총액
          UniAmt    := 0;       //비급여 총액
          OwnInsAmt := 0;       //급여 중 본인 부담 총액
          CutAmt    := 0;       //절사금액
          CorInsAmt := 0;       //급여 중 보험회사 부담 총액
          TotalAmt  := 0;       //총진료비
          OwnTotAmt := 0;       //본인부담총액
          PreAmt    := 0;       //이미 납부한 금액
          JangAmt   := 0;       //장애인기금
          HealthAmt := 0;       //건강생활지원금
          DcAmt     := 0;       //할인금액
          OnlyInsOwnAmt := 0;   //급여중 본인부담액에서 특수검사를 제외한 본인부담금
     end;
end;

procedure ClearOrderArrayData(var v_orddataarray: AOrderDataArray);
var
   i, cnt: Integer;
begin
     cnt := Length(v_orddataarray);


     for i := 0 to cnt - 1 do
         ClearOrderData(v_orddataarray[i]);

     SetLength(v_orddataarray, 0);
end;

function GetDcRate(i_dccode, i_orddate: string; var v_insdcrate, v_UniDcRate: Integer): Boolean;
var
   rows, i: Integer;

   va_InsDcRate,
   va_UniDcRate: Variant;
begin
     rows := apo_dta_cadispct_qry_K019(i_dccode,
                                       i_orddate,
                                       va_InsDcRate,
                                       va_UniDcRate);
     if rows <= 0 then begin
        Result := False;
        Exit;
     end;

     v_InsDcRate := StrToIntDef(va_InsDcRate[0], -1);
     v_UniDcRate := StrToIntDef(va_UniDcRate[0], -1);

     Result := True;
end;

end.
