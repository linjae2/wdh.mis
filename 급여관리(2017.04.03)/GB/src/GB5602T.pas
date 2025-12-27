unit GB5602T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, DB, Grids, DBGrids, ADODB, Buttons, ExtCtrls;

type
  TGB5602S = class(TForm)
    GroupBox1: TGroupBox;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    UpdateQuery: TADOQuery;
    bbt_Exit: TBitBtn;
    bbt_GBA_P_01: TBitBtn;
    BitBtn1: TBitBtn;
    ADOQuery1: TADOQuery;
    Label1: TLabel;
    Label2: TLabel;
    sg1: TRadioGroup;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_GBA_P_01Click(Sender: TObject);
  private
    { Private declarations }
    procedure Prc_Select_gbyradjt;
    Function Select_NewTableData_Checking(sid,adjmt_dt : String) : String;
    procedure sg_ItemIndex0_Prc;
  public
    { Public declarations }
  end;

var
  GB5602S: TGB5602S;

implementation

{$R *.dfm}

uses mUtils, GBDMT ;

procedure TGB5602S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGB5602S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;


procedure TGB5602S.Prc_Select_gbyradjt;
begin
  with CDSet1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT * FROM GBYRADJT');
    Sql.Add('WHERE ADJMT_DT LIKE ''2005%'' ');
    //Sql.Add(' AND  ID IN (''D0004'',''D0009'') ');
    Sql.Add('ORDER BY ID,ADJMT_DT ');
    Open;
  end;
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT count(*) FROM GBYRADJT');
    Sql.Add('WHERE ADJMT_DT LIKE ''2005%'' ');
    Open;
    Label1.Caption := Fields[0].AsString;
  end;
end;
procedure TGB5602S.BitBtn1Click(Sender: TObject);
begin
  UpdateQuery.Active := False;
  UpdateQuery.Active := True;
  if sg1.ItemIndex = 0 then
  Prc_Select_gbyradjt;
end;

procedure TGB5602S.sg_ItemIndex0_Prc;
begin
  with CDSet1 do
  begin
    First;;
    While Not Eof do
    begin
      //if Trim(Select_NewTableData_Checking(CDSet1.FieldByName('ID').AsString,CDSet1.FieldByName('ADJMT_DT').AsString)) <> '' then
      //   UpdateQuery.Edit
      //else
         UpdateQuery.Append;

        UpdateQuery.FieldByName('ID').AsString :=             CDSet1.FieldByName('ID').AsString      ; //* 개인번호  */
        UpdateQuery.FieldByName('ADJMT_DT').AsString := 			CDSet1.FieldByName('ADJMT_DT').AsString  	; //* 정산일자 */
        UpdateQuery.FieldByName('JOBTYPE_CD').AsString := 		CDSet1.FieldByName('JOBTYPE_CD').AsString  ; //* 직종코드 */
        UpdateQuery.FieldByName('NM').AsString :=             CDSet1.FieldByName('NM').AsString      ; //* 성명 */
        UpdateQuery.FieldByName('SSN').AsString :=           CDSet1.FieldByName('SSN').AsString     ; //* 주민등록번호 */
        UpdateQuery.FieldByName('JOBTYPE1_CD').AsString :=   CDSet1.FieldByName('JOBTYPE1_CD').AsString  ; //* 직종 분류 */
        UpdateQuery.FieldByName('POSRK_CD').AsString :=      CDSet1.FieldByName('POSRK_CD').AsString; //* 직급 코드 */
        UpdateQuery.FieldByName('PYSTEP').AsString :=        CDSet1.FieldByName('NEW_PYSTEP').AsString  ; //* 호봉 */
        UpdateQuery.FieldByName('COST_UNT_CD').AsString :=   CDSet1.FieldByName('COST_UNT_CD').AsString  ; //* 근무부서 */
        UpdateQuery.FieldByName('ADDR_ZIP').AsString :=      CDSet1.FieldByName('ADDR_ZIP').AsString; //* 우편번호 */
        UpdateQuery.FieldByName('ADDR1').AsString :=          CDSet1.FieldByName('ADDR2').AsString ; //* 주소 */
        UpdateQuery.FieldByName('ADDR2').AsString :=          CDSet1.FieldByName('ADDR').AsString    ; //* 주소 */
        UpdateQuery.FieldByName('IN_HOSPI_DT').AsString := 	 CDSet1.FieldByName('IN_HOSPI_DT').AsString  ; //* 입사일자 */
        UpdateQuery.FieldByName('HOUSE_CHK').AsInteger := 		CDSet1.FieldByName('F_HUSEH').AsInteger  	;  //세대주
        UpdateQuery.FieldByName('WOMAN_CHK').AsInteger := 		CDSet1.FieldByName('WOMAN_D_CLS').AsInteger  	;  //부녀자공제
        UpdateQuery.FieldByName('MATE_CHK').AsInteger := 		CDSet1.FieldByName('SPSE').AsInteger  	;   //배우자공제
        UpdateQuery.FieldByName('OTHER_CHK').AsInteger := 	 0;//	CDSet1.FieldByName('OTHER_CHK').AsInteger  	;  //다른소득자
        UpdateQuery.FieldByName('TOGETHER').AsInteger := 		CDSet1.FieldByName('WOMAN_D_CLS').AsInteger  	;   //맞벌이
        UpdateQuery.FieldByName('MATE_VAL').AsInteger := 		CDSet1.FieldByName('SPSE').AsInteger  	;   //배우자공제인원수
        UpdateQuery.FieldByName('SPSE_VAL').AsInteger := 		CDSet1.FieldByName('DTAX_SPRT').AsInteger  	;   //부양가족수
        UpdateQuery.FieldByName('OLD60_VAL').AsInteger := 		CDSet1.FieldByName('ROLD_SPRT').AsInteger  	;  //경로(60)
        UpdateQuery.FieldByName('OLD70_VAL').AsInteger := 		CDSet1.FieldByName('ROLD_SPRT2').AsInteger  	;  //경로(70)
        UpdateQuery.FieldByName('SPRT_VAL').AsInteger := 		CDSet1.FieldByName('CRIPPLE').AsInteger  	;   //장애
        UpdateQuery.FieldByName('CHILD_VAL').AsInteger := 		CDSet1.FieldByName('BRNGUP').AsInteger  	;  //자녀양육 인원수

        UpdateQuery.FieldByName('GUI_FDT').AsString := 			CDSet1.FieldByName('GUI_FDT').AsString  		; //* 귀속년도 시작일자 */
        UpdateQuery.FieldByName('GUI_TDT').AsString := 			CDSet1.FieldByName('GUI_TDT').AsString  		; //* 쉬속년도 종료일자 */
        UpdateQuery.FieldByName('GDI_FDT').AsString := 			'';//CDSet1.FieldByName('GDI_FDT').AsString  		; //* 감면기간 시작일자 */
        UpdateQuery.FieldByName('GDI_TDT').AsString := 			'';//CDSet1.FieldByName('GDI_TDT').AsString  		; //* 감면기간 종료일자 */

        UpdateQuery.FieldByName('NOW_P_SUM').AsFloat := 			CDSet1.FieldByName('NOW_PY_SUM').AsFloat  		; //* 현근무지 급여 총액 */
        UpdateQuery.FieldByName('NOW_B_SUM').AsFloat := 			CDSet1.FieldByName('NOW_B_SUM').AsFloat  		; //* 현근무지 상여 총액 */
        UpdateQuery.FieldByName('NOW_PB_SUM').AsFloat := 		0;//CDSet1.FieldByName('NOW_PB_SUM').AsFloat  	; //* 현근무지 인정상여 총액 */

        UpdateQuery.FieldByName('PRE_COMPNM1').AsString := 	'';//CDSet1.FieldByName('PRE_COMPNM1').AsString  ; //* 종전근무지명 */
        UpdateQuery.FieldByName('PRE_COMPNO1').AsString := 	'';//CDSet1.FieldByName('PRE_COMPNO1').AsString  ; //* 종전근무지등록번호*/
        UpdateQuery.FieldByName('PRE_P_SUM1').AsFloat := 		CDSet1.FieldByName('PRE_PY_SUM').AsFloat  	; //* 종전근무지 급여 총액 */
        UpdateQuery.FieldByName('PRE_B_SUM1').AsFloat := 		CDSet1.FieldByName('PRE_B_SUM').AsFloat  	; //* 종전근무지 상여 총액 */
        UpdateQuery.FieldByName('PRE_PB_SUM1').AsFloat := 	0;//	CDSet1.FieldByName('PRE_PB_SUM1').AsFloat  	; //* 종전근무지 인정상여 총액 */
        UpdateQuery.FieldByName('PRE_COMPNM2').AsString := 	'';//CDSet1.FieldByName('PRE_COMPNM2').AsString  ; //* 종전근무지명 */
        UpdateQuery.FieldByName('PRE_COMPNO2').AsString := 	'';//CDSet1.FieldByName('PRE_COMPNO2').AsString  ; //* 종전근무지등록번호*/
        UpdateQuery.FieldByName('PRE_P_SUM2').AsFloat := 		CDSet1.FieldByName('PRE_PY_SUM1').AsFloat  	; //* 종전근무지 급여 총액 */
        UpdateQuery.FieldByName('PRE_B_SUM2').AsFloat := 		CDSet1.FieldByName('PRE_B_SUM2').AsFloat  	; //* 종전근무지 상여 총액 */
        UpdateQuery.FieldByName('PRE_PB_SUM2').AsFloat := 	0;//CDSet1.FieldByName('PRE_PB_SUM2').AsFloat  	; //* 종전근무지 인정상여 총액 */

        UpdateQuery.FieldByName('NAP_P_SUM2').AsFloat := 		0;//CDSet1.FieldByName('NAP_P_SUM2').AsFloat  	; //* 납세조합 급여 총액 */
        UpdateQuery.FieldByName('NAP_B_SUM2').AsFloat := 		0;//CDSet1.FieldByName('NAP_B_SUM2').AsFloat  	; //* 납세조합 상여 총액 */
        UpdateQuery.FieldByName('NAP_PB_SUM2').AsFloat := 	0;//	CDSet1.FieldByName('NAP_PB_SUM2').AsFloat  	; //* 납세조합 인정상여 총액 */
        UpdateQuery.FieldByName('OUT_P_SUM').AsFloat := 		0;//	CDSet1.FieldByName('OUT_P_SUM').AsFloat  		; //* 국외근로 */
        UpdateQuery.FieldByName('NGT_P_SUM').AsFloat := 		0;//	CDSet1.FieldByName('NGT_P_SUM').AsFloat  		; //* 야간근로수당 */
        UpdateQuery.FieldByName('OTHER_TAX').AsFloat := 			CDSet1.FieldByName('OTH_NTAX').AsFloat  		; //* 기타비과세 */

        UpdateQuery.FieldByName('WK_P_SUM').AsFloat := 			CDSet1.FieldByName('WKINCM').AsFloat  		; //* 총급여 */
        UpdateQuery.FieldByName('WKINCM_D').AsFloat := 			CDSet1.FieldByName('WKINCM_D').AsFloat  		; //* 근로소득공제 */
        UpdateQuery.FieldByName('WKINCM').AsFloat := 				CDSet1.FieldByName('WKINCM_MN').AsFloat  			; //* 근로소득금액 */

        UpdateQuery.FieldByName('G_PERSON').AsFloat := 			CDSet1.FieldByName('BASE_D').AsFloat  		; //* 본인공제 */
        UpdateQuery.FieldByName('G_MATE').AsFloat := 				CDSet1.FieldByName('SPSE_D').AsFloat  			; //* 배우자공제 */
        UpdateQuery.FieldByName('G_SPSE_AMT').AsFloat := 		CDSet1.FieldByName('FAMILY_D').AsFloat  	; //* 부양가족공제액 */
        UpdateQuery.FieldByName('A_OLD_SAMT').AsFloat := 		CDSet1.FieldByName('ROLD_D').AsFloat  	; //* 경로우대금액 */
        UpdateQuery.FieldByName('A_SPRT_AMT').AsFloat := 		CDSet1.FieldByName('HDC_D').AsFloat  	; //* 장애금액 */
        UpdateQuery.FieldByName('A_HUSEH').AsFloat := 				CDSet1.FieldByName('WOMAN_D').AsFloat  			; //* 부녀자 */
        UpdateQuery.FieldByName('A_CHILD_AMT').AsFloat := 		CDSet1.FieldByName('BRNGUP_D').AsFloat  	; //* 자녀양육 */
        UpdateQuery.FieldByName('PRIME_AMT').AsFloat := 			CDSet1.FieldByName('RARE_D').AsFloat  		; //*  소수공제자추가 */
        UpdateQuery.FieldByName('PENSI_AMT').AsFloat := 			CDSet1.FieldByName('SPACE').AsFloat  		; //*  연금보험료공제 */

        UpdateQuery.FieldByName('INSURE_AMT').AsFloat := 		CDSet1.FieldByName('INSMONY_D').AsFloat  	; //*  보험료공제 */
        UpdateQuery.FieldByName('MEDI_AMT').AsFloat := 			CDSet1.FieldByName('MEDMONY_D').AsFloat  		; //*  의료공제 */
        UpdateQuery.FieldByName('EDUCA_AMT').AsFloat := 			CDSet1.FieldByName('EDUMONY_D').AsFloat  		; //*  교육공제 */
        UpdateQuery.FieldByName('HFUND_AMT').AsFloat := 			CDSet1.FieldByName('HOUSE_FUND').AsFloat  		; //*  주택자금공제 */
        UpdateQuery.FieldByName('GIFT_AMT').AsFloat := 			CDSet1.FieldByName('OUTGO_D').AsFloat  		; //*  기부금공제 */
        UpdateQuery.FieldByName('MARR_AMT').AsFloat := 			0;//CDSet1.FieldByName('MARR_AMT').AsFloat  		; //*  결혼,이사,공제 */
        UpdateQuery.FieldByName('A_NFT_AMT1').AsFloat := 		0;//CDSet1.FieldByName('A_NFT_AMT1').AsFloat  	; //*  공제 */
        UpdateQuery.FieldByName('A_NFT_AMT2').AsFloat := 		0;//CDSet1.FieldByName('A_NFT_AMT2').AsFloat  	; //*  공제 */
        UpdateQuery.FieldByName('A_NFT_AMT3').AsFloat := 		0;//CDSet1.FieldByName('A_NFT_AMT3').AsFloat  	; //*  공제 */
        if CDSet1.FieldByName('SUM_ST_D').AsFloat < 1000000 then
           UpdateQuery.FieldByName('STAND_TAX').AsFloat := 1000000
        else
           UpdateQuery.FieldByName('STAND_TAX').AsFloat := 		CDSet1.FieldByName('SUM_ST_D').AsFloat  		; //*  표준공제 */

        UpdateQuery.FieldByName('DED_WKINCM').AsFloat := 		CDSet1.FieldByName('GAP_IC_MN').AsFloat  	; //*  차감소득공제 */
        UpdateQuery.FieldByName('JP_INCOM_D').AsFloat := 		0;//CDSet1.FieldByName('PEN_SVG_D').AsFloat  	; //*  개인연금저축소득공제 */
        UpdateQuery.FieldByName('JS_INCOM_D').AsFloat := 		CDSet1.FieldByName('PEN_SVG_D').AsFloat  	; //*  연금저축소득공제 */

        UpdateQuery.FieldByName('JT_INCOM_D').AsFloat := 		0;//CDSet1.FieldByName('JT_INCOM_D').AsFloat  	; //*  투자조합출자등소득공제 */
        UpdateQuery.FieldByName('JP_CARD_D').AsFloat := 			CDSet1.FieldByName('CREDIT_D').AsFloat  		; //*  신용카드소득공제 */
        UpdateQuery.FieldByName('JP_COMP_D').AsFloat := 		0;//	CDSet1.FieldByName('JP_COMP_D').AsFloat  		; //*  우리사주조합소득공제 */
        UpdateQuery.FieldByName('JP_FORE_D').AsFloat := 		0;//	CDSet1.FieldByName('JP_FORE_D').AsFloat  		; //*  외국인근로자소득공제 */
        UpdateQuery.FieldByName('TS_INCOM_D').AsFloat := 		CDSet1.FieldByName('TAXST_MN').AsFloat  	; //*  종합소득과세표준 */
        UpdateQuery.FieldByName('CALC_INCOM').AsFloat := 		CDSet1.FieldByName('COMPUT_TAX').AsFloat  	; //* 산출세액 */
        UpdateQuery.FieldByName('INCOM_TAX').AsFloat := 		0;//	CDSet1.FieldByName('INCOM_TAX').AsFloat  		; //* 소득세법 */
        UpdateQuery.FieldByName('J_INCOM_TAX').AsFloat := 	0;//	CDSet1.FieldByName('J_INCOM_TAX').AsFloat  	; //* 조세특례 제한법 */
        UpdateQuery.FieldByName('INCOM_TAX1').AsFloat := 		0;//CDSet1.FieldByName('INCOM_TAX1').AsFloat  	; //*  */
        UpdateQuery.FieldByName('INCOM_TAX2').AsFloat := 		0;//CDSet1.FieldByName('INCOM_TAX2').AsFloat  	; //*  */
        UpdateQuery.FieldByName('REMIT_TAX').AsFloat := 		CDSet1.FieldByName('TAX_DCNT').AsFloat  		; //* 감면세액  */
        UpdateQuery.FieldByName('WK_INCOM').AsFloat := 			CDSet1.FieldByName('WK_TAX_D').AsFloat  		; //* 근로소득 */
        UpdateQuery.FieldByName('JNAP_TAX').AsFloat := 			0;//CDSet1.FieldByName('JNAP_TAX').AsFloat  		; //* 납세조합공제 */
        UpdateQuery.FieldByName('H_INCOM').AsFloat := 			0;//	CDSet1.FieldByName('H_INCOM').AsFloat  		  ; //* 주택차입금 */
        UpdateQuery.FieldByName('STOCK_AMT').AsFloat := 		0;//	CDSet1.FieldByName('STOCK_AMT').AsFloat  		; //* 장기증권 */
        UpdateQuery.FieldByName('NAP_FORE').AsFloat := 			0;//CDSet1.FieldByName('NAP_FORE').AsFloat  		; //* 외국납부 */
        UpdateQuery.FieldByName('GOVE_GIFT').AsFloat := 		CDSet1.FieldByName('OUTGO2_D').AsFloat  		; //* 기부정치 */
        UpdateQuery.FieldByName('TAX_SUM').AsFloat := 			CDSet1.FieldByName('TAX_D_SUM').AsFloat  		  ; //* 세액공제계 */
        UpdateQuery.FieldByName('CTAX_SUM').AsFloat := 	    CDSet1.FieldByName('INCM_DCSN').AsFloat;		//* 결정세약 */

        //IF((CDSet1.FieldByName('COMPUT_TAX').AsFloat - CDSet1.FieldByName('TAX_DCNT').AsFloat- CDSet1.FieldByName('TAX_D_SUM').AsFloat) < 0  then
        //   UpdateQuery.FieldByName('CTAX_SUM').AsFloat := 	CDSet1.FieldByName('INCM_DCSN').AsFloat;		0//* 결정세약 */
        //else
         //  UpdateQuery.FieldByName('CTAX_SUM').AsFloat := 	CDSet1.FieldByName('INCM_DCSN').AsFloat;// -
                                                            //CDSet1.FieldByName('TAX_DCNT').AsFloat -
                                                            //CDSet1.FieldByName('TAX_D_SUM').AsFloat;

        UpdateQuery.FieldByName('CALC_JITAX').AsFloat := 		CDSet1.FieldByName('INCM_DCSN').AsFloat  	;  ///* 결정소득세 48 = ( 소득결정세액  46 ) * 0.1  */
        UpdateQuery.FieldByName('CALC_JSTAX').AsFloat := 		CDSet1.FieldByName('DC_R_TAX').AsFloat  	;  ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
        UpdateQuery.FieldByName('CALC_JRTAX').AsFloat := 		CDSet1.FieldByName('DC_SPC_TAX').AsFloat  	;  //* 결정농어촌특별세    47   */

        UpdateQuery.FieldByName('NOW_JITAX').AsFloat := 			CDSet1.FieldByName('NOW_JITAX').AsFloat  		;  ///* 결정소득세 48 = ( 소득결정세액  46 ) * 0.1  */
        UpdateQuery.FieldByName('NOW_JSTAX').AsFloat := 			CDSet1.FieldByName('NOW_JRTAX').AsFloat  		;  ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
        UpdateQuery.FieldByName('NOW_JRTAX').AsFloat := 			CDSet1.FieldByName('NOW_JSTAX').AsFloat  		;  //* 결정농어촌특별세    47   */

        UpdateQuery.FieldByName('PRE_JITAX').AsFloat := 			CDSet1.FieldByName('PRE_JITAX').AsFloat  		;
        UpdateQuery.FieldByName('PRE_JSTAX').AsFloat := 			CDSet1.FieldByName('PRE_JRTAX').AsFloat  		;
        UpdateQuery.FieldByName('PRE_JRTAX').AsFloat := 			CDSet1.FieldByName('PRE_JSTAX').AsFloat  		;

        UpdateQuery.FieldByName('GAP_JITAX').AsFloat := 			CDSet1.FieldByName('GAP_JITAX').AsFloat  		;
        UpdateQuery.FieldByName('GAP_JSTAX').AsFloat := 			CDSet1.FieldByName('GAP_JRTAX').AsFloat  		;
        UpdateQuery.FieldByName('GAP_JRTAX').AsFloat := 			CDSet1.FieldByName('GAP_JSTAX').AsFloat  		;
        UpdateQuery.Post;
      Next;
    end;
  end;
end;


procedure TGB5602S.bbt_GBA_P_01Click(Sender: TObject);
begin
  if CDSet1.Active = False then Exit;
  if sg1.ItemIndex = 0 then  sg_ItemIndex0_Prc;
end;


Function TGB5602S.Select_NewTableData_Checking(sid,adjmt_dt : String) : String;
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT ID FROM GBYRADJMT');
    Sql.Add('WHERE 1 = 1 ');
    Sql.Add('  AND ID = ' + QuotedStr(sid) + ' ');
    Sql.Add('  AND ADJMT_DT = ' + QuotedStr(adjmt_dt) + ' ');
    Open;
    if RecordCount > 0 then
      Result := Fields[0].AsString
    else
      Result := '';
  end;
end;

end.
