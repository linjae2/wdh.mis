{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 연말정산처리                                        |
|    3. PROGRAM    명  : 연말정산 후 세금징수처리                            |
|    4. PROGRAM    ID  : gby_p_02.pc                                         |
|    5. 작   성    일  : 1999.10.07              작 성 자 : 권혁준           |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
|    9. 수         정  :                                                     |
*****************************************************************************/}
unit gby_p_02;

interface


uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;


var
     ///*  ACCEPT 변수 */
     ADJ_CLS        : String;    //*  정산처리 구분 1: 정산 2:개인? */
     ADJ_DT         : String;    //*  연말정산일                */
     PAY_DT         : String;    //*  급여일자                  */
     JOBTYPE1_CD    : String;    //*  대분류 직종코드           */
     PLUS_MINUS     : String;    //*  ( + or - 작업 )           */
     ID_CALC        : String;    //*  정산계산 개인번호         */
     ID_WK          : String;    //*  작업자 개인번호           */
     c_CTMP1        : String;    //* TEMP VARIABLE 1            */
     c_CTMP2        : String;    //* TEMP VARIABLE 2            */
     i_NTMP1        : Double;    //*  interger temp             */
     i_NTMP2        : Double;    //*  interger temp             */
     i_NTMP3        : Double;    //*  interger temp             */
     i_NTMP4        : Double;    //*  interger temp             */
     i_FTMP1        : Double;    //*  float temp                */
     errormsg       : String;
     g_error        : Double;
     m_Item_List    : TStringList;
     m_Memo         : TMemo;
     m_ListBox      : TListBox;

     Function gby_calc02_proc( iadj_dt     ,
                               ipay_dt     ,
                               ijobtype1_cd,
                               iplus_minus ,
                               ROW_CNT      : String;
                               ITEM_LIST    : TStringList;
                               iid_wk       : String ;
                               iMemo        : TMemo;
                               iListBox     : TListBox ) : Double;
     Function update_tax_gbmosalt : Boolean;
     Function fn_extract_tax : Double;
     Procedure fn_calc_tmo;
     Function fn_update_mos : Boolean;

implementation

uses mUtils,GBDMT;

{/*----------------------------------------------------------------------------*
     MAIN  MODULE - 세금 계산
 *----------------------------------------------------------------------------*/}
Function gby_calc02_proc( iadj_dt     ,
                          ipay_dt     ,
                          ijobtype1_cd,
                          iplus_minus ,
                          ROW_CNT      : String;
                          ITEM_LIST    : TStringList;
                          iid_wk       : String ;
                          iMemo        : TMemo;
                          iListBox     : TListBox ) : Double;
var
     i, count : integer;
     fail_sum : Double;
begin
     fail_sum := 0;
     ADJ_DT := iadj_dt;
     PAY_DT := ipay_dt;
     JOBTYPE1_CD := ijobtype1_cd;
     PLUS_MINUS :=  iplus_minus;
     ID_WK :=  iid_wk;
     m_Item_List    := ITEM_LIST;
     m_Memo         := iMemo;
     m_ListBox      := iListBox;

     count := StrToInt(ROW_CNT);

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query1.LockType := ltBatchOptimistic;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType := ltBatchOptimistic;
     Query4 := TADOQuery.Create(Application);
     Query4.Connection := GBDMS.ADOConnection1;
     Query4.LockType := ltBatchOptimistic;



     if ( count > 0  ) then ///**일부 수정**/
     begin
          ///* 개인번호 갯수 만큼 루프를 돌린다 */
          for i := 0  to m_Item_List.Count - 1 do
          begin
             ID_CALC := '';
             ID_CALC := Trim(m_Item_List.Strings[i]);
             fail_sum := fn_extract_tax;
         end;
     end
     else ///**전체 수정**/
     begin
         ID_CALC := '';
         fail_sum := fn_extract_tax;
     end;

     errormsg := FloatToStr(fail_sum) + ' 건 저장 실패';
     Result :=  fail_sum;
end;


{/*----------------------------------------------------------------------------*
 *    연말정산 계산                                                                *
 *----------------------------------------------------------------------------*/}
Function fn_extract_tax : Double;
var
     fail_cnt : Double;
begin
     fail_cnt := 0;

     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  /*+ rule */                               ');
          Sql.Add('          ID            tmo_ID          ,  /*개인번호        */ ');
          Sql.Add('          PY_TAX_D      tmo_PY_TAX_D    ,  /*급여세액공제     41    PY02-AMT(41)*/ ');
          Sql.Add('          PY_FUND_MN    tmo_PY_FUND_MN  ,  /*급여기금출연금   42    PY02-AMT(42)*/ ');
          Sql.Add('          PY_GATAX_C    tmo_PY_GATAX_C  ,  /*갑근세징수액     43    PY02-AMT(43)*/ ');
          Sql.Add('          PY_RES_TAX    tmo_PY_RES_TAX  ,  /*급여주민세       44    PY02-AMT(44)*/ ');
          Sql.Add('          RURAL_TAX     tmo_RURAL_TAX   ,  /*농어촌특별세     52    PY02-AMT(52)*/ ');
          Sql.Add('          D_MONY_SUM    tmo_D_MONY_SUM  ,  /*공제액계         76    PY02-AMT(76)*/ ');
          Sql.Add('          PY_T_SUM      tmo_PY_T_SUM    ,  /*급여총액         77    PY02-AMT(77)*/ ');
          Sql.Add('          NETINCOM      tmo_NETINCOM       /*실수령액         78    PY02-AMT(78)*/ ');
          Sql.Add('    FROM  GBMOSALT                                    ');
          Sql.Add('   WHERE  PY_DT       = ' + '''' + Trim(PAY_DT) + ''' ');
          Sql.Add('     AND  PY_CD       = ''1''                         ');
          Sql.Add('     AND  HOSPI_CLS   = ''1''                         ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('     AND  ID = ISNULL( ' + '''' + Trim(ID_CALC) + ''', ID ) ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          m_Memo.Refresh;
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          While Not Query1.Eof do
          begin
               Query1.Edit;
               fn_calc_tmo;
               Query1.Post;                   ///* 차감부분 계산                        */

               if ( fn_update_mos = False ) then  ///*계산내역 저장. 실패값은 + 시킨다.*/
                    fail_cnt := fail_cnt + 1;
               Query1.Next;
          end;  ///* end of while- 모든 해당직원의 연말정산을 계산한다. */
     end;
     Result := fail_cnt;
end;

{/*----------------------------------------------------------------------------*
 *    연말정산 후 세금징수처리를 한다.                                        *
 *----------------------------------------------------------------------------*/}
Procedure fn_calc_tmo;
begin
     i_NTMP1 := 0 ;
     i_NTMP2 := 0;
     i_NTMP3 := 0 ;
     i_NTMP4 := 0;

     //**--------------------------------*
     //      연말정산테이블 READ
     //*--------------------------------*/
     with Query2 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT SVG_TAX_DM  tad_SVG_TAX_DM,     /* 저축세액공제기금         37  */ ');
          Sql.Add('          GAP_JITAX   tad_GAP_JITAX ,     /* 차감징수소득세           55  */ ');
          Sql.Add('          GAP_JSTAX   tad_GAP_JSTAX ,     /* 차감징수농어촌특별세     56  */ ');
          Sql.Add('          GAP_JRTAX   tad_GAP_JRTAX ,     /* 차감징수주민세           57  */ ');
          Sql.Add('          SPARE1      tad_SPARE1          /* 예비1                    59  */ ');
          Sql.Add('   FROM GBYRADJT                     ');
          Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJ_DT) + '''   ');
          Sql.Add('     AND ID     = ' + '''' + Trim(Query1.FieldByName('tmo_ID').AsString) + '''  ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          m_Memo.Refresh;
          Open;
     end;
     ///*--------------------------------*
     //     공제액계　재계산
     // *--------------------------------*/
     //dce_dbgwrite (DCE_LOG_ERROR,"<공제액계　재계산>. ID = %s, PLUS_MINUS = %s\n",
     //                                             tmo_ID.arr,  PLUS_MINUS.arr );
     if ( PLUS_MINUS = '0' ) then
          Query1.FieldByName('tmo_D_MONY_SUM').AsFloat  :=  Query1.FieldByName('tmo_D_MONY_SUM').AsFloat +
                                                            (Query2.FieldByName('tad_GAP_JITAX').AsFloat +
                                                             Query2.FieldByName('tad_GAP_JSTAX').AsFloat +
                                                             Query2.FieldByName('tad_GAP_JRTAX').AsFloat )
     else
          Query1.FieldByName('tmo_D_MONY_SUM').AsFloat  :=  Query1.FieldByName('tmo_D_MONY_SUM').AsFloat -
                                                            (Query2.FieldByName('tad_GAP_JITAX').AsFloat +
                                                             Query2.FieldByName('tad_GAP_JSTAX').AsFloat +
                                                             Query2.FieldByName('tad_GAP_JRTAX').AsFloat ) ;


     ///*--------------------------------*
     //     실수령액　재계산
     // *--------------------------------*/
     Query1.FieldByName('tmo_NETINCOM').AsFloat := ( Query1.FieldByName('tmo_PY_T_SUM').AsFloat - Query1.FieldByName('tmo_D_MONY_SUM').AsFloat );


     ///*--------------------------------*
     //     급여갑근세　징수
     // + :    ADD         PY06-AMT(55)    TO      PY02-AMT(43).
     // - :    COMPUTE     PY02-AMT(43)    =   PY02-AMT(43) - PY06-AMT(55).
     // *--------------------------------*/
     //dce_dbgwrite (DCE_LOG_ERROR,"<급여 갑근세징수1>. ID = %s, tmo_PY_GATAX_C = %d, tad_GAP_JITAX = %d\n",
     //                                             tmo_ID.arr,  tmo_PY_GATAX_C ,     tad_GAP_JITAX  );
     if ( PLUS_MINUS = '0' ) then
          Query1.FieldByName('tmo_PY_GATAX_C').AsFloat  := Query1.FieldByName('tmo_PY_GATAX_C').AsFloat + Query2.FieldByName('tad_GAP_JITAX').AsFloat

          //dce_dbgwrite (DCE_LOG_ERROR,"<급여 갑근세징수2>. ID = %s, tmo_PY_GATAX_C = %d, tad_GAP_JITAX = %d\n",
          //                                        tmo_ID.arr,  tmo_PY_GATAX_C ,     tad_GAP_JITAX  );
     else
          Query1.FieldByName('tmo_PY_GATAX_C').AsFloat :=  ( Query1.FieldByName('tmo_PY_GATAX_C').AsFloat - Query2.FieldByName('tad_GAP_JITAX').AsFloat ) ;
          //dce_dbgwrite (DCE_LOG_ERROR,"<급여 갑근세징수3>. ID = %s, tmo_PY_GATAX_C = %d, tad_GAP_JITAX = %d\n",
          //                                        tmo_ID.arr,  tmo_PY_GATAX_C ,     tad_GAP_JITAX  );

     ///*--------------------------------*
     //     급여주민세　징수
     //0031300     ADD         PY06-AMT(57)    TO      PY02-AMT(44).
     // *--------------------------------*/
     //dce_dbgwrite (DCE_LOG_ERROR,"<급여 주민세징수1>. ID = %s, tmo_PY_RES_TAX = %d, tad_GAP_JRTAX = %d\n",
     //                                             tmo_ID.arr,  tmo_PY_RES_TAX ,     tad_GAP_JRTAX  );
     if ( PLUS_MINUS =  '0' ) then
          Query1.FieldByName('tmo_PY_RES_TAX').AsFloat := Query1.FieldByName('tmo_PY_RES_TAX').AsFloat +  Query2.FieldByName('tad_GAP_JRTAX').AsFloat
          //dce_dbgwrite (DCE_LOG_ERROR,"<급여 주민세징수2>. ID = %s, tmo_PY_RES_TAX = %d, tad_GAP_JRTAX = %d\n",
          //                                            tmo_ID.arr,  tmo_PY_RES_TAX ,     tad_GAP_JRTAX  );
     else
         Query1.FieldByName('tmo_PY_RES_TAX').AsFloat :=  ( Query1.FieldByName('tmo_PY_RES_TAX').AsFloat - Query2.FieldByName('tad_GAP_JRTAX').AsFloat ) ;
         //dce_dbgwrite (DCE_LOG_ERROR,"<급여 주민세징수3>. ID = %s, tmo_PY_RES_TAX = %d, tad_GAP_JRTAX = %d\n",
         //                                             tmo_ID.arr,  tmo_PY_RES_TAX ,     tad_GAP_JRTAX  );


     ///*--------------------------------*
     //     농어촌　특별세
     // 0031700     ADD         PY06-AMT(56)    TO      PY02-AMT(52).
     // *--------------------------------*/
     if ( PLUS_MINUS = '0' ) then
          Query1.FieldByName('tmo_RURAL_TAX').AsFloat := Query1.FieldByName('tmo_RURAL_TAX').AsFloat +  Query2.FieldByName('tad_GAP_JSTAX').AsFloat
     else
          Query1.FieldByName('tmo_RURAL_TAX').AsFloat :=  ( Query1.FieldByName('tmo_RURAL_TAX').AsFloat - Query2.FieldByName('tad_GAP_JSTAX').AsFloat ) ;


     ///*--------------------------------*
     //     기금출연금　정산후　환불
     // *--------------------------------*/
     //ddce_dbgwrite (DCE_LOG_ERROR,"<기금출연금1>. ID = %s, tad_SVG_TAX_DM = %d, tmo_PY_FUND_MN = %d, tmo_D_MONY_SUM = %d, tmo_NETINCOM = %d\n",
     //                                    tmo_ID.arr,  tad_SVG_TAX_DM ,     tmo_PY_FUND_MN ,     tmo_D_MONY_SUM ,     tmo_NETINCOM  );
     if ( PLUS_MINUS = '0' ) then
     begin
          if ( Query2.FieldByName('tad_SVG_TAX_DM').AsFloat < 0 ) then
          begin
               Query1.FieldByName('tmo_PY_FUND_MN').AsFloat := Query1.FieldByName('tmo_PY_FUND_MN').AsFloat + Query2.FieldByName('tad_SVG_TAX_DM').AsFloat;
               Query1.FieldByName('tmo_D_MONY_SUM').AsFloat := Query1.FieldByName('tmo_D_MONY_SUM').AsFloat + Query2.FieldByName('tad_SVG_TAX_DM').AsFloat ;
               Query1.FieldByName('tmo_NETINCOM').AsFloat   := Query1.FieldByName('tmo_NETINCOM').AsFloat   + Query2.FieldByName('tad_SVG_TAX_DM').AsFloat ;
          end;
     end
     else
     begin
          if ( Query2.FieldByName('tad_SVG_TAX_DM').AsFloat < 0 ) then
          begin
               Query1.FieldByName('tmo_PY_FUND_MN').AsFloat := Query1.FieldByName('tmo_PY_FUND_MN').AsFloat - Query2.FieldByName('tad_SVG_TAX_DM').AsFloat ;
               Query1.FieldByName('tmo_D_MONY_SUM').AsFloat := Query1.FieldByName('tmo_D_MONY_SUM').AsFloat - Query2.FieldByName('tad_SVG_TAX_DM').AsFloat ;
               Query1.FieldByName('tmo_NETINCOM').AsFloat   := Query1.FieldByName('tmo_NETINCOM').AsFloat   - Query2.FieldByName('tad_SVG_TAX_DM').AsFloat ;
          end;
     end;

end;


{/*----------------------------------------------------------------------------*
 *           연말정산 계산 실적 저장                                          *
 *----------------------------------------------------------------------------*/}
Function fn_update_mos : Boolean;
var
     i_Result : Boolean;
begin
     i_Result := update_tax_gbmosalt;  ///*     월별급여 table              */

    if ( i_Result = False ) then
    begin
        errormsg := '(update 실패) ID = ' + Query1.FieldByName('tmo_ID').AsString + ')';
        m_ListBox.Items.Add(errormsg);
        m_ListBox.Refresh;
        Result := False;
    end
    else
    begin
        errormsg := '(update 성공) ID = ' + Query1.FieldByName('tmo_ID').AsString + ')';
        m_ListBox.Items.Add(errormsg);
        m_ListBox.Refresh;
        Result := True;
    end;
end;

{/*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*/}
Function update_tax_gbmosalt : Boolean;
var
     Result_Value : Boolean;
begin
     Try
          with Query2 do
          begin
               Sql.Clear;
               Sql.Add('  UPDATE  GBMOSALT SET                                                        ');
               Sql.Add('      D_MONY_SUM      =  ' + Query1.FieldByName('tmo_D_MONY_SUM').AsString + ' ,  /*공제액계         76    PY02-AMT(76)*/  ');
               Sql.Add('      NETINCOM        =  ' + Query1.FieldByName('tmo_NETINCOM').AsString   + ' ,  /*실수령액         78    PY02-AMT(78)*/  ');
               Sql.Add('      PY_GATAX_C      =  ' + Query1.FieldByName('tmo_PY_GATAX_C').AsString + ' ,  /*갑근세징수액     43    PY02-AMT(43)*/  ');
               Sql.Add('      PY_RES_TAX      =  ' + Query1.FieldByName('tmo_PY_RES_TAX').AsString + ' ,  /*급여주민세       44    PY02-AMT(44)*/  ');
               Sql.Add('      RURAL_TAX       =  ' + Query1.FieldByName('tmo_RURAL_TAX').AsString  + ' ,  /*농어촌특별세     52    PY02-AMT(52)*/  ');
               Sql.Add('      PY_FUND_MN      =  ' + Query1.FieldByName('tmo_PY_FUND_MN').AsString + ' ,  /*급여기금출연금   42    PY02-AMT(42)*/  ');
               Sql.Add('      EDIT_DT         =  CONVERT(CHAR(8),GETDATE(),112),  ');
               Sql.Add('      EDIT_ID         =  ' + '''' + Trim(ID_WK) + '''  ');
               Sql.Add('  WHERE PY_DT       = ' + '''' + Trim(PAY_DT) + '''       ');
               Sql.Add('    AND PY_CD       = ''1''         ');
               Sql.Add('    AND HOSPI_CLS   = ''1''         ');
               Sql.Add('    AND ID          = ' + '''' + Trim(Query1.FieldByName('tmo_ID').AsString) + '''        ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               m_Memo.Refresh;
               ExecSql;
               Result_Value := True;
               m_ListBox.Items.Add(Trim(Query1.FieldByName('tmo_ID').AsString) + '  성공이당....');
               m_ListBox.Refresh;
          end;
     Except
           on E: Exception  do begin
               Result_Value := False;
               m_ListBox.Items.Add(Trim(Query1.FieldByName('tmo_ID').AsString) + '  실패양.....');
               m_ListBox.Refresh;
           end;
     end;

     Result := Result_Value;
end;



                          
end.
