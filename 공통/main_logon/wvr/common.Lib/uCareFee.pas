unit uCareFee;

interface

uses SysUtils, Classes, DBTables, Variants, Dialogs;

function Set_CareFee(i_pattype,
                     i_typecd,
                     i_meddate,
                     i_fstmedty: string;
                     i_age: Integer;
                     i_addfee: Boolean;
                     var i_sugacode: string;
                     var i_amount: Double;
                     var i_reqamt,
                         i_ownamt: Integer): Boolean;

function Get_JinChal(i_sugacode,
                     i_pattype,
                     i_typecd,
                     i_meddate: string;
                     var o_amount: Double;
                     var o_reqamt: Integer;
                     var o_ownamt: Integer;
                     var o_spcamt: Integer):Boolean;

//------------------------------------------------------------------------------

implementation

uses uOcsLib, comfunc, uCalculateSub;

function Set_CareFee(i_pattype,
                     i_typecd,
                     i_meddate,
                     i_fstmedty: string;
                     i_age: Integer;
                     i_addfee: Boolean;
                     var i_sugacode: string;
                     var i_amount: Double;
                     var i_reqamt,
                         i_ownamt: Integer): Boolean;
var
   is_night,
   is_holiday: Boolean;

   SUGACODE_12,           //AA
   SUGACODE_3,            //초진,재진
   SUGACODE_45,           //09
   SUGACODE_6,            //6세미만, 장애인 정신지체 가산
   SUGACODE_7,            //야간,공휴 가산
   SUGACODE_8: string;    //not use

   i_spcamt: Integer;
begin
     //
     //
     //
     SUGACODE_12 := '';
     SUGACODE_3  := '';
     SUGACODE_45 := '';
     SUGACODE_6  := '';
     SUGACODE_7  := '';
     SUGACODE_8  := '';
     

     //------------------------
     //외래 초진료 AA
     //------------------------
     SUGACODE_12 := 'AA';


     //-----------------------------------------------------
     //초재진: 신환 or 초진이면 1, 재진이면 2
     //        초재진구분은 초재진코드과 동일하나
     //        신환은 초재진코드가 0이므로 1로 변경
     //-----------------------------------------------------
     SUGACODE_3  := iif(i_fstmedty = '0', '1', i_fstmedty);


     //------------------------
     //치과병원은 09
     //------------------------     
     SUGACODE_45 := '09';    


     //---------------------------------------------
     //6세미만 혹은 장애인(정신지체,뇌성마미) 가산
     //---------------------------------------------
     if i_age < 6 then
        SUGACODE_6 := '6';

     //----------------------------------------------------
     //정신지체나 뇌성마비이고 장애인증이 있는 경우의 가산
     //정신지체이고 뇌성마비의 경우 가산이 6세미만 가산보다
     //우선되도록 아래 부분에 처리
     //----------------------------------------------------     
     if i_addfee then
        SUGACODE_6 := '9';


     //-----------------------------------------
     //야간진료인 경우 산정코드 두번째 자리
     //-----------------------------------------
     is_night   := False;    //장애인치과는 무조건 주간
     is_holiday := False;    //장애인치과는 휴일 진료 없음
     
     SUGACODE_7 := iif(is_night, '1', iif(is_holiday, '5', ''));


     //산정첫번째 혹은 두번째 자리에 값이 있는 경우는 마지막 자리 0
     if (SUGACODE_6 <> '') or (SUGACODE_7 <> '') then
        SUGACODE_8 := '0'
     else
         SUGACODE_8 := '';

     //산정첫번째 자리에 값이 있고 두번째 자리는 없는 경우 두번째 자리 0
     if (SUGACODE_6 <> '') and (SUGACODE_7 = '') then
        SUGACODE_7 := '0';


     //---------------------------
     //
     //---------------------------
     i_sugacode := SUGACODE_12 + SUGACODE_3 + SUGACODE_45 + SUGACODE_6 + SUGACODE_7 + SUGACODE_8;


     //------------------------------------------
     //수가코드를 찾아서 접수비 계산
     //------------------------------------------
     Result := Get_JinChal(i_sugacode, i_pattype, i_typecd, i_meddate,
                           i_amount, i_reqamt, i_ownamt, i_spcamt);
end;

function Get_JinChal(i_sugacode,
                     i_pattype,
                     i_typecd,
                     i_meddate: string;
                     var o_amount: Double;
                     var o_reqamt: Integer;
                     var o_ownamt: Integer;
                     var o_spcamt: Integer):Boolean;
var
   v_pattype      : Variant;     //환자유형
   v_typecd       : Variant;     //유형보조
   v_fromdate     : Variant;     //수가적용시작일
   v_medrat       : Variant;     //진찰료본인부담율
   v_hosprat      : Variant;     //병원가산율
   v_opownrat     : Variant;     //외래본인부담율
   v_ipownrat     : Variant;     //입원본인부담율
   v_dhosprat     : Variant;     //치과 병원가산율
   v_dopownrat    : Variant;     //치과 외래 본인부담율
   v_dipownrat    : Variant;     //치과 입원 본인부담율
   v_jctrat       : Variant;     //진찰료중 계약처부담율
   v_sugaflag     : Variant;     //수가구분
   v_todate       : Variant;     //수가적용종료일
   v_editdate     : Variant;     //
   v_editid       : Variant;     //
   v_childage     : Variant;     //소아가산나이
   v_inspcamt     : Variant;     //보험특진료
   v_aispcamt     : Variant;     //보호특진료
   v_duspcamt     : Variant;     //산재특진료
   v_trspcamt     : Variant;     //자보특진료
   v_gnspcamt     : Variant;     //일반특진료
   v_inprice      : Variant;     //보험단가
   v_aiprice      : Variant;     //보호단가
   v_duprice      : Variant;     //산재단가
   v_trprice      : Variant;     //자보단가
   v_gnprice      : Variant;     //일반단가
   v_statcd       : Variant;     //통계분류
   v_accucd       : Variant;     //누적분류
   v_largcd       : Variant;     //대분류
   v_middcd       : Variant;     //중분류
   v_krname       : Variant;     //한글수가명
   v_up_per_point : Variant;     //점수당단가
   v_jumsuyn      : Variant;     //점수당단가사용

   select_idx     : integer;     //

   nPoint         : Double;

   res: Integer;
begin
     //----------------------------------
     //환자유형별 부담율
     //----------------------------------     
     res := CAL_DTA_CAPATTYT_QRY01(i_pattype,
                                   i_typecd,
                                   i_meddate,
                                   v_pattype,
                                   v_typecd,
                                   v_fromdate,
                                   v_medrat,        //진찰료 부담율
                                   v_hosprat,       //병원가산율
                                   v_opownrat,      //외래본인
                                   v_ipownrat,      //입원본인
                                   v_dhosprat,      //치과병원가산율
                                   v_dopownrat,     //치과외래본인급여
                                   v_dipownrat,     //치과입원본인
                                   v_jctrat,        //본인부담금중 계약처부담율
                                   v_sugaflag,      //수가적용구분
                                   v_todate,        //
                                   v_editdate,
                                   v_editid);
     if res < 0 then begin
        SQLError('CAL_DTA_CAPATTYT_QRY01');
        Result := False;
        Exit;
     end
     else if res = 0 then begin
          MessageBox(mtError, '유형별 부담율을 찾을 수 없습니다.[' + i_pattype + '/' + i_typecd + ']',
                              '진료비 계산에 실패하였습니다.', False);
          Result := False;                              
          Exit;
     end;

     select_idx := res -1;

     
     //수가 마스타
     res := CAL_DTA_ACSUGAMT_QRY02(i_sugacode,
                                   i_meddate,
                                   v_childage,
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
                                   v_statcd,
                                   v_accucd,
                                   v_largcd,
                                   v_middcd,
                                   v_krname,
                                   v_up_per_point,
                                   v_jumsuyn);
     if res < 0 then begin
        SQLError('CAL_DTA_ACSUGAMT_QRY02');
        Result := False;
        Exit;
     end
     else if res = 0 then begin
          MessageBox(mtError, '진찰료코드가 없습니다.[' + i_sugacode + ']',
                              '진료비 계산에 실패하였습니다.', False);
          Result := False;
          Exit;
     end;

     
     {
     gs_childage := v_childage[0];    //소아나이기준
     gs_statcd   := v_statcd[0];        //통계분류코드
     gs_accucd   := v_accucd[0];        //누적분류코드
     gs_largcd   := v_largcd[0];        //대분류
     gs_middcd   := v_middcd[0];        //중분류
     }

     nPoint := StrToFloat(v_up_per_point[0]);
     case strtoint(v_sugaflag[select_idx]) of
          1: begin
                  o_spcamt := strtoint(v_inspcamt[0]);                                //보험지정진료정액
                  o_amount := round_10(StrToFloat(v_inprice[0]) * nPoint);
                  o_ownamt := trunc((o_amount * strtoint(v_medrat[0]) / 100)/10)*10;  //본인부담 := 보험단가(금액) * 유형별부담율
                  o_reqamt := trunc(o_amount - o_ownamt);                             //조합부담 := 보험단가(금액) - 본인부담
             end;
          2: begin
                  o_spcamt := strtoint(v_aispcamt[0]);                                //보호지정진료정액
                  o_amount := round_10(StrToFloat(v_aiprice[0])  * nPoint);
                  o_ownamt := trunc((o_amount * strtoint(v_medrat[0]) / 100)/10)*10;  //본인부담 := 보험단가(금액) * 유형별부담율
                  o_reqamt := trunc(o_amount - o_ownamt);                             //조합부담 := 보험단가(금액) - 본인부담
             end;
          3: begin
                  o_spcamt := strtoint(v_duspcamt[0]);                                //산재지정진료정액
                  o_amount := round_10(StrToFloat(v_duprice[0])  * nPoint);
                  o_ownamt := trunc((o_amount * strtoint(v_medrat[0]) / 100)/10)*10;  //본인부담 := 보험단가(금액) * 유형별부담율
                  o_reqamt := trunc(o_amount - o_ownamt);                             //조합부담 := 보험단가(금액) - 본인부담
             end;
          4: begin
                  o_spcamt := strtoint(v_trspcamt[0]);                                //자보지정진료정액
                  o_amount := round_10(StrToFloat(v_trprice[0])  * nPoint);
                  o_ownamt := 0;
                  o_reqamt := trunc(o_amount);
             end;
          5: begin
                  o_spcamt := strtoint(v_gnspcamt[0]);                                //일반지정진료정액
                  o_amount := round_10(StrToFloat(v_gnprice[0]) * nPoint);
                  o_ownamt := trunc((o_amount * strtoint(v_medrat[0]) / 100)/10)*10;  //본인부담 := 보험단가(금액) * 유형별부담율
                  o_reqamt := trunc(o_amount - o_ownamt);
             end;
     end;

     result := True;
end;

end.
